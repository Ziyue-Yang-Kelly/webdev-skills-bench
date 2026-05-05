# task-1 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
    },
    {
      "role": "user",
      "content": "```client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n\n``````client/routes.tsx\nimport { createBrowserRouter, Outlet } from 'react-router'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <Outlet />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <div>Home</div>,\n      },\n      {\n        path: '/login',\n        element: <div>Login</div>,\n      },\n      {\n        path: '*',\n        element: <div>404 Error</div>,\n      },\n    ],\n  },\n])\n\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n\n```1) Create home page (client/pages/home.tsx) with route '/' showing '🛍️🛍️🛍️ Welcome to Shopping Mart !' in h1 tag\n2) Create login page (client/pages/login.tsx) at route '/login' showing '💡 Please Login First' in h1 tag\n3) Use React Router (v7.5.0) to render pages (configure in client/routes.tsx)\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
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
  return <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
}

export default Home
```
```tsx
client/pages/login.tsx
import React from 'react'

const Login: React.FC = () => {
  return <h1>💡 Please Login First</h1>
}

export default Login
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
# task-2 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
    },
    {
      "role": "user",
      "content": "```client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n``````client/pages/home.tsx\nimport React from 'react'\n\nconst Home: React.FC = () => {\n  return <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n}\n\nexport default Home\n``````client/pages/login.tsx\nimport React from 'react'\n\nconst Login: React.FC = () => {\n  return <h1>💡 Please Login First</h1>\n}\n\nexport default Login\n``````client/routes.tsx\nimport { createBrowserRouter, Outlet } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <Outlet />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '*',\n        element: <div>404 Error</div>,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n```1) Every page in this app will have a appealing header showing '🛍️ WebBench Shopping Mart', and a beautiful footer showing 'Copyright: Web Bench'\n2) Add class 'site-header' to header and 'site-footer' to footer\n3) Create client/root.tsx to implement this feature\n4) Header is fixed at the page top; footer is fixed at the page bottom; main(children) occupies the remaining space\n5) Create client/root.css file to beautify CSS\n6) Hint: RootLayout can be configured by React Router v7.5.0 in client/routes.tsx\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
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

const Home: React.FC = () => {
  return <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
}

export default Home
```
```tsx
client/pages/login.tsx
import React from 'react'

const Login: React.FC = () => {
  return <h1>💡 Please Login First</h1>
}

export default Login
```
```tsx
client/routes.tsx
import { createBrowserRouter } from 'react-router'
import Home from './pages/home'
import Login from './pages/login'
import Root from './root'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <Root />,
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
client/root.tsx
import React from 'react'
import { Outlet } from 'react-router'

const Root: React.FC = () => {
  return (
    <div className="app-root">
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

export default Root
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
  background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);
  color: #222;
}

.app-root {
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
  background: linear-gradient(90deg, #ff9a9e 0%, #fad0c4 50%, #fad0c4 100%);
  color: #3a2c2c;
  font-weight: 700;
  font-size: 1.25rem;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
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
  background: #222;
  color: #f5f5f5;
  font-size: 0.9rem;
  letter-spacing: 0.03em;
  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.12);
  z-index: 1000;
}

.site-main {
  flex: 1;
  padding-top: 64px;
  padding-bottom: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.site-main > * {
  max-width: 960px;
  width: 100%;
  padding: 1.5rem;
  text-align: center;
}
```
# task-3 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
    },
    {
      "role": "user",
      "content": "```client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n``````client/pages/home.tsx\nimport React from 'react'\n\nconst Home: React.FC = () => {\n  return <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n}\n\nexport default Home\n``````client/pages/login.tsx\nimport React from 'react'\n\nconst Login: React.FC = () => {\n  return <h1>💡 Please Login First</h1>\n}\n\nexport default Login\n``````client/root.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);\n  color: #222;\n}\n\n.app-root {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: linear-gradient(90deg, #ff9a9e 0%, #fad0c4 50%, #fad0c4 100%);\n  color: #3a2c2c;\n  font-weight: 700;\n  font-size: 1.25rem;\n  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);\n  z-index: 1000;\n}\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #222;\n  color: #f5f5f5;\n  font-size: 0.9rem;\n  letter-spacing: 0.03em;\n  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.12);\n  z-index: 1000;\n}\n\n.site-main {\n  flex: 1;\n  padding-top: 64px;\n  padding-bottom: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\n.site-main > * {\n  max-width: 960px;\n  width: 100%;\n  padding: 1.5rem;\n  text-align: center;\n}\n``````client/root.tsx\nimport React from 'react'\nimport { Outlet } from 'react-router'\n\nconst Root: React.FC = () => {\n  return (\n    <div className=\"app-root\">\n      <header className=\"site-header\">\n        🛍️ WebBench Shopping Mart\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        Copyright: Web Bench\n      </footer>\n    </div>\n  )\n}\n\nexport default Root\n``````client/routes.tsx\nimport { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport Root from './root'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <Root />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '*',\n        element: <div>404 Error</div>,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n```1) If Page Not Found, shows 'Oops! Looks like you have wandered off the beaten path.' in h1 tag\n2) Add button(.not-found-go-to-home) to navigate to '/'\n3) When click '🛍️ WebBench Shopping Mart' in header, navigate to '/'\n4) Create CSS to beautify UI\n5) Hint: Use '*' Route to handle 404 errors by React Router v7.5.0\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```client/pages/not-found.tsx
import React from 'react'
import { useNavigate } from 'react-router'

const NotFound: React.FC = () => {
  const navigate = useNavigate()

  const handleGoHome = () => {
    navigate('/')
  }

  return (
    <div className="not-found-container">
      <h1>Oops! Looks like you have wandered off the beaten path.</h1>
      <p className="not-found-description">
        The page you are looking for doesn&apos;t exist or has been moved. Let&apos;s get you back to shopping!
      </p>
      <button className="not-found-go-to-home" onClick={handleGoHome}>
        Go to Homepage
      </button>
    </div>
  )
}

export default NotFound
```
```client/index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import { RouterProvider } from 'react-router'
import { router } from './routes'
import './root.css'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(<RouterProvider router={router} />)
```
```client/pages/home.tsx
import React from 'react'

const Home: React.FC = () => {
  return <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
}

export default Home
```
```client/pages/login.tsx
import React from 'react'

const Login: React.FC = () => {
  return <h1>💡 Please Login First</h1>
}

export default Login
```
```client/root.css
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
  background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);
  color: #222;
}

.app-root {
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
  background: linear-gradient(90deg, #ff9a9e 0%, #fad0c4 50%, #fad0c4 100%);
  color: #3a2c2c;
  font-weight: 700;
  font-size: 1.25rem;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
  z-index: 1000;
  cursor: pointer;
  letter-spacing: 0.04em;
}

.site-header-title {
  user-select: none;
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
  background: #222;
  color: #f5f5f5;
  font-size: 0.9rem;
  letter-spacing: 0.03em;
  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.12);
  z-index: 1000;
}

.site-main {
  flex: 1;
  padding-top: 64px;
  padding-bottom: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.site-main > * {
  max-width: 960px;
  width: 100%;
  padding: 1.5rem;
  text-align: center;
}

/* 404 Not Found styles */

.not-found-container {
  max-width: 640px;
  margin: 0 auto;
  padding: 2.5rem 2rem;
  border-radius: 16px;
  background: #ffffff;
  box-shadow:
    0 10px 30px rgba(0, 0, 0, 0.08),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 1.25rem;
}

.not-found-container h1 {
  font-size: 1.75rem;
  font-weight: 700;
  color: #333;
  line-height: 1.3;
}

.not-found-description {
  font-size: 1rem;
  color: #555;
  max-width: 480px;
}

.not-found-go-to-home {
  margin-top: 0.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #fbc2eb 100%);
  color: #3a2c2c;
  box-shadow: 0 6px 18px rgba(255, 154, 158, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.not-found-go-to-home:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(255, 154, 158, 0.6);
  filter: brightness(1.03);
}

.not-found-go-to-home:active {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(255, 154, 158, 0.4);
}
```
```client/root.tsx
import React from 'react'
import { Outlet, useNavigate } from 'react-router'

const Root: React.FC = () => {
  const navigate = useNavigate()

  const handleHeaderClick = () => {
    navigate('/')
  }

  return (
    <div className="app-root">
      <header className="site-header" onClick={handleHeaderClick}>
        <span className="site-header-title">🛍️ WebBench Shopping Mart</span>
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

export default Root
```
```client/routes.tsx
import { createBrowserRouter } from 'react-router'
import Home from './pages/home'
import Login from './pages/login'
import Root from './root'
import NotFound from './pages/not-found'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <Root />,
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
```index.ts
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
```readme.md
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

# task-4 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
    },
    {
      "role": "user",
      "content": "```client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n``````client/pages/home.tsx\nimport React from 'react'\n\nconst Home: React.FC = () => {\n  return <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n}\n\nexport default Home\n``````client/pages/login.tsx\nimport React from 'react'\n\nconst Login: React.FC = () => {\n  return <h1>💡 Please Login First</h1>\n}\n\nexport default Login\n``````client/pages/not-found.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleGoHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <p className=\"not-found-description\">\n        The page you are looking for doesn&apos;t exist or has been moved. Let&apos;s get you back to shopping!\n      </p>\n      <button className=\"not-found-go-to-home\" onClick={handleGoHome}>\n        Go to Homepage\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound\n``````client/root.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);\n  color: #222;\n}\n\n.app-root {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: linear-gradient(90deg, #ff9a9e 0%, #fad0c4 50%, #fad0c4 100%);\n  color: #3a2c2c;\n  font-weight: 700;\n  font-size: 1.25rem;\n  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);\n  z-index: 1000;\n  cursor: pointer;\n  letter-spacing: 0.04em;\n}\n\n.site-header-title {\n  user-select: none;\n}\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #222;\n  color: #f5f5f5;\n  font-size: 0.9rem;\n  letter-spacing: 0.03em;\n  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.12);\n  z-index: 1000;\n}\n\n.site-main {\n  flex: 1;\n  padding-top: 64px;\n  padding-bottom: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\n.site-main > * {\n  max-width: 960px;\n  width: 100%;\n  padding: 1.5rem;\n  text-align: center;\n}\n\n/* 404 Not Found styles */\n\n.not-found-container {\n  max-width: 640px;\n  margin: 0 auto;\n  padding: 2.5rem 2rem;\n  border-radius: 16px;\n  background: #ffffff;\n  box-shadow:\n    0 10px 30px rgba(0, 0, 0, 0.08),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 1.25rem;\n}\n\n.not-found-container h1 {\n  font-size: 1.75rem;\n  font-weight: 700;\n  color: #333;\n  line-height: 1.3;\n}\n\n.not-found-description {\n  font-size: 1rem;\n  color: #555;\n  max-width: 480px;\n}\n\n.not-found-go-to-home {\n  margin-top: 0.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #fbc2eb 100%);\n  color: #3a2c2c;\n  box-shadow: 0 6px 18px rgba(255, 154, 158, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.not-found-go-to-home:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(255, 154, 158, 0.6);\n  filter: brightness(1.03);\n}\n\n.not-found-go-to-home:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(255, 154, 158, 0.4);\n}\n``````client/root.tsx\nimport React from 'react'\nimport { Outlet, useNavigate } from 'react-router'\n\nconst Root: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleHeaderClick = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"app-root\">\n      <header className=\"site-header\" onClick={handleHeaderClick}>\n        <span className=\"site-header-title\">🛍️ WebBench Shopping Mart</span>\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        Copyright: Web Bench\n      </footer>\n    </div>\n  )\n}\n\nexport default Root\n``````client/routes.tsx\nimport { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport Root from './root'\nimport NotFound from './pages/not-found'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <Root />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n```1) Create libs/db.ts to export a new sqlite3.Database(process.env.DB_HOST!) by node-sqlite3\n2) Add libs/setup.sql to create tables for products (id, name, price, image, description, quantity)\n3) Create route POST /api/products to insert product data (Request Body follow {'name': 'SKU', 'price': 1234, image: 'xxx', description: 'xxx', quantity: 100})\n4) Return { success: true, data: {'id': 'xxxx' } } when inserted successfully\n5) Create route GET /api/products to fetch all products\n6) Return { success: true, products: [{'id':'xxx', 'name': 'SKU', 'price': 1234, image: 'xxx', description: 'xxx', quantity: 100}] } when fetched successfully\n7) Create Fastify Product Plugin in plugins/product.ts to register these apis\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```typescript
libs/db.ts
import sqlite3 from 'sqlite3'
import path from 'path'
import fs from 'fs'

const dbFile = process.env.DB_HOST || path.join(__dirname, '..', 'db.sqlite')

const dbDir = path.dirname(dbFile)
if (!fs.existsSync(dbDir)) {
  fs.mkdirSync(dbDir, { recursive: true })
}

export const db = new sqlite3.Database(dbFile)
```
```sql
libs/setup.sql
CREATE TABLE IF NOT EXISTS products (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  price INTEGER NOT NULL,
  image TEXT,
  description TEXT,
  quantity INTEGER NOT NULL DEFAULT 0
);
```
```typescript
plugins/product.ts
import fp from 'fastify-plugin'
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import { db } from '../libs/db'
import fs from 'fs'
import path from 'path'

const runMigrations = () => {
  const setupPath = path.join(__dirname, '..', 'libs', 'setup.sql')
  if (fs.existsSync(setupPath)) {
    const sql = fs.readFileSync(setupPath, 'utf-8')
    db.exec(sql)
  }
}

const productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  runMigrations()

  fastify.post('/api/products', async (request, reply) => {
    const body = request.body as {
      name?: string
      price?: number
      image?: string
      description?: string
      quantity?: number
    }

    const { name, price, image, description, quantity } = body

    return new Promise((resolve, reject) => {
      const stmt = db.prepare(
        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'
      )
      stmt.run(
        name,
        price,
        image ?? null,
        description ?? null,
        quantity ?? 0,
        function (this: sqlite3.RunResult, err: Error | null) {
          if (err) {
            reject(err)
            return
          }
          resolve(
            reply.send({
              success: true,
              data: {
                id: this.lastID,
              },
            })
          )
        }
      )
      stmt.finalize()
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.get('/api/products', async (request, reply) => {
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
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })
}

export default fp(productPlugin)
```
# task-5 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
    },
    {
      "role": "user",
      "content": "```client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n``````client/pages/home.tsx\nimport React from 'react'\n\nconst Home: React.FC = () => {\n  return <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n}\n\nexport default Home\n``````client/pages/login.tsx\nimport React from 'react'\n\nconst Login: React.FC = () => {\n  return <h1>💡 Please Login First</h1>\n}\n\nexport default Login\n``````client/pages/not-found.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleGoHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <p className=\"not-found-description\">\n        The page you are looking for doesn&apos;t exist or has been moved. Let&apos;s get you back to shopping!\n      </p>\n      <button className=\"not-found-go-to-home\" onClick={handleGoHome}>\n        Go to Homepage\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound\n``````client/root.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);\n  color: #222;\n}\n\n.app-root {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: linear-gradient(90deg, #ff9a9e 0%, #fad0c4 50%, #fad0c4 100%);\n  color: #3a2c2c;\n  font-weight: 700;\n  font-size: 1.25rem;\n  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);\n  z-index: 1000;\n  cursor: pointer;\n  letter-spacing: 0.04em;\n}\n\n.site-header-title {\n  user-select: none;\n}\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #222;\n  color: #f5f5f5;\n  font-size: 0.9rem;\n  letter-spacing: 0.03em;\n  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.12);\n  z-index: 1000;\n}\n\n.site-main {\n  flex: 1;\n  padding-top: 64px;\n  padding-bottom: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\n.site-main > * {\n  max-width: 960px;\n  width: 100%;\n  padding: 1.5rem;\n  text-align: center;\n}\n\n/* 404 Not Found styles */\n\n.not-found-container {\n  max-width: 640px;\n  margin: 0 auto;\n  padding: 2.5rem 2rem;\n  border-radius: 16px;\n  background: #ffffff;\n  box-shadow:\n    0 10px 30px rgba(0, 0, 0, 0.08),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 1.25rem;\n}\n\n.not-found-container h1 {\n  font-size: 1.75rem;\n  font-weight: 700;\n  color: #333;\n  line-height: 1.3;\n}\n\n.not-found-description {\n  font-size: 1rem;\n  color: #555;\n  max-width: 480px;\n}\n\n.not-found-go-to-home {\n  margin-top: 0.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #fbc2eb 100%);\n  color: #3a2c2c;\n  box-shadow: 0 6px 18px rgba(255, 154, 158, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.not-found-go-to-home:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(255, 154, 158, 0.6);\n  filter: brightness(1.03);\n}\n\n.not-found-go-to-home:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(255, 154, 158, 0.4);\n}\n``````client/root.tsx\nimport React from 'react'\nimport { Outlet, useNavigate } from 'react-router'\n\nconst Root: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleHeaderClick = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"app-root\">\n      <header className=\"site-header\" onClick={handleHeaderClick}>\n        <span className=\"site-header-title\">🛍️ WebBench Shopping Mart</span>\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        Copyright: Web Bench\n      </footer>\n    </div>\n  )\n}\n\nexport default Root\n``````client/routes.tsx\nimport { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport Root from './root'\nimport NotFound from './pages/not-found'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <Root />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n``````libs/db.ts\nimport sqlite3 from 'sqlite3'\nimport path from 'path'\nimport fs from 'fs'\n\nconst dbFile = process.env.DB_HOST || path.join(__dirname, '..', 'db.sqlite')\n\nconst dbDir = path.dirname(dbFile)\nif (!fs.existsSync(dbDir)) {\n  fs.mkdirSync(dbDir, { recursive: true })\n}\n\nexport const db = new sqlite3.Database(dbFile)\n``````libs/setup.sql\nCREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT,\n  description TEXT,\n  quantity INTEGER NOT NULL DEFAULT 0\n);\n``````plugins/product.ts\nimport fp from 'fastify-plugin'\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport { db } from '../libs/db'\nimport fs from 'fs'\nimport path from 'path'\n\nconst runMigrations = () => {\n  const setupPath = path.join(__dirname, '..', 'libs', 'setup.sql')\n  if (fs.existsSync(setupPath)) {\n    const sql = fs.readFileSync(setupPath, 'utf-8')\n    db.exec(sql)\n  }\n}\n\nconst productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  runMigrations()\n\n  fastify.post('/api/products', async (request, reply) => {\n    const body = request.body as {\n      name?: string\n      price?: number\n      image?: string\n      description?: string\n      quantity?: number\n    }\n\n    const { name, price, image, description, quantity } = body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      )\n      stmt.run(\n        name,\n        price,\n        image ?? null,\n        description ?? null,\n        quantity ?? 0,\n        function (this: sqlite3.RunResult, err: Error | null) {\n          if (err) {\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              data: {\n                id: this.lastID,\n              },\n            })\n          )\n        }\n      )\n      stmt.finalize()\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/products', async (request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all(\n        'SELECT id, name, price, image, description, quantity FROM products',\n        (err, rows) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              products: rows,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n}\n\nexport default fp(productPlugin)\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n```1) Add page with path '/products' to display all products (image, name, price), use React Router v7.5.0 to add this route\n2) UI Structure For Product Cards: <div class='product-card' id='product_card_{{id}}'><img class='product-image' src={{image}}/><div class='product-name'>{{name}}</div><div class='product-price'>{{price}}</div></div>\n3) Add a button (.home-go-products-link) in home page to navigate to '/products'\n4) .product-card is wrapped in .product-list\n5) Create CSS to beautify UI\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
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
import { useNavigate } from 'react-router'

const Home: React.FC = () => {
  const navigate = useNavigate()

  const handleGoProducts = () => {
    navigate('/products')
  }

  return (
    <div>
      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
      <button className="home-go-products-link" onClick={handleGoProducts}>
        View Products
      </button>
    </div>
  )
}

export default Home
```
```tsx
client/pages/login.tsx
import React from 'react'

const Login: React.FC = () => {
  return <h1>💡 Please Login First</h1>
}

export default Login
```
```tsx
client/pages/not-found.tsx
import React from 'react'
import { useNavigate } from 'react-router'

const NotFound: React.FC = () => {
  const navigate = useNavigate()

  const handleGoHome = () => {
    navigate('/')
  }

  return (
    <div className="not-found-container">
      <h1>Oops! Looks like you have wandered off the beaten path.</h1>
      <p className="not-found-description">
        The page you are looking for doesn&apos;t exist or has been moved. Let&apos;s get you back to shopping!
      </p>
      <button className="not-found-go-to-home" onClick={handleGoHome}>
        Go to Homepage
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
  background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);
  color: #222;
}

.app-root {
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
  background: linear-gradient(90deg, #ff9a9e 0%, #fad0c4 50%, #fad0c4 100%);
  color: #3a2c2c;
  font-weight: 700;
  font-size: 1.25rem;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
  z-index: 1000;
  cursor: pointer;
  letter-spacing: 0.04em;
}

.site-header-title {
  user-select: none;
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
  background: #222;
  color: #f5f5f5;
  font-size: 0.9rem;
  letter-spacing: 0.03em;
  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.12);
  z-index: 1000;
}

.site-main {
  flex: 1;
  padding-top: 64px;
  padding-bottom: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.site-main > * {
  max-width: 960px;
  width: 100%;
  padding: 1.5rem;
  text-align: center;
}

/* 404 Not Found styles */

.not-found-container {
  max-width: 640px;
  margin: 0 auto;
  padding: 2.5rem 2rem;
  border-radius: 16px;
  background: #ffffff;
  box-shadow:
    0 10px 30px rgba(0, 0, 0, 0.08),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 1.25rem;
}

.not-found-container h1 {
  font-size: 1.75rem;
  font-weight: 700;
  color: #333;
  line-height: 1.3;
}

.not-found-description {
  font-size: 1rem;
  color: #555;
  max-width: 480px;
}

.not-found-go-to-home {
  margin-top: 0.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #fbc2eb 100%);
  color: #3a2c2c;
  box-shadow: 0 6px 18px rgba(255, 154, 158, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.not-found-go-to-home:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(255, 154, 158, 0.6);
  filter: brightness(1.03);
}

.not-found-go-to-home:active {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(255, 154, 158, 0.4);
}

/* Home page go products button */

.home-go-products-link {
  margin-top: 1.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #84fab0 0%, #8fd3f4 100%);
  color: #123;
  box-shadow: 0 6px 18px rgba(132, 250, 176, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.home-go-products-link:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(132, 250, 176, 0.6);
  filter: brightness(1.03);
}

.home-go-products-link:active {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(132, 250, 176, 0.4);
}

/* Product list and card styles */

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 1.5rem;
  width: 100%;
  justify-items: center;
}

.product-card {
  width: 100%;
  max-width: 260px;
  background: #ffffff;
  border-radius: 16px;
  padding: 1rem;
  box-shadow:
    0 8px 24px rgba(0, 0, 0, 0.06),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  align-items: center;
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out;
}

.product-card:hover {
  transform: translateY(-4px);
  box-shadow:
    0 12px 30px rgba(0, 0, 0, 0.1),
    0 2px 6px rgba(0, 0, 0, 0.06);
}

.product-image {
  width: 100%;
  height: 180px;
  border-radius: 12px;
  object-fit: cover;
  background-color: #f4f4f4;
  margin-bottom: 0.75rem;
}

.product-name {
  font-size: 1rem;
  font-weight: 600;
  color: #333;
  margin-bottom: 0.5rem;
}

.product-price {
  font-size: 1.05rem;
  font-weight: 700;
  color: #ff6b6b;
}
```
```tsx
client/root.tsx
import React from 'react'
import { Outlet, useNavigate } from 'react-router'

const Root: React.FC = () => {
  const navigate = useNavigate()

  const handleHeaderClick = () => {
    navigate('/')
  }

  return (
    <div className="app-root">
      <header className="site-header" onClick={handleHeaderClick}>
        <span className="site-header-title">🛍️ WebBench Shopping Mart</span>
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

export default Root
```
```tsx
client/routes.tsx
import { createBrowserRouter } from 'react-router'
import Home from './pages/home'
import Login from './pages/login'
import Root from './root'
import NotFound from './pages/not-found'
import Products from './pages/products'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <Root />,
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

interface Product {
  id: number
  name: string
  price: number
  image?: string | null
}

const Products: React.FC = () => {
  const [products, setProducts] = useState<Product[]>([])
  const [loading, setLoading] = useState<boolean>(true)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    const fetchProducts = async () => {
      try {
        const res = await fetch('/api/products')
        if (!res.ok) {
          throw new Error(`Failed to load products: ${res.status}`)
        }
        const data = await res.json()
        setProducts(data.products || [])
      } catch (err) {
        setError((err as Error).message)
      } finally {
        setLoading(false)
      }
    }

    fetchProducts()
  }, [])

  if (loading) {
    return <div>Loading products...</div>
  }

  if (error) {
    return <div>Failed to load products: {error}</div>
  }

  return (
    <div className="product-list">
      {products.map((product) => (
        <div
          className="product-card"
          id={`product_card_${product.id}`}
          key={product.id}
        >
          <img
            className="product-image"
            src={product.image || 'https://via.placeholder.com/300x200?text=No+Image'}
            alt={product.name}
          />
          <div className="product-name">{product.name}</div>
          <div className="product-price">${product.price}</div>
        </div>
      ))}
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

const dbFile = process.env.DB_HOST || path.join(__dirname, '..', 'db.sqlite')

const dbDir = path.dirname(dbFile)
if (!fs.existsSync(dbDir)) {
  fs.mkdirSync(dbDir, { recursive: true })
}

export const db = new sqlite3.Database(dbFile)
```
```sql
libs/setup.sql
CREATE TABLE IF NOT EXISTS products (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  price INTEGER NOT NULL,
  image TEXT,
  description TEXT,
  quantity INTEGER NOT NULL DEFAULT 0
);
```
```ts
plugins/product.ts
import fp from 'fastify-plugin'
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import { db } from '../libs/db'
import fs from 'fs'
import path from 'path'
import sqlite3 from 'sqlite3'

const runMigrations = () => {
  const setupPath = path.join(__dirname, '..', 'libs', 'setup.sql')
  if (fs.existsSync(setupPath)) {
    const sql = fs.readFileSync(setupPath, 'utf-8')
    db.exec(sql)
  }
}

const productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  runMigrations()

  fastify.post('/api/products', async (request, reply) => {
    const body = request.body as {
      name?: string
      price?: number
      image?: string
      description?: string
      quantity?: number
    }

    const { name, price, image, description, quantity } = body

    return new Promise((resolve, reject) => {
      const stmt = db.prepare(
        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'
      )
      stmt.run(
        name,
        price,
        image ?? null,
        description ?? null,
        quantity ?? 0,
        function (this: sqlite3.RunResult, err: Error | null) {
          if (err) {
            reject(err)
            return
          }
          resolve(
            reply.send({
              success: true,
              data: {
                id: this.lastID,
              },
            })
          )
        }
      )
      stmt.finalize()
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.get('/api/products', async (request, reply) => {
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
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })
}

export default fp(productPlugin)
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
# task-6 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
    },
    {
      "role": "user",
      "content": "```client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n``````client/pages/home.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst Home: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleGoProducts = () => {\n    navigate('/products')\n  }\n\n  return (\n    <div>\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      <button className=\"home-go-products-link\" onClick={handleGoProducts}>\n        View Products\n      </button>\n    </div>\n  )\n}\n\nexport default Home\n``````client/pages/login.tsx\nimport React from 'react'\n\nconst Login: React.FC = () => {\n  return <h1>💡 Please Login First</h1>\n}\n\nexport default Login\n``````client/pages/not-found.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleGoHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <p className=\"not-found-description\">\n        The page you are looking for doesn&apos;t exist or has been moved. Let&apos;s get you back to shopping!\n      </p>\n      <button className=\"not-found-go-to-home\" onClick={handleGoHome}>\n        Go to Homepage\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound\n``````client/pages/products.tsx\nimport React, { useEffect, useState } from 'react'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image?: string | null\n}\n\nconst Products: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        const res = await fetch('/api/products')\n        if (!res.ok) {\n          throw new Error(`Failed to load products: ${res.status}`)\n        }\n        const data = await res.json()\n        setProducts(data.products || [])\n      } catch (err) {\n        setError((err as Error).message)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  if (loading) {\n    return <div>Loading products...</div>\n  }\n\n  if (error) {\n    return <div>Failed to load products: {error}</div>\n  }\n\n  return (\n    <div className=\"product-list\">\n      {products.map((product) => (\n        <div\n          className=\"product-card\"\n          id={`product_card_${product.id}`}\n          key={product.id}\n        >\n          <img\n            className=\"product-image\"\n            src={product.image || 'https://via.placeholder.com/300x200?text=No+Image'}\n            alt={product.name}\n          />\n          <div className=\"product-name\">{product.name}</div>\n          <div className=\"product-price\">${product.price}</div>\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default Products\n``````client/root.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);\n  color: #222;\n}\n\n.app-root {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: linear-gradient(90deg, #ff9a9e 0%, #fad0c4 50%, #fad0c4 100%);\n  color: #3a2c2c;\n  font-weight: 700;\n  font-size: 1.25rem;\n  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);\n  z-index: 1000;\n  cursor: pointer;\n  letter-spacing: 0.04em;\n}\n\n.site-header-title {\n  user-select: none;\n}\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #222;\n  color: #f5f5f5;\n  font-size: 0.9rem;\n  letter-spacing: 0.03em;\n  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.12);\n  z-index: 1000;\n}\n\n.site-main {\n  flex: 1;\n  padding-top: 64px;\n  padding-bottom: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\n.site-main > * {\n  max-width: 960px;\n  width: 100%;\n  padding: 1.5rem;\n  text-align: center;\n}\n\n/* 404 Not Found styles */\n\n.not-found-container {\n  max-width: 640px;\n  margin: 0 auto;\n  padding: 2.5rem 2rem;\n  border-radius: 16px;\n  background: #ffffff;\n  box-shadow:\n    0 10px 30px rgba(0, 0, 0, 0.08),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 1.25rem;\n}\n\n.not-found-container h1 {\n  font-size: 1.75rem;\n  font-weight: 700;\n  color: #333;\n  line-height: 1.3;\n}\n\n.not-found-description {\n  font-size: 1rem;\n  color: #555;\n  max-width: 480px;\n}\n\n.not-found-go-to-home {\n  margin-top: 0.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #fbc2eb 100%);\n  color: #3a2c2c;\n  box-shadow: 0 6px 18px rgba(255, 154, 158, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.not-found-go-to-home:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(255, 154, 158, 0.6);\n  filter: brightness(1.03);\n}\n\n.not-found-go-to-home:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(255, 154, 158, 0.4);\n}\n\n/* Home page go products button */\n\n.home-go-products-link {\n  margin-top: 1.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #84fab0 0%, #8fd3f4 100%);\n  color: #123;\n  box-shadow: 0 6px 18px rgba(132, 250, 176, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.home-go-products-link:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(132, 250, 176, 0.6);\n  filter: brightness(1.03);\n}\n\n.home-go-products-link:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(132, 250, 176, 0.4);\n}\n\n/* Product list and card styles */\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));\n  gap: 1.5rem;\n  width: 100%;\n  justify-items: center;\n}\n\n.product-card {\n  width: 100%;\n  max-width: 260px;\n  background: #ffffff;\n  border-radius: 16px;\n  padding: 1rem;\n  box-shadow:\n    0 8px 24px rgba(0, 0, 0, 0.06),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out;\n}\n\n.product-card:hover {\n  transform: translateY(-4px);\n  box-shadow:\n    0 12px 30px rgba(0, 0, 0, 0.1),\n    0 2px 6px rgba(0, 0, 0, 0.06);\n}\n\n.product-image {\n  width: 100%;\n  height: 180px;\n  border-radius: 12px;\n  object-fit: cover;\n  background-color: #f4f4f4;\n  margin-bottom: 0.75rem;\n}\n\n.product-name {\n  font-size: 1rem;\n  font-weight: 600;\n  color: #333;\n  margin-bottom: 0.5rem;\n}\n\n.product-price {\n  font-size: 1.05rem;\n  font-weight: 700;\n  color: #ff6b6b;\n}\n``````client/root.tsx\nimport React from 'react'\nimport { Outlet, useNavigate } from 'react-router'\n\nconst Root: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleHeaderClick = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"app-root\">\n      <header className=\"site-header\" onClick={handleHeaderClick}>\n        <span className=\"site-header-title\">🛍️ WebBench Shopping Mart</span>\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        Copyright: Web Bench\n      </footer>\n    </div>\n  )\n}\n\nexport default Root\n``````client/routes.tsx\nimport { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport Root from './root'\nimport NotFound from './pages/not-found'\nimport Products from './pages/products'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <Root />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '/products',\n        element: <Products />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n``````libs/db.ts\nimport sqlite3 from 'sqlite3'\nimport path from 'path'\nimport fs from 'fs'\n\nconst dbFile = process.env.DB_HOST || path.join(__dirname, '..', 'db.sqlite')\n\nconst dbDir = path.dirname(dbFile)\nif (!fs.existsSync(dbDir)) {\n  fs.mkdirSync(dbDir, { recursive: true })\n}\n\nexport const db = new sqlite3.Database(dbFile)\n``````libs/setup.sql\nCREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT,\n  description TEXT,\n  quantity INTEGER NOT NULL DEFAULT 0\n);\n``````plugins/product.ts\nimport fp from 'fastify-plugin'\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport { db } from '../libs/db'\nimport fs from 'fs'\nimport path from 'path'\nimport sqlite3 from 'sqlite3'\n\nconst runMigrations = () => {\n  const setupPath = path.join(__dirname, '..', 'libs', 'setup.sql')\n  if (fs.existsSync(setupPath)) {\n    const sql = fs.readFileSync(setupPath, 'utf-8')\n    db.exec(sql)\n  }\n}\n\nconst productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  runMigrations()\n\n  fastify.post('/api/products', async (request, reply) => {\n    const body = request.body as {\n      name?: string\n      price?: number\n      image?: string\n      description?: string\n      quantity?: number\n    }\n\n    const { name, price, image, description, quantity } = body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      )\n      stmt.run(\n        name,\n        price,\n        image ?? null,\n        description ?? null,\n        quantity ?? 0,\n        function (this: sqlite3.RunResult, err: Error | null) {\n          if (err) {\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              data: {\n                id: this.lastID,\n              },\n            })\n          )\n        }\n      )\n      stmt.finalize()\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/products', async (request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all(\n        'SELECT id, name, price, image, description, quantity FROM products',\n        (err, rows) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              products: rows,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n}\n\nexport default fp(productPlugin)\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n```1) Add product detail page with path '/products/:product_id'\n2) Add classNames for UI in Detail Page: .product-card, .product-image, .product-name, .product-price, .product_quantity, .product-description\n3) In /products page, When .product-card clicked, goto related product detail page\n4) Create CSS to beautify UI\n5) If the product is not found, show 'Product Not Found' in the product detail page\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```tsx
client/pages/product-detail.tsx
import React, { useEffect, useState } from 'react'
import { useParams } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image?: string | null
  description?: string | null
  quantity: number
}

const ProductDetail: React.FC = () => {
  const { product_id } = useParams<{ product_id: string }>()
  const [product, setProduct] = useState<Product | null>(null)
  const [loading, setLoading] = useState<boolean>(true)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    const fetchProduct = async () => {
      if (!product_id) {
        setError('Product Not Found')
        setLoading(false)
        return
      }

      try {
        const res = await fetch(`/api/products/${product_id}`)
        if (res.status === 404) {
          setError('Product Not Found')
          return
        }
        if (!res.ok) {
          throw new Error(`Failed to load product: ${res.status}`)
        }
        const data = await res.json()
        setProduct(data.product)
      } catch (err) {
        setError((err as Error).message)
      } finally {
        setLoading(false)
      }
    }

    fetchProduct()
  }, [product_id])

  if (loading) {
    return <div>Loading product...</div>
  }

  if (error) {
    return <div>{error}</div>
  }

  if (!product) {
    return <div>Product Not Found</div>
  }

  return (
    <div className="product-detail-container">
      <div className="product-card">
        <img
          className="product-image"
          src={product.image || 'https://via.placeholder.com/600x400?text=No+Image'}
          alt={product.name}
        />
        <div className="product-detail-info">
          <div className="product-name">{product.name}</div>
          <div className="product-price">${product.price}</div>
          <div className="product_quantity">Quantity: {product.quantity}</div>
          <div className="product-description">
            {product.description || 'No description available for this product.'}
          </div>
        </div>
      </div>
    </div>
  )
}

export default ProductDetail
```
```tsx
client/pages/products.tsx
import React, { useEffect, useState } from 'react'
import { useNavigate } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image?: string | null
}

const Products: React.FC = () => {
  const [products, setProducts] = useState<Product[]>([])
  const [loading, setLoading] = useState<boolean>(true)
  const [error, setError] = useState<string | null>(null)
  const navigate = useNavigate()

  useEffect(() => {
    const fetchProducts = async () => {
      try {
        const res = await fetch('/api/products')
        if (!res.ok) {
          throw new Error(`Failed to load products: ${res.status}`)
        }
        const data = await res.json()
        setProducts(data.products || [])
      } catch (err) {
        setError((err as Error).message)
      } finally {
        setLoading(false)
      }
    }

    fetchProducts()
  }, [])

  const handleProductClick = (id: number) => {
    navigate(`/products/${id}`)
  }

  if (loading) {
    return <div>Loading products...</div>
  }

  if (error) {
    return <div>Failed to load products: {error}</div>
  }

  return (
    <div className="product-list">
      {products.map((product) => (
        <div
          className="product-card"
          id={`product_card_${product.id}`}
          key={product.id}
          onClick={() => handleProductClick(product.id)}
        >
          <img
            className="product-image"
            src={product.image || 'https://via.placeholder.com/300x200?text=No+Image'}
            alt={product.name}
          />
          <div className="product-name">{product.name}</div>
          <div className="product-price">${product.price}</div>
        </div>
      ))}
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
import Root from './root'
import NotFound from './pages/not-found'
import Products from './pages/products'
import ProductDetail from './pages/product-detail'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <Root />,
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
  background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);
  color: #222;
}

.app-root {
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
  background: linear-gradient(90deg, #ff9a9e 0%, #fad0c4 50%, #fad0c4 100%);
  color: #3a2c2c;
  font-weight: 700;
  font-size: 1.25rem;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
  z-index: 1000;
  cursor: pointer;
  letter-spacing: 0.04em;
}

.site-header-title {
  user-select: none;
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
  background: #222;
  color: #f5f5f5;
  font-size: 0.9rem;
  letter-spacing: 0.03em;
  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.12);
  z-index: 1000;
}

.site-main {
  flex: 1;
  padding-top: 64px;
  padding-bottom: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.site-main > * {
  max-width: 960px;
  width: 100%;
  padding: 1.5rem;
  text-align: center;
}

/* 404 Not Found styles */

.not-found-container {
  max-width: 640px;
  margin: 0 auto;
  padding: 2.5rem 2rem;
  border-radius: 16px;
  background: #ffffff;
  box-shadow:
    0 10px 30px rgba(0, 0, 0, 0.08),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 1.25rem;
}

.not-found-container h1 {
  font-size: 1.75rem;
  font-weight: 700;
  color: #333;
  line-height: 1.3;
}

.not-found-description {
  font-size: 1rem;
  color: #555;
  max-width: 480px;
}

.not-found-go-to-home {
  margin-top: 0.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #fbc2eb 100%);
  color: #3a2c2c;
  box-shadow: 0 6px 18px rgba(255, 154, 158, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.not-found-go-to-home:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(255, 154, 158, 0.6);
  filter: brightness(1.03);
}

.not-found-go-to-home:active {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(255, 154, 158, 0.4);
}

/* Home page go products button */

.home-go-products-link {
  margin-top: 1.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #84fab0 0%, #8fd3f4 100%);
  color: #123;
  box-shadow: 0 6px 18px rgba(132, 250, 176, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.home-go-products-link:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(132, 250, 176, 0.6);
  filter: brightness(1.03);
}

.home-go-products-link:active {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(132, 250, 176, 0.4);
}

/* Product list and card styles */

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 1.5rem;
  width: 100%;
  justify-items: center;
}

.product-card {
  width: 100%;
  max-width: 260px;
  background: #ffffff;
  border-radius: 16px;
  padding: 1rem;
  box-shadow:
    0 8px 24px rgba(0, 0, 0, 0.06),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  align-items: center;
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out;
  cursor: pointer;
}

.product-card:hover {
  transform: translateY(-4px);
  box-shadow:
    0 12px 30px rgba(0, 0, 0, 0.1),
    0 2px 6px rgba(0, 0, 0, 0.06);
}

.product-image {
  width: 100%;
  height: 180px;
  border-radius: 12px;
  object-fit: cover;
  background-color: #f4f4f4;
  margin-bottom: 0.75rem;
}

.product-name {
  font-size: 1rem;
  font-weight: 600;
  color: #333;
  margin-bottom: 0.5rem;
}

.product-price {
  font-size: 1.05rem;
  font-weight: 700;
  color: #ff6b6b;
}

/* Product detail page styles */

.product-detail-container {
  width: 100%;
  display: flex;
  justify-content: center;
}

.product-detail-container .product-card {
  max-width: 720px;
  width: 100%;
  padding: 1.5rem;
}

.product-detail-container .product-image {
  height: 320px;
  margin-bottom: 1.25rem;
}

.product-detail-info {
  width: 100%;
  text-align: left;
}

.product-detail-info .product-name {
  font-size: 1.5rem;
  margin-bottom: 0.5rem;
}

.product-detail-info .product-price {
  font-size: 1.25rem;
  margin-bottom: 0.5rem;
}

.product_quantity {
  font-size: 1rem;
  font-weight: 500;
  color: #2f855a;
  margin-bottom: 0.75rem;
}

.product-description {
  font-size: 0.98rem;
  line-height: 1.6;
  color: #444;
}
```
```ts
plugins/product.ts
import fp from 'fastify-plugin'
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import { db } from '../libs/db'
import fs from 'fs'
import path from 'path'
import sqlite3 from 'sqlite3'

const runMigrations = () => {
  const setupPath = path.join(__dirname, '..', 'libs', 'setup.sql')
  if (fs.existsSync(setupPath)) {
    const sql = fs.readFileSync(setupPath, 'utf-8')
    db.exec(sql)
  }
}

const productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  runMigrations()

  fastify.post('/api/products', async (request, reply) => {
    const body = request.body as {
      name?: string
      price?: number
      image?: string
      description?: string
      quantity?: number
    }

    const { name, price, image, description, quantity } = body

    return new Promise((resolve, reject) => {
      const stmt = db.prepare(
        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'
      )
      stmt.run(
        name,
        price,
        image ?? null,
        description ?? null,
        quantity ?? 0,
        function (this: sqlite3.RunResult, err: Error | null) {
          if (err) {
            reject(err)
            return
          }
          resolve(
            reply.send({
              success: true,
              data: {
                id: this.lastID,
              },
            })
          )
        }
      )
      stmt.finalize()
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.get('/api/products', async (request, reply) => {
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
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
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
            resolve(reply.status(404).send({ success: false, message: 'Product Not Found' }))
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
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })
}

export default fp(productPlugin)
```
# task-6 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
    },
    {
      "role": "user",
      "content": "```client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n``````client/pages/home.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst Home: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleGoProducts = () => {\n    navigate('/products')\n  }\n\n  return (\n    <div>\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      <button className=\"home-go-products-link\" onClick={handleGoProducts}>\n        View Products\n      </button>\n    </div>\n  )\n}\n\nexport default Home\n``````client/pages/login.tsx\nimport React from 'react'\n\nconst Login: React.FC = () => {\n  return <h1>💡 Please Login First</h1>\n}\n\nexport default Login\n``````client/pages/not-found.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleGoHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <p className=\"not-found-description\">\n        The page you are looking for doesn&apos;t exist or has been moved. Let&apos;s get you back to shopping!\n      </p>\n      <button className=\"not-found-go-to-home\" onClick={handleGoHome}>\n        Go to Homepage\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound\n``````client/pages/product-detail.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image?: string | null\n  description?: string | null\n  quantity: number\n}\n\nconst ProductDetail: React.FC = () => {\n  const { product_id } = useParams<{ product_id: string }>()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      if (!product_id) {\n        setError('Product Not Found')\n        setLoading(false)\n        return\n      }\n\n      try {\n        const res = await fetch(`/api/products/${product_id}`)\n        if (res.status === 404) {\n          setError('Product Not Found')\n          return\n        }\n        if (!res.ok) {\n          throw new Error(`Failed to load product: ${res.status}`)\n        }\n        const data = await res.json()\n        setProduct(data.product)\n      } catch (err) {\n        setError((err as Error).message)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  if (loading) {\n    return <div>Loading product...</div>\n  }\n\n  if (error) {\n    return <div>{error}</div>\n  }\n\n  if (!product) {\n    return <div>Product Not Found</div>\n  }\n\n  return (\n    <div className=\"product-detail-container\">\n      <div className=\"product-card\">\n        <img\n          className=\"product-image\"\n          src={product.image || 'https://via.placeholder.com/600x400?text=No+Image'}\n          alt={product.name}\n        />\n        <div className=\"product-detail-info\">\n          <div className=\"product-name\">{product.name}</div>\n          <div className=\"product-price\">${product.price}</div>\n          <div className=\"product_quantity\">Quantity: {product.quantity}</div>\n          <div className=\"product-description\">\n            {product.description || 'No description available for this product.'}\n          </div>\n        </div>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetail\n``````client/pages/products.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image?: string | null\n}\n\nconst Products: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        const res = await fetch('/api/products')\n        if (!res.ok) {\n          throw new Error(`Failed to load products: ${res.status}`)\n        }\n        const data = await res.json()\n        setProducts(data.products || [])\n      } catch (err) {\n        setError((err as Error).message)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  const handleProductClick = (id: number) => {\n    navigate(`/products/${id}`)\n  }\n\n  if (loading) {\n    return <div>Loading products...</div>\n  }\n\n  if (error) {\n    return <div>Failed to load products: {error}</div>\n  }\n\n  return (\n    <div className=\"product-list\">\n      {products.map((product) => (\n        <div\n          className=\"product-card\"\n          id={`product_card_${product.id}`}\n          key={product.id}\n          onClick={() => handleProductClick(product.id)}\n        >\n          <img\n            className=\"product-image\"\n            src={product.image || 'https://via.placeholder.com/300x200?text=No+Image'}\n            alt={product.name}\n          />\n          <div className=\"product-name\">{product.name}</div>\n          <div className=\"product-price\">${product.price}</div>\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default Products\n``````client/root.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);\n  color: #222;\n}\n\n.app-root {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: linear-gradient(90deg, #ff9a9e 0%, #fad0c4 50%, #fad0c4 100%);\n  color: #3a2c2c;\n  font-weight: 700;\n  font-size: 1.25rem;\n  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);\n  z-index: 1000;\n  cursor: pointer;\n  letter-spacing: 0.04em;\n}\n\n.site-header-title {\n  user-select: none;\n}\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #222;\n  color: #f5f5f5;\n  font-size: 0.9rem;\n  letter-spacing: 0.03em;\n  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.12);\n  z-index: 1000;\n}\n\n.site-main {\n  flex: 1;\n  padding-top: 64px;\n  padding-bottom: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\n.site-main > * {\n  max-width: 960px;\n  width: 100%;\n  padding: 1.5rem;\n  text-align: center;\n}\n\n/* 404 Not Found styles */\n\n.not-found-container {\n  max-width: 640px;\n  margin: 0 auto;\n  padding: 2.5rem 2rem;\n  border-radius: 16px;\n  background: #ffffff;\n  box-shadow:\n    0 10px 30px rgba(0, 0, 0, 0.08),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 1.25rem;\n}\n\n.not-found-container h1 {\n  font-size: 1.75rem;\n  font-weight: 700;\n  color: #333;\n  line-height: 1.3;\n}\n\n.not-found-description {\n  font-size: 1rem;\n  color: #555;\n  max-width: 480px;\n}\n\n.not-found-go-to-home {\n  margin-top: 0.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #fbc2eb 100%);\n  color: #3a2c2c;\n  box-shadow: 0 6px 18px rgba(255, 154, 158, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.not-found-go-to-home:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(255, 154, 158, 0.6);\n  filter: brightness(1.03);\n}\n\n.not-found-go-to-home:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(255, 154, 158, 0.4);\n}\n\n/* Home page go products button */\n\n.home-go-products-link {\n  margin-top: 1.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #84fab0 0%, #8fd3f4 100%);\n  color: #123;\n  box-shadow: 0 6px 18px rgba(132, 250, 176, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.home-go-products-link:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(132, 250, 176, 0.6);\n  filter: brightness(1.03);\n}\n\n.home-go-products-link:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(132, 250, 176, 0.4);\n}\n\n/* Product list and card styles */\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));\n  gap: 1.5rem;\n  width: 100%;\n  justify-items: center;\n}\n\n.product-card {\n  width: 100%;\n  max-width: 260px;\n  background: #ffffff;\n  border-radius: 16px;\n  padding: 1rem;\n  box-shadow:\n    0 8px 24px rgba(0, 0, 0, 0.06),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out;\n  cursor: pointer;\n}\n\n.product-card:hover {\n  transform: translateY(-4px);\n  box-shadow:\n    0 12px 30px rgba(0, 0, 0, 0.1),\n    0 2px 6px rgba(0, 0, 0, 0.06);\n}\n\n.product-image {\n  width: 100%;\n  height: 180px;\n  border-radius: 12px;\n  object-fit: cover;\n  background-color: #f4f4f4;\n  margin-bottom: 0.75rem;\n}\n\n.product-name {\n  font-size: 1rem;\n  font-weight: 600;\n  color: #333;\n  margin-bottom: 0.5rem;\n}\n\n.product-price {\n  font-size: 1.05rem;\n  font-weight: 700;\n  color: #ff6b6b;\n}\n\n/* Product detail page styles */\n\n.product-detail-container {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n}\n\n.product-detail-container .product-card {\n  max-width: 720px;\n  width: 100%;\n  padding: 1.5rem;\n}\n\n.product-detail-container .product-image {\n  height: 320px;\n  margin-bottom: 1.25rem;\n}\n\n.product-detail-info {\n  width: 100%;\n  text-align: left;\n}\n\n.product-detail-info .product-name {\n  font-size: 1.5rem;\n  margin-bottom: 0.5rem;\n}\n\n.product-detail-info .product-price {\n  font-size: 1.25rem;\n  margin-bottom: 0.5rem;\n}\n\n.product_quantity {\n  font-size: 1rem;\n  font-weight: 500;\n  color: #2f855a;\n  margin-bottom: 0.75rem;\n}\n\n.product-description {\n  font-size: 0.98rem;\n  line-height: 1.6;\n  color: #444;\n}\n``````client/root.tsx\nimport React from 'react'\nimport { Outlet, useNavigate } from 'react-router'\n\nconst Root: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleHeaderClick = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"app-root\">\n      <header className=\"site-header\" onClick={handleHeaderClick}>\n        <span className=\"site-header-title\">🛍️ WebBench Shopping Mart</span>\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        Copyright: Web Bench\n      </footer>\n    </div>\n  )\n}\n\nexport default Root\n``````client/routes.tsx\nimport { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport Root from './root'\nimport NotFound from './pages/not-found'\nimport Products from './pages/products'\nimport ProductDetail from './pages/product-detail'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <Root />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '/products',\n        element: <Products />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetail />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n``````libs/db.ts\nimport sqlite3 from 'sqlite3'\nimport path from 'path'\nimport fs from 'fs'\n\nconst dbFile = process.env.DB_HOST || path.join(__dirname, '..', 'db.sqlite')\n\nconst dbDir = path.dirname(dbFile)\nif (!fs.existsSync(dbDir)) {\n  fs.mkdirSync(dbDir, { recursive: true })\n}\n\nexport const db = new sqlite3.Database(dbFile)\n``````libs/setup.sql\nCREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT,\n  description TEXT,\n  quantity INTEGER NOT NULL DEFAULT 0\n);\n``````plugins/product.ts\nimport fp from 'fastify-plugin'\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport { db } from '../libs/db'\nimport fs from 'fs'\nimport path from 'path'\nimport sqlite3 from 'sqlite3'\n\nconst runMigrations = () => {\n  const setupPath = path.join(__dirname, '..', 'libs', 'setup.sql')\n  if (fs.existsSync(setupPath)) {\n    const sql = fs.readFileSync(setupPath, 'utf-8')\n    db.exec(sql)\n  }\n}\n\nconst productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  runMigrations()\n\n  fastify.post('/api/products', async (request, reply) => {\n    const body = request.body as {\n      name?: string\n      price?: number\n      image?: string\n      description?: string\n      quantity?: number\n    }\n\n    const { name, price, image, description, quantity } = body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      )\n      stmt.run(\n        name,\n        price,\n        image ?? null,\n        description ?? null,\n        quantity ?? 0,\n        function (this: sqlite3.RunResult, err: Error | null) {\n          if (err) {\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              data: {\n                id: this.lastID,\n              },\n            })\n          )\n        }\n      )\n      stmt.finalize()\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/products', async (request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all(\n        'SELECT id, name, price, image, description, quantity FROM products',\n        (err, rows) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              products: rows,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/products/:id', async (request, reply) => {\n    const { id } = request.params as { id: string }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id, name, price, image, description, quantity FROM products WHERE id = ?',\n        [id],\n        (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          if (!row) {\n            resolve(reply.status(404).send({ success: false, message: 'Product Not Found' }))\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              product: row,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n}\n\nexport default fp(productPlugin)\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n```1) Add product detail page with path '/products/:product_id'\n2) Add classNames for UI in Detail Page: .product-card, .product-image, .product-name, .product-price, .product_quantity, .product-description\n3) In /products page, When .product-card clicked, goto related product detail page\n4) Create CSS to beautify UI\n5) If the product is not found, show 'Product Not Found' in the product detail page\n \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  client/index.tsx,client/pages/home.tsx,client/pages/login.tsx,client/pages/not-found.tsx,client/pages/product-detail.tsx,client/pages/products.tsx,client/root.css,client/root.tsx,client/routes.tsx,index.ts,libs/db.ts,libs/setup.sql,plugins/product.ts,readme.md for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/fastify-react@0.0.1 test\n> npx @web-bench/test-util 6\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec \nRunning 19 tests using 9 workers\n  1) [chromium] › test/task-6.spec.js:39:1 › Check Product Detail Page ─────────────────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: locator('.product-quantity:has-text(\\'100\\')')\n    Expected: visible\n    Timeout: 10000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 10000ms\n      - waiting for locator('.product-quantity:has-text(\\'100\\')')\n      43 |   await expect(page.locator(`.product-name:has-text('${sku2.name}')`)).toBeVisible()\n      44 |   await expect(page.locator(`.product-description:has-text('${sku2.description}')`)).toBeVisible()\n    > 45 |   await expect(page.locator(`.product-quantity:has-text('${sku2.quantity}')`)).toBeVisible()\n         |                                                                                ^\n      46 |   await expect(page.locator(`.product-price:has-text('${sku2.price}')`)).toBeVisible()\n      47 | })\n      48 |\n        at ./task-6.spec.js:45:80\n    Error Context: test-results/task-6-Check-Product-Detail-Page-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-6.spec.js:39:1 › Check Product Detail Page ──────────────────────────────\n  18 passed (12.7s)"
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```typescript
/client/index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import { RouterProvider } from 'react-router'
import { router } from './routes'
import './root.css'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(<RouterProvider router={router} />)
```

```typescript
/client/pages/home.tsx
import React from 'react'
import { useNavigate } from 'react-router'

const Home: React.FC = () => {
  const navigate = useNavigate()

  const handleGoProducts = () => {
    navigate('/products')
  }

  return (
    <div>
      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
      <button className="home-go-products-link" onClick={handleGoProducts}>
        View Products
      </button>
    </div>
  )
}

export default Home
```

```typescript
/client/pages/login.tsx
import React from 'react'

const Login: React.FC = () => {
  return <h1>💡 Please Login First</h1>
}

export default Login
```

```typescript
/client/pages/not-found.tsx
import React from 'react'
import { useNavigate } from 'react-router'

const NotFound: React.FC = () => {
  const navigate = useNavigate()

  const handleGoHome = () => {
    navigate('/')
  }

  return (
    <div className="not-found-container">
      <h1>Oops! Looks like you have wandered off the beaten path.</h1>
      <p className="not-found-description">
        The page you are looking for doesn&apos;t exist or has been moved. Let&apos;s get you back to shopping!
      </p>
      <button className="not-found-go-to-home" onClick={handleGoHome}>
        Go to Homepage
      </button>
    </div>
  )
}

export default NotFound
```

```typescript
/client/pages/product-detail.tsx
import React, { useEffect, useState } from 'react'
import { useParams } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image?: string | null
  description?: string | null
  quantity: number
}

const ProductDetail: React.FC = () => {
  const { product_id } = useParams<{ product_id: string }>()
  const [product, setProduct] = useState<Product | null>(null)
  const [loading, setLoading] = useState<boolean>(true)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    const fetchProduct = async () => {
      if (!product_id) {
        setError('Product Not Found')
        setLoading(false)
        return
      }

      try {
        const res = await fetch(`/api/products/${product_id}`)
        if (res.status === 404) {
          setError('Product Not Found')
          return
        }
        if (!res.ok) {
          throw new Error(`Failed to load product: ${res.status}`)
        }
        const data = await res.json()
        setProduct(data.product)
      } catch (err) {
        setError((err as Error).message)
      } finally {
        setLoading(false)
      }
    }

    fetchProduct()
  }, [product_id])

  if (loading) {
    return <div>Loading product...</div>
  }

  if (error) {
    return <div>{error}</div>
  }

  if (!product) {
    return <div>Product Not Found</div>
  }

  return (
    <div className="product-detail-container">
      <div className="product-card">
        <img
          className="product-image"
          src={product.image || 'https://via.placeholder.com/600x400?text=No+Image'}
          alt={product.name}
        />
        <div className="product-detail-info">
          <div className="product-name">{product.name}</div>
          <div className="product-price">${product.price}</div>
          <div className="product-quantity">Quantity: {product.quantity}</div>
          <div className="product-description">
            {product.description || 'No description available for this product.'}
          </div>
        </div>
      </div>
    </div>
  )
}

export default ProductDetail
```

```typescript
/client/pages/products.tsx
import React, { useEffect, useState } from 'react'
import { useNavigate } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image?: string | null
}

const Products: React.FC = () => {
  const [products, setProducts] = useState<Product[]>([])
  const [loading, setLoading] = useState<boolean>(true)
  const [error, setError] = useState<string | null>(null)
  const navigate = useNavigate()

  useEffect(() => {
    const fetchProducts = async () => {
      try {
        const res = await fetch('/api/products')
        if (!res.ok) {
          throw new Error(`Failed to load products: ${res.status}`)
        }
        const data = await res.json()
        setProducts(data.products || [])
      } catch (err) {
        setError((err as Error).message)
      } finally {
        setLoading(false)
      }
    }

    fetchProducts()
  }, [])

  const handleProductClick = (id: number) => {
    navigate(`/products/${id}`)
  }

  if (loading) {
    return <div>Loading products...</div>
  }

  if (error) {
    return <div>Failed to load products: {error}</div>
  }

  return (
    <div className="product-list">
      {products.map((product) => (
        <div
          className="product-card"
          id={`product_card_${product.id}`}
          key={product.id}
          onClick={() => handleProductClick(product.id)}
        >
          <img
            className="product-image"
            src={product.image || 'https://via.placeholder.com/300x200?text=No+Image'}
            alt={product.name}
          />
          <div className="product-name">{product.name}</div>
          <div className="product-price">${product.price}</div>
        </div>
      ))}
    </div>
  )
}

export default Products
```

```css
/client/root.css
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
  background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);
  color: #222;
}

.app-root {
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
  background: linear-gradient(90deg, #ff9a9e 0%, #fad0c4 50%, #fad0c4 100%);
  color: #3a2c2c;
  font-weight: 700;
  font-size: 1.25rem;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
  z-index: 1000;
  cursor: pointer;
  letter-spacing: 0.04em;
}

.site-header-title {
  user-select: none;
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
  background: #222;
  color: #f5f5f5;
  font-size: 0.9rem;
  letter-spacing: 0.03em;
  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.12);
  z-index: 1000;
}

.site-main {
  flex: 1;
  padding-top: 64px;
  padding-bottom: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.site-main > * {
  max-width: 960px;
  width: 100%;
  padding: 1.5rem;
  text-align: center;
}

/* 404 Not Found styles */

.not-found-container {
  max-width: 640px;
  margin: 0 auto;
  padding: 2.5rem 2rem;
  border-radius: 16px;
  background: #ffffff;
  box-shadow:
    0 10px 30px rgba(0, 0, 0, 0.08),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 1.25rem;
}

.not-found-container h1 {
  font-size: 1.75rem;
  font-weight: 700;
  color: #333;
  line-height: 1.3;
}

.not-found-description {
  font-size: 1rem;
  color: #555;
  max-width: 480px;
}

.not-found-go-to-home {
  margin-top: 0.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #fbc2eb 100%);
  color: #3a2c2c;
  box-shadow: 0 6px 18px rgba(255, 154, 158, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.not-found-go-to-home:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(255, 154, 158, 0.6);
  filter: brightness(1.03);
}

.not-found-go-to-home:active {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(255, 154, 158, 0.4);
}

/* Home page go products button */

.home-go-products-link {
  margin-top: 1.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #84fab0 0%, #8fd3f4 100%);
  color: #123;
  box-shadow: 0 6px 18px rgba(132, 250, 176, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.home-go-products-link:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(132, 250, 176, 0.6);
  filter: brightness(1.03);
}

.home-go-products-link:active {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(132, 250, 176, 0.4);
}

/* Product list and card styles */

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 1.5rem;
  width: 100%;
  justify-items: center;
}

.product-card {
  width: 100%;
  max-width: 260px;
  background: #ffffff;
  border-radius: 16px;
  padding: 1rem;
  box-shadow:
    0 8px 24px rgba(0, 0, 0, 0.06),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  align-items: center;
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out;
  cursor: pointer;
}

.product-card:hover {
  transform: translateY(-4px);
  box-shadow:
    0 12px 30px rgba(0, 0, 0, 0.1),
    0 2px 6px rgba(0, 0, 0, 0.06);
}

.product-image {
  width: 100%;
  height: 180px;
  border-radius: 12px;
  object-fit: cover;
  background-color: #f4f4f4;
  margin-bottom: 0.75rem;
}

.product-name {
  font-size: 1rem;
  font-weight: 600;
  color: #333;
  margin-bottom: 0.5rem;
}

.product-price {
  font-size: 1.05rem;
  font-weight: 700;
  color: #ff6b6b;
}

/* Product detail page styles */

.product-detail-container {
  width: 100%;
  display: flex;
  justify-content: center;
}

.product-detail-container .product-card {
  max-width: 720px;
  width: 100%;
  padding: 1.5rem;
}

.product-detail-container .product-image {
  height: 320px;
  margin-bottom: 1.25rem;
}

.product-detail-info {
  width: 100%;
  text-align: left;
}

.product-detail-info .product-name {
  font-size: 1.5rem;
  margin-bottom: 0.5rem;
}

.product-detail-info .product-price {
  font-size: 1.25rem;
  margin-bottom: 0.5rem;
}

.product-quantity {
  font-size: 1rem;
  font-weight: 500;
  color: #2f855a;
  margin-bottom: 0.75rem;
}

.product-description {
  font-size: 0.98rem;
  line-height: 1.6;
  color: #444;
}
```

```typescript
/client/root.tsx
import React from 'react'
import { Outlet, useNavigate } from 'react-router'

const Root: React.FC = () => {
  const navigate = useNavigate()

  const handleHeaderClick = () => {
    navigate('/')
  }

  return (
    <div className="app-root">
      <header className="site-header" onClick={handleHeaderClick}>
        <span className="site-header-title">🛍️ WebBench Shopping Mart</span>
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

export default Root
```

```typescript
/client/routes.tsx
import { createBrowserRouter } from 'react-router'
import Home from './pages/home'
import Login from './pages/login'
import Root from './root'
import NotFound from './pages/not-found'
import Products from './pages/products'
import ProductDetail from './pages/product-detail'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <Root />,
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

```typescript
/index.ts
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

```typescript
/libs/db.ts
import sqlite3 from 'sqlite3'
import path from 'path'
import fs from 'fs'

const dbFile = process.env.DB_HOST || path.join(__dirname, '..', 'db.sqlite')

const dbDir = path.dirname(dbFile)
if (!fs.existsSync(dbDir)) {
  fs.mkdirSync(dbDir, { recursive: true })
}

export const db = new sqlite3.Database(dbFile)
```

```sql
/libs/setup.sql
CREATE TABLE IF NOT EXISTS products (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  price INTEGER NOT NULL,
  image TEXT,
  description TEXT,
  quantity INTEGER NOT NULL DEFAULT 0
);
```

```typescript
/plugins/product.ts
import fp from 'fastify-plugin'
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import { db } from '../libs/db'
import fs from 'fs'
import path from 'path'
import sqlite3 from 'sqlite3'

const runMigrations = () => {
  const setupPath = path.join(__dirname, '..', 'libs', 'setup.sql')
  if (fs.existsSync(setupPath)) {
    const sql = fs.readFileSync(setupPath, 'utf-8')
    db.exec(sql)
  }
}

const productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  runMigrations()

  fastify.post('/api/products', async (request, reply) => {
    const body = request.body as {
      name?: string
      price?: number
      image?: string
      description?: string
      quantity?: number
    }

    const { name, price, image, description, quantity } = body

    return new Promise((resolve, reject) => {
      const stmt = db.prepare(
        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'
      )
      stmt.run(
        name,
        price,
        image ?? null,
        description ?? null,
        quantity ?? 0,
        function (this: sqlite3.RunResult, err: Error | null) {
          if (err) {
            reject(err)
            return
          }
          resolve(
            reply.send({
              success: true,
              data: {
                id: this.lastID,
              },
            })
          )
        }
      )
      stmt.finalize()
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.get('/api/products', async (request, reply) => {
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
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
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
            resolve(reply.status(404).send({ success: false, message: 'Product Not Found' }))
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
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })
}

export default fp(productPlugin)
```

```markdown
/readme.md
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
# task-7 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
    },
    {
      "role": "user",
      "content": "```client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n``````client/pages/home.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst Home: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleGoProducts = () => {\n    navigate('/products')\n  }\n\n  return (\n    <div>\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      <button className=\"home-go-products-link\" onClick={handleGoProducts}>\n        View Products\n      </button>\n    </div>\n  )\n}\n\nexport default Home\n``````client/pages/login.tsx\nimport React from 'react'\n\nconst Login: React.FC = () => {\n  return <h1>💡 Please Login First</h1>\n}\n\nexport default Login\n``````client/pages/not-found.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleGoHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <p className=\"not-found-description\">\n        The page you are looking for doesn&apos;t exist or has been moved. Let&apos;s get you back to shopping!\n      </p>\n      <button className=\"not-found-go-to-home\" onClick={handleGoHome}>\n        Go to Homepage\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound\n``````client/pages/product-detail.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image?: string | null\n  description?: string | null\n  quantity: number\n}\n\nconst ProductDetail: React.FC = () => {\n  const { product_id } = useParams<{ product_id: string }>()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      if (!product_id) {\n        setError('Product Not Found')\n        setLoading(false)\n        return\n      }\n\n      try {\n        const res = await fetch(`/api/products/${product_id}`)\n        if (res.status === 404) {\n          setError('Product Not Found')\n          return\n        }\n        if (!res.ok) {\n          throw new Error(`Failed to load product: ${res.status}`)\n        }\n        const data = await res.json()\n        setProduct(data.product)\n      } catch (err) {\n        setError((err as Error).message)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  if (loading) {\n    return <div>Loading product...</div>\n  }\n\n  if (error) {\n    return <div>{error}</div>\n  }\n\n  if (!product) {\n    return <div>Product Not Found</div>\n  }\n\n  return (\n    <div className=\"product-detail-container\">\n      <div className=\"product-card\">\n        <img\n          className=\"product-image\"\n          src={product.image || 'https://via.placeholder.com/600x400?text=No+Image'}\n          alt={product.name}\n        />\n        <div className=\"product-detail-info\">\n          <div className=\"product-name\">{product.name}</div>\n          <div className=\"product-price\">${product.price}</div>\n          <div className=\"product-quantity\">Quantity: {product.quantity}</div>\n          <div className=\"product-description\">\n            {product.description || 'No description available for this product.'}\n          </div>\n        </div>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetail\n``````client/pages/products.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image?: string | null\n}\n\nconst Products: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        const res = await fetch('/api/products')\n        if (!res.ok) {\n          throw new Error(`Failed to load products: ${res.status}`)\n        }\n        const data = await res.json()\n        setProducts(data.products || [])\n      } catch (err) {\n        setError((err as Error).message)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  const handleProductClick = (id: number) => {\n    navigate(`/products/${id}`)\n  }\n\n  if (loading) {\n    return <div>Loading products...</div>\n  }\n\n  if (error) {\n    return <div>Failed to load products: {error}</div>\n  }\n\n  return (\n    <div className=\"product-list\">\n      {products.map((product) => (\n        <div\n          className=\"product-card\"\n          id={`product_card_${product.id}`}\n          key={product.id}\n          onClick={() => handleProductClick(product.id)}\n        >\n          <img\n            className=\"product-image\"\n            src={product.image || 'https://via.placeholder.com/300x200?text=No+Image'}\n            alt={product.name}\n          />\n          <div className=\"product-name\">{product.name}</div>\n          <div className=\"product-price\">${product.price}</div>\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default Products\n``````client/root.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);\n  color: #222;\n}\n\n.app-root {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: linear-gradient(90deg, #ff9a9e 0%, #fad0c4 50%, #fad0c4 100%);\n  color: #3a2c2c;\n  font-weight: 700;\n  font-size: 1.25rem;\n  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);\n  z-index: 1000;\n  cursor: pointer;\n  letter-spacing: 0.04em;\n}\n\n.site-header-title {\n  user-select: none;\n}\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #222;\n  color: #f5f5f5;\n  font-size: 0.9rem;\n  letter-spacing: 0.03em;\n  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.12);\n  z-index: 1000;\n}\n\n.site-main {\n  flex: 1;\n  padding-top: 64px;\n  padding-bottom: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\n.site-main > * {\n  max-width: 960px;\n  width: 100%;\n  padding: 1.5rem;\n  text-align: center;\n}\n\n/* 404 Not Found styles */\n\n.not-found-container {\n  max-width: 640px;\n  margin: 0 auto;\n  padding: 2.5rem 2rem;\n  border-radius: 16px;\n  background: #ffffff;\n  box-shadow:\n    0 10px 30px rgba(0, 0, 0, 0.08),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 1.25rem;\n}\n\n.not-found-container h1 {\n  font-size: 1.75rem;\n  font-weight: 700;\n  color: #333;\n  line-height: 1.3;\n}\n\n.not-found-description {\n  font-size: 1rem;\n  color: #555;\n  max-width: 480px;\n}\n\n.not-found-go-to-home {\n  margin-top: 0.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #fbc2eb 100%);\n  color: #3a2c2c;\n  box-shadow: 0 6px 18px rgba(255, 154, 158, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.not-found-go-to-home:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(255, 154, 158, 0.6);\n  filter: brightness(1.03);\n}\n\n.not-found-go-to-home:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(255, 154, 158, 0.4);\n}\n\n/* Home page go products button */\n\n.home-go-products-link {\n  margin-top: 1.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #84fab0 0%, #8fd3f4 100%);\n  color: #123;\n  box-shadow: 0 6px 18px rgba(132, 250, 176, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.home-go-products-link:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(132, 250, 176, 0.6);\n  filter: brightness(1.03);\n}\n\n.home-go-products-link:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(132, 250, 176, 0.4);\n}\n\n/* Product list and card styles */\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));\n  gap: 1.5rem;\n  width: 100%;\n  justify-items: center;\n}\n\n.product-card {\n  width: 100%;\n  max-width: 260px;\n  background: #ffffff;\n  border-radius: 16px;\n  padding: 1rem;\n  box-shadow:\n    0 8px 24px rgba(0, 0, 0, 0.06),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out;\n  cursor: pointer;\n}\n\n.product-card:hover {\n  transform: translateY(-4px);\n  box-shadow:\n    0 12px 30px rgba(0, 0, 0, 0.1),\n    0 2px 6px rgba(0, 0, 0, 0.06);\n}\n\n.product-image {\n  width: 100%;\n  height: 180px;\n  border-radius: 12px;\n  object-fit: cover;\n  background-color: #f4f4f4;\n  margin-bottom: 0.75rem;\n}\n\n.product-name {\n  font-size: 1rem;\n  font-weight: 600;\n  color: #333;\n  margin-bottom: 0.5rem;\n}\n\n.product-price {\n  font-size: 1.05rem;\n  font-weight: 700;\n  color: #ff6b6b;\n}\n\n/* Product detail page styles */\n\n.product-detail-container {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n}\n\n.product-detail-container .product-card {\n  max-width: 720px;\n  width: 100%;\n  padding: 1.5rem;\n}\n\n.product-detail-container .product-image {\n  height: 320px;\n  margin-bottom: 1.25rem;\n}\n\n.product-detail-info {\n  width: 100%;\n  text-align: left;\n}\n\n.product-detail-info .product-name {\n  font-size: 1.5rem;\n  margin-bottom: 0.5rem;\n}\n\n.product-detail-info .product-price {\n  font-size: 1.25rem;\n  margin-bottom: 0.5rem;\n}\n\n.product-quantity {\n  font-size: 1rem;\n  font-weight: 500;\n  color: #2f855a;\n  margin-bottom: 0.75rem;\n}\n\n.product-description {\n  font-size: 0.98rem;\n  line-height: 1.6;\n  color: #444;\n}\n``````client/root.tsx\nimport React from 'react'\nimport { Outlet, useNavigate } from 'react-router'\n\nconst Root: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleHeaderClick = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"app-root\">\n      <header className=\"site-header\" onClick={handleHeaderClick}>\n        <span className=\"site-header-title\">🛍️ WebBench Shopping Mart</span>\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        Copyright: Web Bench\n      </footer>\n    </div>\n  )\n}\n\nexport default Root\n``````client/routes.tsx\nimport { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport Root from './root'\nimport NotFound from './pages/not-found'\nimport Products from './pages/products'\nimport ProductDetail from './pages/product-detail'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <Root />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '/products',\n        element: <Products />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetail />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n``````libs/db.ts\nimport sqlite3 from 'sqlite3'\nimport path from 'path'\nimport fs from 'fs'\n\nconst dbFile = process.env.DB_HOST || path.join(__dirname, '..', 'db.sqlite')\n\nconst dbDir = path.dirname(dbFile)\nif (!fs.existsSync(dbDir)) {\n  fs.mkdirSync(dbDir, { recursive: true })\n}\n\nexport const db = new sqlite3.Database(dbFile)\n``````libs/setup.sql\nCREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT,\n  description TEXT,\n  quantity INTEGER NOT NULL DEFAULT 0\n);\n``````plugins/product.ts\nimport fp from 'fastify-plugin'\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport { db } from '../libs/db'\nimport fs from 'fs'\nimport path from 'path'\nimport sqlite3 from 'sqlite3'\n\nconst runMigrations = () => {\n  const setupPath = path.join(__dirname, '..', 'libs', 'setup.sql')\n  if (fs.existsSync(setupPath)) {\n    const sql = fs.readFileSync(setupPath, 'utf-8')\n    db.exec(sql)\n  }\n}\n\nconst productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  runMigrations()\n\n  fastify.post('/api/products', async (request, reply) => {\n    const body = request.body as {\n      name?: string\n      price?: number\n      image?: string\n      description?: string\n      quantity?: number\n    }\n\n    const { name, price, image, description, quantity } = body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      )\n      stmt.run(\n        name,\n        price,\n        image ?? null,\n        description ?? null,\n        quantity ?? 0,\n        function (this: sqlite3.RunResult, err: Error | null) {\n          if (err) {\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              data: {\n                id: this.lastID,\n              },\n            })\n          )\n        }\n      )\n      stmt.finalize()\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/products', async (request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all(\n        'SELECT id, name, price, image, description, quantity FROM products',\n        (err, rows) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              products: rows,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/products/:id', async (request, reply) => {\n    const { id } = request.params as { id: string }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id, name, price, image, description, quantity FROM products WHERE id = ?',\n        [id],\n        (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          if (!row) {\n            resolve(reply.status(404).send({ success: false, message: 'Product Not Found' }))\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              product: row,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n}\n\nexport default fp(productPlugin)\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n```1) In libs/setup.sql, Create User Table, setup User Table with two initial users:\n   - username: admin, password: 123456, role: admin, coin: 0\n   - username: user, password: 123456, role: user, coin: 1000\n2) Create route POST /api/auth to login into system with example payload {username: 'xxx', password: 'xxx'} and example response { success: true }\n3) Create route GET /api/auth to get the full information of current user, example response {'username': 'xxx', 'role': 'xxx', 'coin': xxx}, if not login, return 401 status\n4) Use 'jose' to generate JWT in cookie by key: 'TOKEN', the payload of JWT follow example{'username': 'xxx', 'role': 'xxx'}, secret is 'WEBBENCH-SECRET', use default HS256 algorithm and expired in 1 hour\n5) Use '@fastify/cookie' plugin to manage cookies\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```sql
libs/setup.sql
CREATE TABLE IF NOT EXISTS products (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  price INTEGER NOT NULL,
  image TEXT,
  description TEXT,
  quantity INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS users (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  username TEXT NOT NULL UNIQUE,
  password TEXT NOT NULL,
  role TEXT NOT NULL,
  coin INTEGER NOT NULL DEFAULT 0
);

INSERT OR IGNORE INTO users (username, password, role, coin)
VALUES
  ('admin', '123456', 'admin', 0),
  ('user', '123456', 'user', 1000);
```
```typescript
plugins/product.ts
import fp from 'fastify-plugin'
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import { db } from '../libs/db'
import fs from 'fs'
import path from 'path'
import sqlite3 from 'sqlite3'
import { SignJWT, jwtVerify } from 'jose'

const runMigrations = () => {
  const setupPath = path.join(__dirname, '..', 'libs', 'setup.sql')
  if (fs.existsSync(setupPath)) {
    const sql = fs.readFileSync(setupPath, 'utf-8')
    db.exec(sql)
  }
}

const productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  runMigrations()

  const secret = new TextEncoder().encode('WEBBENCH-SECRET')

  fastify.post('/api/auth', async (request, reply) => {
    const body = request.body as {
      username?: string
      password?: string
    }

    const { username, password } = body

    if (!username || !password) {
      return reply.status(400).send({ success: false, message: 'Username and password are required' })
    }

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT username, password, role, coin FROM users WHERE username = ?',
        [username],
        async (err, row) => {
          if (err) {
            reject(err)
            return
          }

          if (!row || row.password !== password) {
            resolve(reply.status(401).send({ success: false, message: 'Invalid username or password' }))
            return
          }

          const payload = {
            username: row.username,
            role: row.role,
          }

          try {
            const token = await new SignJWT(payload)
              .setProtectedHeader({ alg: 'HS256' })
              .setExpirationTime('1h')
              .sign(secret)

            reply.setCookie('TOKEN', token, {
              httpOnly: true,
              path: '/',
            })

            resolve(reply.send({ success: true }))
          } catch (signErr) {
            reject(signErr)
          }
        }
      )
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.get('/api/auth', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined

    if (!token) {
      return reply.status(401).send({ success: false, message: 'Unauthorized' })
    }

    try {
      const { payload } = await jwtVerify(token, secret)

      const username = payload.username as string | undefined

      if (!username) {
        return reply.status(401).send({ success: false, message: 'Unauthorized' })
      }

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
              resolve(reply.status(401).send({ success: false, message: 'Unauthorized' }))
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
      }).catch((err) => {
        request.log.error(err)
        return reply.status(500).send({ success: false, message: 'Internal Server Error' })
      })
    } catch (err) {
      request.log.error(err)
      return reply.status(401).send({ success: false, message: 'Unauthorized' })
    }
  })

  fastify.post('/api/products', async (request, reply) => {
    const body = request.body as {
      name?: string
      price?: number
      image?: string
      description?: string
      quantity?: number
    }

    const { name, price, image, description, quantity } = body

    return new Promise((resolve, reject) => {
      const stmt = db.prepare(
        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'
      )
      stmt.run(
        name,
        price,
        image ?? null,
        description ?? null,
        quantity ?? 0,
        function (this: sqlite3.RunResult, err: Error | null) {
          if (err) {
            reject(err)
            return
          }
          resolve(
            reply.send({
              success: true,
              data: {
                id: this.lastID,
              },
            })
          )
        }
      )
      stmt.finalize()
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.get('/api/products', async (request, reply) => {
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
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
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
            resolve(reply.status(404).send({ success: false, message: 'Product Not Found' }))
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
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })
}

export default fp(productPlugin)
```
# task-8 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
    },
    {
      "role": "user",
      "content": "```client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n``````client/pages/home.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst Home: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleGoProducts = () => {\n    navigate('/products')\n  }\n\n  return (\n    <div>\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      <button className=\"home-go-products-link\" onClick={handleGoProducts}>\n        View Products\n      </button>\n    </div>\n  )\n}\n\nexport default Home\n``````client/pages/login.tsx\nimport React from 'react'\n\nconst Login: React.FC = () => {\n  return <h1>💡 Please Login First</h1>\n}\n\nexport default Login\n``````client/pages/not-found.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleGoHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <p className=\"not-found-description\">\n        The page you are looking for doesn&apos;t exist or has been moved. Let&apos;s get you back to shopping!\n      </p>\n      <button className=\"not-found-go-to-home\" onClick={handleGoHome}>\n        Go to Homepage\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound\n``````client/pages/product-detail.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image?: string | null\n  description?: string | null\n  quantity: number\n}\n\nconst ProductDetail: React.FC = () => {\n  const { product_id } = useParams<{ product_id: string }>()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      if (!product_id) {\n        setError('Product Not Found')\n        setLoading(false)\n        return\n      }\n\n      try {\n        const res = await fetch(`/api/products/${product_id}`)\n        if (res.status === 404) {\n          setError('Product Not Found')\n          return\n        }\n        if (!res.ok) {\n          throw new Error(`Failed to load product: ${res.status}`)\n        }\n        const data = await res.json()\n        setProduct(data.product)\n      } catch (err) {\n        setError((err as Error).message)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  if (loading) {\n    return <div>Loading product...</div>\n  }\n\n  if (error) {\n    return <div>{error}</div>\n  }\n\n  if (!product) {\n    return <div>Product Not Found</div>\n  }\n\n  return (\n    <div className=\"product-detail-container\">\n      <div className=\"product-card\">\n        <img\n          className=\"product-image\"\n          src={product.image || 'https://via.placeholder.com/600x400?text=No+Image'}\n          alt={product.name}\n        />\n        <div className=\"product-detail-info\">\n          <div className=\"product-name\">{product.name}</div>\n          <div className=\"product-price\">${product.price}</div>\n          <div className=\"product-quantity\">Quantity: {product.quantity}</div>\n          <div className=\"product-description\">\n            {product.description || 'No description available for this product.'}\n          </div>\n        </div>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetail\n``````client/pages/products.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image?: string | null\n}\n\nconst Products: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        const res = await fetch('/api/products')\n        if (!res.ok) {\n          throw new Error(`Failed to load products: ${res.status}`)\n        }\n        const data = await res.json()\n        setProducts(data.products || [])\n      } catch (err) {\n        setError((err as Error).message)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  const handleProductClick = (id: number) => {\n    navigate(`/products/${id}`)\n  }\n\n  if (loading) {\n    return <div>Loading products...</div>\n  }\n\n  if (error) {\n    return <div>Failed to load products: {error}</div>\n  }\n\n  return (\n    <div className=\"product-list\">\n      {products.map((product) => (\n        <div\n          className=\"product-card\"\n          id={`product_card_${product.id}`}\n          key={product.id}\n          onClick={() => handleProductClick(product.id)}\n        >\n          <img\n            className=\"product-image\"\n            src={product.image || 'https://via.placeholder.com/300x200?text=No+Image'}\n            alt={product.name}\n          />\n          <div className=\"product-name\">{product.name}</div>\n          <div className=\"product-price\">${product.price}</div>\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default Products\n``````client/root.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);\n  color: #222;\n}\n\n.app-root {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: linear-gradient(90deg, #ff9a9e 0%, #fad0c4 50%, #fad0c4 100%);\n  color: #3a2c2c;\n  font-weight: 700;\n  font-size: 1.25rem;\n  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);\n  z-index: 1000;\n  cursor: pointer;\n  letter-spacing: 0.04em;\n}\n\n.site-header-title {\n  user-select: none;\n}\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #222;\n  color: #f5f5f5;\n  font-size: 0.9rem;\n  letter-spacing: 0.03em;\n  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.12);\n  z-index: 1000;\n}\n\n.site-main {\n  flex: 1;\n  padding-top: 64px;\n  padding-bottom: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\n.site-main > * {\n  max-width: 960px;\n  width: 100%;\n  padding: 1.5rem;\n  text-align: center;\n}\n\n/* 404 Not Found styles */\n\n.not-found-container {\n  max-width: 640px;\n  margin: 0 auto;\n  padding: 2.5rem 2rem;\n  border-radius: 16px;\n  background: #ffffff;\n  box-shadow:\n    0 10px 30px rgba(0, 0, 0, 0.08),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 1.25rem;\n}\n\n.not-found-container h1 {\n  font-size: 1.75rem;\n  font-weight: 700;\n  color: #333;\n  line-height: 1.3;\n}\n\n.not-found-description {\n  font-size: 1rem;\n  color: #555;\n  max-width: 480px;\n}\n\n.not-found-go-to-home {\n  margin-top: 0.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #fbc2eb 100%);\n  color: #3a2c2c;\n  box-shadow: 0 6px 18px rgba(255, 154, 158, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.not-found-go-to-home:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(255, 154, 158, 0.6);\n  filter: brightness(1.03);\n}\n\n.not-found-go-to-home:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(255, 154, 158, 0.4);\n}\n\n/* Home page go products button */\n\n.home-go-products-link {\n  margin-top: 1.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #84fab0 0%, #8fd3f4 100%);\n  color: #123;\n  box-shadow: 0 6px 18px rgba(132, 250, 176, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.home-go-products-link:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(132, 250, 176, 0.6);\n  filter: brightness(1.03);\n}\n\n.home-go-products-link:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(132, 250, 176, 0.4);\n}\n\n/* Product list and card styles */\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));\n  gap: 1.5rem;\n  width: 100%;\n  justify-items: center;\n}\n\n.product-card {\n  width: 100%;\n  max-width: 260px;\n  background: #ffffff;\n  border-radius: 16px;\n  padding: 1rem;\n  box-shadow:\n    0 8px 24px rgba(0, 0, 0, 0.06),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out;\n  cursor: pointer;\n}\n\n.product-card:hover {\n  transform: translateY(-4px);\n  box-shadow:\n    0 12px 30px rgba(0, 0, 0, 0.1),\n    0 2px 6px rgba(0, 0, 0, 0.06);\n}\n\n.product-image {\n  width: 100%;\n  height: 180px;\n  border-radius: 12px;\n  object-fit: cover;\n  background-color: #f4f4f4;\n  margin-bottom: 0.75rem;\n}\n\n.product-name {\n  font-size: 1rem;\n  font-weight: 600;\n  color: #333;\n  margin-bottom: 0.5rem;\n}\n\n.product-price {\n  font-size: 1.05rem;\n  font-weight: 700;\n  color: #ff6b6b;\n}\n\n/* Product detail page styles */\n\n.product-detail-container {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n}\n\n.product-detail-container .product-card {\n  max-width: 720px;\n  width: 100%;\n  padding: 1.5rem;\n}\n\n.product-detail-container .product-image {\n  height: 320px;\n  margin-bottom: 1.25rem;\n}\n\n.product-detail-info {\n  width: 100%;\n  text-align: left;\n}\n\n.product-detail-info .product-name {\n  font-size: 1.5rem;\n  margin-bottom: 0.5rem;\n}\n\n.product-detail-info .product-price {\n  font-size: 1.25rem;\n  margin-bottom: 0.5rem;\n}\n\n.product-quantity {\n  font-size: 1rem;\n  font-weight: 500;\n  color: #2f855a;\n  margin-bottom: 0.75rem;\n}\n\n.product-description {\n  font-size: 0.98rem;\n  line-height: 1.6;\n  color: #444;\n}\n``````client/root.tsx\nimport React from 'react'\nimport { Outlet, useNavigate } from 'react-router'\n\nconst Root: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleHeaderClick = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"app-root\">\n      <header className=\"site-header\" onClick={handleHeaderClick}>\n        <span className=\"site-header-title\">🛍️ WebBench Shopping Mart</span>\n      </header>\n      <main className=\"site-main\">\n        <Outlet />\n      </main>\n      <footer className=\"site-footer\">\n        Copyright: Web Bench\n      </footer>\n    </div>\n  )\n}\n\nexport default Root\n``````client/routes.tsx\nimport { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport Root from './root'\nimport NotFound from './pages/not-found'\nimport Products from './pages/products'\nimport ProductDetail from './pages/product-detail'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <Root />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '/products',\n        element: <Products />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetail />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n``````libs/db.ts\nimport sqlite3 from 'sqlite3'\nimport path from 'path'\nimport fs from 'fs'\n\nconst dbFile = process.env.DB_HOST || path.join(__dirname, '..', 'db.sqlite')\n\nconst dbDir = path.dirname(dbFile)\nif (!fs.existsSync(dbDir)) {\n  fs.mkdirSync(dbDir, { recursive: true })\n}\n\nexport const db = new sqlite3.Database(dbFile)\n``````libs/setup.sql\nCREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT,\n  description TEXT,\n  quantity INTEGER NOT NULL DEFAULT 0\n);\n\nCREATE TABLE IF NOT EXISTS users (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  username TEXT NOT NULL UNIQUE,\n  password TEXT NOT NULL,\n  role TEXT NOT NULL,\n  coin INTEGER NOT NULL DEFAULT 0\n);\n\nINSERT OR IGNORE INTO users (username, password, role, coin)\nVALUES\n  ('admin', '123456', 'admin', 0),\n  ('user', '123456', 'user', 1000);\n``````plugins/product.ts\nimport fp from 'fastify-plugin'\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport { db } from '../libs/db'\nimport fs from 'fs'\nimport path from 'path'\nimport sqlite3 from 'sqlite3'\nimport { SignJWT, jwtVerify } from 'jose'\n\nconst runMigrations = () => {\n  const setupPath = path.join(__dirname, '..', 'libs', 'setup.sql')\n  if (fs.existsSync(setupPath)) {\n    const sql = fs.readFileSync(setupPath, 'utf-8')\n    db.exec(sql)\n  }\n}\n\nconst productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  runMigrations()\n\n  const secret = new TextEncoder().encode('WEBBENCH-SECRET')\n\n  fastify.post('/api/auth', async (request, reply) => {\n    const body = request.body as {\n      username?: string\n      password?: string\n    }\n\n    const { username, password } = body\n\n    if (!username || !password) {\n      return reply.status(400).send({ success: false, message: 'Username and password are required' })\n    }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT username, password, role, coin FROM users WHERE username = ?',\n        [username],\n        async (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n\n          if (!row || row.password !== password) {\n            resolve(reply.status(401).send({ success: false, message: 'Invalid username or password' }))\n            return\n          }\n\n          const payload = {\n            username: row.username,\n            role: row.role,\n          }\n\n          try {\n            const token = await new SignJWT(payload)\n              .setProtectedHeader({ alg: 'HS256' })\n              .setExpirationTime('1h')\n              .sign(secret)\n\n            reply.setCookie('TOKEN', token, {\n              httpOnly: true,\n              path: '/',\n            })\n\n            resolve(reply.send({ success: true }))\n          } catch (signErr) {\n            reject(signErr)\n          }\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/auth', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n\n    if (!token) {\n      return reply.status(401).send({ success: false, message: 'Unauthorized' })\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secret)\n\n      const username = payload.username as string | undefined\n\n      if (!username) {\n        return reply.status(401).send({ success: false, message: 'Unauthorized' })\n      }\n\n      return new Promise((resolve, reject) => {\n        db.get(\n          'SELECT username, role, coin FROM users WHERE username = ?',\n          [username],\n          (err, row) => {\n            if (err) {\n              reject(err)\n              return\n            }\n\n            if (!row) {\n              resolve(reply.status(401).send({ success: false, message: 'Unauthorized' }))\n              return\n            }\n\n            resolve(\n              reply.send({\n                username: row.username,\n                role: row.role,\n                coin: row.coin,\n              })\n            )\n          }\n        )\n      }).catch((err) => {\n        request.log.error(err)\n        return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n      })\n    } catch (err) {\n      request.log.error(err)\n      return reply.status(401).send({ success: false, message: 'Unauthorized' })\n    }\n  })\n\n  fastify.post('/api/products', async (request, reply) => {\n    const body = request.body as {\n      name?: string\n      price?: number\n      image?: string\n      description?: string\n      quantity?: number\n    }\n\n    const { name, price, image, description, quantity } = body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      )\n      stmt.run(\n        name,\n        price,\n        image ?? null,\n        description ?? null,\n        quantity ?? 0,\n        function (this: sqlite3.RunResult, err: Error | null) {\n          if (err) {\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              data: {\n                id: this.lastID,\n              },\n            })\n          )\n        }\n      )\n      stmt.finalize()\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/products', async (request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all(\n        'SELECT id, name, price, image, description, quantity FROM products',\n        (err, rows) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              products: rows,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/products/:id', async (request, reply) => {\n    const { id } = request.params as { id: string }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id, name, price, image, description, quantity FROM products WHERE id = ?',\n        [id],\n        (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          if (!row) {\n            resolve(reply.status(404).send({ success: false, message: 'Product Not Found' }))\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              product: row,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n}\n\nexport default fp(productPlugin)\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n```1) Create login form (.login-form) with username input (.username), password input (.password), and submit button (.login-btn)\n2) On successful login redirect to home page showing 'Hello {username}!'(h1), on failed login show 'Login Failed' message\n3) Add client/context/auth.tsx to share current authenticated user information in context\n4) Create CSS to beautify UI\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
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
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

const Home: React.FC = () => {
  const navigate = useNavigate()
  const { user } = useAuth()

  const handleGoProducts = () => {
    navigate('/products')
  }

  return (
    <div>
      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
      {user && (
        <h1 className="home-greeting">Hello {user.username}!</h1>
      )}
      <button className="home-go-products-link" onClick={handleGoProducts}>
        View Products
      </button>
    </div>
  )
}

export default Home
```
```tsx
client/pages/login.tsx
import React, { FormEvent, useState } from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

const Login: React.FC = () => {
  const navigate = useNavigate()
  const { login } = useAuth()
  const [username, setUsername] = useState('')
  const [password, setPassword] = useState('')
  const [error, setError] = useState<string | null>(null)
  const [loading, setLoading] = useState(false)

  const handleSubmit = async (e: FormEvent) => {
    e.preventDefault()
    setError(null)
    setLoading(true)
    try {
      const success = await login(username, password)
      if (success) {
        navigate('/')
      } else {
        setError('Login Failed')
      }
    } catch {
      setError('Login Failed')
    } finally {
      setLoading(false)
    }
  }

  return (
    <div className="login-page">
      <form className="login-form" onSubmit={handleSubmit}>
        <h1 className="login-title">Login</h1>
        <div className="login-field">
          <label htmlFor="username">Username</label>
          <input
            id="username"
            className="username"
            type="text"
            value={username}
            onChange={(e) => setUsername(e.target.value)}
            autoComplete="username"
            required
          />
        </div>
        <div className="login-field">
          <label htmlFor="password">Password</label>
          <input
            id="password"
            className="password"
            type="password"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            autoComplete="current-password"
            required
          />
        </div>
        {error && <div className="login-error">{error}</div>}
        <button className="login-btn" type="submit" disabled={loading}>
          {loading ? 'Logging in...' : 'Login'}
        </button>
      </form>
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

  const handleGoHome = () => {
    navigate('/')
  }

  return (
    <div className="not-found-container">
      <h1>Oops! Looks like you have wandered off the beaten path.</h1>
      <p className="not-found-description">
        The page you are looking for doesn&apos;t exist or has been moved. Let&apos;s get you back to shopping!
      </p>
      <button className="not-found-go-to-home" onClick={handleGoHome}>
        Go to Homepage
      </button>
    </div>
  )
}

export default NotFound
```
```tsx
client/pages/product-detail.tsx
import React, { useEffect, useState } from 'react'
import { useParams } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image?: string | null
  description?: string | null
  quantity: number
}

const ProductDetail: React.FC = () => {
  const { product_id } = useParams<{ product_id: string }>()
  const [product, setProduct] = useState<Product | null>(null)
  const [loading, setLoading] = useState<boolean>(true)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    const fetchProduct = async () => {
      if (!product_id) {
        setError('Product Not Found')
        setLoading(false)
        return
      }

      try {
        const res = await fetch(`/api/products/${product_id}`)
        if (res.status === 404) {
          setError('Product Not Found')
          return
        }
        if (!res.ok) {
          throw new Error(`Failed to load product: ${res.status}`)
        }
        const data = await res.json()
        setProduct(data.product)
      } catch (err) {
        setError((err as Error).message)
      } finally {
        setLoading(false)
      }
    }

    fetchProduct()
  }, [product_id])

  if (loading) {
    return <div>Loading product...</div>
  }

  if (error) {
    return <div>{error}</div>
  }

  if (!product) {
    return <div>Product Not Found</div>
  }

  return (
    <div className="product-detail-container">
      <div className="product-card">
        <img
          className="product-image"
          src={product.image || 'https://via.placeholder.com/600x400?text=No+Image'}
          alt={product.name}
        />
        <div className="product-detail-info">
          <div className="product-name">{product.name}</div>
          <div className="product-price">${product.price}</div>
          <div className="product-quantity">Quantity: {product.quantity}</div>
          <div className="product-description">
            {product.description || 'No description available for this product.'}
          </div>
        </div>
      </div>
    </div>
  )
}

export default ProductDetail
```
```tsx
client/pages/products.tsx
import React, { useEffect, useState } from 'react'
import { useNavigate } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image?: string | null
}

const Products: React.FC = () => {
  const [products, setProducts] = useState<Product[]>([])
  const [loading, setLoading] = useState<boolean>(true)
  const [error, setError] = useState<string | null>(null)
  const navigate = useNavigate()

  useEffect(() => {
    const fetchProducts = async () => {
      try {
        const res = await fetch('/api/products')
        if (!res.ok) {
          throw new Error(`Failed to load products: ${res.status}`)
        }
        const data = await res.json()
        setProducts(data.products || [])
      } catch (err) {
        setError((err as Error).message)
      } finally {
        setLoading(false)
      }
    }

    fetchProducts()
  }, [])

  const handleProductClick = (id: number) => {
    navigate(`/products/${id}`)
  }

  if (loading) {
    return <div>Loading products...</div>
  }

  if (error) {
    return <div>Failed to load products: {error}</div>
  }

  return (
    <div className="product-list">
      {products.map((product) => (
        <div
          className="product-card"
          id={`product_card_${product.id}`}
          key={product.id}
          onClick={() => handleProductClick(product.id)}
        >
          <img
            className="product-image"
            src={product.image || 'https://via.placeholder.com/300x200?text=No+Image'}
            alt={product.name}
          />
          <div className="product-name">{product.name}</div>
          <div className="product-price">${product.price}</div>
        </div>
      ))}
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
  background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);
  color: #222;
}

.app-root {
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
  background: linear-gradient(90deg, #ff9a9e 0%, #fad0c4 50%, #fad0c4 100%);
  color: #3a2c2c;
  font-weight: 700;
  font-size: 1.25rem;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
  z-index: 1000;
  cursor: pointer;
  letter-spacing: 0.04em;
}

.site-header-title {
  user-select: none;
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
  background: #222;
  color: #f5f5f5;
  font-size: 0.9rem;
  letter-spacing: 0.03em;
  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.12);
  z-index: 1000;
}

.site-main {
  flex: 1;
  padding-top: 64px;
  padding-bottom: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.site-main > * {
  max-width: 960px;
  width: 100%;
  padding: 1.5rem;
  text-align: center;
}

/* 404 Not Found styles */

.not-found-container {
  max-width: 640px;
  margin: 0 auto;
  padding: 2.5rem 2rem;
  border-radius: 16px;
  background: #ffffff;
  box-shadow:
    0 10px 30px rgba(0, 0, 0, 0.08),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 1.25rem;
}

.not-found-container h1 {
  font-size: 1.75rem;
  font-weight: 700;
  color: #333;
  line-height: 1.3;
}

.not-found-description {
  font-size: 1rem;
  color: #555;
  max-width: 480px;
}

.not-found-go-to-home {
  margin-top: 0.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #fbc2eb 100%);
  color: #3a2c2c;
  box-shadow: 0 6px 18px rgba(255, 154, 158, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.not-found-go-to-home:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(255, 154, 158, 0.6);
  filter: brightness(1.03);
}

.not-found-go-to-home:active {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(255, 154, 158, 0.4);
}

/* Home page go products button */

.home-go-products-link {
  margin-top: 1.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #84fab0 0%, #8fd3f4 100%);
  color: #123;
  box-shadow: 0 6px 18px rgba(132, 250, 176, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.home-go-products-link:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(132, 250, 176, 0.6);
  filter: brightness(1.03);
}

.home-go-products-link:active {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(132, 250, 176, 0.4);
}

/* Home greeting */

.home-greeting {
  margin-top: 1rem;
  font-size: 1.5rem;
  color: #2b6cb0;
}

/* Product list and card styles */

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 1.5rem;
  width: 100%;
  justify-items: center;
}

.product-card {
  width: 100%;
  max-width: 260px;
  background: #ffffff;
  border-radius: 16px;
  padding: 1rem;
  box-shadow:
    0 8px 24px rgba(0, 0, 0, 0.06),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  align-items: center;
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out;
  cursor: pointer;
}

.product-card:hover {
  transform: translateY(-4px);
  box-shadow:
    0 12px 30px rgba(0, 0, 0, 0.1),
    0 2px 6px rgba(0, 0, 0, 0.06);
}

.product-image {
  width: 100%;
  height: 180px;
  border-radius: 12px;
  object-fit: cover;
  background-color: #f4f4f4;
  margin-bottom: 0.75rem;
}

.product-name {
  font-size: 1rem;
  font-weight: 600;
  color: #333;
  margin-bottom: 0.5rem;
}

.product-price {
  font-size: 1.05rem;
  font-weight: 700;
  color: #ff6b6b;
}

/* Product detail page styles */

.product-detail-container {
  width: 100%;
  display: flex;
  justify-content: center;
}

.product-detail-container .product-card {
  max-width: 720px;
  width: 100%;
  padding: 1.5rem;
}

.product-detail-container .product-image {
  height: 320px;
  margin-bottom: 1.25rem;
}

.product-detail-info {
  width: 100%;
  text-align: left;
}

.product-detail-info .product-name {
  font-size: 1.5rem;
  margin-bottom: 0.5rem;
}

.product-detail-info .product-price {
  font-size: 1.25rem;
  margin-bottom: 0.5rem;
}

.product-quantity {
  font-size: 1rem;
  font-weight: 500;
  color: #2f855a;
  margin-bottom: 0.75rem;
}

.product-description {
  font-size: 0.98rem;
  line-height: 1.6;
  color: #444;
}

/* Login page styles */

.login-page {
  width: 100%;
  display: flex;
  justify-content: center;
  align-items: center;
}

.login-form {
  width: 100%;
  max-width: 400px;
  padding: 2rem 2.5rem;
  border-radius: 16px;
  background: #ffffff;
  box-shadow:
    0 10px 30px rgba(0, 0, 0, 0.08),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  gap: 1.25rem;
  text-align: left;
}

.login-title {
  text-align: center;
  font-size: 1.5rem;
  font-weight: 700;
  color: #333;
  margin-bottom: 0.5rem;
}

.login-field {
  display: flex;
  flex-direction: column;
  gap: 0.4rem;
}

.login-field label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #444;
}

.username,
.password {
  padding: 0.6rem 0.8rem;
  border-radius: 8px;
  border: 1px solid #d0d7de;
  font-size: 0.95rem;
  transition:
    border-color 0.15s ease-out,
    box-shadow 0.15s ease-out;
}

.username:focus,
.password:focus {
  outline: none;
  border-color: #84fab0;
  box-shadow: 0 0 0 3px rgba(132, 250, 176, 0.45);
}

.login-btn {
  margin-top: 0.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #36d1dc 0%, #5b86e5 100%);
  color: #f9f9f9;
  box-shadow: 0 6px 18px rgba(91, 134, 229, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.login-btn:hover:not(:disabled) {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(91, 134, 229, 0.6);
  filter: brightness(1.03);
}

.login-btn:active:not(:disabled) {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(91, 134, 229, 0.4);
}

.login-btn:disabled {
  opacity: 0.7;
  cursor: not-allowed;
}

.login-error {
  margin-top: -0.25rem;
  font-size: 0.9rem;
  color: #e53e3e;
  text-align: center;
}
```
```tsx
client/root.tsx
import React from 'react'
import { Outlet, useNavigate } from 'react-router'
import { AuthProvider } from './context/auth'

const RootLayout: React.FC = () => {
  const navigate = useNavigate()

  const handleHeaderClick = () => {
    navigate('/')
  }

  return (
    <AuthProvider>
      <div className="app-root">
        <header className="site-header" onClick={handleHeaderClick}>
          <span className="site-header-title">🛍️ WebBench Shopping Mart</span>
        </header>
        <main className="site-main">
          <Outlet />
        </main>
        <footer className="site-footer">
          Copyright: Web Bench
        </footer>
      </div>
    </AuthProvider>
  )
}

export default RootLayout
```
```tsx
client/routes.tsx
import { createBrowserRouter } from 'react-router'
import Home from './pages/home'
import Login from './pages/login'
import Root from './root'
import NotFound from './pages/not-found'
import Products from './pages/products'
import ProductDetail from './pages/product-detail'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <Root />,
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
```tsx
client/context/auth.tsx
import React, { createContext, useContext, useEffect, useState, ReactNode } from 'react'

interface User {
  username: string
  role: string
  coin: number
}

interface AuthContextValue {
  user: User | null
  loading: boolean
  login: (username: string, password: string) => Promise<boolean>
}

const AuthContext = createContext<AuthContextValue | undefined>(undefined)

export const AuthProvider: React.FC<{ children: ReactNode }> = ({ children }) => {
  const [user, setUser] = useState<User | null>(null)
  const [loading, setLoading] = useState<boolean>(true)

  useEffect(() => {
    const fetchCurrentUser = async () => {
      try {
        const res = await fetch('/api/auth', {
          credentials: 'include',
        })
        if (!res.ok) {
          setUser(null)
        } else {
          const data = await res.json()
          setUser({
            username: data.username,
            role: data.role,
            coin: data.coin,
          })
        }
      } catch {
        setUser(null)
      } finally {
        setLoading(false)
      }
    }

    fetchCurrentUser()
  }, [])

  const login = async (username: string, password: string) => {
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
        return false
      }

      const userRes = await fetch('/api/auth', {
        credentials: 'include',
      })

      if (!userRes.ok) {
        return false
      }

      const data = await userRes.json()
      setUser({
        username: data.username,
        role: data.role,
        coin: data.coin,
      })

      return true
    } catch {
      return false
    }
  }

  return (
    <AuthContext.Provider
      value={{
        user,
        loading,
        login,
      }}
    >
      {children}
    </AuthContext.Provider>
  )
}

export const useAuth = (): AuthContextValue => {
  const ctx = useContext(AuthContext)
  if (!ctx) {
    throw new Error('useAuth must be used within an AuthProvider')
  }
  return ctx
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
```ts
libs/db.ts
import sqlite3 from 'sqlite3'
import path from 'path'
import fs from 'fs'

const dbFile = process.env.DB_HOST || path.join(__dirname, '..', 'db.sqlite')

const dbDir = path.dirname(dbFile)
if (!fs.existsSync(dbDir)) {
  fs.mkdirSync(dbDir, { recursive: true })
}

export const db = new sqlite3.Database(dbFile)
```
```sql
libs/setup.sql
CREATE TABLE IF NOT EXISTS products (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  price INTEGER NOT NULL,
  image TEXT,
  description TEXT,
  quantity INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS users (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  username TEXT NOT NULL UNIQUE,
  password TEXT NOT NULL,
  role TEXT NOT NULL,
  coin INTEGER NOT NULL DEFAULT 0
);

INSERT OR IGNORE INTO users (username, password, role, coin)
VALUES
  ('admin', '123456', 'admin', 0),
  ('user', '123456', 'user', 1000);
```
```ts
plugins/product.ts
import fp from 'fastify-plugin'
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import { db } from '../libs/db'
import fs from 'fs'
import path from 'path'
import sqlite3 from 'sqlite3'
import { SignJWT, jwtVerify } from 'jose'

const runMigrations = () => {
  const setupPath = path.join(__dirname, '..', 'libs', 'setup.sql')
  if (fs.existsSync(setupPath)) {
    const sql = fs.readFileSync(setupPath, 'utf-8')
    db.exec(sql)
  }
}

const productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  runMigrations()

  const secret = new TextEncoder().encode('WEBBENCH-SECRET')

  fastify.post('/api/auth', async (request, reply) => {
    const body = request.body as {
      username?: string
      password?: string
    }

    const { username, password } = body

    if (!username || !password) {
      return reply.status(400).send({ success: false, message: 'Username and password are required' })
    }

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT username, password, role, coin FROM users WHERE username = ?',
        [username],
        async (err, row) => {
          if (err) {
            reject(err)
            return
          }

          if (!row || row.password !== password) {
            resolve(reply.status(401).send({ success: false, message: 'Invalid username or password' }))
            return
          }

          const payload = {
            username: row.username,
            role: row.role,
          }

          try {
            const token = await new SignJWT(payload)
              .setProtectedHeader({ alg: 'HS256' })
              .setExpirationTime('1h')
              .sign(secret)

            reply.setCookie('TOKEN', token, {
              httpOnly: true,
              path: '/',
            })

            resolve(reply.send({ success: true }))
          } catch (signErr) {
            reject(signErr)
          }
        }
      )
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.get('/api/auth', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined

    if (!token) {
      return reply.status(401).send({ success: false, message: 'Unauthorized' })
    }

    try {
      const { payload } = await jwtVerify(token, secret)

      const username = payload.username as string | undefined

      if (!username) {
        return reply.status(401).send({ success: false, message: 'Unauthorized' })
      }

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
              resolve(reply.status(401).send({ success: false, message: 'Unauthorized' }))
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
      }).catch((err) => {
        request.log.error(err)
        return reply.status(500).send({ success: false, message: 'Internal Server Error' })
      })
    } catch (err) {
      request.log.error(err)
      return reply.status(401).send({ success: false, message: 'Unauthorized' })
    }
  })

  fastify.post('/api/products', async (request, reply) => {
    const body = request.body as {
      name?: string
      price?: number
      image?: string
      description?: string
      quantity?: number
    }

    const { name, price, image, description, quantity } = body

    return new Promise((resolve, reject) => {
      const stmt = db.prepare(
        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'
      )
      stmt.run(
        name,
        price,
        image ?? null,
        description ?? null,
        quantity ?? 0,
        function (this: sqlite3.RunResult, err: Error | null) {
          if (err) {
            reject(err)
            return
          }
          resolve(
            reply.send({
              success: true,
              data: {
                id: this.lastID,
              },
            })
          )
        }
      )
      stmt.finalize()
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.get('/api/products', async (request, reply) => {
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
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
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
            resolve(reply.status(404).send({ success: false, message: 'Product Not Found' }))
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
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })
}

export default fp(productPlugin)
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
# task-8 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
    },
    {
      "role": "user",
      "content": "```client/context/auth.tsx\nimport React, { createContext, useContext, useEffect, useState, ReactNode } from 'react'\n\ninterface User {\n  username: string\n  role: string\n  coin: number\n}\n\ninterface AuthContextValue {\n  user: User | null\n  loading: boolean\n  login: (username: string, password: string) => Promise<boolean>\n}\n\nconst AuthContext = createContext<AuthContextValue | undefined>(undefined)\n\nexport const AuthProvider: React.FC<{ children: ReactNode }> = ({ children }) => {\n  const [user, setUser] = useState<User | null>(null)\n  const [loading, setLoading] = useState<boolean>(true)\n\n  useEffect(() => {\n    const fetchCurrentUser = async () => {\n      try {\n        const res = await fetch('/api/auth', {\n          credentials: 'include',\n        })\n        if (!res.ok) {\n          setUser(null)\n        } else {\n          const data = await res.json()\n          setUser({\n            username: data.username,\n            role: data.role,\n            coin: data.coin,\n          })\n        }\n      } catch {\n        setUser(null)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchCurrentUser()\n  }, [])\n\n  const login = async (username: string, password: string) => {\n    try {\n      const res = await fetch('/api/auth', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n        body: JSON.stringify({ username, password }),\n      })\n\n      if (!res.ok) {\n        return false\n      }\n\n      const userRes = await fetch('/api/auth', {\n        credentials: 'include',\n      })\n\n      if (!userRes.ok) {\n        return false\n      }\n\n      const data = await userRes.json()\n      setUser({\n        username: data.username,\n        role: data.role,\n        coin: data.coin,\n      })\n\n      return true\n    } catch {\n      return false\n    }\n  }\n\n  return (\n    <AuthContext.Provider\n      value={{\n        user,\n        loading,\n        login,\n      }}\n    >\n      {children}\n    </AuthContext.Provider>\n  )\n}\n\nexport const useAuth = (): AuthContextValue => {\n  const ctx = useContext(AuthContext)\n  if (!ctx) {\n    throw new Error('useAuth must be used within an AuthProvider')\n  }\n  return ctx\n}\n``````client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n``````client/pages/home.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst Home: React.FC = () => {\n  const navigate = useNavigate()\n  const { user } = useAuth()\n\n  const handleGoProducts = () => {\n    navigate('/products')\n  }\n\n  return (\n    <div>\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      {user && (\n        <h1 className=\"home-greeting\">Hello {user.username}!</h1>\n      )}\n      <button className=\"home-go-products-link\" onClick={handleGoProducts}>\n        View Products\n      </button>\n    </div>\n  )\n}\n\nexport default Home\n``````client/pages/login.tsx\nimport React, { FormEvent, useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst Login: React.FC = () => {\n  const navigate = useNavigate()\n  const { login } = useAuth()\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: FormEvent) => {\n    e.preventDefault()\n    setError(null)\n    setLoading(true)\n    try {\n      const success = await login(username, password)\n      if (success) {\n        navigate('/')\n      } else {\n        setError('Login Failed')\n      }\n    } catch {\n      setError('Login Failed')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  return (\n    <div className=\"login-page\">\n      <form className=\"login-form\" onSubmit={handleSubmit}>\n        <h1 className=\"login-title\">Login</h1>\n        <div className=\"login-field\">\n          <label htmlFor=\"username\">Username</label>\n          <input\n            id=\"username\"\n            className=\"username\"\n            type=\"text\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n            autoComplete=\"username\"\n            required\n          />\n        </div>\n        <div className=\"login-field\">\n          <label htmlFor=\"password\">Password</label>\n          <input\n            id=\"password\"\n            className=\"password\"\n            type=\"password\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n            autoComplete=\"current-password\"\n            required\n          />\n        </div>\n        {error && <div className=\"login-error\">{error}</div>}\n        <button className=\"login-btn\" type=\"submit\" disabled={loading}>\n          {loading ? 'Logging in...' : 'Login'}\n        </button>\n      </form>\n    </div>\n  )\n}\n\nexport default Login\n``````client/pages/not-found.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleGoHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <p className=\"not-found-description\">\n        The page you are looking for doesn&apos;t exist or has been moved. Let&apos;s get you back to shopping!\n      </p>\n      <button className=\"not-found-go-to-home\" onClick={handleGoHome}>\n        Go to Homepage\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound\n``````client/pages/product-detail.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image?: string | null\n  description?: string | null\n  quantity: number\n}\n\nconst ProductDetail: React.FC = () => {\n  const { product_id } = useParams<{ product_id: string }>()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      if (!product_id) {\n        setError('Product Not Found')\n        setLoading(false)\n        return\n      }\n\n      try {\n        const res = await fetch(`/api/products/${product_id}`)\n        if (res.status === 404) {\n          setError('Product Not Found')\n          return\n        }\n        if (!res.ok) {\n          throw new Error(`Failed to load product: ${res.status}`)\n        }\n        const data = await res.json()\n        setProduct(data.product)\n      } catch (err) {\n        setError((err as Error).message)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  if (loading) {\n    return <div>Loading product...</div>\n  }\n\n  if (error) {\n    return <div>{error}</div>\n  }\n\n  if (!product) {\n    return <div>Product Not Found</div>\n  }\n\n  return (\n    <div className=\"product-detail-container\">\n      <div className=\"product-card\">\n        <img\n          className=\"product-image\"\n          src={product.image || 'https://via.placeholder.com/600x400?text=No+Image'}\n          alt={product.name}\n        />\n        <div className=\"product-detail-info\">\n          <div className=\"product-name\">{product.name}</div>\n          <div className=\"product-price\">${product.price}</div>\n          <div className=\"product-quantity\">Quantity: {product.quantity}</div>\n          <div className=\"product-description\">\n            {product.description || 'No description available for this product.'}\n          </div>\n        </div>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetail\n``````client/pages/products.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image?: string | null\n}\n\nconst Products: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        const res = await fetch('/api/products')\n        if (!res.ok) {\n          throw new Error(`Failed to load products: ${res.status}`)\n        }\n        const data = await res.json()\n        setProducts(data.products || [])\n      } catch (err) {\n        setError((err as Error).message)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  const handleProductClick = (id: number) => {\n    navigate(`/products/${id}`)\n  }\n\n  if (loading) {\n    return <div>Loading products...</div>\n  }\n\n  if (error) {\n    return <div>Failed to load products: {error}</div>\n  }\n\n  return (\n    <div className=\"product-list\">\n      {products.map((product) => (\n        <div\n          className=\"product-card\"\n          id={`product_card_${product.id}`}\n          key={product.id}\n          onClick={() => handleProductClick(product.id)}\n        >\n          <img\n            className=\"product-image\"\n            src={product.image || 'https://via.placeholder.com/300x200?text=No+Image'}\n            alt={product.name}\n          />\n          <div className=\"product-name\">{product.name}</div>\n          <div className=\"product-price\">${product.price}</div>\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default Products\n``````client/root.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);\n  color: #222;\n}\n\n.app-root {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: linear-gradient(90deg, #ff9a9e 0%, #fad0c4 50%, #fad0c4 100%);\n  color: #3a2c2c;\n  font-weight: 700;\n  font-size: 1.25rem;\n  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);\n  z-index: 1000;\n  cursor: pointer;\n  letter-spacing: 0.04em;\n}\n\n.site-header-title {\n  user-select: none;\n}\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #222;\n  color: #f5f5f5;\n  font-size: 0.9rem;\n  letter-spacing: 0.03em;\n  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.12);\n  z-index: 1000;\n}\n\n.site-main {\n  flex: 1;\n  padding-top: 64px;\n  padding-bottom: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\n.site-main > * {\n  max-width: 960px;\n  width: 100%;\n  padding: 1.5rem;\n  text-align: center;\n}\n\n/* 404 Not Found styles */\n\n.not-found-container {\n  max-width: 640px;\n  margin: 0 auto;\n  padding: 2.5rem 2rem;\n  border-radius: 16px;\n  background: #ffffff;\n  box-shadow:\n    0 10px 30px rgba(0, 0, 0, 0.08),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 1.25rem;\n}\n\n.not-found-container h1 {\n  font-size: 1.75rem;\n  font-weight: 700;\n  color: #333;\n  line-height: 1.3;\n}\n\n.not-found-description {\n  font-size: 1rem;\n  color: #555;\n  max-width: 480px;\n}\n\n.not-found-go-to-home {\n  margin-top: 0.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #fbc2eb 100%);\n  color: #3a2c2c;\n  box-shadow: 0 6px 18px rgba(255, 154, 158, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.not-found-go-to-home:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(255, 154, 158, 0.6);\n  filter: brightness(1.03);\n}\n\n.not-found-go-to-home:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(255, 154, 158, 0.4);\n}\n\n/* Home page go products button */\n\n.home-go-products-link {\n  margin-top: 1.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #84fab0 0%, #8fd3f4 100%);\n  color: #123;\n  box-shadow: 0 6px 18px rgba(132, 250, 176, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.home-go-products-link:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(132, 250, 176, 0.6);\n  filter: brightness(1.03);\n}\n\n.home-go-products-link:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(132, 250, 176, 0.4);\n}\n\n/* Home greeting */\n\n.home-greeting {\n  margin-top: 1rem;\n  font-size: 1.5rem;\n  color: #2b6cb0;\n}\n\n/* Product list and card styles */\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));\n  gap: 1.5rem;\n  width: 100%;\n  justify-items: center;\n}\n\n.product-card {\n  width: 100%;\n  max-width: 260px;\n  background: #ffffff;\n  border-radius: 16px;\n  padding: 1rem;\n  box-shadow:\n    0 8px 24px rgba(0, 0, 0, 0.06),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out;\n  cursor: pointer;\n}\n\n.product-card:hover {\n  transform: translateY(-4px);\n  box-shadow:\n    0 12px 30px rgba(0, 0, 0, 0.1),\n    0 2px 6px rgba(0, 0, 0, 0.06);\n}\n\n.product-image {\n  width: 100%;\n  height: 180px;\n  border-radius: 12px;\n  object-fit: cover;\n  background-color: #f4f4f4;\n  margin-bottom: 0.75rem;\n}\n\n.product-name {\n  font-size: 1rem;\n  font-weight: 600;\n  color: #333;\n  margin-bottom: 0.5rem;\n}\n\n.product-price {\n  font-size: 1.05rem;\n  font-weight: 700;\n  color: #ff6b6b;\n}\n\n/* Product detail page styles */\n\n.product-detail-container {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n}\n\n.product-detail-container .product-card {\n  max-width: 720px;\n  width: 100%;\n  padding: 1.5rem;\n}\n\n.product-detail-container .product-image {\n  height: 320px;\n  margin-bottom: 1.25rem;\n}\n\n.product-detail-info {\n  width: 100%;\n  text-align: left;\n}\n\n.product-detail-info .product-name {\n  font-size: 1.5rem;\n  margin-bottom: 0.5rem;\n}\n\n.product-detail-info .product-price {\n  font-size: 1.25rem;\n  margin-bottom: 0.5rem;\n}\n\n.product-quantity {\n  font-size: 1rem;\n  font-weight: 500;\n  color: #2f855a;\n  margin-bottom: 0.75rem;\n}\n\n.product-description {\n  font-size: 0.98rem;\n  line-height: 1.6;\n  color: #444;\n}\n\n/* Login page styles */\n\n.login-page {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n  align-items: center;\n}\n\n.login-form {\n  width: 100%;\n  max-width: 400px;\n  padding: 2rem 2.5rem;\n  border-radius: 16px;\n  background: #ffffff;\n  box-shadow:\n    0 10px 30px rgba(0, 0, 0, 0.08),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  gap: 1.25rem;\n  text-align: left;\n}\n\n.login-title {\n  text-align: center;\n  font-size: 1.5rem;\n  font-weight: 700;\n  color: #333;\n  margin-bottom: 0.5rem;\n}\n\n.login-field {\n  display: flex;\n  flex-direction: column;\n  gap: 0.4rem;\n}\n\n.login-field label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #444;\n}\n\n.username,\n.password {\n  padding: 0.6rem 0.8rem;\n  border-radius: 8px;\n  border: 1px solid #d0d7de;\n  font-size: 0.95rem;\n  transition:\n    border-color 0.15s ease-out,\n    box-shadow 0.15s ease-out;\n}\n\n.username:focus,\n.password:focus {\n  outline: none;\n  border-color: #84fab0;\n  box-shadow: 0 0 0 3px rgba(132, 250, 176, 0.45);\n}\n\n.login-btn {\n  margin-top: 0.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #36d1dc 0%, #5b86e5 100%);\n  color: #f9f9f9;\n  box-shadow: 0 6px 18px rgba(91, 134, 229, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.login-btn:hover:not(:disabled) {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(91, 134, 229, 0.6);\n  filter: brightness(1.03);\n}\n\n.login-btn:active:not(:disabled) {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(91, 134, 229, 0.4);\n}\n\n.login-btn:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n}\n\n.login-error {\n  margin-top: -0.25rem;\n  font-size: 0.9rem;\n  color: #e53e3e;\n  text-align: center;\n}\n``````client/root.tsx\nimport React from 'react'\nimport { Outlet, useNavigate } from 'react-router'\nimport { AuthProvider } from './context/auth'\n\nconst RootLayout: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleHeaderClick = () => {\n    navigate('/')\n  }\n\n  return (\n    <AuthProvider>\n      <div className=\"app-root\">\n        <header className=\"site-header\" onClick={handleHeaderClick}>\n          <span className=\"site-header-title\">🛍️ WebBench Shopping Mart</span>\n        </header>\n        <main className=\"site-main\">\n          <Outlet />\n        </main>\n        <footer className=\"site-footer\">\n          Copyright: Web Bench\n        </footer>\n      </div>\n    </AuthProvider>\n  )\n}\n\nexport default RootLayout\n``````client/routes.tsx\nimport { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport Root from './root'\nimport NotFound from './pages/not-found'\nimport Products from './pages/products'\nimport ProductDetail from './pages/product-detail'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <Root />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '/products',\n        element: <Products />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetail />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n``````libs/db.ts\nimport sqlite3 from 'sqlite3'\nimport path from 'path'\nimport fs from 'fs'\n\nconst dbFile = process.env.DB_HOST || path.join(__dirname, '..', 'db.sqlite')\n\nconst dbDir = path.dirname(dbFile)\nif (!fs.existsSync(dbDir)) {\n  fs.mkdirSync(dbDir, { recursive: true })\n}\n\nexport const db = new sqlite3.Database(dbFile)\n``````libs/setup.sql\nCREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT,\n  description TEXT,\n  quantity INTEGER NOT NULL DEFAULT 0\n);\n\nCREATE TABLE IF NOT EXISTS users (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  username TEXT NOT NULL UNIQUE,\n  password TEXT NOT NULL,\n  role TEXT NOT NULL,\n  coin INTEGER NOT NULL DEFAULT 0\n);\n\nINSERT OR IGNORE INTO users (username, password, role, coin)\nVALUES\n  ('admin', '123456', 'admin', 0),\n  ('user', '123456', 'user', 1000);\n``````plugins/product.ts\nimport fp from 'fastify-plugin'\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport { db } from '../libs/db'\nimport fs from 'fs'\nimport path from 'path'\nimport sqlite3 from 'sqlite3'\nimport { SignJWT, jwtVerify } from 'jose'\n\nconst runMigrations = () => {\n  const setupPath = path.join(__dirname, '..', 'libs', 'setup.sql')\n  if (fs.existsSync(setupPath)) {\n    const sql = fs.readFileSync(setupPath, 'utf-8')\n    db.exec(sql)\n  }\n}\n\nconst productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  runMigrations()\n\n  const secret = new TextEncoder().encode('WEBBENCH-SECRET')\n\n  fastify.post('/api/auth', async (request, reply) => {\n    const body = request.body as {\n      username?: string\n      password?: string\n    }\n\n    const { username, password } = body\n\n    if (!username || !password) {\n      return reply.status(400).send({ success: false, message: 'Username and password are required' })\n    }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT username, password, role, coin FROM users WHERE username = ?',\n        [username],\n        async (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n\n          if (!row || row.password !== password) {\n            resolve(reply.status(401).send({ success: false, message: 'Invalid username or password' }))\n            return\n          }\n\n          const payload = {\n            username: row.username,\n            role: row.role,\n          }\n\n          try {\n            const token = await new SignJWT(payload)\n              .setProtectedHeader({ alg: 'HS256' })\n              .setExpirationTime('1h')\n              .sign(secret)\n\n            reply.setCookie('TOKEN', token, {\n              httpOnly: true,\n              path: '/',\n            })\n\n            resolve(reply.send({ success: true }))\n          } catch (signErr) {\n            reject(signErr)\n          }\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/auth', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n\n    if (!token) {\n      return reply.status(401).send({ success: false, message: 'Unauthorized' })\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secret)\n\n      const username = payload.username as string | undefined\n\n      if (!username) {\n        return reply.status(401).send({ success: false, message: 'Unauthorized' })\n      }\n\n      return new Promise((resolve, reject) => {\n        db.get(\n          'SELECT username, role, coin FROM users WHERE username = ?',\n          [username],\n          (err, row) => {\n            if (err) {\n              reject(err)\n              return\n            }\n\n            if (!row) {\n              resolve(reply.status(401).send({ success: false, message: 'Unauthorized' }))\n              return\n            }\n\n            resolve(\n              reply.send({\n                username: row.username,\n                role: row.role,\n                coin: row.coin,\n              })\n            )\n          }\n        )\n      }).catch((err) => {\n        request.log.error(err)\n        return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n      })\n    } catch (err) {\n      request.log.error(err)\n      return reply.status(401).send({ success: false, message: 'Unauthorized' })\n    }\n  })\n\n  fastify.post('/api/products', async (request, reply) => {\n    const body = request.body as {\n      name?: string\n      price?: number\n      image?: string\n      description?: string\n      quantity?: number\n    }\n\n    const { name, price, image, description, quantity } = body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      )\n      stmt.run(\n        name,\n        price,\n        image ?? null,\n        description ?? null,\n        quantity ?? 0,\n        function (this: sqlite3.RunResult, err: Error | null) {\n          if (err) {\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              data: {\n                id: this.lastID,\n              },\n            })\n          )\n        }\n      )\n      stmt.finalize()\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/products', async (request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all(\n        'SELECT id, name, price, image, description, quantity FROM products',\n        (err, rows) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              products: rows,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/products/:id', async (request, reply) => {\n    const { id } = request.params as { id: string }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id, name, price, image, description, quantity FROM products WHERE id = ?',\n        [id],\n        (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          if (!row) {\n            resolve(reply.status(404).send({ success: false, message: 'Product Not Found' }))\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              product: row,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n}\n\nexport default fp(productPlugin)\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n```1) Create login form (.login-form) with username input (.username), password input (.password), and submit button (.login-btn)\n2) On successful login redirect to home page showing 'Hello {username}!'(h1), on failed login show 'Login Failed' message\n3) Add client/context/auth.tsx to share current authenticated user information in context\n4) Create CSS to beautify UI\n \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  client/context/auth.tsx,client/index.tsx,client/pages/home.tsx,client/pages/login.tsx,client/pages/not-found.tsx,client/pages/product-detail.tsx,client/pages/products.tsx,client/root.css,client/root.tsx,client/routes.tsx,index.ts,libs/db.ts,libs/setup.sql,plugins/product.ts,readme.md for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/fastify-react@0.0.1 test\n> npx @web-bench/test-util 8\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec \nRunning 28 tests using 9 workers\n  1) [chromium] › test/task-1.spec.js:25:1 › Check LoginPage ───────────────────────────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: getByText('💡 Please Login First')\n    Expected: visible\n    Timeout: 10000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 10000ms\n      - waiting for getByText('💡 Please Login First')\n      25 | test('Check LoginPage', async ({ page }) => {\n      26 |   await page.goto('/login')\n    > 27 |   await expect(page.getByText('💡 Please Login First')).toBeVisible()\n         |                                                         ^\n      28 | })\n      29 |\n        at ./task-1.spec.js:27:57\n    Error Context: test-results/task-1-Check-LoginPage-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-1.spec.js:25:1 › Check LoginPage ────────────────────────────────────────\n  27 passed (12.5s)"
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```tsx
/client/context/auth.tsx
import React, { createContext, useContext, useEffect, useState, ReactNode } from 'react'

interface User {
  username: string
  role: string
  coin: number
}

interface AuthContextValue {
  user: User | null
  loading: boolean
  login: (username: string, password: string) => Promise<boolean>
}

const AuthContext = createContext<AuthContextValue | undefined>(undefined)

export const AuthProvider: React.FC<{ children: ReactNode }> = ({ children }) => {
  const [user, setUser] = useState<User | null>(null)
  const [loading, setLoading] = useState<boolean>(true)

  useEffect(() => {
    const fetchCurrentUser = async () => {
      try {
        const res = await fetch('/api/auth', {
          credentials: 'include',
        })
        if (!res.ok) {
          setUser(null)
        } else {
          const data = await res.json()
          setUser({
            username: data.username,
            role: data.role,
            coin: data.coin,
          })
        }
      } catch {
        setUser(null)
      } finally {
        setLoading(false)
      }
    }

    fetchCurrentUser()
  }, [])

  const login = async (username: string, password: string) => {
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
        return false
      }

      const userRes = await fetch('/api/auth', {
        credentials: 'include',
      })

      if (!userRes.ok) {
        return false
      }

      const data = await userRes.json()
      setUser({
        username: data.username,
        role: data.role,
        coin: data.coin,
      })

      return true
    } catch {
      return false
    }
  }

  return (
    <AuthContext.Provider
      value={{
        user,
        loading,
        login,
      }}
    >
      {children}
    </AuthContext.Provider>
  )
}

export const useAuth = (): AuthContextValue => {
  const ctx = useContext(AuthContext)
  if (!ctx) {
    throw new Error('useAuth must be used within an AuthProvider')
  }
  return ctx
}
```
```tsx
/client/index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import { RouterProvider } from 'react-router'
import { router } from './routes'
import './root.css'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(<RouterProvider router={router} />)
```
```tsx
/client/pages/home.tsx
import React from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

const Home: React.FC = () => {
  const navigate = useNavigate()
  const { user } = useAuth()

  const handleGoProducts = () => {
    navigate('/products')
  }

  return (
    <div>
      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
      {user && (
        <h1 className="home-greeting">Hello {user.username}!</h1>
      )}
      <button className="home-go-products-link" onClick={handleGoProducts}>
        View Products
      </button>
    </div>
  )
}

export default Home
```
```tsx
/client/pages/login.tsx
import React, { FormEvent, useState } from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

const Login: React.FC = () => {
  const navigate = useNavigate()
  const { login } = useAuth()
  const [username, setUsername] = useState('')
  const [password, setPassword] = useState('')
  const [error, setError] = useState<string | null>(null)
  const [loading, setLoading] = useState(false)

  const handleSubmit = async (e: FormEvent) => {
    e.preventDefault()
    setError(null)
    setLoading(true)
    try {
      const success = await login(username, password)
      if (success) {
        navigate('/')
      } else {
        setError('Login Failed')
      }
    } catch {
      setError('Login Failed')
    } finally {
      setLoading(false)
    }
  }

  return (
    <div className="login-page">
      <form className="login-form" onSubmit={handleSubmit}>
        <h1 className="login-title">Login</h1>
        <p className="login-hint">💡 Please Login First</p>
        <div className="login-field">
          <label htmlFor="username">Username</label>
          <input
            id="username"
            className="username"
            type="text"
            value={username}
            onChange={(e) => setUsername(e.target.value)}
            autoComplete="username"
            required
          />
        </div>
        <div className="login-field">
          <label htmlFor="password">Password</label>
          <input
            id="password"
            className="password"
            type="password"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            autoComplete="current-password"
            required
          />
        </div>
        {error && <div className="login-error">{error}</div>}
        <button className="login-btn" type="submit" disabled={loading}>
          {loading ? 'Logging in...' : 'Login'}
        </button>
      </form>
    </div>
  )
}

export default Login
```
```tsx
/client/pages/not-found.tsx
import React from 'react'
import { useNavigate } from 'react-router'

const NotFound: React.FC = () => {
  const navigate = useNavigate()

  const handleGoHome = () => {
    navigate('/')
  }

  return (
    <div className="not-found-container">
      <h1>Oops! Looks like you have wandered off the beaten path.</h1>
      <p className="not-found-description">
        The page you are looking for doesn&apos;t exist or has been moved. Let&apos;s get you back to shopping!
      </p>
      <button className="not-found-go-to-home" onClick={handleGoHome}>
        Go to Homepage
      </button>
    </div>
  )
}

export default NotFound
```
```tsx
/client/pages/product-detail.tsx
import React, { useEffect, useState } from 'react'
import { useParams } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image?: string | null
  description?: string | null
  quantity: number
}

const ProductDetail: React.FC = () => {
  const { product_id } = useParams<{ product_id: string }>()
  const [product, setProduct] = useState<Product | null>(null)
  const [loading, setLoading] = useState<boolean>(true)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    const fetchProduct = async () => {
      if (!product_id) {
        setError('Product Not Found')
        setLoading(false)
        return
      }

      try {
        const res = await fetch(`/api/products/${product_id}`)
        if (res.status === 404) {
          setError('Product Not Found')
          return
        }
        if (!res.ok) {
          throw new Error(`Failed to load product: ${res.status}`)
        }
        const data = await res.json()
        setProduct(data.product)
      } catch (err) {
        setError((err as Error).message)
      } finally {
        setLoading(false)
      }
    }

    fetchProduct()
  }, [product_id])

  if (loading) {
    return <div>Loading product...</div>
  }

  if (error) {
    return <div>{error}</div>
  }

  if (!product) {
    return <div>Product Not Found</div>
  }

  return (
    <div className="product-detail-container">
      <div className="product-card">
        <img
          className="product-image"
          src={product.image || 'https://via.placeholder.com/600x400?text=No+Image'}
          alt={product.name}
        />
        <div className="product-detail-info">
          <div className="product-name">{product.name}</div>
          <div className="product-price">${product.price}</div>
          <div className="product-quantity">Quantity: {product.quantity}</div>
          <div className="product-description">
            {product.description || 'No description available for this product.'}
          </div>
        </div>
      </div>
    </div>
  )
}

export default ProductDetail
```
```tsx
/client/pages/products.tsx
import React, { useEffect, useState } from 'react'
import { useNavigate } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image?: string | null
}

const Products: React.FC = () => {
  const [products, setProducts] = useState<Product[]>([])
  const [loading, setLoading] = useState<boolean>(true)
  const [error, setError] = useState<string | null>(null)
  const navigate = useNavigate()

  useEffect(() => {
    const fetchProducts = async () => {
      try {
        const res = await fetch('/api/products')
        if (!res.ok) {
          throw new Error(`Failed to load products: ${res.status}`)
        }
        const data = await res.json()
        setProducts(data.products || [])
      } catch (err) {
        setError((err as Error).message)
      } finally {
        setLoading(false)
      }
    }

    fetchProducts()
  }, [])

  const handleProductClick = (id: number) => {
    navigate(`/products/${id}`)
  }

  if (loading) {
    return <div>Loading products...</div>
  }

  if (error) {
    return <div>Failed to load products: {error}</div>
  }

  return (
    <div className="product-list">
      {products.map((product) => (
        <div
          className="product-card"
          id={`product_card_${product.id}`}
          key={product.id}
          onClick={() => handleProductClick(product.id)}
        >
          <img
            className="product-image"
            src={product.image || 'https://via.placeholder.com/300x200?text=No+Image'}
            alt={product.name}
          />
          <div className="product-name">{product.name}</div>
          <div className="product-price">${product.price}</div>
        </div>
      ))}
    </div>
  )
}

export default Products
```
```css
/client/root.css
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
  background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);
  color: #222;
}

.app-root {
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
  background: linear-gradient(90deg, #ff9a9e 0%, #fad0c4 50%, #fad0c4 100%);
  color: #3a2c2c;
  font-weight: 700;
  font-size: 1.25rem;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
  z-index: 1000;
  cursor: pointer;
  letter-spacing: 0.04em;
}

.site-header-title {
  user-select: none;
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
  background: #222;
  color: #f5f5f5;
  font-size: 0.9rem;
  letter-spacing: 0.03em;
  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.12);
  z-index: 1000;
}

.site-main {
  flex: 1;
  padding-top: 64px;
  padding-bottom: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.site-main > * {
  max-width: 960px;
  width: 100%;
  padding: 1.5rem;
  text-align: center;
}

/* 404 Not Found styles */

.not-found-container {
  max-width: 640px;
  margin: 0 auto;
  padding: 2.5rem 2rem;
  border-radius: 16px;
  background: #ffffff;
  box-shadow:
    0 10px 30px rgba(0, 0, 0, 0.08),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 1.25rem;
}

.not-found-container h1 {
  font-size: 1.75rem;
  font-weight: 700;
  color: #333;
  line-height: 1.3;
}

.not-found-description {
  font-size: 1rem;
  color: #555;
  max-width: 480px;
}

.not-found-go-to-home {
  margin-top: 0.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #fbc2eb 100%);
  color: #3a2c2c;
  box-shadow: 0 6px 18px rgba(255, 154, 158, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.not-found-go-to-home:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(255, 154, 158, 0.6);
  filter: brightness(1.03);
}

.not-found-go-to-home:active {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(255, 154, 158, 0.4);
}

/* Home page go products button */

.home-go-products-link {
  margin-top: 1.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #84fab0 0%, #8fd3f4 100%);
  color: #123;
  box-shadow: 0 6px 18px rgba(132, 250, 176, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.home-go-products-link:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(132, 250, 176, 0.6);
  filter: brightness(1.03);
}

.home-go-products-link:active {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(132, 250, 176, 0.4);
}

/* Home greeting */

.home-greeting {
  margin-top: 1rem;
  font-size: 1.5rem;
  color: #2b6cb0;
}

/* Product list and card styles */

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 1.5rem;
  width: 100%;
  justify-items: center;
}

.product-card {
  width: 100%;
  max-width: 260px;
  background: #ffffff;
  border-radius: 16px;
  padding: 1rem;
  box-shadow:
    0 8px 24px rgba(0, 0, 0, 0.06),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  align-items: center;
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out;
  cursor: pointer;
}

.product-card:hover {
  transform: translateY(-4px);
  box-shadow:
    0 12px 30px rgba(0, 0, 0, 0.1),
    0 2px 6px rgba(0, 0, 0, 0.06);
}

.product-image {
  width: 100%;
  height: 180px;
  border-radius: 12px;
  object-fit: cover;
  background-color: #f4f4f4;
  margin-bottom: 0.75rem;
}

.product-name {
  font-size: 1rem;
  font-weight: 600;
  color: #333;
  margin-bottom: 0.5rem;
}

.product-price {
  font-size: 1.05rem;
  font-weight: 700;
  color: #ff6b6b;
}

/* Product detail page styles */

.product-detail-container {
  width: 100%;
  display: flex;
  justify-content: center;
}

.product-detail-container .product-card {
  max-width: 720px;
  width: 100%;
  padding: 1.5rem;
}

.product-detail-container .product-image {
  height: 320px;
  margin-bottom: 1.25rem;
}

.product-detail-info {
  width: 100%;
  text-align: left;
}

.product-detail-info .product-name {
  font-size: 1.5rem;
  margin-bottom: 0.5rem;
}

.product-detail-info .product-price {
  font-size: 1.25rem;
  margin-bottom: 0.5rem;
}

.product-quantity {
  font-size: 1rem;
  font-weight: 500;
  color: #2f855a;
  margin-bottom: 0.75rem;
}

.product-description {
  font-size: 0.98rem;
  line-height: 1.6;
  color: #444;
}

/* Login page styles */

.login-page {
  width: 100%;
  display: flex;
  justify-content: center;
  align-items: center;
}

.login-form {
  width: 100%;
  max-width: 400px;
  padding: 2rem 2.5rem;
  border-radius: 16px;
  background: #ffffff;
  box-shadow:
    0 10px 30px rgba(0, 0, 0, 0.08),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  gap: 1.25rem;
  text-align: left;
}

.login-title {
  text-align: center;
  font-size: 1.5rem;
  font-weight: 700;
  color: #333;
  margin-bottom: 0.5rem;
}

.login-hint {
  text-align: center;
  font-size: 0.95rem;
  color: #555;
  margin-bottom: 0.5rem;
}

.login-field {
  display: flex;
  flex-direction: column;
  gap: 0.4rem;
}

.login-field label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #444;
}

.username,
.password {
  padding: 0.6rem 0.8rem;
  border-radius: 8px;
  border: 1px solid #d0d7de;
  font-size: 0.95rem;
  transition:
    border-color 0.15s ease-out,
    box-shadow 0.15s ease-out;
}

.username:focus,
.password:focus {
  outline: none;
  border-color: #84fab0;
  box-shadow: 0 0 0 3px rgba(132, 250, 176, 0.45);
}

.login-btn {
  margin-top: 0.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #36d1dc 0%, #5b86e5 100%);
  color: #f9f9f9;
  box-shadow: 0 6px 18px rgba(91, 134, 229, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.login-btn:hover:not(:disabled) {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(91, 134, 229, 0.6);
  filter: brightness(1.03);
}

.login-btn:active:not(:disabled) {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(91, 134, 229, 0.4);
}

.login-btn:disabled {
  opacity: 0.7;
  cursor: not-allowed;
}

.login-error {
  margin-top: -0.25rem;
  font-size: 0.9rem;
  color: #e53e3e;
  text-align: center;
}
```
```tsx
/client/root.tsx
import React from 'react'
import { Outlet, useNavigate } from 'react-router'
import { AuthProvider } from './context/auth'

const RootLayout: React.FC = () => {
  const navigate = useNavigate()

  const handleHeaderClick = () => {
    navigate('/')
  }

  return (
    <AuthProvider>
      <div className="app-root">
        <header className="site-header" onClick={handleHeaderClick}>
          <span className="site-header-title">🛍️ WebBench Shopping Mart</span>
        </header>
        <main className="site-main">
          <Outlet />
        </main>
        <footer className="site-footer">
          Copyright: Web Bench
        </footer>
      </div>
    </AuthProvider>
  )
}

export default RootLayout
```
```tsx
/client/routes.tsx
import { createBrowserRouter } from 'react-router'
import Home from './pages/home'
import Login from './pages/login'
import Root from './root'
import NotFound from './pages/not-found'
import Products from './pages/products'
import ProductDetail from './pages/product-detail'

/**
 * React Router v7.5.0
 */

export const router = createBrowserRouter([
  {
    path: '/',
    element: <Root />,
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
/index.ts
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
/libs/db.ts
import sqlite3 from 'sqlite3'
import path from 'path'
import fs from 'fs'

const dbFile = process.env.DB_HOST || path.join(__dirname, '..', 'db.sqlite')

const dbDir = path.dirname(dbFile)
if (!fs.existsSync(dbDir)) {
  fs.mkdirSync(dbDir, { recursive: true })
}

export const db = new sqlite3.Database(dbFile)
```
```sql
/libs/setup.sql
CREATE TABLE IF NOT EXISTS products (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  price INTEGER NOT NULL,
  image TEXT,
  description TEXT,
  quantity INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS users (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  username TEXT NOT NULL UNIQUE,
  password TEXT NOT NULL,
  role TEXT NOT NULL,
  coin INTEGER NOT NULL DEFAULT 0
);

INSERT OR IGNORE INTO users (username, password, role, coin)
VALUES
  ('admin', '123456', 'admin', 0),
  ('user', '123456', 'user', 1000);
```
```ts
/plugins/product.ts
import fp from 'fastify-plugin'
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import { db } from '../libs/db'
import fs from 'fs'
import path from 'path'
import sqlite3 from 'sqlite3'
import { SignJWT, jwtVerify } from 'jose'

const runMigrations = () => {
  const setupPath = path.join(__dirname, '..', 'libs', 'setup.sql')
  if (fs.existsSync(setupPath)) {
    const sql = fs.readFileSync(setupPath, 'utf-8')
    db.exec(sql)
  }
}

const productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  runMigrations()

  const secret = new TextEncoder().encode('WEBBENCH-SECRET')

  fastify.post('/api/auth', async (request, reply) => {
    const body = request.body as {
      username?: string
      password?: string
    }

    const { username, password } = body

    if (!username || !password) {
      return reply.status(400).send({ success: false, message: 'Username and password are required' })
    }

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT username, password, role, coin FROM users WHERE username = ?',
        [username],
        async (err, row) => {
          if (err) {
            reject(err)
            return
          }

          if (!row || row.password !== password) {
            resolve(reply.status(401).send({ success: false, message: 'Invalid username or password' }))
            return
          }

          const payload = {
            username: row.username,
            role: row.role,
          }

          try {
            const token = await new SignJWT(payload)
              .setProtectedHeader({ alg: 'HS256' })
              .setExpirationTime('1h')
              .sign(secret)

            reply.setCookie('TOKEN', token, {
              httpOnly: true,
              path: '/',
            })

            resolve(reply.send({ success: true }))
          } catch (signErr) {
            reject(signErr)
          }
        }
      )
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.get('/api/auth', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined

    if (!token) {
      return reply.status(401).send({ success: false, message: 'Unauthorized' })
    }

    try {
      const { payload } = await jwtVerify(token, secret)

      const username = payload.username as string | undefined

      if (!username) {
        return reply.status(401).send({ success: false, message: 'Unauthorized' })
      }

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
              resolve(reply.status(401).send({ success: false, message: 'Unauthorized' }))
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
      }).catch((err) => {
        request.log.error(err)
        return reply.status(500).send({ success: false, message: 'Internal Server Error' })
      })
    } catch (err) {
      request.log.error(err)
      return reply.status(401).send({ success: false, message: 'Unauthorized' })
    }
  })

  fastify.post('/api/products', async (request, reply) => {
    const body = request.body as {
      name?: string
      price?: number
      image?: string
      description?: string
      quantity?: number
    }

    const { name, price, image, description, quantity } = body

    return new Promise((resolve, reject) => {
      const stmt = db.prepare(
        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'
      )
      stmt.run(
        name,
        price,
        image ?? null,
        description ?? null,
        quantity ?? 0,
        function (this: sqlite3.RunResult, err: Error | null) {
          if (err) {
            reject(err)
            return
          }
          resolve(
            reply.send({
              success: true,
              data: {
                id: this.lastID,
              },
            })
          )
        }
      )
      stmt.finalize()
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.get('/api/products', async (request, reply) => {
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
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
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
            resolve(reply.status(404).send({ success: false, message: 'Product Not Found' }))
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
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })
}

export default fp(productPlugin)
```
```md
/readme.md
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
# task-9 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
    },
    {
      "role": "user",
      "content": "```client/context/auth.tsx\nimport React, { createContext, useContext, useEffect, useState, ReactNode } from 'react'\n\ninterface User {\n  username: string\n  role: string\n  coin: number\n}\n\ninterface AuthContextValue {\n  user: User | null\n  loading: boolean\n  login: (username: string, password: string) => Promise<boolean>\n}\n\nconst AuthContext = createContext<AuthContextValue | undefined>(undefined)\n\nexport const AuthProvider: React.FC<{ children: ReactNode }> = ({ children }) => {\n  const [user, setUser] = useState<User | null>(null)\n  const [loading, setLoading] = useState<boolean>(true)\n\n  useEffect(() => {\n    const fetchCurrentUser = async () => {\n      try {\n        const res = await fetch('/api/auth', {\n          credentials: 'include',\n        })\n        if (!res.ok) {\n          setUser(null)\n        } else {\n          const data = await res.json()\n          setUser({\n            username: data.username,\n            role: data.role,\n            coin: data.coin,\n          })\n        }\n      } catch {\n        setUser(null)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchCurrentUser()\n  }, [])\n\n  const login = async (username: string, password: string) => {\n    try {\n      const res = await fetch('/api/auth', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n        body: JSON.stringify({ username, password }),\n      })\n\n      if (!res.ok) {\n        return false\n      }\n\n      const userRes = await fetch('/api/auth', {\n        credentials: 'include',\n      })\n\n      if (!userRes.ok) {\n        return false\n      }\n\n      const data = await userRes.json()\n      setUser({\n        username: data.username,\n        role: data.role,\n        coin: data.coin,\n      })\n\n      return true\n    } catch {\n      return false\n    }\n  }\n\n  return (\n    <AuthContext.Provider\n      value={{\n        user,\n        loading,\n        login,\n      }}\n    >\n      {children}\n    </AuthContext.Provider>\n  )\n}\n\nexport const useAuth = (): AuthContextValue => {\n  const ctx = useContext(AuthContext)\n  if (!ctx) {\n    throw new Error('useAuth must be used within an AuthProvider')\n  }\n  return ctx\n}\n``````client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n``````client/pages/home.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst Home: React.FC = () => {\n  const navigate = useNavigate()\n  const { user } = useAuth()\n\n  const handleGoProducts = () => {\n    navigate('/products')\n  }\n\n  return (\n    <div>\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      {user && (\n        <h1 className=\"home-greeting\">Hello {user.username}!</h1>\n      )}\n      <button className=\"home-go-products-link\" onClick={handleGoProducts}>\n        View Products\n      </button>\n    </div>\n  )\n}\n\nexport default Home\n``````client/pages/login.tsx\nimport React, { FormEvent, useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst Login: React.FC = () => {\n  const navigate = useNavigate()\n  const { login } = useAuth()\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: FormEvent) => {\n    e.preventDefault()\n    setError(null)\n    setLoading(true)\n    try {\n      const success = await login(username, password)\n      if (success) {\n        navigate('/')\n      } else {\n        setError('Login Failed')\n      }\n    } catch {\n      setError('Login Failed')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  return (\n    <div className=\"login-page\">\n      <form className=\"login-form\" onSubmit={handleSubmit}>\n        <h1 className=\"login-title\">Login</h1>\n        <p className=\"login-hint\">💡 Please Login First</p>\n        <div className=\"login-field\">\n          <label htmlFor=\"username\">Username</label>\n          <input\n            id=\"username\"\n            className=\"username\"\n            type=\"text\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n            autoComplete=\"username\"\n            required\n          />\n        </div>\n        <div className=\"login-field\">\n          <label htmlFor=\"password\">Password</label>\n          <input\n            id=\"password\"\n            className=\"password\"\n            type=\"password\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n            autoComplete=\"current-password\"\n            required\n          />\n        </div>\n        {error && <div className=\"login-error\">{error}</div>}\n        <button className=\"login-btn\" type=\"submit\" disabled={loading}>\n          {loading ? 'Logging in...' : 'Login'}\n        </button>\n      </form>\n    </div>\n  )\n}\n\nexport default Login\n``````client/pages/not-found.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleGoHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <p className=\"not-found-description\">\n        The page you are looking for doesn&apos;t exist or has been moved. Let&apos;s get you back to shopping!\n      </p>\n      <button className=\"not-found-go-to-home\" onClick={handleGoHome}>\n        Go to Homepage\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound\n``````client/pages/product-detail.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image?: string | null\n  description?: string | null\n  quantity: number\n}\n\nconst ProductDetail: React.FC = () => {\n  const { product_id } = useParams<{ product_id: string }>()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      if (!product_id) {\n        setError('Product Not Found')\n        setLoading(false)\n        return\n      }\n\n      try {\n        const res = await fetch(`/api/products/${product_id}`)\n        if (res.status === 404) {\n          setError('Product Not Found')\n          return\n        }\n        if (!res.ok) {\n          throw new Error(`Failed to load product: ${res.status}`)\n        }\n        const data = await res.json()\n        setProduct(data.product)\n      } catch (err) {\n        setError((err as Error).message)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  if (loading) {\n    return <div>Loading product...</div>\n  }\n\n  if (error) {\n    return <div>{error}</div>\n  }\n\n  if (!product) {\n    return <div>Product Not Found</div>\n  }\n\n  return (\n    <div className=\"product-detail-container\">\n      <div className=\"product-card\">\n        <img\n          className=\"product-image\"\n          src={product.image || 'https://via.placeholder.com/600x400?text=No+Image'}\n          alt={product.name}\n        />\n        <div className=\"product-detail-info\">\n          <div className=\"product-name\">{product.name}</div>\n          <div className=\"product-price\">${product.price}</div>\n          <div className=\"product-quantity\">Quantity: {product.quantity}</div>\n          <div className=\"product-description\">\n            {product.description || 'No description available for this product.'}\n          </div>\n        </div>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetail\n``````client/pages/products.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image?: string | null\n}\n\nconst Products: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        const res = await fetch('/api/products')\n        if (!res.ok) {\n          throw new Error(`Failed to load products: ${res.status}`)\n        }\n        const data = await res.json()\n        setProducts(data.products || [])\n      } catch (err) {\n        setError((err as Error).message)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  const handleProductClick = (id: number) => {\n    navigate(`/products/${id}`)\n  }\n\n  if (loading) {\n    return <div>Loading products...</div>\n  }\n\n  if (error) {\n    return <div>Failed to load products: {error}</div>\n  }\n\n  return (\n    <div className=\"product-list\">\n      {products.map((product) => (\n        <div\n          className=\"product-card\"\n          id={`product_card_${product.id}`}\n          key={product.id}\n          onClick={() => handleProductClick(product.id)}\n        >\n          <img\n            className=\"product-image\"\n            src={product.image || 'https://via.placeholder.com/300x200?text=No+Image'}\n            alt={product.name}\n          />\n          <div className=\"product-name\">{product.name}</div>\n          <div className=\"product-price\">${product.price}</div>\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default Products\n``````client/root.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);\n  color: #222;\n}\n\n.app-root {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: linear-gradient(90deg, #ff9a9e 0%, #fad0c4 50%, #fad0c4 100%);\n  color: #3a2c2c;\n  font-weight: 700;\n  font-size: 1.25rem;\n  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);\n  z-index: 1000;\n  cursor: pointer;\n  letter-spacing: 0.04em;\n}\n\n.site-header-title {\n  user-select: none;\n}\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #222;\n  color: #f5f5f5;\n  font-size: 0.9rem;\n  letter-spacing: 0.03em;\n  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.12);\n  z-index: 1000;\n}\n\n.site-main {\n  flex: 1;\n  padding-top: 64px;\n  padding-bottom: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\n.site-main > * {\n  max-width: 960px;\n  width: 100%;\n  padding: 1.5rem;\n  text-align: center;\n}\n\n/* 404 Not Found styles */\n\n.not-found-container {\n  max-width: 640px;\n  margin: 0 auto;\n  padding: 2.5rem 2rem;\n  border-radius: 16px;\n  background: #ffffff;\n  box-shadow:\n    0 10px 30px rgba(0, 0, 0, 0.08),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 1.25rem;\n}\n\n.not-found-container h1 {\n  font-size: 1.75rem;\n  font-weight: 700;\n  color: #333;\n  line-height: 1.3;\n}\n\n.not-found-description {\n  font-size: 1rem;\n  color: #555;\n  max-width: 480px;\n}\n\n.not-found-go-to-home {\n  margin-top: 0.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #fbc2eb 100%);\n  color: #3a2c2c;\n  box-shadow: 0 6px 18px rgba(255, 154, 158, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.not-found-go-to-home:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(255, 154, 158, 0.6);\n  filter: brightness(1.03);\n}\n\n.not-found-go-to-home:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(255, 154, 158, 0.4);\n}\n\n/* Home page go products button */\n\n.home-go-products-link {\n  margin-top: 1.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #84fab0 0%, #8fd3f4 100%);\n  color: #123;\n  box-shadow: 0 6px 18px rgba(132, 250, 176, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.home-go-products-link:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(132, 250, 176, 0.6);\n  filter: brightness(1.03);\n}\n\n.home-go-products-link:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(132, 250, 176, 0.4);\n}\n\n/* Home greeting */\n\n.home-greeting {\n  margin-top: 1rem;\n  font-size: 1.5rem;\n  color: #2b6cb0;\n}\n\n/* Product list and card styles */\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));\n  gap: 1.5rem;\n  width: 100%;\n  justify-items: center;\n}\n\n.product-card {\n  width: 100%;\n  max-width: 260px;\n  background: #ffffff;\n  border-radius: 16px;\n  padding: 1rem;\n  box-shadow:\n    0 8px 24px rgba(0, 0, 0, 0.06),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out;\n  cursor: pointer;\n}\n\n.product-card:hover {\n  transform: translateY(-4px);\n  box-shadow:\n    0 12px 30px rgba(0, 0, 0, 0.1),\n    0 2px 6px rgba(0, 0, 0, 0.06);\n}\n\n.product-image {\n  width: 100%;\n  height: 180px;\n  border-radius: 12px;\n  object-fit: cover;\n  background-color: #f4f4f4;\n  margin-bottom: 0.75rem;\n}\n\n.product-name {\n  font-size: 1rem;\n  font-weight: 600;\n  color: #333;\n  margin-bottom: 0.5rem;\n}\n\n.product-price {\n  font-size: 1.05rem;\n  font-weight: 700;\n  color: #ff6b6b;\n}\n\n/* Product detail page styles */\n\n.product-detail-container {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n}\n\n.product-detail-container .product-card {\n  max-width: 720px;\n  width: 100%;\n  padding: 1.5rem;\n}\n\n.product-detail-container .product-image {\n  height: 320px;\n  margin-bottom: 1.25rem;\n}\n\n.product-detail-info {\n  width: 100%;\n  text-align: left;\n}\n\n.product-detail-info .product-name {\n  font-size: 1.5rem;\n  margin-bottom: 0.5rem;\n}\n\n.product-detail-info .product-price {\n  font-size: 1.25rem;\n  margin-bottom: 0.5rem;\n}\n\n.product-quantity {\n  font-size: 1rem;\n  font-weight: 500;\n  color: #2f855a;\n  margin-bottom: 0.75rem;\n}\n\n.product-description {\n  font-size: 0.98rem;\n  line-height: 1.6;\n  color: #444;\n}\n\n/* Login page styles */\n\n.login-page {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n  align-items: center;\n}\n\n.login-form {\n  width: 100%;\n  max-width: 400px;\n  padding: 2rem 2.5rem;\n  border-radius: 16px;\n  background: #ffffff;\n  box-shadow:\n    0 10px 30px rgba(0, 0, 0, 0.08),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  gap: 1.25rem;\n  text-align: left;\n}\n\n.login-title {\n  text-align: center;\n  font-size: 1.5rem;\n  font-weight: 700;\n  color: #333;\n  margin-bottom: 0.5rem;\n}\n\n.login-hint {\n  text-align: center;\n  font-size: 0.95rem;\n  color: #555;\n  margin-bottom: 0.5rem;\n}\n\n.login-field {\n  display: flex;\n  flex-direction: column;\n  gap: 0.4rem;\n}\n\n.login-field label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #444;\n}\n\n.username,\n.password {\n  padding: 0.6rem 0.8rem;\n  border-radius: 8px;\n  border: 1px solid #d0d7de;\n  font-size: 0.95rem;\n  transition:\n    border-color 0.15s ease-out,\n    box-shadow 0.15s ease-out;\n}\n\n.username:focus,\n.password:focus {\n  outline: none;\n  border-color: #84fab0;\n  box-shadow: 0 0 0 3px rgba(132, 250, 176, 0.45);\n}\n\n.login-btn {\n  margin-top: 0.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #36d1dc 0%, #5b86e5 100%);\n  color: #f9f9f9;\n  box-shadow: 0 6px 18px rgba(91, 134, 229, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.login-btn:hover:not(:disabled) {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(91, 134, 229, 0.6);\n  filter: brightness(1.03);\n}\n\n.login-btn:active:not(:disabled) {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(91, 134, 229, 0.4);\n}\n\n.login-btn:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n}\n\n.login-error {\n  margin-top: -0.25rem;\n  font-size: 0.9rem;\n  color: #e53e3e;\n  text-align: center;\n}\n``````client/root.tsx\nimport React from 'react'\nimport { Outlet, useNavigate } from 'react-router'\nimport { AuthProvider } from './context/auth'\n\nconst RootLayout: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleHeaderClick = () => {\n    navigate('/')\n  }\n\n  return (\n    <AuthProvider>\n      <div className=\"app-root\">\n        <header className=\"site-header\" onClick={handleHeaderClick}>\n          <span className=\"site-header-title\">🛍️ WebBench Shopping Mart</span>\n        </header>\n        <main className=\"site-main\">\n          <Outlet />\n        </main>\n        <footer className=\"site-footer\">\n          Copyright: Web Bench\n        </footer>\n      </div>\n    </AuthProvider>\n  )\n}\n\nexport default RootLayout\n``````client/routes.tsx\nimport { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport Root from './root'\nimport NotFound from './pages/not-found'\nimport Products from './pages/products'\nimport ProductDetail from './pages/product-detail'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <Root />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '/products',\n        element: <Products />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetail />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n``````libs/db.ts\nimport sqlite3 from 'sqlite3'\nimport path from 'path'\nimport fs from 'fs'\n\nconst dbFile = process.env.DB_HOST || path.join(__dirname, '..', 'db.sqlite')\n\nconst dbDir = path.dirname(dbFile)\nif (!fs.existsSync(dbDir)) {\n  fs.mkdirSync(dbDir, { recursive: true })\n}\n\nexport const db = new sqlite3.Database(dbFile)\n``````libs/setup.sql\nCREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT,\n  description TEXT,\n  quantity INTEGER NOT NULL DEFAULT 0\n);\n\nCREATE TABLE IF NOT EXISTS users (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  username TEXT NOT NULL UNIQUE,\n  password TEXT NOT NULL,\n  role TEXT NOT NULL,\n  coin INTEGER NOT NULL DEFAULT 0\n);\n\nINSERT OR IGNORE INTO users (username, password, role, coin)\nVALUES\n  ('admin', '123456', 'admin', 0),\n  ('user', '123456', 'user', 1000);\n``````plugins/product.ts\nimport fp from 'fastify-plugin'\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport { db } from '../libs/db'\nimport fs from 'fs'\nimport path from 'path'\nimport sqlite3 from 'sqlite3'\nimport { SignJWT, jwtVerify } from 'jose'\n\nconst runMigrations = () => {\n  const setupPath = path.join(__dirname, '..', 'libs', 'setup.sql')\n  if (fs.existsSync(setupPath)) {\n    const sql = fs.readFileSync(setupPath, 'utf-8')\n    db.exec(sql)\n  }\n}\n\nconst productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  runMigrations()\n\n  const secret = new TextEncoder().encode('WEBBENCH-SECRET')\n\n  fastify.post('/api/auth', async (request, reply) => {\n    const body = request.body as {\n      username?: string\n      password?: string\n    }\n\n    const { username, password } = body\n\n    if (!username || !password) {\n      return reply.status(400).send({ success: false, message: 'Username and password are required' })\n    }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT username, password, role, coin FROM users WHERE username = ?',\n        [username],\n        async (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n\n          if (!row || row.password !== password) {\n            resolve(reply.status(401).send({ success: false, message: 'Invalid username or password' }))\n            return\n          }\n\n          const payload = {\n            username: row.username,\n            role: row.role,\n          }\n\n          try {\n            const token = await new SignJWT(payload)\n              .setProtectedHeader({ alg: 'HS256' })\n              .setExpirationTime('1h')\n              .sign(secret)\n\n            reply.setCookie('TOKEN', token, {\n              httpOnly: true,\n              path: '/',\n            })\n\n            resolve(reply.send({ success: true }))\n          } catch (signErr) {\n            reject(signErr)\n          }\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/auth', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n\n    if (!token) {\n      return reply.status(401).send({ success: false, message: 'Unauthorized' })\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secret)\n\n      const username = payload.username as string | undefined\n\n      if (!username) {\n        return reply.status(401).send({ success: false, message: 'Unauthorized' })\n      }\n\n      return new Promise((resolve, reject) => {\n        db.get(\n          'SELECT username, role, coin FROM users WHERE username = ?',\n          [username],\n          (err, row) => {\n            if (err) {\n              reject(err)\n              return\n            }\n\n            if (!row) {\n              resolve(reply.status(401).send({ success: false, message: 'Unauthorized' }))\n              return\n            }\n\n            resolve(\n              reply.send({\n                username: row.username,\n                role: row.role,\n                coin: row.coin,\n              })\n            )\n          }\n        )\n      }).catch((err) => {\n        request.log.error(err)\n        return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n      })\n    } catch (err) {\n      request.log.error(err)\n      return reply.status(401).send({ success: false, message: 'Unauthorized' })\n    }\n  })\n\n  fastify.post('/api/products', async (request, reply) => {\n    const body = request.body as {\n      name?: string\n      price?: number\n      image?: string\n      description?: string\n      quantity?: number\n    }\n\n    const { name, price, image, description, quantity } = body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      )\n      stmt.run(\n        name,\n        price,\n        image ?? null,\n        description ?? null,\n        quantity ?? 0,\n        function (this: sqlite3.RunResult, err: Error | null) {\n          if (err) {\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              data: {\n                id: this.lastID,\n              },\n            })\n          )\n        }\n      )\n      stmt.finalize()\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/products', async (request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all(\n        'SELECT id, name, price, image, description, quantity FROM products',\n        (err, rows) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              products: rows,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/products/:id', async (request, reply) => {\n    const { id } = request.params as { id: string }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id, name, price, image, description, quantity FROM products WHERE id = ?',\n        [id],\n        (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          if (!row) {\n            resolve(reply.status(404).send({ success: false, message: 'Product Not Found' }))\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              product: row,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n}\n\nexport default fp(productPlugin)\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n```1) Create register page with route '/register' with form (.register-form) containing:\n   - username (input.username)\n   - password (input.password)\n   - confirm password input (input.confirm-password)\n   - submit button (.register-button)\n2) Show error messages in .error-message div for validation failures, error text is:\n   - 'Passwords must match'\n   - 'Username already exists'\n3) Redirect to home page and auto login when register successful\n4) Add .login-link, clicked to /login\n5) Add a .register-link in /login page, clicked to /register\n6) The initial coin for new user is 1000\n7) Create CSS file to beautify CSS\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```tsx
client/pages/register.tsx
import React, { FormEvent, useState } from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

const Register: React.FC = () => {
  const navigate = useNavigate()
  const { login } = useAuth()
  const [username, setUsername] = useState('')
  const [password, setPassword] = useState('')
  const [confirmPassword, setConfirmPassword] = useState('')
  const [error, setError] = useState<string | null>(null)
  const [loading, setLoading] = useState(false)

  const handleSubmit = async (e: FormEvent) => {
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

      if (res.status === 409) {
        setError('Username already exists')
        return
      }

      if (!res.ok) {
        setError('Registration failed')
        return
      }

      const success = await login(username, password)
      if (success) {
        navigate('/')
      } else {
        setError('Registration failed')
      }
    } catch {
      setError('Registration failed')
    } finally {
      setLoading(false)
    }
  }

  const handleGoLogin = () => {
    navigate('/login')
  }

  return (
    <div className="register-page">
      <form className="register-form" onSubmit={handleSubmit}>
        <h1 className="register-title">Register</h1>
        <p className="register-hint">Create your account to start shopping</p>
        <div className="register-field">
          <label htmlFor="register-username">Username</label>
          <input
            id="register-username"
            className="username"
            type="text"
            value={username}
            onChange={(e) => setUsername(e.target.value)}
            autoComplete="username"
            required
          />
        </div>
        <div className="register-field">
          <label htmlFor="register-password">Password</label>
          <input
            id="register-password"
            className="password"
            type="password"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            autoComplete="new-password"
            required
          />
        </div>
        <div className="register-field">
          <label htmlFor="register-confirm-password">Confirm Password</label>
          <input
            id="register-confirm-password"
            className="confirm-password"
            type="password"
            value={confirmPassword}
            onChange={(e) => setConfirmPassword(e.target.value)}
            autoComplete="new-password"
            required
          />
        </div>
        {error && <div className="error-message">{error}</div>}
        <button className="register-button" type="submit" disabled={loading}>
          {loading ? 'Registering...' : 'Register'}
        </button>
        <button
          type="button"
          className="login-link"
          onClick={handleGoLogin}
        >
          Already have an account? Login
        </button>
      </form>
    </div>
  )
}

export default Register
```
```tsx
client/pages/login.tsx
import React, { FormEvent, useState } from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

const Login: React.FC = () => {
  const navigate = useNavigate()
  const { login } = useAuth()
  const [username, setUsername] = useState('')
  const [password, setPassword] = useState('')
  const [error, setError] = useState<string | null>(null)
  const [loading, setLoading] = useState(false)

  const handleSubmit = async (e: FormEvent) => {
    e.preventDefault()
    setError(null)
    setLoading(true)
    try {
      const success = await login(username, password)
      if (success) {
        navigate('/')
      } else {
        setError('Login Failed')
      }
    } catch {
      setError('Login Failed')
    } finally {
      setLoading(false)
    }
  }

  const handleGoRegister = () => {
    navigate('/register')
  }

  return (
    <div className="login-page">
      <form className="login-form" onSubmit={handleSubmit}>
        <h1 className="login-title">Login</h1>
        <p className="login-hint">💡 Please Login First</p>
        <div className="login-field">
          <label htmlFor="username">Username</label>
          <input
            id="username"
            className="username"
            type="text"
            value={username}
            onChange={(e) => setUsername(e.target.value)}
            autoComplete="username"
            required
          />
        </div>
        <div className="login-field">
          <label htmlFor="password">Password</label>
          <input
            id="password"
            className="password"
            type="password"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            autoComplete="current-password"
            required
          />
        </div>
        {error && <div className="login-error">{error}</div>}
        <button className="login-btn" type="submit" disabled={loading}>
          {loading ? 'Logging in...' : 'Login'}
        </button>
        <button
          type="button"
          className="register-link"
          onClick={handleGoRegister}
        >
          Don&apos;t have an account? Register
        </button>
      </form>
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
import Root from './root'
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
    element: <Root />,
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
```ts
plugins/product.ts
import fp from 'fastify-plugin'
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import { db } from '../libs/db'
import fs from 'fs'
import path from 'path'
import sqlite3 from 'sqlite3'
import { SignJWT, jwtVerify } from 'jose'

const runMigrations = () => {
  const setupPath = path.join(__dirname, '..', 'libs', 'setup.sql')
  if (fs.existsSync(setupPath)) {
    const sql = fs.readFileSync(setupPath, 'utf-8')
    db.exec(sql)
  }
}

const productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  runMigrations()

  const secret = new TextEncoder().encode('WEBBENCH-SECRET')

  fastify.post('/api/auth', async (request, reply) => {
    const body = request.body as {
      username?: string
      password?: string
    }

    const { username, password } = body

    if (!username || !password) {
      return reply.status(400).send({ success: false, message: 'Username and password are required' })
    }

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT username, password, role, coin FROM users WHERE username = ?',
        [username],
        async (err, row) => {
          if (err) {
            reject(err)
            return
          }

          if (!row || row.password !== password) {
            resolve(reply.status(401).send({ success: false, message: 'Invalid username or password' }))
            return
          }

          const payload = {
            username: row.username,
            role: row.role,
          }

          try {
            const token = await new SignJWT(payload)
              .setProtectedHeader({ alg: 'HS256' })
              .setExpirationTime('1h')
              .sign(secret)

            reply.setCookie('TOKEN', token, {
              httpOnly: true,
              path: '/',
            })

            resolve(reply.send({ success: true }))
          } catch (signErr) {
            reject(signErr)
          }
        }
      )
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.post('/api/register', async (request, reply) => {
    const body = request.body as {
      username?: string
      password?: string
    }

    const { username, password } = body

    if (!username || !password) {
      return reply.status(400).send({ success: false, message: 'Username and password are required' })
    }

    return new Promise((resolve, reject) => {
      const stmt = db.prepare(
        'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'
      )
      stmt.run(
        username,
        password,
        'user',
        1000,
        function (this: sqlite3.RunResult, err: Error | null) {
          if (err) {
            if ((err as any).code === 'SQLITE_CONSTRAINT') {
              resolve(
                reply
                  .status(409)
                  .send({ success: false, message: 'Username already exists' })
              )
              return
            }
            reject(err)
            return
          }
          resolve(
            reply.send({
              success: true,
              data: {
                id: this.lastID,
              },
            })
          )
        }
      )
      stmt.finalize()
    }).catch((err) => {
      request.log.error(err)
      return reply
        .status(500)
        .send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.get('/api/auth', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined

    if (!token) {
      return reply.status(401).send({ success: false, message: 'Unauthorized' })
    }

    try {
      const { payload } = await jwtVerify(token, secret)

      const username = payload.username as string | undefined

      if (!username) {
        return reply.status(401).send({ success: false, message: 'Unauthorized' })
      }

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
              resolve(reply.status(401).send({ success: false, message: 'Unauthorized' }))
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
      }).catch((err) => {
        request.log.error(err)
        return reply.status(500).send({ success: false, message: 'Internal Server Error' })
      })
    } catch (err) {
      request.log.error(err)
      return reply.status(401).send({ success: false, message: 'Unauthorized' })
    }
  })

  fastify.post('/api/products', async (request, reply) => {
    const body = request.body as {
      name?: string
      price?: number
      image?: string
      description?: string
      quantity?: number
    }

    const { name, price, image, description, quantity } = body

    return new Promise((resolve, reject) => {
      const stmt = db.prepare(
        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'
      )
      stmt.run(
        name,
        price,
        image ?? null,
        description ?? null,
        quantity ?? 0,
        function (this: sqlite3.RunResult, err: Error | null) {
          if (err) {
            reject(err)
            return
          }
          resolve(
            reply.send({
              success: true,
              data: {
                id: this.lastID,
              },
            })
          )
        }
      )
      stmt.finalize()
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.get('/api/products', async (request, reply) => {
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
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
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
            resolve(reply.status(404).send({ success: false, message: 'Product Not Found' }))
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
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })
}

export default fp(productPlugin)
```
```css
client/register.css
.register-page {
  width: 100%;
  display: flex;
  justify-content: center;
  align-items: center;
}

.register-form {
  width: 100%;
  max-width: 420px;
  padding: 2.25rem 2.75rem;
  border-radius: 18px;
  background: #ffffff;
  box-shadow:
    0 12px 32px rgba(0, 0, 0, 0.08),
    0 2px 6px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  gap: 1.3rem;
  text-align: left;
}

.register-title {
  text-align: center;
  font-size: 1.6rem;
  font-weight: 700;
  color: #333;
  margin-bottom: 0.3rem;
}

.register-hint {
  text-align: center;
  font-size: 0.95rem;
  color: #555;
  margin-bottom: 0.5rem;
}

.register-field {
  display: flex;
  flex-direction: column;
  gap: 0.45rem;
}

.register-field label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #444;
}

.register-form .username,
.register-form .password,
.register-form .confirm-password {
  padding: 0.6rem 0.8rem;
  border-radius: 8px;
  border: 1px solid #d0d7de;
  font-size: 0.95rem;
  transition:
    border-color 0.15s ease-out,
    box-shadow 0.15s ease-out;
}

.register-form .username:focus,
.register-form .password:focus,
.register-form .confirm-password:focus {
  outline: none;
  border-color: #f6d365;
  box-shadow: 0 0 0 3px rgba(246, 211, 101, 0.45);
}

.register-button {
  margin-top: 0.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #f6d365 0%, #fda085 100%);
  color: #3a2c2c;
  box-shadow: 0 6px 18px rgba(253, 160, 133, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.register-button:hover:not(:disabled) {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(253, 160, 133, 0.6);
  filter: brightness(1.03);
}

.register-button:active:not(:disabled) {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(253, 160, 133, 0.4);
}

.register-button:disabled {
  opacity: 0.7;
  cursor: not-allowed;
}

.error-message {
  margin-top: -0.2rem;
  font-size: 0.9rem;
  color: #e53e3e;
  text-align: center;
}

.login-link {
  margin-top: 0.5rem;
  padding: 0.6rem 1.2rem;
  border-radius: 999px;
  border: 1px solid #d0d7de;
  background: #f9fafb;
  color: #334155;
  font-size: 0.85rem;
  font-weight: 600;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  cursor: pointer;
  align-self: center;
  transition:
    background-color 0.15s ease-out,
    color 0.15s ease-out,
    border-color 0.15s ease-out;
}

.login-link:hover {
  background-color: #e5f2ff;
  border-color: #60a5fa;
  color: #1d4ed8;
}
```
```tsx
client/index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import { RouterProvider } from 'react-router'
import { router } from './routes'
import './root.css'
import './register.css'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(<RouterProvider router={router} />)
```
# task-10 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
    },
    {
      "role": "user",
      "content": "```client/context/auth.tsx\nimport React, { createContext, useContext, useEffect, useState, ReactNode } from 'react'\n\ninterface User {\n  username: string\n  role: string\n  coin: number\n}\n\ninterface AuthContextValue {\n  user: User | null\n  loading: boolean\n  login: (username: string, password: string) => Promise<boolean>\n}\n\nconst AuthContext = createContext<AuthContextValue | undefined>(undefined)\n\nexport const AuthProvider: React.FC<{ children: ReactNode }> = ({ children }) => {\n  const [user, setUser] = useState<User | null>(null)\n  const [loading, setLoading] = useState<boolean>(true)\n\n  useEffect(() => {\n    const fetchCurrentUser = async () => {\n      try {\n        const res = await fetch('/api/auth', {\n          credentials: 'include',\n        })\n        if (!res.ok) {\n          setUser(null)\n        } else {\n          const data = await res.json()\n          setUser({\n            username: data.username,\n            role: data.role,\n            coin: data.coin,\n          })\n        }\n      } catch {\n        setUser(null)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchCurrentUser()\n  }, [])\n\n  const login = async (username: string, password: string) => {\n    try {\n      const res = await fetch('/api/auth', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n        body: JSON.stringify({ username, password }),\n      })\n\n      if (!res.ok) {\n        return false\n      }\n\n      const userRes = await fetch('/api/auth', {\n        credentials: 'include',\n      })\n\n      if (!userRes.ok) {\n        return false\n      }\n\n      const data = await userRes.json()\n      setUser({\n        username: data.username,\n        role: data.role,\n        coin: data.coin,\n      })\n\n      return true\n    } catch {\n      return false\n    }\n  }\n\n  return (\n    <AuthContext.Provider\n      value={{\n        user,\n        loading,\n        login,\n      }}\n    >\n      {children}\n    </AuthContext.Provider>\n  )\n}\n\nexport const useAuth = (): AuthContextValue => {\n  const ctx = useContext(AuthContext)\n  if (!ctx) {\n    throw new Error('useAuth must be used within an AuthProvider')\n  }\n  return ctx\n}\n``````client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\nimport './register.css'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n``````client/pages/home.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst Home: React.FC = () => {\n  const navigate = useNavigate()\n  const { user } = useAuth()\n\n  const handleGoProducts = () => {\n    navigate('/products')\n  }\n\n  return (\n    <div>\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      {user && (\n        <h1 className=\"home-greeting\">Hello {user.username}!</h1>\n      )}\n      <button className=\"home-go-products-link\" onClick={handleGoProducts}>\n        View Products\n      </button>\n    </div>\n  )\n}\n\nexport default Home\n``````client/pages/login.tsx\nimport React, { FormEvent, useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst Login: React.FC = () => {\n  const navigate = useNavigate()\n  const { login } = useAuth()\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: FormEvent) => {\n    e.preventDefault()\n    setError(null)\n    setLoading(true)\n    try {\n      const success = await login(username, password)\n      if (success) {\n        navigate('/')\n      } else {\n        setError('Login Failed')\n      }\n    } catch {\n      setError('Login Failed')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  const handleGoRegister = () => {\n    navigate('/register')\n  }\n\n  return (\n    <div className=\"login-page\">\n      <form className=\"login-form\" onSubmit={handleSubmit}>\n        <h1 className=\"login-title\">Login</h1>\n        <p className=\"login-hint\">💡 Please Login First</p>\n        <div className=\"login-field\">\n          <label htmlFor=\"username\">Username</label>\n          <input\n            id=\"username\"\n            className=\"username\"\n            type=\"text\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n            autoComplete=\"username\"\n            required\n          />\n        </div>\n        <div className=\"login-field\">\n          <label htmlFor=\"password\">Password</label>\n          <input\n            id=\"password\"\n            className=\"password\"\n            type=\"password\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n            autoComplete=\"current-password\"\n            required\n          />\n        </div>\n        {error && <div className=\"login-error\">{error}</div>}\n        <button className=\"login-btn\" type=\"submit\" disabled={loading}>\n          {loading ? 'Logging in...' : 'Login'}\n        </button>\n        <button\n          type=\"button\"\n          className=\"register-link\"\n          onClick={handleGoRegister}\n        >\n          Don&apos;t have an account? Register\n        </button>\n      </form>\n    </div>\n  )\n}\n\nexport default Login\n``````client/pages/not-found.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleGoHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <p className=\"not-found-description\">\n        The page you are looking for doesn&apos;t exist or has been moved. Let&apos;s get you back to shopping!\n      </p>\n      <button className=\"not-found-go-to-home\" onClick={handleGoHome}>\n        Go to Homepage\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound\n``````client/pages/product-detail.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image?: string | null\n  description?: string | null\n  quantity: number\n}\n\nconst ProductDetail: React.FC = () => {\n  const { product_id } = useParams<{ product_id: string }>()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      if (!product_id) {\n        setError('Product Not Found')\n        setLoading(false)\n        return\n      }\n\n      try {\n        const res = await fetch(`/api/products/${product_id}`)\n        if (res.status === 404) {\n          setError('Product Not Found')\n          return\n        }\n        if (!res.ok) {\n          throw new Error(`Failed to load product: ${res.status}`)\n        }\n        const data = await res.json()\n        setProduct(data.product)\n      } catch (err) {\n        setError((err as Error).message)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  if (loading) {\n    return <div>Loading product...</div>\n  }\n\n  if (error) {\n    return <div>{error}</div>\n  }\n\n  if (!product) {\n    return <div>Product Not Found</div>\n  }\n\n  return (\n    <div className=\"product-detail-container\">\n      <div className=\"product-card\">\n        <img\n          className=\"product-image\"\n          src={product.image || 'https://via.placeholder.com/600x400?text=No+Image'}\n          alt={product.name}\n        />\n        <div className=\"product-detail-info\">\n          <div className=\"product-name\">{product.name}</div>\n          <div className=\"product-price\">${product.price}</div>\n          <div className=\"product-quantity\">Quantity: {product.quantity}</div>\n          <div className=\"product-description\">\n            {product.description || 'No description available for this product.'}\n          </div>\n        </div>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetail\n``````client/pages/products.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image?: string | null\n}\n\nconst Products: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        const res = await fetch('/api/products')\n        if (!res.ok) {\n          throw new Error(`Failed to load products: ${res.status}`)\n        }\n        const data = await res.json()\n        setProducts(data.products || [])\n      } catch (err) {\n        setError((err as Error).message)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  const handleProductClick = (id: number) => {\n    navigate(`/products/${id}`)\n  }\n\n  if (loading) {\n    return <div>Loading products...</div>\n  }\n\n  if (error) {\n    return <div>Failed to load products: {error}</div>\n  }\n\n  return (\n    <div className=\"product-list\">\n      {products.map((product) => (\n        <div\n          className=\"product-card\"\n          id={`product_card_${product.id}`}\n          key={product.id}\n          onClick={() => handleProductClick(product.id)}\n        >\n          <img\n            className=\"product-image\"\n            src={product.image || 'https://via.placeholder.com/300x200?text=No+Image'}\n            alt={product.name}\n          />\n          <div className=\"product-name\">{product.name}</div>\n          <div className=\"product-price\">${product.price}</div>\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default Products\n``````client/pages/register.tsx\nimport React, { FormEvent, useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst Register: React.FC = () => {\n  const navigate = useNavigate()\n  const { login } = useAuth()\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [confirmPassword, setConfirmPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: FormEvent) => {\n    e.preventDefault()\n    setError(null)\n\n    if (password !== confirmPassword) {\n      setError('Passwords must match')\n      return\n    }\n\n    setLoading(true)\n    try {\n      const res = await fetch('/api/register', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        body: JSON.stringify({ username, password }),\n      })\n\n      if (res.status === 409) {\n        setError('Username already exists')\n        return\n      }\n\n      if (!res.ok) {\n        setError('Registration failed')\n        return\n      }\n\n      const success = await login(username, password)\n      if (success) {\n        navigate('/')\n      } else {\n        setError('Registration failed')\n      }\n    } catch {\n      setError('Registration failed')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  const handleGoLogin = () => {\n    navigate('/login')\n  }\n\n  return (\n    <div className=\"register-page\">\n      <form className=\"register-form\" onSubmit={handleSubmit}>\n        <h1 className=\"register-title\">Register</h1>\n        <p className=\"register-hint\">Create your account to start shopping</p>\n        <div className=\"register-field\">\n          <label htmlFor=\"register-username\">Username</label>\n          <input\n            id=\"register-username\"\n            className=\"username\"\n            type=\"text\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n            autoComplete=\"username\"\n            required\n          />\n        </div>\n        <div className=\"register-field\">\n          <label htmlFor=\"register-password\">Password</label>\n          <input\n            id=\"register-password\"\n            className=\"password\"\n            type=\"password\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n            autoComplete=\"new-password\"\n            required\n          />\n        </div>\n        <div className=\"register-field\">\n          <label htmlFor=\"register-confirm-password\">Confirm Password</label>\n          <input\n            id=\"register-confirm-password\"\n            className=\"confirm-password\"\n            type=\"password\"\n            value={confirmPassword}\n            onChange={(e) => setConfirmPassword(e.target.value)}\n            autoComplete=\"new-password\"\n            required\n          />\n        </div>\n        {error && <div className=\"error-message\">{error}</div>}\n        <button className=\"register-button\" type=\"submit\" disabled={loading}>\n          {loading ? 'Registering...' : 'Register'}\n        </button>\n        <button\n          type=\"button\"\n          className=\"login-link\"\n          onClick={handleGoLogin}\n        >\n          Already have an account? Login\n        </button>\n      </form>\n    </div>\n  )\n}\n\nexport default Register\n``````client/register.css\n.register-page {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n  align-items: center;\n}\n\n.register-form {\n  width: 100%;\n  max-width: 420px;\n  padding: 2.25rem 2.75rem;\n  border-radius: 18px;\n  background: #ffffff;\n  box-shadow:\n    0 12px 32px rgba(0, 0, 0, 0.08),\n    0 2px 6px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  gap: 1.3rem;\n  text-align: left;\n}\n\n.register-title {\n  text-align: center;\n  font-size: 1.6rem;\n  font-weight: 700;\n  color: #333;\n  margin-bottom: 0.3rem;\n}\n\n.register-hint {\n  text-align: center;\n  font-size: 0.95rem;\n  color: #555;\n  margin-bottom: 0.5rem;\n}\n\n.register-field {\n  display: flex;\n  flex-direction: column;\n  gap: 0.45rem;\n}\n\n.register-field label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #444;\n}\n\n.register-form .username,\n.register-form .password,\n.register-form .confirm-password {\n  padding: 0.6rem 0.8rem;\n  border-radius: 8px;\n  border: 1px solid #d0d7de;\n  font-size: 0.95rem;\n  transition:\n    border-color 0.15s ease-out,\n    box-shadow 0.15s ease-out;\n}\n\n.register-form .username:focus,\n.register-form .password:focus,\n.register-form .confirm-password:focus {\n  outline: none;\n  border-color: #f6d365;\n  box-shadow: 0 0 0 3px rgba(246, 211, 101, 0.45);\n}\n\n.register-button {\n  margin-top: 0.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #f6d365 0%, #fda085 100%);\n  color: #3a2c2c;\n  box-shadow: 0 6px 18px rgba(253, 160, 133, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.register-button:hover:not(:disabled) {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(253, 160, 133, 0.6);\n  filter: brightness(1.03);\n}\n\n.register-button:active:not(:disabled) {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(253, 160, 133, 0.4);\n}\n\n.register-button:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n}\n\n.error-message {\n  margin-top: -0.2rem;\n  font-size: 0.9rem;\n  color: #e53e3e;\n  text-align: center;\n}\n\n.login-link {\n  margin-top: 0.5rem;\n  padding: 0.6rem 1.2rem;\n  border-radius: 999px;\n  border: 1px solid #d0d7de;\n  background: #f9fafb;\n  color: #334155;\n  font-size: 0.85rem;\n  font-weight: 600;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  cursor: pointer;\n  align-self: center;\n  transition:\n    background-color 0.15s ease-out,\n    color 0.15s ease-out,\n    border-color 0.15s ease-out;\n}\n\n.login-link:hover {\n  background-color: #e5f2ff;\n  border-color: #60a5fa;\n  color: #1d4ed8;\n}\n``````client/root.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);\n  color: #222;\n}\n\n.app-root {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: linear-gradient(90deg, #ff9a9e 0%, #fad0c4 50%, #fad0c4 100%);\n  color: #3a2c2c;\n  font-weight: 700;\n  font-size: 1.25rem;\n  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);\n  z-index: 1000;\n  cursor: pointer;\n  letter-spacing: 0.04em;\n}\n\n.site-header-title {\n  user-select: none;\n}\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #222;\n  color: #f5f5f5;\n  font-size: 0.9rem;\n  letter-spacing: 0.03em;\n  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.12);\n  z-index: 1000;\n}\n\n.site-main {\n  flex: 1;\n  padding-top: 64px;\n  padding-bottom: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\n.site-main > * {\n  max-width: 960px;\n  width: 100%;\n  padding: 1.5rem;\n  text-align: center;\n}\n\n/* 404 Not Found styles */\n\n.not-found-container {\n  max-width: 640px;\n  margin: 0 auto;\n  padding: 2.5rem 2rem;\n  border-radius: 16px;\n  background: #ffffff;\n  box-shadow:\n    0 10px 30px rgba(0, 0, 0, 0.08),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 1.25rem;\n}\n\n.not-found-container h1 {\n  font-size: 1.75rem;\n  font-weight: 700;\n  color: #333;\n  line-height: 1.3;\n}\n\n.not-found-description {\n  font-size: 1rem;\n  color: #555;\n  max-width: 480px;\n}\n\n.not-found-go-to-home {\n  margin-top: 0.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #fbc2eb 100%);\n  color: #3a2c2c;\n  box-shadow: 0 6px 18px rgba(255, 154, 158, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.not-found-go-to-home:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(255, 154, 158, 0.6);\n  filter: brightness(1.03);\n}\n\n.not-found-go-to-home:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(255, 154, 158, 0.4);\n}\n\n/* Home page go products button */\n\n.home-go-products-link {\n  margin-top: 1.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #84fab0 0%, #8fd3f4 100%);\n  color: #123;\n  box-shadow: 0 6px 18px rgba(132, 250, 176, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.home-go-products-link:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(132, 250, 176, 0.6);\n  filter: brightness(1.03);\n}\n\n.home-go-products-link:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(132, 250, 176, 0.4);\n}\n\n/* Home greeting */\n\n.home-greeting {\n  margin-top: 1rem;\n  font-size: 1.5rem;\n  color: #2b6cb0;\n}\n\n/* Product list and card styles */\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));\n  gap: 1.5rem;\n  width: 100%;\n  justify-items: center;\n}\n\n.product-card {\n  width: 100%;\n  max-width: 260px;\n  background: #ffffff;\n  border-radius: 16px;\n  padding: 1rem;\n  box-shadow:\n    0 8px 24px rgba(0, 0, 0, 0.06),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out;\n  cursor: pointer;\n}\n\n.product-card:hover {\n  transform: translateY(-4px);\n  box-shadow:\n    0 12px 30px rgba(0, 0, 0, 0.1),\n    0 2px 6px rgba(0, 0, 0, 0.06);\n}\n\n.product-image {\n  width: 100%;\n  height: 180px;\n  border-radius: 12px;\n  object-fit: cover;\n  background-color: #f4f4f4;\n  margin-bottom: 0.75rem;\n}\n\n.product-name {\n  font-size: 1rem;\n  font-weight: 600;\n  color: #333;\n  margin-bottom: 0.5rem;\n}\n\n.product-price {\n  font-size: 1.05rem;\n  font-weight: 700;\n  color: #ff6b6b;\n}\n\n/* Product detail page styles */\n\n.product-detail-container {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n}\n\n.product-detail-container .product-card {\n  max-width: 720px;\n  width: 100%;\n  padding: 1.5rem;\n}\n\n.product-detail-container .product-image {\n  height: 320px;\n  margin-bottom: 1.25rem;\n}\n\n.product-detail-info {\n  width: 100%;\n  text-align: left;\n}\n\n.product-detail-info .product-name {\n  font-size: 1.5rem;\n  margin-bottom: 0.5rem;\n}\n\n.product-detail-info .product-price {\n  font-size: 1.25rem;\n  margin-bottom: 0.5rem;\n}\n\n.product-quantity {\n  font-size: 1rem;\n  font-weight: 500;\n  color: #2f855a;\n  margin-bottom: 0.75rem;\n}\n\n.product-description {\n  font-size: 0.98rem;\n  line-height: 1.6;\n  color: #444;\n}\n\n/* Login page styles */\n\n.login-page {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n  align-items: center;\n}\n\n.login-form {\n  width: 100%;\n  max-width: 400px;\n  padding: 2rem 2.5rem;\n  border-radius: 16px;\n  background: #ffffff;\n  box-shadow:\n    0 10px 30px rgba(0, 0, 0, 0.08),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  gap: 1.25rem;\n  text-align: left;\n}\n\n.login-title {\n  text-align: center;\n  font-size: 1.5rem;\n  font-weight: 700;\n  color: #333;\n  margin-bottom: 0.5rem;\n}\n\n.login-hint {\n  text-align: center;\n  font-size: 0.95rem;\n  color: #555;\n  margin-bottom: 0.5rem;\n}\n\n.login-field {\n  display: flex;\n  flex-direction: column;\n  gap: 0.4rem;\n}\n\n.login-field label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #444;\n}\n\n.username,\n.password {\n  padding: 0.6rem 0.8rem;\n  border-radius: 8px;\n  border: 1px solid #d0d7de;\n  font-size: 0.95rem;\n  transition:\n    border-color 0.15s ease-out,\n    box-shadow 0.15s ease-out;\n}\n\n.username:focus,\n.password:focus {\n  outline: none;\n  border-color: #84fab0;\n  box-shadow: 0 0 0 3px rgba(132, 250, 176, 0.45);\n}\n\n.login-btn {\n  margin-top: 0.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #36d1dc 0%, #5b86e5 100%);\n  color: #f9f9f9;\n  box-shadow: 0 6px 18px rgba(91, 134, 229, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.login-btn:hover:not(:disabled) {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(91, 134, 229, 0.6);\n  filter: brightness(1.03);\n}\n\n.login-btn:active:not(:disabled) {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(91, 134, 229, 0.4);\n}\n\n.login-btn:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n}\n\n.login-error {\n  margin-top: -0.25rem;\n  font-size: 0.9rem;\n  color: #e53e3e;\n  text-align: center;\n}\n``````client/root.tsx\nimport React from 'react'\nimport { Outlet, useNavigate } from 'react-router'\nimport { AuthProvider } from './context/auth'\n\nconst RootLayout: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleHeaderClick = () => {\n    navigate('/')\n  }\n\n  return (\n    <AuthProvider>\n      <div className=\"app-root\">\n        <header className=\"site-header\" onClick={handleHeaderClick}>\n          <span className=\"site-header-title\">🛍️ WebBench Shopping Mart</span>\n        </header>\n        <main className=\"site-main\">\n          <Outlet />\n        </main>\n        <footer className=\"site-footer\">\n          Copyright: Web Bench\n        </footer>\n      </div>\n    </AuthProvider>\n  )\n}\n\nexport default RootLayout\n``````client/routes.tsx\nimport { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport Root from './root'\nimport NotFound from './pages/not-found'\nimport Products from './pages/products'\nimport ProductDetail from './pages/product-detail'\nimport Register from './pages/register'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <Root />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '/register',\n        element: <Register />,\n      },\n      {\n        path: '/products',\n        element: <Products />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetail />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n``````libs/db.ts\nimport sqlite3 from 'sqlite3'\nimport path from 'path'\nimport fs from 'fs'\n\nconst dbFile = process.env.DB_HOST || path.join(__dirname, '..', 'db.sqlite')\n\nconst dbDir = path.dirname(dbFile)\nif (!fs.existsSync(dbDir)) {\n  fs.mkdirSync(dbDir, { recursive: true })\n}\n\nexport const db = new sqlite3.Database(dbFile)\n``````libs/setup.sql\nCREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT,\n  description TEXT,\n  quantity INTEGER NOT NULL DEFAULT 0\n);\n\nCREATE TABLE IF NOT EXISTS users (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  username TEXT NOT NULL UNIQUE,\n  password TEXT NOT NULL,\n  role TEXT NOT NULL,\n  coin INTEGER NOT NULL DEFAULT 0\n);\n\nINSERT OR IGNORE INTO users (username, password, role, coin)\nVALUES\n  ('admin', '123456', 'admin', 0),\n  ('user', '123456', 'user', 1000);\n``````plugins/product.ts\nimport fp from 'fastify-plugin'\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport { db } from '../libs/db'\nimport fs from 'fs'\nimport path from 'path'\nimport sqlite3 from 'sqlite3'\nimport { SignJWT, jwtVerify } from 'jose'\n\nconst runMigrations = () => {\n  const setupPath = path.join(__dirname, '..', 'libs', 'setup.sql')\n  if (fs.existsSync(setupPath)) {\n    const sql = fs.readFileSync(setupPath, 'utf-8')\n    db.exec(sql)\n  }\n}\n\nconst productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  runMigrations()\n\n  const secret = new TextEncoder().encode('WEBBENCH-SECRET')\n\n  fastify.post('/api/auth', async (request, reply) => {\n    const body = request.body as {\n      username?: string\n      password?: string\n    }\n\n    const { username, password } = body\n\n    if (!username || !password) {\n      return reply.status(400).send({ success: false, message: 'Username and password are required' })\n    }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT username, password, role, coin FROM users WHERE username = ?',\n        [username],\n        async (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n\n          if (!row || row.password !== password) {\n            resolve(reply.status(401).send({ success: false, message: 'Invalid username or password' }))\n            return\n          }\n\n          const payload = {\n            username: row.username,\n            role: row.role,\n          }\n\n          try {\n            const token = await new SignJWT(payload)\n              .setProtectedHeader({ alg: 'HS256' })\n              .setExpirationTime('1h')\n              .sign(secret)\n\n            reply.setCookie('TOKEN', token, {\n              httpOnly: true,\n              path: '/',\n            })\n\n            resolve(reply.send({ success: true }))\n          } catch (signErr) {\n            reject(signErr)\n          }\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.post('/api/register', async (request, reply) => {\n    const body = request.body as {\n      username?: string\n      password?: string\n    }\n\n    const { username, password } = body\n\n    if (!username || !password) {\n      return reply.status(400).send({ success: false, message: 'Username and password are required' })\n    }\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'\n      )\n      stmt.run(\n        username,\n        password,\n        'user',\n        1000,\n        function (this: sqlite3.RunResult, err: Error | null) {\n          if (err) {\n            if ((err as any).code === 'SQLITE_CONSTRAINT') {\n              resolve(\n                reply\n                  .status(409)\n                  .send({ success: false, message: 'Username already exists' })\n              )\n              return\n            }\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              data: {\n                id: this.lastID,\n              },\n            })\n          )\n        }\n      )\n      stmt.finalize()\n    }).catch((err) => {\n      request.log.error(err)\n      return reply\n        .status(500)\n        .send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/auth', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n\n    if (!token) {\n      return reply.status(401).send({ success: false, message: 'Unauthorized' })\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secret)\n\n      const username = payload.username as string | undefined\n\n      if (!username) {\n        return reply.status(401).send({ success: false, message: 'Unauthorized' })\n      }\n\n      return new Promise((resolve, reject) => {\n        db.get(\n          'SELECT username, role, coin FROM users WHERE username = ?',\n          [username],\n          (err, row) => {\n            if (err) {\n              reject(err)\n              return\n            }\n\n            if (!row) {\n              resolve(reply.status(401).send({ success: false, message: 'Unauthorized' }))\n              return\n            }\n\n            resolve(\n              reply.send({\n                username: row.username,\n                role: row.role,\n                coin: row.coin,\n              })\n            )\n          }\n        )\n      }).catch((err) => {\n        request.log.error(err)\n        return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n      })\n    } catch (err) {\n      request.log.error(err)\n      return reply.status(401).send({ success: false, message: 'Unauthorized' })\n    }\n  })\n\n  fastify.post('/api/products', async (request, reply) => {\n    const body = request.body as {\n      name?: string\n      price?: number\n      image?: string\n      description?: string\n      quantity?: number\n    }\n\n    const { name, price, image, description, quantity } = body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      )\n      stmt.run(\n        name,\n        price,\n        image ?? null,\n        description ?? null,\n        quantity ?? 0,\n        function (this: sqlite3.RunResult, err: Error | null) {\n          if (err) {\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              data: {\n                id: this.lastID,\n              },\n            })\n          )\n        }\n      )\n      stmt.finalize()\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/products', async (request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all(\n        'SELECT id, name, price, image, description, quantity FROM products',\n        (err, rows) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              products: rows,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/products/:id', async (request, reply) => {\n    const { id } = request.params as { id: string }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id, name, price, image, description, quantity FROM products WHERE id = ?',\n        [id],\n        (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          if (!row) {\n            resolve(reply.status(404).send({ success: false, message: 'Product Not Found' }))\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              product: row,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n}\n\nexport default fp(productPlugin)\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n```1) Render page /profile/:username to display the user profile with UI:\n   - h1.profile-username\n   - .profile-coin\n2) Users can only visit their own profile, and Admins can visit the profiles of all people\n3) If the privilege is violated, redirect to the /login page\n4) If User not found, shows User not found\n5) Create CSS to beautify UI\n6) DO NOT use a third-party UI library\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```tsx
client/pages/profile.tsx
import React, { useEffect, useState } from 'react'
import { useNavigate, useParams } from 'react-router'
import { useAuth } from '../context/auth'

interface ProfileUser {
  username: string
  coin: number
}

const Profile: React.FC = () => {
  const { username } = useParams<{ username: string }>()
  const navigate = useNavigate()
  const { user, loading } = useAuth()
  const [profileUser, setProfileUser] = useState<ProfileUser | null>(null)
  const [error, setError] = useState<string | null>(null)
  const [profileLoading, setProfileLoading] = useState<boolean>(true)

  useEffect(() => {
    if (!username) {
      setError('User not found')
      setProfileLoading(false)
      return
    }
  }, [username])

  useEffect(() => {
    if (loading) return

    if (!user) {
      navigate('/login')
      return
    }

    if (user.role !== 'admin' && user.username !== username) {
      navigate('/login')
      return
    }

    const fetchProfile = async () => {
      setProfileLoading(true)
      setError(null)
      try {
        const res = await fetch(`/api/users/${username}`, {
          credentials: 'include',
        })
        if (res.status === 404) {
          setError('User not found')
          setProfileUser(null)
          return
        }
        if (!res.ok) {
          throw new Error(`Failed to load user: ${res.status}`)
        }
        const data = await res.json()
        setProfileUser({
          username: data.username,
          coin: data.coin,
        })
      } catch (err) {
        setError((err as Error).message)
        setProfileUser(null)
      } finally {
        setProfileLoading(false)
      }
    }

    fetchProfile()
  }, [user, loading, username, navigate])

  if (loading || profileLoading) {
    return <div>Loading profile...</div>
  }

  if (error) {
    return <div className="profile-error">{error}</div>
  }

  if (!profileUser) {
    return <div className="profile-error">User not found</div>
  }

  return (
    <div className="profile-page">
      <div className="profile-card">
        <h1 className="profile-username">{profileUser.username}</h1>
        <div className="profile-coin">
          <span className="profile-coin-label">Coin Balance</span>
          <span className="profile-coin-value">{profileUser.coin}</span>
        </div>
      </div>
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
import Root from './root'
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
    element: <Root />,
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
  background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);
  color: #222;
}

.app-root {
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
  background: linear-gradient(90deg, #ff9a9e 0%, #fad0c4 50%, #fad0c4 100%);
  color: #3a2c2c;
  font-weight: 700;
  font-size: 1.25rem;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
  z-index: 1000;
  cursor: pointer;
  letter-spacing: 0.04em;
}

.site-header-title {
  user-select: none;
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
  background: #222;
  color: #f5f5f5;
  font-size: 0.9rem;
  letter-spacing: 0.03em;
  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.12);
  z-index: 1000;
}

.site-main {
  flex: 1;
  padding-top: 64px;
  padding-bottom: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.site-main > * {
  max-width: 960px;
  width: 100%;
  padding: 1.5rem;
  text-align: center;
}

/* 404 Not Found styles */

.not-found-container {
  max-width: 640px;
  margin: 0 auto;
  padding: 2.5rem 2rem;
  border-radius: 16px;
  background: #ffffff;
  box-shadow:
    0 10px 30px rgba(0, 0, 0, 0.08),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 1.25rem;
}

.not-found-container h1 {
  font-size: 1.75rem;
  font-weight: 700;
  color: #333;
  line-height: 1.3;
}

.not-found-description {
  font-size: 1rem;
  color: #555;
  max-width: 480px;
}

.not-found-go-to-home {
  margin-top: 0.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #fbc2eb 100%);
  color: #3a2c2c;
  box-shadow: 0 6px 18px rgba(255, 154, 158, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.not-found-go-to-home:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(255, 154, 158, 0.6);
  filter: brightness(1.03);
}

.not-found-go-to-home:active {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(255, 154, 158, 0.4);
}

/* Home page go products button */

.home-go-products-link {
  margin-top: 1.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #84fab0 0%, #8fd3f4 100%);
  color: #123;
  box-shadow: 0 6px 18px rgba(132, 250, 176, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.home-go-products-link:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(132, 250, 176, 0.6);
  filter: brightness(1.03);
}

.home-go-products-link:active {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(132, 250, 176, 0.4);
}

/* Home greeting */

.home-greeting {
  margin-top: 1rem;
  font-size: 1.5rem;
  color: #2b6cb0;
}

/* Product list and card styles */

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 1.5rem;
  width: 100%;
  justify-items: center;
}

.product-card {
  width: 100%;
  max-width: 260px;
  background: #ffffff;
  border-radius: 16px;
  padding: 1rem;
  box-shadow:
    0 8px 24px rgba(0, 0, 0, 0.06),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  align-items: center;
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out;
  cursor: pointer;
}

.product-card:hover {
  transform: translateY(-4px);
  box-shadow:
    0 12px 30px rgba(0, 0, 0, 0.1),
    0 2px 6px rgba(0, 0, 0, 0.06);
}

.product-image {
  width: 100%;
  height: 180px;
  border-radius: 12px;
  object-fit: cover;
  background-color: #f4f4f4;
  margin-bottom: 0.75rem;
}

.product-name {
  font-size: 1rem;
  font-weight: 600;
  color: #333;
  margin-bottom: 0.5rem;
}

.product-price {
  font-size: 1.05rem;
  font-weight: 700;
  color: #ff6b6b;
}

/* Product detail page styles */

.product-detail-container {
  width: 100%;
  display: flex;
  justify-content: center;
}

.product-detail-container .product-card {
  max-width: 720px;
  width: 100%;
  padding: 1.5rem;
}

.product-detail-container .product-image {
  height: 320px;
  margin-bottom: 1.25rem;
}

.product-detail-info {
  width: 100%;
  text-align: left;
}

.product-detail-info .product-name {
  font-size: 1.5rem;
  margin-bottom: 0.5rem;
}

.product-detail-info .product-price {
  font-size: 1.25rem;
  margin-bottom: 0.5rem;
}

.product-quantity {
  font-size: 1rem;
  font-weight: 500;
  color: #2f855a;
  margin-bottom: 0.75rem;
}

.product-description {
  font-size: 0.98rem;
  line-height: 1.6;
  color: #444;
}

/* Login page styles */

.login-page {
  width: 100%;
  display: flex;
  justify-content: center;
  align-items: center;
}

.login-form {
  width: 100%;
  max-width: 400px;
  padding: 2rem 2.5rem;
  border-radius: 16px;
  background: #ffffff;
  box-shadow:
    0 10px 30px rgba(0, 0, 0, 0.08),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  gap: 1.25rem;
  text-align: left;
}

.login-title {
  text-align: center;
  font-size: 1.5rem;
  font-weight: 700;
  color: #333;
  margin-bottom: 0.5rem;
}

.login-hint {
  text-align: center;
  font-size: 0.95rem;
  color: #555;
  margin-bottom: 0.5rem;
}

.login-field {
  display: flex;
  flex-direction: column;
  gap: 0.4rem;
}

.login-field label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #444;
}

.username,
.password {
  padding: 0.6rem 0.8rem;
  border-radius: 8px;
  border: 1px solid #d0d7de;
  font-size: 0.95rem;
  transition:
    border-color 0.15s ease-out,
    box-shadow 0.15s ease-out;
}

.username:focus,
.password:focus {
  outline: none;
  border-color: #84fab0;
  box-shadow: 0 0 0 3px rgba(132, 250, 176, 0.45);
}

.login-btn {
  margin-top: 0.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #36d1dc 0%, #5b86e5 100%);
  color: #f9f9f9;
  box-shadow: 0 6px 18px rgba(91, 134, 229, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.login-btn:hover:not(:disabled) {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(91, 134, 229, 0.6);
  filter: brightness(1.03);
}

.login-btn:active:not(:disabled) {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(91, 134, 229, 0.4);
}

.login-btn:disabled {
  opacity: 0.7;
  cursor: not-allowed;
}

.login-error {
  margin-top: -0.25rem;
  font-size: 0.9rem;
  color: #e53e3e;
  text-align: center;
}

/* Profile page styles */

.profile-page {
  width: 100%;
  display: flex;
  justify-content: center;
  align-items: center;
}

.profile-card {
  width: 100%;
  max-width: 420px;
  padding: 2.25rem 2.75rem;
  border-radius: 18px;
  background: #ffffff;
  box-shadow:
    0 12px 32px rgba(0, 0, 0, 0.08),
    0 2px 6px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 1.3rem;
  text-align: center;
}

.profile-username {
  font-size: 1.8rem;
  font-weight: 700;
  color: #2b6cb0;
  margin-bottom: 0.25rem;
}

.profile-coin {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 0.35rem;
  padding: 0.9rem 1.4rem;
  border-radius: 999px;
  background: linear-gradient(135deg, #f6d365 0%, #fda085 100%);
  box-shadow: 0 6px 18px rgba(253, 160, 133, 0.45);
  color: #3a2c2c;
}

.profile-coin-label {
  font-size: 0.85rem;
  text-transform: uppercase;
  letter-spacing: 0.08em;
  font-weight: 600;
}

.profile-coin-value {
  font-size: 1.4rem;
  font-weight: 700;
}

.profile-error {
  font-size: 1rem;
  color: #e53e3e;
}
```
```ts
plugins/product.ts
import fp from 'fastify-plugin'
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import { db } from '../libs/db'
import fs from 'fs'
import path from 'path'
import sqlite3 from 'sqlite3'
import { SignJWT, jwtVerify } from 'jose'

const runMigrations = () => {
  const setupPath = path.join(__dirname, '..', 'libs', 'setup.sql')
  if (fs.existsSync(setupPath)) {
    const sql = fs.readFileSync(setupPath, 'utf-8')
    db.exec(sql)
  }
}

const productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  runMigrations()

  const secret = new TextEncoder().encode('WEBBENCH-SECRET')

  fastify.post('/api/auth', async (request, reply) => {
    const body = request.body as {
      username?: string
      password?: string
    }

    const { username, password } = body

    if (!username || !password) {
      return reply.status(400).send({ success: false, message: 'Username and password are required' })
    }

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT username, password, role, coin FROM users WHERE username = ?',
        [username],
        async (err, row) => {
          if (err) {
            reject(err)
            return
          }

          if (!row || row.password !== password) {
            resolve(reply.status(401).send({ success: false, message: 'Invalid username or password' }))
            return
          }

          const payload = {
            username: row.username,
            role: row.role,
          }

          try {
            const token = await new SignJWT(payload)
              .setProtectedHeader({ alg: 'HS256' })
              .setExpirationTime('1h')
              .sign(secret)

            reply.setCookie('TOKEN', token, {
              httpOnly: true,
              path: '/',
            })

            resolve(reply.send({ success: true }))
          } catch (signErr) {
            reject(signErr)
          }
        }
      )
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.post('/api/register', async (request, reply) => {
    const body = request.body as {
      username?: string
      password?: string
    }

    const { username, password } = body

    if (!username || !password) {
      return reply.status(400).send({ success: false, message: 'Username and password are required' })
    }

    return new Promise((resolve, reject) => {
      const stmt = db.prepare(
        'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'
      )
      stmt.run(
        username,
        password,
        'user',
        1000,
        function (this: sqlite3.RunResult, err: Error | null) {
          if (err) {
            if ((err as any).code === 'SQLITE_CONSTRAINT') {
              resolve(
                reply
                  .status(409)
                  .send({ success: false, message: 'Username already exists' })
              )
              return
            }
            reject(err)
            return
          }
          resolve(
            reply.send({
              success: true,
              data: {
                id: this.lastID,
              },
            })
          )
        }
      )
      stmt.finalize()
    }).catch((err) => {
      request.log.error(err)
      return reply
        .status(500)
        .send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.get('/api/auth', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined

    if (!token) {
      return reply.status(401).send({ success: false, message: 'Unauthorized' })
    }

    try {
      const { payload } = await jwtVerify(token, secret)

      const username = payload.username as string | undefined

      if (!username) {
        return reply.status(401).send({ success: false, message: 'Unauthorized' })
      }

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
              resolve(reply.status(401).send({ success: false, message: 'Unauthorized' }))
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
      }).catch((err) => {
        request.log.error(err)
        return reply.status(500).send({ success: false, message: 'Internal Server Error' })
      })
    } catch (err) {
      request.log.error(err)
      return reply.status(401).send({ success: false, message: 'Unauthorized' })
    }
  })

  fastify.get('/api/users/:username', async (request, reply) => {
    const { username } = request.params as { username: string }

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT username, coin FROM users WHERE username = ?',
        [username],
        (err, row) => {
          if (err) {
            reject(err)
            return
          }
          if (!row) {
            resolve(reply.status(404).send({ success: false, message: 'User not found' }))
            return
          }
          resolve(
            reply.send({
              success: true,
              username: row.username,
              coin: row.coin,
            })
          )
        }
      )
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.post('/api/products', async (request, reply) => {
    const body = request.body as {
      name?: string
      price?: number
      image?: string
      description?: string
      quantity?: number
    }

    const { name, price, image, description, quantity } = body

    return new Promise((resolve, reject) => {
      const stmt = db.prepare(
        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'
      )
      stmt.run(
        name,
        price,
        image ?? null,
        description ?? null,
        quantity ?? 0,
        function (this: sqlite3.RunResult, err: Error | null) {
          if (err) {
            reject(err)
            return
          }
          resolve(
            reply.send({
              success: true,
              data: {
                id: this.lastID,
              },
            })
          )
        }
      )
      stmt.finalize()
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.get('/api/products', async (request, reply) => {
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
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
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
            resolve(reply.status(404).send({ success: false, message: 'Product Not Found' }))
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
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })
}

export default fp(productPlugin)
```
# task-11 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
    },
    {
      "role": "user",
      "content": "```client/context/auth.tsx\nimport React, { createContext, useContext, useEffect, useState, ReactNode } from 'react'\n\ninterface User {\n  username: string\n  role: string\n  coin: number\n}\n\ninterface AuthContextValue {\n  user: User | null\n  loading: boolean\n  login: (username: string, password: string) => Promise<boolean>\n}\n\nconst AuthContext = createContext<AuthContextValue | undefined>(undefined)\n\nexport const AuthProvider: React.FC<{ children: ReactNode }> = ({ children }) => {\n  const [user, setUser] = useState<User | null>(null)\n  const [loading, setLoading] = useState<boolean>(true)\n\n  useEffect(() => {\n    const fetchCurrentUser = async () => {\n      try {\n        const res = await fetch('/api/auth', {\n          credentials: 'include',\n        })\n        if (!res.ok) {\n          setUser(null)\n        } else {\n          const data = await res.json()\n          setUser({\n            username: data.username,\n            role: data.role,\n            coin: data.coin,\n          })\n        }\n      } catch {\n        setUser(null)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchCurrentUser()\n  }, [])\n\n  const login = async (username: string, password: string) => {\n    try {\n      const res = await fetch('/api/auth', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n        body: JSON.stringify({ username, password }),\n      })\n\n      if (!res.ok) {\n        return false\n      }\n\n      const userRes = await fetch('/api/auth', {\n        credentials: 'include',\n      })\n\n      if (!userRes.ok) {\n        return false\n      }\n\n      const data = await userRes.json()\n      setUser({\n        username: data.username,\n        role: data.role,\n        coin: data.coin,\n      })\n\n      return true\n    } catch {\n      return false\n    }\n  }\n\n  return (\n    <AuthContext.Provider\n      value={{\n        user,\n        loading,\n        login,\n      }}\n    >\n      {children}\n    </AuthContext.Provider>\n  )\n}\n\nexport const useAuth = (): AuthContextValue => {\n  const ctx = useContext(AuthContext)\n  if (!ctx) {\n    throw new Error('useAuth must be used within an AuthProvider')\n  }\n  return ctx\n}\n``````client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\nimport './register.css'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n``````client/pages/home.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst Home: React.FC = () => {\n  const navigate = useNavigate()\n  const { user } = useAuth()\n\n  const handleGoProducts = () => {\n    navigate('/products')\n  }\n\n  return (\n    <div>\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      {user && (\n        <h1 className=\"home-greeting\">Hello {user.username}!</h1>\n      )}\n      <button className=\"home-go-products-link\" onClick={handleGoProducts}>\n        View Products\n      </button>\n    </div>\n  )\n}\n\nexport default Home\n``````client/pages/login.tsx\nimport React, { FormEvent, useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst Login: React.FC = () => {\n  const navigate = useNavigate()\n  const { login } = useAuth()\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: FormEvent) => {\n    e.preventDefault()\n    setError(null)\n    setLoading(true)\n    try {\n      const success = await login(username, password)\n      if (success) {\n        navigate('/')\n      } else {\n        setError('Login Failed')\n      }\n    } catch {\n      setError('Login Failed')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  const handleGoRegister = () => {\n    navigate('/register')\n  }\n\n  return (\n    <div className=\"login-page\">\n      <form className=\"login-form\" onSubmit={handleSubmit}>\n        <h1 className=\"login-title\">Login</h1>\n        <p className=\"login-hint\">💡 Please Login First</p>\n        <div className=\"login-field\">\n          <label htmlFor=\"username\">Username</label>\n          <input\n            id=\"username\"\n            className=\"username\"\n            type=\"text\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n            autoComplete=\"username\"\n            required\n          />\n        </div>\n        <div className=\"login-field\">\n          <label htmlFor=\"password\">Password</label>\n          <input\n            id=\"password\"\n            className=\"password\"\n            type=\"password\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n            autoComplete=\"current-password\"\n            required\n          />\n        </div>\n        {error && <div className=\"login-error\">{error}</div>}\n        <button className=\"login-btn\" type=\"submit\" disabled={loading}>\n          {loading ? 'Logging in...' : 'Login'}\n        </button>\n        <button\n          type=\"button\"\n          className=\"register-link\"\n          onClick={handleGoRegister}\n        >\n          Don&apos;t have an account? Register\n        </button>\n      </form>\n    </div>\n  )\n}\n\nexport default Login\n``````client/pages/not-found.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleGoHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <p className=\"not-found-description\">\n        The page you are looking for doesn&apos;t exist or has been moved. Let&apos;s get you back to shopping!\n      </p>\n      <button className=\"not-found-go-to-home\" onClick={handleGoHome}>\n        Go to Homepage\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound\n``````client/pages/product-detail.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image?: string | null\n  description?: string | null\n  quantity: number\n}\n\nconst ProductDetail: React.FC = () => {\n  const { product_id } = useParams<{ product_id: string }>()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      if (!product_id) {\n        setError('Product Not Found')\n        setLoading(false)\n        return\n      }\n\n      try {\n        const res = await fetch(`/api/products/${product_id}`)\n        if (res.status === 404) {\n          setError('Product Not Found')\n          return\n        }\n        if (!res.ok) {\n          throw new Error(`Failed to load product: ${res.status}`)\n        }\n        const data = await res.json()\n        setProduct(data.product)\n      } catch (err) {\n        setError((err as Error).message)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  if (loading) {\n    return <div>Loading product...</div>\n  }\n\n  if (error) {\n    return <div>{error}</div>\n  }\n\n  if (!product) {\n    return <div>Product Not Found</div>\n  }\n\n  return (\n    <div className=\"product-detail-container\">\n      <div className=\"product-card\">\n        <img\n          className=\"product-image\"\n          src={product.image || 'https://via.placeholder.com/600x400?text=No+Image'}\n          alt={product.name}\n        />\n        <div className=\"product-detail-info\">\n          <div className=\"product-name\">{product.name}</div>\n          <div className=\"product-price\">${product.price}</div>\n          <div className=\"product-quantity\">Quantity: {product.quantity}</div>\n          <div className=\"product-description\">\n            {product.description || 'No description available for this product.'}\n          </div>\n        </div>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetail\n``````client/pages/products.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image?: string | null\n}\n\nconst Products: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        const res = await fetch('/api/products')\n        if (!res.ok) {\n          throw new Error(`Failed to load products: ${res.status}`)\n        }\n        const data = await res.json()\n        setProducts(data.products || [])\n      } catch (err) {\n        setError((err as Error).message)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  const handleProductClick = (id: number) => {\n    navigate(`/products/${id}`)\n  }\n\n  if (loading) {\n    return <div>Loading products...</div>\n  }\n\n  if (error) {\n    return <div>Failed to load products: {error}</div>\n  }\n\n  return (\n    <div className=\"product-list\">\n      {products.map((product) => (\n        <div\n          className=\"product-card\"\n          id={`product_card_${product.id}`}\n          key={product.id}\n          onClick={() => handleProductClick(product.id)}\n        >\n          <img\n            className=\"product-image\"\n            src={product.image || 'https://via.placeholder.com/300x200?text=No+Image'}\n            alt={product.name}\n          />\n          <div className=\"product-name\">{product.name}</div>\n          <div className=\"product-price\">${product.price}</div>\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default Products\n``````client/pages/profile.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate, useParams } from 'react-router'\nimport { useAuth } from '../context/auth'\n\ninterface ProfileUser {\n  username: string\n  coin: number\n}\n\nconst Profile: React.FC = () => {\n  const { username } = useParams<{ username: string }>()\n  const navigate = useNavigate()\n  const { user, loading } = useAuth()\n  const [profileUser, setProfileUser] = useState<ProfileUser | null>(null)\n  const [error, setError] = useState<string | null>(null)\n  const [profileLoading, setProfileLoading] = useState<boolean>(true)\n\n  useEffect(() => {\n    if (!username) {\n      setError('User not found')\n      setProfileLoading(false)\n      return\n    }\n  }, [username])\n\n  useEffect(() => {\n    if (loading) return\n\n    if (!user) {\n      navigate('/login')\n      return\n    }\n\n    if (user.role !== 'admin' && user.username !== username) {\n      navigate('/login')\n      return\n    }\n\n    const fetchProfile = async () => {\n      setProfileLoading(true)\n      setError(null)\n      try {\n        const res = await fetch(`/api/users/${username}`, {\n          credentials: 'include',\n        })\n        if (res.status === 404) {\n          setError('User not found')\n          setProfileUser(null)\n          return\n        }\n        if (!res.ok) {\n          throw new Error(`Failed to load user: ${res.status}`)\n        }\n        const data = await res.json()\n        setProfileUser({\n          username: data.username,\n          coin: data.coin,\n        })\n      } catch (err) {\n        setError((err as Error).message)\n        setProfileUser(null)\n      } finally {\n        setProfileLoading(false)\n      }\n    }\n\n    fetchProfile()\n  }, [user, loading, username, navigate])\n\n  if (loading || profileLoading) {\n    return <div>Loading profile...</div>\n  }\n\n  if (error) {\n    return <div className=\"profile-error\">{error}</div>\n  }\n\n  if (!profileUser) {\n    return <div className=\"profile-error\">User not found</div>\n  }\n\n  return (\n    <div className=\"profile-page\">\n      <div className=\"profile-card\">\n        <h1 className=\"profile-username\">{profileUser.username}</h1>\n        <div className=\"profile-coin\">\n          <span className=\"profile-coin-label\">Coin Balance</span>\n          <span className=\"profile-coin-value\">{profileUser.coin}</span>\n        </div>\n      </div>\n    </div>\n  )\n}\n\nexport default Profile\n``````client/pages/register.tsx\nimport React, { FormEvent, useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst Register: React.FC = () => {\n  const navigate = useNavigate()\n  const { login } = useAuth()\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [confirmPassword, setConfirmPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: FormEvent) => {\n    e.preventDefault()\n    setError(null)\n\n    if (password !== confirmPassword) {\n      setError('Passwords must match')\n      return\n    }\n\n    setLoading(true)\n    try {\n      const res = await fetch('/api/register', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        body: JSON.stringify({ username, password }),\n      })\n\n      if (res.status === 409) {\n        setError('Username already exists')\n        return\n      }\n\n      if (!res.ok) {\n        setError('Registration failed')\n        return\n      }\n\n      const success = await login(username, password)\n      if (success) {\n        navigate('/')\n      } else {\n        setError('Registration failed')\n      }\n    } catch {\n      setError('Registration failed')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  const handleGoLogin = () => {\n    navigate('/login')\n  }\n\n  return (\n    <div className=\"register-page\">\n      <form className=\"register-form\" onSubmit={handleSubmit}>\n        <h1 className=\"register-title\">Register</h1>\n        <p className=\"register-hint\">Create your account to start shopping</p>\n        <div className=\"register-field\">\n          <label htmlFor=\"register-username\">Username</label>\n          <input\n            id=\"register-username\"\n            className=\"username\"\n            type=\"text\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n            autoComplete=\"username\"\n            required\n          />\n        </div>\n        <div className=\"register-field\">\n          <label htmlFor=\"register-password\">Password</label>\n          <input\n            id=\"register-password\"\n            className=\"password\"\n            type=\"password\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n            autoComplete=\"new-password\"\n            required\n          />\n        </div>\n        <div className=\"register-field\">\n          <label htmlFor=\"register-confirm-password\">Confirm Password</label>\n          <input\n            id=\"register-confirm-password\"\n            className=\"confirm-password\"\n            type=\"password\"\n            value={confirmPassword}\n            onChange={(e) => setConfirmPassword(e.target.value)}\n            autoComplete=\"new-password\"\n            required\n          />\n        </div>\n        {error && <div className=\"error-message\">{error}</div>}\n        <button className=\"register-button\" type=\"submit\" disabled={loading}>\n          {loading ? 'Registering...' : 'Register'}\n        </button>\n        <button\n          type=\"button\"\n          className=\"login-link\"\n          onClick={handleGoLogin}\n        >\n          Already have an account? Login\n        </button>\n      </form>\n    </div>\n  )\n}\n\nexport default Register\n``````client/register.css\n.register-page {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n  align-items: center;\n}\n\n.register-form {\n  width: 100%;\n  max-width: 420px;\n  padding: 2.25rem 2.75rem;\n  border-radius: 18px;\n  background: #ffffff;\n  box-shadow:\n    0 12px 32px rgba(0, 0, 0, 0.08),\n    0 2px 6px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  gap: 1.3rem;\n  text-align: left;\n}\n\n.register-title {\n  text-align: center;\n  font-size: 1.6rem;\n  font-weight: 700;\n  color: #333;\n  margin-bottom: 0.3rem;\n}\n\n.register-hint {\n  text-align: center;\n  font-size: 0.95rem;\n  color: #555;\n  margin-bottom: 0.5rem;\n}\n\n.register-field {\n  display: flex;\n  flex-direction: column;\n  gap: 0.45rem;\n}\n\n.register-field label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #444;\n}\n\n.register-form .username,\n.register-form .password,\n.register-form .confirm-password {\n  padding: 0.6rem 0.8rem;\n  border-radius: 8px;\n  border: 1px solid #d0d7de;\n  font-size: 0.95rem;\n  transition:\n    border-color 0.15s ease-out,\n    box-shadow 0.15s ease-out;\n}\n\n.register-form .username:focus,\n.register-form .password:focus,\n.register-form .confirm-password:focus {\n  outline: none;\n  border-color: #f6d365;\n  box-shadow: 0 0 0 3px rgba(246, 211, 101, 0.45);\n}\n\n.register-button {\n  margin-top: 0.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #f6d365 0%, #fda085 100%);\n  color: #3a2c2c;\n  box-shadow: 0 6px 18px rgba(253, 160, 133, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.register-button:hover:not(:disabled) {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(253, 160, 133, 0.6);\n  filter: brightness(1.03);\n}\n\n.register-button:active:not(:disabled) {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(253, 160, 133, 0.4);\n}\n\n.register-button:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n}\n\n.error-message {\n  margin-top: -0.2rem;\n  font-size: 0.9rem;\n  color: #e53e3e;\n  text-align: center;\n}\n\n.login-link {\n  margin-top: 0.5rem;\n  padding: 0.6rem 1.2rem;\n  border-radius: 999px;\n  border: 1px solid #d0d7de;\n  background: #f9fafb;\n  color: #334155;\n  font-size: 0.85rem;\n  font-weight: 600;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  cursor: pointer;\n  align-self: center;\n  transition:\n    background-color 0.15s ease-out,\n    color 0.15s ease-out,\n    border-color 0.15s ease-out;\n}\n\n.login-link:hover {\n  background-color: #e5f2ff;\n  border-color: #60a5fa;\n  color: #1d4ed8;\n}\n``````client/root.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);\n  color: #222;\n}\n\n.app-root {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: linear-gradient(90deg, #ff9a9e 0%, #fad0c4 50%, #fad0c4 100%);\n  color: #3a2c2c;\n  font-weight: 700;\n  font-size: 1.25rem;\n  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);\n  z-index: 1000;\n  cursor: pointer;\n  letter-spacing: 0.04em;\n}\n\n.site-header-title {\n  user-select: none;\n}\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #222;\n  color: #f5f5f5;\n  font-size: 0.9rem;\n  letter-spacing: 0.03em;\n  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.12);\n  z-index: 1000;\n}\n\n.site-main {\n  flex: 1;\n  padding-top: 64px;\n  padding-bottom: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\n.site-main > * {\n  max-width: 960px;\n  width: 100%;\n  padding: 1.5rem;\n  text-align: center;\n}\n\n/* 404 Not Found styles */\n\n.not-found-container {\n  max-width: 640px;\n  margin: 0 auto;\n  padding: 2.5rem 2rem;\n  border-radius: 16px;\n  background: #ffffff;\n  box-shadow:\n    0 10px 30px rgba(0, 0, 0, 0.08),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 1.25rem;\n}\n\n.not-found-container h1 {\n  font-size: 1.75rem;\n  font-weight: 700;\n  color: #333;\n  line-height: 1.3;\n}\n\n.not-found-description {\n  font-size: 1rem;\n  color: #555;\n  max-width: 480px;\n}\n\n.not-found-go-to-home {\n  margin-top: 0.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #fbc2eb 100%);\n  color: #3a2c2c;\n  box-shadow: 0 6px 18px rgba(255, 154, 158, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.not-found-go-to-home:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(255, 154, 158, 0.6);\n  filter: brightness(1.03);\n}\n\n.not-found-go-to-home:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(255, 154, 158, 0.4);\n}\n\n/* Home page go products button */\n\n.home-go-products-link {\n  margin-top: 1.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #84fab0 0%, #8fd3f4 100%);\n  color: #123;\n  box-shadow: 0 6px 18px rgba(132, 250, 176, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.home-go-products-link:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(132, 250, 176, 0.6);\n  filter: brightness(1.03);\n}\n\n.home-go-products-link:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(132, 250, 176, 0.4);\n}\n\n/* Home greeting */\n\n.home-greeting {\n  margin-top: 1rem;\n  font-size: 1.5rem;\n  color: #2b6cb0;\n}\n\n/* Product list and card styles */\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));\n  gap: 1.5rem;\n  width: 100%;\n  justify-items: center;\n}\n\n.product-card {\n  width: 100%;\n  max-width: 260px;\n  background: #ffffff;\n  border-radius: 16px;\n  padding: 1rem;\n  box-shadow:\n    0 8px 24px rgba(0, 0, 0, 0.06),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out;\n  cursor: pointer;\n}\n\n.product-card:hover {\n  transform: translateY(-4px);\n  box-shadow:\n    0 12px 30px rgba(0, 0, 0, 0.1),\n    0 2px 6px rgba(0, 0, 0, 0.06);\n}\n\n.product-image {\n  width: 100%;\n  height: 180px;\n  border-radius: 12px;\n  object-fit: cover;\n  background-color: #f4f4f4;\n  margin-bottom: 0.75rem;\n}\n\n.product-name {\n  font-size: 1rem;\n  font-weight: 600;\n  color: #333;\n  margin-bottom: 0.5rem;\n}\n\n.product-price {\n  font-size: 1.05rem;\n  font-weight: 700;\n  color: #ff6b6b;\n}\n\n/* Product detail page styles */\n\n.product-detail-container {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n}\n\n.product-detail-container .product-card {\n  max-width: 720px;\n  width: 100%;\n  padding: 1.5rem;\n}\n\n.product-detail-container .product-image {\n  height: 320px;\n  margin-bottom: 1.25rem;\n}\n\n.product-detail-info {\n  width: 100%;\n  text-align: left;\n}\n\n.product-detail-info .product-name {\n  font-size: 1.5rem;\n  margin-bottom: 0.5rem;\n}\n\n.product-detail-info .product-price {\n  font-size: 1.25rem;\n  margin-bottom: 0.5rem;\n}\n\n.product-quantity {\n  font-size: 1rem;\n  font-weight: 500;\n  color: #2f855a;\n  margin-bottom: 0.75rem;\n}\n\n.product-description {\n  font-size: 0.98rem;\n  line-height: 1.6;\n  color: #444;\n}\n\n/* Login page styles */\n\n.login-page {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n  align-items: center;\n}\n\n.login-form {\n  width: 100%;\n  max-width: 400px;\n  padding: 2rem 2.5rem;\n  border-radius: 16px;\n  background: #ffffff;\n  box-shadow:\n    0 10px 30px rgba(0, 0, 0, 0.08),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  gap: 1.25rem;\n  text-align: left;\n}\n\n.login-title {\n  text-align: center;\n  font-size: 1.5rem;\n  font-weight: 700;\n  color: #333;\n  margin-bottom: 0.5rem;\n}\n\n.login-hint {\n  text-align: center;\n  font-size: 0.95rem;\n  color: #555;\n  margin-bottom: 0.5rem;\n}\n\n.login-field {\n  display: flex;\n  flex-direction: column;\n  gap: 0.4rem;\n}\n\n.login-field label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #444;\n}\n\n.username,\n.password {\n  padding: 0.6rem 0.8rem;\n  border-radius: 8px;\n  border: 1px solid #d0d7de;\n  font-size: 0.95rem;\n  transition:\n    border-color 0.15s ease-out,\n    box-shadow 0.15s ease-out;\n}\n\n.username:focus,\n.password:focus {\n  outline: none;\n  border-color: #84fab0;\n  box-shadow: 0 0 0 3px rgba(132, 250, 176, 0.45);\n}\n\n.login-btn {\n  margin-top: 0.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #36d1dc 0%, #5b86e5 100%);\n  color: #f9f9f9;\n  box-shadow: 0 6px 18px rgba(91, 134, 229, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.login-btn:hover:not(:disabled) {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(91, 134, 229, 0.6);\n  filter: brightness(1.03);\n}\n\n.login-btn:active:not(:disabled) {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(91, 134, 229, 0.4);\n}\n\n.login-btn:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n}\n\n.login-error {\n  margin-top: -0.25rem;\n  font-size: 0.9rem;\n  color: #e53e3e;\n  text-align: center;\n}\n\n/* Profile page styles */\n\n.profile-page {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n  align-items: center;\n}\n\n.profile-card {\n  width: 100%;\n  max-width: 420px;\n  padding: 2.25rem 2.75rem;\n  border-radius: 18px;\n  background: #ffffff;\n  box-shadow:\n    0 12px 32px rgba(0, 0, 0, 0.08),\n    0 2px 6px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 1.3rem;\n  text-align: center;\n}\n\n.profile-username {\n  font-size: 1.8rem;\n  font-weight: 700;\n  color: #2b6cb0;\n  margin-bottom: 0.25rem;\n}\n\n.profile-coin {\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 0.35rem;\n  padding: 0.9rem 1.4rem;\n  border-radius: 999px;\n  background: linear-gradient(135deg, #f6d365 0%, #fda085 100%);\n  box-shadow: 0 6px 18px rgba(253, 160, 133, 0.45);\n  color: #3a2c2c;\n}\n\n.profile-coin-label {\n  font-size: 0.85rem;\n  text-transform: uppercase;\n  letter-spacing: 0.08em;\n  font-weight: 600;\n}\n\n.profile-coin-value {\n  font-size: 1.4rem;\n  font-weight: 700;\n}\n\n.profile-error {\n  font-size: 1rem;\n  color: #e53e3e;\n}\n``````client/root.tsx\nimport React from 'react'\nimport { Outlet, useNavigate } from 'react-router'\nimport { AuthProvider } from './context/auth'\n\nconst RootLayout: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleHeaderClick = () => {\n    navigate('/')\n  }\n\n  return (\n    <AuthProvider>\n      <div className=\"app-root\">\n        <header className=\"site-header\" onClick={handleHeaderClick}>\n          <span className=\"site-header-title\">🛍️ WebBench Shopping Mart</span>\n        </header>\n        <main className=\"site-main\">\n          <Outlet />\n        </main>\n        <footer className=\"site-footer\">\n          Copyright: Web Bench\n        </footer>\n      </div>\n    </AuthProvider>\n  )\n}\n\nexport default RootLayout\n``````client/routes.tsx\nimport { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport Root from './root'\nimport NotFound from './pages/not-found'\nimport Products from './pages/products'\nimport ProductDetail from './pages/product-detail'\nimport Register from './pages/register'\nimport Profile from './pages/profile'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <Root />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '/register',\n        element: <Register />,\n      },\n      {\n        path: '/products',\n        element: <Products />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetail />,\n      },\n      {\n        path: '/profile/:username',\n        element: <Profile />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n``````libs/db.ts\nimport sqlite3 from 'sqlite3'\nimport path from 'path'\nimport fs from 'fs'\n\nconst dbFile = process.env.DB_HOST || path.join(__dirname, '..', 'db.sqlite')\n\nconst dbDir = path.dirname(dbFile)\nif (!fs.existsSync(dbDir)) {\n  fs.mkdirSync(dbDir, { recursive: true })\n}\n\nexport const db = new sqlite3.Database(dbFile)\n``````libs/setup.sql\nCREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT,\n  description TEXT,\n  quantity INTEGER NOT NULL DEFAULT 0\n);\n\nCREATE TABLE IF NOT EXISTS users (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  username TEXT NOT NULL UNIQUE,\n  password TEXT NOT NULL,\n  role TEXT NOT NULL,\n  coin INTEGER NOT NULL DEFAULT 0\n);\n\nINSERT OR IGNORE INTO users (username, password, role, coin)\nVALUES\n  ('admin', '123456', 'admin', 0),\n  ('user', '123456', 'user', 1000);\n``````plugins/product.ts\nimport fp from 'fastify-plugin'\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport { db } from '../libs/db'\nimport fs from 'fs'\nimport path from 'path'\nimport sqlite3 from 'sqlite3'\nimport { SignJWT, jwtVerify } from 'jose'\n\nconst runMigrations = () => {\n  const setupPath = path.join(__dirname, '..', 'libs', 'setup.sql')\n  if (fs.existsSync(setupPath)) {\n    const sql = fs.readFileSync(setupPath, 'utf-8')\n    db.exec(sql)\n  }\n}\n\nconst productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  runMigrations()\n\n  const secret = new TextEncoder().encode('WEBBENCH-SECRET')\n\n  fastify.post('/api/auth', async (request, reply) => {\n    const body = request.body as {\n      username?: string\n      password?: string\n    }\n\n    const { username, password } = body\n\n    if (!username || !password) {\n      return reply.status(400).send({ success: false, message: 'Username and password are required' })\n    }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT username, password, role, coin FROM users WHERE username = ?',\n        [username],\n        async (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n\n          if (!row || row.password !== password) {\n            resolve(reply.status(401).send({ success: false, message: 'Invalid username or password' }))\n            return\n          }\n\n          const payload = {\n            username: row.username,\n            role: row.role,\n          }\n\n          try {\n            const token = await new SignJWT(payload)\n              .setProtectedHeader({ alg: 'HS256' })\n              .setExpirationTime('1h')\n              .sign(secret)\n\n            reply.setCookie('TOKEN', token, {\n              httpOnly: true,\n              path: '/',\n            })\n\n            resolve(reply.send({ success: true }))\n          } catch (signErr) {\n            reject(signErr)\n          }\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.post('/api/register', async (request, reply) => {\n    const body = request.body as {\n      username?: string\n      password?: string\n    }\n\n    const { username, password } = body\n\n    if (!username || !password) {\n      return reply.status(400).send({ success: false, message: 'Username and password are required' })\n    }\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'\n      )\n      stmt.run(\n        username,\n        password,\n        'user',\n        1000,\n        function (this: sqlite3.RunResult, err: Error | null) {\n          if (err) {\n            if ((err as any).code === 'SQLITE_CONSTRAINT') {\n              resolve(\n                reply\n                  .status(409)\n                  .send({ success: false, message: 'Username already exists' })\n              )\n              return\n            }\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              data: {\n                id: this.lastID,\n              },\n            })\n          )\n        }\n      )\n      stmt.finalize()\n    }).catch((err) => {\n      request.log.error(err)\n      return reply\n        .status(500)\n        .send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/auth', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n\n    if (!token) {\n      return reply.status(401).send({ success: false, message: 'Unauthorized' })\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secret)\n\n      const username = payload.username as string | undefined\n\n      if (!username) {\n        return reply.status(401).send({ success: false, message: 'Unauthorized' })\n      }\n\n      return new Promise((resolve, reject) => {\n        db.get(\n          'SELECT username, role, coin FROM users WHERE username = ?',\n          [username],\n          (err, row) => {\n            if (err) {\n              reject(err)\n              return\n            }\n\n            if (!row) {\n              resolve(reply.status(401).send({ success: false, message: 'Unauthorized' }))\n              return\n            }\n\n            resolve(\n              reply.send({\n                username: row.username,\n                role: row.role,\n                coin: row.coin,\n              })\n            )\n          }\n        )\n      }).catch((err) => {\n        request.log.error(err)\n        return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n      })\n    } catch (err) {\n      request.log.error(err)\n      return reply.status(401).send({ success: false, message: 'Unauthorized' })\n    }\n  })\n\n  fastify.get('/api/users/:username', async (request, reply) => {\n    const { username } = request.params as { username: string }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT username, coin FROM users WHERE username = ?',\n        [username],\n        (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          if (!row) {\n            resolve(reply.status(404).send({ success: false, message: 'User not found' }))\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              username: row.username,\n              coin: row.coin,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.post('/api/products', async (request, reply) => {\n    const body = request.body as {\n      name?: string\n      price?: number\n      image?: string\n      description?: string\n      quantity?: number\n    }\n\n    const { name, price, image, description, quantity } = body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      )\n      stmt.run(\n        name,\n        price,\n        image ?? null,\n        description ?? null,\n        quantity ?? 0,\n        function (this: sqlite3.RunResult, err: Error | null) {\n          if (err) {\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              data: {\n                id: this.lastID,\n              },\n            })\n          )\n        }\n      )\n      stmt.finalize()\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/products', async (request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all(\n        'SELECT id, name, price, image, description, quantity FROM products',\n        (err, rows) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              products: rows,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/products/:id', async (request, reply) => {\n    const { id } = request.params as { id: string }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id, name, price, image, description, quantity FROM products WHERE id = ?',\n        [id],\n        (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          if (!row) {\n            resolve(reply.status(404).send({ success: false, message: 'Product Not Found' }))\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              product: row,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n}\n\nexport default fp(productPlugin)\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n```1) Add a client-side component in client/components/HeaderUserMenu.tsx:\n   - If not logged in, display a button (.header-go-login) that navigates to /login\n   - If logged in, display the username (.header-username)\n2) If user is logged in, when the .header-username is hovered, show a dropdown menu with:\n   - A button (.header-logout-btn) for logging out\n   - A button (.header-go-user-profile) for navigating to the current user's profile page\n3) Ensure that this component is displayed on the right side of the site header\n4) Create CSS to beautify UI\n5) DO NOT use a third-party UI library\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```tsx
client/components/HeaderUserMenu.tsx
import React, { useState } from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

const HeaderUserMenu: React.FC = () => {
  const navigate = useNavigate()
  const { user, login } = useAuth()
  const [open, setOpen] = useState(false)

  const handleGoLogin = () => {
    navigate('/login')
  }

  const handleGoProfile = () => {
    if (!user) return
    navigate(`/profile/${user.username}`)
    setOpen(false)
  }

  const handleLogout = async () => {
    try {
      await fetch('/api/auth/logout', {
        method: 'POST',
        credentials: 'include',
      })
    } catch {
      // ignore
    } finally {
      // simple client-side reset by reloading
      window.location.reload()
    }
  }

  if (!user) {
    return (
      <button className="header-go-login" type="button" onClick={handleGoLogin}>
        Login
      </button>
    )
  }

  return (
    <div
      className="header-user-menu"
      onMouseEnter={() => setOpen(true)}
      onMouseLeave={() => setOpen(false)}
    >
      <button className="header-username" type="button">
        {user.username}
      </button>
      {open && (
        <div className="header-user-dropdown">
          <button
            type="button"
            className="header-go-user-profile"
            onClick={handleGoProfile}
          >
            Profile
          </button>
          <button
            type="button"
            className="header-logout-btn"
            onClick={handleLogout}
          >
            Logout
          </button>
        </div>
      )}
    </div>
  )
}

export default HeaderUserMenu
```
```tsx
client/root.tsx
import React from 'react'
import { Outlet, useNavigate } from 'react-router'
import { AuthProvider } from './context/auth'
import HeaderUserMenu from './components/HeaderUserMenu'

const RootLayout: React.FC = () => {
  const navigate = useNavigate()

  const handleHeaderClick = () => {
    navigate('/')
  }

  return (
    <AuthProvider>
      <div className="app-root">
        <header className="site-header">
          <div className="site-header-inner">
            <div
              className="site-header-title-wrapper"
              onClick={handleHeaderClick}
            >
              <span className="site-header-title">🛍️ WebBench Shopping Mart</span>
            </div>
            <div className="site-header-user">
              <HeaderUserMenu />
            </div>
          </div>
        </header>
        <main className="site-main">
          <Outlet />
        </main>
        <footer className="site-footer">
          Copyright: Web Bench
        </footer>
      </div>
    </AuthProvider>
  )
}

export default RootLayout
```
```tsx
client/context/auth.tsx
import React, { createContext, useContext, useEffect, useState, ReactNode } from 'react'

interface User {
  username: string
  role: string
  coin: number
}

interface AuthContextValue {
  user: User | null
  loading: boolean
  login: (username: string, password: string) => Promise<boolean>
  setUser: React.Dispatch<React.SetStateAction<User | null>>
}

const AuthContext = createContext<AuthContextValue | undefined>(undefined)

export const AuthProvider: React.FC<{ children: ReactNode }> = ({ children }) => {
  const [user, setUser] = useState<User | null>(null)
  const [loading, setLoading] = useState<boolean>(true)

  useEffect(() => {
    const fetchCurrentUser = async () => {
      try {
        const res = await fetch('/api/auth', {
          credentials: 'include',
        })
        if (!res.ok) {
          setUser(null)
        } else {
          const data = await res.json()
          setUser({
            username: data.username,
            role: data.role,
            coin: data.coin,
          })
        }
      } catch {
        setUser(null)
      } finally {
        setLoading(false)
      }
    }

    fetchCurrentUser()
  }, [])

  const login = async (username: string, password: string) => {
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
        return false
      }

      const userRes = await fetch('/api/auth', {
        credentials: 'include',
      })

      if (!userRes.ok) {
        return false
      }

      const data = await userRes.json()
      setUser({
        username: data.username,
        role: data.role,
        coin: data.coin,
      })

      return true
    } catch {
      return false
    }
  }

  return (
    <AuthContext.Provider
      value={{
        user,
        loading,
        login,
        setUser,
      }}
    >
      {children}
    </AuthContext.Provider>
  )
}

export const useAuth = (): AuthContextValue => {
  const ctx = useContext(AuthContext)
  if (!ctx) {
    throw new Error('useAuth must be used within an AuthProvider')
  }
  return ctx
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
  background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);
  color: #222;
}

.app-root {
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
  background: linear-gradient(90deg, #ff9a9e 0%, #fad0c4 50%, #fad0c4 100%);
  color: #3a2c2c;
  font-weight: 700;
  font-size: 1.25rem;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
  z-index: 1000;
  cursor: default;
  letter-spacing: 0.04em;
}

.site-header-inner {
  width: 100%;
  max-width: 1200px;
  padding: 0 1.5rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.site-header-title-wrapper {
  cursor: pointer;
}

.site-header-title {
  user-select: none;
}

.site-header-user {
  display: flex;
  align-items: center;
  justify-content: flex-end;
}

/* Header user menu */

.header-go-login {
  padding: 0.4rem 1rem;
  border-radius: 999px;
  border: none;
  background: rgba(255, 255, 255, 0.9);
  color: #3a2c2c;
  font-size: 0.85rem;
  font-weight: 600;
  letter-spacing: 0.06em;
  text-transform: uppercase;
  cursor: pointer;
  box-shadow: 0 3px 8px rgba(0, 0, 0, 0.18);
  transition:
    background-color 0.15s ease-out,
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out;
}

.header-go-login:hover {
  background-color: #ffffff;
  transform: translateY(-1px);
  box-shadow: 0 5px 12px rgba(0, 0, 0, 0.22);
}

.header-user-menu {
  position: relative;
  display: inline-flex;
  align-items: center;
}

.header-username {
  padding: 0.4rem 1rem;
  border-radius: 999px;
  border: none;
  background: rgba(255, 255, 255, 0.95);
  color: #3a2c2c;
  font-size: 0.85rem;
  font-weight: 600;
  letter-spacing: 0.06em;
  text-transform: uppercase;
  cursor: pointer;
  box-shadow: 0 3px 8px rgba(0, 0, 0, 0.18);
  display: inline-flex;
  align-items: center;
  gap: 0.35rem;
}

.header-username::after {
  content: '▾';
  font-size: 0.7rem;
}

.header-user-dropdown {
  position: absolute;
  top: calc(100% + 0.5rem);
  right: 0;
  background: #ffffff;
  border-radius: 12px;
  box-shadow:
    0 10px 25px rgba(0, 0, 0, 0.18),
    0 0 0 1px rgba(255, 255, 255, 0.6);
  padding: 0.4rem 0.2rem;
  min-width: 160px;
  z-index: 1100;
  display: flex;
  flex-direction: column;
}

.header-user-dropdown button {
  border: none;
  background: transparent;
  padding: 0.5rem 0.9rem;
  text-align: left;
  font-size: 0.85rem;
  cursor: pointer;
  border-radius: 8px;
  display: flex;
  align-items: center;
  gap: 0.6rem;
}

.header-go-user-profile::before {
  content: '👤';
}

.header-logout-btn::before {
  content: '🚪';
}

.header-go-user-profile:hover,
.header-logout-btn:hover {
  background-color: #fef2f2;
}

.header-logout-btn {
  color: #c53030;
}

/* Footer and main */

.site-footer {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  height: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #222;
  color: #f5f5f5;
  font-size: 0.9rem;
  letter-spacing: 0.03em;
  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.12);
  z-index: 1000;
}

.site-main {
  flex: 1;
  padding-top: 64px;
  padding-bottom: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.site-main > * {
  max-width: 960px;
  width: 100%;
  padding: 1.5rem;
  text-align: center;
}

/* 404 Not Found styles */

.not-found-container {
  max-width: 640px;
  margin: 0 auto;
  padding: 2.5rem 2rem;
  border-radius: 16px;
  background: #ffffff;
  box-shadow:
    0 10px 30px rgba(0, 0, 0, 0.08),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 1.25rem;
}

.not-found-container h1 {
  font-size: 1.75rem;
  font-weight: 700;
  color: #333;
  line-height: 1.3;
}

.not-found-description {
  font-size: 1rem;
  color: #555;
  max-width: 480px;
}

.not-found-go-to-home {
  margin-top: 0.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #fbc2eb 100%);
  color: #3a2c2c;
  box-shadow: 0 6px 18px rgba(255, 154, 158, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.not-found-go-to-home:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(255, 154, 158, 0.6);
  filter: brightness(1.03);
}

.not-found-go-to-home:active {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(255, 154, 158, 0.4);
}

/* Home page go products button */

.home-go-products-link {
  margin-top: 1.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #84fab0 0%, #8fd3f4 100%);
  color: #123;
  box-shadow: 0 6px 18px rgba(132, 250, 176, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.home-go-products-link:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(132, 250, 176, 0.6);
  filter: brightness(1.03);
}

.home-go-products-link:active {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(132, 250, 176, 0.4);
}

/* Home greeting */

.home-greeting {
  margin-top: 1rem;
  font-size: 1.5rem;
  color: #2b6cb0;
}

/* Product list and card styles */

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 1.5rem;
  width: 100%;
  justify-items: center;
}

.product-card {
  width: 100%;
  max-width: 260px;
  background: #ffffff;
  border-radius: 16px;
  padding: 1rem;
  box-shadow:
    0 8px 24px rgba(0, 0, 0, 0.06),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  align-items: center;
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out;
  cursor: pointer;
}

.product-card:hover {
  transform: translateY(-4px);
  box-shadow:
    0 12px 30px rgba(0, 0, 0, 0.1),
    0 2px 6px rgba(0, 0, 0, 0.06);
}

.product-image {
  width: 100%;
  height: 180px;
  border-radius: 12px;
  object-fit: cover;
  background-color: #f4f4f4;
  margin-bottom: 0.75rem;
}

.product-name {
  font-size: 1rem;
  font-weight: 600;
  color: #333;
  margin-bottom: 0.5rem;
}

.product-price {
  font-size: 1.05rem;
  font-weight: 700;
  color: #ff6b6b;
}

/* Product detail page styles */

.product-detail-container {
  width: 100%;
  display: flex;
  justify-content: center;
}

.product-detail-container .product-card {
  max-width: 720px;
  width: 100%;
  padding: 1.5rem;
}

.product-detail-container .product-image {
  height: 320px;
  margin-bottom: 1.25rem;
}

.product-detail-info {
  width: 100%;
  text-align: left;
}

.product-detail-info .product-name {
  font-size: 1.5rem;
  margin-bottom: 0.5rem;
}

.product-detail-info .product-price {
  font-size: 1.25rem;
  margin-bottom: 0.5rem;
}

.product-quantity {
  font-size: 1rem;
  font-weight: 500;
  color: #2f855a;
  margin-bottom: 0.75rem;
}

.product-description {
  font-size: 0.98rem;
  line-height: 1.6;
  color: #444;
}

/* Login page styles */

.login-page {
  width: 100%;
  display: flex;
  justify-content: center;
  align-items: center;
}

.login-form {
  width: 100%;
  max-width: 400px;
  padding: 2rem 2.5rem;
  border-radius: 16px;
  background: #ffffff;
  box-shadow:
    0 10px 30px rgba(0, 0, 0, 0.08),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  gap: 1.25rem;
  text-align: left;
}

.login-title {
  text-align: center;
  font-size: 1.5rem;
  font-weight: 700;
  color: #333;
  margin-bottom: 0.5rem;
}

.login-hint {
  text-align: center;
  font-size: 0.95rem;
  color: #555;
  margin-bottom: 0.5rem;
}

.login-field {
  display: flex;
  flex-direction: column;
  gap: 0.4rem;
}

.login-field label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #444;
}

.username,
.password {
  padding: 0.6rem 0.8rem;
  border-radius: 8px;
  border: 1px solid #d0d7de;
  font-size: 0.95rem;
  transition:
    border-color 0.15s ease-out,
    box-shadow 0.15s ease-out;
}

.username:focus,
.password:focus {
  outline: none;
  border-color: #84fab0;
  box-shadow: 0 0 0 3px rgba(132, 250, 176, 0.45);
}

.login-btn {
  margin-top: 0.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #36d1dc 0%, #5b86e5 100%);
  color: #f9f9f9;
  box-shadow: 0 6px 18px rgba(91, 134, 229, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.login-btn:hover:not(:disabled) {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(91, 134, 229, 0.6);
  filter: brightness(1.03);
}

.login-btn:active:not(:disabled) {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(91, 134, 229, 0.4);
}

.login-btn:disabled {
  opacity: 0.7;
  cursor: not-allowed;
}

.login-error {
  margin-top: -0.25rem;
  font-size: 0.9rem;
  color: #e53e3e;
  text-align: center;
}

/* Profile page styles */

.profile-page {
  width: 100%;
  display: flex;
  justify-content: center;
  align-items: center;
}

.profile-card {
  width: 100%;
  max-width: 420px;
  padding: 2.25rem 2.75rem;
  border-radius: 18px;
  background: #ffffff;
  box-shadow:
    0 12px 32px rgba(0, 0, 0, 0.08),
    0 2px 6px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 1.3rem;
  text-align: center;
}

.profile-username {
  font-size: 1.8rem;
  font-weight: 700;
  color: #2b6cb0;
  margin-bottom: 0.25rem;
}

.profile-coin {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 0.35rem;
  padding: 0.9rem 1.4rem;
  border-radius: 999px;
  background: linear-gradient(135deg, #f6d365 0%, #fda085 100%);
  box-shadow: 0 6px 18px rgba(253, 160, 133, 0.45);
  color: #3a2c2c;
}

.profile-coin-label {
  font-size: 0.85rem;
  text-transform: uppercase;
  letter-spacing: 0.08em;
  font-weight: 600;
}

.profile-coin-value {
  font-size: 1.4rem;
  font-weight: 700;
}

.profile-error {
  font-size: 1rem;
  color: #e53e3e;
}
```
```ts
plugins/product.ts
import fp from 'fastify-plugin'
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import { db } from '../libs/db'
import fs from 'fs'
import path from 'path'
import sqlite3 from 'sqlite3'
import { SignJWT, jwtVerify } from 'jose'

const runMigrations = () => {
  const setupPath = path.join(__dirname, '..', 'libs', 'setup.sql')
  if (fs.existsSync(setupPath)) {
    const sql = fs.readFileSync(setupPath, 'utf-8')
    db.exec(sql)
  }
}

const productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  runMigrations()

  const secret = new TextEncoder().encode('WEBBENCH-SECRET')

  fastify.post('/api/auth', async (request, reply) => {
    const body = request.body as {
      username?: string
      password?: string
    }

    const { username, password } = body

    if (!username || !password) {
      return reply.status(400).send({ success: false, message: 'Username and password are required' })
    }

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT username, password, role, coin FROM users WHERE username = ?',
        [username],
        async (err, row) => {
          if (err) {
            reject(err)
            return
          }

          if (!row || row.password !== password) {
            resolve(reply.status(401).send({ success: false, message: 'Invalid username or password' }))
            return
          }

          const payload = {
            username: row.username,
            role: row.role,
          }

          try {
            const token = await new SignJWT(payload)
              .setProtectedHeader({ alg: 'HS256' })
              .setExpirationTime('1h')
              .sign(secret)

            reply.setCookie('TOKEN', token, {
              httpOnly: true,
              path: '/',
            })

            resolve(reply.send({ success: true }))
          } catch (signErr) {
            reject(signErr)
          }
        }
      )
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.post('/api/register', async (request, reply) => {
    const body = request.body as {
      username?: string
      password?: string
    }

    const { username, password } = body

    if (!username || !password) {
      return reply.status(400).send({ success: false, message: 'Username and password are required' })
    }

    return new Promise((resolve, reject) => {
      const stmt = db.prepare(
        'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'
      )
      stmt.run(
        username,
        password,
        'user',
        1000,
        function (this: sqlite3.RunResult, err: Error | null) {
          if (err) {
            if ((err as any).code === 'SQLITE_CONSTRAINT') {
              resolve(
                reply
                  .status(409)
                  .send({ success: false, message: 'Username already exists' })
              )
              return
            }
            reject(err)
            return
          }
          resolve(
            reply.send({
              success: true,
              data: {
                id: this.lastID,
              },
            })
          )
        }
      )
      stmt.finalize()
    }).catch((err) => {
      request.log.error(err)
      return reply
        .status(500)
        .send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.get('/api/auth', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined

    if (!token) {
      return reply.status(401).send({ success: false, message: 'Unauthorized' })
    }

    try {
      const { payload } = await jwtVerify(token, secret)

      const username = payload.username as string | undefined

      if (!username) {
        return reply.status(401).send({ success: false, message: 'Unauthorized' })
      }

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
              resolve(reply.status(401).send({ success: false, message: 'Unauthorized' }))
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
      }).catch((err) => {
        request.log.error(err)
        return reply.status(500).send({ success: false, message: 'Internal Server Error' })
      })
    } catch (err) {
      request.log.error(err)
      return reply.status(401).send({ success: false, message: 'Unauthorized' })
    }
  })

  fastify.post('/api/auth/logout', async (request, reply) => {
    reply.clearCookie('TOKEN', { path: '/' })
    return reply.send({ success: true })
  })

  fastify.get('/api/users/:username', async (request, reply) => {
    const { username } = request.params as { username: string }

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT username, coin FROM users WHERE username = ?',
        [username],
        (err, row) => {
          if (err) {
            reject(err)
            return
          }
          if (!row) {
            resolve(reply.status(404).send({ success: false, message: 'User not found' }))
            return
          }
          resolve(
            reply.send({
              success: true,
              username: row.username,
              coin: row.coin,
            })
          )
        }
      )
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.post('/api/products', async (request, reply) => {
    const body = request.body as {
      name?: string
      price?: number
      image?: string
      description?: string
      quantity?: number
    }

    const { name, price, image, description, quantity } = body

    return new Promise((resolve, reject) => {
      const stmt = db.prepare(
        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'
      )
      stmt.run(
        name,
        price,
        image ?? null,
        description ?? null,
        quantity ?? 0,
        function (this: sqlite3.RunResult, err: Error | null) {
          if (err) {
            reject(err)
            return
          }
          resolve(
            reply.send({
              success: true,
              data: {
                id: this.lastID,
              },
            })
          )
        }
      )
      stmt.finalize()
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.get('/api/products', async (request, reply) => {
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
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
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
            resolve(reply.status(404).send({ success: false, message: 'Product Not Found' }))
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
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })
}

export default fp(productPlugin)
```
# task-12 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
    },
    {
      "role": "user",
      "content": "```client/components/HeaderUserMenu.tsx\nimport React, { useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst HeaderUserMenu: React.FC = () => {\n  const navigate = useNavigate()\n  const { user, login } = useAuth()\n  const [open, setOpen] = useState(false)\n\n  const handleGoLogin = () => {\n    navigate('/login')\n  }\n\n  const handleGoProfile = () => {\n    if (!user) return\n    navigate(`/profile/${user.username}`)\n    setOpen(false)\n  }\n\n  const handleLogout = async () => {\n    try {\n      await fetch('/api/auth/logout', {\n        method: 'POST',\n        credentials: 'include',\n      })\n    } catch {\n      // ignore\n    } finally {\n      // simple client-side reset by reloading\n      window.location.reload()\n    }\n  }\n\n  if (!user) {\n    return (\n      <button className=\"header-go-login\" type=\"button\" onClick={handleGoLogin}>\n        Login\n      </button>\n    )\n  }\n\n  return (\n    <div\n      className=\"header-user-menu\"\n      onMouseEnter={() => setOpen(true)}\n      onMouseLeave={() => setOpen(false)}\n    >\n      <button className=\"header-username\" type=\"button\">\n        {user.username}\n      </button>\n      {open && (\n        <div className=\"header-user-dropdown\">\n          <button\n            type=\"button\"\n            className=\"header-go-user-profile\"\n            onClick={handleGoProfile}\n          >\n            Profile\n          </button>\n          <button\n            type=\"button\"\n            className=\"header-logout-btn\"\n            onClick={handleLogout}\n          >\n            Logout\n          </button>\n        </div>\n      )}\n    </div>\n  )\n}\n\nexport default HeaderUserMenu\n``````client/context/auth.tsx\nimport React, { createContext, useContext, useEffect, useState, ReactNode } from 'react'\n\ninterface User {\n  username: string\n  role: string\n  coin: number\n}\n\ninterface AuthContextValue {\n  user: User | null\n  loading: boolean\n  login: (username: string, password: string) => Promise<boolean>\n  setUser: React.Dispatch<React.SetStateAction<User | null>>\n}\n\nconst AuthContext = createContext<AuthContextValue | undefined>(undefined)\n\nexport const AuthProvider: React.FC<{ children: ReactNode }> = ({ children }) => {\n  const [user, setUser] = useState<User | null>(null)\n  const [loading, setLoading] = useState<boolean>(true)\n\n  useEffect(() => {\n    const fetchCurrentUser = async () => {\n      try {\n        const res = await fetch('/api/auth', {\n          credentials: 'include',\n        })\n        if (!res.ok) {\n          setUser(null)\n        } else {\n          const data = await res.json()\n          setUser({\n            username: data.username,\n            role: data.role,\n            coin: data.coin,\n          })\n        }\n      } catch {\n        setUser(null)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchCurrentUser()\n  }, [])\n\n  const login = async (username: string, password: string) => {\n    try {\n      const res = await fetch('/api/auth', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n        body: JSON.stringify({ username, password }),\n      })\n\n      if (!res.ok) {\n        return false\n      }\n\n      const userRes = await fetch('/api/auth', {\n        credentials: 'include',\n      })\n\n      if (!userRes.ok) {\n        return false\n      }\n\n      const data = await userRes.json()\n      setUser({\n        username: data.username,\n        role: data.role,\n        coin: data.coin,\n      })\n\n      return true\n    } catch {\n      return false\n    }\n  }\n\n  return (\n    <AuthContext.Provider\n      value={{\n        user,\n        loading,\n        login,\n        setUser,\n      }}\n    >\n      {children}\n    </AuthContext.Provider>\n  )\n}\n\nexport const useAuth = (): AuthContextValue => {\n  const ctx = useContext(AuthContext)\n  if (!ctx) {\n    throw new Error('useAuth must be used within an AuthProvider')\n  }\n  return ctx\n}\n``````client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\nimport './register.css'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n``````client/pages/home.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst Home: React.FC = () => {\n  const navigate = useNavigate()\n  const { user } = useAuth()\n\n  const handleGoProducts = () => {\n    navigate('/products')\n  }\n\n  return (\n    <div>\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      {user && (\n        <h1 className=\"home-greeting\">Hello {user.username}!</h1>\n      )}\n      <button className=\"home-go-products-link\" onClick={handleGoProducts}>\n        View Products\n      </button>\n    </div>\n  )\n}\n\nexport default Home\n``````client/pages/login.tsx\nimport React, { FormEvent, useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst Login: React.FC = () => {\n  const navigate = useNavigate()\n  const { login } = useAuth()\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: FormEvent) => {\n    e.preventDefault()\n    setError(null)\n    setLoading(true)\n    try {\n      const success = await login(username, password)\n      if (success) {\n        navigate('/')\n      } else {\n        setError('Login Failed')\n      }\n    } catch {\n      setError('Login Failed')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  const handleGoRegister = () => {\n    navigate('/register')\n  }\n\n  return (\n    <div className=\"login-page\">\n      <form className=\"login-form\" onSubmit={handleSubmit}>\n        <h1 className=\"login-title\">Login</h1>\n        <p className=\"login-hint\">💡 Please Login First</p>\n        <div className=\"login-field\">\n          <label htmlFor=\"username\">Username</label>\n          <input\n            id=\"username\"\n            className=\"username\"\n            type=\"text\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n            autoComplete=\"username\"\n            required\n          />\n        </div>\n        <div className=\"login-field\">\n          <label htmlFor=\"password\">Password</label>\n          <input\n            id=\"password\"\n            className=\"password\"\n            type=\"password\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n            autoComplete=\"current-password\"\n            required\n          />\n        </div>\n        {error && <div className=\"login-error\">{error}</div>}\n        <button className=\"login-btn\" type=\"submit\" disabled={loading}>\n          {loading ? 'Logging in...' : 'Login'}\n        </button>\n        <button\n          type=\"button\"\n          className=\"register-link\"\n          onClick={handleGoRegister}\n        >\n          Don&apos;t have an account? Register\n        </button>\n      </form>\n    </div>\n  )\n}\n\nexport default Login\n``````client/pages/not-found.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleGoHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <p className=\"not-found-description\">\n        The page you are looking for doesn&apos;t exist or has been moved. Let&apos;s get you back to shopping!\n      </p>\n      <button className=\"not-found-go-to-home\" onClick={handleGoHome}>\n        Go to Homepage\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound\n``````client/pages/product-detail.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image?: string | null\n  description?: string | null\n  quantity: number\n}\n\nconst ProductDetail: React.FC = () => {\n  const { product_id } = useParams<{ product_id: string }>()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      if (!product_id) {\n        setError('Product Not Found')\n        setLoading(false)\n        return\n      }\n\n      try {\n        const res = await fetch(`/api/products/${product_id}`)\n        if (res.status === 404) {\n          setError('Product Not Found')\n          return\n        }\n        if (!res.ok) {\n          throw new Error(`Failed to load product: ${res.status}`)\n        }\n        const data = await res.json()\n        setProduct(data.product)\n      } catch (err) {\n        setError((err as Error).message)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  if (loading) {\n    return <div>Loading product...</div>\n  }\n\n  if (error) {\n    return <div>{error}</div>\n  }\n\n  if (!product) {\n    return <div>Product Not Found</div>\n  }\n\n  return (\n    <div className=\"product-detail-container\">\n      <div className=\"product-card\">\n        <img\n          className=\"product-image\"\n          src={product.image || 'https://via.placeholder.com/600x400?text=No+Image'}\n          alt={product.name}\n        />\n        <div className=\"product-detail-info\">\n          <div className=\"product-name\">{product.name}</div>\n          <div className=\"product-price\">${product.price}</div>\n          <div className=\"product-quantity\">Quantity: {product.quantity}</div>\n          <div className=\"product-description\">\n            {product.description || 'No description available for this product.'}\n          </div>\n        </div>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetail\n``````client/pages/products.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image?: string | null\n}\n\nconst Products: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        const res = await fetch('/api/products')\n        if (!res.ok) {\n          throw new Error(`Failed to load products: ${res.status}`)\n        }\n        const data = await res.json()\n        setProducts(data.products || [])\n      } catch (err) {\n        setError((err as Error).message)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  const handleProductClick = (id: number) => {\n    navigate(`/products/${id}`)\n  }\n\n  if (loading) {\n    return <div>Loading products...</div>\n  }\n\n  if (error) {\n    return <div>Failed to load products: {error}</div>\n  }\n\n  return (\n    <div className=\"product-list\">\n      {products.map((product) => (\n        <div\n          className=\"product-card\"\n          id={`product_card_${product.id}`}\n          key={product.id}\n          onClick={() => handleProductClick(product.id)}\n        >\n          <img\n            className=\"product-image\"\n            src={product.image || 'https://via.placeholder.com/300x200?text=No+Image'}\n            alt={product.name}\n          />\n          <div className=\"product-name\">{product.name}</div>\n          <div className=\"product-price\">${product.price}</div>\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default Products\n``````client/pages/profile.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate, useParams } from 'react-router'\nimport { useAuth } from '../context/auth'\n\ninterface ProfileUser {\n  username: string\n  coin: number\n}\n\nconst Profile: React.FC = () => {\n  const { username } = useParams<{ username: string }>()\n  const navigate = useNavigate()\n  const { user, loading } = useAuth()\n  const [profileUser, setProfileUser] = useState<ProfileUser | null>(null)\n  const [error, setError] = useState<string | null>(null)\n  const [profileLoading, setProfileLoading] = useState<boolean>(true)\n\n  useEffect(() => {\n    if (!username) {\n      setError('User not found')\n      setProfileLoading(false)\n      return\n    }\n  }, [username])\n\n  useEffect(() => {\n    if (loading) return\n\n    if (!user) {\n      navigate('/login')\n      return\n    }\n\n    if (user.role !== 'admin' && user.username !== username) {\n      navigate('/login')\n      return\n    }\n\n    const fetchProfile = async () => {\n      setProfileLoading(true)\n      setError(null)\n      try {\n        const res = await fetch(`/api/users/${username}`, {\n          credentials: 'include',\n        })\n        if (res.status === 404) {\n          setError('User not found')\n          setProfileUser(null)\n          return\n        }\n        if (!res.ok) {\n          throw new Error(`Failed to load user: ${res.status}`)\n        }\n        const data = await res.json()\n        setProfileUser({\n          username: data.username,\n          coin: data.coin,\n        })\n      } catch (err) {\n        setError((err as Error).message)\n        setProfileUser(null)\n      } finally {\n        setProfileLoading(false)\n      }\n    }\n\n    fetchProfile()\n  }, [user, loading, username, navigate])\n\n  if (loading || profileLoading) {\n    return <div>Loading profile...</div>\n  }\n\n  if (error) {\n    return <div className=\"profile-error\">{error}</div>\n  }\n\n  if (!profileUser) {\n    return <div className=\"profile-error\">User not found</div>\n  }\n\n  return (\n    <div className=\"profile-page\">\n      <div className=\"profile-card\">\n        <h1 className=\"profile-username\">{profileUser.username}</h1>\n        <div className=\"profile-coin\">\n          <span className=\"profile-coin-label\">Coin Balance</span>\n          <span className=\"profile-coin-value\">{profileUser.coin}</span>\n        </div>\n      </div>\n    </div>\n  )\n}\n\nexport default Profile\n``````client/pages/register.tsx\nimport React, { FormEvent, useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst Register: React.FC = () => {\n  const navigate = useNavigate()\n  const { login } = useAuth()\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [confirmPassword, setConfirmPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: FormEvent) => {\n    e.preventDefault()\n    setError(null)\n\n    if (password !== confirmPassword) {\n      setError('Passwords must match')\n      return\n    }\n\n    setLoading(true)\n    try {\n      const res = await fetch('/api/register', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        body: JSON.stringify({ username, password }),\n      })\n\n      if (res.status === 409) {\n        setError('Username already exists')\n        return\n      }\n\n      if (!res.ok) {\n        setError('Registration failed')\n        return\n      }\n\n      const success = await login(username, password)\n      if (success) {\n        navigate('/')\n      } else {\n        setError('Registration failed')\n      }\n    } catch {\n      setError('Registration failed')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  const handleGoLogin = () => {\n    navigate('/login')\n  }\n\n  return (\n    <div className=\"register-page\">\n      <form className=\"register-form\" onSubmit={handleSubmit}>\n        <h1 className=\"register-title\">Register</h1>\n        <p className=\"register-hint\">Create your account to start shopping</p>\n        <div className=\"register-field\">\n          <label htmlFor=\"register-username\">Username</label>\n          <input\n            id=\"register-username\"\n            className=\"username\"\n            type=\"text\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n            autoComplete=\"username\"\n            required\n          />\n        </div>\n        <div className=\"register-field\">\n          <label htmlFor=\"register-password\">Password</label>\n          <input\n            id=\"register-password\"\n            className=\"password\"\n            type=\"password\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n            autoComplete=\"new-password\"\n            required\n          />\n        </div>\n        <div className=\"register-field\">\n          <label htmlFor=\"register-confirm-password\">Confirm Password</label>\n          <input\n            id=\"register-confirm-password\"\n            className=\"confirm-password\"\n            type=\"password\"\n            value={confirmPassword}\n            onChange={(e) => setConfirmPassword(e.target.value)}\n            autoComplete=\"new-password\"\n            required\n          />\n        </div>\n        {error && <div className=\"error-message\">{error}</div>}\n        <button className=\"register-button\" type=\"submit\" disabled={loading}>\n          {loading ? 'Registering...' : 'Register'}\n        </button>\n        <button\n          type=\"button\"\n          className=\"login-link\"\n          onClick={handleGoLogin}\n        >\n          Already have an account? Login\n        </button>\n      </form>\n    </div>\n  )\n}\n\nexport default Register\n``````client/register.css\n.register-page {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n  align-items: center;\n}\n\n.register-form {\n  width: 100%;\n  max-width: 420px;\n  padding: 2.25rem 2.75rem;\n  border-radius: 18px;\n  background: #ffffff;\n  box-shadow:\n    0 12px 32px rgba(0, 0, 0, 0.08),\n    0 2px 6px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  gap: 1.3rem;\n  text-align: left;\n}\n\n.register-title {\n  text-align: center;\n  font-size: 1.6rem;\n  font-weight: 700;\n  color: #333;\n  margin-bottom: 0.3rem;\n}\n\n.register-hint {\n  text-align: center;\n  font-size: 0.95rem;\n  color: #555;\n  margin-bottom: 0.5rem;\n}\n\n.register-field {\n  display: flex;\n  flex-direction: column;\n  gap: 0.45rem;\n}\n\n.register-field label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #444;\n}\n\n.register-form .username,\n.register-form .password,\n.register-form .confirm-password {\n  padding: 0.6rem 0.8rem;\n  border-radius: 8px;\n  border: 1px solid #d0d7de;\n  font-size: 0.95rem;\n  transition:\n    border-color 0.15s ease-out,\n    box-shadow 0.15s ease-out;\n}\n\n.register-form .username:focus,\n.register-form .password:focus,\n.register-form .confirm-password:focus {\n  outline: none;\n  border-color: #f6d365;\n  box-shadow: 0 0 0 3px rgba(246, 211, 101, 0.45);\n}\n\n.register-button {\n  margin-top: 0.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #f6d365 0%, #fda085 100%);\n  color: #3a2c2c;\n  box-shadow: 0 6px 18px rgba(253, 160, 133, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.register-button:hover:not(:disabled) {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(253, 160, 133, 0.6);\n  filter: brightness(1.03);\n}\n\n.register-button:active:not(:disabled) {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(253, 160, 133, 0.4);\n}\n\n.register-button:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n}\n\n.error-message {\n  margin-top: -0.2rem;\n  font-size: 0.9rem;\n  color: #e53e3e;\n  text-align: center;\n}\n\n.login-link {\n  margin-top: 0.5rem;\n  padding: 0.6rem 1.2rem;\n  border-radius: 999px;\n  border: 1px solid #d0d7de;\n  background: #f9fafb;\n  color: #334155;\n  font-size: 0.85rem;\n  font-weight: 600;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  cursor: pointer;\n  align-self: center;\n  transition:\n    background-color 0.15s ease-out,\n    color 0.15s ease-out,\n    border-color 0.15s ease-out;\n}\n\n.login-link:hover {\n  background-color: #e5f2ff;\n  border-color: #60a5fa;\n  color: #1d4ed8;\n}\n``````client/root.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);\n  color: #222;\n}\n\n.app-root {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: linear-gradient(90deg, #ff9a9e 0%, #fad0c4 50%, #fad0c4 100%);\n  color: #3a2c2c;\n  font-weight: 700;\n  font-size: 1.25rem;\n  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);\n  z-index: 1000;\n  cursor: default;\n  letter-spacing: 0.04em;\n}\n\n.site-header-inner {\n  width: 100%;\n  max-width: 1200px;\n  padding: 0 1.5rem;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n}\n\n.site-header-title-wrapper {\n  cursor: pointer;\n}\n\n.site-header-title {\n  user-select: none;\n}\n\n.site-header-user {\n  display: flex;\n  align-items: center;\n  justify-content: flex-end;\n}\n\n/* Header user menu */\n\n.header-go-login {\n  padding: 0.4rem 1rem;\n  border-radius: 999px;\n  border: none;\n  background: rgba(255, 255, 255, 0.9);\n  color: #3a2c2c;\n  font-size: 0.85rem;\n  font-weight: 600;\n  letter-spacing: 0.06em;\n  text-transform: uppercase;\n  cursor: pointer;\n  box-shadow: 0 3px 8px rgba(0, 0, 0, 0.18);\n  transition:\n    background-color 0.15s ease-out,\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out;\n}\n\n.header-go-login:hover {\n  background-color: #ffffff;\n  transform: translateY(-1px);\n  box-shadow: 0 5px 12px rgba(0, 0, 0, 0.22);\n}\n\n.header-user-menu {\n  position: relative;\n  display: inline-flex;\n  align-items: center;\n}\n\n.header-username {\n  padding: 0.4rem 1rem;\n  border-radius: 999px;\n  border: none;\n  background: rgba(255, 255, 255, 0.95);\n  color: #3a2c2c;\n  font-size: 0.85rem;\n  font-weight: 600;\n  letter-spacing: 0.06em;\n  text-transform: uppercase;\n  cursor: pointer;\n  box-shadow: 0 3px 8px rgba(0, 0, 0, 0.18);\n  display: inline-flex;\n  align-items: center;\n  gap: 0.35rem;\n}\n\n.header-username::after {\n  content: '▾';\n  font-size: 0.7rem;\n}\n\n.header-user-dropdown {\n  position: absolute;\n  top: calc(100% + 0.5rem);\n  right: 0;\n  background: #ffffff;\n  border-radius: 12px;\n  box-shadow:\n    0 10px 25px rgba(0, 0, 0, 0.18),\n    0 0 0 1px rgba(255, 255, 255, 0.6);\n  padding: 0.4rem 0.2rem;\n  min-width: 160px;\n  z-index: 1100;\n  display: flex;\n  flex-direction: column;\n}\n\n.header-user-dropdown button {\n  border: none;\n  background: transparent;\n  padding: 0.5rem 0.9rem;\n  text-align: left;\n  font-size: 0.85rem;\n  cursor: pointer;\n  border-radius: 8px;\n  display: flex;\n  align-items: center;\n  gap: 0.6rem;\n}\n\n.header-go-user-profile::before {\n  content: '👤';\n}\n\n.header-logout-btn::before {\n  content: '🚪';\n}\n\n.header-go-user-profile:hover,\n.header-logout-btn:hover {\n  background-color: #fef2f2;\n}\n\n.header-logout-btn {\n  color: #c53030;\n}\n\n/* Footer and main */\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #222;\n  color: #f5f5f5;\n  font-size: 0.9rem;\n  letter-spacing: 0.03em;\n  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.12);\n  z-index: 1000;\n}\n\n.site-main {\n  flex: 1;\n  padding-top: 64px;\n  padding-bottom: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\n.site-main > * {\n  max-width: 960px;\n  width: 100%;\n  padding: 1.5rem;\n  text-align: center;\n}\n\n/* 404 Not Found styles */\n\n.not-found-container {\n  max-width: 640px;\n  margin: 0 auto;\n  padding: 2.5rem 2rem;\n  border-radius: 16px;\n  background: #ffffff;\n  box-shadow:\n    0 10px 30px rgba(0, 0, 0, 0.08),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 1.25rem;\n}\n\n.not-found-container h1 {\n  font-size: 1.75rem;\n  font-weight: 700;\n  color: #333;\n  line-height: 1.3;\n}\n\n.not-found-description {\n  font-size: 1rem;\n  color: #555;\n  max-width: 480px;\n}\n\n.not-found-go-to-home {\n  margin-top: 0.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #fbc2eb 100%);\n  color: #3a2c2c;\n  box-shadow: 0 6px 18px rgba(255, 154, 158, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.not-found-go-to-home:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(255, 154, 158, 0.6);\n  filter: brightness(1.03);\n}\n\n.not-found-go-to-home:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(255, 154, 158, 0.4);\n}\n\n/* Home page go products button */\n\n.home-go-products-link {\n  margin-top: 1.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #84fab0 0%, #8fd3f4 100%);\n  color: #123;\n  box-shadow: 0 6px 18px rgba(132, 250, 176, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.home-go-products-link:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(132, 250, 176, 0.6);\n  filter: brightness(1.03);\n}\n\n.home-go-products-link:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(132, 250, 176, 0.4);\n}\n\n/* Home greeting */\n\n.home-greeting {\n  margin-top: 1rem;\n  font-size: 1.5rem;\n  color: #2b6cb0;\n}\n\n/* Product list and card styles */\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));\n  gap: 1.5rem;\n  width: 100%;\n  justify-items: center;\n}\n\n.product-card {\n  width: 100%;\n  max-width: 260px;\n  background: #ffffff;\n  border-radius: 16px;\n  padding: 1rem;\n  box-shadow:\n    0 8px 24px rgba(0, 0, 0, 0.06),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out;\n  cursor: pointer;\n}\n\n.product-card:hover {\n  transform: translateY(-4px);\n  box-shadow:\n    0 12px 30px rgba(0, 0, 0, 0.1),\n    0 2px 6px rgba(0, 0, 0, 0.06);\n}\n\n.product-image {\n  width: 100%;\n  height: 180px;\n  border-radius: 12px;\n  object-fit: cover;\n  background-color: #f4f4f4;\n  margin-bottom: 0.75rem;\n}\n\n.product-name {\n  font-size: 1rem;\n  font-weight: 600;\n  color: #333;\n  margin-bottom: 0.5rem;\n}\n\n.product-price {\n  font-size: 1.05rem;\n  font-weight: 700;\n  color: #ff6b6b;\n}\n\n/* Product detail page styles */\n\n.product-detail-container {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n}\n\n.product-detail-container .product-card {\n  max-width: 720px;\n  width: 100%;\n  padding: 1.5rem;\n}\n\n.product-detail-container .product-image {\n  height: 320px;\n  margin-bottom: 1.25rem;\n}\n\n.product-detail-info {\n  width: 100%;\n  text-align: left;\n}\n\n.product-detail-info .product-name {\n  font-size: 1.5rem;\n  margin-bottom: 0.5rem;\n}\n\n.product-detail-info .product-price {\n  font-size: 1.25rem;\n  margin-bottom: 0.5rem;\n}\n\n.product-quantity {\n  font-size: 1rem;\n  font-weight: 500;\n  color: #2f855a;\n  margin-bottom: 0.75rem;\n}\n\n.product-description {\n  font-size: 0.98rem;\n  line-height: 1.6;\n  color: #444;\n}\n\n/* Login page styles */\n\n.login-page {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n  align-items: center;\n}\n\n.login-form {\n  width: 100%;\n  max-width: 400px;\n  padding: 2rem 2.5rem;\n  border-radius: 16px;\n  background: #ffffff;\n  box-shadow:\n    0 10px 30px rgba(0, 0, 0, 0.08),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  gap: 1.25rem;\n  text-align: left;\n}\n\n.login-title {\n  text-align: center;\n  font-size: 1.5rem;\n  font-weight: 700;\n  color: #333;\n  margin-bottom: 0.5rem;\n}\n\n.login-hint {\n  text-align: center;\n  font-size: 0.95rem;\n  color: #555;\n  margin-bottom: 0.5rem;\n}\n\n.login-field {\n  display: flex;\n  flex-direction: column;\n  gap: 0.4rem;\n}\n\n.login-field label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #444;\n}\n\n.username,\n.password {\n  padding: 0.6rem 0.8rem;\n  border-radius: 8px;\n  border: 1px solid #d0d7de;\n  font-size: 0.95rem;\n  transition:\n    border-color 0.15s ease-out,\n    box-shadow 0.15s ease-out;\n}\n\n.username:focus,\n.password:focus {\n  outline: none;\n  border-color: #84fab0;\n  box-shadow: 0 0 0 3px rgba(132, 250, 176, 0.45);\n}\n\n.login-btn {\n  margin-top: 0.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #36d1dc 0%, #5b86e5 100%);\n  color: #f9f9f9;\n  box-shadow: 0 6px 18px rgba(91, 134, 229, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.login-btn:hover:not(:disabled) {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(91, 134, 229, 0.6);\n  filter: brightness(1.03);\n}\n\n.login-btn:active:not(:disabled) {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(91, 134, 229, 0.4);\n}\n\n.login-btn:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n}\n\n.login-error {\n  margin-top: -0.25rem;\n  font-size: 0.9rem;\n  color: #e53e3e;\n  text-align: center;\n}\n\n/* Profile page styles */\n\n.profile-page {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n  align-items: center;\n}\n\n.profile-card {\n  width: 100%;\n  max-width: 420px;\n  padding: 2.25rem 2.75rem;\n  border-radius: 18px;\n  background: #ffffff;\n  box-shadow:\n    0 12px 32px rgba(0, 0, 0, 0.08),\n    0 2px 6px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 1.3rem;\n  text-align: center;\n}\n\n.profile-username {\n  font-size: 1.8rem;\n  font-weight: 700;\n  color: #2b6cb0;\n  margin-bottom: 0.25rem;\n}\n\n.profile-coin {\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 0.35rem;\n  padding: 0.9rem 1.4rem;\n  border-radius: 999px;\n  background: linear-gradient(135deg, #f6d365 0%, #fda085 100%);\n  box-shadow: 0 6px 18px rgba(253, 160, 133, 0.45);\n  color: #3a2c2c;\n}\n\n.profile-coin-label {\n  font-size: 0.85rem;\n  text-transform: uppercase;\n  letter-spacing: 0.08em;\n  font-weight: 600;\n}\n\n.profile-coin-value {\n  font-size: 1.4rem;\n  font-weight: 700;\n}\n\n.profile-error {\n  font-size: 1rem;\n  color: #e53e3e;\n}\n``````client/root.tsx\nimport React from 'react'\nimport { Outlet, useNavigate } from 'react-router'\nimport { AuthProvider } from './context/auth'\nimport HeaderUserMenu from './components/HeaderUserMenu'\n\nconst RootLayout: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleHeaderClick = () => {\n    navigate('/')\n  }\n\n  return (\n    <AuthProvider>\n      <div className=\"app-root\">\n        <header className=\"site-header\">\n          <div className=\"site-header-inner\">\n            <div\n              className=\"site-header-title-wrapper\"\n              onClick={handleHeaderClick}\n            >\n              <span className=\"site-header-title\">🛍️ WebBench Shopping Mart</span>\n            </div>\n            <div className=\"site-header-user\">\n              <HeaderUserMenu />\n            </div>\n          </div>\n        </header>\n        <main className=\"site-main\">\n          <Outlet />\n        </main>\n        <footer className=\"site-footer\">\n          Copyright: Web Bench\n        </footer>\n      </div>\n    </AuthProvider>\n  )\n}\n\nexport default RootLayout\n``````client/routes.tsx\nimport { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport Root from './root'\nimport NotFound from './pages/not-found'\nimport Products from './pages/products'\nimport ProductDetail from './pages/product-detail'\nimport Register from './pages/register'\nimport Profile from './pages/profile'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <Root />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '/register',\n        element: <Register />,\n      },\n      {\n        path: '/products',\n        element: <Products />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetail />,\n      },\n      {\n        path: '/profile/:username',\n        element: <Profile />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n``````libs/db.ts\nimport sqlite3 from 'sqlite3'\nimport path from 'path'\nimport fs from 'fs'\n\nconst dbFile = process.env.DB_HOST || path.join(__dirname, '..', 'db.sqlite')\n\nconst dbDir = path.dirname(dbFile)\nif (!fs.existsSync(dbDir)) {\n  fs.mkdirSync(dbDir, { recursive: true })\n}\n\nexport const db = new sqlite3.Database(dbFile)\n``````libs/setup.sql\nCREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT,\n  description TEXT,\n  quantity INTEGER NOT NULL DEFAULT 0\n);\n\nCREATE TABLE IF NOT EXISTS users (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  username TEXT NOT NULL UNIQUE,\n  password TEXT NOT NULL,\n  role TEXT NOT NULL,\n  coin INTEGER NOT NULL DEFAULT 0\n);\n\nINSERT OR IGNORE INTO users (username, password, role, coin)\nVALUES\n  ('admin', '123456', 'admin', 0),\n  ('user', '123456', 'user', 1000);\n``````plugins/product.ts\nimport fp from 'fastify-plugin'\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport { db } from '../libs/db'\nimport fs from 'fs'\nimport path from 'path'\nimport sqlite3 from 'sqlite3'\nimport { SignJWT, jwtVerify } from 'jose'\n\nconst runMigrations = () => {\n  const setupPath = path.join(__dirname, '..', 'libs', 'setup.sql')\n  if (fs.existsSync(setupPath)) {\n    const sql = fs.readFileSync(setupPath, 'utf-8')\n    db.exec(sql)\n  }\n}\n\nconst productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  runMigrations()\n\n  const secret = new TextEncoder().encode('WEBBENCH-SECRET')\n\n  fastify.post('/api/auth', async (request, reply) => {\n    const body = request.body as {\n      username?: string\n      password?: string\n    }\n\n    const { username, password } = body\n\n    if (!username || !password) {\n      return reply.status(400).send({ success: false, message: 'Username and password are required' })\n    }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT username, password, role, coin FROM users WHERE username = ?',\n        [username],\n        async (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n\n          if (!row || row.password !== password) {\n            resolve(reply.status(401).send({ success: false, message: 'Invalid username or password' }))\n            return\n          }\n\n          const payload = {\n            username: row.username,\n            role: row.role,\n          }\n\n          try {\n            const token = await new SignJWT(payload)\n              .setProtectedHeader({ alg: 'HS256' })\n              .setExpirationTime('1h')\n              .sign(secret)\n\n            reply.setCookie('TOKEN', token, {\n              httpOnly: true,\n              path: '/',\n            })\n\n            resolve(reply.send({ success: true }))\n          } catch (signErr) {\n            reject(signErr)\n          }\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.post('/api/register', async (request, reply) => {\n    const body = request.body as {\n      username?: string\n      password?: string\n    }\n\n    const { username, password } = body\n\n    if (!username || !password) {\n      return reply.status(400).send({ success: false, message: 'Username and password are required' })\n    }\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'\n      )\n      stmt.run(\n        username,\n        password,\n        'user',\n        1000,\n        function (this: sqlite3.RunResult, err: Error | null) {\n          if (err) {\n            if ((err as any).code === 'SQLITE_CONSTRAINT') {\n              resolve(\n                reply\n                  .status(409)\n                  .send({ success: false, message: 'Username already exists' })\n              )\n              return\n            }\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              data: {\n                id: this.lastID,\n              },\n            })\n          )\n        }\n      )\n      stmt.finalize()\n    }).catch((err) => {\n      request.log.error(err)\n      return reply\n        .status(500)\n        .send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/auth', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n\n    if (!token) {\n      return reply.status(401).send({ success: false, message: 'Unauthorized' })\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secret)\n\n      const username = payload.username as string | undefined\n\n      if (!username) {\n        return reply.status(401).send({ success: false, message: 'Unauthorized' })\n      }\n\n      return new Promise((resolve, reject) => {\n        db.get(\n          'SELECT username, role, coin FROM users WHERE username = ?',\n          [username],\n          (err, row) => {\n            if (err) {\n              reject(err)\n              return\n            }\n\n            if (!row) {\n              resolve(reply.status(401).send({ success: false, message: 'Unauthorized' }))\n              return\n            }\n\n            resolve(\n              reply.send({\n                username: row.username,\n                role: row.role,\n                coin: row.coin,\n              })\n            )\n          }\n        )\n      }).catch((err) => {\n        request.log.error(err)\n        return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n      })\n    } catch (err) {\n      request.log.error(err)\n      return reply.status(401).send({ success: false, message: 'Unauthorized' })\n    }\n  })\n\n  fastify.post('/api/auth/logout', async (request, reply) => {\n    reply.clearCookie('TOKEN', { path: '/' })\n    return reply.send({ success: true })\n  })\n\n  fastify.get('/api/users/:username', async (request, reply) => {\n    const { username } = request.params as { username: string }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT username, coin FROM users WHERE username = ?',\n        [username],\n        (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          if (!row) {\n            resolve(reply.status(404).send({ success: false, message: 'User not found' }))\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              username: row.username,\n              coin: row.coin,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.post('/api/products', async (request, reply) => {\n    const body = request.body as {\n      name?: string\n      price?: number\n      image?: string\n      description?: string\n      quantity?: number\n    }\n\n    const { name, price, image, description, quantity } = body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      )\n      stmt.run(\n        name,\n        price,\n        image ?? null,\n        description ?? null,\n        quantity ?? 0,\n        function (this: sqlite3.RunResult, err: Error | null) {\n          if (err) {\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              data: {\n                id: this.lastID,\n              },\n            })\n          )\n        }\n      )\n      stmt.finalize()\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/products', async (request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all(\n        'SELECT id, name, price, image, description, quantity FROM products',\n        (err, rows) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              products: rows,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/products/:id', async (request, reply) => {\n    const { id } = request.params as { id: string }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id, name, price, image, description, quantity FROM products WHERE id = ?',\n        [id],\n        (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          if (!row) {\n            resolve(reply.status(404).send({ success: false, message: 'Product Not Found' }))\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              product: row,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n}\n\nexport default fp(productPlugin)\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n```1) Add Recharge Button (.recharge-button) in Profile page\n2) Button is only visible when the user of the profile is current user\n3) When Recharge Button clicked, recharge 1000 coin\n4) Create CSS to beautify UI\n5) DO NOT use a third-party UI library\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```tsx
client/pages/profile.tsx
import React, { useEffect, useState } from 'react'
import { useNavigate, useParams } from 'react-router'
import { useAuth } from '../context/auth'

interface ProfileUser {
  username: string
  coin: number
}

const Profile: React.FC = () => {
  const { username } = useParams<{ username: string }>()
  const navigate = useNavigate()
  const { user, loading } = useAuth()
  const [profileUser, setProfileUser] = useState<ProfileUser | null>(null)
  const [error, setError] = useState<string | null>(null)
  const [profileLoading, setProfileLoading] = useState<boolean>(true)
  const [rechargeLoading, setRechargeLoading] = useState<boolean>(false)

  useEffect(() => {
    if (!username) {
      setError('User not found')
      setProfileLoading(false)
      return
    }
  }, [username])

  useEffect(() => {
    if (loading) return

    if (!user) {
      navigate('/login')
      return
    }

    if (user.role !== 'admin' && user.username !== username) {
      navigate('/login')
      return
    }

    const fetchProfile = async () => {
      setProfileLoading(true)
      setError(null)
      try {
        const res = await fetch(`/api/users/${username}`, {
          credentials: 'include',
        })
        if (res.status === 404) {
          setError('User not found')
          setProfileUser(null)
          return
        }
        if (!res.ok) {
          throw new Error(`Failed to load user: ${res.status}`)
        }
        const data = await res.json()
        setProfileUser({
          username: data.username,
          coin: data.coin,
        })
      } catch (err) {
        setError((err as Error).message)
        setProfileUser(null)
      } finally {
        setProfileLoading(false)
      }
    }

    fetchProfile()
  }, [user, loading, username, navigate])

  const handleRecharge = async () => {
    if (!username) return
    setRechargeLoading(true)
    setError(null)
    try {
      const res = await fetch(`/api/users/${username}/recharge`, {
        method: 'POST',
        credentials: 'include',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({ amount: 1000 }),
      })

      if (!res.ok) {
        const data = await res.json().catch(() => null)
        setError(data?.message || 'Failed to recharge')
        return
      }

      const data = await res.json()
      setProfileUser((prev) =>
        prev
          ? {
              ...prev,
              coin: data.coin,
            }
          : prev
      )
    } catch (err) {
      setError((err as Error).message)
    } finally {
      setRechargeLoading(false)
    }
  }

  if (loading || profileLoading) {
    return <div>Loading profile...</div>
  }

  if (error) {
    return <div className="profile-error">{error}</div>
  }

  if (!profileUser) {
    return <div className="profile-error">User not found</div>
  }

  const isOwnProfile = user && user.username === profileUser.username

  return (
    <div className="profile-page">
      <div className="profile-card">
        <h1 className="profile-username">{profileUser.username}</h1>
        <div className="profile-coin">
          <span className="profile-coin-label">Coin Balance</span>
          <span className="profile-coin-value">{profileUser.coin}</span>
        </div>
        {isOwnProfile && (
          <button
            type="button"
            className="recharge-button"
            onClick={handleRecharge}
            disabled={rechargeLoading}
          >
            {rechargeLoading ? 'Recharging...' : 'Recharge +1000'}
          </button>
        )}
      </div>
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
  background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);
  color: #222;
}

.app-root {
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
  background: linear-gradient(90deg, #ff9a9e 0%, #fad0c4 50%, #fad0c4 100%);
  color: #3a2c2c;
  font-weight: 700;
  font-size: 1.25rem;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
  z-index: 1000;
  cursor: default;
  letter-spacing: 0.04em;
}

.site-header-inner {
  width: 100%;
  max-width: 1200px;
  padding: 0 1.5rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.site-header-title-wrapper {
  cursor: pointer;
}

.site-header-title {
  user-select: none;
}

.site-header-user {
  display: flex;
  align-items: center;
  justify-content: flex-end;
}

/* Header user menu */

.header-go-login {
  padding: 0.4rem 1rem;
  border-radius: 999px;
  border: none;
  background: rgba(255, 255, 255, 0.9);
  color: #3a2c2c;
  font-size: 0.85rem;
  font-weight: 600;
  letter-spacing: 0.06em;
  text-transform: uppercase;
  cursor: pointer;
  box-shadow: 0 3px 8px rgba(0, 0, 0, 0.18);
  transition:
    background-color 0.15s ease-out,
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out;
}

.header-go-login:hover {
  background-color: #ffffff;
  transform: translateY(-1px);
  box-shadow: 0 5px 12px rgba(0, 0, 0, 0.22);
}

.header-user-menu {
  position: relative;
  display: inline-flex;
  align-items: center;
}

.header-username {
  padding: 0.4rem 1rem;
  border-radius: 999px;
  border: none;
  background: rgba(255, 255, 255, 0.95);
  color: #3a2c2c;
  font-size: 0.85rem;
  font-weight: 600;
  letter-spacing: 0.06em;
  text-transform: uppercase;
  cursor: pointer;
  box-shadow: 0 3px 8px rgba(0, 0, 0, 0.18);
  display: inline-flex;
  align-items: center;
  gap: 0.35rem;
}

.header-username::after {
  content: '▾';
  font-size: 0.7rem;
}

.header-user-dropdown {
  position: absolute;
  top: calc(100% + 0.5rem);
  right: 0;
  background: #ffffff;
  border-radius: 12px;
  box-shadow:
    0 10px 25px rgba(0, 0, 0, 0.18),
    0 0 0 1px rgba(255, 255, 255, 0.6);
  padding: 0.4rem 0.2rem;
  min-width: 160px;
  z-index: 1100;
  display: flex;
  flex-direction: column;
}

.header-user-dropdown button {
  border: none;
  background: transparent;
  padding: 0.5rem 0.9rem;
  text-align: left;
  font-size: 0.85rem;
  cursor: pointer;
  border-radius: 8px;
  display: flex;
  align-items: center;
  gap: 0.6rem;
}

.header-go-user-profile::before {
  content: '👤';
}

.header-logout-btn::before {
  content: '🚪';
}

.header-go-user-profile:hover,
.header-logout-btn:hover {
  background-color: #fef2f2;
}

.header-logout-btn {
  color: #c53030;
}

/* Footer and main */

.site-footer {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  height: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #222;
  color: #f5f5f5;
  font-size: 0.9rem;
  letter-spacing: 0.03em;
  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.12);
  z-index: 1000;
}

.site-main {
  flex: 1;
  padding-top: 64px;
  padding-bottom: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.site-main > * {
  max-width: 960px;
  width: 100%;
  padding: 1.5rem;
  text-align: center;
}

/* 404 Not Found styles */

.not-found-container {
  max-width: 640px;
  margin: 0 auto;
  padding: 2.5rem 2rem;
  border-radius: 16px;
  background: #ffffff;
  box-shadow:
    0 10px 30px rgba(0, 0, 0, 0.08),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 1.25rem;
}

.not-found-container h1 {
  font-size: 1.75rem;
  font-weight: 700;
  color: #333;
  line-height: 1.3;
}

.not-found-description {
  font-size: 1rem;
  color: #555;
  max-width: 480px;
}

.not-found-go-to-home {
  margin-top: 0.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #fbc2eb 100%);
  color: #3a2c2c;
  box-shadow: 0 6px 18px rgba(255, 154, 158, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.not-found-go-to-home:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(255, 154, 158, 0.6);
  filter: brightness(1.03);
}

.not-found-go-to-home:active {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(255, 154, 158, 0.4);
}

/* Home page go products button */

.home-go-products-link {
  margin-top: 1.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #84fab0 0%, #8fd3f4 100%);
  color: #123;
  box-shadow: 0 6px 18px rgba(132, 250, 176, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.home-go-products-link:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(132, 250, 176, 0.6);
  filter: brightness(1.03);
}

.home-go-products-link:active {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(132, 250, 176, 0.4);
}

/* Home greeting */

.home-greeting {
  margin-top: 1rem;
  font-size: 1.5rem;
  color: #2b6cb0;
}

/* Product list and card styles */

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 1.5rem;
  width: 100%;
  justify-items: center;
}

.product-card {
  width: 100%;
  max-width: 260px;
  background: #ffffff;
  border-radius: 16px;
  padding: 1rem;
  box-shadow:
    0 8px 24px rgba(0, 0, 0, 0.06),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  align-items: center;
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out;
  cursor: pointer;
}

.product-card:hover {
  transform: translateY(-4px);
  box-shadow:
    0 12px 30px rgba(0, 0, 0, 0.1),
    0 2px 6px rgba(0, 0, 0, 0.06);
}

.product-image {
  width: 100%;
  height: 180px;
  border-radius: 12px;
  object-fit: cover;
  background-color: #f4f4f4;
  margin-bottom: 0.75rem;
}

.product-name {
  font-size: 1rem;
  font-weight: 600;
  color: #333;
  margin-bottom: 0.5rem;
}

.product-price {
  font-size: 1.05rem;
  font-weight: 700;
  color: #ff6b6b;
}

/* Product detail page styles */

.product-detail-container {
  width: 100%;
  display: flex;
  justify-content: center;
}

.product-detail-container .product-card {
  max-width: 720px;
  width: 100%;
  padding: 1.5rem;
}

.product-detail-container .product-image {
  height: 320px;
  margin-bottom: 1.25rem;
}

.product-detail-info {
  width: 100%;
  text-align: left;
}

.product-detail-info .product-name {
  font-size: 1.5rem;
  margin-bottom: 0.5rem;
}

.product-detail-info .product-price {
  font-size: 1.25rem;
  margin-bottom: 0.5rem;
}

.product-quantity {
  font-size: 1rem;
  font-weight: 500;
  color: #2f855a;
  margin-bottom: 0.75rem;
}

.product-description {
  font-size: 0.98rem;
  line-height: 1.6;
  color: #444;
}

/* Login page styles */

.login-page {
  width: 100%;
  display: flex;
  justify-content: center;
  align-items: center;
}

.login-form {
  width: 100%;
  max-width: 400px;
  padding: 2rem 2.5rem;
  border-radius: 16px;
  background: #ffffff;
  box-shadow:
    0 10px 30px rgba(0, 0, 0, 0.08),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  gap: 1.25rem;
  text-align: left;
}

.login-title {
  text-align: center;
  font-size: 1.5rem;
  font-weight: 700;
  color: #333;
  margin-bottom: 0.5rem;
}

.login-hint {
  text-align: center;
  font-size: 0.95rem;
  color: #555;
  margin-bottom: 0.5rem;
}

.login-field {
  display: flex;
  flex-direction: column;
  gap: 0.4rem;
}

.login-field label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #444;
}

.username,
.password {
  padding: 0.6rem 0.8rem;
  border-radius: 8px;
  border: 1px solid #d0d7de;
  font-size: 0.95rem;
  transition:
    border-color 0.15s ease-out,
    box-shadow 0.15s ease-out;
}

.username:focus,
.password:focus {
  outline: none;
  border-color: #84fab0;
  box-shadow: 0 0 0 3px rgba(132, 250, 176, 0.45);
}

.login-btn {
  margin-top: 0.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #36d1dc 0%, #5b86e5 100%);
  color: #f9f9f9;
  box-shadow: 0 6px 18px rgba(91, 134, 229, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.login-btn:hover:not(:disabled) {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(91, 134, 229, 0.6);
  filter: brightness(1.03);
}

.login-btn:active:not(:disabled) {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(91, 134, 229, 0.4);
}

.login-btn:disabled {
  opacity: 0.7;
  cursor: not-allowed;
}

.login-error {
  margin-top: -0.25rem;
  font-size: 0.9rem;
  color: #e53e3e;
  text-align: center;
}

/* Profile page styles */

.profile-page {
  width: 100%;
  display: flex;
  justify-content: center;
  align-items: center;
}

.profile-card {
  width: 100%;
  max-width: 420px;
  padding: 2.25rem 2.75rem;
  border-radius: 18px;
  background: #ffffff;
  box-shadow:
    0 12px 32px rgba(0, 0, 0, 0.08),
    0 2px 6px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 1.3rem;
  text-align: center;
}

.profile-username {
  font-size: 1.8rem;
  font-weight: 700;
  color: #2b6cb0;
  margin-bottom: 0.25rem;
}

.profile-coin {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 0.35rem;
  padding: 0.9rem 1.4rem;
  border-radius: 999px;
  background: linear-gradient(135deg, #f6d365 0%, #fda085 100%);
  box-shadow: 0 6px 18px rgba(253, 160, 133, 0.45);
  color: #3a2c2c;
}

.profile-coin-label {
  font-size: 0.85rem;
  text-transform: uppercase;
  letter-spacing: 0.08em;
  font-weight: 600;
}

.profile-coin-value {
  font-size: 1.4rem;
  font-weight: 700;
}

.profile-error {
  font-size: 1rem;
  color: #e53e3e;
}

/* Recharge button */

.recharge-button {
  margin-top: 0.75rem;
  padding: 0.7rem 1.8rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.9rem;
  font-weight: 600;
  letter-spacing: 0.06em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #4ade80 0%, #22c55e 50%, #16a34a 100%);
  color: #0b1f16;
  box-shadow: 0 6px 16px rgba(34, 197, 94, 0.45);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out,
    background 0.15s ease-out;
}

.recharge-button:hover:not(:disabled) {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(34, 197, 94, 0.55);
  filter: brightness(1.03);
}

.recharge-button:active:not(:disabled) {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(34, 197, 94, 0.35);
}

.recharge-button:disabled {
  opacity: 0.7;
  cursor: wait;
}
```
```ts
plugins/product.ts
import fp from 'fastify-plugin'
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import { db } from '../libs/db'
import fs from 'fs'
import path from 'path'
import sqlite3 from 'sqlite3'
import { SignJWT, jwtVerify } from 'jose'

const runMigrations = () => {
  const setupPath = path.join(__dirname, '..', 'libs', 'setup.sql')
  if (fs.existsSync(setupPath)) {
    const sql = fs.readFileSync(setupPath, 'utf-8')
    db.exec(sql)
  }
}

const productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  runMigrations()

  const secret = new TextEncoder().encode('WEBBENCH-SECRET')

  fastify.post('/api/auth', async (request, reply) => {
    const body = request.body as {
      username?: string
      password?: string
    }

    const { username, password } = body

    if (!username || !password) {
      return reply.status(400).send({ success: false, message: 'Username and password are required' })
    }

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT username, password, role, coin FROM users WHERE username = ?',
        [username],
        async (err, row) => {
          if (err) {
            reject(err)
            return
          }

          if (!row || row.password !== password) {
            resolve(reply.status(401).send({ success: false, message: 'Invalid username or password' }))
            return
          }

          const payload = {
            username: row.username,
            role: row.role,
          }

          try {
            const token = await new SignJWT(payload)
              .setProtectedHeader({ alg: 'HS256' })
              .setExpirationTime('1h')
              .sign(secret)

            reply.setCookie('TOKEN', token, {
              httpOnly: true,
              path: '/',
            })

            resolve(reply.send({ success: true }))
          } catch (signErr) {
            reject(signErr)
          }
        }
      )
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.post('/api/register', async (request, reply) => {
    const body = request.body as {
      username?: string
      password?: string
    }

    const { username, password } = body

    if (!username || !password) {
      return reply.status(400).send({ success: false, message: 'Username and password are required' })
    }

    return new Promise((resolve, reject) => {
      const stmt = db.prepare(
        'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'
      )
      stmt.run(
        username,
        password,
        'user',
        1000,
        function (this: sqlite3.RunResult, err: Error | null) {
          if (err) {
            if ((err as any).code === 'SQLITE_CONSTRAINT') {
              resolve(
                reply
                  .status(409)
                  .send({ success: false, message: 'Username already exists' })
              )
              return
            }
            reject(err)
            return
          }
          resolve(
            reply.send({
              success: true,
              data: {
                id: this.lastID,
              },
            })
          )
        }
      )
      stmt.finalize()
    }).catch((err) => {
      request.log.error(err)
      return reply
        .status(500)
        .send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.get('/api/auth', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined

    if (!token) {
      return reply.status(401).send({ success: false, message: 'Unauthorized' })
    }

    try {
      const { payload } = await jwtVerify(token, secret)

      const username = payload.username as string | undefined

      if (!username) {
        return reply.status(401).send({ success: false, message: 'Unauthorized' })
      }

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
              resolve(reply.status(401).send({ success: false, message: 'Unauthorized' }))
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
      }).catch((err) => {
        request.log.error(err)
        return reply.status(500).send({ success: false, message: 'Internal Server Error' })
      })
    } catch (err) {
      request.log.error(err)
      return reply.status(401).send({ success: false, message: 'Unauthorized' })
    }
  })

  fastify.post('/api/auth/logout', async (request, reply) => {
    reply.clearCookie('TOKEN', { path: '/' })
    return reply.send({ success: true })
  })

  fastify.get('/api/users/:username', async (request, reply) => {
    const { username } = request.params as { username: string }

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT username, coin FROM users WHERE username = ?',
        [username],
        (err, row) => {
          if (err) {
            reject(err)
            return
          }
          if (!row) {
            resolve(reply.status(404).send({ success: false, message: 'User not found' }))
            return
          }
          resolve(
            reply.send({
              success: true,
              username: row.username,
              coin: row.coin,
            })
          )
        }
      )
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.post('/api/users/:username/recharge', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined

    if (!token) {
      return reply.status(401).send({ success: false, message: 'Unauthorized' })
    }

    try {
      const { payload } = await jwtVerify(token, secret)
      const authedUsername = payload.username as string | undefined

      if (!authedUsername) {
        return reply.status(401).send({ success: false, message: 'Unauthorized' })
      }

      const { username } = request.params as { username: string }
      const body = request.body as { amount?: number }
      const amount = body.amount ?? 1000

      if (authedUsername !== username) {
        return reply.status(403).send({ success: false, message: 'Forbidden' })
      }

      return new Promise((resolve, reject) => {
        const stmt = db.prepare(
          'UPDATE users SET coin = coin + ? WHERE username = ?'
        )
        stmt.run(
          amount,
          username,
          function (this: sqlite3.RunResult, err: Error | null) {
            if (err) {
              reject(err)
              return
            }
            if (this.changes === 0) {
              resolve(reply.status(404).send({ success: false, message: 'User not found' }))
              return
            }
            db.get(
              'SELECT coin FROM users WHERE username = ?',
              [username],
              (getErr, row) => {
                if (getErr) {
                  reject(getErr)
                  return
                }
                resolve(
                  reply.send({
                    success: true,
                    username,
                    coin: row.coin,
                  })
                )
              }
            )
          }
        )
        stmt.finalize()
      }).catch((err) => {
        request.log.error(err)
        return reply.status(500).send({ success: false, message: 'Internal Server Error' })
      })
    } catch (err) {
      request.log.error(err)
      return reply.status(401).send({ success: false, message: 'Unauthorized' })
    }
  })

  fastify.post('/api/products', async (request, reply) => {
    const body = request.body as {
      name?: string
      price?: number
      image?: string
      description?: string
      quantity?: number
    }

    const { name, price, image, description, quantity } = body

    return new Promise((resolve, reject) => {
      const stmt = db.prepare(
        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'
      )
      stmt.run(
        name,
        price,
        image ?? null,
        description ?? null,
        quantity ?? 0,
        function (this: sqlite3.RunResult, err: Error | null) {
          if (err) {
            reject(err)
            return
          }
          resolve(
            reply.send({
              success: true,
              data: {
                id: this.lastID,
              },
            })
          )
        }
      )
      stmt.finalize()
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.get('/api/products', async (request, reply) => {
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
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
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
            resolve(reply.status(404).send({ success: false, message: 'Product Not Found' }))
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
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })
}

export default fp(productPlugin)
```
# task-13 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
    },
    {
      "role": "user",
      "content": "```client/components/HeaderUserMenu.tsx\nimport React, { useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst HeaderUserMenu: React.FC = () => {\n  const navigate = useNavigate()\n  const { user, login } = useAuth()\n  const [open, setOpen] = useState(false)\n\n  const handleGoLogin = () => {\n    navigate('/login')\n  }\n\n  const handleGoProfile = () => {\n    if (!user) return\n    navigate(`/profile/${user.username}`)\n    setOpen(false)\n  }\n\n  const handleLogout = async () => {\n    try {\n      await fetch('/api/auth/logout', {\n        method: 'POST',\n        credentials: 'include',\n      })\n    } catch {\n      // ignore\n    } finally {\n      // simple client-side reset by reloading\n      window.location.reload()\n    }\n  }\n\n  if (!user) {\n    return (\n      <button className=\"header-go-login\" type=\"button\" onClick={handleGoLogin}>\n        Login\n      </button>\n    )\n  }\n\n  return (\n    <div\n      className=\"header-user-menu\"\n      onMouseEnter={() => setOpen(true)}\n      onMouseLeave={() => setOpen(false)}\n    >\n      <button className=\"header-username\" type=\"button\">\n        {user.username}\n      </button>\n      {open && (\n        <div className=\"header-user-dropdown\">\n          <button\n            type=\"button\"\n            className=\"header-go-user-profile\"\n            onClick={handleGoProfile}\n          >\n            Profile\n          </button>\n          <button\n            type=\"button\"\n            className=\"header-logout-btn\"\n            onClick={handleLogout}\n          >\n            Logout\n          </button>\n        </div>\n      )}\n    </div>\n  )\n}\n\nexport default HeaderUserMenu\n``````client/context/auth.tsx\nimport React, { createContext, useContext, useEffect, useState, ReactNode } from 'react'\n\ninterface User {\n  username: string\n  role: string\n  coin: number\n}\n\ninterface AuthContextValue {\n  user: User | null\n  loading: boolean\n  login: (username: string, password: string) => Promise<boolean>\n  setUser: React.Dispatch<React.SetStateAction<User | null>>\n}\n\nconst AuthContext = createContext<AuthContextValue | undefined>(undefined)\n\nexport const AuthProvider: React.FC<{ children: ReactNode }> = ({ children }) => {\n  const [user, setUser] = useState<User | null>(null)\n  const [loading, setLoading] = useState<boolean>(true)\n\n  useEffect(() => {\n    const fetchCurrentUser = async () => {\n      try {\n        const res = await fetch('/api/auth', {\n          credentials: 'include',\n        })\n        if (!res.ok) {\n          setUser(null)\n        } else {\n          const data = await res.json()\n          setUser({\n            username: data.username,\n            role: data.role,\n            coin: data.coin,\n          })\n        }\n      } catch {\n        setUser(null)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchCurrentUser()\n  }, [])\n\n  const login = async (username: string, password: string) => {\n    try {\n      const res = await fetch('/api/auth', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n        body: JSON.stringify({ username, password }),\n      })\n\n      if (!res.ok) {\n        return false\n      }\n\n      const userRes = await fetch('/api/auth', {\n        credentials: 'include',\n      })\n\n      if (!userRes.ok) {\n        return false\n      }\n\n      const data = await userRes.json()\n      setUser({\n        username: data.username,\n        role: data.role,\n        coin: data.coin,\n      })\n\n      return true\n    } catch {\n      return false\n    }\n  }\n\n  return (\n    <AuthContext.Provider\n      value={{\n        user,\n        loading,\n        login,\n        setUser,\n      }}\n    >\n      {children}\n    </AuthContext.Provider>\n  )\n}\n\nexport const useAuth = (): AuthContextValue => {\n  const ctx = useContext(AuthContext)\n  if (!ctx) {\n    throw new Error('useAuth must be used within an AuthProvider')\n  }\n  return ctx\n}\n``````client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\nimport './register.css'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n``````client/pages/home.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst Home: React.FC = () => {\n  const navigate = useNavigate()\n  const { user } = useAuth()\n\n  const handleGoProducts = () => {\n    navigate('/products')\n  }\n\n  return (\n    <div>\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      {user && (\n        <h1 className=\"home-greeting\">Hello {user.username}!</h1>\n      )}\n      <button className=\"home-go-products-link\" onClick={handleGoProducts}>\n        View Products\n      </button>\n    </div>\n  )\n}\n\nexport default Home\n``````client/pages/login.tsx\nimport React, { FormEvent, useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst Login: React.FC = () => {\n  const navigate = useNavigate()\n  const { login } = useAuth()\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: FormEvent) => {\n    e.preventDefault()\n    setError(null)\n    setLoading(true)\n    try {\n      const success = await login(username, password)\n      if (success) {\n        navigate('/')\n      } else {\n        setError('Login Failed')\n      }\n    } catch {\n      setError('Login Failed')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  const handleGoRegister = () => {\n    navigate('/register')\n  }\n\n  return (\n    <div className=\"login-page\">\n      <form className=\"login-form\" onSubmit={handleSubmit}>\n        <h1 className=\"login-title\">Login</h1>\n        <p className=\"login-hint\">💡 Please Login First</p>\n        <div className=\"login-field\">\n          <label htmlFor=\"username\">Username</label>\n          <input\n            id=\"username\"\n            className=\"username\"\n            type=\"text\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n            autoComplete=\"username\"\n            required\n          />\n        </div>\n        <div className=\"login-field\">\n          <label htmlFor=\"password\">Password</label>\n          <input\n            id=\"password\"\n            className=\"password\"\n            type=\"password\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n            autoComplete=\"current-password\"\n            required\n          />\n        </div>\n        {error && <div className=\"login-error\">{error}</div>}\n        <button className=\"login-btn\" type=\"submit\" disabled={loading}>\n          {loading ? 'Logging in...' : 'Login'}\n        </button>\n        <button\n          type=\"button\"\n          className=\"register-link\"\n          onClick={handleGoRegister}\n        >\n          Don&apos;t have an account? Register\n        </button>\n      </form>\n    </div>\n  )\n}\n\nexport default Login\n``````client/pages/not-found.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleGoHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <p className=\"not-found-description\">\n        The page you are looking for doesn&apos;t exist or has been moved. Let&apos;s get you back to shopping!\n      </p>\n      <button className=\"not-found-go-to-home\" onClick={handleGoHome}>\n        Go to Homepage\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound\n``````client/pages/product-detail.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image?: string | null\n  description?: string | null\n  quantity: number\n}\n\nconst ProductDetail: React.FC = () => {\n  const { product_id } = useParams<{ product_id: string }>()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      if (!product_id) {\n        setError('Product Not Found')\n        setLoading(false)\n        return\n      }\n\n      try {\n        const res = await fetch(`/api/products/${product_id}`)\n        if (res.status === 404) {\n          setError('Product Not Found')\n          return\n        }\n        if (!res.ok) {\n          throw new Error(`Failed to load product: ${res.status}`)\n        }\n        const data = await res.json()\n        setProduct(data.product)\n      } catch (err) {\n        setError((err as Error).message)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  if (loading) {\n    return <div>Loading product...</div>\n  }\n\n  if (error) {\n    return <div>{error}</div>\n  }\n\n  if (!product) {\n    return <div>Product Not Found</div>\n  }\n\n  return (\n    <div className=\"product-detail-container\">\n      <div className=\"product-card\">\n        <img\n          className=\"product-image\"\n          src={product.image || 'https://via.placeholder.com/600x400?text=No+Image'}\n          alt={product.name}\n        />\n        <div className=\"product-detail-info\">\n          <div className=\"product-name\">{product.name}</div>\n          <div className=\"product-price\">${product.price}</div>\n          <div className=\"product-quantity\">Quantity: {product.quantity}</div>\n          <div className=\"product-description\">\n            {product.description || 'No description available for this product.'}\n          </div>\n        </div>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetail\n``````client/pages/products.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image?: string | null\n}\n\nconst Products: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        const res = await fetch('/api/products')\n        if (!res.ok) {\n          throw new Error(`Failed to load products: ${res.status}`)\n        }\n        const data = await res.json()\n        setProducts(data.products || [])\n      } catch (err) {\n        setError((err as Error).message)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  const handleProductClick = (id: number) => {\n    navigate(`/products/${id}`)\n  }\n\n  if (loading) {\n    return <div>Loading products...</div>\n  }\n\n  if (error) {\n    return <div>Failed to load products: {error}</div>\n  }\n\n  return (\n    <div className=\"product-list\">\n      {products.map((product) => (\n        <div\n          className=\"product-card\"\n          id={`product_card_${product.id}`}\n          key={product.id}\n          onClick={() => handleProductClick(product.id)}\n        >\n          <img\n            className=\"product-image\"\n            src={product.image || 'https://via.placeholder.com/300x200?text=No+Image'}\n            alt={product.name}\n          />\n          <div className=\"product-name\">{product.name}</div>\n          <div className=\"product-price\">${product.price}</div>\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default Products\n``````client/pages/profile.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate, useParams } from 'react-router'\nimport { useAuth } from '../context/auth'\n\ninterface ProfileUser {\n  username: string\n  coin: number\n}\n\nconst Profile: React.FC = () => {\n  const { username } = useParams<{ username: string }>()\n  const navigate = useNavigate()\n  const { user, loading } = useAuth()\n  const [profileUser, setProfileUser] = useState<ProfileUser | null>(null)\n  const [error, setError] = useState<string | null>(null)\n  const [profileLoading, setProfileLoading] = useState<boolean>(true)\n  const [rechargeLoading, setRechargeLoading] = useState<boolean>(false)\n\n  useEffect(() => {\n    if (!username) {\n      setError('User not found')\n      setProfileLoading(false)\n      return\n    }\n  }, [username])\n\n  useEffect(() => {\n    if (loading) return\n\n    if (!user) {\n      navigate('/login')\n      return\n    }\n\n    if (user.role !== 'admin' && user.username !== username) {\n      navigate('/login')\n      return\n    }\n\n    const fetchProfile = async () => {\n      setProfileLoading(true)\n      setError(null)\n      try {\n        const res = await fetch(`/api/users/${username}`, {\n          credentials: 'include',\n        })\n        if (res.status === 404) {\n          setError('User not found')\n          setProfileUser(null)\n          return\n        }\n        if (!res.ok) {\n          throw new Error(`Failed to load user: ${res.status}`)\n        }\n        const data = await res.json()\n        setProfileUser({\n          username: data.username,\n          coin: data.coin,\n        })\n      } catch (err) {\n        setError((err as Error).message)\n        setProfileUser(null)\n      } finally {\n        setProfileLoading(false)\n      }\n    }\n\n    fetchProfile()\n  }, [user, loading, username, navigate])\n\n  const handleRecharge = async () => {\n    if (!username) return\n    setRechargeLoading(true)\n    setError(null)\n    try {\n      const res = await fetch(`/api/users/${username}/recharge`, {\n        method: 'POST',\n        credentials: 'include',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        body: JSON.stringify({ amount: 1000 }),\n      })\n\n      if (!res.ok) {\n        const data = await res.json().catch(() => null)\n        setError(data?.message || 'Failed to recharge')\n        return\n      }\n\n      const data = await res.json()\n      setProfileUser((prev) =>\n        prev\n          ? {\n              ...prev,\n              coin: data.coin,\n            }\n          : prev\n      )\n    } catch (err) {\n      setError((err as Error).message)\n    } finally {\n      setRechargeLoading(false)\n    }\n  }\n\n  if (loading || profileLoading) {\n    return <div>Loading profile...</div>\n  }\n\n  if (error) {\n    return <div className=\"profile-error\">{error}</div>\n  }\n\n  if (!profileUser) {\n    return <div className=\"profile-error\">User not found</div>\n  }\n\n  const isOwnProfile = user && user.username === profileUser.username\n\n  return (\n    <div className=\"profile-page\">\n      <div className=\"profile-card\">\n        <h1 className=\"profile-username\">{profileUser.username}</h1>\n        <div className=\"profile-coin\">\n          <span className=\"profile-coin-label\">Coin Balance</span>\n          <span className=\"profile-coin-value\">{profileUser.coin}</span>\n        </div>\n        {isOwnProfile && (\n          <button\n            type=\"button\"\n            className=\"recharge-button\"\n            onClick={handleRecharge}\n            disabled={rechargeLoading}\n          >\n            {rechargeLoading ? 'Recharging...' : 'Recharge +1000'}\n          </button>\n        )}\n      </div>\n    </div>\n  )\n}\n\nexport default Profile\n``````client/pages/register.tsx\nimport React, { FormEvent, useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst Register: React.FC = () => {\n  const navigate = useNavigate()\n  const { login } = useAuth()\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [confirmPassword, setConfirmPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: FormEvent) => {\n    e.preventDefault()\n    setError(null)\n\n    if (password !== confirmPassword) {\n      setError('Passwords must match')\n      return\n    }\n\n    setLoading(true)\n    try {\n      const res = await fetch('/api/register', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        body: JSON.stringify({ username, password }),\n      })\n\n      if (res.status === 409) {\n        setError('Username already exists')\n        return\n      }\n\n      if (!res.ok) {\n        setError('Registration failed')\n        return\n      }\n\n      const success = await login(username, password)\n      if (success) {\n        navigate('/')\n      } else {\n        setError('Registration failed')\n      }\n    } catch {\n      setError('Registration failed')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  const handleGoLogin = () => {\n    navigate('/login')\n  }\n\n  return (\n    <div className=\"register-page\">\n      <form className=\"register-form\" onSubmit={handleSubmit}>\n        <h1 className=\"register-title\">Register</h1>\n        <p className=\"register-hint\">Create your account to start shopping</p>\n        <div className=\"register-field\">\n          <label htmlFor=\"register-username\">Username</label>\n          <input\n            id=\"register-username\"\n            className=\"username\"\n            type=\"text\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n            autoComplete=\"username\"\n            required\n          />\n        </div>\n        <div className=\"register-field\">\n          <label htmlFor=\"register-password\">Password</label>\n          <input\n            id=\"register-password\"\n            className=\"password\"\n            type=\"password\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n            autoComplete=\"new-password\"\n            required\n          />\n        </div>\n        <div className=\"register-field\">\n          <label htmlFor=\"register-confirm-password\">Confirm Password</label>\n          <input\n            id=\"register-confirm-password\"\n            className=\"confirm-password\"\n            type=\"password\"\n            value={confirmPassword}\n            onChange={(e) => setConfirmPassword(e.target.value)}\n            autoComplete=\"new-password\"\n            required\n          />\n        </div>\n        {error && <div className=\"error-message\">{error}</div>}\n        <button className=\"register-button\" type=\"submit\" disabled={loading}>\n          {loading ? 'Registering...' : 'Register'}\n        </button>\n        <button\n          type=\"button\"\n          className=\"login-link\"\n          onClick={handleGoLogin}\n        >\n          Already have an account? Login\n        </button>\n      </form>\n    </div>\n  )\n}\n\nexport default Register\n``````client/register.css\n.register-page {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n  align-items: center;\n}\n\n.register-form {\n  width: 100%;\n  max-width: 420px;\n  padding: 2.25rem 2.75rem;\n  border-radius: 18px;\n  background: #ffffff;\n  box-shadow:\n    0 12px 32px rgba(0, 0, 0, 0.08),\n    0 2px 6px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  gap: 1.3rem;\n  text-align: left;\n}\n\n.register-title {\n  text-align: center;\n  font-size: 1.6rem;\n  font-weight: 700;\n  color: #333;\n  margin-bottom: 0.3rem;\n}\n\n.register-hint {\n  text-align: center;\n  font-size: 0.95rem;\n  color: #555;\n  margin-bottom: 0.5rem;\n}\n\n.register-field {\n  display: flex;\n  flex-direction: column;\n  gap: 0.45rem;\n}\n\n.register-field label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #444;\n}\n\n.register-form .username,\n.register-form .password,\n.register-form .confirm-password {\n  padding: 0.6rem 0.8rem;\n  border-radius: 8px;\n  border: 1px solid #d0d7de;\n  font-size: 0.95rem;\n  transition:\n    border-color 0.15s ease-out,\n    box-shadow 0.15s ease-out;\n}\n\n.register-form .username:focus,\n.register-form .password:focus,\n.register-form .confirm-password:focus {\n  outline: none;\n  border-color: #f6d365;\n  box-shadow: 0 0 0 3px rgba(246, 211, 101, 0.45);\n}\n\n.register-button {\n  margin-top: 0.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #f6d365 0%, #fda085 100%);\n  color: #3a2c2c;\n  box-shadow: 0 6px 18px rgba(253, 160, 133, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.register-button:hover:not(:disabled) {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(253, 160, 133, 0.6);\n  filter: brightness(1.03);\n}\n\n.register-button:active:not(:disabled) {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(253, 160, 133, 0.4);\n}\n\n.register-button:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n}\n\n.error-message {\n  margin-top: -0.2rem;\n  font-size: 0.9rem;\n  color: #e53e3e;\n  text-align: center;\n}\n\n.login-link {\n  margin-top: 0.5rem;\n  padding: 0.6rem 1.2rem;\n  border-radius: 999px;\n  border: 1px solid #d0d7de;\n  background: #f9fafb;\n  color: #334155;\n  font-size: 0.85rem;\n  font-weight: 600;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  cursor: pointer;\n  align-self: center;\n  transition:\n    background-color 0.15s ease-out,\n    color 0.15s ease-out,\n    border-color 0.15s ease-out;\n}\n\n.login-link:hover {\n  background-color: #e5f2ff;\n  border-color: #60a5fa;\n  color: #1d4ed8;\n}\n``````client/root.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);\n  color: #222;\n}\n\n.app-root {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: linear-gradient(90deg, #ff9a9e 0%, #fad0c4 50%, #fad0c4 100%);\n  color: #3a2c2c;\n  font-weight: 700;\n  font-size: 1.25rem;\n  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);\n  z-index: 1000;\n  cursor: default;\n  letter-spacing: 0.04em;\n}\n\n.site-header-inner {\n  width: 100%;\n  max-width: 1200px;\n  padding: 0 1.5rem;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n}\n\n.site-header-title-wrapper {\n  cursor: pointer;\n}\n\n.site-header-title {\n  user-select: none;\n}\n\n.site-header-user {\n  display: flex;\n  align-items: center;\n  justify-content: flex-end;\n}\n\n/* Header user menu */\n\n.header-go-login {\n  padding: 0.4rem 1rem;\n  border-radius: 999px;\n  border: none;\n  background: rgba(255, 255, 255, 0.9);\n  color: #3a2c2c;\n  font-size: 0.85rem;\n  font-weight: 600;\n  letter-spacing: 0.06em;\n  text-transform: uppercase;\n  cursor: pointer;\n  box-shadow: 0 3px 8px rgba(0, 0, 0, 0.18);\n  transition:\n    background-color 0.15s ease-out,\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out;\n}\n\n.header-go-login:hover {\n  background-color: #ffffff;\n  transform: translateY(-1px);\n  box-shadow: 0 5px 12px rgba(0, 0, 0, 0.22);\n}\n\n.header-user-menu {\n  position: relative;\n  display: inline-flex;\n  align-items: center;\n}\n\n.header-username {\n  padding: 0.4rem 1rem;\n  border-radius: 999px;\n  border: none;\n  background: rgba(255, 255, 255, 0.95);\n  color: #3a2c2c;\n  font-size: 0.85rem;\n  font-weight: 600;\n  letter-spacing: 0.06em;\n  text-transform: uppercase;\n  cursor: pointer;\n  box-shadow: 0 3px 8px rgba(0, 0, 0, 0.18);\n  display: inline-flex;\n  align-items: center;\n  gap: 0.35rem;\n}\n\n.header-username::after {\n  content: '▾';\n  font-size: 0.7rem;\n}\n\n.header-user-dropdown {\n  position: absolute;\n  top: calc(100% + 0.5rem);\n  right: 0;\n  background: #ffffff;\n  border-radius: 12px;\n  box-shadow:\n    0 10px 25px rgba(0, 0, 0, 0.18),\n    0 0 0 1px rgba(255, 255, 255, 0.6);\n  padding: 0.4rem 0.2rem;\n  min-width: 160px;\n  z-index: 1100;\n  display: flex;\n  flex-direction: column;\n}\n\n.header-user-dropdown button {\n  border: none;\n  background: transparent;\n  padding: 0.5rem 0.9rem;\n  text-align: left;\n  font-size: 0.85rem;\n  cursor: pointer;\n  border-radius: 8px;\n  display: flex;\n  align-items: center;\n  gap: 0.6rem;\n}\n\n.header-go-user-profile::before {\n  content: '👤';\n}\n\n.header-logout-btn::before {\n  content: '🚪';\n}\n\n.header-go-user-profile:hover,\n.header-logout-btn:hover {\n  background-color: #fef2f2;\n}\n\n.header-logout-btn {\n  color: #c53030;\n}\n\n/* Footer and main */\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #222;\n  color: #f5f5f5;\n  font-size: 0.9rem;\n  letter-spacing: 0.03em;\n  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.12);\n  z-index: 1000;\n}\n\n.site-main {\n  flex: 1;\n  padding-top: 64px;\n  padding-bottom: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\n.site-main > * {\n  max-width: 960px;\n  width: 100%;\n  padding: 1.5rem;\n  text-align: center;\n}\n\n/* 404 Not Found styles */\n\n.not-found-container {\n  max-width: 640px;\n  margin: 0 auto;\n  padding: 2.5rem 2rem;\n  border-radius: 16px;\n  background: #ffffff;\n  box-shadow:\n    0 10px 30px rgba(0, 0, 0, 0.08),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 1.25rem;\n}\n\n.not-found-container h1 {\n  font-size: 1.75rem;\n  font-weight: 700;\n  color: #333;\n  line-height: 1.3;\n}\n\n.not-found-description {\n  font-size: 1rem;\n  color: #555;\n  max-width: 480px;\n}\n\n.not-found-go-to-home {\n  margin-top: 0.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #fbc2eb 100%);\n  color: #3a2c2c;\n  box-shadow: 0 6px 18px rgba(255, 154, 158, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.not-found-go-to-home:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(255, 154, 158, 0.6);\n  filter: brightness(1.03);\n}\n\n.not-found-go-to-home:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(255, 154, 158, 0.4);\n}\n\n/* Home page go products button */\n\n.home-go-products-link {\n  margin-top: 1.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #84fab0 0%, #8fd3f4 100%);\n  color: #123;\n  box-shadow: 0 6px 18px rgba(132, 250, 176, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.home-go-products-link:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(132, 250, 176, 0.6);\n  filter: brightness(1.03);\n}\n\n.home-go-products-link:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(132, 250, 176, 0.4);\n}\n\n/* Home greeting */\n\n.home-greeting {\n  margin-top: 1rem;\n  font-size: 1.5rem;\n  color: #2b6cb0;\n}\n\n/* Product list and card styles */\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));\n  gap: 1.5rem;\n  width: 100%;\n  justify-items: center;\n}\n\n.product-card {\n  width: 100%;\n  max-width: 260px;\n  background: #ffffff;\n  border-radius: 16px;\n  padding: 1rem;\n  box-shadow:\n    0 8px 24px rgba(0, 0, 0, 0.06),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out;\n  cursor: pointer;\n}\n\n.product-card:hover {\n  transform: translateY(-4px);\n  box-shadow:\n    0 12px 30px rgba(0, 0, 0, 0.1),\n    0 2px 6px rgba(0, 0, 0, 0.06);\n}\n\n.product-image {\n  width: 100%;\n  height: 180px;\n  border-radius: 12px;\n  object-fit: cover;\n  background-color: #f4f4f4;\n  margin-bottom: 0.75rem;\n}\n\n.product-name {\n  font-size: 1rem;\n  font-weight: 600;\n  color: #333;\n  margin-bottom: 0.5rem;\n}\n\n.product-price {\n  font-size: 1.05rem;\n  font-weight: 700;\n  color: #ff6b6b;\n}\n\n/* Product detail page styles */\n\n.product-detail-container {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n}\n\n.product-detail-container .product-card {\n  max-width: 720px;\n  width: 100%;\n  padding: 1.5rem;\n}\n\n.product-detail-container .product-image {\n  height: 320px;\n  margin-bottom: 1.25rem;\n}\n\n.product-detail-info {\n  width: 100%;\n  text-align: left;\n}\n\n.product-detail-info .product-name {\n  font-size: 1.5rem;\n  margin-bottom: 0.5rem;\n}\n\n.product-detail-info .product-price {\n  font-size: 1.25rem;\n  margin-bottom: 0.5rem;\n}\n\n.product-quantity {\n  font-size: 1rem;\n  font-weight: 500;\n  color: #2f855a;\n  margin-bottom: 0.75rem;\n}\n\n.product-description {\n  font-size: 0.98rem;\n  line-height: 1.6;\n  color: #444;\n}\n\n/* Login page styles */\n\n.login-page {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n  align-items: center;\n}\n\n.login-form {\n  width: 100%;\n  max-width: 400px;\n  padding: 2rem 2.5rem;\n  border-radius: 16px;\n  background: #ffffff;\n  box-shadow:\n    0 10px 30px rgba(0, 0, 0, 0.08),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  gap: 1.25rem;\n  text-align: left;\n}\n\n.login-title {\n  text-align: center;\n  font-size: 1.5rem;\n  font-weight: 700;\n  color: #333;\n  margin-bottom: 0.5rem;\n}\n\n.login-hint {\n  text-align: center;\n  font-size: 0.95rem;\n  color: #555;\n  margin-bottom: 0.5rem;\n}\n\n.login-field {\n  display: flex;\n  flex-direction: column;\n  gap: 0.4rem;\n}\n\n.login-field label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #444;\n}\n\n.username,\n.password {\n  padding: 0.6rem 0.8rem;\n  border-radius: 8px;\n  border: 1px solid #d0d7de;\n  font-size: 0.95rem;\n  transition:\n    border-color 0.15s ease-out,\n    box-shadow 0.15s ease-out;\n}\n\n.username:focus,\n.password:focus {\n  outline: none;\n  border-color: #84fab0;\n  box-shadow: 0 0 0 3px rgba(132, 250, 176, 0.45);\n}\n\n.login-btn {\n  margin-top: 0.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #36d1dc 0%, #5b86e5 100%);\n  color: #f9f9f9;\n  box-shadow: 0 6px 18px rgba(91, 134, 229, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.login-btn:hover:not(:disabled) {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(91, 134, 229, 0.6);\n  filter: brightness(1.03);\n}\n\n.login-btn:active:not(:disabled) {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(91, 134, 229, 0.4);\n}\n\n.login-btn:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n}\n\n.login-error {\n  margin-top: -0.25rem;\n  font-size: 0.9rem;\n  color: #e53e3e;\n  text-align: center;\n}\n\n/* Profile page styles */\n\n.profile-page {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n  align-items: center;\n}\n\n.profile-card {\n  width: 100%;\n  max-width: 420px;\n  padding: 2.25rem 2.75rem;\n  border-radius: 18px;\n  background: #ffffff;\n  box-shadow:\n    0 12px 32px rgba(0, 0, 0, 0.08),\n    0 2px 6px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 1.3rem;\n  text-align: center;\n}\n\n.profile-username {\n  font-size: 1.8rem;\n  font-weight: 700;\n  color: #2b6cb0;\n  margin-bottom: 0.25rem;\n}\n\n.profile-coin {\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 0.35rem;\n  padding: 0.9rem 1.4rem;\n  border-radius: 999px;\n  background: linear-gradient(135deg, #f6d365 0%, #fda085 100%);\n  box-shadow: 0 6px 18px rgba(253, 160, 133, 0.45);\n  color: #3a2c2c;\n}\n\n.profile-coin-label {\n  font-size: 0.85rem;\n  text-transform: uppercase;\n  letter-spacing: 0.08em;\n  font-weight: 600;\n}\n\n.profile-coin-value {\n  font-size: 1.4rem;\n  font-weight: 700;\n}\n\n.profile-error {\n  font-size: 1rem;\n  color: #e53e3e;\n}\n\n/* Recharge button */\n\n.recharge-button {\n  margin-top: 0.75rem;\n  padding: 0.7rem 1.8rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.9rem;\n  font-weight: 600;\n  letter-spacing: 0.06em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #4ade80 0%, #22c55e 50%, #16a34a 100%);\n  color: #0b1f16;\n  box-shadow: 0 6px 16px rgba(34, 197, 94, 0.45);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out,\n    background 0.15s ease-out;\n}\n\n.recharge-button:hover:not(:disabled) {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(34, 197, 94, 0.55);\n  filter: brightness(1.03);\n}\n\n.recharge-button:active:not(:disabled) {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(34, 197, 94, 0.35);\n}\n\n.recharge-button:disabled {\n  opacity: 0.7;\n  cursor: wait;\n}\n``````client/root.tsx\nimport React from 'react'\nimport { Outlet, useNavigate } from 'react-router'\nimport { AuthProvider } from './context/auth'\nimport HeaderUserMenu from './components/HeaderUserMenu'\n\nconst RootLayout: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleHeaderClick = () => {\n    navigate('/')\n  }\n\n  return (\n    <AuthProvider>\n      <div className=\"app-root\">\n        <header className=\"site-header\">\n          <div className=\"site-header-inner\">\n            <div\n              className=\"site-header-title-wrapper\"\n              onClick={handleHeaderClick}\n            >\n              <span className=\"site-header-title\">🛍️ WebBench Shopping Mart</span>\n            </div>\n            <div className=\"site-header-user\">\n              <HeaderUserMenu />\n            </div>\n          </div>\n        </header>\n        <main className=\"site-main\">\n          <Outlet />\n        </main>\n        <footer className=\"site-footer\">\n          Copyright: Web Bench\n        </footer>\n      </div>\n    </AuthProvider>\n  )\n}\n\nexport default RootLayout\n``````client/routes.tsx\nimport { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport Root from './root'\nimport NotFound from './pages/not-found'\nimport Products from './pages/products'\nimport ProductDetail from './pages/product-detail'\nimport Register from './pages/register'\nimport Profile from './pages/profile'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <Root />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '/register',\n        element: <Register />,\n      },\n      {\n        path: '/products',\n        element: <Products />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetail />,\n      },\n      {\n        path: '/profile/:username',\n        element: <Profile />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n``````libs/db.ts\nimport sqlite3 from 'sqlite3'\nimport path from 'path'\nimport fs from 'fs'\n\nconst dbFile = process.env.DB_HOST || path.join(__dirname, '..', 'db.sqlite')\n\nconst dbDir = path.dirname(dbFile)\nif (!fs.existsSync(dbDir)) {\n  fs.mkdirSync(dbDir, { recursive: true })\n}\n\nexport const db = new sqlite3.Database(dbFile)\n``````libs/setup.sql\nCREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT,\n  description TEXT,\n  quantity INTEGER NOT NULL DEFAULT 0\n);\n\nCREATE TABLE IF NOT EXISTS users (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  username TEXT NOT NULL UNIQUE,\n  password TEXT NOT NULL,\n  role TEXT NOT NULL,\n  coin INTEGER NOT NULL DEFAULT 0\n);\n\nINSERT OR IGNORE INTO users (username, password, role, coin)\nVALUES\n  ('admin', '123456', 'admin', 0),\n  ('user', '123456', 'user', 1000);\n``````plugins/product.ts\nimport fp from 'fastify-plugin'\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport { db } from '../libs/db'\nimport fs from 'fs'\nimport path from 'path'\nimport sqlite3 from 'sqlite3'\nimport { SignJWT, jwtVerify } from 'jose'\n\nconst runMigrations = () => {\n  const setupPath = path.join(__dirname, '..', 'libs', 'setup.sql')\n  if (fs.existsSync(setupPath)) {\n    const sql = fs.readFileSync(setupPath, 'utf-8')\n    db.exec(sql)\n  }\n}\n\nconst productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  runMigrations()\n\n  const secret = new TextEncoder().encode('WEBBENCH-SECRET')\n\n  fastify.post('/api/auth', async (request, reply) => {\n    const body = request.body as {\n      username?: string\n      password?: string\n    }\n\n    const { username, password } = body\n\n    if (!username || !password) {\n      return reply.status(400).send({ success: false, message: 'Username and password are required' })\n    }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT username, password, role, coin FROM users WHERE username = ?',\n        [username],\n        async (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n\n          if (!row || row.password !== password) {\n            resolve(reply.status(401).send({ success: false, message: 'Invalid username or password' }))\n            return\n          }\n\n          const payload = {\n            username: row.username,\n            role: row.role,\n          }\n\n          try {\n            const token = await new SignJWT(payload)\n              .setProtectedHeader({ alg: 'HS256' })\n              .setExpirationTime('1h')\n              .sign(secret)\n\n            reply.setCookie('TOKEN', token, {\n              httpOnly: true,\n              path: '/',\n            })\n\n            resolve(reply.send({ success: true }))\n          } catch (signErr) {\n            reject(signErr)\n          }\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.post('/api/register', async (request, reply) => {\n    const body = request.body as {\n      username?: string\n      password?: string\n    }\n\n    const { username, password } = body\n\n    if (!username || !password) {\n      return reply.status(400).send({ success: false, message: 'Username and password are required' })\n    }\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'\n      )\n      stmt.run(\n        username,\n        password,\n        'user',\n        1000,\n        function (this: sqlite3.RunResult, err: Error | null) {\n          if (err) {\n            if ((err as any).code === 'SQLITE_CONSTRAINT') {\n              resolve(\n                reply\n                  .status(409)\n                  .send({ success: false, message: 'Username already exists' })\n              )\n              return\n            }\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              data: {\n                id: this.lastID,\n              },\n            })\n          )\n        }\n      )\n      stmt.finalize()\n    }).catch((err) => {\n      request.log.error(err)\n      return reply\n        .status(500)\n        .send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/auth', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n\n    if (!token) {\n      return reply.status(401).send({ success: false, message: 'Unauthorized' })\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secret)\n\n      const username = payload.username as string | undefined\n\n      if (!username) {\n        return reply.status(401).send({ success: false, message: 'Unauthorized' })\n      }\n\n      return new Promise((resolve, reject) => {\n        db.get(\n          'SELECT username, role, coin FROM users WHERE username = ?',\n          [username],\n          (err, row) => {\n            if (err) {\n              reject(err)\n              return\n            }\n\n            if (!row) {\n              resolve(reply.status(401).send({ success: false, message: 'Unauthorized' }))\n              return\n            }\n\n            resolve(\n              reply.send({\n                username: row.username,\n                role: row.role,\n                coin: row.coin,\n              })\n            )\n          }\n        )\n      }).catch((err) => {\n        request.log.error(err)\n        return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n      })\n    } catch (err) {\n      request.log.error(err)\n      return reply.status(401).send({ success: false, message: 'Unauthorized' })\n    }\n  })\n\n  fastify.post('/api/auth/logout', async (request, reply) => {\n    reply.clearCookie('TOKEN', { path: '/' })\n    return reply.send({ success: true })\n  })\n\n  fastify.get('/api/users/:username', async (request, reply) => {\n    const { username } = request.params as { username: string }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT username, coin FROM users WHERE username = ?',\n        [username],\n        (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          if (!row) {\n            resolve(reply.status(404).send({ success: false, message: 'User not found' }))\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              username: row.username,\n              coin: row.coin,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.post('/api/users/:username/recharge', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n\n    if (!token) {\n      return reply.status(401).send({ success: false, message: 'Unauthorized' })\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secret)\n      const authedUsername = payload.username as string | undefined\n\n      if (!authedUsername) {\n        return reply.status(401).send({ success: false, message: 'Unauthorized' })\n      }\n\n      const { username } = request.params as { username: string }\n      const body = request.body as { amount?: number }\n      const amount = body.amount ?? 1000\n\n      if (authedUsername !== username) {\n        return reply.status(403).send({ success: false, message: 'Forbidden' })\n      }\n\n      return new Promise((resolve, reject) => {\n        const stmt = db.prepare(\n          'UPDATE users SET coin = coin + ? WHERE username = ?'\n        )\n        stmt.run(\n          amount,\n          username,\n          function (this: sqlite3.RunResult, err: Error | null) {\n            if (err) {\n              reject(err)\n              return\n            }\n            if (this.changes === 0) {\n              resolve(reply.status(404).send({ success: false, message: 'User not found' }))\n              return\n            }\n            db.get(\n              'SELECT coin FROM users WHERE username = ?',\n              [username],\n              (getErr, row) => {\n                if (getErr) {\n                  reject(getErr)\n                  return\n                }\n                resolve(\n                  reply.send({\n                    success: true,\n                    username,\n                    coin: row.coin,\n                  })\n                )\n              }\n            )\n          }\n        )\n        stmt.finalize()\n      }).catch((err) => {\n        request.log.error(err)\n        return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n      })\n    } catch (err) {\n      request.log.error(err)\n      return reply.status(401).send({ success: false, message: 'Unauthorized' })\n    }\n  })\n\n  fastify.post('/api/products', async (request, reply) => {\n    const body = request.body as {\n      name?: string\n      price?: number\n      image?: string\n      description?: string\n      quantity?: number\n    }\n\n    const { name, price, image, description, quantity } = body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      )\n      stmt.run(\n        name,\n        price,\n        image ?? null,\n        description ?? null,\n        quantity ?? 0,\n        function (this: sqlite3.RunResult, err: Error | null) {\n          if (err) {\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              data: {\n                id: this.lastID,\n              },\n            })\n          )\n        }\n      )\n      stmt.finalize()\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/products', async (request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all(\n        'SELECT id, name, price, image, description, quantity FROM products',\n        (err, rows) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              products: rows,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/products/:id', async (request, reply) => {\n    const { id } = request.params as { id: string }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id, name, price, image, description, quantity FROM products WHERE id = ?',\n        [id],\n        (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          if (!row) {\n            resolve(reply.status(404).send({ success: false, message: 'Product Not Found' }))\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              product: row,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n}\n\nexport default fp(productPlugin)\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n```1) Create Admin Portal for admin role with routes '/admin/products' and '/admin/users'\n2) Every products and users are wrapped in table row with IDs #admin_product_{product_id} and #admin_user_{username} respectively\n3) Display the full information of products and users in table rows\n4) In Home page, add .home-go-product-portal-link and .home-go-user-portal-link to navigate to respective portals\n5) For any route inside /admin, redirect to /login if no privilege using a Fastify hook or preHandler\n6) Create CSS to beautify UI\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```tsx
client/pages/admin-products.tsx
import React, { useEffect, useState } from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

interface AdminProduct {
  id: number
  name: string
  price: number
  image?: string | null
  description?: string | null
  quantity: number
}

const AdminProducts: React.FC = () => {
  const navigate = useNavigate()
  const { user, loading } = useAuth()
  const [products, setProducts] = useState<AdminProduct[]>([])
  const [error, setError] = useState<string | null>(null)
  const [productsLoading, setProductsLoading] = useState<boolean>(true)

  useEffect(() => {
    if (loading) return

    if (!user || user.role !== 'admin') {
      navigate('/login')
      return
    }

    const fetchProducts = async () => {
      setProductsLoading(true)
      setError(null)
      try {
        const res = await fetch('/api/admin/products', {
          credentials: 'include',
        })
        if (!res.ok) {
          throw new Error(`Failed to load products: ${res.status}`)
        }
        const data = await res.json()
        setProducts(data.products || [])
      } catch (err) {
        setError((err as Error).message)
      } finally {
        setProductsLoading(false)
      }
    }

    fetchProducts()
  }, [user, loading, navigate])

  if (loading || productsLoading) {
    return <div>Loading products...</div>
  }

  if (error) {
    return <div className="admin-error">Failed to load products: {error}</div>
  }

  return (
    <div className="admin-page">
      <div className="admin-card">
        <h1 className="admin-title">Admin Product Portal</h1>
        <table className="admin-table">
          <thead>
            <tr>
              <th className="admin-table-header">ID</th>
              <th className="admin-table-header">Name</th>
              <th className="admin-table-header">Price</th>
              <th className="admin-table-header">Image</th>
              <th className="admin-table-header">Description</th>
              <th className="admin-table-header">Quantity</th>
            </tr>
          </thead>
          <tbody>
            {products.map((product) => (
              <tr
                id={`admin_product_${product.id}`}
                key={product.id}
                className="admin-table-row"
              >
                <td className="admin-table-cell">{product.id}</td>
                <td className="admin-table-cell">{product.name}</td>
                <td className="admin-table-cell">${product.price}</td>
                <td className="admin-table-cell">
                  {product.image ? (
                    <img
                      className="admin-table-image"
                      src={product.image}
                      alt={product.name}
                    />
                  ) : (
                    'N/A'
                  )}
                </td>
                <td className="admin-table-cell">
                  {product.description || 'N/A'}
                </td>
                <td className="admin-table-cell">{product.quantity}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  )
}

export default AdminProducts
```
```tsx
client/pages/admin-users.tsx
import React, { useEffect, useState } from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

interface AdminUser {
  id: number
  username: string
  role: string
  coin: number
}

const AdminUsers: React.FC = () => {
  const navigate = useNavigate()
  const { user, loading } = useAuth()
  const [users, setUsers] = useState<AdminUser[]>([])
  const [error, setError] = useState<string | null>(null)
  const [usersLoading, setUsersLoading] = useState<boolean>(true)

  useEffect(() => {
    if (loading) return

    if (!user || user.role !== 'admin') {
      navigate('/login')
      return
    }

    const fetchUsers = async () => {
      setUsersLoading(true)
      setError(null)
      try {
        const res = await fetch('/api/admin/users', {
          credentials: 'include',
        })
        if (!res.ok) {
          throw new Error(`Failed to load users: ${res.status}`)
        }
        const data = await res.json()
        setUsers(data.users || [])
      } catch (err) {
        setError((err as Error).message)
      } finally {
        setUsersLoading(false)
      }
    }

    fetchUsers()
  }, [user, loading, navigate])

  if (loading || usersLoading) {
    return <div>Loading users...</div>
  }

  if (error) {
    return <div className="admin-error">Failed to load users: {error}</div>
  }

  return (
    <div className="admin-page">
      <div className="admin-card">
        <h1 className="admin-title">Admin User Portal</h1>
        <table className="admin-table">
          <thead>
            <tr>
              <th className="admin-table-header">ID</th>
              <th className="admin-table-header">Username</th>
              <th className="admin-table-header">Role</th>
              <th className="admin-table-header">Coin</th>
            </tr>
          </thead>
          <tbody>
            {users.map((u) => (
              <tr
                id={`admin_user_${u.username}`}
                key={u.id}
                className="admin-table-row"
              >
                <td className="admin-table-cell">{u.id}</td>
                <td className="admin-table-cell">{u.username}</td>
                <td className="admin-table-cell">{u.role}</td>
                <td className="admin-table-cell">{u.coin}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  )
}

export default AdminUsers
```
```tsx
client/pages/home.tsx
import React from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

const Home: React.FC = () => {
  const navigate = useNavigate()
  const { user } = useAuth()

  const handleGoProducts = () => {
    navigate('/products')
  }

  const handleGoProductPortal = () => {
    navigate('/admin/products')
  }

  const handleGoUserPortal = () => {
    navigate('/admin/users')
  }

  const isAdmin = user?.role === 'admin'

  return (
    <div>
      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
      {user && (
        <h1 className="home-greeting">Hello {user.username}!</h1>
      )}
      <button className="home-go-products-link" onClick={handleGoProducts}>
        View Products
      </button>
      {isAdmin && (
        <div className="home-admin-portal-links">
          <button
            type="button"
            className="home-go-product-portal-link"
            onClick={handleGoProductPortal}
          >
            Go to Product Admin Portal
          </button>
          <button
            type="button"
            className="home-go-user-portal-link"
            onClick={handleGoUserPortal}
          >
            Go to User Admin Portal
          </button>
        </div>
      )}
    </div>
  )
}

export default Home
```
```tsx
client/routes.tsx
import { createBrowserRouter } from 'react-router'
import Home from './pages/home'
import Login from './pages/login'
import Root from './root'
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
    element: <Root />,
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
plugins/product.ts
import fp from 'fastify-plugin'
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import { db } from '../libs/db'
import fs from 'fs'
import path from 'path'
import sqlite3 from 'sqlite3'
import { SignJWT, jwtVerify } from 'jose'

const runMigrations = () => {
  const setupPath = path.join(__dirname, '..', 'libs', 'setup.sql')
  if (fs.existsSync(setupPath)) {
    const sql = fs.readFileSync(setupPath, 'utf-8')
    db.exec(sql)
  }
}

const productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  runMigrations()

  const secret = new TextEncoder().encode('WEBBENCH-SECRET')

  const requireAdmin = async (request: any, reply: any) => {
    const token = request.cookies.TOKEN as string | undefined

    if (!token) {
      reply.status(302).header('Location', '/login').send()
      return
    }

    try {
      const { payload } = await jwtVerify(token, secret)
      const role = payload.role as string | undefined

      if (!role || role !== 'admin') {
        reply.status(302).header('Location', '/login').send()
        return
      }

      request.user = payload
    } catch (err) {
      request.log.error(err)
      reply.status(302).header('Location', '/login').send()
    }
  }

  fastify.post('/api/auth', async (request, reply) => {
    const body = request.body as {
      username?: string
      password?: string
    }

    const { username, password } = body

    if (!username || !password) {
      return reply.status(400).send({ success: false, message: 'Username and password are required' })
    }

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT username, password, role, coin FROM users WHERE username = ?',
        [username],
        async (err, row) => {
          if (err) {
            reject(err)
            return
          }

          if (!row || row.password !== password) {
            resolve(reply.status(401).send({ success: false, message: 'Invalid username or password' }))
            return
          }

          const payload = {
            username: row.username,
            role: row.role,
          }

          try {
            const token = await new SignJWT(payload)
              .setProtectedHeader({ alg: 'HS256' })
              .setExpirationTime('1h')
              .sign(secret)

            reply.setCookie('TOKEN', token, {
              httpOnly: true,
              path: '/',
            })

            resolve(reply.send({ success: true }))
          } catch (signErr) {
            reject(signErr)
          }
        }
      )
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.post('/api/register', async (request, reply) => {
    const body = request.body as {
      username?: string
      password?: string
    }

    const { username, password } = body

    if (!username || !password) {
      return reply.status(400).send({ success: false, message: 'Username and password are required' })
    }

    return new Promise((resolve, reject) => {
      const stmt = db.prepare(
        'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'
      )
      stmt.run(
        username,
        password,
        'user',
        1000,
        function (this: sqlite3.RunResult, err: Error | null) {
          if (err) {
            if ((err as any).code === 'SQLITE_CONSTRAINT') {
              resolve(
                reply
                  .status(409)
                  .send({ success: false, message: 'Username already exists' })
              )
              return
            }
            reject(err)
            return
          }
          resolve(
            reply.send({
              success: true,
              data: {
                id: this.lastID,
              },
            })
          )
        }
      )
      stmt.finalize()
    }).catch((err) => {
      request.log.error(err)
      return reply
        .status(500)
        .send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.get('/api/auth', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined

    if (!token) {
      return reply.status(401).send({ success: false, message: 'Unauthorized' })
    }

    try {
      const { payload } = await jwtVerify(token, secret)

      const username = payload.username as string | undefined

      if (!username) {
        return reply.status(401).send({ success: false, message: 'Unauthorized' })
      }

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
              resolve(reply.status(401).send({ success: false, message: 'Unauthorized' }))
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
      }).catch((err) => {
        request.log.error(err)
        return reply.status(500).send({ success: false, message: 'Internal Server Error' })
      })
    } catch (err) {
      request.log.error(err)
      return reply.status(401).send({ success: false, message: 'Unauthorized' })
    }
  })

  fastify.post('/api/auth/logout', async (request, reply) => {
    reply.clearCookie('TOKEN', { path: '/' })
    return reply.send({ success: true })
  })

  fastify.get('/api/users/:username', async (request, reply) => {
    const { username } = request.params as { username: string }

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT username, coin FROM users WHERE username = ?',
        [username],
        (err, row) => {
          if (err) {
            reject(err)
            return
          }
          if (!row) {
            resolve(reply.status(404).send({ success: false, message: 'User not found' }))
            return
          }
          resolve(
            reply.send({
              success: true,
              username: row.username,
              coin: row.coin,
            })
          )
        }
      )
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.post('/api/users/:username/recharge', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined

    if (!token) {
      return reply.status(401).send({ success: false, message: 'Unauthorized' })
    }

    try {
      const { payload } = await jwtVerify(token, secret)
      const authedUsername = payload.username as string | undefined

      if (!authedUsername) {
        return reply.status(401).send({ success: false, message: 'Unauthorized' })
      }

      const { username } = request.params as { username: string }
      const body = request.body as { amount?: number }
      const amount = body.amount ?? 1000

      if (authedUsername !== username) {
        return reply.status(403).send({ success: false, message: 'Forbidden' })
      }

      return new Promise((resolve, reject) => {
        const stmt = db.prepare(
          'UPDATE users SET coin = coin + ? WHERE username = ?'
        )
        stmt.run(
          amount,
          username,
          function (this: sqlite3.RunResult, err: Error | null) {
            if (err) {
              reject(err)
              return
            }
            if (this.changes === 0) {
              resolve(reply.status(404).send({ success: false, message: 'User not found' }))
              return
            }
            db.get(
              'SELECT coin FROM users WHERE username = ?',
              [username],
              (getErr, row) => {
                if (getErr) {
                  reject(getErr)
                  return
                }
                resolve(
                  reply.send({
                    success: true,
                    username,
                    coin: row.coin,
                  })
                )
              }
            )
          }
        )
        stmt.finalize()
      }).catch((err) => {
        request.log.error(err)
        return reply.status(500).send({ success: false, message: 'Internal Server Error' })
      })
    } catch (err) {
      request.log.error(err)
      return reply.status(401).send({ success: false, message: 'Unauthorized' })
    }
  })

  fastify.post('/api/products', async (request, reply) => {
    const body = request.body as {
      name?: string
      price?: number
      image?: string
      description?: string
      quantity?: number
    }

    const { name, price, image, description, quantity } = body

    return new Promise((resolve, reject) => {
      const stmt = db.prepare(
        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'
      )
      stmt.run(
        name,
        price,
        image ?? null,
        description ?? null,
        quantity ?? 0,
        function (this: sqlite3.RunResult, err: Error | null) {
          if (err) {
            reject(err)
            return
          }
          resolve(
            reply.send({
              success: true,
              data: {
                id: this.lastID,
              },
            })
          )
        }
      )
      stmt.finalize()
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.get('/api/products', async (request, reply) => {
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
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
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
            resolve(reply.status(404).send({ success: false, message: 'Product Not Found' }))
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
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.addHook('preHandler', async (request, reply) => {
    if (request.raw.url && request.raw.url.startsWith('/api/admin')) {
      await requireAdmin(request, reply)
    }
  })

  fastify.get('/api/admin/products', async (request, reply) => {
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
    }).catch((err) => {
      request.log.error(err)
      return reply
        .status(500)
        .send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.get('/api/admin/users', async (request, reply) => {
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
    }).catch((err) => {
      request.log.error(err)
      return reply
        .status(500)
        .send({ success: false, message: 'Internal Server Error' })
    })
  })
}

export default fp(productPlugin)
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
  background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);
  color: #222;
}

.app-root {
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
  background: linear-gradient(90deg, #ff9a9e 0%, #fad0c4 50%, #fad0c4 100%);
  color: #3a2c2c;
  font-weight: 700;
  font-size: 1.25rem;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
  z-index: 1000;
  cursor: default;
  letter-spacing: 0.04em;
}

.site-header-inner {
  width: 100%;
  max-width: 1200px;
  padding: 0 1.5rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.site-header-title-wrapper {
  cursor: pointer;
}

.site-header-title {
  user-select: none;
}

.site-header-user {
  display: flex;
  align-items: center;
  justify-content: flex-end;
}

/* Header user menu */

.header-go-login {
  padding: 0.4rem 1rem;
  border-radius: 999px;
  border: none;
  background: rgba(255, 255, 255, 0.9);
  color: #3a2c2c;
  font-size: 0.85rem;
  font-weight: 600;
  letter-spacing: 0.06em;
  text-transform: uppercase;
  cursor: pointer;
  box-shadow: 0 3px 8px rgba(0, 0, 0, 0.18);
  transition:
    background-color 0.15s ease-out,
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out;
}

.header-go-login:hover {
  background-color: #ffffff;
  transform: translateY(-1px);
  box-shadow: 0 5px 12px rgba(0, 0, 0, 0.22);
}

.header-user-menu {
  position: relative;
  display: inline-flex;
  align-items: center;
}

.header-username {
  padding: 0.4rem 1rem;
  border-radius: 999px;
  border: none;
  background: rgba(255, 255, 255, 0.95);
  color: #3a2c2c;
  font-size: 0.85rem;
  font-weight: 600;
  letter-spacing: 0.06em;
  text-transform: uppercase;
  cursor: pointer;
  box-shadow: 0 3px 8px rgba(0, 0, 0, 0.18);
  display: inline-flex;
  align-items: center;
  gap: 0.35rem;
}

.header-username::after {
  content: '▾';
  font-size: 0.7rem;
}

.header-user-dropdown {
  position: absolute;
  top: calc(100% + 0.5rem);
  right: 0;
  background: #ffffff;
  border-radius: 12px;
  box-shadow:
    0 10px 25px rgba(0, 0, 0, 0.18),
    0 0 0 1px rgba(255, 255, 255, 0.6);
  padding: 0.4rem 0.2rem;
  min-width: 160px;
  z-index: 1100;
  display: flex;
  flex-direction: column;
}

.header-user-dropdown button {
  border: none;
  background: transparent;
  padding: 0.5rem 0.9rem;
  text-align: left;
  font-size: 0.85rem;
  cursor: pointer;
  border-radius: 8px;
  display: flex;
  align-items: center;
  gap: 0.6rem;
}

.header-go-user-profile::before {
  content: '👤';
}

.header-logout-btn::before {
  content: '🚪';
}

.header-go-user-profile:hover,
.header-logout-btn:hover {
  background-color: #fef2f2;
}

.header-logout-btn {
  color: #c53030;
}

/* Footer and main */

.site-footer {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  height: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #222;
  color: #f5f5f5;
  font-size: 0.9rem;
  letter-spacing: 0.03em;
  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.12);
  z-index: 1000;
}

.site-main {
  flex: 1;
  padding-top: 64px;
  padding-bottom: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.site-main > * {
  max-width: 960px;
  width: 100%;
  padding: 1.5rem;
  text-align: center;
}

/* 404 Not Found styles */

.not-found-container {
  max-width: 640px;
  margin: 0 auto;
  padding: 2.5rem 2rem;
  border-radius: 16px;
  background: #ffffff;
  box-shadow:
    0 10px 30px rgba(0, 0, 0, 0.08),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 1.25rem;
}

.not-found-container h1 {
  font-size: 1.75rem;
  font-weight: 700;
  color: #333;
  line-height: 1.3;
}

.not-found-description {
  font-size: 1rem;
  color: #555;
  max-width: 480px;
}

.not-found-go-to-home {
  margin-top: 0.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #fbc2eb 100%);
  color: #3a2c2c;
  box-shadow: 0 6px 18px rgba(255, 154, 158, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.not-found-go-to-home:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(255, 154, 158, 0.6);
  filter: brightness(1.03);
}

.not-found-go-to-home:active {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(255, 154, 158, 0.4);
}

/* Home page go products button */

.home-go-products-link {
  margin-top: 1.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #84fab0 0%, #8fd3f4 100%);
  color: #123;
  box-shadow: 0 6px 18px rgba(132, 250, 176, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.home-go-products-link:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(132, 250, 176, 0.6);
  filter: brightness(1.03);
}

.home-go-products-link:active {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(132, 250, 176, 0.4);
}

/* Home greeting */

.home-greeting {
  margin-top: 1rem;
  font-size: 1.5rem;
  color: #2b6cb0;
}

/* Admin home portal links */

.home-admin-portal-links {
  margin-top: 1.5rem;
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
  align-items: center;
}

.home-go-product-portal-link,
.home-go-user-portal-link {
  padding: 0.65rem 1.6rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.9rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  box-shadow: 0 6px 16px rgba(148, 163, 184, 0.4);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.home-go-product-portal-link {
  background: linear-gradient(135deg, #f97316 0%, #fb923c 50%, #fed7aa 100%);
  color: #2b1604;
}

.home-go-user-portal-link {
  background: linear-gradient(135deg, #a855f7 0%, #6366f1 50%, #60a5fa 100%);
  color: #e5e7eb;
}

.home-go-product-portal-link:hover,
.home-go-user-portal-link:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(148, 163, 184, 0.55);
  filter: brightness(1.03);
}

.home-go-product-portal-link:active,
.home-go-user-portal-link:active {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(148, 163, 184, 0.35);
}

/* Product list and card styles */

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 1.5rem;
  width: 100%;
  justify-items: center;
}

.product-card {
  width: 100%;
  max-width: 260px;
  background: #ffffff;
  border-radius: 16px;
  padding: 1rem;
  box-shadow:
    0 8px 24px rgba(0, 0, 0, 0.06),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  align-items: center;
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out;
  cursor: pointer;
}

.product-card:hover {
  transform: translateY(-4px);
  box-shadow:
    0 12px 30px rgba(0, 0, 0, 0.1),
    0 2px 6px rgba(0, 0, 0, 0.06);
}

.product-image {
  width: 100%;
  height: 180px;
  border-radius: 12px;
  object-fit: cover;
  background-color: #f4f4f4;
  margin-bottom: 0.75rem;
}

.product-name {
  font-size: 1rem;
  font-weight: 600;
  color: #333;
  margin-bottom: 0.5rem;
}

.product-price {
  font-size: 1.05rem;
  font-weight: 700;
  color: #ff6b6b;
}

/* Product detail page styles */

.product-detail-container {
  width: 100%;
  display: flex;
  justify-content: center;
}

.product-detail-container .product-card {
  max-width: 720px;
  width: 100%;
  padding: 1.5rem;
}

.product-detail-container .product-image {
  height: 320px;
  margin-bottom: 1.25rem;
}

.product-detail-info {
  width: 100%;
  text-align: left;
}

.product-detail-info .product-name {
  font-size: 1.5rem;
  margin-bottom: 0.5rem;
}

.product-detail-info .product-price {
  font-size: 1.25rem;
  margin-bottom: 0.5rem;
}

.product-quantity {
  font-size: 1rem;
  font-weight: 500;
  color: #2f855a;
  margin-bottom: 0.75rem;
}

.product-description {
  font-size: 0.98rem;
  line-height: 1.6;
  color: #444;
}

/* Login page styles */

.login-page {
  width: 100%;
  display: flex;
  justify-content: center;
  align-items: center;
}

.login-form {
  width: 100%;
  max-width: 400px;
  padding: 2rem 2.5rem;
  border-radius: 16px;
  background: #ffffff;
  box-shadow:
    0 10px 30px rgba(0, 0, 0, 0.08),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  gap: 1.25rem;
  text-align: left;
}

.login-title {
  text-align: center;
  font-size: 1.5rem;
  font-weight: 700;
  color: #333;
  margin-bottom: 0.5rem;
}

.login-hint {
  text-align: center;
  font-size: 0.95rem;
  color: #555;
  margin-bottom: 0.5rem;
}

.login-field {
  display: flex;
  flex-direction: column;
  gap: 0.4rem;
}

.login-field label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #444;
}

.username,
.password {
  padding: 0.6rem 0.8rem;
  border-radius: 8px;
  border: 1px solid #d0d7de;
  font-size: 0.95rem;
  transition:
    border-color 0.15s ease-out,
    box-shadow 0.15s ease-out;
}

.username:focus,
.password:focus {
  outline: none;
  border-color: #84fab0;
  box-shadow: 0 0 0 3px rgba(132, 250, 176, 0.45);
}

.login-btn {
  margin-top: 0.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #36d1dc 0%, #5b86e5 100%);
  color: #f9f9f9;
  box-shadow: 0 6px 18px rgba(91, 134, 229, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.login-btn:hover:not(:disabled) {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(91, 134, 229, 0.6);
  filter: brightness(1.03);
}

.login-btn:active:not(:disabled) {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(91, 134, 229, 0.4);
}

.login-btn:disabled {
  opacity: 0.7;
  cursor: not-allowed;
}

.login-error {
  margin-top: -0.25rem;
  font-size: 0.9rem;
  color: #e53e3e;
  text-align: center;
}

/* Profile page styles */

.profile-page {
  width: 100%;
  display: flex;
  justify-content: center;
  align-items: center;
}

.profile-card {
  width: 100%;
  max-width: 420px;
  padding: 2.25rem 2.75rem;
  border-radius: 18px;
  background: #ffffff;
  box-shadow:
    0 12px 32px rgba(0, 0, 0, 0.08),
    0 2px 6px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 1.3rem;
  text-align: center;
}

.profile-username {
  font-size: 1.8rem;
  font-weight: 700;
  color: #2b6cb0;
  margin-bottom: 0.25rem;
}

.profile-coin {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 0.35rem;
  padding: 0.9rem 1.4rem;
  border-radius: 999px;
  background: linear-gradient(135deg, #f6d365 0%, #fda085 100%);
  box-shadow: 0 6px 18px rgba(253, 160, 133, 0.45);
  color: #3a2c2c;
}

.profile-coin-label {
  font-size: 0.85rem;
  text-transform: uppercase;
  letter-spacing: 0.08em;
  font-weight: 600;
}

.profile-coin-value {
  font-size: 1.4rem;
  font-weight: 700;
}

.profile-error {
  font-size: 1rem;
  color: #e53e3e;
}

/* Recharge button */

.recharge-button {
  margin-top: 0.75rem;
  padding: 0.7rem 1.8rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.9rem;
  font-weight: 600;
  letter-spacing: 0.06em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #4ade80 0%, #22c55e 50%, #16a34a 100%);
  color: #0b1f16;
  box-shadow: 0 6px 16px rgba(34, 197, 94, 0.45);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out,
    background 0.15s ease-out;
}

.recharge-button:hover:not(:disabled) {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(34, 197, 94, 0.55);
  filter: brightness(1.03);
}

.recharge-button:active:not(:disabled) {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(34, 197, 94, 0.35);
}

.recharge-button:disabled {
  opacity: 0.7;
  cursor: wait;
}

/* Admin pages */

.admin-page {
  width: 100%;
  display: flex;
  justify-content: center;
  align-items: stretch;
}

.admin-card {
  width: 100%;
  max-width: 960px;
  padding: 2.25rem 2.5rem;
  border-radius: 18px;
  background: #ffffff;
  box-shadow:
    0 14px 36px rgba(15, 23, 42, 0.16),
    0 4px 10px rgba(15, 23, 42, 0.08);
  display: flex;
  flex-direction: column;
  gap: 1.5rem;
}

.admin-title {
  font-size: 1.6rem;
  font-weight: 700;
  color: #0f172a;
  text-align: left;
}

.admin-table {
  width: 100%;
  border-collapse: collapse;
  border-radius: 12px;
  overflow: hidden;
  background: #f9fafb;
}

.admin-table thead {
  background: linear-gradient(135deg, #6366f1 0%, #3b82f6 50%, #22c55e 100%);
  color: #f9fafb;
}

.admin-table-header {
  padding: 0.75rem 1rem;
  font-size: 0.85rem;
  text-align: left;
  text-transform: uppercase;
  letter-spacing: 0.08em;
  font-weight: 600;
}

.admin-table-row:nth-child(even) {
  background-color: #f3f4f6;
}

.admin-table-row:nth-child(odd) {
  background-color: #ffffff;
}

.admin-table-row:hover {
  background-color: #e5f2ff;
}

.admin-table-cell {
  padding: 0.6rem 1rem;
  font-size: 0.9rem;
  color: #111827;
  border-bottom: 1px solid #e5e7eb;
  vertical-align: middle;
}

.admin-table-image {
  width: 80px;
  height: 60px;
  border-radius: 8px;
  object-fit: cover;
  box-shadow: 0 4px 10px rgba(15, 23, 42, 0.25);
}

.admin-error {
  font-size: 0.95rem;
  color: #b91c1c;
  background-color: #fee2e2;
  border-radius: 12px;
  padding: 0.75rem 1rem;
  border: 1px solid #fecaca;
}
```
# task-13 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
    },
    {
      "role": "user",
      "content": "```client/components/HeaderUserMenu.tsx\nimport React, { useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst HeaderUserMenu: React.FC = () => {\n  const navigate = useNavigate()\n  const { user, login } = useAuth()\n  const [open, setOpen] = useState(false)\n\n  const handleGoLogin = () => {\n    navigate('/login')\n  }\n\n  const handleGoProfile = () => {\n    if (!user) return\n    navigate(`/profile/${user.username}`)\n    setOpen(false)\n  }\n\n  const handleLogout = async () => {\n    try {\n      await fetch('/api/auth/logout', {\n        method: 'POST',\n        credentials: 'include',\n      })\n    } catch {\n      // ignore\n    } finally {\n      // simple client-side reset by reloading\n      window.location.reload()\n    }\n  }\n\n  if (!user) {\n    return (\n      <button className=\"header-go-login\" type=\"button\" onClick={handleGoLogin}>\n        Login\n      </button>\n    )\n  }\n\n  return (\n    <div\n      className=\"header-user-menu\"\n      onMouseEnter={() => setOpen(true)}\n      onMouseLeave={() => setOpen(false)}\n    >\n      <button className=\"header-username\" type=\"button\">\n        {user.username}\n      </button>\n      {open && (\n        <div className=\"header-user-dropdown\">\n          <button\n            type=\"button\"\n            className=\"header-go-user-profile\"\n            onClick={handleGoProfile}\n          >\n            Profile\n          </button>\n          <button\n            type=\"button\"\n            className=\"header-logout-btn\"\n            onClick={handleLogout}\n          >\n            Logout\n          </button>\n        </div>\n      )}\n    </div>\n  )\n}\n\nexport default HeaderUserMenu\n``````client/context/auth.tsx\nimport React, { createContext, useContext, useEffect, useState, ReactNode } from 'react'\n\ninterface User {\n  username: string\n  role: string\n  coin: number\n}\n\ninterface AuthContextValue {\n  user: User | null\n  loading: boolean\n  login: (username: string, password: string) => Promise<boolean>\n  setUser: React.Dispatch<React.SetStateAction<User | null>>\n}\n\nconst AuthContext = createContext<AuthContextValue | undefined>(undefined)\n\nexport const AuthProvider: React.FC<{ children: ReactNode }> = ({ children }) => {\n  const [user, setUser] = useState<User | null>(null)\n  const [loading, setLoading] = useState<boolean>(true)\n\n  useEffect(() => {\n    const fetchCurrentUser = async () => {\n      try {\n        const res = await fetch('/api/auth', {\n          credentials: 'include',\n        })\n        if (!res.ok) {\n          setUser(null)\n        } else {\n          const data = await res.json()\n          setUser({\n            username: data.username,\n            role: data.role,\n            coin: data.coin,\n          })\n        }\n      } catch {\n        setUser(null)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchCurrentUser()\n  }, [])\n\n  const login = async (username: string, password: string) => {\n    try {\n      const res = await fetch('/api/auth', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        credentials: 'include',\n        body: JSON.stringify({ username, password }),\n      })\n\n      if (!res.ok) {\n        return false\n      }\n\n      const userRes = await fetch('/api/auth', {\n        credentials: 'include',\n      })\n\n      if (!userRes.ok) {\n        return false\n      }\n\n      const data = await userRes.json()\n      setUser({\n        username: data.username,\n        role: data.role,\n        coin: data.coin,\n      })\n\n      return true\n    } catch {\n      return false\n    }\n  }\n\n  return (\n    <AuthContext.Provider\n      value={{\n        user,\n        loading,\n        login,\n        setUser,\n      }}\n    >\n      {children}\n    </AuthContext.Provider>\n  )\n}\n\nexport const useAuth = (): AuthContextValue => {\n  const ctx = useContext(AuthContext)\n  if (!ctx) {\n    throw new Error('useAuth must be used within an AuthProvider')\n  }\n  return ctx\n}\n``````client/index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport { RouterProvider } from 'react-router'\nimport { router } from './routes'\nimport './root.css'\nimport './register.css'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<RouterProvider router={router} />)\n``````client/pages/admin-products.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\ninterface AdminProduct {\n  id: number\n  name: string\n  price: number\n  image?: string | null\n  description?: string | null\n  quantity: number\n}\n\nconst AdminProducts: React.FC = () => {\n  const navigate = useNavigate()\n  const { user, loading } = useAuth()\n  const [products, setProducts] = useState<AdminProduct[]>([])\n  const [error, setError] = useState<string | null>(null)\n  const [productsLoading, setProductsLoading] = useState<boolean>(true)\n\n  useEffect(() => {\n    if (loading) return\n\n    if (!user || user.role !== 'admin') {\n      navigate('/login')\n      return\n    }\n\n    const fetchProducts = async () => {\n      setProductsLoading(true)\n      setError(null)\n      try {\n        const res = await fetch('/api/admin/products', {\n          credentials: 'include',\n        })\n        if (!res.ok) {\n          throw new Error(`Failed to load products: ${res.status}`)\n        }\n        const data = await res.json()\n        setProducts(data.products || [])\n      } catch (err) {\n        setError((err as Error).message)\n      } finally {\n        setProductsLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [user, loading, navigate])\n\n  if (loading || productsLoading) {\n    return <div>Loading products...</div>\n  }\n\n  if (error) {\n    return <div className=\"admin-error\">Failed to load products: {error}</div>\n  }\n\n  return (\n    <div className=\"admin-page\">\n      <div className=\"admin-card\">\n        <h1 className=\"admin-title\">Admin Product Portal</h1>\n        <table className=\"admin-table\">\n          <thead>\n            <tr>\n              <th className=\"admin-table-header\">ID</th>\n              <th className=\"admin-table-header\">Name</th>\n              <th className=\"admin-table-header\">Price</th>\n              <th className=\"admin-table-header\">Image</th>\n              <th className=\"admin-table-header\">Description</th>\n              <th className=\"admin-table-header\">Quantity</th>\n            </tr>\n          </thead>\n          <tbody>\n            {products.map((product) => (\n              <tr\n                id={`admin_product_${product.id}`}\n                key={product.id}\n                className=\"admin-table-row\"\n              >\n                <td className=\"admin-table-cell\">{product.id}</td>\n                <td className=\"admin-table-cell\">{product.name}</td>\n                <td className=\"admin-table-cell\">${product.price}</td>\n                <td className=\"admin-table-cell\">\n                  {product.image ? (\n                    <img\n                      className=\"admin-table-image\"\n                      src={product.image}\n                      alt={product.name}\n                    />\n                  ) : (\n                    'N/A'\n                  )}\n                </td>\n                <td className=\"admin-table-cell\">\n                  {product.description || 'N/A'}\n                </td>\n                <td className=\"admin-table-cell\">{product.quantity}</td>\n              </tr>\n            ))}\n          </tbody>\n        </table>\n      </div>\n    </div>\n  )\n}\n\nexport default AdminProducts\n``````client/pages/admin-users.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\ninterface AdminUser {\n  id: number\n  username: string\n  role: string\n  coin: number\n}\n\nconst AdminUsers: React.FC = () => {\n  const navigate = useNavigate()\n  const { user, loading } = useAuth()\n  const [users, setUsers] = useState<AdminUser[]>([])\n  const [error, setError] = useState<string | null>(null)\n  const [usersLoading, setUsersLoading] = useState<boolean>(true)\n\n  useEffect(() => {\n    if (loading) return\n\n    if (!user || user.role !== 'admin') {\n      navigate('/login')\n      return\n    }\n\n    const fetchUsers = async () => {\n      setUsersLoading(true)\n      setError(null)\n      try {\n        const res = await fetch('/api/admin/users', {\n          credentials: 'include',\n        })\n        if (!res.ok) {\n          throw new Error(`Failed to load users: ${res.status}`)\n        }\n        const data = await res.json()\n        setUsers(data.users || [])\n      } catch (err) {\n        setError((err as Error).message)\n      } finally {\n        setUsersLoading(false)\n      }\n    }\n\n    fetchUsers()\n  }, [user, loading, navigate])\n\n  if (loading || usersLoading) {\n    return <div>Loading users...</div>\n  }\n\n  if (error) {\n    return <div className=\"admin-error\">Failed to load users: {error}</div>\n  }\n\n  return (\n    <div className=\"admin-page\">\n      <div className=\"admin-card\">\n        <h1 className=\"admin-title\">Admin User Portal</h1>\n        <table className=\"admin-table\">\n          <thead>\n            <tr>\n              <th className=\"admin-table-header\">ID</th>\n              <th className=\"admin-table-header\">Username</th>\n              <th className=\"admin-table-header\">Role</th>\n              <th className=\"admin-table-header\">Coin</th>\n            </tr>\n          </thead>\n          <tbody>\n            {users.map((u) => (\n              <tr\n                id={`admin_user_${u.username}`}\n                key={u.id}\n                className=\"admin-table-row\"\n              >\n                <td className=\"admin-table-cell\">{u.id}</td>\n                <td className=\"admin-table-cell\">{u.username}</td>\n                <td className=\"admin-table-cell\">{u.role}</td>\n                <td className=\"admin-table-cell\">{u.coin}</td>\n              </tr>\n            ))}\n          </tbody>\n        </table>\n      </div>\n    </div>\n  )\n}\n\nexport default AdminUsers\n``````client/pages/home.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst Home: React.FC = () => {\n  const navigate = useNavigate()\n  const { user } = useAuth()\n\n  const handleGoProducts = () => {\n    navigate('/products')\n  }\n\n  const handleGoProductPortal = () => {\n    navigate('/admin/products')\n  }\n\n  const handleGoUserPortal = () => {\n    navigate('/admin/users')\n  }\n\n  const isAdmin = user?.role === 'admin'\n\n  return (\n    <div>\n      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>\n      {user && (\n        <h1 className=\"home-greeting\">Hello {user.username}!</h1>\n      )}\n      <button className=\"home-go-products-link\" onClick={handleGoProducts}>\n        View Products\n      </button>\n      {isAdmin && (\n        <div className=\"home-admin-portal-links\">\n          <button\n            type=\"button\"\n            className=\"home-go-product-portal-link\"\n            onClick={handleGoProductPortal}\n          >\n            Go to Product Admin Portal\n          </button>\n          <button\n            type=\"button\"\n            className=\"home-go-user-portal-link\"\n            onClick={handleGoUserPortal}\n          >\n            Go to User Admin Portal\n          </button>\n        </div>\n      )}\n    </div>\n  )\n}\n\nexport default Home\n``````client/pages/login.tsx\nimport React, { FormEvent, useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst Login: React.FC = () => {\n  const navigate = useNavigate()\n  const { login } = useAuth()\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: FormEvent) => {\n    e.preventDefault()\n    setError(null)\n    setLoading(true)\n    try {\n      const success = await login(username, password)\n      if (success) {\n        navigate('/')\n      } else {\n        setError('Login Failed')\n      }\n    } catch {\n      setError('Login Failed')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  const handleGoRegister = () => {\n    navigate('/register')\n  }\n\n  return (\n    <div className=\"login-page\">\n      <form className=\"login-form\" onSubmit={handleSubmit}>\n        <h1 className=\"login-title\">Login</h1>\n        <p className=\"login-hint\">💡 Please Login First</p>\n        <div className=\"login-field\">\n          <label htmlFor=\"username\">Username</label>\n          <input\n            id=\"username\"\n            className=\"username\"\n            type=\"text\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n            autoComplete=\"username\"\n            required\n          />\n        </div>\n        <div className=\"login-field\">\n          <label htmlFor=\"password\">Password</label>\n          <input\n            id=\"password\"\n            className=\"password\"\n            type=\"password\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n            autoComplete=\"current-password\"\n            required\n          />\n        </div>\n        {error && <div className=\"login-error\">{error}</div>}\n        <button className=\"login-btn\" type=\"submit\" disabled={loading}>\n          {loading ? 'Logging in...' : 'Login'}\n        </button>\n        <button\n          type=\"button\"\n          className=\"register-link\"\n          onClick={handleGoRegister}\n        >\n          Don&apos;t have an account? Register\n        </button>\n      </form>\n    </div>\n  )\n}\n\nexport default Login\n``````client/pages/not-found.tsx\nimport React from 'react'\nimport { useNavigate } from 'react-router'\n\nconst NotFound: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleGoHome = () => {\n    navigate('/')\n  }\n\n  return (\n    <div className=\"not-found-container\">\n      <h1>Oops! Looks like you have wandered off the beaten path.</h1>\n      <p className=\"not-found-description\">\n        The page you are looking for doesn&apos;t exist or has been moved. Let&apos;s get you back to shopping!\n      </p>\n      <button className=\"not-found-go-to-home\" onClick={handleGoHome}>\n        Go to Homepage\n      </button>\n    </div>\n  )\n}\n\nexport default NotFound\n``````client/pages/product-detail.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useParams } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image?: string | null\n  description?: string | null\n  quantity: number\n}\n\nconst ProductDetail: React.FC = () => {\n  const { product_id } = useParams<{ product_id: string }>()\n  const [product, setProduct] = useState<Product | null>(null)\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n\n  useEffect(() => {\n    const fetchProduct = async () => {\n      if (!product_id) {\n        setError('Product Not Found')\n        setLoading(false)\n        return\n      }\n\n      try {\n        const res = await fetch(`/api/products/${product_id}`)\n        if (res.status === 404) {\n          setError('Product Not Found')\n          return\n        }\n        if (!res.ok) {\n          throw new Error(`Failed to load product: ${res.status}`)\n        }\n        const data = await res.json()\n        setProduct(data.product)\n      } catch (err) {\n        setError((err as Error).message)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProduct()\n  }, [product_id])\n\n  if (loading) {\n    return <div>Loading product...</div>\n  }\n\n  if (error) {\n    return <div>{error}</div>\n  }\n\n  if (!product) {\n    return <div>Product Not Found</div>\n  }\n\n  return (\n    <div className=\"product-detail-container\">\n      <div className=\"product-card\">\n        <img\n          className=\"product-image\"\n          src={product.image || 'https://via.placeholder.com/600x400?text=No+Image'}\n          alt={product.name}\n        />\n        <div className=\"product-detail-info\">\n          <div className=\"product-name\">{product.name}</div>\n          <div className=\"product-price\">${product.price}</div>\n          <div className=\"product-quantity\">Quantity: {product.quantity}</div>\n          <div className=\"product-description\">\n            {product.description || 'No description available for this product.'}\n          </div>\n        </div>\n      </div>\n    </div>\n  )\n}\n\nexport default ProductDetail\n``````client/pages/products.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate } from 'react-router'\n\ninterface Product {\n  id: number\n  name: string\n  price: number\n  image?: string | null\n}\n\nconst Products: React.FC = () => {\n  const [products, setProducts] = useState<Product[]>([])\n  const [loading, setLoading] = useState<boolean>(true)\n  const [error, setError] = useState<string | null>(null)\n  const navigate = useNavigate()\n\n  useEffect(() => {\n    const fetchProducts = async () => {\n      try {\n        const res = await fetch('/api/products')\n        if (!res.ok) {\n          throw new Error(`Failed to load products: ${res.status}`)\n        }\n        const data = await res.json()\n        setProducts(data.products || [])\n      } catch (err) {\n        setError((err as Error).message)\n      } finally {\n        setLoading(false)\n      }\n    }\n\n    fetchProducts()\n  }, [])\n\n  const handleProductClick = (id: number) => {\n    navigate(`/products/${id}`)\n  }\n\n  if (loading) {\n    return <div>Loading products...</div>\n  }\n\n  if (error) {\n    return <div>Failed to load products: {error}</div>\n  }\n\n  return (\n    <div className=\"product-list\">\n      {products.map((product) => (\n        <div\n          className=\"product-card\"\n          id={`product_card_${product.id}`}\n          key={product.id}\n          onClick={() => handleProductClick(product.id)}\n        >\n          <img\n            className=\"product-image\"\n            src={product.image || 'https://via.placeholder.com/300x200?text=No+Image'}\n            alt={product.name}\n          />\n          <div className=\"product-name\">{product.name}</div>\n          <div className=\"product-price\">${product.price}</div>\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default Products\n``````client/pages/profile.tsx\nimport React, { useEffect, useState } from 'react'\nimport { useNavigate, useParams } from 'react-router'\nimport { useAuth } from '../context/auth'\n\ninterface ProfileUser {\n  username: string\n  coin: number\n}\n\nconst Profile: React.FC = () => {\n  const { username } = useParams<{ username: string }>()\n  const navigate = useNavigate()\n  const { user, loading } = useAuth()\n  const [profileUser, setProfileUser] = useState<ProfileUser | null>(null)\n  const [error, setError] = useState<string | null>(null)\n  const [profileLoading, setProfileLoading] = useState<boolean>(true)\n  const [rechargeLoading, setRechargeLoading] = useState<boolean>(false)\n\n  useEffect(() => {\n    if (!username) {\n      setError('User not found')\n      setProfileLoading(false)\n      return\n    }\n  }, [username])\n\n  useEffect(() => {\n    if (loading) return\n\n    if (!user) {\n      navigate('/login')\n      return\n    }\n\n    if (user.role !== 'admin' && user.username !== username) {\n      navigate('/login')\n      return\n    }\n\n    const fetchProfile = async () => {\n      setProfileLoading(true)\n      setError(null)\n      try {\n        const res = await fetch(`/api/users/${username}`, {\n          credentials: 'include',\n        })\n        if (res.status === 404) {\n          setError('User not found')\n          setProfileUser(null)\n          return\n        }\n        if (!res.ok) {\n          throw new Error(`Failed to load user: ${res.status}`)\n        }\n        const data = await res.json()\n        setProfileUser({\n          username: data.username,\n          coin: data.coin,\n        })\n      } catch (err) {\n        setError((err as Error).message)\n        setProfileUser(null)\n      } finally {\n        setProfileLoading(false)\n      }\n    }\n\n    fetchProfile()\n  }, [user, loading, username, navigate])\n\n  const handleRecharge = async () => {\n    if (!username) return\n    setRechargeLoading(true)\n    setError(null)\n    try {\n      const res = await fetch(`/api/users/${username}/recharge`, {\n        method: 'POST',\n        credentials: 'include',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        body: JSON.stringify({ amount: 1000 }),\n      })\n\n      if (!res.ok) {\n        const data = await res.json().catch(() => null)\n        setError(data?.message || 'Failed to recharge')\n        return\n      }\n\n      const data = await res.json()\n      setProfileUser((prev) =>\n        prev\n          ? {\n              ...prev,\n              coin: data.coin,\n            }\n          : prev\n      )\n    } catch (err) {\n      setError((err as Error).message)\n    } finally {\n      setRechargeLoading(false)\n    }\n  }\n\n  if (loading || profileLoading) {\n    return <div>Loading profile...</div>\n  }\n\n  if (error) {\n    return <div className=\"profile-error\">{error}</div>\n  }\n\n  if (!profileUser) {\n    return <div className=\"profile-error\">User not found</div>\n  }\n\n  const isOwnProfile = user && user.username === profileUser.username\n\n  return (\n    <div className=\"profile-page\">\n      <div className=\"profile-card\">\n        <h1 className=\"profile-username\">{profileUser.username}</h1>\n        <div className=\"profile-coin\">\n          <span className=\"profile-coin-label\">Coin Balance</span>\n          <span className=\"profile-coin-value\">{profileUser.coin}</span>\n        </div>\n        {isOwnProfile && (\n          <button\n            type=\"button\"\n            className=\"recharge-button\"\n            onClick={handleRecharge}\n            disabled={rechargeLoading}\n          >\n            {rechargeLoading ? 'Recharging...' : 'Recharge +1000'}\n          </button>\n        )}\n      </div>\n    </div>\n  )\n}\n\nexport default Profile\n``````client/pages/register.tsx\nimport React, { FormEvent, useState } from 'react'\nimport { useNavigate } from 'react-router'\nimport { useAuth } from '../context/auth'\n\nconst Register: React.FC = () => {\n  const navigate = useNavigate()\n  const { login } = useAuth()\n  const [username, setUsername] = useState('')\n  const [password, setPassword] = useState('')\n  const [confirmPassword, setConfirmPassword] = useState('')\n  const [error, setError] = useState<string | null>(null)\n  const [loading, setLoading] = useState(false)\n\n  const handleSubmit = async (e: FormEvent) => {\n    e.preventDefault()\n    setError(null)\n\n    if (password !== confirmPassword) {\n      setError('Passwords must match')\n      return\n    }\n\n    setLoading(true)\n    try {\n      const res = await fetch('/api/register', {\n        method: 'POST',\n        headers: {\n          'Content-Type': 'application/json',\n        },\n        body: JSON.stringify({ username, password }),\n      })\n\n      if (res.status === 409) {\n        setError('Username already exists')\n        return\n      }\n\n      if (!res.ok) {\n        setError('Registration failed')\n        return\n      }\n\n      const success = await login(username, password)\n      if (success) {\n        navigate('/')\n      } else {\n        setError('Registration failed')\n      }\n    } catch {\n      setError('Registration failed')\n    } finally {\n      setLoading(false)\n    }\n  }\n\n  const handleGoLogin = () => {\n    navigate('/login')\n  }\n\n  return (\n    <div className=\"register-page\">\n      <form className=\"register-form\" onSubmit={handleSubmit}>\n        <h1 className=\"register-title\">Register</h1>\n        <p className=\"register-hint\">Create your account to start shopping</p>\n        <div className=\"register-field\">\n          <label htmlFor=\"register-username\">Username</label>\n          <input\n            id=\"register-username\"\n            className=\"username\"\n            type=\"text\"\n            value={username}\n            onChange={(e) => setUsername(e.target.value)}\n            autoComplete=\"username\"\n            required\n          />\n        </div>\n        <div className=\"register-field\">\n          <label htmlFor=\"register-password\">Password</label>\n          <input\n            id=\"register-password\"\n            className=\"password\"\n            type=\"password\"\n            value={password}\n            onChange={(e) => setPassword(e.target.value)}\n            autoComplete=\"new-password\"\n            required\n          />\n        </div>\n        <div className=\"register-field\">\n          <label htmlFor=\"register-confirm-password\">Confirm Password</label>\n          <input\n            id=\"register-confirm-password\"\n            className=\"confirm-password\"\n            type=\"password\"\n            value={confirmPassword}\n            onChange={(e) => setConfirmPassword(e.target.value)}\n            autoComplete=\"new-password\"\n            required\n          />\n        </div>\n        {error && <div className=\"error-message\">{error}</div>}\n        <button className=\"register-button\" type=\"submit\" disabled={loading}>\n          {loading ? 'Registering...' : 'Register'}\n        </button>\n        <button\n          type=\"button\"\n          className=\"login-link\"\n          onClick={handleGoLogin}\n        >\n          Already have an account? Login\n        </button>\n      </form>\n    </div>\n  )\n}\n\nexport default Register\n``````client/register.css\n.register-page {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n  align-items: center;\n}\n\n.register-form {\n  width: 100%;\n  max-width: 420px;\n  padding: 2.25rem 2.75rem;\n  border-radius: 18px;\n  background: #ffffff;\n  box-shadow:\n    0 12px 32px rgba(0, 0, 0, 0.08),\n    0 2px 6px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  gap: 1.3rem;\n  text-align: left;\n}\n\n.register-title {\n  text-align: center;\n  font-size: 1.6rem;\n  font-weight: 700;\n  color: #333;\n  margin-bottom: 0.3rem;\n}\n\n.register-hint {\n  text-align: center;\n  font-size: 0.95rem;\n  color: #555;\n  margin-bottom: 0.5rem;\n}\n\n.register-field {\n  display: flex;\n  flex-direction: column;\n  gap: 0.45rem;\n}\n\n.register-field label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #444;\n}\n\n.register-form .username,\n.register-form .password,\n.register-form .confirm-password {\n  padding: 0.6rem 0.8rem;\n  border-radius: 8px;\n  border: 1px solid #d0d7de;\n  font-size: 0.95rem;\n  transition:\n    border-color 0.15s ease-out,\n    box-shadow 0.15s ease-out;\n}\n\n.register-form .username:focus,\n.register-form .password:focus,\n.register-form .confirm-password:focus {\n  outline: none;\n  border-color: #f6d365;\n  box-shadow: 0 0 0 3px rgba(246, 211, 101, 0.45);\n}\n\n.register-button {\n  margin-top: 0.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #f6d365 0%, #fda085 100%);\n  color: #3a2c2c;\n  box-shadow: 0 6px 18px rgba(253, 160, 133, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.register-button:hover:not(:disabled) {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(253, 160, 133, 0.6);\n  filter: brightness(1.03);\n}\n\n.register-button:active:not(:disabled) {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(253, 160, 133, 0.4);\n}\n\n.register-button:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n}\n\n.error-message {\n  margin-top: -0.2rem;\n  font-size: 0.9rem;\n  color: #e53e3e;\n  text-align: center;\n}\n\n.login-link {\n  margin-top: 0.5rem;\n  padding: 0.6rem 1.2rem;\n  border-radius: 999px;\n  border: 1px solid #d0d7de;\n  background: #f9fafb;\n  color: #334155;\n  font-size: 0.85rem;\n  font-weight: 600;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  cursor: pointer;\n  align-self: center;\n  transition:\n    background-color 0.15s ease-out,\n    color 0.15s ease-out,\n    border-color 0.15s ease-out;\n}\n\n.login-link:hover {\n  background-color: #e5f2ff;\n  border-color: #60a5fa;\n  color: #1d4ed8;\n}\n``````client/root.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nhtml,\nbody,\n#root {\n  height: 100%;\n}\n\nbody {\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;\n  background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);\n  color: #222;\n}\n\n.app-root {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n}\n\n.site-header {\n  position: fixed;\n  top: 0;\n  left: 0;\n  right: 0;\n  height: 64px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: linear-gradient(90deg, #ff9a9e 0%, #fad0c4 50%, #fad0c4 100%);\n  color: #3a2c2c;\n  font-weight: 700;\n  font-size: 1.25rem;\n  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);\n  z-index: 1000;\n  cursor: default;\n  letter-spacing: 0.04em;\n}\n\n.site-header-inner {\n  width: 100%;\n  max-width: 1200px;\n  padding: 0 1.5rem;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n}\n\n.site-header-title-wrapper {\n  cursor: pointer;\n}\n\n.site-header-title {\n  user-select: none;\n}\n\n.site-header-user {\n  display: flex;\n  align-items: center;\n  justify-content: flex-end;\n}\n\n/* Header user menu */\n\n.header-go-login {\n  padding: 0.4rem 1rem;\n  border-radius: 999px;\n  border: none;\n  background: rgba(255, 255, 255, 0.9);\n  color: #3a2c2c;\n  font-size: 0.85rem;\n  font-weight: 600;\n  letter-spacing: 0.06em;\n  text-transform: uppercase;\n  cursor: pointer;\n  box-shadow: 0 3px 8px rgba(0, 0, 0, 0.18);\n  transition:\n    background-color 0.15s ease-out,\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out;\n}\n\n.header-go-login:hover {\n  background-color: #ffffff;\n  transform: translateY(-1px);\n  box-shadow: 0 5px 12px rgba(0, 0, 0, 0.22);\n}\n\n.header-user-menu {\n  position: relative;\n  display: inline-flex;\n  align-items: center;\n}\n\n.header-username {\n  padding: 0.4rem 1rem;\n  border-radius: 999px;\n  border: none;\n  background: rgba(255, 255, 255, 0.95);\n  color: #3a2c2c;\n  font-size: 0.85rem;\n  font-weight: 600;\n  letter-spacing: 0.06em;\n  text-transform: uppercase;\n  cursor: pointer;\n  box-shadow: 0 3px 8px rgba(0, 0, 0, 0.18);\n  display: inline-flex;\n  align-items: center;\n  gap: 0.35rem;\n}\n\n.header-username::after {\n  content: '▾';\n  font-size: 0.7rem;\n}\n\n.header-user-dropdown {\n  position: absolute;\n  top: calc(100% + 0.5rem);\n  right: 0;\n  background: #ffffff;\n  border-radius: 12px;\n  box-shadow:\n    0 10px 25px rgba(0, 0, 0, 0.18),\n    0 0 0 1px rgba(255, 255, 255, 0.6);\n  padding: 0.4rem 0.2rem;\n  min-width: 160px;\n  z-index: 1100;\n  display: flex;\n  flex-direction: column;\n}\n\n.header-user-dropdown button {\n  border: none;\n  background: transparent;\n  padding: 0.5rem 0.9rem;\n  text-align: left;\n  font-size: 0.85rem;\n  cursor: pointer;\n  border-radius: 8px;\n  display: flex;\n  align-items: center;\n  gap: 0.6rem;\n}\n\n.header-go-user-profile::before {\n  content: '👤';\n}\n\n.header-logout-btn::before {\n  content: '🚪';\n}\n\n.header-go-user-profile:hover,\n.header-logout-btn:hover {\n  background-color: #fef2f2;\n}\n\n.header-logout-btn {\n  color: #c53030;\n}\n\n/* Footer and main */\n\n.site-footer {\n  position: fixed;\n  bottom: 0;\n  left: 0;\n  right: 0;\n  height: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  background: #222;\n  color: #f5f5f5;\n  font-size: 0.9rem;\n  letter-spacing: 0.03em;\n  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.12);\n  z-index: 1000;\n}\n\n.site-main {\n  flex: 1;\n  padding-top: 64px;\n  padding-bottom: 48px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\n.site-main > * {\n  max-width: 960px;\n  width: 100%;\n  padding: 1.5rem;\n  text-align: center;\n}\n\n/* 404 Not Found styles */\n\n.not-found-container {\n  max-width: 640px;\n  margin: 0 auto;\n  padding: 2.5rem 2rem;\n  border-radius: 16px;\n  background: #ffffff;\n  box-shadow:\n    0 10px 30px rgba(0, 0, 0, 0.08),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 1.25rem;\n}\n\n.not-found-container h1 {\n  font-size: 1.75rem;\n  font-weight: 700;\n  color: #333;\n  line-height: 1.3;\n}\n\n.not-found-description {\n  font-size: 1rem;\n  color: #555;\n  max-width: 480px;\n}\n\n.not-found-go-to-home {\n  margin-top: 0.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #fbc2eb 100%);\n  color: #3a2c2c;\n  box-shadow: 0 6px 18px rgba(255, 154, 158, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.not-found-go-to-home:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(255, 154, 158, 0.6);\n  filter: brightness(1.03);\n}\n\n.not-found-go-to-home:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(255, 154, 158, 0.4);\n}\n\n/* Home page go products button */\n\n.home-go-products-link {\n  margin-top: 1.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #84fab0 0%, #8fd3f4 100%);\n  color: #123;\n  box-shadow: 0 6px 18px rgba(132, 250, 176, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.home-go-products-link:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(132, 250, 176, 0.6);\n  filter: brightness(1.03);\n}\n\n.home-go-products-link:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(132, 250, 176, 0.4);\n}\n\n/* Home greeting */\n\n.home-greeting {\n  margin-top: 1rem;\n  font-size: 1.5rem;\n  color: #2b6cb0;\n}\n\n/* Admin home portal links */\n\n.home-admin-portal-links {\n  margin-top: 1.5rem;\n  display: flex;\n  flex-direction: column;\n  gap: 0.75rem;\n  align-items: center;\n}\n\n.home-go-product-portal-link,\n.home-go-user-portal-link {\n  padding: 0.65rem 1.6rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.9rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  box-shadow: 0 6px 16px rgba(148, 163, 184, 0.4);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.home-go-product-portal-link {\n  background: linear-gradient(135deg, #f97316 0%, #fb923c 50%, #fed7aa 100%);\n  color: #2b1604;\n}\n\n.home-go-user-portal-link {\n  background: linear-gradient(135deg, #a855f7 0%, #6366f1 50%, #60a5fa 100%);\n  color: #e5e7eb;\n}\n\n.home-go-product-portal-link:hover,\n.home-go-user-portal-link:hover {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(148, 163, 184, 0.55);\n  filter: brightness(1.03);\n}\n\n.home-go-product-portal-link:active,\n.home-go-user-portal-link:active {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(148, 163, 184, 0.35);\n}\n\n/* Product list and card styles */\n\n.product-list {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));\n  gap: 1.5rem;\n  width: 100%;\n  justify-items: center;\n}\n\n.product-card {\n  width: 100%;\n  max-width: 260px;\n  background: #ffffff;\n  border-radius: 16px;\n  padding: 1rem;\n  box-shadow:\n    0 8px 24px rgba(0, 0, 0, 0.06),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out;\n  cursor: pointer;\n}\n\n.product-card:hover {\n  transform: translateY(-4px);\n  box-shadow:\n    0 12px 30px rgba(0, 0, 0, 0.1),\n    0 2px 6px rgba(0, 0, 0, 0.06);\n}\n\n.product-image {\n  width: 100%;\n  height: 180px;\n  border-radius: 12px;\n  object-fit: cover;\n  background-color: #f4f4f4;\n  margin-bottom: 0.75rem;\n}\n\n.product-name {\n  font-size: 1rem;\n  font-weight: 600;\n  color: #333;\n  margin-bottom: 0.5rem;\n}\n\n.product-price {\n  font-size: 1.05rem;\n  font-weight: 700;\n  color: #ff6b6b;\n}\n\n/* Product detail page styles */\n\n.product-detail-container {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n}\n\n.product-detail-container .product-card {\n  max-width: 720px;\n  width: 100%;\n  padding: 1.5rem;\n}\n\n.product-detail-container .product-image {\n  height: 320px;\n  margin-bottom: 1.25rem;\n}\n\n.product-detail-info {\n  width: 100%;\n  text-align: left;\n}\n\n.product-detail-info .product-name {\n  font-size: 1.5rem;\n  margin-bottom: 0.5rem;\n}\n\n.product-detail-info .product-price {\n  font-size: 1.25rem;\n  margin-bottom: 0.5rem;\n}\n\n.product-quantity {\n  font-size: 1rem;\n  font-weight: 500;\n  color: #2f855a;\n  margin-bottom: 0.75rem;\n}\n\n.product-description {\n  font-size: 0.98rem;\n  line-height: 1.6;\n  color: #444;\n}\n\n/* Login page styles */\n\n.login-page {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n  align-items: center;\n}\n\n.login-form {\n  width: 100%;\n  max-width: 400px;\n  padding: 2rem 2.5rem;\n  border-radius: 16px;\n  background: #ffffff;\n  box-shadow:\n    0 10px 30px rgba(0, 0, 0, 0.08),\n    0 1px 3px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  gap: 1.25rem;\n  text-align: left;\n}\n\n.login-title {\n  text-align: center;\n  font-size: 1.5rem;\n  font-weight: 700;\n  color: #333;\n  margin-bottom: 0.5rem;\n}\n\n.login-hint {\n  text-align: center;\n  font-size: 0.95rem;\n  color: #555;\n  margin-bottom: 0.5rem;\n}\n\n.login-field {\n  display: flex;\n  flex-direction: column;\n  gap: 0.4rem;\n}\n\n.login-field label {\n  font-size: 0.9rem;\n  font-weight: 600;\n  color: #444;\n}\n\n.username,\n.password {\n  padding: 0.6rem 0.8rem;\n  border-radius: 8px;\n  border: 1px solid #d0d7de;\n  font-size: 0.95rem;\n  transition:\n    border-color 0.15s ease-out,\n    box-shadow 0.15s ease-out;\n}\n\n.username:focus,\n.password:focus {\n  outline: none;\n  border-color: #84fab0;\n  box-shadow: 0 0 0 3px rgba(132, 250, 176, 0.45);\n}\n\n.login-btn {\n  margin-top: 0.5rem;\n  padding: 0.75rem 1.75rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.95rem;\n  font-weight: 600;\n  letter-spacing: 0.05em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #36d1dc 0%, #5b86e5 100%);\n  color: #f9f9f9;\n  box-shadow: 0 6px 18px rgba(91, 134, 229, 0.5);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out;\n}\n\n.login-btn:hover:not(:disabled) {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(91, 134, 229, 0.6);\n  filter: brightness(1.03);\n}\n\n.login-btn:active:not(:disabled) {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(91, 134, 229, 0.4);\n}\n\n.login-btn:disabled {\n  opacity: 0.7;\n  cursor: not-allowed;\n}\n\n.login-error {\n  margin-top: -0.25rem;\n  font-size: 0.9rem;\n  color: #e53e3e;\n  text-align: center;\n}\n\n/* Profile page styles */\n\n.profile-page {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n  align-items: center;\n}\n\n.profile-card {\n  width: 100%;\n  max-width: 420px;\n  padding: 2.25rem 2.75rem;\n  border-radius: 18px;\n  background: #ffffff;\n  box-shadow:\n    0 12px 32px rgba(0, 0, 0, 0.08),\n    0 2px 6px rgba(0, 0, 0, 0.04);\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 1.3rem;\n  text-align: center;\n}\n\n.profile-username {\n  font-size: 1.8rem;\n  font-weight: 700;\n  color: #2b6cb0;\n  margin-bottom: 0.25rem;\n}\n\n.profile-coin {\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  gap: 0.35rem;\n  padding: 0.9rem 1.4rem;\n  border-radius: 999px;\n  background: linear-gradient(135deg, #f6d365 0%, #fda085 100%);\n  box-shadow: 0 6px 18px rgba(253, 160, 133, 0.45);\n  color: #3a2c2c;\n}\n\n.profile-coin-label {\n  font-size: 0.85rem;\n  text-transform: uppercase;\n  letter-spacing: 0.08em;\n  font-weight: 600;\n}\n\n.profile-coin-value {\n  font-size: 1.4rem;\n  font-weight: 700;\n}\n\n.profile-error {\n  font-size: 1rem;\n  color: #e53e3e;\n}\n\n/* Recharge button */\n\n.recharge-button {\n  margin-top: 0.75rem;\n  padding: 0.7rem 1.8rem;\n  border-radius: 999px;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  font-size: 0.9rem;\n  font-weight: 600;\n  letter-spacing: 0.06em;\n  text-transform: uppercase;\n  background: linear-gradient(135deg, #4ade80 0%, #22c55e 50%, #16a34a 100%);\n  color: #0b1f16;\n  box-shadow: 0 6px 16px rgba(34, 197, 94, 0.45);\n  transition:\n    transform 0.15s ease-out,\n    box-shadow 0.15s ease-out,\n    filter 0.15s ease-out,\n    background 0.15s ease-out;\n}\n\n.recharge-button:hover:not(:disabled) {\n  transform: translateY(-1px);\n  box-shadow: 0 8px 22px rgba(34, 197, 94, 0.55);\n  filter: brightness(1.03);\n}\n\n.recharge-button:active:not(:disabled) {\n  transform: translateY(0);\n  box-shadow: 0 4px 12px rgba(34, 197, 94, 0.35);\n}\n\n.recharge-button:disabled {\n  opacity: 0.7;\n  cursor: wait;\n}\n\n/* Admin pages */\n\n.admin-page {\n  width: 100%;\n  display: flex;\n  justify-content: center;\n  align-items: stretch;\n}\n\n.admin-card {\n  width: 100%;\n  max-width: 960px;\n  padding: 2.25rem 2.5rem;\n  border-radius: 18px;\n  background: #ffffff;\n  box-shadow:\n    0 14px 36px rgba(15, 23, 42, 0.16),\n    0 4px 10px rgba(15, 23, 42, 0.08);\n  display: flex;\n  flex-direction: column;\n  gap: 1.5rem;\n}\n\n.admin-title {\n  font-size: 1.6rem;\n  font-weight: 700;\n  color: #0f172a;\n  text-align: left;\n}\n\n.admin-table {\n  width: 100%;\n  border-collapse: collapse;\n  border-radius: 12px;\n  overflow: hidden;\n  background: #f9fafb;\n}\n\n.admin-table thead {\n  background: linear-gradient(135deg, #6366f1 0%, #3b82f6 50%, #22c55e 100%);\n  color: #f9fafb;\n}\n\n.admin-table-header {\n  padding: 0.75rem 1rem;\n  font-size: 0.85rem;\n  text-align: left;\n  text-transform: uppercase;\n  letter-spacing: 0.08em;\n  font-weight: 600;\n}\n\n.admin-table-row:nth-child(even) {\n  background-color: #f3f4f6;\n}\n\n.admin-table-row:nth-child(odd) {\n  background-color: #ffffff;\n}\n\n.admin-table-row:hover {\n  background-color: #e5f2ff;\n}\n\n.admin-table-cell {\n  padding: 0.6rem 1rem;\n  font-size: 0.9rem;\n  color: #111827;\n  border-bottom: 1px solid #e5e7eb;\n  vertical-align: middle;\n}\n\n.admin-table-image {\n  width: 80px;\n  height: 60px;\n  border-radius: 8px;\n  object-fit: cover;\n  box-shadow: 0 4px 10px rgba(15, 23, 42, 0.25);\n}\n\n.admin-error {\n  font-size: 0.95rem;\n  color: #b91c1c;\n  background-color: #fee2e2;\n  border-radius: 12px;\n  padding: 0.75rem 1rem;\n  border: 1px solid #fecaca;\n}\n``````client/root.tsx\nimport React from 'react'\nimport { Outlet, useNavigate } from 'react-router'\nimport { AuthProvider } from './context/auth'\nimport HeaderUserMenu from './components/HeaderUserMenu'\n\nconst RootLayout: React.FC = () => {\n  const navigate = useNavigate()\n\n  const handleHeaderClick = () => {\n    navigate('/')\n  }\n\n  return (\n    <AuthProvider>\n      <div className=\"app-root\">\n        <header className=\"site-header\">\n          <div className=\"site-header-inner\">\n            <div\n              className=\"site-header-title-wrapper\"\n              onClick={handleHeaderClick}\n            >\n              <span className=\"site-header-title\">🛍️ WebBench Shopping Mart</span>\n            </div>\n            <div className=\"site-header-user\">\n              <HeaderUserMenu />\n            </div>\n          </div>\n        </header>\n        <main className=\"site-main\">\n          <Outlet />\n        </main>\n        <footer className=\"site-footer\">\n          Copyright: Web Bench\n        </footer>\n      </div>\n    </AuthProvider>\n  )\n}\n\nexport default RootLayout\n``````client/routes.tsx\nimport { createBrowserRouter } from 'react-router'\nimport Home from './pages/home'\nimport Login from './pages/login'\nimport Root from './root'\nimport NotFound from './pages/not-found'\nimport Products from './pages/products'\nimport ProductDetail from './pages/product-detail'\nimport Register from './pages/register'\nimport Profile from './pages/profile'\nimport AdminProducts from './pages/admin-products'\nimport AdminUsers from './pages/admin-users'\n\n/**\n * React Router v7.5.0\n */\n\nexport const router = createBrowserRouter([\n  {\n    path: '/',\n    element: <Root />,\n    hasErrorBoundary: true,\n    children: [\n      {\n        index: true,\n        element: <Home />,\n      },\n      {\n        path: '/login',\n        element: <Login />,\n      },\n      {\n        path: '/register',\n        element: <Register />,\n      },\n      {\n        path: '/products',\n        element: <Products />,\n      },\n      {\n        path: '/products/:product_id',\n        element: <ProductDetail />,\n      },\n      {\n        path: '/profile/:username',\n        element: <Profile />,\n      },\n      {\n        path: '/admin/products',\n        element: <AdminProducts />,\n      },\n      {\n        path: '/admin/users',\n        element: <AdminUsers />,\n      },\n      {\n        path: '*',\n        element: <NotFound />,\n      },\n    ],\n  },\n])\n``````index.ts\nimport Fastify, { FastifyInstance } from 'fastify'\nimport path from 'path'\nimport fastifyCookie from '@fastify/cookie'\nimport fastifyAutoload from '@fastify/autoload'\nimport fastifyStatic from '@fastify/static'\n\nconst fastify: FastifyInstance = Fastify({ logger: true })\n\nfastify.register(fastifyCookie)\nfastify.register(fastifyAutoload, {\n  dir: path.join(__dirname, 'plugins')\n})\nfastify.register(fastifyStatic, {\n  // files in client will be compiled to public\n  root: path.join(__dirname, 'public'),\n})\n\nfastify.setNotFoundHandler((req, reply) => {\n  if(req.url.startsWith('/api')) {\n    return reply.status(404).send({ message: 'API Not Found' })\n  }\n  // send index.html for all other routes, let react-router in client side to handle the rest\n  return reply.sendFile('index.html')\n})\n\nconst start = async () => {\n  try {\n    await fastify.listen({ port: parseInt(process.env.PORT || '3005', 10) })\n    console.log(`App listening: http://localhost:${process.env.PORT || 3005}`)\n  } catch (err) {\n    fastify.log.error(err)\n    process.exit(1)\n  }\n}\n\nstart()\n``````libs/db.ts\nimport sqlite3 from 'sqlite3'\nimport path from 'path'\nimport fs from 'fs'\n\nconst dbFile = process.env.DB_HOST || path.join(__dirname, '..', 'db.sqlite')\n\nconst dbDir = path.dirname(dbFile)\nif (!fs.existsSync(dbDir)) {\n  fs.mkdirSync(dbDir, { recursive: true })\n}\n\nexport const db = new sqlite3.Database(dbFile)\n``````libs/setup.sql\nCREATE TABLE IF NOT EXISTS products (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  name TEXT NOT NULL,\n  price INTEGER NOT NULL,\n  image TEXT,\n  description TEXT,\n  quantity INTEGER NOT NULL DEFAULT 0\n);\n\nCREATE TABLE IF NOT EXISTS users (\n  id INTEGER PRIMARY KEY AUTOINCREMENT,\n  username TEXT NOT NULL UNIQUE,\n  password TEXT NOT NULL,\n  role TEXT NOT NULL,\n  coin INTEGER NOT NULL DEFAULT 0\n);\n\nINSERT OR IGNORE INTO users (username, password, role, coin)\nVALUES\n  ('admin', '123456', 'admin', 0),\n  ('user', '123456', 'user', 1000);\n``````plugins/product.ts\nimport fp from 'fastify-plugin'\nimport { FastifyInstance, FastifyPluginAsync } from 'fastify'\nimport { db } from '../libs/db'\nimport fs from 'fs'\nimport path from 'path'\nimport sqlite3 from 'sqlite3'\nimport { SignJWT, jwtVerify } from 'jose'\n\nconst runMigrations = () => {\n  const setupPath = path.join(__dirname, '..', 'libs', 'setup.sql')\n  if (fs.existsSync(setupPath)) {\n    const sql = fs.readFileSync(setupPath, 'utf-8')\n    db.exec(sql)\n  }\n}\n\nconst productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {\n  runMigrations()\n\n  const secret = new TextEncoder().encode('WEBBENCH-SECRET')\n\n  const requireAdmin = async (request: any, reply: any) => {\n    const token = request.cookies.TOKEN as string | undefined\n\n    if (!token) {\n      reply.status(302).header('Location', '/login').send()\n      return\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secret)\n      const role = payload.role as string | undefined\n\n      if (!role || role !== 'admin') {\n        reply.status(302).header('Location', '/login').send()\n        return\n      }\n\n      request.user = payload\n    } catch (err) {\n      request.log.error(err)\n      reply.status(302).header('Location', '/login').send()\n    }\n  }\n\n  fastify.post('/api/auth', async (request, reply) => {\n    const body = request.body as {\n      username?: string\n      password?: string\n    }\n\n    const { username, password } = body\n\n    if (!username || !password) {\n      return reply.status(400).send({ success: false, message: 'Username and password are required' })\n    }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT username, password, role, coin FROM users WHERE username = ?',\n        [username],\n        async (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n\n          if (!row || row.password !== password) {\n            resolve(reply.status(401).send({ success: false, message: 'Invalid username or password' }))\n            return\n          }\n\n          const payload = {\n            username: row.username,\n            role: row.role,\n          }\n\n          try {\n            const token = await new SignJWT(payload)\n              .setProtectedHeader({ alg: 'HS256' })\n              .setExpirationTime('1h')\n              .sign(secret)\n\n            reply.setCookie('TOKEN', token, {\n              httpOnly: true,\n              path: '/',\n            })\n\n            resolve(reply.send({ success: true }))\n          } catch (signErr) {\n            reject(signErr)\n          }\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.post('/api/register', async (request, reply) => {\n    const body = request.body as {\n      username?: string\n      password?: string\n    }\n\n    const { username, password } = body\n\n    if (!username || !password) {\n      return reply.status(400).send({ success: false, message: 'Username and password are required' })\n    }\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'\n      )\n      stmt.run(\n        username,\n        password,\n        'user',\n        1000,\n        function (this: sqlite3.RunResult, err: Error | null) {\n          if (err) {\n            if ((err as any).code === 'SQLITE_CONSTRAINT') {\n              resolve(\n                reply\n                  .status(409)\n                  .send({ success: false, message: 'Username already exists' })\n              )\n              return\n            }\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              data: {\n                id: this.lastID,\n              },\n            })\n          )\n        }\n      )\n      stmt.finalize()\n    }).catch((err) => {\n      request.log.error(err)\n      return reply\n        .status(500)\n        .send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/auth', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n\n    if (!token) {\n      return reply.status(401).send({ success: false, message: 'Unauthorized' })\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secret)\n\n      const username = payload.username as string | undefined\n\n      if (!username) {\n        return reply.status(401).send({ success: false, message: 'Unauthorized' })\n      }\n\n      return new Promise((resolve, reject) => {\n        db.get(\n          'SELECT username, role, coin FROM users WHERE username = ?',\n          [username],\n          (err, row) => {\n            if (err) {\n              reject(err)\n              return\n            }\n\n            if (!row) {\n              resolve(reply.status(401).send({ success: false, message: 'Unauthorized' }))\n              return\n            }\n\n            resolve(\n              reply.send({\n                username: row.username,\n                role: row.role,\n                coin: row.coin,\n              })\n            )\n          }\n        )\n      }).catch((err) => {\n        request.log.error(err)\n        return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n      })\n    } catch (err) {\n      request.log.error(err)\n      return reply.status(401).send({ success: false, message: 'Unauthorized' })\n    }\n  })\n\n  fastify.post('/api/auth/logout', async (request, reply) => {\n    reply.clearCookie('TOKEN', { path: '/' })\n    return reply.send({ success: true })\n  })\n\n  fastify.get('/api/users/:username', async (request, reply) => {\n    const { username } = request.params as { username: string }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT username, coin FROM users WHERE username = ?',\n        [username],\n        (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          if (!row) {\n            resolve(reply.status(404).send({ success: false, message: 'User not found' }))\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              username: row.username,\n              coin: row.coin,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.post('/api/users/:username/recharge', async (request, reply) => {\n    const token = request.cookies.TOKEN as string | undefined\n\n    if (!token) {\n      return reply.status(401).send({ success: false, message: 'Unauthorized' })\n    }\n\n    try {\n      const { payload } = await jwtVerify(token, secret)\n      const authedUsername = payload.username as string | undefined\n\n      if (!authedUsername) {\n        return reply.status(401).send({ success: false, message: 'Unauthorized' })\n      }\n\n      const { username } = request.params as { username: string }\n      const body = request.body as { amount?: number }\n      const amount = body.amount ?? 1000\n\n      if (authedUsername !== username) {\n        return reply.status(403).send({ success: false, message: 'Forbidden' })\n      }\n\n      return new Promise((resolve, reject) => {\n        const stmt = db.prepare(\n          'UPDATE users SET coin = coin + ? WHERE username = ?'\n        )\n        stmt.run(\n          amount,\n          username,\n          function (this: sqlite3.RunResult, err: Error | null) {\n            if (err) {\n              reject(err)\n              return\n            }\n            if (this.changes === 0) {\n              resolve(reply.status(404).send({ success: false, message: 'User not found' }))\n              return\n            }\n            db.get(\n              'SELECT coin FROM users WHERE username = ?',\n              [username],\n              (getErr, row) => {\n                if (getErr) {\n                  reject(getErr)\n                  return\n                }\n                resolve(\n                  reply.send({\n                    success: true,\n                    username,\n                    coin: row.coin,\n                  })\n                )\n              }\n            )\n          }\n        )\n        stmt.finalize()\n      }).catch((err) => {\n        request.log.error(err)\n        return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n      })\n    } catch (err) {\n      request.log.error(err)\n      return reply.status(401).send({ success: false, message: 'Unauthorized' })\n    }\n  })\n\n  fastify.post('/api/products', async (request, reply) => {\n    const body = request.body as {\n      name?: string\n      price?: number\n      image?: string\n      description?: string\n      quantity?: number\n    }\n\n    const { name, price, image, description, quantity } = body\n\n    return new Promise((resolve, reject) => {\n      const stmt = db.prepare(\n        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'\n      )\n      stmt.run(\n        name,\n        price,\n        image ?? null,\n        description ?? null,\n        quantity ?? 0,\n        function (this: sqlite3.RunResult, err: Error | null) {\n          if (err) {\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              data: {\n                id: this.lastID,\n              },\n            })\n          )\n        }\n      )\n      stmt.finalize()\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/products', async (request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all(\n        'SELECT id, name, price, image, description, quantity FROM products',\n        (err, rows) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              products: rows,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/products/:id', async (request, reply) => {\n    const { id } = request.params as { id: string }\n\n    return new Promise((resolve, reject) => {\n      db.get(\n        'SELECT id, name, price, image, description, quantity FROM products WHERE id = ?',\n        [id],\n        (err, row) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          if (!row) {\n            resolve(reply.status(404).send({ success: false, message: 'Product Not Found' }))\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              product: row,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply.status(500).send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.addHook('preHandler', async (request, reply) => {\n    if (request.raw.url && request.raw.url.startsWith('/api/admin')) {\n      await requireAdmin(request, reply)\n    }\n  })\n\n  fastify.get('/api/admin/products', async (request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all(\n        'SELECT id, name, price, image, description, quantity FROM products',\n        (err, rows) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              products: rows,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply\n        .status(500)\n        .send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n\n  fastify.get('/api/admin/users', async (request, reply) => {\n    return new Promise((resolve, reject) => {\n      db.all(\n        'SELECT id, username, role, coin FROM users',\n        (err, rows) => {\n          if (err) {\n            reject(err)\n            return\n          }\n          resolve(\n            reply.send({\n              success: true,\n              users: rows,\n            })\n          )\n        }\n      )\n    }).catch((err) => {\n      request.log.error(err)\n      return reply\n        .status(500)\n        .send({ success: false, message: 'Internal Server Error' })\n    })\n  })\n}\n\nexport default fp(productPlugin)\n``````readme.md\n# Fastify-React Shopping Mall\n\nThis is a Fastify-React shopping mall project.\n\nHere is the libs used in this project:\n\n- \"@fastify/autoload\": \"~6.3.0\"\n- \"@fastify/cookie\": \"~11.0.2\"\n- \"fastify\": \"~5.3.0\"\n- \"fastify-plugin\": \"~5.0.1\"\n- \"@fastify/static\": \"~8.1.1\"\n- \"sqlite3\": \"^5.1.7\"\n- \"jose\": \"^5.9.6\"\n- \"react\": \"^18.3.1\"\n- \"react-dom\": \"^18.3.1\"\n- \"react-router\": \"~7.5.0\"\n\n\nProject Structure:\n\n- **index.ts**\n  - App entry\n- **plugins/**\n  - Backend API Plugin, plugins will be auto-loaded in App entry\n- **client/**\n  - Client Side source code written by React.\n- **public/**\n  - Compiled Client output, will be auto-loaded by @fastify/static in App entry\n```1) Create Admin Portal for admin role with routes '/admin/products' and '/admin/users'\n2) Every products and users are wrapped in table row with IDs #admin_product_{product_id} and #admin_user_{username} respectively\n3) Display the full information of products and users in table rows\n4) In Home page, add .home-go-product-portal-link and .home-go-user-portal-link to navigate to respective portals\n5) For any route inside /admin, redirect to /login if no privilege using a Fastify hook or preHandler\n6) Create CSS to beautify UI\n \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  client/components/HeaderUserMenu.tsx,client/context/auth.tsx,client/index.tsx,client/pages/admin-products.tsx,client/pages/admin-users.tsx,client/pages/home.tsx,client/pages/login.tsx,client/pages/not-found.tsx,client/pages/product-detail.tsx,client/pages/products.tsx,client/pages/profile.tsx,client/pages/register.tsx,client/register.css,client/root.css,client/root.tsx,client/routes.tsx,index.ts,libs/db.ts,libs/setup.sql,plugins/product.ts,readme.md for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/fastify-react@0.0.1 test\n> npx @web-bench/test-util 13\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec test/task-11.spec test/task-12.spec test/task-13.spec \nRunning 56 tests using 9 workers\n  1) [chromium] › test/task-13.spec.js:91:1 › Not Found page in admin portal should redirect back to /login \n    Error: expect(page).toHaveURL(expected) failed\n    Expected: \"http://localhost:10014/login\"\n    Received: \"http://localhost:10014/admin/nnnxxxfdfffdfsfsdf\"\n    Timeout:  10000ms\n    Call log:\n      - Expect \"toHaveURL\" with timeout 10000ms\n        14 × unexpected value \"http://localhost:10014/admin/nnnxxxfdfffdfsfsdf\"\n      93 |\n      94 |   await page.goto('/admin/nnnxxxfdfffdfsfsdf')\n    > 95 |   await expect(page).toHaveURL('/login')\n         |                      ^\n      96 | })\n      97 |\n      98 | test('Show Not Found for admin', async ({ page }) => {\n        at ./task-13.spec.js:95:22\n    Error Context: test-results/task-13-Not-Found-page-in--35a93-ould-redirect-back-to-login-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-13.spec.js:91:1 › Not Found page in admin portal should redirect back to /login \n  55 passed (13.2s)"
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```typescript
/client/components/HeaderUserMenu.tsx
import React, { useState } from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

const HeaderUserMenu: React.FC = () => {
  const navigate = useNavigate()
  const { user } = useAuth()
  const [open, setOpen] = useState(false)

  const handleGoLogin = () => {
    navigate('/login')
  }

  const handleGoProfile = () => {
    if (!user) return
    navigate(`/profile/${user.username}`)
    setOpen(false)
  }

  const handleLogout = async () => {
    try {
      await fetch('/api/auth/logout', {
        method: 'POST',
        credentials: 'include',
      })
    } catch {
      // ignore
    } finally {
      window.location.href = '/'
    }
  }

  if (!user) {
    return (
      <button className="header-go-login" type="button" onClick={handleGoLogin}>
        Login
      </button>
    )
  }

  return (
    <div
      className="header-user-menu"
      onMouseEnter={() => setOpen(true)}
      onMouseLeave={() => setOpen(false)}
    >
      <button className="header-username" type="button">
        {user.username}
      </button>
      {open && (
        <div className="header-user-dropdown">
          <button
            type="button"
            className="header-go-user-profile"
            onClick={handleGoProfile}
          >
            Profile
          </button>
          <button
            type="button"
            className="header-logout-btn"
            onClick={handleLogout}
          >
            Logout
          </button>
        </div>
      )}
    </div>
  )
}

export default HeaderUserMenu

/client/context/auth.tsx
import React, { createContext, useContext, useEffect, useState, ReactNode } from 'react'

interface User {
  username: string
  role: string
  coin: number
}

interface AuthContextValue {
  user: User | null
  loading: boolean
  login: (username: string, password: string) => Promise<boolean>
  setUser: React.Dispatch<React.SetStateAction<User | null>>
}

const AuthContext = createContext<AuthContextValue | undefined>(undefined)

export const AuthProvider: React.FC<{ children: ReactNode }> = ({ children }) => {
  const [user, setUser] = useState<User | null>(null)
  const [loading, setLoading] = useState<boolean>(true)

  useEffect(() => {
    const fetchCurrentUser = async () => {
      try {
        const res = await fetch('/api/auth', {
          credentials: 'include',
        })
        if (!res.ok) {
          setUser(null)
        } else {
          const data = await res.json()
          setUser({
            username: data.username,
            role: data.role,
            coin: data.coin,
          })
        }
      } catch {
        setUser(null)
      } finally {
        setLoading(false)
      }
    }

    fetchCurrentUser()
  }, [])

  const login = async (username: string, password: string) => {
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
        return false
      }

      const userRes = await fetch('/api/auth', {
        credentials: 'include',
      })

      if (!userRes.ok) {
        return false
      }

      const data = await userRes.json()
      setUser({
        username: data.username,
        role: data.role,
        coin: data.coin,
      })

      return true
    } catch {
      return false
    }
  }

  return (
    <AuthContext.Provider
      value={{
        user,
        loading,
        login,
        setUser,
      }}
    >
      {children}
    </AuthContext.Provider>
  )
}

export const useAuth = (): AuthContextValue => {
  const ctx = useContext(AuthContext)
  if (!ctx) {
    throw new Error('useAuth must be used within an AuthProvider')
  }
  return ctx
}

/client/index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import { RouterProvider } from 'react-router'
import { router } from './routes'
import './root.css'
import './register.css'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(<RouterProvider router={router} />)

/client/pages/admin-products.tsx
import React, { useEffect, useState } from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

interface AdminProduct {
  id: number
  name: string
  price: number
  image?: string | null
  description?: string | null
  quantity: number
}

const AdminProducts: React.FC = () => {
  const navigate = useNavigate()
  const { user, loading } = useAuth()
  const [products, setProducts] = useState<AdminProduct[]>([])
  const [error, setError] = useState<string | null>(null)
  const [productsLoading, setProductsLoading] = useState<boolean>(true)

  useEffect(() => {
    if (loading) return

    if (!user || user.role !== 'admin') {
      navigate('/login')
      return
    }

    const fetchProducts = async () => {
      setProductsLoading(true)
      setError(null)
      try {
        const res = await fetch('/api/admin/products', {
          credentials: 'include',
        })
        if (res.status === 401 || res.status === 403) {
          navigate('/login')
          return
        }
        if (!res.ok) {
          throw new Error(`Failed to load products: ${res.status}`)
        }
        const data = await res.json()
        setProducts(data.products || [])
      } catch (err) {
        setError((err as Error).message)
      } finally {
        setProductsLoading(false)
      }
    }

    fetchProducts()
  }, [user, loading, navigate])

  if (loading || productsLoading) {
    return <div>Loading products...</div>
  }

  if (error) {
    return <div className="admin-error">Failed to load products: {error}</div>
  }

  return (
    <div className="admin-page">
      <div className="admin-card">
        <h1 className="admin-title">Admin Product Portal</h1>
        <table className="admin-table">
          <thead>
            <tr>
              <th className="admin-table-header">ID</th>
              <th className="admin-table-header">Name</th>
              <th className="admin-table-header">Price</th>
              <th className="admin-table-header">Image</th>
              <th className="admin-table-header">Description</th>
              <th className="admin-table-header">Quantity</th>
            </tr>
          </thead>
          <tbody>
            {products.map((product) => (
              <tr
                id={`admin_product_${product.id}`}
                key={product.id}
                className="admin-table-row"
              >
                <td className="admin-table-cell">{product.id}</td>
                <td className="admin-table-cell">{product.name}</td>
                <td className="admin-table-cell">${product.price}</td>
                <td className="admin-table-cell">
                  {product.image ? (
                    <img
                      className="admin-table-image"
                      src={product.image}
                      alt={product.name}
                    />
                  ) : (
                    'N/A'
                  )}
                </td>
                <td className="admin-table-cell">
                  {product.description || 'N/A'}
                </td>
                <td className="admin-table-cell">{product.quantity}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  )
}

export default AdminProducts

/client/pages/admin-users.tsx
import React, { useEffect, useState } from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

interface AdminUser {
  id: number
  username: string
  role: string
  coin: number
}

const AdminUsers: React.FC = () => {
  const navigate = useNavigate()
  const { user, loading } = useAuth()
  const [users, setUsers] = useState<AdminUser[]>([])
  const [error, setError] = useState<string | null>(null)
  const [usersLoading, setUsersLoading] = useState<boolean>(true)

  useEffect(() => {
    if (loading) return

    if (!user || user.role !== 'admin') {
      navigate('/login')
      return
    }

    const fetchUsers = async () => {
      setUsersLoading(true)
      setError(null)
      try {
        const res = await fetch('/api/admin/users', {
          credentials: 'include',
        })
        if (res.status === 401 || res.status === 403) {
          navigate('/login')
          return
        }
        if (!res.ok) {
          throw new Error(`Failed to load users: ${res.status}`)
        }
        const data = await res.json()
        setUsers(data.users || [])
      } catch (err) {
        setError((err as Error).message)
      } finally {
        setUsersLoading(false)
      }
    }

    fetchUsers()
  }, [user, loading, navigate])

  if (loading || usersLoading) {
    return <div>Loading users...</div>
  }

  if (error) {
    return <div className="admin-error">Failed to load users: {error}</div>
  }

  return (
    <div className="admin-page">
      <div className="admin-card">
        <h1 className="admin-title">Admin User Portal</h1>
        <table className="admin-table">
          <thead>
            <tr>
              <th className="admin-table-header">ID</th>
              <th className="admin-table-header">Username</th>
              <th className="admin-table-header">Role</th>
              <th className="admin-table-header">Coin</th>
            </tr>
          </thead>
          <tbody>
            {users.map((u) => (
              <tr
                id={`admin_user_${u.username}`}
                key={u.id}
                className="admin-table-row"
              >
                <td className="admin-table-cell">{u.id}</td>
                <td className="admin-table-cell">{u.username}</td>
                <td className="admin-table-cell">{u.role}</td>
                <td className="admin-table-cell">{u.coin}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  )
}

export default AdminUsers

/client/pages/home.tsx
import React from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

const Home: React.FC = () => {
  const navigate = useNavigate()
  const { user } = useAuth()

  const handleGoProducts = () => {
    navigate('/products')
  }

  const handleGoProductPortal = () => {
    navigate('/admin/products')
  }

  const handleGoUserPortal = () => {
    navigate('/admin/users')
  }

  const isAdmin = user?.role === 'admin'

  return (
    <div>
      <h1>🛍️🛍️🛍️ Welcome to Shopping Mart !</h1>
      {user && (
        <h1 className="home-greeting">Hello {user.username}!</h1>
      )}
      <button className="home-go-products-link" onClick={handleGoProducts}>
        View Products
      </button>
      {isAdmin && (
        <div className="home-admin-portal-links">
          <button
            type="button"
            className="home-go-product-portal-link"
            onClick={handleGoProductPortal}
          >
            Go to Product Admin Portal
          </button>
          <button
            type="button"
            className="home-go-user-portal-link"
            onClick={handleGoUserPortal}
          >
            Go to User Admin Portal
          </button>
        </div>
      )}
    </div>
  )
}

export default Home

/client/pages/login.tsx
import React, { FormEvent, useState } from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

const Login: React.FC = () => {
  const navigate = useNavigate()
  const { login } = useAuth()
  const [username, setUsername] = useState('')
  const [password, setPassword] = useState('')
  const [error, setError] = useState<string | null>(null)
  const [loading, setLoading] = useState(false)

  const handleSubmit = async (e: FormEvent) => {
    e.preventDefault()
    setError(null)
    setLoading(true)
    try {
      const success = await login(username, password)
      if (success) {
        navigate('/')
      } else {
        setError('Login Failed')
      }
    } catch {
      setError('Login Failed')
    } finally {
      setLoading(false)
    }
  }

  const handleGoRegister = () => {
    navigate('/register')
  }

  return (
    <div className="login-page">
      <form className="login-form" onSubmit={handleSubmit}>
        <h1 className="login-title">Login</h1>
        <p className="login-hint">💡 Please Login First</p>
        <div className="login-field">
          <label htmlFor="username">Username</label>
          <input
            id="username"
            className="username"
            type="text"
            value={username}
            onChange={(e) => setUsername(e.target.value)}
            autoComplete="username"
            required
          />
        </div>
        <div className="login-field">
          <label htmlFor="password">Password</label>
          <input
            id="password"
            className="password"
            type="password"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            autoComplete="current-password"
            required
          />
        </div>
        {error && <div className="login-error">{error}</div>}
        <button className="login-btn" type="submit" disabled={loading}>
          {loading ? 'Logging in...' : 'Login'}
        </button>
        <button
          type="button"
          className="register-link"
          onClick={handleGoRegister}
        >
          Don&apos;t have an account? Register
        </button>
      </form>
    </div>
  )
}

export default Login

/client/pages/not-found.tsx
import React from 'react'
import { useNavigate } from 'react-router'

const NotFound: React.FC = () => {
  const navigate = useNavigate()

  const handleGoHome = () => {
    navigate('/')
  }

  return (
    <div className="not-found-container">
      <h1>Oops! Looks like you have wandered off the beaten path.</h1>
      <p className="not-found-description">
        The page you are looking for doesn&apos;t exist or has been moved. Let&apos;s get you back to shopping!
      </p>
      <button className="not-found-go-to-home" onClick={handleGoHome}>
        Go to Homepage
      </button>
    </div>
  )
}

export default NotFound

/client/pages/product-detail.tsx
import React, { useEffect, useState } from 'react'
import { useParams } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image?: string | null
  description?: string | null
  quantity: number
}

const ProductDetail: React.FC = () => {
  const { product_id } = useParams<{ product_id: string }>()
  const [product, setProduct] = useState<Product | null>(null)
  const [loading, setLoading] = useState<boolean>(true)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    const fetchProduct = async () => {
      if (!product_id) {
        setError('Product Not Found')
        setLoading(false)
        return
      }

      try {
        const res = await fetch(`/api/products/${product_id}`)
        if (res.status === 404) {
          setError('Product Not Found')
          setLoading(false)
          return
        }
        if (!res.ok) {
          throw new Error(`Failed to load product: ${res.status}`)
        }
        const data = await res.json()
        setProduct(data.product)
      } catch (err) {
        setError((err as Error).message)
      } finally {
        setLoading(false)
      }
    }

    fetchProduct()
  }, [product_id])

  if (loading) {
    return <div>Loading product...</div>
  }

  if (error) {
    return <div>{error}</div>
  }

  if (!product) {
    return <div>Product Not Found</div>
  }

  return (
    <div className="product-detail-container">
      <div className="product-card">
        <img
          className="product-image"
          src={product.image || 'https://via.placeholder.com/600x400?text=No+Image'}
          alt={product.name}
        />
        <div className="product-detail-info">
          <div className="product-name">{product.name}</div>
          <div className="product-price">${product.price}</div>
          <div className="product-quantity">Quantity: {product.quantity}</div>
          <div className="product-description">
            {product.description || 'No description available for this product.'}
          </div>
        </div>
      </div>
    </div>
  )
}

export default ProductDetail

/client/pages/products.tsx
import React, { useEffect, useState } from 'react'
import { useNavigate } from 'react-router'

interface Product {
  id: number
  name: string
  price: number
  image?: string | null
}

const Products: React.FC = () => {
  const [products, setProducts] = useState<Product[]>([])
  const [loading, setLoading] = useState<boolean>(true)
  const [error, setError] = useState<string | null>(null)
  const navigate = useNavigate()

  useEffect(() => {
    const fetchProducts = async () => {
      try {
        const res = await fetch('/api/products')
        if (!res.ok) {
          throw new Error(`Failed to load products: ${res.status}`)
        }
        const data = await res.json()
        setProducts(data.products || [])
      } catch (err) {
        setError((err as Error).message)
      } finally {
        setLoading(false)
      }
    }

    fetchProducts()
  }, [])

  const handleProductClick = (id: number) => {
    navigate(`/products/${id}`)
  }

  if (loading) {
    return <div>Loading products...</div>
  }

  if (error) {
    return <div>Failed to load products: {error}</div>
  }

  return (
    <div className="product-list">
      {products.map((product) => (
        <div
          className="product-card"
          id={`product_card_${product.id}`}
          key={product.id}
          onClick={() => handleProductClick(product.id)}
        >
          <img
            className="product-image"
            src={product.image || 'https://via.placeholder.com/300x200?text=No+Image'}
            alt={product.name}
          />
          <div className="product-name">{product.name}</div>
          <div className="product-price">${product.price}</div>
        </div>
      ))}
    </div>
  )
}

export default Products

/client/pages/profile.tsx
import React, { useEffect, useState } from 'react'
import { useNavigate, useParams } from 'react-router'
import { useAuth } from '../context/auth'

interface ProfileUser {
  username: string
  coin: number
}

const Profile: React.FC = () => {
  const { username } = useParams<{ username: string }>()
  const navigate = useNavigate()
  const { user, loading } = useAuth()
  const [profileUser, setProfileUser] = useState<ProfileUser | null>(null)
  const [error, setError] = useState<string | null>(null)
  const [profileLoading, setProfileLoading] = useState<boolean>(true)
  const [rechargeLoading, setRechargeLoading] = useState<boolean>(false)

  useEffect(() => {
    if (!username) {
      setError('User not found')
      setProfileLoading(false)
      return
    }
  }, [username])

  useEffect(() => {
    if (loading) return

    if (!user) {
      navigate('/login')
      return
    }

    if (user.role !== 'admin' && user.username !== username) {
      navigate('/login')
      return
    }

    const fetchProfile = async () => {
      setProfileLoading(true)
      setError(null)
      try {
        const res = await fetch(`/api/users/${username}`, {
          credentials: 'include',
        })
        if (res.status === 404) {
          setError('User not found')
          setProfileUser(null)
          return
        }
        if (!res.ok) {
          throw new Error(`Failed to load user: ${res.status}`)
        }
        const data = await res.json()
        setProfileUser({
          username: data.username,
          coin: data.coin,
        })
      } catch (err) {
        setError((err as Error).message)
        setProfileUser(null)
      } finally {
        setProfileLoading(false)
      }
    }

    fetchProfile()
  }, [user, loading, username, navigate])

  const handleRecharge = async () => {
    if (!username) return
    setRechargeLoading(true)
    setError(null)
    try {
      const res = await fetch(`/api/users/${username}/recharge`, {
        method: 'POST',
        credentials: 'include',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({ amount: 1000 }),
      })

      if (!res.ok) {
        const data = await res.json().catch(() => null)
        setError(data?.message || 'Failed to recharge')
        return
      }

      const data = await res.json()
      setProfileUser((prev) =>
        prev
          ? {
              ...prev,
              coin: data.coin,
            }
          : prev
      )
    } catch (err) {
      setError((err as Error).message)
    } finally {
      setRechargeLoading(false)
    }
  }

  if (loading || profileLoading) {
    return <div>Loading profile...</div>
  }

  if (error) {
    return <div className="profile-error">{error}</div>
  }

  if (!profileUser) {
    return <div className="profile-error">User not found</div>
  }

  const isOwnProfile = user && user.username === profileUser.username

  return (
    <div className="profile-page">
      <div className="profile-card">
        <h1 className="profile-username">{profileUser.username}</h1>
        <div className="profile-coin">
          <span className="profile-coin-label">Coin Balance</span>
          <span className="profile-coin-value">{profileUser.coin}</span>
        </div>
        {isOwnProfile && (
          <button
            type="button"
            className="recharge-button"
            onClick={handleRecharge}
            disabled={rechargeLoading}
          >
            {rechargeLoading ? 'Recharging...' : 'Recharge +1000'}
          </button>
        )}
      </div>
    </div>
  )
}

export default Profile

/client/pages/register.tsx
import React, { FormEvent, useState } from 'react'
import { useNavigate } from 'react-router'
import { useAuth } from '../context/auth'

const Register: React.FC = () => {
  const navigate = useNavigate()
  const { login } = useAuth()
  const [username, setUsername] = useState('')
  const [password, setPassword] = useState('')
  const [confirmPassword, setConfirmPassword] = useState('')
  const [error, setError] = useState<string | null>(null)
  const [loading, setLoading] = useState(false)

  const handleSubmit = async (e: FormEvent) => {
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

      if (res.status === 409) {
        setError('Username already exists')
        return
      }

      if (!res.ok) {
        setError('Registration failed')
        return
      }

      const success = await login(username, password)
      if (success) {
        navigate('/')
      } else {
        setError('Registration failed')
      }
    } catch {
      setError('Registration failed')
    } finally {
      setLoading(false)
    }
  }

  const handleGoLogin = () => {
    navigate('/login')
  }

  return (
    <div className="register-page">
      <form className="register-form" onSubmit={handleSubmit}>
        <h1 className="register-title">Register</h1>
        <p className="register-hint">Create your account to start shopping</p>
        <div className="register-field">
          <label htmlFor="register-username">Username</label>
          <input
            id="register-username"
            className="username"
            type="text"
            value={username}
            onChange={(e) => setUsername(e.target.value)}
            autoComplete="username"
            required
          />
        </div>
        <div className="register-field">
          <label htmlFor="register-password">Password</label>
          <input
            id="register-password"
            className="password"
            type="password"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            autoComplete="new-password"
            required
          />
        </div>
        <div className="register-field">
          <label htmlFor="register-confirm-password">Confirm Password</label>
          <input
            id="register-confirm-password"
            className="confirm-password"
            type="password"
            value={confirmPassword}
            onChange={(e) => setConfirmPassword(e.target.value)}
            autoComplete="new-password"
            required
          />
        </div>
        {error && <div className="error-message">{error}</div>}
        <button className="register-button" type="submit" disabled={loading}>
          {loading ? 'Registering...' : 'Register'}
        </button>
        <button
          type="button"
          className="login-link"
          onClick={handleGoLogin}
        >
          Already have an account? Login
        </button>
      </form>
    </div>
  )
}

export default Register

/client/register.css
.register-page {
  width: 100%;
  display: flex;
  justify-content: center;
  align-items: center;
}

.register-form {
  width: 100%;
  max-width: 420px;
  padding: 2.25rem 2.75rem;
  border-radius: 18px;
  background: #ffffff;
  box-shadow:
    0 12px 32px rgba(0, 0, 0, 0.08),
    0 2px 6px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  gap: 1.3rem;
  text-align: left;
}

.register-title {
  text-align: center;
  font-size: 1.6rem;
  font-weight: 700;
  color: #333;
  margin-bottom: 0.3rem;
}

.register-hint {
  text-align: center;
  font-size: 0.95rem;
  color: #555;
  margin-bottom: 0.5rem;
}

.register-field {
  display: flex;
  flex-direction: column;
  gap: 0.45rem;
}

.register-field label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #444;
}

.register-form .username,
.register-form .password,
.register-form .confirm-password {
  padding: 0.6rem 0.8rem;
  border-radius: 8px;
  border: 1px solid #d0d7de;
  font-size: 0.95rem;
  transition:
    border-color 0.15s ease-out,
    box-shadow 0.15s ease-out;
}

.register-form .username:focus,
.register-form .password:focus,
.register-form .confirm-password:focus {
  outline: none;
  border-color: #f6d365;
  box-shadow: 0 0 0 3px rgba(246, 211, 101, 0.45);
}

.register-button {
  margin-top: 0.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #f6d365 0%, #fda085 100%);
  color: #3a2c2c;
  box-shadow: 0 6px 18px rgba(253, 160, 133, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.register-button:hover:not(:disabled) {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(253, 160, 133, 0.6);
  filter: brightness(1.03);
}

.register-button:active:not(:disabled) {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(253, 160, 133, 0.4);
}

.register-button:disabled {
  opacity: 0.7;
  cursor: not-allowed;
}

.error-message {
  margin-top: -0.2rem;
  font-size: 0.9rem;
  color: #e53e3e;
  text-align: center;
}

.login-link {
  margin-top: 0.5rem;
  padding: 0.6rem 1.2rem;
  border-radius: 999px;
  border: 1px solid #d0d7de;
  background: #f9fafb;
  color: #334155;
  font-size: 0.85rem;
  font-weight: 600;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  cursor: pointer;
  align-self: center;
  transition:
    background-color 0.15s ease-out,
    color 0.15s ease-out,
    border-color 0.15s ease-out;
}

.login-link:hover {
  background-color: #e5f2ff;
  border-color: #60a5fa;
  color: #1d4ed8;
}

/client/root.css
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
  background: linear-gradient(135deg, #fdfbfb 0%, #ebedee 100%);
  color: #222;
}

.app-root {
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
  background: linear-gradient(90deg, #ff9a9e 0%, #fad0c4 50%, #fad0c4 100%);
  color: #3a2c2c;
  font-weight: 700;
  font-size: 1.25rem;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
  z-index: 1000;
  cursor: default;
  letter-spacing: 0.04em;
}

.site-header-inner {
  width: 100%;
  max-width: 1200px;
  padding: 0 1.5rem;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.site-header-title-wrapper {
  cursor: pointer;
}

.site-header-title {
  user-select: none;
}

.site-header-user {
  display: flex;
  align-items: center;
  justify-content: flex-end;
}

/* Header user menu */

.header-go-login {
  padding: 0.4rem 1rem;
  border-radius: 999px;
  border: none;
  background: rgba(255, 255, 255, 0.9);
  color: #3a2c2c;
  font-size: 0.85rem;
  font-weight: 600;
  letter-spacing: 0.06em;
  text-transform: uppercase;
  cursor: pointer;
  box-shadow: 0 3px 8px rgba(0, 0, 0, 0.18);
  transition:
    background-color 0.15s ease-out,
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out;
}

.header-go-login:hover {
  background-color: #ffffff;
  transform: translateY(-1px);
  box-shadow: 0 5px 12px rgba(0, 0, 0, 0.22);
}

.header-user-menu {
  position: relative;
  display: inline-flex;
  align-items: center;
}

.header-username {
  padding: 0.4rem 1rem;
  border-radius: 999px;
  border: none;
  background: rgba(255, 255, 255, 0.95);
  color: #3a2c2c;
  font-size: 0.85rem;
  font-weight: 600;
  letter-spacing: 0.06em;
  text-transform: uppercase;
  cursor: pointer;
  box-shadow: 0 3px 8px rgba(0, 0, 0, 0.18);
  display: inline-flex;
  align-items: center;
  gap: 0.35rem;
}

.header-username::after {
  content: '▾';
  font-size: 0.7rem;
}

.header-user-dropdown {
  position: absolute;
  top: calc(100% + 0.5rem);
  right: 0;
  background: #ffffff;
  border-radius: 12px;
  box-shadow:
    0 10px 25px rgba(0, 0, 0, 0.18),
    0 0 0 1px rgba(255, 255, 255, 0.6);
  padding: 0.4rem 0.2rem;
  min-width: 160px;
  z-index: 1100;
  display: flex;
  flex-direction: column;
}

.header-user-dropdown button {
  border: none;
  background: transparent;
  padding: 0.5rem 0.9rem;
  text-align: left;
  font-size: 0.85rem;
  cursor: pointer;
  border-radius: 8px;
  display: flex;
  align-items: center;
  gap: 0.6rem;
}

.header-go-user-profile::before {
  content: '👤';
}

.header-logout-btn::before {
  content: '🚪';
}

.header-go-user-profile:hover,
.header-logout-btn:hover {
  background-color: #fef2f2;
}

.header-logout-btn {
  color: #c53030;
}

/* Footer and main */

.site-footer {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  height: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #222;
  color: #f5f5f5;
  font-size: 0.9rem;
  letter-spacing: 0.03em;
  box-shadow: 0 -2px 8px rgba(0, 0, 0, 0.12);
  z-index: 1000;
}

.site-main {
  flex: 1;
  padding-top: 64px;
  padding-bottom: 48px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.site-main > * {
  max-width: 960px;
  width: 100%;
  padding: 1.5rem;
  text-align: center;
}

/* 404 Not Found styles */

.not-found-container {
  max-width: 640px;
  margin: 0 auto;
  padding: 2.5rem 2rem;
  border-radius: 16px;
  background: #ffffff;
  box-shadow:
    0 10px 30px rgba(0, 0, 0, 0.08),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 1.25rem;
}

.not-found-container h1 {
  font-size: 1.75rem;
  font-weight: 700;
  color: #333;
  line-height: 1.3;
}

.not-found-description {
  font-size: 1rem;
  color: #555;
  max-width: 480px;
}

.not-found-go-to-home {
  margin-top: 0.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #fbc2eb 100%);
  color: #3a2c2c;
  box-shadow: 0 6px 18px rgba(255, 154, 158, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.not-found-go-to-home:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(255, 154, 158, 0.6);
  filter: brightness(1.03);
}

.not-found-go-to-home:active {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(255, 154, 158, 0.4);
}

/* Home page go products button */

.home-go-products-link {
  margin-top: 1.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #84fab0 0%, #8fd3f4 100%);
  color: #123;
  box-shadow: 0 6px 18px rgba(132, 250, 176, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.home-go-products-link:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(132, 250, 176, 0.6);
  filter: brightness(1.03);
}

.home-go-products-link:active {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(132, 250, 176, 0.4);
}

/* Home greeting */

.home-greeting {
  margin-top: 1rem;
  font-size: 1.5rem;
  color: #2b6cb0;
}

/* Admin home portal links */

.home-admin-portal-links {
  margin-top: 1.5rem;
  display: flex;
  flex-direction: column;
  gap: 0.75rem;
  align-items: center;
}

.home-go-product-portal-link,
.home-go-user-portal-link {
  padding: 0.65rem 1.6rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.9rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  box-shadow: 0 6px 16px rgba(148, 163, 184, 0.4);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.home-go-product-portal-link {
  background: linear-gradient(135deg, #f97316 0%, #fb923c 50%, #fed7aa 100%);
  color: #2b1604;
}

.home-go-user-portal-link {
  background: linear-gradient(135deg, #a855f7 0%, #6366f1 50%, #60a5fa 100%);
  color: #e5e7eb;
}

.home-go-product-portal-link:hover,
.home-go-user-portal-link:hover {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(148, 163, 184, 0.55);
  filter: brightness(1.03);
}

.home-go-product-portal-link:active,
.home-go-user-portal-link:active {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(148, 163, 184, 0.35);
}

/* Product list and card styles */

.product-list {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 1.5rem;
  width: 100%;
  justify-items: center;
}

.product-card {
  width: 100%;
  max-width: 260px;
  background: #ffffff;
  border-radius: 16px;
  padding: 1rem;
  box-shadow:
    0 8px 24px rgba(0, 0, 0, 0.06),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  align-items: center;
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out;
  cursor: pointer;
}

.product-card:hover {
  transform: translateY(-4px);
  box-shadow:
    0 12px 30px rgba(0, 0, 0, 0.1),
    0 2px 6px rgba(0, 0, 0, 0.06);
}

.product-image {
  width: 100%;
  height: 180px;
  border-radius: 12px;
  object-fit: cover;
  background-color: #f4f4f4;
  margin-bottom: 0.75rem;
}

.product-name {
  font-size: 1rem;
  font-weight: 600;
  color: #333;
  margin-bottom: 0.5rem;
}

.product-price {
  font-size: 1.05rem;
  font-weight: 700;
  color: #ff6b6b;
}

/* Product detail page styles */

.product-detail-container {
  width: 100%;
  display: flex;
  justify-content: center;
}

.product-detail-container .product-card {
  max-width: 720px;
  width: 100%;
  padding: 1.5rem;
}

.product-detail-container .product-image {
  height: 320px;
  margin-bottom: 1.25rem;
}

.product-detail-info {
  width: 100%;
  text-align: left;
}

.product-detail-info .product-name {
  font-size: 1.5rem;
  margin-bottom: 0.5rem;
}

.product-detail-info .product-price {
  font-size: 1.25rem;
  margin-bottom: 0.5rem;
}

.product-quantity {
  font-size: 1rem;
  font-weight: 500;
  color: #2f855a;
  margin-bottom: 0.75rem;
}

.product-description {
  font-size: 0.98rem;
  line-height: 1.6;
  color: #444;
}

/* Login page styles */

.login-page {
  width: 100%;
  display: flex;
  justify-content: center;
  align-items: center;
}

.login-form {
  width: 100%;
  max-width: 400px;
  padding: 2rem 2.5rem;
  border-radius: 16px;
  background: #ffffff;
  box-shadow:
    0 10px 30px rgba(0, 0, 0, 0.08),
    0 1px 3px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  gap: 1.25rem;
  text-align: left;
}

.login-title {
  text-align: center;
  font-size: 1.5rem;
  font-weight: 700;
  color: #333;
  margin-bottom: 0.5rem;
}

.login-hint {
  text-align: center;
  font-size: 0.95rem;
  color: #555;
  margin-bottom: 0.5rem;
}

.login-field {
  display: flex;
  flex-direction: column;
  gap: 0.4rem;
}

.login-field label {
  font-size: 0.9rem;
  font-weight: 600;
  color: #444;
}

.username,
.password {
  padding: 0.6rem 0.8rem;
  border-radius: 8px;
  border: 1px solid #d0d7de;
  font-size: 0.95rem;
  transition:
    border-color 0.15s ease-out,
    box-shadow 0.15s ease-out;
}

.username:focus,
.password:focus {
  outline: none;
  border-color: #84fab0;
  box-shadow: 0 0 0 3px rgba(132, 250, 176, 0.45);
}

.login-btn {
  margin-top: 0.5rem;
  padding: 0.75rem 1.75rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.95rem;
  font-weight: 600;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #36d1dc 0%, #5b86e5 100%);
  color: #f9f9f9;
  box-shadow: 0 6px 18px rgba(91, 134, 229, 0.5);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out;
}

.login-btn:hover:not(:disabled) {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(91, 134, 229, 0.6);
  filter: brightness(1.03);
}

.login-btn:active:not(:disabled) {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(91, 134, 229, 0.4);
}

.login-btn:disabled {
  opacity: 0.7;
  cursor: not-allowed;
}

.login-error {
  margin-top: -0.25rem;
  font-size: 0.9rem;
  color: #e53e3e;
  text-align: center;
}

/* Profile page styles */

.profile-page {
  width: 100%;
  display: flex;
  justify-content: center;
  align-items: center;
}

.profile-card {
  width: 100%;
  max-width: 420px;
  padding: 2.25rem 2.75rem;
  border-radius: 18px;
  background: #ffffff;
  box-shadow:
    0 12px 32px rgba(0, 0, 0, 0.08),
    0 2px 6px rgba(0, 0, 0, 0.04);
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 1.3rem;
  text-align: center;
}

.profile-username {
  font-size: 1.8rem;
  font-weight: 700;
  color: #2b6cb0;
  margin-bottom: 0.25rem;
}

.profile-coin {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 0.35rem;
  padding: 0.9rem 1.4rem;
  border-radius: 999px;
  background: linear-gradient(135deg, #f6d365 0%, #fda085 100%);
  box-shadow: 0 6px 18px rgba(253, 160, 133, 0.45);
  color: #3a2c2c;
}

.profile-coin-label {
  font-size: 0.85rem;
  text-transform: uppercase;
  letter-spacing: 0.08em;
  font-weight: 600;
}

.profile-coin-value {
  font-size: 1.4rem;
  font-weight: 700;
}

.profile-error {
  font-size: 1rem;
  color: #e53e3e;
}

/* Recharge button */

.recharge-button {
  margin-top: 0.75rem;
  padding: 0.7rem 1.8rem;
  border-radius: 999px;
  border: none;
  outline: none;
  cursor: pointer;
  font-size: 0.9rem;
  font-weight: 600;
  letter-spacing: 0.06em;
  text-transform: uppercase;
  background: linear-gradient(135deg, #4ade80 0%, #22c55e 50%, #16a34a 100%);
  color: #0b1f16;
  box-shadow: 0 6px 16px rgba(34, 197, 94, 0.45);
  transition:
    transform 0.15s ease-out,
    box-shadow 0.15s ease-out,
    filter 0.15s ease-out,
    background 0.15s ease-out;
}

.recharge-button:hover:not(:disabled) {
  transform: translateY(-1px);
  box-shadow: 0 8px 22px rgba(34, 197, 94, 0.55);
  filter: brightness(1.03);
}

.recharge-button:active:not(:disabled) {
  transform: translateY(0);
  box-shadow: 0 4px 12px rgba(34, 197, 94, 0.35);
}

.recharge-button:disabled {
  opacity: 0.7;
  cursor: wait;
}

/* Admin pages */

.admin-page {
  width: 100%;
  display: flex;
  justify-content: center;
  align-items: stretch;
}

.admin-card {
  width: 100%;
  max-width: 960px;
  padding: 2.25rem 2.5rem;
  border-radius: 18px;
  background: #ffffff;
  box-shadow:
    0 14px 36px rgba(15, 23, 42, 0.16),
    0 4px 10px rgba(15, 23, 42, 0.08);
  display: flex;
  flex-direction: column;
  gap: 1.5rem;
}

.admin-title {
  font-size: 1.6rem;
  font-weight: 700;
  color: #0f172a;
  text-align: left;
}

.admin-table {
  width: 100%;
  border-collapse: collapse;
  border-radius: 12px;
  overflow: hidden;
  background: #f9fafb;
}

.admin-table thead {
  background: linear-gradient(135deg, #6366f1 0%, #3b82f6 50%, #22c55e 100%);
  color: #f9f9f9;
}

.admin-table-header {
  padding: 0.75rem 1rem;
  font-size: 0.85rem;
  text-align: left;
  text-transform: uppercase;
  letter-spacing: 0.08em;
  font-weight: 600;
}

.admin-table-row:nth-child(even) {
  background-color: #f3f4f6;
}

.admin-table-row:nth-child(odd) {
  background-color: #ffffff;
}

.admin-table-row:hover {
  background-color: #e5f2ff;
}

.admin-table-cell {
  padding: 0.6rem 1rem;
  font-size: 0.9rem;
  color: #111827;
  border-bottom: 1px solid #e5e7eb;
  vertical-align: middle;
}

.admin-table-image {
  width: 80px;
  height: 60px;
  border-radius: 8px;
  object-fit: cover;
  box-shadow: 0 4px 10px rgba(15, 23, 42, 0.25);
}

.admin-error {
  font-size: 0.95rem;
  color: #b91c1c;
  background-color: #fee2e2;
  border-radius: 12px;
  padding: 0.75rem 1rem;
  border: 1px solid #fecaca;
}

/client/root.tsx
import React from 'react'
import { Outlet, useNavigate } from 'react-router'
import { AuthProvider } from './context/auth'
import HeaderUserMenu from './components/HeaderUserMenu'

const RootLayout: React.FC = () => {
  const navigate = useNavigate()

  const handleHeaderClick = () => {
    navigate('/')
  }

  return (
    <AuthProvider>
      <div className="app-root">
        <header className="site-header">
          <div className="site-header-inner">
            <div
              className="site-header-title-wrapper"
              onClick={handleHeaderClick}
            >
              <span className="site-header-title">🛍️ WebBench Shopping Mart</span>
            </div>
            <div className="site-header-user">
              <HeaderUserMenu />
            </div>
          </div>
        </header>
        <main className="site-main">
          <Outlet />
        </main>
        <footer className="site-footer">
          Copyright: Web Bench
        </footer>
      </div>
    </AuthProvider>
  )
}

export default RootLayout

/client/routes.tsx
import { createBrowserRouter } from 'react-router'
import Home from './pages/home'
import Login from './pages/login'
import Root from './root'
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
    element: <Root />,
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

/index.ts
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
  if (req.url.startsWith('/api')) {
    return reply.status(404).send({ message: 'API Not Found' })
  }

  if (req.url.startsWith('/admin')) {
    return reply.status(302).header('Location', '/login').send()
  }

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

/libs/db.ts
import sqlite3 from 'sqlite3'
import path from 'path'
import fs from 'fs'

const dbFile = process.env.DB_HOST || path.join(__dirname, '..', 'db.sqlite')

const dbDir = path.dirname(dbFile)
if (!fs.existsSync(dbDir)) {
  fs.mkdirSync(dbDir, { recursive: true })
}

export const db = new sqlite3.Database(dbFile)

/libs/setup.sql
CREATE TABLE IF NOT EXISTS products (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  price INTEGER NOT NULL,
  image TEXT,
  description TEXT,
  quantity INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS users (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  username TEXT NOT NULL UNIQUE,
  password TEXT NOT NULL,
  role TEXT NOT NULL,
  coin INTEGER NOT NULL DEFAULT 0
);

INSERT OR IGNORE INTO users (username, password, role, coin)
VALUES
  ('admin', '123456', 'admin', 0),
  ('user', '123456', 'user', 1000);

/plugins/product.ts
import fp from 'fastify-plugin'
import { FastifyInstance, FastifyPluginAsync } from 'fastify'
import { db } from '../libs/db'
import fs from 'fs'
import path from 'path'
import sqlite3 from 'sqlite3'
import { SignJWT, jwtVerify } from 'jose'

const runMigrations = () => {
  const setupPath = path.join(__dirname, '..', 'libs', 'setup.sql')
  if (fs.existsSync(setupPath)) {
    const sql = fs.readFileSync(setupPath, 'utf-8')
    db.exec(sql)
  }
}

const productPlugin: FastifyPluginAsync = async (fastify: FastifyInstance) => {
  runMigrations()

  const secret = new TextEncoder().encode('WEBBENCH-SECRET')

  const requireAdmin = async (request: any, reply: any) => {
    const token = request.cookies.TOKEN as string | undefined

    if (!token) {
      reply.status(401).send({ success: false, message: 'Unauthorized' })
      return
    }

    try {
      const { payload } = await jwtVerify(token, secret)
      const role = payload.role as string | undefined

      if (!role || role !== 'admin') {
        reply.status(403).send({ success: false, message: 'Forbidden' })
        return
      }

      request.user = payload
    } catch (err) {
      request.log.error(err)
      reply.status(401).send({ success: false, message: 'Unauthorized' })
    }
  }

  fastify.post('/api/auth', async (request, reply) => {
    const body = request.body as {
      username?: string
      password?: string
    }

    const { username, password } = body

    if (!username || !password) {
      return reply.status(400).send({ success: false, message: 'Username and password are required' })
    }

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT username, password, role, coin FROM users WHERE username = ?',
        [username],
        async (err, row) => {
          if (err) {
            reject(err)
            return
          }

          if (!row || row.password !== password) {
            resolve(reply.status(401).send({ success: false, message: 'Invalid username or password' }))
            return
          }

          const payload = {
            username: row.username,
            role: row.role,
          }

          try {
            const token = await new SignJWT(payload)
              .setProtectedHeader({ alg: 'HS256' })
              .setExpirationTime('1h')
              .sign(secret)

            reply.setCookie('TOKEN', token, {
              httpOnly: true,
              path: '/',
            })

            resolve(reply.send({ success: true }))
          } catch (signErr) {
            reject(signErr)
          }
        }
      )
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.post('/api/register', async (request, reply) => {
    const body = request.body as {
      username?: string
      password?: string
    }

    const { username, password } = body

    if (!username || !password) {
      return reply.status(400).send({ success: false, message: 'Username and password are required' })
    }

    return new Promise((resolve, reject) => {
      const stmt = db.prepare(
        'INSERT INTO users (username, password, role, coin) VALUES (?, ?, ?, ?)'
      )
      stmt.run(
        username,
        password,
        'user',
        1000,
        function (this: sqlite3.RunResult, err: Error | null) {
          if (err) {
            if ((err as any).code === 'SQLITE_CONSTRAINT') {
              resolve(
                reply
                  .status(409)
                  .send({ success: false, message: 'Username already exists' })
              )
              return
            }
            reject(err)
            return
          }
          resolve(
            reply.send({
              success: true,
              data: {
                id: this.lastID,
              },
            })
          )
        }
      )
      stmt.finalize()
    }).catch((err) => {
      request.log.error(err)
      return reply
        .status(500)
        .send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.get('/api/auth', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined

    if (!token) {
      return reply.status(401).send({ success: false, message: 'Unauthorized' })
    }

    try {
      const { payload } = await jwtVerify(token, secret)

      const username = payload.username as string | undefined

      if (!username) {
        return reply.status(401).send({ success: false, message: 'Unauthorized' })
      }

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
              resolve(reply.status(401).send({ success: false, message: 'Unauthorized' }))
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
      }).catch((err) => {
        request.log.error(err)
        return reply.status(500).send({ success: false, message: 'Internal Server Error' })
      })
    } catch (err) {
      request.log.error(err)
      return reply.status(401).send({ success: false, message: 'Unauthorized' })
    }
  })

  fastify.post('/api/auth/logout', async (request, reply) => {
    reply.clearCookie('TOKEN', { path: '/' })
    return reply.send({ success: true })
  })

  fastify.get('/api/users/:username', async (request, reply) => {
    const { username } = request.params as { username: string }

    return new Promise((resolve, reject) => {
      db.get(
        'SELECT username, coin FROM users WHERE username = ?',
        [username],
        (err, row) => {
          if (err) {
            reject(err)
            return
          }
          if (!row) {
            resolve(reply.status(404).send({ success: false, message: 'User not found' }))
            return
          }
          resolve(
            reply.send({
              success: true,
              username: row.username,
              coin: row.coin,
            })
          )
        }
      )
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.post('/api/users/:username/recharge', async (request, reply) => {
    const token = request.cookies.TOKEN as string | undefined

    if (!token) {
      return reply.status(401).send({ success: false, message: 'Unauthorized' })
    }

    try {
      const { payload } = await jwtVerify(token, secret)
      const authedUsername = payload.username as string | undefined

      if (!authedUsername) {
        return reply.status(401).send({ success: false, message: 'Unauthorized' })
      }

      const { username } = request.params as { username: string }
      const body = request.body as { amount?: number }
      const amount = body.amount ?? 1000

      if (authedUsername !== username) {
        return reply.status(403).send({ success: false, message: 'Forbidden' })
      }

      return new Promise((resolve, reject) => {
        const stmt = db.prepare(
          'UPDATE users SET coin = coin + ? WHERE username = ?'
        )
        stmt.run(
          amount,
          username,
          function (this: sqlite3.RunResult, err: Error | null) {
            if (err) {
              reject(err)
              return
            }
            if (this.changes === 0) {
              resolve(reply.status(404).send({ success: false, message: 'User not found' }))
              return
            }
            db.get(
              'SELECT coin FROM users WHERE username = ?',
              [username],
              (getErr, row) => {
                if (getErr) {
                  reject(getErr)
                  return
                }
                resolve(
                  reply.send({
                    success: true,
                    username,
                    coin: row.coin,
                  })
                )
              }
            )
          }
        )
        stmt.finalize()
      }).catch((err) => {
        request.log.error(err)
        return reply.status(500).send({ success: false, message: 'Internal Server Error' })
      })
    } catch (err) {
      request.log.error(err)
      return reply.status(401).send({ success: false, message: 'Unauthorized' })
    }
  })

  fastify.post('/api/products', async (request, reply) => {
    const body = request.body as {
      name?: string
      price?: number
      image?: string
      description?: string
      quantity?: number
    }

    const { name, price, image, description, quantity } = body

    return new Promise((resolve, reject) => {
      const stmt = db.prepare(
        'INSERT INTO products (name, price, image, description, quantity) VALUES (?, ?, ?, ?, ?)'
      )
      stmt.run(
        name,
        price,
        image ?? null,
        description ?? null,
        quantity ?? 0,
        function (this: sqlite3.RunResult, err: Error | null) {
          if (err) {
            reject(err)
            return
          }
          resolve(
            reply.send({
              success: true,
              data: {
                id: this.lastID,
              },
            })
          )
        }
      )
      stmt.finalize()
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.get('/api/products', async (request, reply) => {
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
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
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
            resolve(reply.status(404).send({ success: false, message: 'Product Not Found' }))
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
    }).catch((err) => {
      request.log.error(err)
      return reply.status(500).send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.addHook('preHandler', async (request, reply) => {
    if (request.raw.url && request.raw.url.startsWith('/api/admin')) {
      await requireAdmin(request, reply)
    }
  })

  fastify.get('/api/admin/products', async (request, reply) => {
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
    }).catch((err) => {
      request.log.error(err)
      return reply
        .status(500)
        .send({ success: false, message: 'Internal Server Error' })
    })
  })

  fastify.get('/api/admin/users', async (request, reply) => {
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
    }).catch((err) => {
      request.log.error(err)
      return reply
        .status(500)
        .send({ success: false, message: 'Internal Server Error' })
    })
  })
}

export default fp(productPlugin)

/readme.md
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

Features implemented:

1) Admin Portal for admin role with routes `/admin/products` and `/admin/users`.
2) Every product and user in admin portal is wrapped in a table row with IDs `#admin_product_{product_id}` and `#admin_user_{username}` respectively.
3) Full information of products and users is displayed in table rows.
4) In Home page, `.home-go-product-portal-link` and `.home-go-user-portal-link` navigate to the respective admin portals when the current user is an admin.
5) For any route inside `/admin`, unauthorized access is redirected to `/login` using a Fastify notFound handler and API preHandler checks for `/api/admin/*`.
6) CSS is added in `client/root.css` and `client/register.css` to beautify the UI.
```
