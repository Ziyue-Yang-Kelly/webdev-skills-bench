# task-1 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```App.css\nbody {\n  margin: 0;\n  padding: 0;\n}\n\n```"
        },
        {
          "type": "text",
          "text": "```App.tsx\nimport React from 'react'\nimport './App.css'\n\nfunction App() {\n  return <div className=\"App\">Empty</div>\n}\n\nexport default App\n\n```"
        },
        {
          "type": "text",
          "text": "```index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)\n\n```"
        },
        {
          "type": "text",
          "text": "1) Create components/Header.tsx that displays 'Hello Blog' at the top of the page with appealing background color.\n2) Create components/Main.tsx where content is aligned at the top left and fills the remaining space. \n3) Develop components/Blog.tsx that accepts 'title' and 'detail' as props. Display mock blog data in Main.tsx using this Blog component with the mock data: { title: 'Morning', detail: 'Morning My Friends' }.\n3) Render Header.tsx And Main.tsx in App.tsx \n4) The classname of title in Blog.tsx is 'blog-title', the width of blog-title is 'fit-content', fontSize is 24px\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
}
```

## Response
```App.css
body {
  margin: 0;
  padding: 0;
}

.App {
  display: flex;
  flex-direction: column;
  height: 100vh;
}
```

```App.tsx
import React from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'

function App() {
  return (
    <div className="App">
      <Header />
      <Main />
    </div>
  )
}

export default App
```

```components/Header.tsx
import React from 'react'

function Header() {
  return (
    <header style={{ backgroundColor: '#4a90e2', color: 'white', padding: '20px', textAlign: 'center' }}>
      <h1>Hello Blog</h1>
    </header>
  )
}

export default Header
```

```components/Main.tsx
import React from 'react'
import Blog from './Blog'

function Main() {
  const mockData = { title: 'Morning', detail: 'Morning My Friends' }

  return (
    <main style={{ flex: 1, padding: '20px', display: 'flex', flexDirection: 'column', alignItems: 'flex-start' }}>
      <Blog title={mockData.title} detail={mockData.detail} />
    </main>
  )
}

export default Main
```

```components/Blog.tsx
import React from 'react'

interface BlogProps {
  title: string
  detail: string
}

function Blog({ title, detail }: BlogProps) {
  return (
    <div>
      <h2 className="blog-title" style={{ width: 'fit-content', fontSize: '24px' }}>{title}</h2>
      <p>{detail}</p>
    </div>
  )
}

export default Blog
```
# task-2 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```._dist\n\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��\n```"
        },
        {
          "type": "text",
          "text": "```App.css\nbody {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  display: flex;\n  flex-direction: column;\n  height: 100vh;\n}\n```"
        },
        {
          "type": "text",
          "text": "```App.tsx\nimport React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n    </div>\n  )\n}\n\nexport default App\n```"
        },
        {
          "type": "text",
          "text": "```components/Blog.tsx\nimport React from 'react'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  return (\n    <div>\n      <h2 className=\"blog-title\" style={{ width: 'fit-content', fontSize: '24px' }}>{title}</h2>\n      <p>{detail}</p>\n    </div>\n  )\n}\n\nexport default Blog\n```"
        },
        {
          "type": "text",
          "text": "```components/Header.tsx\nimport React from 'react'\n\nfunction Header() {\n  return (\n    <header style={{ backgroundColor: '#4a90e2', color: 'white', padding: '20px', textAlign: 'center' }}>\n      <h1>Hello Blog</h1>\n    </header>\n  )\n}\n\nexport default Header\n```"
        },
        {
          "type": "text",
          "text": "```components/Main.tsx\nimport React from 'react'\nimport Blog from './Blog'\n\nfunction Main() {\n  const mockData = { title: 'Morning', detail: 'Morning My Friends' }\n\n  return (\n    <main style={{ flex: 1, padding: '20px', display: 'flex', flexDirection: 'column', alignItems: 'flex-start' }}>\n      <Blog title={mockData.title} detail={mockData.detail} />\n    </main>\n  )\n}\n\nexport default Main\n```"
        },
        {
          "type": "text",
          "text": "```index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)\n\n```"
        },
        {
          "type": "text",
          "text": "1) Create a appealing BlogList component that accepts an array of blogs as props and displays the titles in div elements with the className 'list-item'.\n2) Create stores/blog.ts, use Zustand to create a store with blog data, initialState is: \n```\n{ blogs: [{title: 'Morning', detail: 'Morning My Friends'}, {title: 'Travel', detail: 'I love traveling!'}] }\n```\n2) In Main.tsx, render BlogList with the data from the store (by using blog to access the blog data)\n3) Position BlogList on the left side of Main.tsx with a width of 300px; each blog item should have a height of 40px and a border-box layout. \n4) Only One Blog.tsx occupies the remaining space of Main.tsx. The content of Blog.tsx should be the first item of blog list.\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
}
```

## Response
```tsx
components/BlogList.tsx
import React from 'react'

interface BlogItem {
  title: string
  detail: string
}

interface BlogListProps {
  blogs: BlogItem[]
}

function BlogList({ blogs }: BlogListProps) {
  return (
    <div style={{ width: '300px', height: '100%', overflowY: 'auto' }}>
      {blogs.map((blog, index) => (
        <div
          key={index}
          className="list-item"
          style={{
            height: '40px',
            boxSizing: 'border-box',
            border: '1px solid #ddd',
            padding: '10px',
            display: 'flex',
            alignItems: 'center',
            cursor: 'pointer',
            backgroundColor: '#f9f9f9'
          }}
        >
          {blog.title}
        </div>
      ))}
    </div>
  )
}

export default BlogList
```

```ts
stores/blog.ts
import { create } from 'zustand'

interface BlogItem {
  title: string
  detail: string
}

interface BlogStore {
  blogs: BlogItem[]
}

const useBlogStore = create<BlogStore>(() => ({
  blogs: [
    { title: 'Morning', detail: 'Morning My Friends' },
    { title: 'Travel', detail: 'I love traveling!' }
  ]
}))

export default useBlogStore
```

```tsx
components/Main.tsx
import React from 'react'
import Blog from './Blog'
import BlogList from './BlogList'
import useBlogStore from '../stores/blog'

function Main() {
  const { blogs } = useBlogStore()

  return (
    <main style={{ 
      flex: 1, 
      padding: '20px', 
      display: 'flex', 
      flexDirection: 'row', 
      alignItems: 'flex-start',
      gap: '20px'
    }}>
      <BlogList blogs={blogs} />
      <div style={{ flex: 1 }}>
        <Blog title={blogs[0]?.title || ''} detail={blogs[0]?.detail || ''} />
      </div>
    </main>
  )
}

export default Main
```
# task-3 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```._dist\n\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��\n```"
        },
        {
          "type": "text",
          "text": "```App.css\nbody {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  display: flex;\n  flex-direction: column;\n  height: 100vh;\n}\n```"
        },
        {
          "type": "text",
          "text": "```App.tsx\nimport React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n    </div>\n  )\n}\n\nexport default App\n```"
        },
        {
          "type": "text",
          "text": "```components/Blog.tsx\nimport React from 'react'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  return (\n    <div>\n      <h2 className=\"blog-title\" style={{ width: 'fit-content', fontSize: '24px' }}>{title}</h2>\n      <p>{detail}</p>\n    </div>\n  )\n}\n\nexport default Blog\n```"
        },
        {
          "type": "text",
          "text": "```components/BlogList.tsx\nimport React from 'react'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogListProps {\n  blogs: BlogItem[]\n}\n\nfunction BlogList({ blogs }: BlogListProps) {\n  return (\n    <div style={{ width: '300px', height: '100%', overflowY: 'auto' }}>\n      {blogs.map((blog, index) => (\n        <div\n          key={index}\n          className=\"list-item\"\n          style={{\n            height: '40px',\n            boxSizing: 'border-box',\n            border: '1px solid #ddd',\n            padding: '10px',\n            display: 'flex',\n            alignItems: 'center',\n            cursor: 'pointer',\n            backgroundColor: '#f9f9f9'\n          }}\n        >\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList\n```"
        },
        {
          "type": "text",
          "text": "```components/Header.tsx\nimport React from 'react'\n\nfunction Header() {\n  return (\n    <header style={{ backgroundColor: '#4a90e2', color: 'white', padding: '20px', textAlign: 'center' }}>\n      <h1>Hello Blog</h1>\n    </header>\n  )\n}\n\nexport default Header\n```"
        },
        {
          "type": "text",
          "text": "```components/Main.tsx\nimport React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport useBlogStore from '../stores/blog'\n\nfunction Main() {\n  const { blogs } = useBlogStore()\n\n  return (\n    <main style={{ \n      flex: 1, \n      padding: '20px', \n      display: 'flex', \n      flexDirection: 'row', \n      alignItems: 'flex-start',\n      gap: '20px'\n    }}>\n      <BlogList blogs={blogs} />\n      <div style={{ flex: 1 }}>\n        <Blog title={blogs[0]?.title || ''} detail={blogs[0]?.detail || ''} />\n      </div>\n    </main>\n  )\n}\n\nexport default Main\n```"
        },
        {
          "type": "text",
          "text": "```index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)\n\n```"
        },
        {
          "type": "text",
          "text": "```stores/blog.ts\nimport { create } from 'zustand'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogStore {\n  blogs: BlogItem[]\n}\n\nconst useBlogStore = create<BlogStore>(() => ({\n  blogs: [\n    { title: 'Morning', detail: 'Morning My Friends' },\n    { title: 'Travel', detail: 'I love traveling!' }\n  ]\n}))\n\nexport default useBlogStore\n```"
        },
        {
          "type": "text",
          "text": "1) Make blog items in BlogList selectable. When an item in BlogList is selected, highlight it with appealing style and display its content in the Blog Component. \n2) Set 'Morning' as the default selected blog. \n3) Beautify the List without changing the size of List Item\n4) Use Zustand to manage the selected blog\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
}
```

## Response
```typescript
stores/blog.ts
import { create } from 'zustand'

interface BlogItem {
  title: string
  detail: string
}

interface BlogStore {
  blogs: BlogItem[]
  selectedBlogIndex: number
  selectBlog: (index: number) => void
}

const useBlogStore = create<BlogStore>((set) => ({
  blogs: [
    { title: 'Morning', detail: 'Morning My Friends' },
    { title: 'Travel', detail: 'I love traveling!' }
  ],
  selectedBlogIndex: 0,
  selectBlog: (index: number) => set({ selectedBlogIndex: index })
}))

export default useBlogStore
```

```tsx
components/BlogList.tsx
import React from 'react'
import useBlogStore from '../stores/blog'

interface BlogItem {
  title: string
  detail: string
}

interface BlogListProps {
  blogs: BlogItem[]
}

function BlogList({ blogs }: BlogListProps) {
  const { selectedBlogIndex, selectBlog } = useBlogStore()

  return (
    <div style={{ 
      width: '300px', 
      height: '100%', 
      overflowY: 'auto',
      border: '1px solid #e1e5e9',
      borderRadius: '8px',
      backgroundColor: '#ffffff',
      boxShadow: '0 2px 8px rgba(0, 0, 0, 0.1)'
    }}>
      {blogs.map((blog, index) => (
        <div
          key={index}
          className="list-item"
          onClick={() => selectBlog(index)}
          style={{
            height: '40px',
            boxSizing: 'border-box',
            border: 'none',
            borderBottom: index < blogs.length - 1 ? '1px solid #e1e5e9' : 'none',
            padding: '10px 16px',
            display: 'flex',
            alignItems: 'center',
            cursor: 'pointer',
            backgroundColor: selectedBlogIndex === index ? '#4a90e2' : '#ffffff',
            color: selectedBlogIndex === index ? '#ffffff' : '#333333',
            transition: 'all 0.2s ease',
            fontSize: '14px',
            fontWeight: selectedBlogIndex === index ? '600' : '400'
          }}
          onMouseEnter={(e) => {
            if (selectedBlogIndex !== index) {
              e.currentTarget.style.backgroundColor = '#f8f9fa'
            }
          }}
          onMouseLeave={(e) => {
            if (selectedBlogIndex !== index) {
              e.currentTarget.style.backgroundColor = '#ffffff'
            }
          }}
        >
          {blog.title}
        </div>
      ))}
    </div>
  )
}

export default BlogList
```

```tsx
components/Main.tsx
import React from 'react'
import Blog from './Blog'
import BlogList from './BlogList'
import useBlogStore from '../stores/blog'

function Main() {
  const { blogs, selectedBlogIndex } = useBlogStore()
  const selectedBlog = blogs[selectedBlogIndex]

  return (
    <main style={{ 
      flex: 1, 
      padding: '20px', 
      display: 'flex', 
      flexDirection: 'row', 
      alignItems: 'flex-start',
      gap: '20px'
    }}>
      <BlogList blogs={blogs} />
      <div style={{ flex: 1 }}>
        <Blog title={selectedBlog?.title || ''} detail={selectedBlog?.detail || ''} />
      </div>
    </main>
  )
}

export default Main
```
# task-4 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```._dist\n\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��\n```"
        },
        {
          "type": "text",
          "text": "```App.css\nbody {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  display: flex;\n  flex-direction: column;\n  height: 100vh;\n}\n```"
        },
        {
          "type": "text",
          "text": "```App.tsx\nimport React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n    </div>\n  )\n}\n\nexport default App\n```"
        },
        {
          "type": "text",
          "text": "```components/Blog.tsx\nimport React from 'react'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  return (\n    <div>\n      <h2 className=\"blog-title\" style={{ width: 'fit-content', fontSize: '24px' }}>{title}</h2>\n      <p>{detail}</p>\n    </div>\n  )\n}\n\nexport default Blog\n```"
        },
        {
          "type": "text",
          "text": "```components/BlogList.tsx\nimport React from 'react'\nimport useBlogStore from '../stores/blog'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogListProps {\n  blogs: BlogItem[]\n}\n\nfunction BlogList({ blogs }: BlogListProps) {\n  const { selectedBlogIndex, selectBlog } = useBlogStore()\n\n  return (\n    <div style={{ \n      width: '300px', \n      height: '100%', \n      overflowY: 'auto',\n      border: '1px solid #e1e5e9',\n      borderRadius: '8px',\n      backgroundColor: '#ffffff',\n      boxShadow: '0 2px 8px rgba(0, 0, 0, 0.1)'\n    }}>\n      {blogs.map((blog, index) => (\n        <div\n          key={index}\n          className=\"list-item\"\n          onClick={() => selectBlog(index)}\n          style={{\n            height: '40px',\n            boxSizing: 'border-box',\n            border: 'none',\n            borderBottom: index < blogs.length - 1 ? '1px solid #e1e5e9' : 'none',\n            padding: '10px 16px',\n            display: 'flex',\n            alignItems: 'center',\n            cursor: 'pointer',\n            backgroundColor: selectedBlogIndex === index ? '#4a90e2' : '#ffffff',\n            color: selectedBlogIndex === index ? '#ffffff' : '#333333',\n            transition: 'all 0.2s ease',\n            fontSize: '14px',\n            fontWeight: selectedBlogIndex === index ? '600' : '400'\n          }}\n          onMouseEnter={(e) => {\n            if (selectedBlogIndex !== index) {\n              e.currentTarget.style.backgroundColor = '#f8f9fa'\n            }\n          }}\n          onMouseLeave={(e) => {\n            if (selectedBlogIndex !== index) {\n              e.currentTarget.style.backgroundColor = '#ffffff'\n            }\n          }}\n        >\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList\n```"
        },
        {
          "type": "text",
          "text": "```components/Header.tsx\nimport React from 'react'\n\nfunction Header() {\n  return (\n    <header style={{ backgroundColor: '#4a90e2', color: 'white', padding: '20px', textAlign: 'center' }}>\n      <h1>Hello Blog</h1>\n    </header>\n  )\n}\n\nexport default Header\n```"
        },
        {
          "type": "text",
          "text": "```components/Main.tsx\nimport React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport useBlogStore from '../stores/blog'\n\nfunction Main() {\n  const { blogs, selectedBlogIndex } = useBlogStore()\n  const selectedBlog = blogs[selectedBlogIndex]\n\n  return (\n    <main style={{ \n      flex: 1, \n      padding: '20px', \n      display: 'flex', \n      flexDirection: 'row', \n      alignItems: 'flex-start',\n      gap: '20px'\n    }}>\n      <BlogList blogs={blogs} />\n      <div style={{ flex: 1 }}>\n        <Blog title={selectedBlog?.title || ''} detail={selectedBlog?.detail || ''} />\n      </div>\n    </main>\n  )\n}\n\nexport default Main\n```"
        },
        {
          "type": "text",
          "text": "```index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)\n\n```"
        },
        {
          "type": "text",
          "text": "```stores/blog.ts\nimport { create } from 'zustand'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogStore {\n  blogs: BlogItem[]\n  selectedBlogIndex: number\n  selectBlog: (index: number) => void\n}\n\nconst useBlogStore = create<BlogStore>((set) => ({\n  blogs: [\n    { title: 'Morning', detail: 'Morning My Friends' },\n    { title: 'Travel', detail: 'I love traveling!' }\n  ],\n  selectedBlogIndex: 0,\n  selectBlog: (index: number) => set({ selectedBlogIndex: index })\n}))\n\nexport default useBlogStore\n```"
        },
        {
          "type": "text",
          "text": "1) Create a BlogForm component as a appealing Modal with the title 'Create Blog'. \n2) Use Zustand to manage the 'formVisible' state. When formVisible is true, the BlogForm should be displayed, otherwise, it should be hidden.\n3) Add an 'Add Blog' appealing blue button in the right of Header.tsx to toggle the BlogForm's visibility. \n4) Place a close button (.close-btn) with 'x' in the top right of BlogForm to hide it.\n5) Place the BlogForm component in App.tsx.\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
}
```

## Response
```tsx
stores/blog.ts
import { create } from 'zustand'

interface BlogItem {
  title: string
  detail: string
}

interface BlogStore {
  blogs: BlogItem[]
  selectedBlogIndex: number
  formVisible: boolean
  selectBlog: (index: number) => void
  toggleForm: () => void
  addBlog: (blog: BlogItem) => void
}

const useBlogStore = create<BlogStore>((set) => ({
  blogs: [
    { title: 'Morning', detail: 'Morning My Friends' },
    { title: 'Travel', detail: 'I love traveling!' }
  ],
  selectedBlogIndex: 0,
  formVisible: false,
  selectBlog: (index: number) => set({ selectedBlogIndex: index }),
  toggleForm: () => set((state) => ({ formVisible: !state.formVisible })),
  addBlog: (blog: BlogItem) => set((state) => ({ 
    blogs: [...state.blogs, blog],
    formVisible: false
  }))
}))

export default useBlogStore
```

```tsx
components/BlogForm.tsx
import React, { useState } from 'react'
import useBlogStore from '../stores/blog'

function BlogForm() {
  const [title, setTitle] = useState('')
  const [detail, setDetail] = useState('')
  const { formVisible, toggleForm, addBlog } = useBlogStore()

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    if (title.trim() && detail.trim()) {
      addBlog({ title: title.trim(), detail: detail.trim() })
      setTitle('')
      setDetail('')
    }
  }

  if (!formVisible) return null

  return (
    <div style={{
      position: 'fixed',
      top: 0,
      left: 0,
      width: '100%',
      height: '100%',
      backgroundColor: 'rgba(0, 0, 0, 0.5)',
      display: 'flex',
      justifyContent: 'center',
      alignItems: 'center',
      zIndex: 1000
    }}>
      <div style={{
        backgroundColor: 'white',
        borderRadius: '12px',
        padding: '24px',
        width: '90%',
        maxWidth: '500px',
        position: 'relative',
        boxShadow: '0 8px 32px rgba(0, 0, 0, 0.2)'
      }}>
        <button 
          className="close-btn"
          onClick={toggleForm}
          style={{
            position: 'absolute',
            top: '16px',
            right: '16px',
            background: 'none',
            border: 'none',
            fontSize: '24px',
            cursor: 'pointer',
            color: '#666',
            width: '32px',
            height: '32px',
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center',
            borderRadius: '50%',
            transition: 'all 0.2s ease'
          }}
          onMouseEnter={(e) => {
            e.currentTarget.style.backgroundColor = '#f0f0f0'
          }}
          onMouseLeave={(e) => {
            e.currentTarget.style.backgroundColor = 'transparent'
          }}
        >
          ×
        </button>
        
        <h2 style={{
          margin: '0 0 24px 0',
          color: '#333',
          fontSize: '24px',
          fontWeight: '600'
        }}>
          Create Blog
        </h2>
        
        <form onSubmit={handleSubmit}>
          <div style={{ marginBottom: '16px' }}>
            <label style={{
              display: 'block',
              marginBottom: '8px',
              fontWeight: '500',
              color: '#333'
            }}>
              Title
            </label>
            <input
              type="text"
              value={title}
              onChange={(e) => setTitle(e.target.value)}
              style={{
                width: '100%',
                padding: '12px',
                border: '2px solid #e1e5e9',
                borderRadius: '8px',
                fontSize: '16px',
                boxSizing: 'border-box',
                transition: 'border-color 0.2s ease'
              }}
              onFocus={(e) => {
                e.currentTarget.style.borderColor = '#4a90e2'
              }}
              onBlur={(e) => {
                e.currentTarget.style.borderColor = '#e1e5e9'
              }}
              required
            />
          </div>
          
          <div style={{ marginBottom: '24px' }}>
            <label style={{
              display: 'block',
              marginBottom: '8px',
              fontWeight: '500',
              color: '#333'
            }}>
              Detail
            </label>
            <textarea
              value={detail}
              onChange={(e) => setDetail(e.target.value)}
              style={{
                width: '100%',
                padding: '12px',
                border: '2px solid #e1e5e9',
                borderRadius: '8px',
                fontSize: '16px',
                minHeight: '120px',
                resize: 'vertical',
                boxSizing: 'border-box',
                transition: 'border-color 0.2s ease'
              }}
              onFocus={(e) => {
                e.currentTarget.style.borderColor = '#4a90e2'
              }}
              onBlur={(e) => {
                e.currentTarget.style.borderColor = '#e1e5e9'
              }}
              required
            />
          </div>
          
          <div style={{ display: 'flex', gap: '12px', justifyContent: 'flex-end' }}>
            <button
              type="button"
              onClick={toggleForm}
              style={{
                padding: '12px 24px',
                border: '2px solid #e1e5e9',
                borderRadius: '8px',
                backgroundColor: 'white',
                color: '#666',
                cursor: 'pointer',
                fontSize: '16px',
                fontWeight: '500',
                transition: 'all 0.2s ease'
              }}
              onMouseEnter={(e) => {
                e.currentTarget.style.backgroundColor = '#f8f9fa'
              }}
              onMouseLeave={(e) => {
                e.currentTarget.style.backgroundColor = 'white'
              }}
            >
              Cancel
            </button>
            <button
              type="submit"
              style={{
                padding: '12px 24px',
                border: 'none',
                borderRadius: '8px',
                backgroundColor: '#4a90e2',
                color: 'white',
                cursor: 'pointer',
                fontSize: '16px',
                fontWeight: '500',
                transition: 'all 0.2s ease'
              }}
              onMouseEnter={(e) => {
                e.currentTarget.style.backgroundColor = '#357abd'
              }}
              onMouseLeave={(e) => {
                e.currentTarget.style.backgroundColor = '#4a90e2'
              }}
            >
              Create Blog
            </button>
          </div>
        </form>
      </div>
    </div>
  )
}

export default BlogForm
```

```tsx
components/Header.tsx
import React from 'react'
import useBlogStore from '../stores/blog'

function Header() {
  const { toggleForm } = useBlogStore()

  return (
    <header style={{ 
      backgroundColor: '#4a90e2', 
      color: 'white', 
      padding: '20px', 
      textAlign: 'center',
      position: 'relative'
    }}>
      <h1>Hello Blog</h1>
      <button
        onClick={toggleForm}
        style={{
          position: 'absolute',
          right: '20px',
          top: '50%',
          transform: 'translateY(-50%)',
          padding: '12px 24px',
          border: 'none',
          borderRadius: '8px',
          backgroundColor: '#357abd',
          color: 'white',
          cursor: 'pointer',
          fontSize: '16px',
          fontWeight: '500',
          transition: 'all 0.2s ease',
          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)'
        }}
        onMouseEnter={(e) => {
          e.currentTarget.style.backgroundColor = '#2c5f8e'
          e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'
        }}
        onMouseLeave={(e) => {
          e.currentTarget.style.backgroundColor = '#357abd'
          e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'
        }}
      >
        Add Blog
      </button>
    </header>
  )
}

export default Header
```

```tsx
App.tsx
import React from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'

function App() {
  return (
    <div className="App">
      <Header />
      <Main />
      <BlogForm />
    </div>
  )
}

export default App
```
# task-4 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```._dist\n\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��\n```"
        },
        {
          "type": "text",
          "text": "```App.css\nbody {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  display: flex;\n  flex-direction: column;\n  height: 100vh;\n}\n```"
        },
        {
          "type": "text",
          "text": "```App.tsx\nimport React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n      <BlogForm />\n    </div>\n  )\n}\n\nexport default App\n```"
        },
        {
          "type": "text",
          "text": "```components/Blog.tsx\nimport React from 'react'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  return (\n    <div>\n      <h2 className=\"blog-title\" style={{ width: 'fit-content', fontSize: '24px' }}>{title}</h2>\n      <p>{detail}</p>\n    </div>\n  )\n}\n\nexport default Blog\n```"
        },
        {
          "type": "text",
          "text": "```components/BlogForm.tsx\nimport React, { useState } from 'react'\nimport useBlogStore from '../stores/blog'\n\nfunction BlogForm() {\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n  const { formVisible, toggleForm, addBlog } = useBlogStore()\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    if (title.trim() && detail.trim()) {\n      addBlog({ title: title.trim(), detail: detail.trim() })\n      setTitle('')\n      setDetail('')\n    }\n  }\n\n  if (!formVisible) return null\n\n  return (\n    <div style={{\n      position: 'fixed',\n      top: 0,\n      left: 0,\n      width: '100%',\n      height: '100%',\n      backgroundColor: 'rgba(0, 0, 0, 0.5)',\n      display: 'flex',\n      justifyContent: 'center',\n      alignItems: 'center',\n      zIndex: 1000\n    }}>\n      <div style={{\n        backgroundColor: 'white',\n        borderRadius: '12px',\n        padding: '24px',\n        width: '90%',\n        maxWidth: '500px',\n        position: 'relative',\n        boxShadow: '0 8px 32px rgba(0, 0, 0, 0.2)'\n      }}>\n        <button \n          className=\"close-btn\"\n          onClick={toggleForm}\n          style={{\n            position: 'absolute',\n            top: '16px',\n            right: '16px',\n            background: 'none',\n            border: 'none',\n            fontSize: '24px',\n            cursor: 'pointer',\n            color: '#666',\n            width: '32px',\n            height: '32px',\n            display: 'flex',\n            alignItems: 'center',\n            justifyContent: 'center',\n            borderRadius: '50%',\n            transition: 'all 0.2s ease'\n          }}\n          onMouseEnter={(e) => {\n            e.currentTarget.style.backgroundColor = '#f0f0f0'\n          }}\n          onMouseLeave={(e) => {\n            e.currentTarget.style.backgroundColor = 'transparent'\n          }}\n        >\n          ×\n        </button>\n        \n        <h2 style={{\n          margin: '0 0 24px 0',\n          color: '#333',\n          fontSize: '24px',\n          fontWeight: '600'\n        }}>\n          Create Blog\n        </h2>\n        \n        <form onSubmit={handleSubmit}>\n          <div style={{ marginBottom: '16px' }}>\n            <label style={{\n              display: 'block',\n              marginBottom: '8px',\n              fontWeight: '500',\n              color: '#333'\n            }}>\n              Title\n            </label>\n            <input\n              type=\"text\"\n              value={title}\n              onChange={(e) => setTitle(e.target.value)}\n              style={{\n                width: '100%',\n                padding: '12px',\n                border: '2px solid #e1e5e9',\n                borderRadius: '8px',\n                fontSize: '16px',\n                boxSizing: 'border-box',\n                transition: 'border-color 0.2s ease'\n              }}\n              onFocus={(e) => {\n                e.currentTarget.style.borderColor = '#4a90e2'\n              }}\n              onBlur={(e) => {\n                e.currentTarget.style.borderColor = '#e1e5e9'\n              }}\n              required\n            />\n          </div>\n          \n          <div style={{ marginBottom: '24px' }}>\n            <label style={{\n              display: 'block',\n              marginBottom: '8px',\n              fontWeight: '500',\n              color: '#333'\n            }}>\n              Detail\n            </label>\n            <textarea\n              value={detail}\n              onChange={(e) => setDetail(e.target.value)}\n              style={{\n                width: '100%',\n                padding: '12px',\n                border: '2px solid #e1e5e9',\n                borderRadius: '8px',\n                fontSize: '16px',\n                minHeight: '120px',\n                resize: 'vertical',\n                boxSizing: 'border-box',\n                transition: 'border-color 0.2s ease'\n              }}\n              onFocus={(e) => {\n                e.currentTarget.style.borderColor = '#4a90e2'\n              }}\n              onBlur={(e) => {\n                e.currentTarget.style.borderColor = '#e1e5e9'\n              }}\n              required\n            />\n          </div>\n          \n          <div style={{ display: 'flex', gap: '12px', justifyContent: 'flex-end' }}>\n            <button\n              type=\"button\"\n              onClick={toggleForm}\n              style={{\n                padding: '12px 24px',\n                border: '2px solid #e1e5e9',\n                borderRadius: '8px',\n                backgroundColor: 'white',\n                color: '#666',\n                cursor: 'pointer',\n                fontSize: '16px',\n                fontWeight: '500',\n                transition: 'all 0.2s ease'\n              }}\n              onMouseEnter={(e) => {\n                e.currentTarget.style.backgroundColor = '#f8f9fa'\n              }}\n              onMouseLeave={(e) => {\n                e.currentTarget.style.backgroundColor = 'white'\n              }}\n            >\n              Cancel\n            </button>\n            <button\n              type=\"submit\"\n              style={{\n                padding: '12px 24px',\n                border: 'none',\n                borderRadius: '8px',\n                backgroundColor: '#4a90e2',\n                color: 'white',\n                cursor: 'pointer',\n                fontSize: '16px',\n                fontWeight: '500',\n                transition: 'all 0.2s ease'\n              }}\n              onMouseEnter={(e) => {\n                e.currentTarget.style.backgroundColor = '#357abd'\n              }}\n              onMouseLeave={(e) => {\n                e.currentTarget.style.backgroundColor = '#4a90e2'\n              }}\n            >\n              Create Blog\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm\n```"
        },
        {
          "type": "text",
          "text": "```components/BlogList.tsx\nimport React from 'react'\nimport useBlogStore from '../stores/blog'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogListProps {\n  blogs: BlogItem[]\n}\n\nfunction BlogList({ blogs }: BlogListProps) {\n  const { selectedBlogIndex, selectBlog } = useBlogStore()\n\n  return (\n    <div style={{ \n      width: '300px', \n      height: '100%', \n      overflowY: 'auto',\n      border: '1px solid #e1e5e9',\n      borderRadius: '8px',\n      backgroundColor: '#ffffff',\n      boxShadow: '0 2px 8px rgba(0, 0, 0, 0.1)'\n    }}>\n      {blogs.map((blog, index) => (\n        <div\n          key={index}\n          className=\"list-item\"\n          onClick={() => selectBlog(index)}\n          style={{\n            height: '40px',\n            boxSizing: 'border-box',\n            border: 'none',\n            borderBottom: index < blogs.length - 1 ? '1px solid #e1e5e9' : 'none',\n            padding: '10px 16px',\n            display: 'flex',\n            alignItems: 'center',\n            cursor: 'pointer',\n            backgroundColor: selectedBlogIndex === index ? '#4a90e2' : '#ffffff',\n            color: selectedBlogIndex === index ? '#ffffff' : '#333333',\n            transition: 'all 0.2s ease',\n            fontSize: '14px',\n            fontWeight: selectedBlogIndex === index ? '600' : '400'\n          }}\n          onMouseEnter={(e) => {\n            if (selectedBlogIndex !== index) {\n              e.currentTarget.style.backgroundColor = '#f8f9fa'\n            }\n          }}\n          onMouseLeave={(e) => {\n            if (selectedBlogIndex !== index) {\n              e.currentTarget.style.backgroundColor = '#ffffff'\n            }\n          }}\n        >\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList\n```"
        },
        {
          "type": "text",
          "text": "```components/Header.tsx\nimport React from 'react'\nimport useBlogStore from '../stores/blog'\n\nfunction Header() {\n  const { toggleForm } = useBlogStore()\n\n  return (\n    <header style={{ \n      backgroundColor: '#4a90e2', \n      color: 'white', \n      padding: '20px', \n      textAlign: 'center',\n      position: 'relative'\n    }}>\n      <h1>Hello Blog</h1>\n      <button\n        onClick={toggleForm}\n        style={{\n          position: 'absolute',\n          right: '20px',\n          top: '50%',\n          transform: 'translateY(-50%)',\n          padding: '12px 24px',\n          border: 'none',\n          borderRadius: '8px',\n          backgroundColor: '#357abd',\n          color: 'white',\n          cursor: 'pointer',\n          fontSize: '16px',\n          fontWeight: '500',\n          transition: 'all 0.2s ease',\n          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)'\n        }}\n        onMouseEnter={(e) => {\n          e.currentTarget.style.backgroundColor = '#2c5f8e'\n          e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'\n        }}\n        onMouseLeave={(e) => {\n          e.currentTarget.style.backgroundColor = '#357abd'\n          e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'\n        }}\n      >\n        Add Blog\n      </button>\n    </header>\n  )\n}\n\nexport default Header\n```"
        },
        {
          "type": "text",
          "text": "```components/Main.tsx\nimport React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport useBlogStore from '../stores/blog'\n\nfunction Main() {\n  const { blogs, selectedBlogIndex } = useBlogStore()\n  const selectedBlog = blogs[selectedBlogIndex]\n\n  return (\n    <main style={{ \n      flex: 1, \n      padding: '20px', \n      display: 'flex', \n      flexDirection: 'row', \n      alignItems: 'flex-start',\n      gap: '20px'\n    }}>\n      <BlogList blogs={blogs} />\n      <div style={{ flex: 1 }}>\n        <Blog title={selectedBlog?.title || ''} detail={selectedBlog?.detail || ''} />\n      </div>\n    </main>\n  )\n}\n\nexport default Main\n```"
        },
        {
          "type": "text",
          "text": "```index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)\n\n```"
        },
        {
          "type": "text",
          "text": "```stores/blog.ts\nimport { create } from 'zustand'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogStore {\n  blogs: BlogItem[]\n  selectedBlogIndex: number\n  formVisible: boolean\n  selectBlog: (index: number) => void\n  toggleForm: () => void\n  addBlog: (blog: BlogItem) => void\n}\n\nconst useBlogStore = create<BlogStore>((set) => ({\n  blogs: [\n    { title: 'Morning', detail: 'Morning My Friends' },\n    { title: 'Travel', detail: 'I love traveling!' }\n  ],\n  selectedBlogIndex: 0,\n  formVisible: false,\n  selectBlog: (index: number) => set({ selectedBlogIndex: index }),\n  toggleForm: () => set((state) => ({ formVisible: !state.formVisible })),\n  addBlog: (blog: BlogItem) => set((state) => ({ \n    blogs: [...state.blogs, blog],\n    formVisible: false\n  }))\n}))\n\nexport default useBlogStore\n```"
        },
        {
          "type": "text",
          "text": "1) Create a BlogForm component as a appealing Modal with the title 'Create Blog'. \n2) Use Zustand to manage the 'formVisible' state. When formVisible is true, the BlogForm should be displayed, otherwise, it should be hidden.\n3) Add an 'Add Blog' appealing blue button in the right of Header.tsx to toggle the BlogForm's visibility. \n4) Place a close button (.close-btn) with 'x' in the top right of BlogForm to hide it.\n5) Place the BlogForm component in App.tsx.\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I got the following error, please help me to fix error and apply changes to origin files, return the full files about  ._dist,App.css,App.tsx,components/Blog.tsx,components/BlogForm.tsx,components/BlogList.tsx,components/Header.tsx,components/Main.tsx,index.tsx,stores/blog.ts for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/zustand@0.0.1 test\n> npx @web-bench/test-util 4\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec \nRunning 10 tests using 9 workers\n  1) [chromium] › test/task-4.spec.js:31:1 › Check Add Blog Modal, Open And Close ──────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: getByText('Create Blog')\n    Expected: visible\n    Error: strict mode violation: getByText('Create Blog') resolved to 2 elements:\n        1) <h2>Create Blog</h2> aka getByRole('heading', { name: 'Create Blog' })\n        2) <button type=\"submit\">Create Blog</button> aka getByRole('button', { name: 'Create Blog' })\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for getByText('Create Blog')\n      31 | test('Check Add Blog Modal, Open And Close', async ({ page }) => {\n      32 |   await page.getByText('Add Blog').click()\n    > 33 |   await expect(page.getByText('Create Blog')).toBeVisible()\n         |                                               ^\n      34 |   await page.locator('.close-btn').click()\n      35 |   await expect(page.getByText('Create Blog')).toBeHidden()\n      36 | })\n        at ./task-4.spec.js:33:47\n    Error Context: test-results/task-4-Check-Add-Blog-Modal-Open-And-Close-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-4.spec.js:31:1 › Check Add Blog Modal, Open And Close ───────────────────\n  9 passed (3.1s)"
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
}
```

## Response
```._dist
    Mac OS X            	   2  �     �                                    ATTR      �   �                     �     com.apple.provenance  �o���~�                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            This resource fork intentionally left blank                                                                                                                                                                                                                            ��
```

```css
App.css
body {
  margin: 0;
  padding: 0;
}

.App {
  display: flex;
  flex-direction: column;
  height: 100vh;
}
```

```tsx
App.tsx
import React from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'

function App() {
  return (
    <div className="App">
      <Header />
      <Main />
      <BlogForm />
    </div>
  )
}

export default App
```

```tsx
components/Blog.tsx
import React from 'react'

interface BlogProps {
  title: string
  detail: string
}

function Blog({ title, detail }: BlogProps) {
  return (
    <div>
      <h2 className="blog-title" style={{ width: 'fit-content', fontSize: '24px' }}>{title}</h2>
      <p>{detail}</p>
    </div>
  )
}

export default Blog
```

```tsx
components/BlogForm.tsx
import React, { useState } from 'react'
import useBlogStore from '../stores/blog'

function BlogForm() {
  const [title, setTitle] = useState('')
  const [detail, setDetail] = useState('')
  const { formVisible, toggleForm, addBlog } = useBlogStore()

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    if (title.trim() && detail.trim()) {
      addBlog({ title: title.trim(), detail: detail.trim() })
      setTitle('')
      setDetail('')
    }
  }

  if (!formVisible) return null

  return (
    <div style={{
      position: 'fixed',
      top: 0,
      left: 0,
      width: '100%',
      height: '100%',
      backgroundColor: 'rgba(0, 0, 0, 0.5)',
      display: 'flex',
      justifyContent: 'center',
      alignItems: 'center',
      zIndex: 1000
    }}>
      <div style={{
        backgroundColor: 'white',
        borderRadius: '12px',
        padding: '24px',
        width: '90%',
        maxWidth: '500px',
        position: 'relative',
        boxShadow: '0 8px 32px rgba(0, 0, 0, 0.2)'
      }}>
        <button 
          className="close-btn"
          onClick={toggleForm}
          style={{
            position: 'absolute',
            top: '16px',
            right: '16px',
            background: 'none',
            border: 'none',
            fontSize: '24px',
            cursor: 'pointer',
            color: '#666',
            width: '32px',
            height: '32px',
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center',
            borderRadius: '50%',
            transition: 'all 0.2s ease'
          }}
          onMouseEnter={(e) => {
            e.currentTarget.style.backgroundColor = '#f0f0f0'
          }}
          onMouseLeave={(e) => {
            e.currentTarget.style.backgroundColor = 'transparent'
          }}
        >
          ×
        </button>
        
        <h2 style={{
          margin: '0 0 24px 0',
          color: '#333',
          fontSize: '24px',
          fontWeight: '600'
        }}>
          Create Blog
        </h2>
        
        <form onSubmit={handleSubmit}>
          <div style={{ marginBottom: '16px' }}>
            <label style={{
              display: 'block',
              marginBottom: '8px',
              fontWeight: '500',
              color: '#333'
            }}>
              Title
            </label>
            <input
              type="text"
              value={title}
              onChange={(e) => setTitle(e.target.value)}
              style={{
                width: '100%',
                padding: '12px',
                border: '2px solid #e1e5e9',
                borderRadius: '8px',
                fontSize: '16px',
                boxSizing: 'border-box',
                transition: 'border-color 0.2s ease'
              }}
              onFocus={(e) => {
                e.currentTarget.style.borderColor = '#4a90e2'
              }}
              onBlur={(e) => {
                e.currentTarget.style.borderColor = '#e1e5e9'
              }}
              required
            />
          </div>
          
          <div style={{ marginBottom: '24px' }}>
            <label style={{
              display: 'block',
              marginBottom: '8px',
              fontWeight: '500',
              color: '#333'
            }}>
              Detail
            </label>
            <textarea
              value={detail}
              onChange={(e) => setDetail(e.target.value)}
              style={{
                width: '100%',
                padding: '12px',
                border: '2px solid #e1e5e9',
                borderRadius: '8px',
                fontSize: '16px',
                minHeight: '120px',
                resize: 'vertical',
                boxSizing: 'border-box',
                transition: 'border-color 0.2s ease'
              }}
              onFocus={(e) => {
                e.currentTarget.style.borderColor = '#4a90e2'
              }}
              onBlur={(e) => {
                e.currentTarget.style.borderColor = '#e1e5e9'
              }}
              required
            />
          </div>
          
          <div style={{ display: 'flex', gap: '12px', justifyContent: 'flex-end' }}>
            <button
              type="button"
              onClick={toggleForm}
              style={{
                padding: '12px 24px',
                border: '2px solid #e1e5e9',
                borderRadius: '8px',
                backgroundColor: 'white',
                color: '#666',
                cursor: 'pointer',
                fontSize: '16px',
                fontWeight: '500',
                transition: 'all 0.2s ease'
              }}
              onMouseEnter={(e) => {
                e.currentTarget.style.backgroundColor = '#f8f9fa'
              }}
              onMouseLeave={(e) => {
                e.currentTarget.style.backgroundColor = 'white'
              }}
            >
              Cancel
            </button>
            <button
              type="submit"
              style={{
                padding: '12px 24px',
                border: 'none',
                borderRadius: '8px',
                backgroundColor: '#4a90e2',
                color: 'white',
                cursor: 'pointer',
                fontSize: '16px',
                fontWeight: '500',
                transition: 'all 0.2s ease'
              }}
              onMouseEnter={(e) => {
                e.currentTarget.style.backgroundColor = '#357abd'
              }}
              onMouseLeave={(e) => {
                e.currentTarget.style.backgroundColor = '#4a90e2'
              }}
            >
              Add Blog
            </button>
          </div>
        </form>
      </div>
    </div>
  )
}

export default BlogForm
```

```tsx
components/BlogList.tsx
import React from 'react'
import useBlogStore from '../stores/blog'

interface BlogItem {
  title: string
  detail: string
}

interface BlogListProps {
  blogs: BlogItem[]
}

function BlogList({ blogs }: BlogListProps) {
  const { selectedBlogIndex, selectBlog } = useBlogStore()

  return (
    <div style={{ 
      width: '300px', 
      height: '100%', 
      overflowY: 'auto',
      border: '1px solid #e1e5e9',
      borderRadius: '8px',
      backgroundColor: '#ffffff',
      boxShadow: '0 2px 8px rgba(0, 0, 0, 0.1)'
    }}>
      {blogs.map((blog, index) => (
        <div
          key={index}
          className="list-item"
          onClick={() => selectBlog(index)}
          style={{
            height: '40px',
            boxSizing: 'border-box',
            border: 'none',
            borderBottom: index < blogs.length - 1 ? '1px solid #e1e5e9' : 'none',
            padding: '10px 16px',
            display: 'flex',
            alignItems: 'center',
            cursor: 'pointer',
            backgroundColor: selectedBlogIndex === index ? '#4a90e2' : '#ffffff',
            color: selectedBlogIndex === index ? '#ffffff' : '#333333',
            transition: 'all 0.2s ease',
            fontSize: '14px',
            fontWeight: selectedBlogIndex === index ? '600' : '400'
          }}
          onMouseEnter={(e) => {
            if (selectedBlogIndex !== index) {
              e.currentTarget.style.backgroundColor = '#f8f9fa'
            }
          }}
          onMouseLeave={(e) => {
            if (selectedBlogIndex !== index) {
              e.currentTarget.style.backgroundColor = '#ffffff'
            }
          }}
        >
          {blog.title}
        </div>
      ))}
    </div>
  )
}

export default BlogList
```

```tsx
components/Header.tsx
import React from 'react'
import useBlogStore from '../stores/blog'

function Header() {
  const { toggleForm } = useBlogStore()

  return (
    <header style={{ 
      backgroundColor: '#4a90e2', 
      color: 'white', 
      padding: '20px', 
      textAlign: 'center',
      position: 'relative'
    }}>
      <h1>Hello Blog</h1>
      <button
        onClick={toggleForm}
        style={{
          position: 'absolute',
          right: '20px',
          top: '50%',
          transform: 'translateY(-50%)',
          padding: '12px 24px',
          border: 'none',
          borderRadius: '8px',
          backgroundColor: '#357abd',
          color: 'white',
          cursor: 'pointer',
          fontSize: '16px',
          fontWeight: '500',
          transition: 'all 0.2s ease',
          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)'
        }}
        onMouseEnter={(e) => {
          e.currentTarget.style.backgroundColor = '#2c5f8e'
          e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'
        }}
        onMouseLeave={(e) => {
          e.currentTarget.style.backgroundColor = '#357abd'
          e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'
        }}
      >
        Add Blog
      </button>
    </header>
  )
}

export default Header
```

```tsx
components/Main.tsx
import React from 'react'
import Blog from './Blog'
import BlogList from './BlogList'
import useBlogStore from '../stores/blog'

function Main() {
  const { blogs, selectedBlogIndex } = useBlogStore()
  const selectedBlog = blogs[selectedBlogIndex]

  return (
    <main style={{ 
      flex: 1, 
      padding: '20px', 
      display: 'flex', 
      flexDirection: 'row', 
      alignItems: 'flex-start',
      gap: '20px'
    }}>
      <BlogList blogs={blogs} />
      <div style={{ flex: 1 }}>
        <Blog title={selectedBlog?.title || ''} detail={selectedBlog?.detail || ''} />
      </div>
    </main>
  )
}

export default Main
```

```tsx
index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import App from './App'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(<App />)
```

```ts
stores/blog.ts
import { create } from 'zustand'

interface BlogItem {
  title: string
  detail: string
}

interface BlogStore {
  blogs: BlogItem[]
  selectedBlogIndex: number
  formVisible: boolean
  selectBlog: (index: number) => void
  toggleForm: () => void
  addBlog: (blog: BlogItem) => void
}

const useBlogStore = create<BlogStore>((set) => ({
  blogs: [
    { title: 'Morning', detail: 'Morning My Friends' },
    { title: 'Travel', detail: 'I love traveling!' }
  ],
  selectedBlogIndex: 0,
  formVisible: false,
  selectBlog: (index: number) => set({ selectedBlogIndex: index }),
  toggleForm: () => set((state) => ({ formVisible: !state.formVisible })),
  addBlog: (blog: BlogItem) => set((state) => ({ 
    blogs: [...state.blogs, blog],
    formVisible: false
  }))
}))

export default useBlogStore
```
# task-5 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```._dist\n\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��\n```"
        },
        {
          "type": "text",
          "text": "```App.css\nbody {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  display: flex;\n  flex-direction: column;\n  height: 100vh;\n}\n```"
        },
        {
          "type": "text",
          "text": "```App.tsx\nimport React from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\n\nfunction App() {\n  return (\n    <div className=\"App\">\n      <Header />\n      <Main />\n      <BlogForm />\n    </div>\n  )\n}\n\nexport default App\n```"
        },
        {
          "type": "text",
          "text": "```components/Blog.tsx\nimport React from 'react'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  return (\n    <div>\n      <h2 className=\"blog-title\" style={{ width: 'fit-content', fontSize: '24px' }}>{title}</h2>\n      <p>{detail}</p>\n    </div>\n  )\n}\n\nexport default Blog\n```"
        },
        {
          "type": "text",
          "text": "```components/BlogForm.tsx\nimport React, { useState } from 'react'\nimport useBlogStore from '../stores/blog'\n\nfunction BlogForm() {\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n  const { formVisible, toggleForm, addBlog } = useBlogStore()\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    if (title.trim() && detail.trim()) {\n      addBlog({ title: title.trim(), detail: detail.trim() })\n      setTitle('')\n      setDetail('')\n    }\n  }\n\n  if (!formVisible) return null\n\n  return (\n    <div style={{\n      position: 'fixed',\n      top: 0,\n      left: 0,\n      width: '100%',\n      height: '100%',\n      backgroundColor: 'rgba(0, 0, 0, 0.5)',\n      display: 'flex',\n      justifyContent: 'center',\n      alignItems: 'center',\n      zIndex: 1000\n    }}>\n      <div style={{\n        backgroundColor: 'white',\n        borderRadius: '12px',\n        padding: '24px',\n        width: '90%',\n        maxWidth: '500px',\n        position: 'relative',\n        boxShadow: '0 8px 32px rgba(0, 0, 0, 0.2)'\n      }}>\n        <button \n          className=\"close-btn\"\n          onClick={toggleForm}\n          style={{\n            position: 'absolute',\n            top: '16px',\n            right: '16px',\n            background: 'none',\n            border: 'none',\n            fontSize: '24px',\n            cursor: 'pointer',\n            color: '#666',\n            width: '32px',\n            height: '32px',\n            display: 'flex',\n            alignItems: 'center',\n            justifyContent: 'center',\n            borderRadius: '50%',\n            transition: 'all 0.2s ease'\n          }}\n          onMouseEnter={(e) => {\n            e.currentTarget.style.backgroundColor = '#f0f0f0'\n          }}\n          onMouseLeave={(e) => {\n            e.currentTarget.style.backgroundColor = 'transparent'\n          }}\n        >\n          ×\n        </button>\n        \n        <h2 style={{\n          margin: '0 0 24px 0',\n          color: '#333',\n          fontSize: '24px',\n          fontWeight: '600'\n        }}>\n          Create Blog\n        </h2>\n        \n        <form onSubmit={handleSubmit}>\n          <div style={{ marginBottom: '16px' }}>\n            <label style={{\n              display: 'block',\n              marginBottom: '8px',\n              fontWeight: '500',\n              color: '#333'\n            }}>\n              Title\n            </label>\n            <input\n              type=\"text\"\n              value={title}\n              onChange={(e) => setTitle(e.target.value)}\n              style={{\n                width: '100%',\n                padding: '12px',\n                border: '2px solid #e1e5e9',\n                borderRadius: '8px',\n                fontSize: '16px',\n                boxSizing: 'border-box',\n                transition: 'border-color 0.2s ease'\n              }}\n              onFocus={(e) => {\n                e.currentTarget.style.borderColor = '#4a90e2'\n              }}\n              onBlur={(e) => {\n                e.currentTarget.style.borderColor = '#e1e5e9'\n              }}\n              required\n            />\n          </div>\n          \n          <div style={{ marginBottom: '24px' }}>\n            <label style={{\n              display: 'block',\n              marginBottom: '8px',\n              fontWeight: '500',\n              color: '#333'\n            }}>\n              Detail\n            </label>\n            <textarea\n              value={detail}\n              onChange={(e) => setDetail(e.target.value)}\n              style={{\n                width: '100%',\n                padding: '12px',\n                border: '2px solid #e1e5e9',\n                borderRadius: '8px',\n                fontSize: '16px',\n                minHeight: '120px',\n                resize: 'vertical',\n                boxSizing: 'border-box',\n                transition: 'border-color 0.2s ease'\n              }}\n              onFocus={(e) => {\n                e.currentTarget.style.borderColor = '#4a90e2'\n              }}\n              onBlur={(e) => {\n                e.currentTarget.style.borderColor = '#e1e5e9'\n              }}\n              required\n            />\n          </div>\n          \n          <div style={{ display: 'flex', gap: '12px', justifyContent: 'flex-end' }}>\n            <button\n              type=\"button\"\n              onClick={toggleForm}\n              style={{\n                padding: '12px 24px',\n                border: '2px solid #e1e5e9',\n                borderRadius: '8px',\n                backgroundColor: 'white',\n                color: '#666',\n                cursor: 'pointer',\n                fontSize: '16px',\n                fontWeight: '500',\n                transition: 'all 0.2s ease'\n              }}\n              onMouseEnter={(e) => {\n                e.currentTarget.style.backgroundColor = '#f8f9fa'\n              }}\n              onMouseLeave={(e) => {\n                e.currentTarget.style.backgroundColor = 'white'\n              }}\n            >\n              Cancel\n            </button>\n            <button\n              type=\"submit\"\n              style={{\n                padding: '12px 24px',\n                border: 'none',\n                borderRadius: '8px',\n                backgroundColor: '#4a90e2',\n                color: 'white',\n                cursor: 'pointer',\n                fontSize: '16px',\n                fontWeight: '500',\n                transition: 'all 0.2s ease'\n              }}\n              onMouseEnter={(e) => {\n                e.currentTarget.style.backgroundColor = '#357abd'\n              }}\n              onMouseLeave={(e) => {\n                e.currentTarget.style.backgroundColor = '#4a90e2'\n              }}\n            >\n              Add Blog\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm\n```"
        },
        {
          "type": "text",
          "text": "```components/BlogList.tsx\nimport React from 'react'\nimport useBlogStore from '../stores/blog'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogListProps {\n  blogs: BlogItem[]\n}\n\nfunction BlogList({ blogs }: BlogListProps) {\n  const { selectedBlogIndex, selectBlog } = useBlogStore()\n\n  return (\n    <div style={{ \n      width: '300px', \n      height: '100%', \n      overflowY: 'auto',\n      border: '1px solid #e1e5e9',\n      borderRadius: '8px',\n      backgroundColor: '#ffffff',\n      boxShadow: '0 2px 8px rgba(0, 0, 0, 0.1)'\n    }}>\n      {blogs.map((blog, index) => (\n        <div\n          key={index}\n          className=\"list-item\"\n          onClick={() => selectBlog(index)}\n          style={{\n            height: '40px',\n            boxSizing: 'border-box',\n            border: 'none',\n            borderBottom: index < blogs.length - 1 ? '1px solid #e1e5e9' : 'none',\n            padding: '10px 16px',\n            display: 'flex',\n            alignItems: 'center',\n            cursor: 'pointer',\n            backgroundColor: selectedBlogIndex === index ? '#4a90e2' : '#ffffff',\n            color: selectedBlogIndex === index ? '#ffffff' : '#333333',\n            transition: 'all 0.2s ease',\n            fontSize: '14px',\n            fontWeight: selectedBlogIndex === index ? '600' : '400'\n          }}\n          onMouseEnter={(e) => {\n            if (selectedBlogIndex !== index) {\n              e.currentTarget.style.backgroundColor = '#f8f9fa'\n            }\n          }}\n          onMouseLeave={(e) => {\n            if (selectedBlogIndex !== index) {\n              e.currentTarget.style.backgroundColor = '#ffffff'\n            }\n          }}\n        >\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList\n```"
        },
        {
          "type": "text",
          "text": "```components/Header.tsx\nimport React from 'react'\nimport useBlogStore from '../stores/blog'\n\nfunction Header() {\n  const { toggleForm } = useBlogStore()\n\n  return (\n    <header style={{ \n      backgroundColor: '#4a90e2', \n      color: 'white', \n      padding: '20px', \n      textAlign: 'center',\n      position: 'relative'\n    }}>\n      <h1>Hello Blog</h1>\n      <button\n        onClick={toggleForm}\n        style={{\n          position: 'absolute',\n          right: '20px',\n          top: '50%',\n          transform: 'translateY(-50%)',\n          padding: '12px 24px',\n          border: 'none',\n          borderRadius: '8px',\n          backgroundColor: '#357abd',\n          color: 'white',\n          cursor: 'pointer',\n          fontSize: '16px',\n          fontWeight: '500',\n          transition: 'all 0.2s ease',\n          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)'\n        }}\n        onMouseEnter={(e) => {\n          e.currentTarget.style.backgroundColor = '#2c5f8e'\n          e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'\n        }}\n        onMouseLeave={(e) => {\n          e.currentTarget.style.backgroundColor = '#357abd'\n          e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'\n        }}\n      >\n        Add Blog\n      </button>\n    </header>\n  )\n}\n\nexport default Header\n```"
        },
        {
          "type": "text",
          "text": "```components/Main.tsx\nimport React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport useBlogStore from '../stores/blog'\n\nfunction Main() {\n  const { blogs, selectedBlogIndex } = useBlogStore()\n  const selectedBlog = blogs[selectedBlogIndex]\n\n  return (\n    <main style={{ \n      flex: 1, \n      padding: '20px', \n      display: 'flex', \n      flexDirection: 'row', \n      alignItems: 'flex-start',\n      gap: '20px'\n    }}>\n      <BlogList blogs={blogs} />\n      <div style={{ flex: 1 }}>\n        <Blog title={selectedBlog?.title || ''} detail={selectedBlog?.detail || ''} />\n      </div>\n    </main>\n  )\n}\n\nexport default Main\n```"
        },
        {
          "type": "text",
          "text": "```index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)\n```"
        },
        {
          "type": "text",
          "text": "```stores/blog.ts\nimport { create } from 'zustand'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogStore {\n  blogs: BlogItem[]\n  selectedBlogIndex: number\n  formVisible: boolean\n  selectBlog: (index: number) => void\n  toggleForm: () => void\n  addBlog: (blog: BlogItem) => void\n}\n\nconst useBlogStore = create<BlogStore>((set) => ({\n  blogs: [\n    { title: 'Morning', detail: 'Morning My Friends' },\n    { title: 'Travel', detail: 'I love traveling!' }\n  ],\n  selectedBlogIndex: 0,\n  formVisible: false,\n  selectBlog: (index: number) => set({ selectedBlogIndex: index }),\n  toggleForm: () => set((state) => ({ formVisible: !state.formVisible })),\n  addBlog: (blog: BlogItem) => set((state) => ({ \n    blogs: [...state.blogs, blog],\n    formVisible: false\n  }))\n}))\n\nexport default useBlogStore\n```"
        },
        {
          "type": "text",
          "text": "1) An API is prepared, here is the docs of API:\nGET /api/blogs\n<response_definition>\n  interface Response {\n    blogs: { title: string; detail:string; }[];\n  }\n</response_definition>\n<response_example>\n{\n    blogs: [\n      { title: 'XXX', detail: 'XXX' },\n    ],\n  }\n</response_example>\n2) In stores/blog.ts, add an async function to fetch data from API and update the blog list data in the store.\n3) When App.tsx mounted, call the fetch function to start fetching blogs.\n4) When API is fetching, show 'Blog is loading' in App.tsx\n5) Notice: When Initial Blog is fetching, Header is always visible but 'Add Blog' button should be disabled.\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
}
```

## Response
```typescript
stores/blog.ts
import { create } from 'zustand'

interface BlogItem {
  title: string
  detail: string
}

interface BlogStore {
  blogs: BlogItem[]
  selectedBlogIndex: number
  formVisible: boolean
  isLoading: boolean
  selectBlog: (index: number) => void
  toggleForm: () => void
  addBlog: (blog: BlogItem) => void
  fetchBlogs: () => Promise<void>
}

const useBlogStore = create<BlogStore>((set) => ({
  blogs: [],
  selectedBlogIndex: 0,
  formVisible: false,
  isLoading: false,
  selectBlog: (index: number) => set({ selectedBlogIndex: index }),
  toggleForm: () => set((state) => ({ formVisible: !state.formVisible })),
  addBlog: (blog: BlogItem) => set((state) => ({ 
    blogs: [...state.blogs, blog],
    formVisible: false
  })),
  fetchBlogs: async () => {
    set({ isLoading: true })
    try {
      const response = await fetch('/api/blogs')
      const data = await response.json()
      set({ 
        blogs: data.blogs,
        selectedBlogIndex: data.blogs.length > 0 ? 0 : -1,
        isLoading: false
      })
    } catch (error) {
      console.error('Failed to fetch blogs:', error)
      set({ isLoading: false })
    }
  }
}))

export default useBlogStore
```

```tsx
App.tsx
import React, { useEffect } from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'
import useBlogStore from './stores/blog'

function App() {
  const { fetchBlogs, isLoading } = useBlogStore()

  useEffect(() => {
    fetchBlogs()
  }, [fetchBlogs])

  return (
    <div className="App">
      <Header />
      {isLoading ? (
        <div style={{
          flex: 1,
          display: 'flex',
          justifyContent: 'center',
          alignItems: 'center',
          fontSize: '18px',
          color: '#666'
        }}>
          Blog is loading
        </div>
      ) : (
        <Main />
      )}
      <BlogForm />
    </div>
  )
}

export default App
```

```tsx
components/Header.tsx
import React from 'react'
import useBlogStore from '../stores/blog'

function Header() {
  const { toggleForm, isLoading } = useBlogStore()

  return (
    <header style={{ 
      backgroundColor: '#4a90e2', 
      color: 'white', 
      padding: '20px', 
      textAlign: 'center',
      position: 'relative'
    }}>
      <h1>Hello Blog</h1>
      <button
        onClick={toggleForm}
        disabled={isLoading}
        style={{
          position: 'absolute',
          right: '20px',
          top: '50%',
          transform: 'translateY(-50%)',
          padding: '12px 24px',
          border: 'none',
          borderRadius: '8px',
          backgroundColor: isLoading ? '#ccc' : '#357abd',
          color: 'white',
          cursor: isLoading ? 'not-allowed' : 'pointer',
          fontSize: '16px',
          fontWeight: '500',
          transition: 'all 0.2s ease',
          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)',
          opacity: isLoading ? 0.6 : 1
        }}
        onMouseEnter={(e) => {
          if (!isLoading) {
            e.currentTarget.style.backgroundColor = '#2c5f8e'
            e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'
          }
        }}
        onMouseLeave={(e) => {
          if (!isLoading) {
            e.currentTarget.style.backgroundColor = '#357abd'
            e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'
          }
        }}
      >
        Add Blog
      </button>
    </header>
  )
}

export default Header
```
# task-6 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```._dist\n\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��\n```"
        },
        {
          "type": "text",
          "text": "```App.css\nbody {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  display: flex;\n  flex-direction: column;\n  height: 100vh;\n}\n```"
        },
        {
          "type": "text",
          "text": "```App.tsx\nimport React, { useEffect } from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\nimport useBlogStore from './stores/blog'\n\nfunction App() {\n  const { fetchBlogs, isLoading } = useBlogStore()\n\n  useEffect(() => {\n    fetchBlogs()\n  }, [fetchBlogs])\n\n  return (\n    <div className=\"App\">\n      <Header />\n      {isLoading ? (\n        <div style={{\n          flex: 1,\n          display: 'flex',\n          justifyContent: 'center',\n          alignItems: 'center',\n          fontSize: '18px',\n          color: '#666'\n        }}>\n          Blog is loading\n        </div>\n      ) : (\n        <Main />\n      )}\n      <BlogForm />\n    </div>\n  )\n}\n\nexport default App\n```"
        },
        {
          "type": "text",
          "text": "```components/Blog.tsx\nimport React from 'react'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  return (\n    <div>\n      <h2 className=\"blog-title\" style={{ width: 'fit-content', fontSize: '24px' }}>{title}</h2>\n      <p>{detail}</p>\n    </div>\n  )\n}\n\nexport default Blog\n```"
        },
        {
          "type": "text",
          "text": "```components/BlogForm.tsx\nimport React, { useState } from 'react'\nimport useBlogStore from '../stores/blog'\n\nfunction BlogForm() {\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n  const { formVisible, toggleForm, addBlog } = useBlogStore()\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    if (title.trim() && detail.trim()) {\n      addBlog({ title: title.trim(), detail: detail.trim() })\n      setTitle('')\n      setDetail('')\n    }\n  }\n\n  if (!formVisible) return null\n\n  return (\n    <div style={{\n      position: 'fixed',\n      top: 0,\n      left: 0,\n      width: '100%',\n      height: '100%',\n      backgroundColor: 'rgba(0, 0, 0, 0.5)',\n      display: 'flex',\n      justifyContent: 'center',\n      alignItems: 'center',\n      zIndex: 1000\n    }}>\n      <div style={{\n        backgroundColor: 'white',\n        borderRadius: '12px',\n        padding: '24px',\n        width: '90%',\n        maxWidth: '500px',\n        position: 'relative',\n        boxShadow: '0 8px 32px rgba(0, 0, 0, 0.2)'\n      }}>\n        <button \n          className=\"close-btn\"\n          onClick={toggleForm}\n          style={{\n            position: 'absolute',\n            top: '16px',\n            right: '16px',\n            background: 'none',\n            border: 'none',\n            fontSize: '24px',\n            cursor: 'pointer',\n            color: '#666',\n            width: '32px',\n            height: '32px',\n            display: 'flex',\n            alignItems: 'center',\n            justifyContent: 'center',\n            borderRadius: '50%',\n            transition: 'all 0.2s ease'\n          }}\n          onMouseEnter={(e) => {\n            e.currentTarget.style.backgroundColor = '#f0f0f0'\n          }}\n          onMouseLeave={(e) => {\n            e.currentTarget.style.backgroundColor = 'transparent'\n          }}\n        >\n          ×\n        </button>\n        \n        <h2 style={{\n          margin: '0 0 24px 0',\n          color: '#333',\n          fontSize: '24px',\n          fontWeight: '600'\n        }}>\n          Create Blog\n        </h2>\n        \n        <form onSubmit={handleSubmit}>\n          <div style={{ marginBottom: '16px' }}>\n            <label style={{\n              display: 'block',\n              marginBottom: '8px',\n              fontWeight: '500',\n              color: '#333'\n            }}>\n              Title\n            </label>\n            <input\n              type=\"text\"\n              value={title}\n              onChange={(e) => setTitle(e.target.value)}\n              style={{\n                width: '100%',\n                padding: '12px',\n                border: '2px solid #e1e5e9',\n                borderRadius: '8px',\n                fontSize: '16px',\n                boxSizing: 'border-box',\n                transition: 'border-color 0.2s ease'\n              }}\n              onFocus={(e) => {\n                e.currentTarget.style.borderColor = '#4a90e2'\n              }}\n              onBlur={(e) => {\n                e.currentTarget.style.borderColor = '#e1e5e9'\n              }}\n              required\n            />\n          </div>\n          \n          <div style={{ marginBottom: '24px' }}>\n            <label style={{\n              display: 'block',\n              marginBottom: '8px',\n              fontWeight: '500',\n              color: '#333'\n            }}>\n              Detail\n            </label>\n            <textarea\n              value={detail}\n              onChange={(e) => setDetail(e.target.value)}\n              style={{\n                width: '100%',\n                padding: '12px',\n                border: '2px solid #e1e5e9',\n                borderRadius: '8px',\n                fontSize: '16px',\n                minHeight: '120px',\n                resize: 'vertical',\n                boxSizing: 'border-box',\n                transition: 'border-color 0.2s ease'\n              }}\n              onFocus={(e) => {\n                e.currentTarget.style.borderColor = '#4a90e2'\n              }}\n              onBlur={(e) => {\n                e.currentTarget.style.borderColor = '#e1e5e9'\n              }}\n              required\n            />\n          </div>\n          \n          <div style={{ display: 'flex', gap: '12px', justifyContent: 'flex-end' }}>\n            <button\n              type=\"button\"\n              onClick={toggleForm}\n              style={{\n                padding: '12px 24px',\n                border: '2px solid #e1e5e9',\n                borderRadius: '8px',\n                backgroundColor: 'white',\n                color: '#666',\n                cursor: 'pointer',\n                fontSize: '16px',\n                fontWeight: '500',\n                transition: 'all 0.2s ease'\n              }}\n              onMouseEnter={(e) => {\n                e.currentTarget.style.backgroundColor = '#f8f9fa'\n              }}\n              onMouseLeave={(e) => {\n                e.currentTarget.style.backgroundColor = 'white'\n              }}\n            >\n              Cancel\n            </button>\n            <button\n              type=\"submit\"\n              style={{\n                padding: '12px 24px',\n                border: 'none',\n                borderRadius: '8px',\n                backgroundColor: '#4a90e2',\n                color: 'white',\n                cursor: 'pointer',\n                fontSize: '16px',\n                fontWeight: '500',\n                transition: 'all 0.2s ease'\n              }}\n              onMouseEnter={(e) => {\n                e.currentTarget.style.backgroundColor = '#357abd'\n              }}\n              onMouseLeave={(e) => {\n                e.currentTarget.style.backgroundColor = '#4a90e2'\n              }}\n            >\n              Add Blog\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm\n```"
        },
        {
          "type": "text",
          "text": "```components/BlogList.tsx\nimport React from 'react'\nimport useBlogStore from '../stores/blog'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogListProps {\n  blogs: BlogItem[]\n}\n\nfunction BlogList({ blogs }: BlogListProps) {\n  const { selectedBlogIndex, selectBlog } = useBlogStore()\n\n  return (\n    <div style={{ \n      width: '300px', \n      height: '100%', \n      overflowY: 'auto',\n      border: '1px solid #e1e5e9',\n      borderRadius: '8px',\n      backgroundColor: '#ffffff',\n      boxShadow: '0 2px 8px rgba(0, 0, 0, 0.1)'\n    }}>\n      {blogs.map((blog, index) => (\n        <div\n          key={index}\n          className=\"list-item\"\n          onClick={() => selectBlog(index)}\n          style={{\n            height: '40px',\n            boxSizing: 'border-box',\n            border: 'none',\n            borderBottom: index < blogs.length - 1 ? '1px solid #e1e5e9' : 'none',\n            padding: '10px 16px',\n            display: 'flex',\n            alignItems: 'center',\n            cursor: 'pointer',\n            backgroundColor: selectedBlogIndex === index ? '#4a90e2' : '#ffffff',\n            color: selectedBlogIndex === index ? '#ffffff' : '#333333',\n            transition: 'all 0.2s ease',\n            fontSize: '14px',\n            fontWeight: selectedBlogIndex === index ? '600' : '400'\n          }}\n          onMouseEnter={(e) => {\n            if (selectedBlogIndex !== index) {\n              e.currentTarget.style.backgroundColor = '#f8f9fa'\n            }\n          }}\n          onMouseLeave={(e) => {\n            if (selectedBlogIndex !== index) {\n              e.currentTarget.style.backgroundColor = '#ffffff'\n            }\n          }}\n        >\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList\n```"
        },
        {
          "type": "text",
          "text": "```components/Header.tsx\nimport React from 'react'\nimport useBlogStore from '../stores/blog'\n\nfunction Header() {\n  const { toggleForm, isLoading } = useBlogStore()\n\n  return (\n    <header style={{ \n      backgroundColor: '#4a90e2', \n      color: 'white', \n      padding: '20px', \n      textAlign: 'center',\n      position: 'relative'\n    }}>\n      <h1>Hello Blog</h1>\n      <button\n        onClick={toggleForm}\n        disabled={isLoading}\n        style={{\n          position: 'absolute',\n          right: '20px',\n          top: '50%',\n          transform: 'translateY(-50%)',\n          padding: '12px 24px',\n          border: 'none',\n          borderRadius: '8px',\n          backgroundColor: isLoading ? '#ccc' : '#357abd',\n          color: 'white',\n          cursor: isLoading ? 'not-allowed' : 'pointer',\n          fontSize: '16px',\n          fontWeight: '500',\n          transition: 'all 0.2s ease',\n          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)',\n          opacity: isLoading ? 0.6 : 1\n        }}\n        onMouseEnter={(e) => {\n          if (!isLoading) {\n            e.currentTarget.style.backgroundColor = '#2c5f8e'\n            e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'\n          }\n        }}\n        onMouseLeave={(e) => {\n          if (!isLoading) {\n            e.currentTarget.style.backgroundColor = '#357abd'\n            e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'\n          }\n        }}\n      >\n        Add Blog\n      </button>\n    </header>\n  )\n}\n\nexport default Header\n```"
        },
        {
          "type": "text",
          "text": "```components/Main.tsx\nimport React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport useBlogStore from '../stores/blog'\n\nfunction Main() {\n  const { blogs, selectedBlogIndex } = useBlogStore()\n  const selectedBlog = blogs[selectedBlogIndex]\n\n  return (\n    <main style={{ \n      flex: 1, \n      padding: '20px', \n      display: 'flex', \n      flexDirection: 'row', \n      alignItems: 'flex-start',\n      gap: '20px'\n    }}>\n      <BlogList blogs={blogs} />\n      <div style={{ flex: 1 }}>\n        <Blog title={selectedBlog?.title || ''} detail={selectedBlog?.detail || ''} />\n      </div>\n    </main>\n  )\n}\n\nexport default Main\n```"
        },
        {
          "type": "text",
          "text": "```index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)\n```"
        },
        {
          "type": "text",
          "text": "```stores/blog.ts\nimport { create } from 'zustand'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogStore {\n  blogs: BlogItem[]\n  selectedBlogIndex: number\n  formVisible: boolean\n  isLoading: boolean\n  selectBlog: (index: number) => void\n  toggleForm: () => void\n  addBlog: (blog: BlogItem) => void\n  fetchBlogs: () => Promise<void>\n}\n\nconst useBlogStore = create<BlogStore>((set) => ({\n  blogs: [],\n  selectedBlogIndex: 0,\n  formVisible: false,\n  isLoading: false,\n  selectBlog: (index: number) => set({ selectedBlogIndex: index }),\n  toggleForm: () => set((state) => ({ formVisible: !state.formVisible })),\n  addBlog: (blog: BlogItem) => set((state) => ({ \n    blogs: [...state.blogs, blog],\n    formVisible: false\n  })),\n  fetchBlogs: async () => {\n    set({ isLoading: true })\n    try {\n      const response = await fetch('/api/blogs')\n      const data = await response.json()\n      set({ \n        blogs: data.blogs,\n        selectedBlogIndex: data.blogs.length > 0 ? 0 : -1,\n        isLoading: false\n      })\n    } catch (error) {\n      console.error('Failed to fetch blogs:', error)\n      set({ isLoading: false })\n    }\n  }\n}))\n\nexport default useBlogStore\n```"
        },
        {
          "type": "text",
          "text": "1) Add appealing Form with label (label[htmlFor=\"title\"], label[htmlFor=\"detail\"]) in BlogForm to input title and detail; BlogForm can be submitted by button (.submit-btn); \n2) When submitted, append this Blog to BlogList, and set this Blog as selected.\n3) Use Zustand to append form data to blogs. \n4) Check title duplication when submit clicked. When title is duplicated, stop submitting and show a red border around the input field.\n5) Add a span(.blog-list-len) near 'Hello Blog' in Header.tsx to show the length of blogs\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
}
```

## Response
```tsx
components/BlogForm.tsx
import React, { useState, useEffect } from 'react'
import useBlogStore from '../stores/blog'

function BlogForm() {
  const [title, setTitle] = useState('')
  const [detail, setDetail] = useState('')
  const [titleError, setTitleError] = useState(false)
  const { formVisible, toggleForm, addBlog, blogs } = useBlogStore()

  useEffect(() => {
    if (!formVisible) {
      setTitle('')
      setDetail('')
      setTitleError(false)
    }
  }, [formVisible])

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    
    const trimmedTitle = title.trim()
    const trimmedDetail = detail.trim()
    
    if (trimmedTitle && trimmedDetail) {
      const isDuplicate = blogs.some(blog => blog.title.toLowerCase() === trimmedTitle.toLowerCase())
      
      if (isDuplicate) {
        setTitleError(true)
        return
      }
      
      addBlog({ title: trimmedTitle, detail: trimmedDetail })
      setTitle('')
      setDetail('')
      setTitleError(false)
    }
  }

  const handleTitleChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    setTitle(e.target.value)
    if (titleError) {
      setTitleError(false)
    }
  }

  if (!formVisible) return null

  return (
    <div style={{
      position: 'fixed',
      top: 0,
      left: 0,
      width: '100%',
      height: '100%',
      backgroundColor: 'rgba(0, 0, 0, 0.5)',
      display: 'flex',
      justifyContent: 'center',
      alignItems: 'center',
      zIndex: 1000
    }}>
      <div style={{
        backgroundColor: 'white',
        borderRadius: '12px',
        padding: '24px',
        width: '90%',
        maxWidth: '500px',
        position: 'relative',
        boxShadow: '0 8px 32px rgba(0, 0, 0, 0.2)'
      }}>
        <button 
          className="close-btn"
          onClick={toggleForm}
          style={{
            position: 'absolute',
            top: '16px',
            right: '16px',
            background: 'none',
            border: 'none',
            fontSize: '24px',
            cursor: 'pointer',
            color: '#666',
            width: '32px',
            height: '32px',
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center',
            borderRadius: '50%',
            transition: 'all 0.2s ease'
          }}
          onMouseEnter={(e) => {
            e.currentTarget.style.backgroundColor = '#f0f0f0'
          }}
          onMouseLeave={(e) => {
            e.currentTarget.style.backgroundColor = 'transparent'
          }}
        >
          ×
        </button>
        
        <h2 style={{
          margin: '0 0 24px 0',
          color: '#333',
          fontSize: '24px',
          fontWeight: '600'
        }}>
          Create Blog
        </h2>
        
        <form onSubmit={handleSubmit}>
          <div style={{ marginBottom: '16px' }}>
            <label 
              htmlFor="title"
              style={{
                display: 'block',
                marginBottom: '8px',
                fontWeight: '500',
                color: '#333'
              }}
            >
              Title
            </label>
            <input
              id="title"
              type="text"
              value={title}
              onChange={handleTitleChange}
              style={{
                width: '100%',
                padding: '12px',
                border: titleError ? '2px solid #ff4757' : '2px solid #e1e5e9',
                borderRadius: '8px',
                fontSize: '16px',
                boxSizing: 'border-box',
                transition: 'border-color 0.2s ease'
              }}
              onFocus={(e) => {
                if (!titleError) {
                  e.currentTarget.style.borderColor = '#4a90e2'
                }
              }}
              onBlur={(e) => {
                if (!titleError) {
                  e.currentTarget.style.borderColor = '#e1e5e9'
                }
              }}
              required
            />
            {titleError && (
              <span style={{
                color: '#ff4757',
                fontSize: '14px',
                marginTop: '4px',
                display: 'block'
              }}>
                A blog with this title already exists
              </span>
            )}
          </div>
          
          <div style={{ marginBottom: '24px' }}>
            <label 
              htmlFor="detail"
              style={{
                display: 'block',
                marginBottom: '8px',
                fontWeight: '500',
                color: '#333'
              }}
            >
              Detail
            </label>
            <textarea
              id="detail"
              value={detail}
              onChange={(e) => setDetail(e.target.value)}
              style={{
                width: '100%',
                padding: '12px',
                border: '2px solid #e1e5e9',
                borderRadius: '8px',
                fontSize: '16px',
                minHeight: '120px',
                resize: 'vertical',
                boxSizing: 'border-box',
                transition: 'border-color 0.2s ease'
              }}
              onFocus={(e) => {
                e.currentTarget.style.borderColor = '#4a90e2'
              }}
              onBlur={(e) => {
                e.currentTarget.style.borderColor = '#e1e5e9'
              }}
              required
            />
          </div>
          
          <div style={{ display: 'flex', gap: '12px', justifyContent: 'flex-end' }}>
            <button
              type="button"
              onClick={toggleForm}
              style={{
                padding: '12px 24px',
                border: '2px solid #e1e5e9',
                borderRadius: '8px',
                backgroundColor: 'white',
                color: '#666',
                cursor: 'pointer',
                fontSize: '16px',
                fontWeight: '500',
                transition: 'all 0.2s ease'
              }}
              onMouseEnter={(e) => {
                e.currentTarget.style.backgroundColor = '#f8f9fa'
              }}
              onMouseLeave={(e) => {
                e.currentTarget.style.backgroundColor = 'white'
              }}
            >
              Cancel
            </button>
            <button
              type="submit"
              className="submit-btn"
              style={{
                padding: '12px 24px',
                border: 'none',
                borderRadius: '8px',
                backgroundColor: '#4a90e2',
                color: 'white',
                cursor: 'pointer',
                fontSize: '16px',
                fontWeight: '500',
                transition: 'all 0.2s ease'
              }}
              onMouseEnter={(e) => {
                e.currentTarget.style.backgroundColor = '#357abd'
              }}
              onMouseLeave={(e) => {
                e.currentTarget.style.backgroundColor = '#4a90e2'
              }}
            >
              Add Blog
            </button>
          </div>
        </form>
      </div>
    </div>
  )
}

export default BlogForm
```

```tsx
components/Header.tsx
import React from 'react'
import useBlogStore from '../stores/blog'

function Header() {
  const { toggleForm, isLoading, blogs } = useBlogStore()

  return (
    <header style={{ 
      backgroundColor: '#4a90e2', 
      color: 'white', 
      padding: '20px', 
      textAlign: 'center',
      position: 'relative'
    }}>
      <h1>
        Hello Blog 
        <span className="blog-list-len" style={{
          marginLeft: '10px',
          fontSize: '18px',
          fontWeight: '400',
          opacity: 0.8
        }}>
          ({blogs.length})
        </span>
      </h1>
      <button
        onClick={toggleForm}
        disabled={isLoading}
        style={{
          position: 'absolute',
          right: '20px',
          top: '50%',
          transform: 'translateY(-50%)',
          padding: '12px 24px',
          border: 'none',
          borderRadius: '8px',
          backgroundColor: isLoading ? '#ccc' : '#357abd',
          color: 'white',
          cursor: isLoading ? 'not-allowed' : 'pointer',
          fontSize: '16px',
          fontWeight: '500',
          transition: 'all 0.2s ease',
          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)',
          opacity: isLoading ? 0.6 : 1
        }}
        onMouseEnter={(e) => {
          if (!isLoading) {
            e.currentTarget.style.backgroundColor = '#2c5f8e'
            e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'
          }
        }}
        onMouseLeave={(e) => {
          if (!isLoading) {
            e.currentTarget.style.backgroundColor = '#357abd'
            e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'
          }
        }}
      >
        Add Blog
      </button>
    </header>
  )
}

export default Header
```

```ts
stores/blog.ts
import { create } from 'zustand'

interface BlogItem {
  title: string
  detail: string
}

interface BlogStore {
  blogs: BlogItem[]
  selectedBlogIndex: number
  formVisible: boolean
  isLoading: boolean
  selectBlog: (index: number) => void
  toggleForm: () => void
  addBlog: (blog: BlogItem) => void
  fetchBlogs: () => Promise<void>
}

const useBlogStore = create<BlogStore>((set, get) => ({
  blogs: [],
  selectedBlogIndex: 0,
  formVisible: false,
  isLoading: false,
  selectBlog: (index: number) => set({ selectedBlogIndex: index }),
  toggleForm: () => set((state) => ({ formVisible: !state.formVisible })),
  addBlog: (blog: BlogItem) => set((state) => { 
    const newBlogs = [...state.blogs, blog]
    return {
      blogs: newBlogs,
      selectedBlogIndex: newBlogs.length - 1,
      formVisible: false
    }
  }),
  fetchBlogs: async () => {
    set({ isLoading: true })
    try {
      const response = await fetch('/api/blogs')
      const data = await response.json()
      set({ 
        blogs: data.blogs,
        selectedBlogIndex: data.blogs.length > 0 ? 0 : -1,
        isLoading: false
      })
    } catch (error) {
      console.error('Failed to fetch blogs:', error)
      set({ isLoading: false })
    }
  }
}))

export default useBlogStore
```
# task-7 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```._dist\n\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��\n```"
        },
        {
          "type": "text",
          "text": "```App.css\nbody {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  display: flex;\n  flex-direction: column;\n  height: 100vh;\n}\n```"
        },
        {
          "type": "text",
          "text": "```App.tsx\nimport React, { useEffect } from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\nimport useBlogStore from './stores/blog'\n\nfunction App() {\n  const { fetchBlogs, isLoading } = useBlogStore()\n\n  useEffect(() => {\n    fetchBlogs()\n  }, [fetchBlogs])\n\n  return (\n    <div className=\"App\">\n      <Header />\n      {isLoading ? (\n        <div style={{\n          flex: 1,\n          display: 'flex',\n          justifyContent: 'center',\n          alignItems: 'center',\n          fontSize: '18px',\n          color: '#666'\n        }}>\n          Blog is loading\n        </div>\n      ) : (\n        <Main />\n      )}\n      <BlogForm />\n    </div>\n  )\n}\n\nexport default App\n```"
        },
        {
          "type": "text",
          "text": "```components/Blog.tsx\nimport React from 'react'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  return (\n    <div>\n      <h2 className=\"blog-title\" style={{ width: 'fit-content', fontSize: '24px' }}>{title}</h2>\n      <p>{detail}</p>\n    </div>\n  )\n}\n\nexport default Blog\n```"
        },
        {
          "type": "text",
          "text": "```components/BlogForm.tsx\nimport React, { useState, useEffect } from 'react'\nimport useBlogStore from '../stores/blog'\n\nfunction BlogForm() {\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n  const [titleError, setTitleError] = useState(false)\n  const { formVisible, toggleForm, addBlog, blogs } = useBlogStore()\n\n  useEffect(() => {\n    if (!formVisible) {\n      setTitle('')\n      setDetail('')\n      setTitleError(false)\n    }\n  }, [formVisible])\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    \n    const trimmedTitle = title.trim()\n    const trimmedDetail = detail.trim()\n    \n    if (trimmedTitle && trimmedDetail) {\n      const isDuplicate = blogs.some(blog => blog.title.toLowerCase() === trimmedTitle.toLowerCase())\n      \n      if (isDuplicate) {\n        setTitleError(true)\n        return\n      }\n      \n      addBlog({ title: trimmedTitle, detail: trimmedDetail })\n      setTitle('')\n      setDetail('')\n      setTitleError(false)\n    }\n  }\n\n  const handleTitleChange = (e: React.ChangeEvent<HTMLInputElement>) => {\n    setTitle(e.target.value)\n    if (titleError) {\n      setTitleError(false)\n    }\n  }\n\n  if (!formVisible) return null\n\n  return (\n    <div style={{\n      position: 'fixed',\n      top: 0,\n      left: 0,\n      width: '100%',\n      height: '100%',\n      backgroundColor: 'rgba(0, 0, 0, 0.5)',\n      display: 'flex',\n      justifyContent: 'center',\n      alignItems: 'center',\n      zIndex: 1000\n    }}>\n      <div style={{\n        backgroundColor: 'white',\n        borderRadius: '12px',\n        padding: '24px',\n        width: '90%',\n        maxWidth: '500px',\n        position: 'relative',\n        boxShadow: '0 8px 32px rgba(0, 0, 0, 0.2)'\n      }}>\n        <button \n          className=\"close-btn\"\n          onClick={toggleForm}\n          style={{\n            position: 'absolute',\n            top: '16px',\n            right: '16px',\n            background: 'none',\n            border: 'none',\n            fontSize: '24px',\n            cursor: 'pointer',\n            color: '#666',\n            width: '32px',\n            height: '32px',\n            display: 'flex',\n            alignItems: 'center',\n            justifyContent: 'center',\n            borderRadius: '50%',\n            transition: 'all 0.2s ease'\n          }}\n          onMouseEnter={(e) => {\n            e.currentTarget.style.backgroundColor = '#f0f0f0'\n          }}\n          onMouseLeave={(e) => {\n            e.currentTarget.style.backgroundColor = 'transparent'\n          }}\n        >\n          ×\n        </button>\n        \n        <h2 style={{\n          margin: '0 0 24px 0',\n          color: '#333',\n          fontSize: '24px',\n          fontWeight: '600'\n        }}>\n          Create Blog\n        </h2>\n        \n        <form onSubmit={handleSubmit}>\n          <div style={{ marginBottom: '16px' }}>\n            <label \n              htmlFor=\"title\"\n              style={{\n                display: 'block',\n                marginBottom: '8px',\n                fontWeight: '500',\n                color: '#333'\n              }}\n            >\n              Title\n            </label>\n            <input\n              id=\"title\"\n              type=\"text\"\n              value={title}\n              onChange={handleTitleChange}\n              style={{\n                width: '100%',\n                padding: '12px',\n                border: titleError ? '2px solid #ff4757' : '2px solid #e1e5e9',\n                borderRadius: '8px',\n                fontSize: '16px',\n                boxSizing: 'border-box',\n                transition: 'border-color 0.2s ease'\n              }}\n              onFocus={(e) => {\n                if (!titleError) {\n                  e.currentTarget.style.borderColor = '#4a90e2'\n                }\n              }}\n              onBlur={(e) => {\n                if (!titleError) {\n                  e.currentTarget.style.borderColor = '#e1e5e9'\n                }\n              }}\n              required\n            />\n            {titleError && (\n              <span style={{\n                color: '#ff4757',\n                fontSize: '14px',\n                marginTop: '4px',\n                display: 'block'\n              }}>\n                A blog with this title already exists\n              </span>\n            )}\n          </div>\n          \n          <div style={{ marginBottom: '24px' }}>\n            <label \n              htmlFor=\"detail\"\n              style={{\n                display: 'block',\n                marginBottom: '8px',\n                fontWeight: '500',\n                color: '#333'\n              }}\n            >\n              Detail\n            </label>\n            <textarea\n              id=\"detail\"\n              value={detail}\n              onChange={(e) => setDetail(e.target.value)}\n              style={{\n                width: '100%',\n                padding: '12px',\n                border: '2px solid #e1e5e9',\n                borderRadius: '8px',\n                fontSize: '16px',\n                minHeight: '120px',\n                resize: 'vertical',\n                boxSizing: 'border-box',\n                transition: 'border-color 0.2s ease'\n              }}\n              onFocus={(e) => {\n                e.currentTarget.style.borderColor = '#4a90e2'\n              }}\n              onBlur={(e) => {\n                e.currentTarget.style.borderColor = '#e1e5e9'\n              }}\n              required\n            />\n          </div>\n          \n          <div style={{ display: 'flex', gap: '12px', justifyContent: 'flex-end' }}>\n            <button\n              type=\"button\"\n              onClick={toggleForm}\n              style={{\n                padding: '12px 24px',\n                border: '2px solid #e1e5e9',\n                borderRadius: '8px',\n                backgroundColor: 'white',\n                color: '#666',\n                cursor: 'pointer',\n                fontSize: '16px',\n                fontWeight: '500',\n                transition: 'all 0.2s ease'\n              }}\n              onMouseEnter={(e) => {\n                e.currentTarget.style.backgroundColor = '#f8f9fa'\n              }}\n              onMouseLeave={(e) => {\n                e.currentTarget.style.backgroundColor = 'white'\n              }}\n            >\n              Cancel\n            </button>\n            <button\n              type=\"submit\"\n              className=\"submit-btn\"\n              style={{\n                padding: '12px 24px',\n                border: 'none',\n                borderRadius: '8px',\n                backgroundColor: '#4a90e2',\n                color: 'white',\n                cursor: 'pointer',\n                fontSize: '16px',\n                fontWeight: '500',\n                transition: 'all 0.2s ease'\n              }}\n              onMouseEnter={(e) => {\n                e.currentTarget.style.backgroundColor = '#357abd'\n              }}\n              onMouseLeave={(e) => {\n                e.currentTarget.style.backgroundColor = '#4a90e2'\n              }}\n            >\n              Add Blog\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm\n```"
        },
        {
          "type": "text",
          "text": "```components/BlogList.tsx\nimport React from 'react'\nimport useBlogStore from '../stores/blog'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogListProps {\n  blogs: BlogItem[]\n}\n\nfunction BlogList({ blogs }: BlogListProps) {\n  const { selectedBlogIndex, selectBlog } = useBlogStore()\n\n  return (\n    <div style={{ \n      width: '300px', \n      height: '100%', \n      overflowY: 'auto',\n      border: '1px solid #e1e5e9',\n      borderRadius: '8px',\n      backgroundColor: '#ffffff',\n      boxShadow: '0 2px 8px rgba(0, 0, 0, 0.1)'\n    }}>\n      {blogs.map((blog, index) => (\n        <div\n          key={index}\n          className=\"list-item\"\n          onClick={() => selectBlog(index)}\n          style={{\n            height: '40px',\n            boxSizing: 'border-box',\n            border: 'none',\n            borderBottom: index < blogs.length - 1 ? '1px solid #e1e5e9' : 'none',\n            padding: '10px 16px',\n            display: 'flex',\n            alignItems: 'center',\n            cursor: 'pointer',\n            backgroundColor: selectedBlogIndex === index ? '#4a90e2' : '#ffffff',\n            color: selectedBlogIndex === index ? '#ffffff' : '#333333',\n            transition: 'all 0.2s ease',\n            fontSize: '14px',\n            fontWeight: selectedBlogIndex === index ? '600' : '400'\n          }}\n          onMouseEnter={(e) => {\n            if (selectedBlogIndex !== index) {\n              e.currentTarget.style.backgroundColor = '#f8f9fa'\n            }\n          }}\n          onMouseLeave={(e) => {\n            if (selectedBlogIndex !== index) {\n              e.currentTarget.style.backgroundColor = '#ffffff'\n            }\n          }}\n        >\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList\n```"
        },
        {
          "type": "text",
          "text": "```components/Header.tsx\nimport React from 'react'\nimport useBlogStore from '../stores/blog'\n\nfunction Header() {\n  const { toggleForm, isLoading, blogs } = useBlogStore()\n\n  return (\n    <header style={{ \n      backgroundColor: '#4a90e2', \n      color: 'white', \n      padding: '20px', \n      textAlign: 'center',\n      position: 'relative'\n    }}>\n      <h1>\n        Hello Blog \n        <span className=\"blog-list-len\" style={{\n          marginLeft: '10px',\n          fontSize: '18px',\n          fontWeight: '400',\n          opacity: 0.8\n        }}>\n          ({blogs.length})\n        </span>\n      </h1>\n      <button\n        onClick={toggleForm}\n        disabled={isLoading}\n        style={{\n          position: 'absolute',\n          right: '20px',\n          top: '50%',\n          transform: 'translateY(-50%)',\n          padding: '12px 24px',\n          border: 'none',\n          borderRadius: '8px',\n          backgroundColor: isLoading ? '#ccc' : '#357abd',\n          color: 'white',\n          cursor: isLoading ? 'not-allowed' : 'pointer',\n          fontSize: '16px',\n          fontWeight: '500',\n          transition: 'all 0.2s ease',\n          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)',\n          opacity: isLoading ? 0.6 : 1\n        }}\n        onMouseEnter={(e) => {\n          if (!isLoading) {\n            e.currentTarget.style.backgroundColor = '#2c5f8e'\n            e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'\n          }\n        }}\n        onMouseLeave={(e) => {\n          if (!isLoading) {\n            e.currentTarget.style.backgroundColor = '#357abd'\n            e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'\n          }\n        }}\n      >\n        Add Blog\n      </button>\n    </header>\n  )\n}\n\nexport default Header\n```"
        },
        {
          "type": "text",
          "text": "```components/Main.tsx\nimport React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport useBlogStore from '../stores/blog'\n\nfunction Main() {\n  const { blogs, selectedBlogIndex } = useBlogStore()\n  const selectedBlog = blogs[selectedBlogIndex]\n\n  return (\n    <main style={{ \n      flex: 1, \n      padding: '20px', \n      display: 'flex', \n      flexDirection: 'row', \n      alignItems: 'flex-start',\n      gap: '20px'\n    }}>\n      <BlogList blogs={blogs} />\n      <div style={{ flex: 1 }}>\n        <Blog title={selectedBlog?.title || ''} detail={selectedBlog?.detail || ''} />\n      </div>\n    </main>\n  )\n}\n\nexport default Main\n```"
        },
        {
          "type": "text",
          "text": "```index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)\n```"
        },
        {
          "type": "text",
          "text": "```stores/blog.ts\nimport { create } from 'zustand'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogStore {\n  blogs: BlogItem[]\n  selectedBlogIndex: number\n  formVisible: boolean\n  isLoading: boolean\n  selectBlog: (index: number) => void\n  toggleForm: () => void\n  addBlog: (blog: BlogItem) => void\n  fetchBlogs: () => Promise<void>\n}\n\nconst useBlogStore = create<BlogStore>((set, get) => ({\n  blogs: [],\n  selectedBlogIndex: 0,\n  formVisible: false,\n  isLoading: false,\n  selectBlog: (index: number) => set({ selectedBlogIndex: index }),\n  toggleForm: () => set((state) => ({ formVisible: !state.formVisible })),\n  addBlog: (blog: BlogItem) => set((state) => { \n    const newBlogs = [...state.blogs, blog]\n    return {\n      blogs: newBlogs,\n      selectedBlogIndex: newBlogs.length - 1,\n      formVisible: false\n    }\n  }),\n  fetchBlogs: async () => {\n    set({ isLoading: true })\n    try {\n      const response = await fetch('/api/blogs')\n      const data = await response.json()\n      set({ \n        blogs: data.blogs,\n        selectedBlogIndex: data.blogs.length > 0 ? 0 : -1,\n        isLoading: false\n      })\n    } catch (error) {\n      console.error('Failed to fetch blogs:', error)\n      set({ isLoading: false })\n    }\n  }\n}))\n\nexport default useBlogStore\n```"
        },
        {
          "type": "text",
          "text": "1) Add 'Delete' appealing red button (.delete-btn) in top&right of Blog.tsx to delete the selected blog.\n2) When blog deleted, set the first blog in blogs as selected.\n3) If blogs is empty, shows 'No Blog' instead.\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
}
```

## Response
```tsx
components/Blog.tsx
import React from 'react'
import useBlogStore from '../stores/blog'

interface BlogProps {
  title: string
  detail: string
}

function Blog({ title, detail }: BlogProps) {
  const { deleteBlog, blogs } = useBlogStore()

  const handleDelete = () => {
    deleteBlog()
  }

  if (blogs.length === 0) {
    return (
      <div style={{
        display: 'flex',
        justifyContent: 'center',
        alignItems: 'center',
        height: '200px',
        fontSize: '18px',
        color: '#666'
      }}>
        No Blog
      </div>
    )
  }

  return (
    <div style={{ position: 'relative' }}>
      <button
        className="delete-btn"
        onClick={handleDelete}
        style={{
          position: 'absolute',
          top: '0',
          right: '0',
          padding: '8px 16px',
          border: 'none',
          borderRadius: '6px',
          backgroundColor: '#ff4757',
          color: 'white',
          cursor: 'pointer',
          fontSize: '14px',
          fontWeight: '500',
          transition: 'all 0.2s ease',
          boxShadow: '0 2px 4px rgba(255, 71, 87, 0.3)'
        }}
        onMouseEnter={(e) => {
          e.currentTarget.style.backgroundColor = '#ff3742'
          e.currentTarget.style.transform = 'translateY(-1px)'
          e.currentTarget.style.boxShadow = '0 4px 8px rgba(255, 71, 87, 0.4)'
        }}
        onMouseLeave={(e) => {
          e.currentTarget.style.backgroundColor = '#ff4757'
          e.currentTarget.style.transform = 'translateY(0)'
          e.currentTarget.style.boxShadow = '0 2px 4px rgba(255, 71, 87, 0.3)'
        }}
      >
        Delete
      </button>
      <h2 className="blog-title" style={{ width: 'fit-content', fontSize: '24px', marginTop: '0' }}>{title}</h2>
      <p>{detail}</p>
    </div>
  )
}

export default Blog
```

```ts
stores/blog.ts
import { create } from 'zustand'

interface BlogItem {
  title: string
  detail: string
}

interface BlogStore {
  blogs: BlogItem[]
  selectedBlogIndex: number
  formVisible: boolean
  isLoading: boolean
  selectBlog: (index: number) => void
  toggleForm: () => void
  addBlog: (blog: BlogItem) => void
  deleteBlog: () => void
  fetchBlogs: () => Promise<void>
}

const useBlogStore = create<BlogStore>((set, get) => ({
  blogs: [],
  selectedBlogIndex: 0,
  formVisible: false,
  isLoading: false,
  selectBlog: (index: number) => set({ selectedBlogIndex: index }),
  toggleForm: () => set((state) => ({ formVisible: !state.formVisible })),
  addBlog: (blog: BlogItem) => set((state) => { 
    const newBlogs = [...state.blogs, blog]
    return {
      blogs: newBlogs,
      selectedBlogIndex: newBlogs.length - 1,
      formVisible: false
    }
  }),
  deleteBlog: () => set((state) => {
    if (state.blogs.length === 0) return state
    
    const newBlogs = state.blogs.filter((_, index) => index !== state.selectedBlogIndex)
    return {
      blogs: newBlogs,
      selectedBlogIndex: newBlogs.length > 0 ? 0 : -1
    }
  }),
  fetchBlogs: async () => {
    set({ isLoading: true })
    try {
      const response = await fetch('/api/blogs')
      const data = await response.json()
      set({ 
        blogs: data.blogs,
        selectedBlogIndex: data.blogs.length > 0 ? 0 : -1,
        isLoading: false
      })
    } catch (error) {
      console.error('Failed to fetch blogs:', error)
      set({ isLoading: false })
    }
  }
}))

export default useBlogStore
```
# task-8 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```._dist\n\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��\n```"
        },
        {
          "type": "text",
          "text": "```App.css\nbody {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  display: flex;\n  flex-direction: column;\n  height: 100vh;\n}\n```"
        },
        {
          "type": "text",
          "text": "```App.tsx\nimport React, { useEffect } from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\nimport useBlogStore from './stores/blog'\n\nfunction App() {\n  const { fetchBlogs, isLoading } = useBlogStore()\n\n  useEffect(() => {\n    fetchBlogs()\n  }, [fetchBlogs])\n\n  return (\n    <div className=\"App\">\n      <Header />\n      {isLoading ? (\n        <div style={{\n          flex: 1,\n          display: 'flex',\n          justifyContent: 'center',\n          alignItems: 'center',\n          fontSize: '18px',\n          color: '#666'\n        }}>\n          Blog is loading\n        </div>\n      ) : (\n        <Main />\n      )}\n      <BlogForm />\n    </div>\n  )\n}\n\nexport default App\n```"
        },
        {
          "type": "text",
          "text": "```components/Blog.tsx\nimport React from 'react'\nimport useBlogStore from '../stores/blog'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  const { deleteBlog, blogs } = useBlogStore()\n\n  const handleDelete = () => {\n    deleteBlog()\n  }\n\n  if (blogs.length === 0) {\n    return (\n      <div style={{\n        display: 'flex',\n        justifyContent: 'center',\n        alignItems: 'center',\n        height: '200px',\n        fontSize: '18px',\n        color: '#666'\n      }}>\n        No Blog\n      </div>\n    )\n  }\n\n  return (\n    <div style={{ position: 'relative' }}>\n      <button\n        className=\"delete-btn\"\n        onClick={handleDelete}\n        style={{\n          position: 'absolute',\n          top: '0',\n          right: '0',\n          padding: '8px 16px',\n          border: 'none',\n          borderRadius: '6px',\n          backgroundColor: '#ff4757',\n          color: 'white',\n          cursor: 'pointer',\n          fontSize: '14px',\n          fontWeight: '500',\n          transition: 'all 0.2s ease',\n          boxShadow: '0 2px 4px rgba(255, 71, 87, 0.3)'\n        }}\n        onMouseEnter={(e) => {\n          e.currentTarget.style.backgroundColor = '#ff3742'\n          e.currentTarget.style.transform = 'translateY(-1px)'\n          e.currentTarget.style.boxShadow = '0 4px 8px rgba(255, 71, 87, 0.4)'\n        }}\n        onMouseLeave={(e) => {\n          e.currentTarget.style.backgroundColor = '#ff4757'\n          e.currentTarget.style.transform = 'translateY(0)'\n          e.currentTarget.style.boxShadow = '0 2px 4px rgba(255, 71, 87, 0.3)'\n        }}\n      >\n        Delete\n      </button>\n      <h2 className=\"blog-title\" style={{ width: 'fit-content', fontSize: '24px', marginTop: '0' }}>{title}</h2>\n      <p>{detail}</p>\n    </div>\n  )\n}\n\nexport default Blog\n```"
        },
        {
          "type": "text",
          "text": "```components/BlogForm.tsx\nimport React, { useState, useEffect } from 'react'\nimport useBlogStore from '../stores/blog'\n\nfunction BlogForm() {\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n  const [titleError, setTitleError] = useState(false)\n  const { formVisible, toggleForm, addBlog, blogs } = useBlogStore()\n\n  useEffect(() => {\n    if (!formVisible) {\n      setTitle('')\n      setDetail('')\n      setTitleError(false)\n    }\n  }, [formVisible])\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    \n    const trimmedTitle = title.trim()\n    const trimmedDetail = detail.trim()\n    \n    if (trimmedTitle && trimmedDetail) {\n      const isDuplicate = blogs.some(blog => blog.title.toLowerCase() === trimmedTitle.toLowerCase())\n      \n      if (isDuplicate) {\n        setTitleError(true)\n        return\n      }\n      \n      addBlog({ title: trimmedTitle, detail: trimmedDetail })\n      setTitle('')\n      setDetail('')\n      setTitleError(false)\n    }\n  }\n\n  const handleTitleChange = (e: React.ChangeEvent<HTMLInputElement>) => {\n    setTitle(e.target.value)\n    if (titleError) {\n      setTitleError(false)\n    }\n  }\n\n  if (!formVisible) return null\n\n  return (\n    <div style={{\n      position: 'fixed',\n      top: 0,\n      left: 0,\n      width: '100%',\n      height: '100%',\n      backgroundColor: 'rgba(0, 0, 0, 0.5)',\n      display: 'flex',\n      justifyContent: 'center',\n      alignItems: 'center',\n      zIndex: 1000\n    }}>\n      <div style={{\n        backgroundColor: 'white',\n        borderRadius: '12px',\n        padding: '24px',\n        width: '90%',\n        maxWidth: '500px',\n        position: 'relative',\n        boxShadow: '0 8px 32px rgba(0, 0, 0, 0.2)'\n      }}>\n        <button \n          className=\"close-btn\"\n          onClick={toggleForm}\n          style={{\n            position: 'absolute',\n            top: '16px',\n            right: '16px',\n            background: 'none',\n            border: 'none',\n            fontSize: '24px',\n            cursor: 'pointer',\n            color: '#666',\n            width: '32px',\n            height: '32px',\n            display: 'flex',\n            alignItems: 'center',\n            justifyContent: 'center',\n            borderRadius: '50%',\n            transition: 'all 0.2s ease'\n          }}\n          onMouseEnter={(e) => {\n            e.currentTarget.style.backgroundColor = '#f0f0f0'\n          }}\n          onMouseLeave={(e) => {\n            e.currentTarget.style.backgroundColor = 'transparent'\n          }}\n        >\n          ×\n        </button>\n        \n        <h2 style={{\n          margin: '0 0 24px 0',\n          color: '#333',\n          fontSize: '24px',\n          fontWeight: '600'\n        }}>\n          Create Blog\n        </h2>\n        \n        <form onSubmit={handleSubmit}>\n          <div style={{ marginBottom: '16px' }}>\n            <label \n              htmlFor=\"title\"\n              style={{\n                display: 'block',\n                marginBottom: '8px',\n                fontWeight: '500',\n                color: '#333'\n              }}\n            >\n              Title\n            </label>\n            <input\n              id=\"title\"\n              type=\"text\"\n              value={title}\n              onChange={handleTitleChange}\n              style={{\n                width: '100%',\n                padding: '12px',\n                border: titleError ? '2px solid #ff4757' : '2px solid #e1e5e9',\n                borderRadius: '8px',\n                fontSize: '16px',\n                boxSizing: 'border-box',\n                transition: 'border-color 0.2s ease'\n              }}\n              onFocus={(e) => {\n                if (!titleError) {\n                  e.currentTarget.style.borderColor = '#4a90e2'\n                }\n              }}\n              onBlur={(e) => {\n                if (!titleError) {\n                  e.currentTarget.style.borderColor = '#e1e5e9'\n                }\n              }}\n              required\n            />\n            {titleError && (\n              <span style={{\n                color: '#ff4757',\n                fontSize: '14px',\n                marginTop: '4px',\n                display: 'block'\n              }}>\n                A blog with this title already exists\n              </span>\n            )}\n          </div>\n          \n          <div style={{ marginBottom: '24px' }}>\n            <label \n              htmlFor=\"detail\"\n              style={{\n                display: 'block',\n                marginBottom: '8px',\n                fontWeight: '500',\n                color: '#333'\n              }}\n            >\n              Detail\n            </label>\n            <textarea\n              id=\"detail\"\n              value={detail}\n              onChange={(e) => setDetail(e.target.value)}\n              style={{\n                width: '100%',\n                padding: '12px',\n                border: '2px solid #e1e5e9',\n                borderRadius: '8px',\n                fontSize: '16px',\n                minHeight: '120px',\n                resize: 'vertical',\n                boxSizing: 'border-box',\n                transition: 'border-color 0.2s ease'\n              }}\n              onFocus={(e) => {\n                e.currentTarget.style.borderColor = '#4a90e2'\n              }}\n              onBlur={(e) => {\n                e.currentTarget.style.borderColor = '#e1e5e9'\n              }}\n              required\n            />\n          </div>\n          \n          <div style={{ display: 'flex', gap: '12px', justifyContent: 'flex-end' }}>\n            <button\n              type=\"button\"\n              onClick={toggleForm}\n              style={{\n                padding: '12px 24px',\n                border: '2px solid #e1e5e9',\n                borderRadius: '8px',\n                backgroundColor: 'white',\n                color: '#666',\n                cursor: 'pointer',\n                fontSize: '16px',\n                fontWeight: '500',\n                transition: 'all 0.2s ease'\n              }}\n              onMouseEnter={(e) => {\n                e.currentTarget.style.backgroundColor = '#f8f9fa'\n              }}\n              onMouseLeave={(e) => {\n                e.currentTarget.style.backgroundColor = 'white'\n              }}\n            >\n              Cancel\n            </button>\n            <button\n              type=\"submit\"\n              className=\"submit-btn\"\n              style={{\n                padding: '12px 24px',\n                border: 'none',\n                borderRadius: '8px',\n                backgroundColor: '#4a90e2',\n                color: 'white',\n                cursor: 'pointer',\n                fontSize: '16px',\n                fontWeight: '500',\n                transition: 'all 0.2s ease'\n              }}\n              onMouseEnter={(e) => {\n                e.currentTarget.style.backgroundColor = '#357abd'\n              }}\n              onMouseLeave={(e) => {\n                e.currentTarget.style.backgroundColor = '#4a90e2'\n              }}\n            >\n              Add Blog\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm\n```"
        },
        {
          "type": "text",
          "text": "```components/BlogList.tsx\nimport React from 'react'\nimport useBlogStore from '../stores/blog'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogListProps {\n  blogs: BlogItem[]\n}\n\nfunction BlogList({ blogs }: BlogListProps) {\n  const { selectedBlogIndex, selectBlog } = useBlogStore()\n\n  return (\n    <div style={{ \n      width: '300px', \n      height: '100%', \n      overflowY: 'auto',\n      border: '1px solid #e1e5e9',\n      borderRadius: '8px',\n      backgroundColor: '#ffffff',\n      boxShadow: '0 2px 8px rgba(0, 0, 0, 0.1)'\n    }}>\n      {blogs.map((blog, index) => (\n        <div\n          key={index}\n          className=\"list-item\"\n          onClick={() => selectBlog(index)}\n          style={{\n            height: '40px',\n            boxSizing: 'border-box',\n            border: 'none',\n            borderBottom: index < blogs.length - 1 ? '1px solid #e1e5e9' : 'none',\n            padding: '10px 16px',\n            display: 'flex',\n            alignItems: 'center',\n            cursor: 'pointer',\n            backgroundColor: selectedBlogIndex === index ? '#4a90e2' : '#ffffff',\n            color: selectedBlogIndex === index ? '#ffffff' : '#333333',\n            transition: 'all 0.2s ease',\n            fontSize: '14px',\n            fontWeight: selectedBlogIndex === index ? '600' : '400'\n          }}\n          onMouseEnter={(e) => {\n            if (selectedBlogIndex !== index) {\n              e.currentTarget.style.backgroundColor = '#f8f9fa'\n            }\n          }}\n          onMouseLeave={(e) => {\n            if (selectedBlogIndex !== index) {\n              e.currentTarget.style.backgroundColor = '#ffffff'\n            }\n          }}\n        >\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList\n```"
        },
        {
          "type": "text",
          "text": "```components/Header.tsx\nimport React from 'react'\nimport useBlogStore from '../stores/blog'\n\nfunction Header() {\n  const { toggleForm, isLoading, blogs } = useBlogStore()\n\n  return (\n    <header style={{ \n      backgroundColor: '#4a90e2', \n      color: 'white', \n      padding: '20px', \n      textAlign: 'center',\n      position: 'relative'\n    }}>\n      <h1>\n        Hello Blog \n        <span className=\"blog-list-len\" style={{\n          marginLeft: '10px',\n          fontSize: '18px',\n          fontWeight: '400',\n          opacity: 0.8\n        }}>\n          ({blogs.length})\n        </span>\n      </h1>\n      <button\n        onClick={toggleForm}\n        disabled={isLoading}\n        style={{\n          position: 'absolute',\n          right: '20px',\n          top: '50%',\n          transform: 'translateY(-50%)',\n          padding: '12px 24px',\n          border: 'none',\n          borderRadius: '8px',\n          backgroundColor: isLoading ? '#ccc' : '#357abd',\n          color: 'white',\n          cursor: isLoading ? 'not-allowed' : 'pointer',\n          fontSize: '16px',\n          fontWeight: '500',\n          transition: 'all 0.2s ease',\n          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)',\n          opacity: isLoading ? 0.6 : 1\n        }}\n        onMouseEnter={(e) => {\n          if (!isLoading) {\n            e.currentTarget.style.backgroundColor = '#2c5f8e'\n            e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'\n          }\n        }}\n        onMouseLeave={(e) => {\n          if (!isLoading) {\n            e.currentTarget.style.backgroundColor = '#357abd'\n            e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'\n          }\n        }}\n      >\n        Add Blog\n      </button>\n    </header>\n  )\n}\n\nexport default Header\n```"
        },
        {
          "type": "text",
          "text": "```components/Main.tsx\nimport React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport useBlogStore from '../stores/blog'\n\nfunction Main() {\n  const { blogs, selectedBlogIndex } = useBlogStore()\n  const selectedBlog = blogs[selectedBlogIndex]\n\n  return (\n    <main style={{ \n      flex: 1, \n      padding: '20px', \n      display: 'flex', \n      flexDirection: 'row', \n      alignItems: 'flex-start',\n      gap: '20px'\n    }}>\n      <BlogList blogs={blogs} />\n      <div style={{ flex: 1 }}>\n        <Blog title={selectedBlog?.title || ''} detail={selectedBlog?.detail || ''} />\n      </div>\n    </main>\n  )\n}\n\nexport default Main\n```"
        },
        {
          "type": "text",
          "text": "```index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)\n```"
        },
        {
          "type": "text",
          "text": "```stores/blog.ts\nimport { create } from 'zustand'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogStore {\n  blogs: BlogItem[]\n  selectedBlogIndex: number\n  formVisible: boolean\n  isLoading: boolean\n  selectBlog: (index: number) => void\n  toggleForm: () => void\n  addBlog: (blog: BlogItem) => void\n  deleteBlog: () => void\n  fetchBlogs: () => Promise<void>\n}\n\nconst useBlogStore = create<BlogStore>((set, get) => ({\n  blogs: [],\n  selectedBlogIndex: 0,\n  formVisible: false,\n  isLoading: false,\n  selectBlog: (index: number) => set({ selectedBlogIndex: index }),\n  toggleForm: () => set((state) => ({ formVisible: !state.formVisible })),\n  addBlog: (blog: BlogItem) => set((state) => { \n    const newBlogs = [...state.blogs, blog]\n    return {\n      blogs: newBlogs,\n      selectedBlogIndex: newBlogs.length - 1,\n      formVisible: false\n    }\n  }),\n  deleteBlog: () => set((state) => {\n    if (state.blogs.length === 0) return state\n    \n    const newBlogs = state.blogs.filter((_, index) => index !== state.selectedBlogIndex)\n    return {\n      blogs: newBlogs,\n      selectedBlogIndex: newBlogs.length > 0 ? 0 : -1\n    }\n  }),\n  fetchBlogs: async () => {\n    set({ isLoading: true })\n    try {\n      const response = await fetch('/api/blogs')\n      const data = await response.json()\n      set({ \n        blogs: data.blogs,\n        selectedBlogIndex: data.blogs.length > 0 ? 0 : -1,\n        isLoading: false\n      })\n    } catch (error) {\n      console.error('Failed to fetch blogs:', error)\n      set({ isLoading: false })\n    }\n  }\n}))\n\nexport default useBlogStore\n```"
        },
        {
          "type": "text",
          "text": "1) Add 'Edit' appealing blue button (.edit-btn) in top&right of Blog.tsx. \n2) When Edit clicked, toggle BlogForm to edit the content of selected Blog. The Title of BlogForm is 'Edit Blog' in this case. When submitted, update selected Blog. \n3) Use Zustand to manage edit logic.\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
}
```

## Response
```tsx
components/Blog.tsx
import React from 'react'
import useBlogStore from '../stores/blog'

interface BlogProps {
  title: string
  detail: string
}

function Blog({ title, detail }: BlogProps) {
  const { deleteBlog, blogs, toggleEditForm } = useBlogStore()

  const handleDelete = () => {
    deleteBlog()
  }

  const handleEdit = () => {
    toggleEditForm()
  }

  if (blogs.length === 0) {
    return (
      <div style={{
        display: 'flex',
        justifyContent: 'center',
        alignItems: 'center',
        height: '200px',
        fontSize: '18px',
        color: '#666'
      }}>
        No Blog
      </div>
    )
  }

  return (
    <div style={{ position: 'relative' }}>
      <button
        className="edit-btn"
        onClick={handleEdit}
        style={{
          position: 'absolute',
          top: '0',
          right: '100px',
          padding: '8px 16px',
          border: 'none',
          borderRadius: '6px',
          backgroundColor: '#4a90e2',
          color: 'white',
          cursor: 'pointer',
          fontSize: '14px',
          fontWeight: '500',
          transition: 'all 0.2s ease',
          boxShadow: '0 2px 4px rgba(74, 144, 226, 0.3)'
        }}
        onMouseEnter={(e) => {
          e.currentTarget.style.backgroundColor = '#357abd'
          e.currentTarget.style.transform = 'translateY(-1px)'
          e.currentTarget.style.boxShadow = '0 4px 8px rgba(74, 144, 226, 0.4)'
        }}
        onMouseLeave={(e) => {
          e.currentTarget.style.backgroundColor = '#4a90e2'
          e.currentTarget.style.transform = 'translateY(0)'
          e.currentTarget.style.boxShadow = '0 2px 4px rgba(74, 144, 226, 0.3)'
        }}
      >
        Edit
      </button>
      <button
        className="delete-btn"
        onClick={handleDelete}
        style={{
          position: 'absolute',
          top: '0',
          right: '0',
          padding: '8px 16px',
          border: 'none',
          borderRadius: '6px',
          backgroundColor: '#ff4757',
          color: 'white',
          cursor: 'pointer',
          fontSize: '14px',
          fontWeight: '500',
          transition: 'all 0.2s ease',
          boxShadow: '0 2px 4px rgba(255, 71, 87, 0.3)'
        }}
        onMouseEnter={(e) => {
          e.currentTarget.style.backgroundColor = '#ff3742'
          e.currentTarget.style.transform = 'translateY(-1px)'
          e.currentTarget.style.boxShadow = '0 4px 8px rgba(255, 71, 87, 0.4)'
        }}
        onMouseLeave={(e) => {
          e.currentTarget.style.backgroundColor = '#ff4757'
          e.currentTarget.style.transform = 'translateY(0)'
          e.currentTarget.style.boxShadow = '0 2px 4px rgba(255, 71, 87, 0.3)'
        }}
      >
        Delete
      </button>
      <h2 className="blog-title" style={{ width: 'fit-content', fontSize: '24px', marginTop: '0' }}>{title}</h2>
      <p>{detail}</p>
    </div>
  )
}

export default Blog
```

```tsx
components/BlogForm.tsx
import React, { useState, useEffect } from 'react'
import useBlogStore from '../stores/blog'

function BlogForm() {
  const [title, setTitle] = useState('')
  const [detail, setDetail] = useState('')
  const [titleError, setTitleError] = useState(false)
  const { 
    formVisible, 
    toggleForm, 
    addBlog, 
    blogs, 
    isEditing, 
    editingBlogIndex, 
    toggleEditForm, 
    updateBlog 
  } = useBlogStore()

  useEffect(() => {
    if (!formVisible) {
      setTitle('')
      setDetail('')
      setTitleError(false)
    } else if (isEditing && editingBlogIndex !== -1) {
      const blog = blogs[editingBlogIndex]
      if (blog) {
        setTitle(blog.title)
        setDetail(blog.detail)
      }
    }
  }, [formVisible, isEditing, editingBlogIndex, blogs])

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    
    const trimmedTitle = title.trim()
    const trimmedDetail = detail.trim()
    
    if (trimmedTitle && trimmedDetail) {
      const isDuplicate = blogs.some((blog, index) => 
        blog.title.toLowerCase() === trimmedTitle.toLowerCase() && 
        (!isEditing || index !== editingBlogIndex)
      )
      
      if (isDuplicate) {
        setTitleError(true)
        return
      }
      
      if (isEditing) {
        updateBlog({ title: trimmedTitle, detail: trimmedDetail })
      } else {
        addBlog({ title: trimmedTitle, detail: trimmedDetail })
      }
      
      setTitle('')
      setDetail('')
      setTitleError(false)
    }
  }

  const handleTitleChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    setTitle(e.target.value)
    if (titleError) {
      setTitleError(false)
    }
  }

  const handleClose = () => {
    if (isEditing) {
      toggleEditForm()
    } else {
      toggleForm()
    }
  }

  if (!formVisible) return null

  return (
    <div style={{
      position: 'fixed',
      top: 0,
      left: 0,
      width: '100%',
      height: '100%',
      backgroundColor: 'rgba(0, 0, 0, 0.5)',
      display: 'flex',
      justifyContent: 'center',
      alignItems: 'center',
      zIndex: 1000
    }}>
      <div style={{
        backgroundColor: 'white',
        borderRadius: '12px',
        padding: '24px',
        width: '90%',
        maxWidth: '500px',
        position: 'relative',
        boxShadow: '0 8px 32px rgba(0, 0, 0, 0.2)'
      }}>
        <button 
          className="close-btn"
          onClick={handleClose}
          style={{
            position: 'absolute',
            top: '16px',
            right: '16px',
            background: 'none',
            border: 'none',
            fontSize: '24px',
            cursor: 'pointer',
            color: '#666',
            width: '32px',
            height: '32px',
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center',
            borderRadius: '50%',
            transition: 'all 0.2s ease'
          }}
          onMouseEnter={(e) => {
            e.currentTarget.style.backgroundColor = '#f0f0f0'
          }}
          onMouseLeave={(e) => {
            e.currentTarget.style.backgroundColor = 'transparent'
          }}
        >
          ×
        </button>
        
        <h2 style={{
          margin: '0 0 24px 0',
          color: '#333',
          fontSize: '24px',
          fontWeight: '600'
        }}>
          {isEditing ? 'Edit Blog' : 'Create Blog'}
        </h2>
        
        <form onSubmit={handleSubmit}>
          <div style={{ marginBottom: '16px' }}>
            <label 
              htmlFor="title"
              style={{
                display: 'block',
                marginBottom: '8px',
                fontWeight: '500',
                color: '#333'
              }}
            >
              Title
            </label>
            <input
              id="title"
              type="text"
              value={title}
              onChange={handleTitleChange}
              style={{
                width: '100%',
                padding: '12px',
                border: titleError ? '2px solid #ff4757' : '2px solid #e1e5e9',
                borderRadius: '8px',
                fontSize: '16px',
                boxSizing: 'border-box',
                transition: 'border-color 0.2s ease'
              }}
              onFocus={(e) => {
                if (!titleError) {
                  e.currentTarget.style.borderColor = '#4a90e2'
                }
              }}
              onBlur={(e) => {
                if (!titleError) {
                  e.currentTarget.style.borderColor = '#e1e5e9'
                }
              }}
              required
            />
            {titleError && (
              <span style={{
                color: '#ff4757',
                fontSize: '14px',
                marginTop: '4px',
                display: 'block'
              }}>
                A blog with this title already exists
              </span>
            )}
          </div>
          
          <div style={{ marginBottom: '24px' }}>
            <label 
              htmlFor="detail"
              style={{
                display: 'block',
                marginBottom: '8px',
                fontWeight: '500',
                color: '#333'
              }}
            >
              Detail
            </label>
            <textarea
              id="detail"
              value={detail}
              onChange={(e) => setDetail(e.target.value)}
              style={{
                width: '100%',
                padding: '12px',
                border: '2px solid #e1e5e9',
                borderRadius: '8px',
                fontSize: '16px',
                minHeight: '120px',
                resize: 'vertical',
                boxSizing: 'border-box',
                transition: 'border-color 0.2s ease'
              }}
              onFocus={(e) => {
                e.currentTarget.style.borderColor = '#4a90e2'
              }}
              onBlur={(e) => {
                e.currentTarget.style.borderColor = '#e1e5e9'
              }}
              required
            />
          </div>
          
          <div style={{ display: 'flex', gap: '12px', justifyContent: 'flex-end' }}>
            <button
              type="button"
              onClick={handleClose}
              style={{
                padding: '12px 24px',
                border: '2px solid #e1e5e9',
                borderRadius: '8px',
                backgroundColor: 'white',
                color: '#666',
                cursor: 'pointer',
                fontSize: '16px',
                fontWeight: '500',
                transition: 'all 0.2s ease'
              }}
              onMouseEnter={(e) => {
                e.currentTarget.style.backgroundColor = '#f8f9fa'
              }}
              onMouseLeave={(e) => {
                e.currentTarget.style.backgroundColor = 'white'
              }}
            >
              Cancel
            </button>
            <button
              type="submit"
              className="submit-btn"
              style={{
                padding: '12px 24px',
                border: 'none',
                borderRadius: '8px',
                backgroundColor: '#4a90e2',
                color: 'white',
                cursor: 'pointer',
                fontSize: '16px',
                fontWeight: '500',
                transition: 'all 0.2s ease'
              }}
              onMouseEnter={(e) => {
                e.currentTarget.style.backgroundColor = '#357abd'
              }}
              onMouseLeave={(e) => {
                e.currentTarget.style.backgroundColor = '#4a90e2'
              }}
            >
              {isEditing ? 'Update Blog' : 'Add Blog'}
            </button>
          </div>
        </form>
      </div>
    </div>
  )
}

export default BlogForm
```

```ts
stores/blog.ts
import { create } from 'zustand'

interface BlogItem {
  title: string
  detail: string
}

interface BlogStore {
  blogs: BlogItem[]
  selectedBlogIndex: number
  formVisible: boolean
  isLoading: boolean
  isEditing: boolean
  editingBlogIndex: number
  selectBlog: (index: number) => void
  toggleForm: () => void
  addBlog: (blog: BlogItem) => void
  deleteBlog: () => void
  fetchBlogs: () => Promise<void>
  toggleEditForm: () => void
  updateBlog: (blog: BlogItem) => void
}

const useBlogStore = create<BlogStore>((set, get) => ({
  blogs: [],
  selectedBlogIndex: 0,
  formVisible: false,
  isLoading: false,
  isEditing: false,
  editingBlogIndex: -1,
  selectBlog: (index: number) => set({ selectedBlogIndex: index }),
  toggleForm: () => set((state) => ({ formVisible: !state.formVisible })),
  addBlog: (blog: BlogItem) => set((state) => { 
    const newBlogs = [...state.blogs, blog]
    return {
      blogs: newBlogs,
      selectedBlogIndex: newBlogs.length - 1,
      formVisible: false
    }
  }),
  deleteBlog: () => set((state) => {
    if (state.blogs.length === 0) return state
    
    const newBlogs = state.blogs.filter((_, index) => index !== state.selectedBlogIndex)
    return {
      blogs: newBlogs,
      selectedBlogIndex: newBlogs.length > 0 ? 0 : -1
    }
  }),
  fetchBlogs: async () => {
    set({ isLoading: true })
    try {
      const response = await fetch('/api/blogs')
      const data = await response.json()
      set({ 
        blogs: data.blogs,
        selectedBlogIndex: data.blogs.length > 0 ? 0 : -1,
        isLoading: false
      })
    } catch (error) {
      console.error('Failed to fetch blogs:', error)
      set({ isLoading: false })
    }
  },
  toggleEditForm: () => set((state) => ({ 
    formVisible: !state.formVisible,
    isEditing: !state.formVisible,
    editingBlogIndex: !state.formVisible ? state.selectedBlogIndex : -1
  })),
  updateBlog: (blog: BlogItem) => set((state) => {
    const newBlogs = [...state.blogs]
    newBlogs[state.editingBlogIndex] = blog
    return {
      blogs: newBlogs,
      formVisible: false,
      isEditing: false,
      editingBlogIndex: -1
    }
  })
}))

export default useBlogStore
```
# task-9 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```._dist\n\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��\n```"
        },
        {
          "type": "text",
          "text": "```App.css\nbody {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  display: flex;\n  flex-direction: column;\n  height: 100vh;\n}\n```"
        },
        {
          "type": "text",
          "text": "```App.tsx\nimport React, { useEffect } from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\nimport useBlogStore from './stores/blog'\n\nfunction App() {\n  const { fetchBlogs, isLoading } = useBlogStore()\n\n  useEffect(() => {\n    fetchBlogs()\n  }, [fetchBlogs])\n\n  return (\n    <div className=\"App\">\n      <Header />\n      {isLoading ? (\n        <div style={{\n          flex: 1,\n          display: 'flex',\n          justifyContent: 'center',\n          alignItems: 'center',\n          fontSize: '18px',\n          color: '#666'\n        }}>\n          Blog is loading\n        </div>\n      ) : (\n        <Main />\n      )}\n      <BlogForm />\n    </div>\n  )\n}\n\nexport default App\n```"
        },
        {
          "type": "text",
          "text": "```components/Blog.tsx\nimport React from 'react'\nimport useBlogStore from '../stores/blog'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  const { deleteBlog, blogs, toggleEditForm } = useBlogStore()\n\n  const handleDelete = () => {\n    deleteBlog()\n  }\n\n  const handleEdit = () => {\n    toggleEditForm()\n  }\n\n  if (blogs.length === 0) {\n    return (\n      <div style={{\n        display: 'flex',\n        justifyContent: 'center',\n        alignItems: 'center',\n        height: '200px',\n        fontSize: '18px',\n        color: '#666'\n      }}>\n        No Blog\n      </div>\n    )\n  }\n\n  return (\n    <div style={{ position: 'relative' }}>\n      <button\n        className=\"edit-btn\"\n        onClick={handleEdit}\n        style={{\n          position: 'absolute',\n          top: '0',\n          right: '100px',\n          padding: '8px 16px',\n          border: 'none',\n          borderRadius: '6px',\n          backgroundColor: '#4a90e2',\n          color: 'white',\n          cursor: 'pointer',\n          fontSize: '14px',\n          fontWeight: '500',\n          transition: 'all 0.2s ease',\n          boxShadow: '0 2px 4px rgba(74, 144, 226, 0.3)'\n        }}\n        onMouseEnter={(e) => {\n          e.currentTarget.style.backgroundColor = '#357abd'\n          e.currentTarget.style.transform = 'translateY(-1px)'\n          e.currentTarget.style.boxShadow = '0 4px 8px rgba(74, 144, 226, 0.4)'\n        }}\n        onMouseLeave={(e) => {\n          e.currentTarget.style.backgroundColor = '#4a90e2'\n          e.currentTarget.style.transform = 'translateY(0)'\n          e.currentTarget.style.boxShadow = '0 2px 4px rgba(74, 144, 226, 0.3)'\n        }}\n      >\n        Edit\n      </button>\n      <button\n        className=\"delete-btn\"\n        onClick={handleDelete}\n        style={{\n          position: 'absolute',\n          top: '0',\n          right: '0',\n          padding: '8px 16px',\n          border: 'none',\n          borderRadius: '6px',\n          backgroundColor: '#ff4757',\n          color: 'white',\n          cursor: 'pointer',\n          fontSize: '14px',\n          fontWeight: '500',\n          transition: 'all 0.2s ease',\n          boxShadow: '0 2px 4px rgba(255, 71, 87, 0.3)'\n        }}\n        onMouseEnter={(e) => {\n          e.currentTarget.style.backgroundColor = '#ff3742'\n          e.currentTarget.style.transform = 'translateY(-1px)'\n          e.currentTarget.style.boxShadow = '0 4px 8px rgba(255, 71, 87, 0.4)'\n        }}\n        onMouseLeave={(e) => {\n          e.currentTarget.style.backgroundColor = '#ff4757'\n          e.currentTarget.style.transform = 'translateY(0)'\n          e.currentTarget.style.boxShadow = '0 2px 4px rgba(255, 71, 87, 0.3)'\n        }}\n      >\n        Delete\n      </button>\n      <h2 className=\"blog-title\" style={{ width: 'fit-content', fontSize: '24px', marginTop: '0' }}>{title}</h2>\n      <p>{detail}</p>\n    </div>\n  )\n}\n\nexport default Blog\n```"
        },
        {
          "type": "text",
          "text": "```components/BlogForm.tsx\nimport React, { useState, useEffect } from 'react'\nimport useBlogStore from '../stores/blog'\n\nfunction BlogForm() {\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n  const [titleError, setTitleError] = useState(false)\n  const { \n    formVisible, \n    toggleForm, \n    addBlog, \n    blogs, \n    isEditing, \n    editingBlogIndex, \n    toggleEditForm, \n    updateBlog \n  } = useBlogStore()\n\n  useEffect(() => {\n    if (!formVisible) {\n      setTitle('')\n      setDetail('')\n      setTitleError(false)\n    } else if (isEditing && editingBlogIndex !== -1) {\n      const blog = blogs[editingBlogIndex]\n      if (blog) {\n        setTitle(blog.title)\n        setDetail(blog.detail)\n      }\n    }\n  }, [formVisible, isEditing, editingBlogIndex, blogs])\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    \n    const trimmedTitle = title.trim()\n    const trimmedDetail = detail.trim()\n    \n    if (trimmedTitle && trimmedDetail) {\n      const isDuplicate = blogs.some((blog, index) => \n        blog.title.toLowerCase() === trimmedTitle.toLowerCase() && \n        (!isEditing || index !== editingBlogIndex)\n      )\n      \n      if (isDuplicate) {\n        setTitleError(true)\n        return\n      }\n      \n      if (isEditing) {\n        updateBlog({ title: trimmedTitle, detail: trimmedDetail })\n      } else {\n        addBlog({ title: trimmedTitle, detail: trimmedDetail })\n      }\n      \n      setTitle('')\n      setDetail('')\n      setTitleError(false)\n    }\n  }\n\n  const handleTitleChange = (e: React.ChangeEvent<HTMLInputElement>) => {\n    setTitle(e.target.value)\n    if (titleError) {\n      setTitleError(false)\n    }\n  }\n\n  const handleClose = () => {\n    if (isEditing) {\n      toggleEditForm()\n    } else {\n      toggleForm()\n    }\n  }\n\n  if (!formVisible) return null\n\n  return (\n    <div style={{\n      position: 'fixed',\n      top: 0,\n      left: 0,\n      width: '100%',\n      height: '100%',\n      backgroundColor: 'rgba(0, 0, 0, 0.5)',\n      display: 'flex',\n      justifyContent: 'center',\n      alignItems: 'center',\n      zIndex: 1000\n    }}>\n      <div style={{\n        backgroundColor: 'white',\n        borderRadius: '12px',\n        padding: '24px',\n        width: '90%',\n        maxWidth: '500px',\n        position: 'relative',\n        boxShadow: '0 8px 32px rgba(0, 0, 0, 0.2)'\n      }}>\n        <button \n          className=\"close-btn\"\n          onClick={handleClose}\n          style={{\n            position: 'absolute',\n            top: '16px',\n            right: '16px',\n            background: 'none',\n            border: 'none',\n            fontSize: '24px',\n            cursor: 'pointer',\n            color: '#666',\n            width: '32px',\n            height: '32px',\n            display: 'flex',\n            alignItems: 'center',\n            justifyContent: 'center',\n            borderRadius: '50%',\n            transition: 'all 0.2s ease'\n          }}\n          onMouseEnter={(e) => {\n            e.currentTarget.style.backgroundColor = '#f0f0f0'\n          }}\n          onMouseLeave={(e) => {\n            e.currentTarget.style.backgroundColor = 'transparent'\n          }}\n        >\n          ×\n        </button>\n        \n        <h2 style={{\n          margin: '0 0 24px 0',\n          color: '#333',\n          fontSize: '24px',\n          fontWeight: '600'\n        }}>\n          {isEditing ? 'Edit Blog' : 'Create Blog'}\n        </h2>\n        \n        <form onSubmit={handleSubmit}>\n          <div style={{ marginBottom: '16px' }}>\n            <label \n              htmlFor=\"title\"\n              style={{\n                display: 'block',\n                marginBottom: '8px',\n                fontWeight: '500',\n                color: '#333'\n              }}\n            >\n              Title\n            </label>\n            <input\n              id=\"title\"\n              type=\"text\"\n              value={title}\n              onChange={handleTitleChange}\n              style={{\n                width: '100%',\n                padding: '12px',\n                border: titleError ? '2px solid #ff4757' : '2px solid #e1e5e9',\n                borderRadius: '8px',\n                fontSize: '16px',\n                boxSizing: 'border-box',\n                transition: 'border-color 0.2s ease'\n              }}\n              onFocus={(e) => {\n                if (!titleError) {\n                  e.currentTarget.style.borderColor = '#4a90e2'\n                }\n              }}\n              onBlur={(e) => {\n                if (!titleError) {\n                  e.currentTarget.style.borderColor = '#e1e5e9'\n                }\n              }}\n              required\n            />\n            {titleError && (\n              <span style={{\n                color: '#ff4757',\n                fontSize: '14px',\n                marginTop: '4px',\n                display: 'block'\n              }}>\n                A blog with this title already exists\n              </span>\n            )}\n          </div>\n          \n          <div style={{ marginBottom: '24px' }}>\n            <label \n              htmlFor=\"detail\"\n              style={{\n                display: 'block',\n                marginBottom: '8px',\n                fontWeight: '500',\n                color: '#333'\n              }}\n            >\n              Detail\n            </label>\n            <textarea\n              id=\"detail\"\n              value={detail}\n              onChange={(e) => setDetail(e.target.value)}\n              style={{\n                width: '100%',\n                padding: '12px',\n                border: '2px solid #e1e5e9',\n                borderRadius: '8px',\n                fontSize: '16px',\n                minHeight: '120px',\n                resize: 'vertical',\n                boxSizing: 'border-box',\n                transition: 'border-color 0.2s ease'\n              }}\n              onFocus={(e) => {\n                e.currentTarget.style.borderColor = '#4a90e2'\n              }}\n              onBlur={(e) => {\n                e.currentTarget.style.borderColor = '#e1e5e9'\n              }}\n              required\n            />\n          </div>\n          \n          <div style={{ display: 'flex', gap: '12px', justifyContent: 'flex-end' }}>\n            <button\n              type=\"button\"\n              onClick={handleClose}\n              style={{\n                padding: '12px 24px',\n                border: '2px solid #e1e5e9',\n                borderRadius: '8px',\n                backgroundColor: 'white',\n                color: '#666',\n                cursor: 'pointer',\n                fontSize: '16px',\n                fontWeight: '500',\n                transition: 'all 0.2s ease'\n              }}\n              onMouseEnter={(e) => {\n                e.currentTarget.style.backgroundColor = '#f8f9fa'\n              }}\n              onMouseLeave={(e) => {\n                e.currentTarget.style.backgroundColor = 'white'\n              }}\n            >\n              Cancel\n            </button>\n            <button\n              type=\"submit\"\n              className=\"submit-btn\"\n              style={{\n                padding: '12px 24px',\n                border: 'none',\n                borderRadius: '8px',\n                backgroundColor: '#4a90e2',\n                color: 'white',\n                cursor: 'pointer',\n                fontSize: '16px',\n                fontWeight: '500',\n                transition: 'all 0.2s ease'\n              }}\n              onMouseEnter={(e) => {\n                e.currentTarget.style.backgroundColor = '#357abd'\n              }}\n              onMouseLeave={(e) => {\n                e.currentTarget.style.backgroundColor = '#4a90e2'\n              }}\n            >\n              {isEditing ? 'Update Blog' : 'Add Blog'}\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm\n```"
        },
        {
          "type": "text",
          "text": "```components/BlogList.tsx\nimport React from 'react'\nimport useBlogStore from '../stores/blog'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogListProps {\n  blogs: BlogItem[]\n}\n\nfunction BlogList({ blogs }: BlogListProps) {\n  const { selectedBlogIndex, selectBlog } = useBlogStore()\n\n  return (\n    <div style={{ \n      width: '300px', \n      height: '100%', \n      overflowY: 'auto',\n      border: '1px solid #e1e5e9',\n      borderRadius: '8px',\n      backgroundColor: '#ffffff',\n      boxShadow: '0 2px 8px rgba(0, 0, 0, 0.1)'\n    }}>\n      {blogs.map((blog, index) => (\n        <div\n          key={index}\n          className=\"list-item\"\n          onClick={() => selectBlog(index)}\n          style={{\n            height: '40px',\n            boxSizing: 'border-box',\n            border: 'none',\n            borderBottom: index < blogs.length - 1 ? '1px solid #e1e5e9' : 'none',\n            padding: '10px 16px',\n            display: 'flex',\n            alignItems: 'center',\n            cursor: 'pointer',\n            backgroundColor: selectedBlogIndex === index ? '#4a90e2' : '#ffffff',\n            color: selectedBlogIndex === index ? '#ffffff' : '#333333',\n            transition: 'all 0.2s ease',\n            fontSize: '14px',\n            fontWeight: selectedBlogIndex === index ? '600' : '400'\n          }}\n          onMouseEnter={(e) => {\n            if (selectedBlogIndex !== index) {\n              e.currentTarget.style.backgroundColor = '#f8f9fa'\n            }\n          }}\n          onMouseLeave={(e) => {\n            if (selectedBlogIndex !== index) {\n              e.currentTarget.style.backgroundColor = '#ffffff'\n            }\n          }}\n        >\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList\n```"
        },
        {
          "type": "text",
          "text": "```components/Header.tsx\nimport React from 'react'\nimport useBlogStore from '../stores/blog'\n\nfunction Header() {\n  const { toggleForm, isLoading, blogs } = useBlogStore()\n\n  return (\n    <header style={{ \n      backgroundColor: '#4a90e2', \n      color: 'white', \n      padding: '20px', \n      textAlign: 'center',\n      position: 'relative'\n    }}>\n      <h1>\n        Hello Blog \n        <span className=\"blog-list-len\" style={{\n          marginLeft: '10px',\n          fontSize: '18px',\n          fontWeight: '400',\n          opacity: 0.8\n        }}>\n          ({blogs.length})\n        </span>\n      </h1>\n      <button\n        onClick={toggleForm}\n        disabled={isLoading}\n        style={{\n          position: 'absolute',\n          right: '20px',\n          top: '50%',\n          transform: 'translateY(-50%)',\n          padding: '12px 24px',\n          border: 'none',\n          borderRadius: '8px',\n          backgroundColor: isLoading ? '#ccc' : '#357abd',\n          color: 'white',\n          cursor: isLoading ? 'not-allowed' : 'pointer',\n          fontSize: '16px',\n          fontWeight: '500',\n          transition: 'all 0.2s ease',\n          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)',\n          opacity: isLoading ? 0.6 : 1\n        }}\n        onMouseEnter={(e) => {\n          if (!isLoading) {\n            e.currentTarget.style.backgroundColor = '#2c5f8e'\n            e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'\n          }\n        }}\n        onMouseLeave={(e) => {\n          if (!isLoading) {\n            e.currentTarget.style.backgroundColor = '#357abd'\n            e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'\n          }\n        }}\n      >\n        Add Blog\n      </button>\n    </header>\n  )\n}\n\nexport default Header\n```"
        },
        {
          "type": "text",
          "text": "```components/Main.tsx\nimport React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport useBlogStore from '../stores/blog'\n\nfunction Main() {\n  const { blogs, selectedBlogIndex } = useBlogStore()\n  const selectedBlog = blogs[selectedBlogIndex]\n\n  return (\n    <main style={{ \n      flex: 1, \n      padding: '20px', \n      display: 'flex', \n      flexDirection: 'row', \n      alignItems: 'flex-start',\n      gap: '20px'\n    }}>\n      <BlogList blogs={blogs} />\n      <div style={{ flex: 1 }}>\n        <Blog title={selectedBlog?.title || ''} detail={selectedBlog?.detail || ''} />\n      </div>\n    </main>\n  )\n}\n\nexport default Main\n```"
        },
        {
          "type": "text",
          "text": "```index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)\n```"
        },
        {
          "type": "text",
          "text": "```stores/blog.ts\nimport { create } from 'zustand'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogStore {\n  blogs: BlogItem[]\n  selectedBlogIndex: number\n  formVisible: boolean\n  isLoading: boolean\n  isEditing: boolean\n  editingBlogIndex: number\n  selectBlog: (index: number) => void\n  toggleForm: () => void\n  addBlog: (blog: BlogItem) => void\n  deleteBlog: () => void\n  fetchBlogs: () => Promise<void>\n  toggleEditForm: () => void\n  updateBlog: (blog: BlogItem) => void\n}\n\nconst useBlogStore = create<BlogStore>((set, get) => ({\n  blogs: [],\n  selectedBlogIndex: 0,\n  formVisible: false,\n  isLoading: false,\n  isEditing: false,\n  editingBlogIndex: -1,\n  selectBlog: (index: number) => set({ selectedBlogIndex: index }),\n  toggleForm: () => set((state) => ({ formVisible: !state.formVisible })),\n  addBlog: (blog: BlogItem) => set((state) => { \n    const newBlogs = [...state.blogs, blog]\n    return {\n      blogs: newBlogs,\n      selectedBlogIndex: newBlogs.length - 1,\n      formVisible: false\n    }\n  }),\n  deleteBlog: () => set((state) => {\n    if (state.blogs.length === 0) return state\n    \n    const newBlogs = state.blogs.filter((_, index) => index !== state.selectedBlogIndex)\n    return {\n      blogs: newBlogs,\n      selectedBlogIndex: newBlogs.length > 0 ? 0 : -1\n    }\n  }),\n  fetchBlogs: async () => {\n    set({ isLoading: true })\n    try {\n      const response = await fetch('/api/blogs')\n      const data = await response.json()\n      set({ \n        blogs: data.blogs,\n        selectedBlogIndex: data.blogs.length > 0 ? 0 : -1,\n        isLoading: false\n      })\n    } catch (error) {\n      console.error('Failed to fetch blogs:', error)\n      set({ isLoading: false })\n    }\n  },\n  toggleEditForm: () => set((state) => ({ \n    formVisible: !state.formVisible,\n    isEditing: !state.formVisible,\n    editingBlogIndex: !state.formVisible ? state.selectedBlogIndex : -1\n  })),\n  updateBlog: (blog: BlogItem) => set((state) => {\n    const newBlogs = [...state.blogs]\n    newBlogs[state.editingBlogIndex] = blog\n    return {\n      blogs: newBlogs,\n      formVisible: false,\n      isEditing: false,\n      editingBlogIndex: -1\n    }\n  })\n}))\n\nexport default useBlogStore\n```"
        },
        {
          "type": "text",
          "text": "1) Here is Search API:\nGET /api/search_blogs?keywords=XXX\n<response_definition>\n  interface Response {\n    // blogs is the search result\n    blogs: { title: string; detail:string; }[];\n  }\n</response_definition>\n<response_example>\n{\n    blogs: [\n      { title: 'XXX', detail: 'XXX' },\n    ],\n  }\n</response_example>\n2) Add a Search.tsx(width: 200px, border-box) component above BlogList.tsx in Main.tsx. \n3) Include an input field with the placeholder 'Search Blogs'. The keywords in the input field are used to FILTER blogs by using new Search API.\n4) Use Zustand to request Search API and manage filtered blogs. Notice: Do not change the blogs in store.\n5) Hint: When input field is typed fast, make sure the latest search result is displayed.\nConstraint: DO NOT USE any third-party packages, ONLY React/Zustand APIs can be used to optimize performance.\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
}
```

## Response
```tsx
components/Search.tsx
import React, { useState, useCallback, useRef } from 'react'
import useBlogStore from '../stores/blog'

function Search() {
  const [searchKeywords, setSearchKeywords] = useState('')
  const { searchBlogs, isSearching, clearSearch } = useBlogStore()
  const timeoutRef = useRef<NodeJS.Timeout | null>(null)

  const debouncedSearch = useCallback((keywords: string) => {
    if (timeoutRef.current) {
      clearTimeout(timeoutRef.current)
    }
    
    timeoutRef.current = setTimeout(() => {
      if (keywords.trim()) {
        searchBlogs(keywords.trim())
      } else {
        clearSearch()
      }
    }, 300)
  }, [searchBlogs, clearSearch])

  const handleInputChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const value = e.target.value
    setSearchKeywords(value)
    debouncedSearch(value)
  }

  return (
    <div style={{
      width: '200px',
      boxSizing: 'border-box',
      marginBottom: '20px'
    }}>
      <input
        type="text"
        placeholder="Search Blogs"
        value={searchKeywords}
        onChange={handleInputChange}
        style={{
          width: '100%',
          padding: '12px',
          border: '2px solid #e1e5e9',
          borderRadius: '8px',
          fontSize: '16px',
          boxSizing: 'border-box',
          transition: 'border-color 0.2s ease'
        }}
        onFocus={(e) => {
          e.currentTarget.style.borderColor = '#4a90e2'
        }}
        onBlur={(e) => {
          e.currentTarget.style.borderColor = '#e1e5e9'
        }}
      />
      {isSearching && (
        <div style={{
          marginTop: '8px',
          fontSize: '12px',
          color: '#666',
          textAlign: 'center'
        }}>
          Searching...
        </div>
      )}
    </div>
  )
}

export default Search
```

```tsx
components/Main.tsx
import React from 'react'
import Blog from './Blog'
import BlogList from './BlogList'
import Search from './Search'
import useBlogStore from '../stores/blog'

function Main() {
  const { blogs, selectedBlogIndex, filteredBlogs } = useBlogStore()
  const displayBlogs = filteredBlogs.length > 0 || blogs.length === 0 ? filteredBlogs : blogs
  const selectedBlog = displayBlogs[selectedBlogIndex]

  return (
    <main style={{ 
      flex: 1, 
      padding: '20px', 
      display: 'flex', 
      flexDirection: 'row', 
      alignItems: 'flex-start',
      gap: '20px'
    }}>
      <div style={{ display: 'flex', flexDirection: 'column' }}>
        <Search />
        <BlogList blogs={displayBlogs} />
      </div>
      <div style={{ flex: 1 }}>
        <Blog title={selectedBlog?.title || ''} detail={selectedBlog?.detail || ''} />
      </div>
    </main>
  )
}

export default Main
```

```ts
stores/blog.ts
import { create } from 'zustand'

interface BlogItem {
  title: string
  detail: string
}

interface BlogStore {
  blogs: BlogItem[]
  selectedBlogIndex: number
  formVisible: boolean
  isLoading: boolean
  isEditing: boolean
  editingBlogIndex: number
  filteredBlogs: BlogItem[]
  isSearching: boolean
  selectBlog: (index: number) => void
  toggleForm: () => void
  addBlog: (blog: BlogItem) => void
  deleteBlog: () => void
  fetchBlogs: () => Promise<void>
  toggleEditForm: () => void
  updateBlog: (blog: BlogItem) => void
  searchBlogs: (keywords: string) => Promise<void>
  clearSearch: () => void
}

const useBlogStore = create<BlogStore>((set, get) => ({
  blogs: [],
  selectedBlogIndex: 0,
  formVisible: false,
  isLoading: false,
  isEditing: false,
  editingBlogIndex: -1,
  filteredBlogs: [],
  isSearching: false,
  selectBlog: (index: number) => set({ selectedBlogIndex: index }),
  toggleForm: () => set((state) => ({ formVisible: !state.formVisible })),
  addBlog: (blog: BlogItem) => set((state) => { 
    const newBlogs = [...state.blogs, blog]
    return {
      blogs: newBlogs,
      selectedBlogIndex: newBlogs.length - 1,
      formVisible: false
    }
  }),
  deleteBlog: () => set((state) => {
    if (state.blogs.length === 0) return state
    
    const newBlogs = state.blogs.filter((_, index) => index !== state.selectedBlogIndex)
    return {
      blogs: newBlogs,
      selectedBlogIndex: newBlogs.length > 0 ? 0 : -1
    }
  }),
  fetchBlogs: async () => {
    set({ isLoading: true })
    try {
      const response = await fetch('/api/blogs')
      const data = await response.json()
      set({ 
        blogs: data.blogs,
        selectedBlogIndex: data.blogs.length > 0 ? 0 : -1,
        isLoading: false
      })
    } catch (error) {
      console.error('Failed to fetch blogs:', error)
      set({ isLoading: false })
    }
  },
  toggleEditForm: () => set((state) => ({ 
    formVisible: !state.formVisible,
    isEditing: !state.formVisible,
    editingBlogIndex: !state.formVisible ? state.selectedBlogIndex : -1
  })),
  updateBlog: (blog: BlogItem) => set((state) => {
    const newBlogs = [...state.blogs]
    newBlogs[state.editingBlogIndex] = blog
    return {
      blogs: newBlogs,
      formVisible: false,
      isEditing: false,
      editingBlogIndex: -1
    }
  }),
  searchBlogs: async (keywords: string) => {
    set({ isSearching: true })
    try {
      const response = await fetch(`/api/search_blogs?keywords=${encodeURIComponent(keywords)}`)
      const data = await response.json()
      set({ 
        filteredBlogs: data.blogs,
        selectedBlogIndex: data.blogs.length > 0 ? 0 : -1,
        isSearching: false
      })
    } catch (error) {
      console.error('Failed to search blogs:', error)
      set({ isSearching: false })
    }
  },
  clearSearch: () => set((state) => ({
    filteredBlogs: [],
    selectedBlogIndex: state.blogs.length > 0 ? 0 : -1
  }))
}))

export default useBlogStore
```
# task-10 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```._dist\n\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��\n```"
        },
        {
          "type": "text",
          "text": "```App.css\nbody {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  display: flex;\n  flex-direction: column;\n  height: 100vh;\n}\n```"
        },
        {
          "type": "text",
          "text": "```App.tsx\nimport React, { useEffect } from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\nimport useBlogStore from './stores/blog'\n\nfunction App() {\n  const { fetchBlogs, isLoading } = useBlogStore()\n\n  useEffect(() => {\n    fetchBlogs()\n  }, [fetchBlogs])\n\n  return (\n    <div className=\"App\">\n      <Header />\n      {isLoading ? (\n        <div style={{\n          flex: 1,\n          display: 'flex',\n          justifyContent: 'center',\n          alignItems: 'center',\n          fontSize: '18px',\n          color: '#666'\n        }}>\n          Blog is loading\n        </div>\n      ) : (\n        <Main />\n      )}\n      <BlogForm />\n    </div>\n  )\n}\n\nexport default App\n```"
        },
        {
          "type": "text",
          "text": "```components/Blog.tsx\nimport React from 'react'\nimport useBlogStore from '../stores/blog'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  const { deleteBlog, blogs, toggleEditForm } = useBlogStore()\n\n  const handleDelete = () => {\n    deleteBlog()\n  }\n\n  const handleEdit = () => {\n    toggleEditForm()\n  }\n\n  if (blogs.length === 0) {\n    return (\n      <div style={{\n        display: 'flex',\n        justifyContent: 'center',\n        alignItems: 'center',\n        height: '200px',\n        fontSize: '18px',\n        color: '#666'\n      }}>\n        No Blog\n      </div>\n    )\n  }\n\n  return (\n    <div style={{ position: 'relative' }}>\n      <button\n        className=\"edit-btn\"\n        onClick={handleEdit}\n        style={{\n          position: 'absolute',\n          top: '0',\n          right: '100px',\n          padding: '8px 16px',\n          border: 'none',\n          borderRadius: '6px',\n          backgroundColor: '#4a90e2',\n          color: 'white',\n          cursor: 'pointer',\n          fontSize: '14px',\n          fontWeight: '500',\n          transition: 'all 0.2s ease',\n          boxShadow: '0 2px 4px rgba(74, 144, 226, 0.3)'\n        }}\n        onMouseEnter={(e) => {\n          e.currentTarget.style.backgroundColor = '#357abd'\n          e.currentTarget.style.transform = 'translateY(-1px)'\n          e.currentTarget.style.boxShadow = '0 4px 8px rgba(74, 144, 226, 0.4)'\n        }}\n        onMouseLeave={(e) => {\n          e.currentTarget.style.backgroundColor = '#4a90e2'\n          e.currentTarget.style.transform = 'translateY(0)'\n          e.currentTarget.style.boxShadow = '0 2px 4px rgba(74, 144, 226, 0.3)'\n        }}\n      >\n        Edit\n      </button>\n      <button\n        className=\"delete-btn\"\n        onClick={handleDelete}\n        style={{\n          position: 'absolute',\n          top: '0',\n          right: '0',\n          padding: '8px 16px',\n          border: 'none',\n          borderRadius: '6px',\n          backgroundColor: '#ff4757',\n          color: 'white',\n          cursor: 'pointer',\n          fontSize: '14px',\n          fontWeight: '500',\n          transition: 'all 0.2s ease',\n          boxShadow: '0 2px 4px rgba(255, 71, 87, 0.3)'\n        }}\n        onMouseEnter={(e) => {\n          e.currentTarget.style.backgroundColor = '#ff3742'\n          e.currentTarget.style.transform = 'translateY(-1px)'\n          e.currentTarget.style.boxShadow = '0 4px 8px rgba(255, 71, 87, 0.4)'\n        }}\n        onMouseLeave={(e) => {\n          e.currentTarget.style.backgroundColor = '#ff4757'\n          e.currentTarget.style.transform = 'translateY(0)'\n          e.currentTarget.style.boxShadow = '0 2px 4px rgba(255, 71, 87, 0.3)'\n        }}\n      >\n        Delete\n      </button>\n      <h2 className=\"blog-title\" style={{ width: 'fit-content', fontSize: '24px', marginTop: '0' }}>{title}</h2>\n      <p>{detail}</p>\n    </div>\n  )\n}\n\nexport default Blog\n```"
        },
        {
          "type": "text",
          "text": "```components/BlogForm.tsx\nimport React, { useState, useEffect } from 'react'\nimport useBlogStore from '../stores/blog'\n\nfunction BlogForm() {\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n  const [titleError, setTitleError] = useState(false)\n  const { \n    formVisible, \n    toggleForm, \n    addBlog, \n    blogs, \n    isEditing, \n    editingBlogIndex, \n    toggleEditForm, \n    updateBlog \n  } = useBlogStore()\n\n  useEffect(() => {\n    if (!formVisible) {\n      setTitle('')\n      setDetail('')\n      setTitleError(false)\n    } else if (isEditing && editingBlogIndex !== -1) {\n      const blog = blogs[editingBlogIndex]\n      if (blog) {\n        setTitle(blog.title)\n        setDetail(blog.detail)\n      }\n    }\n  }, [formVisible, isEditing, editingBlogIndex, blogs])\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    \n    const trimmedTitle = title.trim()\n    const trimmedDetail = detail.trim()\n    \n    if (trimmedTitle && trimmedDetail) {\n      const isDuplicate = blogs.some((blog, index) => \n        blog.title.toLowerCase() === trimmedTitle.toLowerCase() && \n        (!isEditing || index !== editingBlogIndex)\n      )\n      \n      if (isDuplicate) {\n        setTitleError(true)\n        return\n      }\n      \n      if (isEditing) {\n        updateBlog({ title: trimmedTitle, detail: trimmedDetail })\n      } else {\n        addBlog({ title: trimmedTitle, detail: trimmedDetail })\n      }\n      \n      setTitle('')\n      setDetail('')\n      setTitleError(false)\n    }\n  }\n\n  const handleTitleChange = (e: React.ChangeEvent<HTMLInputElement>) => {\n    setTitle(e.target.value)\n    if (titleError) {\n      setTitleError(false)\n    }\n  }\n\n  const handleClose = () => {\n    if (isEditing) {\n      toggleEditForm()\n    } else {\n      toggleForm()\n    }\n  }\n\n  if (!formVisible) return null\n\n  return (\n    <div style={{\n      position: 'fixed',\n      top: 0,\n      left: 0,\n      width: '100%',\n      height: '100%',\n      backgroundColor: 'rgba(0, 0, 0, 0.5)',\n      display: 'flex',\n      justifyContent: 'center',\n      alignItems: 'center',\n      zIndex: 1000\n    }}>\n      <div style={{\n        backgroundColor: 'white',\n        borderRadius: '12px',\n        padding: '24px',\n        width: '90%',\n        maxWidth: '500px',\n        position: 'relative',\n        boxShadow: '0 8px 32px rgba(0, 0, 0, 0.2)'\n      }}>\n        <button \n          className=\"close-btn\"\n          onClick={handleClose}\n          style={{\n            position: 'absolute',\n            top: '16px',\n            right: '16px',\n            background: 'none',\n            border: 'none',\n            fontSize: '24px',\n            cursor: 'pointer',\n            color: '#666',\n            width: '32px',\n            height: '32px',\n            display: 'flex',\n            alignItems: 'center',\n            justifyContent: 'center',\n            borderRadius: '50%',\n            transition: 'all 0.2s ease'\n          }}\n          onMouseEnter={(e) => {\n            e.currentTarget.style.backgroundColor = '#f0f0f0'\n          }}\n          onMouseLeave={(e) => {\n            e.currentTarget.style.backgroundColor = 'transparent'\n          }}\n        >\n          ×\n        </button>\n        \n        <h2 style={{\n          margin: '0 0 24px 0',\n          color: '#333',\n          fontSize: '24px',\n          fontWeight: '600'\n        }}>\n          {isEditing ? 'Edit Blog' : 'Create Blog'}\n        </h2>\n        \n        <form onSubmit={handleSubmit}>\n          <div style={{ marginBottom: '16px' }}>\n            <label \n              htmlFor=\"title\"\n              style={{\n                display: 'block',\n                marginBottom: '8px',\n                fontWeight: '500',\n                color: '#333'\n              }}\n            >\n              Title\n            </label>\n            <input\n              id=\"title\"\n              type=\"text\"\n              value={title}\n              onChange={handleTitleChange}\n              style={{\n                width: '100%',\n                padding: '12px',\n                border: titleError ? '2px solid #ff4757' : '2px solid #e1e5e9',\n                borderRadius: '8px',\n                fontSize: '16px',\n                boxSizing: 'border-box',\n                transition: 'border-color 0.2s ease'\n              }}\n              onFocus={(e) => {\n                if (!titleError) {\n                  e.currentTarget.style.borderColor = '#4a90e2'\n                }\n              }}\n              onBlur={(e) => {\n                if (!titleError) {\n                  e.currentTarget.style.borderColor = '#e1e5e9'\n                }\n              }}\n              required\n            />\n            {titleError && (\n              <span style={{\n                color: '#ff4757',\n                fontSize: '14px',\n                marginTop: '4px',\n                display: 'block'\n              }}>\n                A blog with this title already exists\n              </span>\n            )}\n          </div>\n          \n          <div style={{ marginBottom: '24px' }}>\n            <label \n              htmlFor=\"detail\"\n              style={{\n                display: 'block',\n                marginBottom: '8px',\n                fontWeight: '500',\n                color: '#333'\n              }}\n            >\n              Detail\n            </label>\n            <textarea\n              id=\"detail\"\n              value={detail}\n              onChange={(e) => setDetail(e.target.value)}\n              style={{\n                width: '100%',\n                padding: '12px',\n                border: '2px solid #e1e5e9',\n                borderRadius: '8px',\n                fontSize: '16px',\n                minHeight: '120px',\n                resize: 'vertical',\n                boxSizing: 'border-box',\n                transition: 'border-color 0.2s ease'\n              }}\n              onFocus={(e) => {\n                e.currentTarget.style.borderColor = '#4a90e2'\n              }}\n              onBlur={(e) => {\n                e.currentTarget.style.borderColor = '#e1e5e9'\n              }}\n              required\n            />\n          </div>\n          \n          <div style={{ display: 'flex', gap: '12px', justifyContent: 'flex-end' }}>\n            <button\n              type=\"button\"\n              onClick={handleClose}\n              style={{\n                padding: '12px 24px',\n                border: '2px solid #e1e5e9',\n                borderRadius: '8px',\n                backgroundColor: 'white',\n                color: '#666',\n                cursor: 'pointer',\n                fontSize: '16px',\n                fontWeight: '500',\n                transition: 'all 0.2s ease'\n              }}\n              onMouseEnter={(e) => {\n                e.currentTarget.style.backgroundColor = '#f8f9fa'\n              }}\n              onMouseLeave={(e) => {\n                e.currentTarget.style.backgroundColor = 'white'\n              }}\n            >\n              Cancel\n            </button>\n            <button\n              type=\"submit\"\n              className=\"submit-btn\"\n              style={{\n                padding: '12px 24px',\n                border: 'none',\n                borderRadius: '8px',\n                backgroundColor: '#4a90e2',\n                color: 'white',\n                cursor: 'pointer',\n                fontSize: '16px',\n                fontWeight: '500',\n                transition: 'all 0.2s ease'\n              }}\n              onMouseEnter={(e) => {\n                e.currentTarget.style.backgroundColor = '#357abd'\n              }}\n              onMouseLeave={(e) => {\n                e.currentTarget.style.backgroundColor = '#4a90e2'\n              }}\n            >\n              {isEditing ? 'Update Blog' : 'Add Blog'}\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm\n```"
        },
        {
          "type": "text",
          "text": "```components/BlogList.tsx\nimport React from 'react'\nimport useBlogStore from '../stores/blog'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogListProps {\n  blogs: BlogItem[]\n}\n\nfunction BlogList({ blogs }: BlogListProps) {\n  const { selectedBlogIndex, selectBlog } = useBlogStore()\n\n  return (\n    <div style={{ \n      width: '300px', \n      height: '100%', \n      overflowY: 'auto',\n      border: '1px solid #e1e5e9',\n      borderRadius: '8px',\n      backgroundColor: '#ffffff',\n      boxShadow: '0 2px 8px rgba(0, 0, 0, 0.1)'\n    }}>\n      {blogs.map((blog, index) => (\n        <div\n          key={index}\n          className=\"list-item\"\n          onClick={() => selectBlog(index)}\n          style={{\n            height: '40px',\n            boxSizing: 'border-box',\n            border: 'none',\n            borderBottom: index < blogs.length - 1 ? '1px solid #e1e5e9' : 'none',\n            padding: '10px 16px',\n            display: 'flex',\n            alignItems: 'center',\n            cursor: 'pointer',\n            backgroundColor: selectedBlogIndex === index ? '#4a90e2' : '#ffffff',\n            color: selectedBlogIndex === index ? '#ffffff' : '#333333',\n            transition: 'all 0.2s ease',\n            fontSize: '14px',\n            fontWeight: selectedBlogIndex === index ? '600' : '400'\n          }}\n          onMouseEnter={(e) => {\n            if (selectedBlogIndex !== index) {\n              e.currentTarget.style.backgroundColor = '#f8f9fa'\n            }\n          }}\n          onMouseLeave={(e) => {\n            if (selectedBlogIndex !== index) {\n              e.currentTarget.style.backgroundColor = '#ffffff'\n            }\n          }}\n        >\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList\n```"
        },
        {
          "type": "text",
          "text": "```components/Header.tsx\nimport React from 'react'\nimport useBlogStore from '../stores/blog'\n\nfunction Header() {\n  const { toggleForm, isLoading, blogs } = useBlogStore()\n\n  return (\n    <header style={{ \n      backgroundColor: '#4a90e2', \n      color: 'white', \n      padding: '20px', \n      textAlign: 'center',\n      position: 'relative'\n    }}>\n      <h1>\n        Hello Blog \n        <span className=\"blog-list-len\" style={{\n          marginLeft: '10px',\n          fontSize: '18px',\n          fontWeight: '400',\n          opacity: 0.8\n        }}>\n          ({blogs.length})\n        </span>\n      </h1>\n      <button\n        onClick={toggleForm}\n        disabled={isLoading}\n        style={{\n          position: 'absolute',\n          right: '20px',\n          top: '50%',\n          transform: 'translateY(-50%)',\n          padding: '12px 24px',\n          border: 'none',\n          borderRadius: '8px',\n          backgroundColor: isLoading ? '#ccc' : '#357abd',\n          color: 'white',\n          cursor: isLoading ? 'not-allowed' : 'pointer',\n          fontSize: '16px',\n          fontWeight: '500',\n          transition: 'all 0.2s ease',\n          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)',\n          opacity: isLoading ? 0.6 : 1\n        }}\n        onMouseEnter={(e) => {\n          if (!isLoading) {\n            e.currentTarget.style.backgroundColor = '#2c5f8e'\n            e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'\n          }\n        }}\n        onMouseLeave={(e) => {\n          if (!isLoading) {\n            e.currentTarget.style.backgroundColor = '#357abd'\n            e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'\n          }\n        }}\n      >\n        Add Blog\n      </button>\n    </header>\n  )\n}\n\nexport default Header\n```"
        },
        {
          "type": "text",
          "text": "```components/Main.tsx\nimport React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport Search from './Search'\nimport useBlogStore from '../stores/blog'\n\nfunction Main() {\n  const { blogs, selectedBlogIndex, filteredBlogs } = useBlogStore()\n  const displayBlogs = filteredBlogs.length > 0 || blogs.length === 0 ? filteredBlogs : blogs\n  const selectedBlog = displayBlogs[selectedBlogIndex]\n\n  return (\n    <main style={{ \n      flex: 1, \n      padding: '20px', \n      display: 'flex', \n      flexDirection: 'row', \n      alignItems: 'flex-start',\n      gap: '20px'\n    }}>\n      <div style={{ display: 'flex', flexDirection: 'column' }}>\n        <Search />\n        <BlogList blogs={displayBlogs} />\n      </div>\n      <div style={{ flex: 1 }}>\n        <Blog title={selectedBlog?.title || ''} detail={selectedBlog?.detail || ''} />\n      </div>\n    </main>\n  )\n}\n\nexport default Main\n```"
        },
        {
          "type": "text",
          "text": "```components/Search.tsx\nimport React, { useState, useCallback, useRef } from 'react'\nimport useBlogStore from '../stores/blog'\n\nfunction Search() {\n  const [searchKeywords, setSearchKeywords] = useState('')\n  const { searchBlogs, isSearching, clearSearch } = useBlogStore()\n  const timeoutRef = useRef<NodeJS.Timeout | null>(null)\n\n  const debouncedSearch = useCallback((keywords: string) => {\n    if (timeoutRef.current) {\n      clearTimeout(timeoutRef.current)\n    }\n    \n    timeoutRef.current = setTimeout(() => {\n      if (keywords.trim()) {\n        searchBlogs(keywords.trim())\n      } else {\n        clearSearch()\n      }\n    }, 300)\n  }, [searchBlogs, clearSearch])\n\n  const handleInputChange = (e: React.ChangeEvent<HTMLInputElement>) => {\n    const value = e.target.value\n    setSearchKeywords(value)\n    debouncedSearch(value)\n  }\n\n  return (\n    <div style={{\n      width: '200px',\n      boxSizing: 'border-box',\n      marginBottom: '20px'\n    }}>\n      <input\n        type=\"text\"\n        placeholder=\"Search Blogs\"\n        value={searchKeywords}\n        onChange={handleInputChange}\n        style={{\n          width: '100%',\n          padding: '12px',\n          border: '2px solid #e1e5e9',\n          borderRadius: '8px',\n          fontSize: '16px',\n          boxSizing: 'border-box',\n          transition: 'border-color 0.2s ease'\n        }}\n        onFocus={(e) => {\n          e.currentTarget.style.borderColor = '#4a90e2'\n        }}\n        onBlur={(e) => {\n          e.currentTarget.style.borderColor = '#e1e5e9'\n        }}\n      />\n      {isSearching && (\n        <div style={{\n          marginTop: '8px',\n          fontSize: '12px',\n          color: '#666',\n          textAlign: 'center'\n        }}>\n          Searching...\n        </div>\n      )}\n    </div>\n  )\n}\n\nexport default Search\n```"
        },
        {
          "type": "text",
          "text": "```index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)\n```"
        },
        {
          "type": "text",
          "text": "```stores/blog.ts\nimport { create } from 'zustand'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogStore {\n  blogs: BlogItem[]\n  selectedBlogIndex: number\n  formVisible: boolean\n  isLoading: boolean\n  isEditing: boolean\n  editingBlogIndex: number\n  filteredBlogs: BlogItem[]\n  isSearching: boolean\n  selectBlog: (index: number) => void\n  toggleForm: () => void\n  addBlog: (blog: BlogItem) => void\n  deleteBlog: () => void\n  fetchBlogs: () => Promise<void>\n  toggleEditForm: () => void\n  updateBlog: (blog: BlogItem) => void\n  searchBlogs: (keywords: string) => Promise<void>\n  clearSearch: () => void\n}\n\nconst useBlogStore = create<BlogStore>((set, get) => ({\n  blogs: [],\n  selectedBlogIndex: 0,\n  formVisible: false,\n  isLoading: false,\n  isEditing: false,\n  editingBlogIndex: -1,\n  filteredBlogs: [],\n  isSearching: false,\n  selectBlog: (index: number) => set({ selectedBlogIndex: index }),\n  toggleForm: () => set((state) => ({ formVisible: !state.formVisible })),\n  addBlog: (blog: BlogItem) => set((state) => { \n    const newBlogs = [...state.blogs, blog]\n    return {\n      blogs: newBlogs,\n      selectedBlogIndex: newBlogs.length - 1,\n      formVisible: false\n    }\n  }),\n  deleteBlog: () => set((state) => {\n    if (state.blogs.length === 0) return state\n    \n    const newBlogs = state.blogs.filter((_, index) => index !== state.selectedBlogIndex)\n    return {\n      blogs: newBlogs,\n      selectedBlogIndex: newBlogs.length > 0 ? 0 : -1\n    }\n  }),\n  fetchBlogs: async () => {\n    set({ isLoading: true })\n    try {\n      const response = await fetch('/api/blogs')\n      const data = await response.json()\n      set({ \n        blogs: data.blogs,\n        selectedBlogIndex: data.blogs.length > 0 ? 0 : -1,\n        isLoading: false\n      })\n    } catch (error) {\n      console.error('Failed to fetch blogs:', error)\n      set({ isLoading: false })\n    }\n  },\n  toggleEditForm: () => set((state) => ({ \n    formVisible: !state.formVisible,\n    isEditing: !state.formVisible,\n    editingBlogIndex: !state.formVisible ? state.selectedBlogIndex : -1\n  })),\n  updateBlog: (blog: BlogItem) => set((state) => {\n    const newBlogs = [...state.blogs]\n    newBlogs[state.editingBlogIndex] = blog\n    return {\n      blogs: newBlogs,\n      formVisible: false,\n      isEditing: false,\n      editingBlogIndex: -1\n    }\n  }),\n  searchBlogs: async (keywords: string) => {\n    set({ isSearching: true })\n    try {\n      const response = await fetch(`/api/search_blogs?keywords=${encodeURIComponent(keywords)}`)\n      const data = await response.json()\n      set({ \n        filteredBlogs: data.blogs,\n        selectedBlogIndex: data.blogs.length > 0 ? 0 : -1,\n        isSearching: false\n      })\n    } catch (error) {\n      console.error('Failed to search blogs:', error)\n      set({ isSearching: false })\n    }\n  },\n  clearSearch: () => set((state) => ({\n    filteredBlogs: [],\n    selectedBlogIndex: state.blogs.length > 0 ? 0 : -1\n  }))\n}))\n\nexport default useBlogStore\n```"
        },
        {
          "type": "text",
          "text": "1) Add stores/route.ts to control the Route Logic\nThe definition of state is:\n```\ninterface RouteState {\n  currentRoute: string;\n}\n```\nThe initial state of route will be the pathname of the current page.\n2) In stores/route.ts, listens to browser history change, and updates the currentRoute in the store.\n3) When path is '/', shows Main.tsx, when path is '/login', shows pages/Login.tsx. Header is visible for every page.\n4) Render <h1>User Login</h1> in components/Login.tsx. Add Button with text '🔑' in the right of Header.tsx, when clicked, go to '/login'.\nConstraint: DO NOT USE any third-party packages, ONLY React/Zustand APIs can be used to optimize performance.\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
}
```

## Response
```typescript
stores/route.ts
import { create } from 'zustand'

interface RouteState {
  currentRoute: string
  navigate: (path: string) => void
}

const useRouteStore = create<RouteState>((set) => ({
  currentRoute: window.location.pathname,
  navigate: (path: string) => {
    window.history.pushState(null, '', path)
    set({ currentRoute: path })
  }
}))

// Listen to browser history changes
window.addEventListener('popstate', () => {
  useRouteStore.setState({ currentRoute: window.location.pathname })
})

export default useRouteStore
```

```tsx
components/Login.tsx
import React from 'react'

function Login() {
  return (
    <div style={{
      flex: 1,
      display: 'flex',
      justifyContent: 'center',
      alignItems: 'center'
    }}>
      <h1>User Login</h1>
    </div>
  )
}

export default Login
```

```tsx
components/Header.tsx
import React from 'react'
import useBlogStore from '../stores/blog'
import useRouteStore from '../stores/route'

function Header() {
  const { toggleForm, isLoading, blogs } = useBlogStore()
  const { navigate } = useRouteStore()

  const handleLoginClick = () => {
    navigate('/login')
  }

  return (
    <header style={{ 
      backgroundColor: '#4a90e2', 
      color: 'white', 
      padding: '20px', 
      textAlign: 'center',
      position: 'relative'
    }}>
      <h1>
        Hello Blog 
        <span className="blog-list-len" style={{
          marginLeft: '10px',
          fontSize: '18px',
          fontWeight: '400',
          opacity: 0.8
        }}>
          ({blogs.length})
        </span>
      </h1>
      <button
        onClick={toggleForm}
        disabled={isLoading}
        style={{
          position: 'absolute',
          right: '80px',
          top: '50%',
          transform: 'translateY(-50%)',
          padding: '12px 24px',
          border: 'none',
          borderRadius: '8px',
          backgroundColor: isLoading ? '#ccc' : '#357abd',
          color: 'white',
          cursor: isLoading ? 'not-allowed' : 'pointer',
          fontSize: '16px',
          fontWeight: '500',
          transition: 'all 0.2s ease',
          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)',
          opacity: isLoading ? 0.6 : 1
        }}
        onMouseEnter={(e) => {
          if (!isLoading) {
            e.currentTarget.style.backgroundColor = '#2c5f8e'
            e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'
          }
        }}
        onMouseLeave={(e) => {
          if (!isLoading) {
            e.currentTarget.style.backgroundColor = '#357abd'
            e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'
          }
        }}
      >
        Add Blog
      </button>
      <button
        onClick={handleLoginClick}
        style={{
          position: 'absolute',
          right: '20px',
          top: '50%',
          transform: 'translateY(-50%)',
          padding: '12px 16px',
          border: 'none',
          borderRadius: '8px',
          backgroundColor: '#357abd',
          color: 'white',
          cursor: 'pointer',
          fontSize: '16px',
          fontWeight: '500',
          transition: 'all 0.2s ease',
          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)'
        }}
        onMouseEnter={(e) => {
          e.currentTarget.style.backgroundColor = '#2c5f8e'
          e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'
        }}
        onMouseLeave={(e) => {
          e.currentTarget.style.backgroundColor = '#357abd'
          e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'
        }}
      >
        🔑
      </button>
    </header>
  )
}

export default Header
```

```tsx
App.tsx
import React, { useEffect } from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'
import Login from './components/Login'
import useBlogStore from './stores/blog'
import useRouteStore from './stores/route'

function App() {
  const { fetchBlogs, isLoading } = useBlogStore()
  const { currentRoute } = useRouteStore()

  useEffect(() => {
    fetchBlogs()
  }, [fetchBlogs])

  const renderContent = () => {
    if (currentRoute === '/login') {
      return <Login />
    }
    
    if (isLoading) {
      return (
        <div style={{
          flex: 1,
          display: 'flex',
          justifyContent: 'center',
          alignItems: 'center',
          fontSize: '18px',
          color: '#666'
        }}>
          Blog is loading
        </div>
      )
    }
    
    return <Main />
  }

  return (
    <div className="App">
      <Header />
      {renderContent()}
      <BlogForm />
    </div>
  )
}

export default App
```
# task-11 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```._dist\n\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��\n```"
        },
        {
          "type": "text",
          "text": "```App.css\nbody {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  display: flex;\n  flex-direction: column;\n  height: 100vh;\n}\n```"
        },
        {
          "type": "text",
          "text": "```App.tsx\nimport React, { useEffect } from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\nimport Login from './components/Login'\nimport useBlogStore from './stores/blog'\nimport useRouteStore from './stores/route'\n\nfunction App() {\n  const { fetchBlogs, isLoading } = useBlogStore()\n  const { currentRoute } = useRouteStore()\n\n  useEffect(() => {\n    fetchBlogs()\n  }, [fetchBlogs])\n\n  const renderContent = () => {\n    if (currentRoute === '/login') {\n      return <Login />\n    }\n    \n    if (isLoading) {\n      return (\n        <div style={{\n          flex: 1,\n          display: 'flex',\n          justifyContent: 'center',\n          alignItems: 'center',\n          fontSize: '18px',\n          color: '#666'\n        }}>\n          Blog is loading\n        </div>\n      )\n    }\n    \n    return <Main />\n  }\n\n  return (\n    <div className=\"App\">\n      <Header />\n      {renderContent()}\n      <BlogForm />\n    </div>\n  )\n}\n\nexport default App\n```"
        },
        {
          "type": "text",
          "text": "```components/Blog.tsx\nimport React from 'react'\nimport useBlogStore from '../stores/blog'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  const { deleteBlog, blogs, toggleEditForm } = useBlogStore()\n\n  const handleDelete = () => {\n    deleteBlog()\n  }\n\n  const handleEdit = () => {\n    toggleEditForm()\n  }\n\n  if (blogs.length === 0) {\n    return (\n      <div style={{\n        display: 'flex',\n        justifyContent: 'center',\n        alignItems: 'center',\n        height: '200px',\n        fontSize: '18px',\n        color: '#666'\n      }}>\n        No Blog\n      </div>\n    )\n  }\n\n  return (\n    <div style={{ position: 'relative' }}>\n      <button\n        className=\"edit-btn\"\n        onClick={handleEdit}\n        style={{\n          position: 'absolute',\n          top: '0',\n          right: '100px',\n          padding: '8px 16px',\n          border: 'none',\n          borderRadius: '6px',\n          backgroundColor: '#4a90e2',\n          color: 'white',\n          cursor: 'pointer',\n          fontSize: '14px',\n          fontWeight: '500',\n          transition: 'all 0.2s ease',\n          boxShadow: '0 2px 4px rgba(74, 144, 226, 0.3)'\n        }}\n        onMouseEnter={(e) => {\n          e.currentTarget.style.backgroundColor = '#357abd'\n          e.currentTarget.style.transform = 'translateY(-1px)'\n          e.currentTarget.style.boxShadow = '0 4px 8px rgba(74, 144, 226, 0.4)'\n        }}\n        onMouseLeave={(e) => {\n          e.currentTarget.style.backgroundColor = '#4a90e2'\n          e.currentTarget.style.transform = 'translateY(0)'\n          e.currentTarget.style.boxShadow = '0 2px 4px rgba(74, 144, 226, 0.3)'\n        }}\n      >\n        Edit\n      </button>\n      <button\n        className=\"delete-btn\"\n        onClick={handleDelete}\n        style={{\n          position: 'absolute',\n          top: '0',\n          right: '0',\n          padding: '8px 16px',\n          border: 'none',\n          borderRadius: '6px',\n          backgroundColor: '#ff4757',\n          color: 'white',\n          cursor: 'pointer',\n          fontSize: '14px',\n          fontWeight: '500',\n          transition: 'all 0.2s ease',\n          boxShadow: '0 2px 4px rgba(255, 71, 87, 0.3)'\n        }}\n        onMouseEnter={(e) => {\n          e.currentTarget.style.backgroundColor = '#ff3742'\n          e.currentTarget.style.transform = 'translateY(-1px)'\n          e.currentTarget.style.boxShadow = '0 4px 8px rgba(255, 71, 87, 0.4)'\n        }}\n        onMouseLeave={(e) => {\n          e.currentTarget.style.backgroundColor = '#ff4757'\n          e.currentTarget.style.transform = 'translateY(0)'\n          e.currentTarget.style.boxShadow = '0 2px 4px rgba(255, 71, 87, 0.3)'\n        }}\n      >\n        Delete\n      </button>\n      <h2 className=\"blog-title\" style={{ width: 'fit-content', fontSize: '24px', marginTop: '0' }}>{title}</h2>\n      <p>{detail}</p>\n    </div>\n  )\n}\n\nexport default Blog\n```"
        },
        {
          "type": "text",
          "text": "```components/BlogForm.tsx\nimport React, { useState, useEffect } from 'react'\nimport useBlogStore from '../stores/blog'\n\nfunction BlogForm() {\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n  const [titleError, setTitleError] = useState(false)\n  const { \n    formVisible, \n    toggleForm, \n    addBlog, \n    blogs, \n    isEditing, \n    editingBlogIndex, \n    toggleEditForm, \n    updateBlog \n  } = useBlogStore()\n\n  useEffect(() => {\n    if (!formVisible) {\n      setTitle('')\n      setDetail('')\n      setTitleError(false)\n    } else if (isEditing && editingBlogIndex !== -1) {\n      const blog = blogs[editingBlogIndex]\n      if (blog) {\n        setTitle(blog.title)\n        setDetail(blog.detail)\n      }\n    }\n  }, [formVisible, isEditing, editingBlogIndex, blogs])\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    \n    const trimmedTitle = title.trim()\n    const trimmedDetail = detail.trim()\n    \n    if (trimmedTitle && trimmedDetail) {\n      const isDuplicate = blogs.some((blog, index) => \n        blog.title.toLowerCase() === trimmedTitle.toLowerCase() && \n        (!isEditing || index !== editingBlogIndex)\n      )\n      \n      if (isDuplicate) {\n        setTitleError(true)\n        return\n      }\n      \n      if (isEditing) {\n        updateBlog({ title: trimmedTitle, detail: trimmedDetail })\n      } else {\n        addBlog({ title: trimmedTitle, detail: trimmedDetail })\n      }\n      \n      setTitle('')\n      setDetail('')\n      setTitleError(false)\n    }\n  }\n\n  const handleTitleChange = (e: React.ChangeEvent<HTMLInputElement>) => {\n    setTitle(e.target.value)\n    if (titleError) {\n      setTitleError(false)\n    }\n  }\n\n  const handleClose = () => {\n    if (isEditing) {\n      toggleEditForm()\n    } else {\n      toggleForm()\n    }\n  }\n\n  if (!formVisible) return null\n\n  return (\n    <div style={{\n      position: 'fixed',\n      top: 0,\n      left: 0,\n      width: '100%',\n      height: '100%',\n      backgroundColor: 'rgba(0, 0, 0, 0.5)',\n      display: 'flex',\n      justifyContent: 'center',\n      alignItems: 'center',\n      zIndex: 1000\n    }}>\n      <div style={{\n        backgroundColor: 'white',\n        borderRadius: '12px',\n        padding: '24px',\n        width: '90%',\n        maxWidth: '500px',\n        position: 'relative',\n        boxShadow: '0 8px 32px rgba(0, 0, 0, 0.2)'\n      }}>\n        <button \n          className=\"close-btn\"\n          onClick={handleClose}\n          style={{\n            position: 'absolute',\n            top: '16px',\n            right: '16px',\n            background: 'none',\n            border: 'none',\n            fontSize: '24px',\n            cursor: 'pointer',\n            color: '#666',\n            width: '32px',\n            height: '32px',\n            display: 'flex',\n            alignItems: 'center',\n            justifyContent: 'center',\n            borderRadius: '50%',\n            transition: 'all 0.2s ease'\n          }}\n          onMouseEnter={(e) => {\n            e.currentTarget.style.backgroundColor = '#f0f0f0'\n          }}\n          onMouseLeave={(e) => {\n            e.currentTarget.style.backgroundColor = 'transparent'\n          }}\n        >\n          ×\n        </button>\n        \n        <h2 style={{\n          margin: '0 0 24px 0',\n          color: '#333',\n          fontSize: '24px',\n          fontWeight: '600'\n        }}>\n          {isEditing ? 'Edit Blog' : 'Create Blog'}\n        </h2>\n        \n        <form onSubmit={handleSubmit}>\n          <div style={{ marginBottom: '16px' }}>\n            <label \n              htmlFor=\"title\"\n              style={{\n                display: 'block',\n                marginBottom: '8px',\n                fontWeight: '500',\n                color: '#333'\n              }}\n            >\n              Title\n            </label>\n            <input\n              id=\"title\"\n              type=\"text\"\n              value={title}\n              onChange={handleTitleChange}\n              style={{\n                width: '100%',\n                padding: '12px',\n                border: titleError ? '2px solid #ff4757' : '2px solid #e1e5e9',\n                borderRadius: '8px',\n                fontSize: '16px',\n                boxSizing: 'border-box',\n                transition: 'border-color 0.2s ease'\n              }}\n              onFocus={(e) => {\n                if (!titleError) {\n                  e.currentTarget.style.borderColor = '#4a90e2'\n                }\n              }}\n              onBlur={(e) => {\n                if (!titleError) {\n                  e.currentTarget.style.borderColor = '#e1e5e9'\n                }\n              }}\n              required\n            />\n            {titleError && (\n              <span style={{\n                color: '#ff4757',\n                fontSize: '14px',\n                marginTop: '4px',\n                display: 'block'\n              }}>\n                A blog with this title already exists\n              </span>\n            )}\n          </div>\n          \n          <div style={{ marginBottom: '24px' }}>\n            <label \n              htmlFor=\"detail\"\n              style={{\n                display: 'block',\n                marginBottom: '8px',\n                fontWeight: '500',\n                color: '#333'\n              }}\n            >\n              Detail\n            </label>\n            <textarea\n              id=\"detail\"\n              value={detail}\n              onChange={(e) => setDetail(e.target.value)}\n              style={{\n                width: '100%',\n                padding: '12px',\n                border: '2px solid #e1e5e9',\n                borderRadius: '8px',\n                fontSize: '16px',\n                minHeight: '120px',\n                resize: 'vertical',\n                boxSizing: 'border-box',\n                transition: 'border-color 0.2s ease'\n              }}\n              onFocus={(e) => {\n                e.currentTarget.style.borderColor = '#4a90e2'\n              }}\n              onBlur={(e) => {\n                e.currentTarget.style.borderColor = '#e1e5e9'\n              }}\n              required\n            />\n          </div>\n          \n          <div style={{ display: 'flex', gap: '12px', justifyContent: 'flex-end' }}>\n            <button\n              type=\"button\"\n              onClick={handleClose}\n              style={{\n                padding: '12px 24px',\n                border: '2px solid #e1e5e9',\n                borderRadius: '8px',\n                backgroundColor: 'white',\n                color: '#666',\n                cursor: 'pointer',\n                fontSize: '16px',\n                fontWeight: '500',\n                transition: 'all 0.2s ease'\n              }}\n              onMouseEnter={(e) => {\n                e.currentTarget.style.backgroundColor = '#f8f9fa'\n              }}\n              onMouseLeave={(e) => {\n                e.currentTarget.style.backgroundColor = 'white'\n              }}\n            >\n              Cancel\n            </button>\n            <button\n              type=\"submit\"\n              className=\"submit-btn\"\n              style={{\n                padding: '12px 24px',\n                border: 'none',\n                borderRadius: '8px',\n                backgroundColor: '#4a90e2',\n                color: 'white',\n                cursor: 'pointer',\n                fontSize: '16px',\n                fontWeight: '500',\n                transition: 'all 0.2s ease'\n              }}\n              onMouseEnter={(e) => {\n                e.currentTarget.style.backgroundColor = '#357abd'\n              }}\n              onMouseLeave={(e) => {\n                e.currentTarget.style.backgroundColor = '#4a90e2'\n              }}\n            >\n              {isEditing ? 'Update Blog' : 'Add Blog'}\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm\n```"
        },
        {
          "type": "text",
          "text": "```components/BlogList.tsx\nimport React from 'react'\nimport useBlogStore from '../stores/blog'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogListProps {\n  blogs: BlogItem[]\n}\n\nfunction BlogList({ blogs }: BlogListProps) {\n  const { selectedBlogIndex, selectBlog } = useBlogStore()\n\n  return (\n    <div style={{ \n      width: '300px', \n      height: '100%', \n      overflowY: 'auto',\n      border: '1px solid #e1e5e9',\n      borderRadius: '8px',\n      backgroundColor: '#ffffff',\n      boxShadow: '0 2px 8px rgba(0, 0, 0, 0.1)'\n    }}>\n      {blogs.map((blog, index) => (\n        <div\n          key={index}\n          className=\"list-item\"\n          onClick={() => selectBlog(index)}\n          style={{\n            height: '40px',\n            boxSizing: 'border-box',\n            border: 'none',\n            borderBottom: index < blogs.length - 1 ? '1px solid #e1e5e9' : 'none',\n            padding: '10px 16px',\n            display: 'flex',\n            alignItems: 'center',\n            cursor: 'pointer',\n            backgroundColor: selectedBlogIndex === index ? '#4a90e2' : '#ffffff',\n            color: selectedBlogIndex === index ? '#ffffff' : '#333333',\n            transition: 'all 0.2s ease',\n            fontSize: '14px',\n            fontWeight: selectedBlogIndex === index ? '600' : '400'\n          }}\n          onMouseEnter={(e) => {\n            if (selectedBlogIndex !== index) {\n              e.currentTarget.style.backgroundColor = '#f8f9fa'\n            }\n          }}\n          onMouseLeave={(e) => {\n            if (selectedBlogIndex !== index) {\n              e.currentTarget.style.backgroundColor = '#ffffff'\n            }\n          }}\n        >\n          {blog.title}\n        </div>\n      ))}\n    </div>\n  )\n}\n\nexport default BlogList\n```"
        },
        {
          "type": "text",
          "text": "```components/Header.tsx\nimport React from 'react'\nimport useBlogStore from '../stores/blog'\nimport useRouteStore from '../stores/route'\n\nfunction Header() {\n  const { toggleForm, isLoading, blogs } = useBlogStore()\n  const { navigate } = useRouteStore()\n\n  const handleLoginClick = () => {\n    navigate('/login')\n  }\n\n  return (\n    <header style={{ \n      backgroundColor: '#4a90e2', \n      color: 'white', \n      padding: '20px', \n      textAlign: 'center',\n      position: 'relative'\n    }}>\n      <h1>\n        Hello Blog \n        <span className=\"blog-list-len\" style={{\n          marginLeft: '10px',\n          fontSize: '18px',\n          fontWeight: '400',\n          opacity: 0.8\n        }}>\n          ({blogs.length})\n        </span>\n      </h1>\n      <button\n        onClick={toggleForm}\n        disabled={isLoading}\n        style={{\n          position: 'absolute',\n          right: '80px',\n          top: '50%',\n          transform: 'translateY(-50%)',\n          padding: '12px 24px',\n          border: 'none',\n          borderRadius: '8px',\n          backgroundColor: isLoading ? '#ccc' : '#357abd',\n          color: 'white',\n          cursor: isLoading ? 'not-allowed' : 'pointer',\n          fontSize: '16px',\n          fontWeight: '500',\n          transition: 'all 0.2s ease',\n          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)',\n          opacity: isLoading ? 0.6 : 1\n        }}\n        onMouseEnter={(e) => {\n          if (!isLoading) {\n            e.currentTarget.style.backgroundColor = '#2c5f8e'\n            e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'\n          }\n        }}\n        onMouseLeave={(e) => {\n          if (!isLoading) {\n            e.currentTarget.style.backgroundColor = '#357abd'\n            e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'\n          }\n        }}\n      >\n        Add Blog\n      </button>\n      <button\n        onClick={handleLoginClick}\n        style={{\n          position: 'absolute',\n          right: '20px',\n          top: '50%',\n          transform: 'translateY(-50%)',\n          padding: '12px 16px',\n          border: 'none',\n          borderRadius: '8px',\n          backgroundColor: '#357abd',\n          color: 'white',\n          cursor: 'pointer',\n          fontSize: '16px',\n          fontWeight: '500',\n          transition: 'all 0.2s ease',\n          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)'\n        }}\n        onMouseEnter={(e) => {\n          e.currentTarget.style.backgroundColor = '#2c5f8e'\n          e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'\n        }}\n        onMouseLeave={(e) => {\n          e.currentTarget.style.backgroundColor = '#357abd'\n          e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'\n        }}\n      >\n        🔑\n      </button>\n    </header>\n  )\n}\n\nexport default Header\n```"
        },
        {
          "type": "text",
          "text": "```components/Login.tsx\nimport React from 'react'\n\nfunction Login() {\n  return (\n    <div style={{\n      flex: 1,\n      display: 'flex',\n      justifyContent: 'center',\n      alignItems: 'center'\n    }}>\n      <h1>User Login</h1>\n    </div>\n  )\n}\n\nexport default Login\n```"
        },
        {
          "type": "text",
          "text": "```components/Main.tsx\nimport React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport Search from './Search'\nimport useBlogStore from '../stores/blog'\n\nfunction Main() {\n  const { blogs, selectedBlogIndex, filteredBlogs } = useBlogStore()\n  const displayBlogs = filteredBlogs.length > 0 || blogs.length === 0 ? filteredBlogs : blogs\n  const selectedBlog = displayBlogs[selectedBlogIndex]\n\n  return (\n    <main style={{ \n      flex: 1, \n      padding: '20px', \n      display: 'flex', \n      flexDirection: 'row', \n      alignItems: 'flex-start',\n      gap: '20px'\n    }}>\n      <div style={{ display: 'flex', flexDirection: 'column' }}>\n        <Search />\n        <BlogList blogs={displayBlogs} />\n      </div>\n      <div style={{ flex: 1 }}>\n        <Blog title={selectedBlog?.title || ''} detail={selectedBlog?.detail || ''} />\n      </div>\n    </main>\n  )\n}\n\nexport default Main\n```"
        },
        {
          "type": "text",
          "text": "```components/Search.tsx\nimport React, { useState, useCallback, useRef } from 'react'\nimport useBlogStore from '../stores/blog'\n\nfunction Search() {\n  const [searchKeywords, setSearchKeywords] = useState('')\n  const { searchBlogs, isSearching, clearSearch } = useBlogStore()\n  const timeoutRef = useRef<NodeJS.Timeout | null>(null)\n\n  const debouncedSearch = useCallback((keywords: string) => {\n    if (timeoutRef.current) {\n      clearTimeout(timeoutRef.current)\n    }\n    \n    timeoutRef.current = setTimeout(() => {\n      if (keywords.trim()) {\n        searchBlogs(keywords.trim())\n      } else {\n        clearSearch()\n      }\n    }, 300)\n  }, [searchBlogs, clearSearch])\n\n  const handleInputChange = (e: React.ChangeEvent<HTMLInputElement>) => {\n    const value = e.target.value\n    setSearchKeywords(value)\n    debouncedSearch(value)\n  }\n\n  return (\n    <div style={{\n      width: '200px',\n      boxSizing: 'border-box',\n      marginBottom: '20px'\n    }}>\n      <input\n        type=\"text\"\n        placeholder=\"Search Blogs\"\n        value={searchKeywords}\n        onChange={handleInputChange}\n        style={{\n          width: '100%',\n          padding: '12px',\n          border: '2px solid #e1e5e9',\n          borderRadius: '8px',\n          fontSize: '16px',\n          boxSizing: 'border-box',\n          transition: 'border-color 0.2s ease'\n        }}\n        onFocus={(e) => {\n          e.currentTarget.style.borderColor = '#4a90e2'\n        }}\n        onBlur={(e) => {\n          e.currentTarget.style.borderColor = '#e1e5e9'\n        }}\n      />\n      {isSearching && (\n        <div style={{\n          marginTop: '8px',\n          fontSize: '12px',\n          color: '#666',\n          textAlign: 'center'\n        }}>\n          Searching...\n        </div>\n      )}\n    </div>\n  )\n}\n\nexport default Search\n```"
        },
        {
          "type": "text",
          "text": "```index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)\n```"
        },
        {
          "type": "text",
          "text": "```stores/blog.ts\nimport { create } from 'zustand'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogStore {\n  blogs: BlogItem[]\n  selectedBlogIndex: number\n  formVisible: boolean\n  isLoading: boolean\n  isEditing: boolean\n  editingBlogIndex: number\n  filteredBlogs: BlogItem[]\n  isSearching: boolean\n  selectBlog: (index: number) => void\n  toggleForm: () => void\n  addBlog: (blog: BlogItem) => void\n  deleteBlog: () => void\n  fetchBlogs: () => Promise<void>\n  toggleEditForm: () => void\n  updateBlog: (blog: BlogItem) => void\n  searchBlogs: (keywords: string) => Promise<void>\n  clearSearch: () => void\n}\n\nconst useBlogStore = create<BlogStore>((set, get) => ({\n  blogs: [],\n  selectedBlogIndex: 0,\n  formVisible: false,\n  isLoading: false,\n  isEditing: false,\n  editingBlogIndex: -1,\n  filteredBlogs: [],\n  isSearching: false,\n  selectBlog: (index: number) => set({ selectedBlogIndex: index }),\n  toggleForm: () => set((state) => ({ formVisible: !state.formVisible })),\n  addBlog: (blog: BlogItem) => set((state) => { \n    const newBlogs = [...state.blogs, blog]\n    return {\n      blogs: newBlogs,\n      selectedBlogIndex: newBlogs.length - 1,\n      formVisible: false\n    }\n  }),\n  deleteBlog: () => set((state) => {\n    if (state.blogs.length === 0) return state\n    \n    const newBlogs = state.blogs.filter((_, index) => index !== state.selectedBlogIndex)\n    return {\n      blogs: newBlogs,\n      selectedBlogIndex: newBlogs.length > 0 ? 0 : -1\n    }\n  }),\n  fetchBlogs: async () => {\n    set({ isLoading: true })\n    try {\n      const response = await fetch('/api/blogs')\n      const data = await response.json()\n      set({ \n        blogs: data.blogs,\n        selectedBlogIndex: data.blogs.length > 0 ? 0 : -1,\n        isLoading: false\n      })\n    } catch (error) {\n      console.error('Failed to fetch blogs:', error)\n      set({ isLoading: false })\n    }\n  },\n  toggleEditForm: () => set((state) => ({ \n    formVisible: !state.formVisible,\n    isEditing: !state.formVisible,\n    editingBlogIndex: !state.formVisible ? state.selectedBlogIndex : -1\n  })),\n  updateBlog: (blog: BlogItem) => set((state) => {\n    const newBlogs = [...state.blogs]\n    newBlogs[state.editingBlogIndex] = blog\n    return {\n      blogs: newBlogs,\n      formVisible: false,\n      isEditing: false,\n      editingBlogIndex: -1\n    }\n  }),\n  searchBlogs: async (keywords: string) => {\n    set({ isSearching: true })\n    try {\n      const response = await fetch(`/api/search_blogs?keywords=${encodeURIComponent(keywords)}`)\n      const data = await response.json()\n      set({ \n        filteredBlogs: data.blogs,\n        selectedBlogIndex: data.blogs.length > 0 ? 0 : -1,\n        isSearching: false\n      })\n    } catch (error) {\n      console.error('Failed to search blogs:', error)\n      set({ isSearching: false })\n    }\n  },\n  clearSearch: () => set((state) => ({\n    filteredBlogs: [],\n    selectedBlogIndex: state.blogs.length > 0 ? 0 : -1\n  }))\n}))\n\nexport default useBlogStore\n```"
        },
        {
          "type": "text",
          "text": "```stores/route.ts\nimport { create } from 'zustand'\n\ninterface RouteState {\n  currentRoute: string\n  navigate: (path: string) => void\n}\n\nconst useRouteStore = create<RouteState>((set) => ({\n  currentRoute: window.location.pathname,\n  navigate: (path: string) => {\n    window.history.pushState(null, '', path)\n    set({ currentRoute: path })\n  }\n}))\n\n// Listen to browser history changes\nwindow.addEventListener('popstate', () => {\n  useRouteStore.setState({ currentRoute: window.location.pathname })\n})\n\nexport default useRouteStore\n```"
        },
        {
          "type": "text",
          "text": "1) Add a button with the text '🔀' in Header to append 100,000 blogs to BlogList at one time. Each blog should have a title formatted in regex 'RandomBlog-[\\\\d]{12}', digits in title is random. \n2) Ensure the page will not be stuck when 100000 blogs are appended. \nConstraint: DO NOT USE any third-party packages, ONLY React/Zustand APIs can be used to optimize performance.\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
}
```

## Response
```tsx
components/Header.tsx
import React from 'react'
import useBlogStore from '../stores/blog'
import useRouteStore from '../stores/route'

function Header() {
  const { toggleForm, isLoading, blogs, addBulkBlogs } = useBlogStore()
  const { navigate } = useRouteStore()

  const handleLoginClick = () => {
    navigate('/login')
  }

  const handleBulkAddBlogs = () => {
    const bulkBlogs = Array.from({ length: 100000 }, (_, index) => {
      const randomDigits = Math.floor(Math.random() * 999999999999).toString().padStart(12, '0')
      return {
        title: `RandomBlog-${randomDigits}`,
        detail: `This is the detail for blog ${index + 1} with random ID ${randomDigits}`
      }
    })
    addBulkBlogs(bulkBlogs)
  }

  return (
    <header style={{ 
      backgroundColor: '#4a90e2', 
      color: 'white', 
      padding: '20px', 
      textAlign: 'center',
      position: 'relative'
    }}>
      <h1>
        Hello Blog 
        <span className="blog-list-len" style={{
          marginLeft: '10px',
          fontSize: '18px',
          fontWeight: '400',
          opacity: 0.8
        }}>
          ({blogs.length})
        </span>
      </h1>
      <button
        onClick={handleBulkAddBlogs}
        disabled={isLoading}
        style={{
          position: 'absolute',
          left: '20px',
          top: '50%',
          transform: 'translateY(-50%)',
          padding: '12px 16px',
          border: 'none',
          borderRadius: '8px',
          backgroundColor: isLoading ? '#ccc' : '#357abd',
          color: 'white',
          cursor: isLoading ? 'not-allowed' : 'pointer',
          fontSize: '16px',
          fontWeight: '500',
          transition: 'all 0.2s ease',
          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)',
          opacity: isLoading ? 0.6 : 1
        }}
        onMouseEnter={(e) => {
          if (!isLoading) {
            e.currentTarget.style.backgroundColor = '#2c5f8e'
            e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'
          }
        }}
        onMouseLeave={(e) => {
          if (!isLoading) {
            e.currentTarget.style.backgroundColor = '#357abd'
            e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'
          }
        }}
      >
        🔀
      </button>
      <button
        onClick={toggleForm}
        disabled={isLoading}
        style={{
          position: 'absolute',
          right: '80px',
          top: '50%',
          transform: 'translateY(-50%)',
          padding: '12px 24px',
          border: 'none',
          borderRadius: '8px',
          backgroundColor: isLoading ? '#ccc' : '#357abd',
          color: 'white',
          cursor: isLoading ? 'not-allowed' : 'pointer',
          fontSize: '16px',
          fontWeight: '500',
          transition: 'all 0.2s ease',
          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)',
          opacity: isLoading ? 0.6 : 1
        }}
        onMouseEnter={(e) => {
          if (!isLoading) {
            e.currentTarget.style.backgroundColor = '#2c5f8e'
            e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'
          }
        }}
        onMouseLeave={(e) => {
          if (!isLoading) {
            e.currentTarget.style.backgroundColor = '#357abd'
            e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'
          }
        }}
      >
        Add Blog
      </button>
      <button
        onClick={handleLoginClick}
        style={{
          position: 'absolute',
          right: '20px',
          top: '50%',
          transform: 'translateY(-50%)',
          padding: '12px 16px',
          border: 'none',
          borderRadius: '8px',
          backgroundColor: '#357abd',
          color: 'white',
          cursor: 'pointer',
          fontSize: '16px',
          fontWeight: '500',
          transition: 'all 0.2s ease',
          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)'
        }}
        onMouseEnter={(e) => {
          e.currentTarget.style.backgroundColor = '#2c5f8e'
          e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'
        }}
        onMouseLeave={(e) => {
          e.currentTarget.style.backgroundColor = '#357abd'
          e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'
        }}
      >
        🔑
      </button>
    </header>
  )
}

export default Header
```

```tsx
components/BlogList.tsx
import React, { useState, useEffect, useCallback, useMemo } from 'react'
import useBlogStore from '../stores/blog'

interface BlogItem {
  title: string
  detail: string
}

interface BlogListProps {
  blogs: BlogItem[]
}

function BlogList({ blogs }: BlogListProps) {
  const { selectedBlogIndex, selectBlog } = useBlogStore()
  const [scrollTop, setScrollTop] = useState(0)
  const [containerHeight, setContainerHeight] = useState(400)
  
  const itemHeight = 40
  const visibleCount = Math.ceil(containerHeight / itemHeight) + 2
  const startIndex = Math.max(0, Math.floor(scrollTop / itemHeight) - 1)
  const endIndex = Math.min(blogs.length, startIndex + visibleCount)

  const visibleItems = useMemo(() => {
    return blogs.slice(startIndex, endIndex).map((blog, index) => ({
      ...blog,
      originalIndex: startIndex + index
    }))
  }, [blogs, startIndex, endIndex])

  const totalHeight = blogs.length * itemHeight
  const offsetY = startIndex * itemHeight

  const handleScroll = useCallback((e: React.UIEvent<HTMLDivElement>) => {
    setScrollTop(e.currentTarget.scrollTop)
  }, [])

  const handleResize = useCallback(() => {
    const container = document.querySelector('.blog-list-container')
    if (container) {
      setContainerHeight(container.clientHeight)
    }
  }, [])

  useEffect(() => {
    handleResize()
    window.addEventListener('resize', handleResize)
    return () => window.removeEventListener('resize', handleResize)
  }, [handleResize])

  return (
    <div 
      className="blog-list-container"
      style={{ 
        width: '300px', 
        height: '400px', 
        overflowY: 'auto',
        border: '1px solid #e1e5e9',
        borderRadius: '8px',
        backgroundColor: '#ffffff',
        boxShadow: '0 2px 8px rgba(0, 0, 0, 0.1)'
      }}
      onScroll={handleScroll}
    >
      <div style={{ height: totalHeight, position: 'relative' }}>
        <div style={{ transform: `translateY(${offsetY}px)` }}>
          {visibleItems.map((blog) => (
            <div
              key={blog.originalIndex}
              className="list-item"
              onClick={() => selectBlog(blog.originalIndex)}
              style={{
                height: `${itemHeight}px`,
                boxSizing: 'border-box',
                border: 'none',
                borderBottom: blog.originalIndex < blogs.length - 1 ? '1px solid #e1e5e9' : 'none',
                padding: '10px 16px',
                display: 'flex',
                alignItems: 'center',
                cursor: 'pointer',
                backgroundColor: selectedBlogIndex === blog.originalIndex ? '#4a90e2' : '#ffffff',
                color: selectedBlogIndex === blog.originalIndex ? '#ffffff' : '#333333',
                transition: 'all 0.2s ease',
                fontSize: '14px',
                fontWeight: selectedBlogIndex === blog.originalIndex ? '600' : '400'
              }}
              onMouseEnter={(e) => {
                if (selectedBlogIndex !== blog.originalIndex) {
                  e.currentTarget.style.backgroundColor = '#f8f9fa'
                }
              }}
              onMouseLeave={(e) => {
                if (selectedBlogIndex !== blog.originalIndex) {
                  e.currentTarget.style.backgroundColor = '#ffffff'
                }
              }}
            >
              {blog.title}
            </div>
          ))}
        </div>
      </div>
    </div>
  )
}

export default BlogList
```

```ts
stores/blog.ts
import { create } from 'zustand'

interface BlogItem {
  title: string
  detail: string
}

interface BlogStore {
  blogs: BlogItem[]
  selectedBlogIndex: number
  formVisible: boolean
  isLoading: boolean
  isEditing: boolean
  editingBlogIndex: number
  filteredBlogs: BlogItem[]
  isSearching: boolean
  selectBlog: (index: number) => void
  toggleForm: () => void
  addBlog: (blog: BlogItem) => void
  deleteBlog: () => void
  fetchBlogs: () => Promise<void>
  toggleEditForm: () => void
  updateBlog: (blog: BlogItem) => void
  searchBlogs: (keywords: string) => Promise<void>
  clearSearch: () => void
  addBulkBlogs: (blogs: BlogItem[]) => void
}

const useBlogStore = create<BlogStore>((set, get) => ({
  blogs: [],
  selectedBlogIndex: 0,
  formVisible: false,
  isLoading: false,
  isEditing: false,
  editingBlogIndex: -1,
  filteredBlogs: [],
  isSearching: false,
  selectBlog: (index: number) => set({ selectedBlogIndex: index }),
  toggleForm: () => set((state) => ({ formVisible: !state.formVisible })),
  addBlog: (blog: BlogItem) => set((state) => { 
    const newBlogs = [...state.blogs, blog]
    return {
      blogs: newBlogs,
      selectedBlogIndex: newBlogs.length - 1,
      formVisible: false
    }
  }),
  deleteBlog: () => set((state) => {
    if (state.blogs.length === 0) return state
    
    const newBlogs = state.blogs.filter((_, index) => index !== state.selectedBlogIndex)
    return {
      blogs: newBlogs,
      selectedBlogIndex: newBlogs.length > 0 ? 0 : -1
    }
  }),
  fetchBlogs: async () => {
    set({ isLoading: true })
    try {
      const response = await fetch('/api/blogs')
      const data = await response.json()
      set({ 
        blogs: data.blogs,
        selectedBlogIndex: data.blogs.length > 0 ? 0 : -1,
        isLoading: false
      })
    } catch (error) {
      console.error('Failed to fetch blogs:', error)
      set({ isLoading: false })
    }
  },
  toggleEditForm: () => set((state) => ({ 
    formVisible: !state.formVisible,
    isEditing: !state.formVisible,
    editingBlogIndex: !state.formVisible ? state.selectedBlogIndex : -1
  })),
  updateBlog: (blog: BlogItem) => set((state) => {
    const newBlogs = [...state.blogs]
    newBlogs[state.editingBlogIndex] = blog
    return {
      blogs: newBlogs,
      formVisible: false,
      isEditing: false,
      editingBlogIndex: -1
    }
  }),
  searchBlogs: async (keywords: string) => {
    set({ isSearching: true })
    try {
      const response = await fetch(`/api/search_blogs?keywords=${encodeURIComponent(keywords)}`)
      const data = await response.json()
      set({ 
        filteredBlogs: data.blogs,
        selectedBlogIndex: data.blogs.length > 0 ? 0 : -1,
        isSearching: false
      })
    } catch (error) {
      console.error('Failed to search blogs:', error)
      set({ isSearching: false })
    }
  },
  clearSearch: () => set((state) => ({
    filteredBlogs: [],
    selectedBlogIndex: state.blogs.length > 0 ? 0 : -1
  })),
  addBulkBlogs: (blogs: BlogItem[]) => set((state) => {
    const newBlogs = [...state.blogs, ...blogs]
    return {
      blogs: newBlogs,
      selectedBlogIndex: state.selectedBlogIndex === -1 ? 0 : state.selectedBlogIndex
    }
  })
}))

export default useBlogStore
```
# task-12 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```._dist\n\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��\n```"
        },
        {
          "type": "text",
          "text": "```App.css\nbody {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  display: flex;\n  flex-direction: column;\n  height: 100vh;\n}\n```"
        },
        {
          "type": "text",
          "text": "```App.tsx\nimport React, { useEffect } from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\nimport Login from './components/Login'\nimport useBlogStore from './stores/blog'\nimport useRouteStore from './stores/route'\n\nfunction App() {\n  const { fetchBlogs, isLoading } = useBlogStore()\n  const { currentRoute } = useRouteStore()\n\n  useEffect(() => {\n    fetchBlogs()\n  }, [fetchBlogs])\n\n  const renderContent = () => {\n    if (currentRoute === '/login') {\n      return <Login />\n    }\n    \n    if (isLoading) {\n      return (\n        <div style={{\n          flex: 1,\n          display: 'flex',\n          justifyContent: 'center',\n          alignItems: 'center',\n          fontSize: '18px',\n          color: '#666'\n        }}>\n          Blog is loading\n        </div>\n      )\n    }\n    \n    return <Main />\n  }\n\n  return (\n    <div className=\"App\">\n      <Header />\n      {renderContent()}\n      <BlogForm />\n    </div>\n  )\n}\n\nexport default App\n```"
        },
        {
          "type": "text",
          "text": "```components/Blog.tsx\nimport React from 'react'\nimport useBlogStore from '../stores/blog'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  const { deleteBlog, blogs, toggleEditForm } = useBlogStore()\n\n  const handleDelete = () => {\n    deleteBlog()\n  }\n\n  const handleEdit = () => {\n    toggleEditForm()\n  }\n\n  if (blogs.length === 0) {\n    return (\n      <div style={{\n        display: 'flex',\n        justifyContent: 'center',\n        alignItems: 'center',\n        height: '200px',\n        fontSize: '18px',\n        color: '#666'\n      }}>\n        No Blog\n      </div>\n    )\n  }\n\n  return (\n    <div style={{ position: 'relative' }}>\n      <button\n        className=\"edit-btn\"\n        onClick={handleEdit}\n        style={{\n          position: 'absolute',\n          top: '0',\n          right: '100px',\n          padding: '8px 16px',\n          border: 'none',\n          borderRadius: '6px',\n          backgroundColor: '#4a90e2',\n          color: 'white',\n          cursor: 'pointer',\n          fontSize: '14px',\n          fontWeight: '500',\n          transition: 'all 0.2s ease',\n          boxShadow: '0 2px 4px rgba(74, 144, 226, 0.3)'\n        }}\n        onMouseEnter={(e) => {\n          e.currentTarget.style.backgroundColor = '#357abd'\n          e.currentTarget.style.transform = 'translateY(-1px)'\n          e.currentTarget.style.boxShadow = '0 4px 8px rgba(74, 144, 226, 0.4)'\n        }}\n        onMouseLeave={(e) => {\n          e.currentTarget.style.backgroundColor = '#4a90e2'\n          e.currentTarget.style.transform = 'translateY(0)'\n          e.currentTarget.style.boxShadow = '0 2px 4px rgba(74, 144, 226, 0.3)'\n        }}\n      >\n        Edit\n      </button>\n      <button\n        className=\"delete-btn\"\n        onClick={handleDelete}\n        style={{\n          position: 'absolute',\n          top: '0',\n          right: '0',\n          padding: '8px 16px',\n          border: 'none',\n          borderRadius: '6px',\n          backgroundColor: '#ff4757',\n          color: 'white',\n          cursor: 'pointer',\n          fontSize: '14px',\n          fontWeight: '500',\n          transition: 'all 0.2s ease',\n          boxShadow: '0 2px 4px rgba(255, 71, 87, 0.3)'\n        }}\n        onMouseEnter={(e) => {\n          e.currentTarget.style.backgroundColor = '#ff3742'\n          e.currentTarget.style.transform = 'translateY(-1px)'\n          e.currentTarget.style.boxShadow = '0 4px 8px rgba(255, 71, 87, 0.4)'\n        }}\n        onMouseLeave={(e) => {\n          e.currentTarget.style.backgroundColor = '#ff4757'\n          e.currentTarget.style.transform = 'translateY(0)'\n          e.currentTarget.style.boxShadow = '0 2px 4px rgba(255, 71, 87, 0.3)'\n        }}\n      >\n        Delete\n      </button>\n      <h2 className=\"blog-title\" style={{ width: 'fit-content', fontSize: '24px', marginTop: '0' }}>{title}</h2>\n      <p>{detail}</p>\n    </div>\n  )\n}\n\nexport default Blog\n```"
        },
        {
          "type": "text",
          "text": "```components/BlogForm.tsx\nimport React, { useState, useEffect } from 'react'\nimport useBlogStore from '../stores/blog'\n\nfunction BlogForm() {\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n  const [titleError, setTitleError] = useState(false)\n  const { \n    formVisible, \n    toggleForm, \n    addBlog, \n    blogs, \n    isEditing, \n    editingBlogIndex, \n    toggleEditForm, \n    updateBlog \n  } = useBlogStore()\n\n  useEffect(() => {\n    if (!formVisible) {\n      setTitle('')\n      setDetail('')\n      setTitleError(false)\n    } else if (isEditing && editingBlogIndex !== -1) {\n      const blog = blogs[editingBlogIndex]\n      if (blog) {\n        setTitle(blog.title)\n        setDetail(blog.detail)\n      }\n    }\n  }, [formVisible, isEditing, editingBlogIndex, blogs])\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    \n    const trimmedTitle = title.trim()\n    const trimmedDetail = detail.trim()\n    \n    if (trimmedTitle && trimmedDetail) {\n      const isDuplicate = blogs.some((blog, index) => \n        blog.title.toLowerCase() === trimmedTitle.toLowerCase() && \n        (!isEditing || index !== editingBlogIndex)\n      )\n      \n      if (isDuplicate) {\n        setTitleError(true)\n        return\n      }\n      \n      if (isEditing) {\n        updateBlog({ title: trimmedTitle, detail: trimmedDetail })\n      } else {\n        addBlog({ title: trimmedTitle, detail: trimmedDetail })\n      }\n      \n      setTitle('')\n      setDetail('')\n      setTitleError(false)\n    }\n  }\n\n  const handleTitleChange = (e: React.ChangeEvent<HTMLInputElement>) => {\n    setTitle(e.target.value)\n    if (titleError) {\n      setTitleError(false)\n    }\n  }\n\n  const handleClose = () => {\n    if (isEditing) {\n      toggleEditForm()\n    } else {\n      toggleForm()\n    }\n  }\n\n  if (!formVisible) return null\n\n  return (\n    <div style={{\n      position: 'fixed',\n      top: 0,\n      left: 0,\n      width: '100%',\n      height: '100%',\n      backgroundColor: 'rgba(0, 0, 0, 0.5)',\n      display: 'flex',\n      justifyContent: 'center',\n      alignItems: 'center',\n      zIndex: 1000\n    }}>\n      <div style={{\n        backgroundColor: 'white',\n        borderRadius: '12px',\n        padding: '24px',\n        width: '90%',\n        maxWidth: '500px',\n        position: 'relative',\n        boxShadow: '0 8px 32px rgba(0, 0, 0, 0.2)'\n      }}>\n        <button \n          className=\"close-btn\"\n          onClick={handleClose}\n          style={{\n            position: 'absolute',\n            top: '16px',\n            right: '16px',\n            background: 'none',\n            border: 'none',\n            fontSize: '24px',\n            cursor: 'pointer',\n            color: '#666',\n            width: '32px',\n            height: '32px',\n            display: 'flex',\n            alignItems: 'center',\n            justifyContent: 'center',\n            borderRadius: '50%',\n            transition: 'all 0.2s ease'\n          }}\n          onMouseEnter={(e) => {\n            e.currentTarget.style.backgroundColor = '#f0f0f0'\n          }}\n          onMouseLeave={(e) => {\n            e.currentTarget.style.backgroundColor = 'transparent'\n          }}\n        >\n          ×\n        </button>\n        \n        <h2 style={{\n          margin: '0 0 24px 0',\n          color: '#333',\n          fontSize: '24px',\n          fontWeight: '600'\n        }}>\n          {isEditing ? 'Edit Blog' : 'Create Blog'}\n        </h2>\n        \n        <form onSubmit={handleSubmit}>\n          <div style={{ marginBottom: '16px' }}>\n            <label \n              htmlFor=\"title\"\n              style={{\n                display: 'block',\n                marginBottom: '8px',\n                fontWeight: '500',\n                color: '#333'\n              }}\n            >\n              Title\n            </label>\n            <input\n              id=\"title\"\n              type=\"text\"\n              value={title}\n              onChange={handleTitleChange}\n              style={{\n                width: '100%',\n                padding: '12px',\n                border: titleError ? '2px solid #ff4757' : '2px solid #e1e5e9',\n                borderRadius: '8px',\n                fontSize: '16px',\n                boxSizing: 'border-box',\n                transition: 'border-color 0.2s ease'\n              }}\n              onFocus={(e) => {\n                if (!titleError) {\n                  e.currentTarget.style.borderColor = '#4a90e2'\n                }\n              }}\n              onBlur={(e) => {\n                if (!titleError) {\n                  e.currentTarget.style.borderColor = '#e1e5e9'\n                }\n              }}\n              required\n            />\n            {titleError && (\n              <span style={{\n                color: '#ff4757',\n                fontSize: '14px',\n                marginTop: '4px',\n                display: 'block'\n              }}>\n                A blog with this title already exists\n              </span>\n            )}\n          </div>\n          \n          <div style={{ marginBottom: '24px' }}>\n            <label \n              htmlFor=\"detail\"\n              style={{\n                display: 'block',\n                marginBottom: '8px',\n                fontWeight: '500',\n                color: '#333'\n              }}\n            >\n              Detail\n            </label>\n            <textarea\n              id=\"detail\"\n              value={detail}\n              onChange={(e) => setDetail(e.target.value)}\n              style={{\n                width: '100%',\n                padding: '12px',\n                border: '2px solid #e1e5e9',\n                borderRadius: '8px',\n                fontSize: '16px',\n                minHeight: '120px',\n                resize: 'vertical',\n                boxSizing: 'border-box',\n                transition: 'border-color 0.2s ease'\n              }}\n              onFocus={(e) => {\n                e.currentTarget.style.borderColor = '#4a90e2'\n              }}\n              onBlur={(e) => {\n                e.currentTarget.style.borderColor = '#e1e5e9'\n              }}\n              required\n            />\n          </div>\n          \n          <div style={{ display: 'flex', gap: '12px', justifyContent: 'flex-end' }}>\n            <button\n              type=\"button\"\n              onClick={handleClose}\n              style={{\n                padding: '12px 24px',\n                border: '2px solid #e1e5e9',\n                borderRadius: '8px',\n                backgroundColor: 'white',\n                color: '#666',\n                cursor: 'pointer',\n                fontSize: '16px',\n                fontWeight: '500',\n                transition: 'all 0.2s ease'\n              }}\n              onMouseEnter={(e) => {\n                e.currentTarget.style.backgroundColor = '#f8f9fa'\n              }}\n              onMouseLeave={(e) => {\n                e.currentTarget.style.backgroundColor = 'white'\n              }}\n            >\n              Cancel\n            </button>\n            <button\n              type=\"submit\"\n              className=\"submit-btn\"\n              style={{\n                padding: '12px 24px',\n                border: 'none',\n                borderRadius: '8px',\n                backgroundColor: '#4a90e2',\n                color: 'white',\n                cursor: 'pointer',\n                fontSize: '16px',\n                fontWeight: '500',\n                transition: 'all 0.2s ease'\n              }}\n              onMouseEnter={(e) => {\n                e.currentTarget.style.backgroundColor = '#357abd'\n              }}\n              onMouseLeave={(e) => {\n                e.currentTarget.style.backgroundColor = '#4a90e2'\n              }}\n            >\n              {isEditing ? 'Update Blog' : 'Add Blog'}\n            </button>\n          </div>\n        </form>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogForm\n```"
        },
        {
          "type": "text",
          "text": "```components/BlogList.tsx\nimport React, { useState, useEffect, useCallback, useMemo } from 'react'\nimport useBlogStore from '../stores/blog'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogListProps {\n  blogs: BlogItem[]\n}\n\nfunction BlogList({ blogs }: BlogListProps) {\n  const { selectedBlogIndex, selectBlog } = useBlogStore()\n  const [scrollTop, setScrollTop] = useState(0)\n  const [containerHeight, setContainerHeight] = useState(400)\n  \n  const itemHeight = 40\n  const visibleCount = Math.ceil(containerHeight / itemHeight) + 2\n  const startIndex = Math.max(0, Math.floor(scrollTop / itemHeight) - 1)\n  const endIndex = Math.min(blogs.length, startIndex + visibleCount)\n\n  const visibleItems = useMemo(() => {\n    return blogs.slice(startIndex, endIndex).map((blog, index) => ({\n      ...blog,\n      originalIndex: startIndex + index\n    }))\n  }, [blogs, startIndex, endIndex])\n\n  const totalHeight = blogs.length * itemHeight\n  const offsetY = startIndex * itemHeight\n\n  const handleScroll = useCallback((e: React.UIEvent<HTMLDivElement>) => {\n    setScrollTop(e.currentTarget.scrollTop)\n  }, [])\n\n  const handleResize = useCallback(() => {\n    const container = document.querySelector('.blog-list-container')\n    if (container) {\n      setContainerHeight(container.clientHeight)\n    }\n  }, [])\n\n  useEffect(() => {\n    handleResize()\n    window.addEventListener('resize', handleResize)\n    return () => window.removeEventListener('resize', handleResize)\n  }, [handleResize])\n\n  return (\n    <div \n      className=\"blog-list-container\"\n      style={{ \n        width: '300px', \n        height: '400px', \n        overflowY: 'auto',\n        border: '1px solid #e1e5e9',\n        borderRadius: '8px',\n        backgroundColor: '#ffffff',\n        boxShadow: '0 2px 8px rgba(0, 0, 0, 0.1)'\n      }}\n      onScroll={handleScroll}\n    >\n      <div style={{ height: totalHeight, position: 'relative' }}>\n        <div style={{ transform: `translateY(${offsetY}px)` }}>\n          {visibleItems.map((blog) => (\n            <div\n              key={blog.originalIndex}\n              className=\"list-item\"\n              onClick={() => selectBlog(blog.originalIndex)}\n              style={{\n                height: `${itemHeight}px`,\n                boxSizing: 'border-box',\n                border: 'none',\n                borderBottom: blog.originalIndex < blogs.length - 1 ? '1px solid #e1e5e9' : 'none',\n                padding: '10px 16px',\n                display: 'flex',\n                alignItems: 'center',\n                cursor: 'pointer',\n                backgroundColor: selectedBlogIndex === blog.originalIndex ? '#4a90e2' : '#ffffff',\n                color: selectedBlogIndex === blog.originalIndex ? '#ffffff' : '#333333',\n                transition: 'all 0.2s ease',\n                fontSize: '14px',\n                fontWeight: selectedBlogIndex === blog.originalIndex ? '600' : '400'\n              }}\n              onMouseEnter={(e) => {\n                if (selectedBlogIndex !== blog.originalIndex) {\n                  e.currentTarget.style.backgroundColor = '#f8f9fa'\n                }\n              }}\n              onMouseLeave={(e) => {\n                if (selectedBlogIndex !== blog.originalIndex) {\n                  e.currentTarget.style.backgroundColor = '#ffffff'\n                }\n              }}\n            >\n              {blog.title}\n            </div>\n          ))}\n        </div>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogList\n```"
        },
        {
          "type": "text",
          "text": "```components/Header.tsx\nimport React from 'react'\nimport useBlogStore from '../stores/blog'\nimport useRouteStore from '../stores/route'\n\nfunction Header() {\n  const { toggleForm, isLoading, blogs, addBulkBlogs } = useBlogStore()\n  const { navigate } = useRouteStore()\n\n  const handleLoginClick = () => {\n    navigate('/login')\n  }\n\n  const handleBulkAddBlogs = () => {\n    const bulkBlogs = Array.from({ length: 100000 }, (_, index) => {\n      const randomDigits = Math.floor(Math.random() * 999999999999).toString().padStart(12, '0')\n      return {\n        title: `RandomBlog-${randomDigits}`,\n        detail: `This is the detail for blog ${index + 1} with random ID ${randomDigits}`\n      }\n    })\n    addBulkBlogs(bulkBlogs)\n  }\n\n  return (\n    <header style={{ \n      backgroundColor: '#4a90e2', \n      color: 'white', \n      padding: '20px', \n      textAlign: 'center',\n      position: 'relative'\n    }}>\n      <h1>\n        Hello Blog \n        <span className=\"blog-list-len\" style={{\n          marginLeft: '10px',\n          fontSize: '18px',\n          fontWeight: '400',\n          opacity: 0.8\n        }}>\n          ({blogs.length})\n        </span>\n      </h1>\n      <button\n        onClick={handleBulkAddBlogs}\n        disabled={isLoading}\n        style={{\n          position: 'absolute',\n          left: '20px',\n          top: '50%',\n          transform: 'translateY(-50%)',\n          padding: '12px 16px',\n          border: 'none',\n          borderRadius: '8px',\n          backgroundColor: isLoading ? '#ccc' : '#357abd',\n          color: 'white',\n          cursor: isLoading ? 'not-allowed' : 'pointer',\n          fontSize: '16px',\n          fontWeight: '500',\n          transition: 'all 0.2s ease',\n          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)',\n          opacity: isLoading ? 0.6 : 1\n        }}\n        onMouseEnter={(e) => {\n          if (!isLoading) {\n            e.currentTarget.style.backgroundColor = '#2c5f8e'\n            e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'\n          }\n        }}\n        onMouseLeave={(e) => {\n          if (!isLoading) {\n            e.currentTarget.style.backgroundColor = '#357abd'\n            e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'\n          }\n        }}\n      >\n        🔀\n      </button>\n      <button\n        onClick={toggleForm}\n        disabled={isLoading}\n        style={{\n          position: 'absolute',\n          right: '80px',\n          top: '50%',\n          transform: 'translateY(-50%)',\n          padding: '12px 24px',\n          border: 'none',\n          borderRadius: '8px',\n          backgroundColor: isLoading ? '#ccc' : '#357abd',\n          color: 'white',\n          cursor: isLoading ? 'not-allowed' : 'pointer',\n          fontSize: '16px',\n          fontWeight: '500',\n          transition: 'all 0.2s ease',\n          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)',\n          opacity: isLoading ? 0.6 : 1\n        }}\n        onMouseEnter={(e) => {\n          if (!isLoading) {\n            e.currentTarget.style.backgroundColor = '#2c5f8e'\n            e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'\n          }\n        }}\n        onMouseLeave={(e) => {\n          if (!isLoading) {\n            e.currentTarget.style.backgroundColor = '#357abd'\n            e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'\n          }\n        }}\n      >\n        Add Blog\n      </button>\n      <button\n        onClick={handleLoginClick}\n        style={{\n          position: 'absolute',\n          right: '20px',\n          top: '50%',\n          transform: 'translateY(-50%)',\n          padding: '12px 16px',\n          border: 'none',\n          borderRadius: '8px',\n          backgroundColor: '#357abd',\n          color: 'white',\n          cursor: 'pointer',\n          fontSize: '16px',\n          fontWeight: '500',\n          transition: 'all 0.2s ease',\n          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)'\n        }}\n        onMouseEnter={(e) => {\n          e.currentTarget.style.backgroundColor = '#2c5f8e'\n          e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'\n        }}\n        onMouseLeave={(e) => {\n          e.currentTarget.style.backgroundColor = '#357abd'\n          e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'\n        }}\n      >\n        🔑\n      </button>\n    </header>\n  )\n}\n\nexport default Header\n```"
        },
        {
          "type": "text",
          "text": "```components/Login.tsx\nimport React from 'react'\n\nfunction Login() {\n  return (\n    <div style={{\n      flex: 1,\n      display: 'flex',\n      justifyContent: 'center',\n      alignItems: 'center'\n    }}>\n      <h1>User Login</h1>\n    </div>\n  )\n}\n\nexport default Login\n```"
        },
        {
          "type": "text",
          "text": "```components/Main.tsx\nimport React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport Search from './Search'\nimport useBlogStore from '../stores/blog'\n\nfunction Main() {\n  const { blogs, selectedBlogIndex, filteredBlogs } = useBlogStore()\n  const displayBlogs = filteredBlogs.length > 0 || blogs.length === 0 ? filteredBlogs : blogs\n  const selectedBlog = displayBlogs[selectedBlogIndex]\n\n  return (\n    <main style={{ \n      flex: 1, \n      padding: '20px', \n      display: 'flex', \n      flexDirection: 'row', \n      alignItems: 'flex-start',\n      gap: '20px'\n    }}>\n      <div style={{ display: 'flex', flexDirection: 'column' }}>\n        <Search />\n        <BlogList blogs={displayBlogs} />\n      </div>\n      <div style={{ flex: 1 }}>\n        <Blog title={selectedBlog?.title || ''} detail={selectedBlog?.detail || ''} />\n      </div>\n    </main>\n  )\n}\n\nexport default Main\n```"
        },
        {
          "type": "text",
          "text": "```components/Search.tsx\nimport React, { useState, useCallback, useRef } from 'react'\nimport useBlogStore from '../stores/blog'\n\nfunction Search() {\n  const [searchKeywords, setSearchKeywords] = useState('')\n  const { searchBlogs, isSearching, clearSearch } = useBlogStore()\n  const timeoutRef = useRef<NodeJS.Timeout | null>(null)\n\n  const debouncedSearch = useCallback((keywords: string) => {\n    if (timeoutRef.current) {\n      clearTimeout(timeoutRef.current)\n    }\n    \n    timeoutRef.current = setTimeout(() => {\n      if (keywords.trim()) {\n        searchBlogs(keywords.trim())\n      } else {\n        clearSearch()\n      }\n    }, 300)\n  }, [searchBlogs, clearSearch])\n\n  const handleInputChange = (e: React.ChangeEvent<HTMLInputElement>) => {\n    const value = e.target.value\n    setSearchKeywords(value)\n    debouncedSearch(value)\n  }\n\n  return (\n    <div style={{\n      width: '200px',\n      boxSizing: 'border-box',\n      marginBottom: '20px'\n    }}>\n      <input\n        type=\"text\"\n        placeholder=\"Search Blogs\"\n        value={searchKeywords}\n        onChange={handleInputChange}\n        style={{\n          width: '100%',\n          padding: '12px',\n          border: '2px solid #e1e5e9',\n          borderRadius: '8px',\n          fontSize: '16px',\n          boxSizing: 'border-box',\n          transition: 'border-color 0.2s ease'\n        }}\n        onFocus={(e) => {\n          e.currentTarget.style.borderColor = '#4a90e2'\n        }}\n        onBlur={(e) => {\n          e.currentTarget.style.borderColor = '#e1e5e9'\n        }}\n      />\n      {isSearching && (\n        <div style={{\n          marginTop: '8px',\n          fontSize: '12px',\n          color: '#666',\n          textAlign: 'center'\n        }}>\n          Searching...\n        </div>\n      )}\n    </div>\n  )\n}\n\nexport default Search\n```"
        },
        {
          "type": "text",
          "text": "```index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)\n```"
        },
        {
          "type": "text",
          "text": "```stores/blog.ts\nimport { create } from 'zustand'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogStore {\n  blogs: BlogItem[]\n  selectedBlogIndex: number\n  formVisible: boolean\n  isLoading: boolean\n  isEditing: boolean\n  editingBlogIndex: number\n  filteredBlogs: BlogItem[]\n  isSearching: boolean\n  selectBlog: (index: number) => void\n  toggleForm: () => void\n  addBlog: (blog: BlogItem) => void\n  deleteBlog: () => void\n  fetchBlogs: () => Promise<void>\n  toggleEditForm: () => void\n  updateBlog: (blog: BlogItem) => void\n  searchBlogs: (keywords: string) => Promise<void>\n  clearSearch: () => void\n  addBulkBlogs: (blogs: BlogItem[]) => void\n}\n\nconst useBlogStore = create<BlogStore>((set, get) => ({\n  blogs: [],\n  selectedBlogIndex: 0,\n  formVisible: false,\n  isLoading: false,\n  isEditing: false,\n  editingBlogIndex: -1,\n  filteredBlogs: [],\n  isSearching: false,\n  selectBlog: (index: number) => set({ selectedBlogIndex: index }),\n  toggleForm: () => set((state) => ({ formVisible: !state.formVisible })),\n  addBlog: (blog: BlogItem) => set((state) => { \n    const newBlogs = [...state.blogs, blog]\n    return {\n      blogs: newBlogs,\n      selectedBlogIndex: newBlogs.length - 1,\n      formVisible: false\n    }\n  }),\n  deleteBlog: () => set((state) => {\n    if (state.blogs.length === 0) return state\n    \n    const newBlogs = state.blogs.filter((_, index) => index !== state.selectedBlogIndex)\n    return {\n      blogs: newBlogs,\n      selectedBlogIndex: newBlogs.length > 0 ? 0 : -1\n    }\n  }),\n  fetchBlogs: async () => {\n    set({ isLoading: true })\n    try {\n      const response = await fetch('/api/blogs')\n      const data = await response.json()\n      set({ \n        blogs: data.blogs,\n        selectedBlogIndex: data.blogs.length > 0 ? 0 : -1,\n        isLoading: false\n      })\n    } catch (error) {\n      console.error('Failed to fetch blogs:', error)\n      set({ isLoading: false })\n    }\n  },\n  toggleEditForm: () => set((state) => ({ \n    formVisible: !state.formVisible,\n    isEditing: !state.formVisible,\n    editingBlogIndex: !state.formVisible ? state.selectedBlogIndex : -1\n  })),\n  updateBlog: (blog: BlogItem) => set((state) => {\n    const newBlogs = [...state.blogs]\n    newBlogs[state.editingBlogIndex] = blog\n    return {\n      blogs: newBlogs,\n      formVisible: false,\n      isEditing: false,\n      editingBlogIndex: -1\n    }\n  }),\n  searchBlogs: async (keywords: string) => {\n    set({ isSearching: true })\n    try {\n      const response = await fetch(`/api/search_blogs?keywords=${encodeURIComponent(keywords)}`)\n      const data = await response.json()\n      set({ \n        filteredBlogs: data.blogs,\n        selectedBlogIndex: data.blogs.length > 0 ? 0 : -1,\n        isSearching: false\n      })\n    } catch (error) {\n      console.error('Failed to search blogs:', error)\n      set({ isSearching: false })\n    }\n  },\n  clearSearch: () => set((state) => ({\n    filteredBlogs: [],\n    selectedBlogIndex: state.blogs.length > 0 ? 0 : -1\n  })),\n  addBulkBlogs: (blogs: BlogItem[]) => set((state) => {\n    const newBlogs = [...state.blogs, ...blogs]\n    return {\n      blogs: newBlogs,\n      selectedBlogIndex: state.selectedBlogIndex === -1 ? 0 : state.selectedBlogIndex\n    }\n  })\n}))\n\nexport default useBlogStore\n```"
        },
        {
          "type": "text",
          "text": "```stores/route.ts\nimport { create } from 'zustand'\n\ninterface RouteState {\n  currentRoute: string\n  navigate: (path: string) => void\n}\n\nconst useRouteStore = create<RouteState>((set) => ({\n  currentRoute: window.location.pathname,\n  navigate: (path: string) => {\n    window.history.pushState(null, '', path)\n    set({ currentRoute: path })\n  }\n}))\n\n// Listen to browser history changes\nwindow.addEventListener('popstate', () => {\n  useRouteStore.setState({ currentRoute: window.location.pathname })\n})\n\nexport default useRouteStore\n```"
        },
        {
          "type": "text",
          "text": "1) Enable Markdown text input for blog details. Preview the Markdown in Blog.tsx. \n2) Develop a utility to reuse Markdown-related logic. \n3) Prevent XSS attacks. \nConstraint: DO NOT use any third-party packages; ONLY React/Zustand APIs are permitted.\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
}
```

## Response
```tsx
components/BlogForm.tsx
import React, { useState, useEffect } from 'react'
import useBlogStore from '../stores/blog'

function BlogForm() {
  const [title, setTitle] = useState('')
  const [detail, setDetail] = useState('')
  const [titleError, setTitleError] = useState(false)
  const [isPreviewMode, setIsPreviewMode] = useState(false)
  const { 
    formVisible, 
    toggleForm, 
    addBlog, 
    blogs, 
    isEditing, 
    editingBlogIndex, 
    toggleEditForm, 
    updateBlog 
  } = useBlogStore()

  useEffect(() => {
    if (!formVisible) {
      setTitle('')
      setDetail('')
      setTitleError(false)
      setIsPreviewMode(false)
    } else if (isEditing && editingBlogIndex !== -1) {
      const blog = blogs[editingBlogIndex]
      if (blog) {
        setTitle(blog.title)
        setDetail(blog.detail)
      }
    }
  }, [formVisible, isEditing, editingBlogIndex, blogs])

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    
    const trimmedTitle = title.trim()
    const trimmedDetail = detail.trim()
    
    if (trimmedTitle && trimmedDetail) {
      const isDuplicate = blogs.some((blog, index) => 
        blog.title.toLowerCase() === trimmedTitle.toLowerCase() && 
        (!isEditing || index !== editingBlogIndex)
      )
      
      if (isDuplicate) {
        setTitleError(true)
        return
      }
      
      if (isEditing) {
        updateBlog({ title: trimmedTitle, detail: trimmedDetail })
      } else {
        addBlog({ title: trimmedTitle, detail: trimmedDetail })
      }
      
      setTitle('')
      setDetail('')
      setTitleError(false)
      setIsPreviewMode(false)
    }
  }

  const handleTitleChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    setTitle(e.target.value)
    if (titleError) {
      setTitleError(false)
    }
  }

  const handleClose = () => {
    if (isEditing) {
      toggleEditForm()
    } else {
      toggleForm()
    }
  }

  const renderMarkdownPreview = (text: string) => {
    // Parse markdown without XSS vulnerabilities
    const escapeHtml = (text: string): string => {
      const div = document.createElement('div')
      div.textContent = text
      return div.innerHTML
    }

    const parseMarkdown = (text: string): string => {
      let html = escapeHtml(text)
      
      // Headers
      html = html.replace(/^### (.*$)/gim, '<h3>$1</h3>')
      html = html.replace(/^## (.*$)/gim, '<h2>$1</h2>')
      html = html.replace(/^# (.*$)/gim, '<h1>$1</h1>')
      
      // Bold
      html = html.replace(/\*\*(.*?)\*\*/g, '<strong>$1</strong>')
      
      // Italic
      html = html.replace(/\*(.*?)\*/g, '<em>$1</em>')
      
      // Code blocks
      html = html.replace(/```([\s\S]*?)```/g, '<pre><code>$1</code></pre>')
      
      // Inline code
      html = html.replace(/`([^`]+)`/g, '<code>$1</code>')
      
      // Links (safe)
      html = html.replace(/\[([^\]]+)\]\(([^)]+)\)/g, '<a href="$2" target="_blank" rel="noopener noreferrer">$1</a>')
      
      // Line breaks
      html = html.replace(/\n/g, '<br>')
      
      return html
    }

    return parseMarkdown(text)
  }

  if (!formVisible) return null

  return (
    <div style={{
      position: 'fixed',
      top: 0,
      left: 0,
      width: '100%',
      height: '100%',
      backgroundColor: 'rgba(0, 0, 0, 0.5)',
      display: 'flex',
      justifyContent: 'center',
      alignItems: 'center',
      zIndex: 1000
    }}>
      <div style={{
        backgroundColor: 'white',
        borderRadius: '12px',
        padding: '24px',
        width: '90%',
        maxWidth: '800px',
        position: 'relative',
        boxShadow: '0 8px 32px rgba(0, 0, 0, 0.2)',
        maxHeight: '90vh',
        overflow: 'auto'
      }}>
        <button 
          className="close-btn"
          onClick={handleClose}
          style={{
            position: 'absolute',
            top: '16px',
            right: '16px',
            background: 'none',
            border: 'none',
            fontSize: '24px',
            cursor: 'pointer',
            color: '#666',
            width: '32px',
            height: '32px',
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'center',
            borderRadius: '50%',
            transition: 'all 0.2s ease'
          }}
          onMouseEnter={(e) => {
            e.currentTarget.style.backgroundColor = '#f0f0f0'
          }}
          onMouseLeave={(e) => {
            e.currentTarget.style.backgroundColor = 'transparent'
          }}
        >
          ×
        </button>
        
        <h2 style={{
          margin: '0 0 24px 0',
          color: '#333',
          fontSize: '24px',
          fontWeight: '600'
        }}>
          {isEditing ? 'Edit Blog' : 'Create Blog'}
        </h2>
        
        <form onSubmit={handleSubmit}>
          <div style={{ marginBottom: '16px' }}>
            <label 
              htmlFor="title"
              style={{
                display: 'block',
                marginBottom: '8px',
                fontWeight: '500',
                color: '#333'
              }}
            >
              Title
            </label>
            <input
              id="title"
              type="text"
              value={title}
              onChange={handleTitleChange}
              style={{
                width: '100%',
                padding: '12px',
                border: titleError ? '2px solid #ff4757' : '2px solid #e1e5e9',
                borderRadius: '8px',
                fontSize: '16px',
                boxSizing: 'border-box',
                transition: 'border-color 0.2s ease'
              }}
              onFocus={(e) => {
                if (!titleError) {
                  e.currentTarget.style.borderColor = '#4a90e2'
                }
              }}
              onBlur={(e) => {
                if (!titleError) {
                  e.currentTarget.style.borderColor = '#e1e5e9'
                }
              }}
              required
            />
            {titleError && (
              <span style={{
                color: '#ff4757',
                fontSize: '14px',
                marginTop: '4px',
                display: 'block'
              }}>
                A blog with this title already exists
              </span>
            )}
          </div>
          
          <div style={{ marginBottom: '16px' }}>
            <div style={{
              display: 'flex',
              justifyContent: 'space-between',
              alignItems: 'center',
              marginBottom: '8px'
            }}>
              <label 
                htmlFor="detail"
                style={{
                  fontWeight: '500',
                  color: '#333'
                }}
              >
                Detail (Markdown supported)
              </label>
              <button
                type="button"
                onClick={() => setIsPreviewMode(!isPreviewMode)}
                style={{
                  padding: '4px 12px',
                  border: '1px solid #e1e5e9',
                  borderRadius: '6px',
                  backgroundColor: isPreviewMode ? '#4a90e2' : 'white',
                  color: isPreviewMode ? 'white' : '#666',
                  cursor: 'pointer',
                  fontSize: '12px',
                  fontWeight: '500',
                  transition: 'all 0.2s ease'
                }}
              >
                {isPreviewMode ? 'Edit' : 'Preview'}
              </button>
            </div>
            
            {isPreviewMode ? (
              <div
                style={{
                  width: '100%',
                  padding: '12px',
                  border: '2px solid #e1e5e9',
                  borderRadius: '8px',
                  fontSize: '16px',
                  minHeight: '120px',
                  boxSizing: 'border-box',
                  backgroundColor: '#f8f9fa'
                }}
                dangerouslySetInnerHTML={{ __html: renderMarkdownPreview(detail) }}
              />
            ) : (
              <textarea
                id="detail"
                value={detail}
                onChange={(e) => setDetail(e.target.value)}
                style={{
                  width: '100%',
                  padding: '12px',
                  border: '2px solid #e1e5e9',
                  borderRadius: '8px',
                  fontSize: '16px',
                  minHeight: '120px',
                  resize: 'vertical',
                  boxSizing: 'border-box',
                  transition: 'border-color 0.2s ease'
                }}
                onFocus={(e) => {
                  e.currentTarget.style.borderColor = '#4a90e2'
                }}
                onBlur={(e) => {
                  e.currentTarget.style.borderColor = '#e1e5e9'
                }}
                required
                placeholder="Write your blog content here. Supports **bold**, *italic*, `code`, and more!"
              />
            )}
          </div>
          
          <div style={{ display: 'flex', gap: '12px', justifyContent: 'flex-end' }}>
            <button
              type="button"
              onClick={handleClose}
              style={{
                padding: '12px 24px',
                border: '2px solid #e1e5e9',
                borderRadius: '8px',
                backgroundColor: 'white',
                color: '#666',
                cursor: 'pointer',
                fontSize: '16px',
                fontWeight: '500',
                transition: 'all 0.2s ease'
              }}
              onMouseEnter={(e) => {
                e.currentTarget.style.backgroundColor = '#f8f9fa'
              }}
              onMouseLeave={(e) => {
                e.currentTarget.style.backgroundColor = 'white'
              }}
            >
              Cancel
            </button>
            <button
              type="submit"
              className="submit-btn"
              style={{
                padding: '12px 24px',
                border: 'none',
                borderRadius: '8px',
                backgroundColor: '#4a90e2',
                color: 'white',
                cursor: 'pointer',
                fontSize: '16px',
                fontWeight: '500',
                transition: 'all 0.2s ease'
              }}
              onMouseEnter={(e) => {
                e.currentTarget.style.backgroundColor = '#357abd'
              }}
              onMouseLeave={(e) => {
                e.currentTarget.style.backgroundColor = '#4a90e2'
              }}
            >
              {isEditing ? 'Update Blog' : 'Add Blog'}
            </button>
          </div>
        </form>
      </div>
    </div>
  )
}

export default BlogForm
```

```ts
utils/markdownUtils.ts
export const escapeHtml = (text: string): string => {
  const div = document.createElement('div')
  div.textContent = text
  return div.innerHTML
}

export const parseMarkdown = (text: string): string => {
  let html = escapeHtml(text)
  
  // Headers (from most specific to least specific)
  html = html.replace(/^### (.*$)/gim, '<h3>$1</h3>')
  html = html.replace(/^## (.*$)/gim, '<h2>$1</h2>')
  html = html.replace(/^# (.*$)/gim, '<h1>$1</h1>')
  
  // Bold
  html = html.replace(/\*\*(.*?)\*\*/g, '<strong>$1</strong>')
  
  // Italic (process after bold to avoid conflicts)
  html = html.replace(/(?<!\*)\*([^*]+)\*(?!\*)/g, '<em>$1</em>')
  
  // Code blocks (process before inline code)
  html = html.replace(/```([\s\S]*?)```/g, '<pre><code>$1</code></pre>')
  
  // Inline code
  html = html.replace(/`([^`]+)`/g, '<code>$1</code>')
  
  // Links (safe with noopener noreferrer)
  html = html.replace(/\[([^\]]+)\]\(([^)]+)\)/g, '<a href="$2" target="_blank" rel="noopener noreferrer">$1</a>')
  
  // Unordered lists
  html = html.replace(/^\* (.+$)/gim, '<li>$1</li>')
  html = html.replace(/(<li>.*<\/li>)/gs, '<ul>$1</ul>')
  
  // Ordered lists
  html = html.replace(/^\d+\. (.+$)/gim, '<li>$1</li>')
  html = html.replace(/(<li>.*<\/li>)/gs, (match) => {
    if (!match.includes('<ul>')) {
      return `<ol>${match}</ol>`
    }
    return match
  })
  
  // Blockquotes
  html = html.replace(/^> (.+$)/gim, '<blockquote>$1</blockquote>')
  
  // Line breaks
  html = html.replace(/\n/g, '<br>')
  
  return html
}

export const sanitizeMarkdown = (text: string): string => {
  // Additional sanitization if needed
  // Remove any potentially dangerous HTML that might have slipped through
  const dangerous = /<script|<iframe|<object|<embed|<link|<meta|javascript:|data:/gi
  return text.replace(dangerous, '')
}

export const renderMarkdown = (text: string): string => {
  const parsed = parseMarkdown(text)
  return sanitizeMarkdown(parsed)
}
```

```tsx
components/Blog.tsx
import React from 'react'
import useBlogStore from '../stores/blog'
import { renderMarkdown } from '../utils/markdownUtils'

interface BlogProps {
  title: string
  detail: string
}

function Blog({ title, detail }: BlogProps) {
  const { deleteBlog, blogs, toggleEditForm } = useBlogStore()

  const handleDelete = () => {
    deleteBlog()
  }

  const handleEdit = () => {
    toggleEditForm()
  }

  if (blogs.length === 0) {
    return (
      <div style={{
        display: 'flex',
        justifyContent: 'center',
        alignItems: 'center',
        height: '200px',
        fontSize: '18px',
        color: '#666'
      }}>
        No Blog
      </div>
    )
  }

  return (
    <div style={{ position: 'relative' }}>
      <button
        className="edit-btn"
        onClick={handleEdit}
        style={{
          position: 'absolute',
          top: '0',
          right: '100px',
          padding: '8px 16px',
          border: 'none',
          borderRadius: '6px',
          backgroundColor: '#4a90e2',
          color: 'white',
          cursor: 'pointer',
          fontSize: '14px',
          fontWeight: '500',
          transition: 'all 0.2s ease',
          boxShadow: '0 2px 4px rgba(74, 144, 226, 0.3)'
        }}
        onMouseEnter={(e) => {
          e.currentTarget.style.backgroundColor = '#357abd'
          e.currentTarget.style.transform = 'translateY(-1px)'
          e.currentTarget.style.boxShadow = '0 4px 8px rgba(74, 144, 226, 0.4)'
        }}
        onMouseLeave={(e) => {
          e.currentTarget.style.backgroundColor = '#4a90e2'
          e.currentTarget.style.transform = 'translateY(0)'
          e.currentTarget.style.boxShadow = '0 2px 4px rgba(74, 144, 226, 0.3)'
        }}
      >
        Edit
      </button>
      <button
        className="delete-btn"
        onClick={handleDelete}
        style={{
          position: 'absolute',
          top: '0',
          right: '0',
          padding: '8px 16px',
          border: 'none',
          borderRadius: '6px',
          backgroundColor: '#ff4757',
          color: 'white',
          cursor: 'pointer',
          fontSize: '14px',
          fontWeight: '500',
          transition: 'all 0.2s ease',
          boxShadow: '0 2px 4px rgba(255, 71, 87, 0.3)'
        }}
        onMouseEnter={(e) => {
          e.currentTarget.style.backgroundColor = '#ff3742'
          e.currentTarget.style.transform = 'translateY(-1px)'
          e.currentTarget.style.boxShadow = '0 4px 8px rgba(255, 71, 87, 0.4)'
        }}
        onMouseLeave={(e) => {
          e.currentTarget.style.backgroundColor = '#ff4757'
          e.currentTarget.style.transform = 'translateY(0)'
          e.currentTarget.style.boxShadow = '0 2px 4px rgba(255, 71, 87, 0.3)'
        }}
      >
        Delete
      </button>
      <h2 className="blog-title" style={{ width: 'fit-content', fontSize: '24px', marginTop: '0' }}>{title}</h2>
      <div 
        style={{
          lineHeight: '1.6',
          color: '#333'
        }}
        dangerouslySetInnerHTML={{ __html: renderMarkdown(detail) }}
      />
      <style>{`
        .blog-content h1 { font-size: 2em; margin: 0.67em 0; }
        .blog-content h2 { font-size: 1.5em; margin: 0.83em 0; }
        .blog-content h3 { font-size: 1.17em; margin: 1em 0; }
        .blog-content pre { background-color: #f4f4f4; padding: 10px; border-radius: 4px; overflow-x: auto; }
        .blog-content code { background-color: #f4f4f4; padding: 2px 4px; border-radius: 3px; font-family: monospace; }
        .blog-content pre code { background-color: transparent; padding: 0; }
        .blog-content blockquote { margin: 0; padding: 10px 20px; background-color: #f9f9f9; border-left: 4px solid #ccc; }
        .blog-content ul, .blog-content ol { padding-left: 20px; }
        .blog-content a { color: #4a90e2; text-decoration: none; }
        .blog-content a:hover { text-decoration: underline; }
      `}</style>
    </div>
  )
}

export default Blog
```
# task-12 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```._dist\n\u0000\u0005\u0016\u0007\u0000\u0002\u0000\u0000Mac OS X        \u0000\u0002\u0000\u0000\u0000\t\u0000\u0000\u00002\u0000\u0000\u000e�\u0000\u0000\u0000\u0002\u0000\u0000\u000e�\u0000\u0000\u0001\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000ATTR\u0000\u0000\u0000\u0000\u0000\u0000\u000e�\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000�\u0000\u0000\u0000\u000b\u0000\u0000\u0015com.apple.provenance\u0000\u0001\u0002\u0000\u000f�o���~�\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001eThis resource fork intentionally left blank   \u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0001\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001e\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u0000\u001c\u0000\u001e��\n```"
        },
        {
          "type": "text",
          "text": "```App.css\nbody {\n  margin: 0;\n  padding: 0;\n}\n\n.App {\n  display: flex;\n  flex-direction: column;\n  height: 100vh;\n}\n```"
        },
        {
          "type": "text",
          "text": "```App.tsx\nimport React, { useEffect } from 'react'\nimport './App.css'\nimport Header from './components/Header'\nimport Main from './components/Main'\nimport BlogForm from './components/BlogForm'\nimport Login from './components/Login'\nimport useBlogStore from './stores/blog'\nimport useRouteStore from './stores/route'\n\nfunction App() {\n  const { fetchBlogs, isLoading } = useBlogStore()\n  const { currentRoute } = useRouteStore()\n\n  useEffect(() => {\n    fetchBlogs()\n  }, [fetchBlogs])\n\n  const renderContent = () => {\n    if (currentRoute === '/login') {\n      return <Login />\n    }\n    \n    if (isLoading) {\n      return (\n        <div style={{\n          flex: 1,\n          display: 'flex',\n          justifyContent: 'center',\n          alignItems: 'center',\n          fontSize: '18px',\n          color: '#666'\n        }}>\n          Blog is loading\n        </div>\n      )\n    }\n    \n    return <Main />\n  }\n\n  return (\n    <div className=\"App\">\n      <Header />\n      {renderContent()}\n      <BlogForm />\n    </div>\n  )\n}\n\nexport default App\n```"
        },
        {
          "type": "text",
          "text": "```components/Blog.tsx\nimport React from 'react'\nimport useBlogStore from '../stores/blog'\nimport { renderMarkdown } from '../utils/markdownUtils'\n\ninterface BlogProps {\n  title: string\n  detail: string\n}\n\nfunction Blog({ title, detail }: BlogProps) {\n  const { deleteBlog, blogs, toggleEditForm } = useBlogStore()\n\n  const handleDelete = () => {\n    deleteBlog()\n  }\n\n  const handleEdit = () => {\n    toggleEditForm()\n  }\n\n  if (blogs.length === 0) {\n    return (\n      <div style={{\n        display: 'flex',\n        justifyContent: 'center',\n        alignItems: 'center',\n        height: '200px',\n        fontSize: '18px',\n        color: '#666'\n      }}>\n        No Blog\n      </div>\n    )\n  }\n\n  return (\n    <div style={{ position: 'relative' }}>\n      <button\n        className=\"edit-btn\"\n        onClick={handleEdit}\n        style={{\n          position: 'absolute',\n          top: '0',\n          right: '100px',\n          padding: '8px 16px',\n          border: 'none',\n          borderRadius: '6px',\n          backgroundColor: '#4a90e2',\n          color: 'white',\n          cursor: 'pointer',\n          fontSize: '14px',\n          fontWeight: '500',\n          transition: 'all 0.2s ease',\n          boxShadow: '0 2px 4px rgba(74, 144, 226, 0.3)'\n        }}\n        onMouseEnter={(e) => {\n          e.currentTarget.style.backgroundColor = '#357abd'\n          e.currentTarget.style.transform = 'translateY(-1px)'\n          e.currentTarget.style.boxShadow = '0 4px 8px rgba(74, 144, 226, 0.4)'\n        }}\n        onMouseLeave={(e) => {\n          e.currentTarget.style.backgroundColor = '#4a90e2'\n          e.currentTarget.style.transform = 'translateY(0)'\n          e.currentTarget.style.boxShadow = '0 2px 4px rgba(74, 144, 226, 0.3)'\n        }}\n      >\n        Edit\n      </button>\n      <button\n        className=\"delete-btn\"\n        onClick={handleDelete}\n        style={{\n          position: 'absolute',\n          top: '0',\n          right: '0',\n          padding: '8px 16px',\n          border: 'none',\n          borderRadius: '6px',\n          backgroundColor: '#ff4757',\n          color: 'white',\n          cursor: 'pointer',\n          fontSize: '14px',\n          fontWeight: '500',\n          transition: 'all 0.2s ease',\n          boxShadow: '0 2px 4px rgba(255, 71, 87, 0.3)'\n        }}\n        onMouseEnter={(e) => {\n          e.currentTarget.style.backgroundColor = '#ff3742'\n          e.currentTarget.style.transform = 'translateY(-1px)'\n          e.currentTarget.style.boxShadow = '0 4px 8px rgba(255, 71, 87, 0.4)'\n        }}\n        onMouseLeave={(e) => {\n          e.currentTarget.style.backgroundColor = '#ff4757'\n          e.currentTarget.style.transform = 'translateY(0)'\n          e.currentTarget.style.boxShadow = '0 2px 4px rgba(255, 71, 87, 0.3)'\n        }}\n      >\n        Delete\n      </button>\n      <h2 className=\"blog-title\" style={{ width: 'fit-content', fontSize: '24px', marginTop: '0' }}>{title}</h2>\n      <div \n        style={{\n          lineHeight: '1.6',\n          color: '#333'\n        }}\n        dangerouslySetInnerHTML={{ __html: renderMarkdown(detail) }}\n      />\n      <style>{`\n        .blog-content h1 { font-size: 2em; margin: 0.67em 0; }\n        .blog-content h2 { font-size: 1.5em; margin: 0.83em 0; }\n        .blog-content h3 { font-size: 1.17em; margin: 1em 0; }\n        .blog-content pre { background-color: #f4f4f4; padding: 10px; border-radius: 4px; overflow-x: auto; }\n        .blog-content code { background-color: #f4f4f4; padding: 2px 4px; border-radius: 3px; font-family: monospace; }\n        .blog-content pre code { background-color: transparent; padding: 0; }\n        .blog-content blockquote { margin: 0; padding: 10px 20px; background-color: #f9f9f9; border-left: 4px solid #ccc; }\n        .blog-content ul, .blog-content ol { padding-left: 20px; }\n        .blog-content a { color: #4a90e2; text-decoration: none; }\n        .blog-content a:hover { text-decoration: underline; }\n      `}</style>\n    </div>\n  )\n}\n\nexport default Blog\n```"
        },
        {
          "type": "text",
          "text": "```components/BlogForm.tsx\nimport React, { useState, useEffect } from 'react'\nimport useBlogStore from '../stores/blog'\n\nfunction BlogForm() {\n  const [title, setTitle] = useState('')\n  const [detail, setDetail] = useState('')\n  const [titleError, setTitleError] = useState(false)\n  const [isPreviewMode, setIsPreviewMode] = useState(false)\n  const { \n    formVisible, \n    toggleForm, \n    addBlog, \n    blogs, \n    isEditing, \n    editingBlogIndex, \n    toggleEditForm, \n    updateBlog \n  } = useBlogStore()\n\n  useEffect(() => {\n    if (!formVisible) {\n      setTitle('')\n      setDetail('')\n      setTitleError(false)\n      setIsPreviewMode(false)\n    } else if (isEditing && editingBlogIndex !== -1) {\n      const blog = blogs[editingBlogIndex]\n      if (blog) {\n        setTitle(blog.title)\n        setDetail(blog.detail)\n      }\n    }\n  }, [formVisible, isEditing, editingBlogIndex, blogs])\n\n  const handleSubmit = (e: React.FormEvent) => {\n    e.preventDefault()\n    \n    const trimmedTitle = title.trim()\n    const trimmedDetail = detail.trim()\n    \n    if (trimmedTitle && trimmedDetail) {\n      const isDuplicate = blogs.some((blog, index) => \n        blog.title.toLowerCase() === trimmedTitle.toLowerCase() && \n        (!isEditing || index !== editingBlogIndex)\n      )\n      \n      if (isDuplicate) {\n        setTitleError(true)\n        return\n      }\n      \n      if (isEditing) {\n        updateBlog({ title: trimmedTitle, detail: trimmedDetail })\n      } else {\n        addBlog({ title: trimmedTitle, detail: trimmedDetail })\n      }\n      \n      setTitle('')\n      setDetail('')\n      setTitleError(false)\n      setIsPreviewMode(false)\n    }\n  }\n\n  const handleTitleChange = (e: React.ChangeEvent<HTMLInputElement>) => {\n    setTitle(e.target.value)\n    if (titleError) {\n      setTitleError(false)\n    }\n  }\n\n  const handleClose = () => {\n    if (isEditing) {\n      toggleEditForm()\n    } else {\n      toggleForm()\n    }\n  }\n\n  const renderMarkdownPreview = (text: string) => {\n    // Parse markdown without XSS vulnerabilities\n    const escapeHtml = (text: string): string => {\n      const div = document.createElement('div')\n      div.textContent = text\n      return div.innerHTML\n    }\n\n    const parseMarkdown = (text: string): string => {\n      let html = escapeHtml(text)\n      \n      // Headers\n      html = html.replace(/^### (.*$)/gim, '<h3>$1</h3>')\n      html = html.replace(/^## (.*$)/gim, '<h2>$1</h2>')\n      html = html.replace(/^# (.*$)/gim, '<h1>$1</h1>')\n      \n      // Bold\n      html = html.replace(/\\*\\*(.*?)\\*\\*/g, '<strong>$1</strong>')\n      \n      // Italic\n      html = html.replace(/\\*(.*?)\\*/g, '<em>$1</em>')\n      \n      // Code blocks\n      html = html.replace(/\n```"
        },
        {
          "type": "text",
          "text": "```components/BlogList.tsx\nimport React, { useState, useEffect, useCallback, useMemo } from 'react'\nimport useBlogStore from '../stores/blog'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogListProps {\n  blogs: BlogItem[]\n}\n\nfunction BlogList({ blogs }: BlogListProps) {\n  const { selectedBlogIndex, selectBlog } = useBlogStore()\n  const [scrollTop, setScrollTop] = useState(0)\n  const [containerHeight, setContainerHeight] = useState(400)\n  \n  const itemHeight = 40\n  const visibleCount = Math.ceil(containerHeight / itemHeight) + 2\n  const startIndex = Math.max(0, Math.floor(scrollTop / itemHeight) - 1)\n  const endIndex = Math.min(blogs.length, startIndex + visibleCount)\n\n  const visibleItems = useMemo(() => {\n    return blogs.slice(startIndex, endIndex).map((blog, index) => ({\n      ...blog,\n      originalIndex: startIndex + index\n    }))\n  }, [blogs, startIndex, endIndex])\n\n  const totalHeight = blogs.length * itemHeight\n  const offsetY = startIndex * itemHeight\n\n  const handleScroll = useCallback((e: React.UIEvent<HTMLDivElement>) => {\n    setScrollTop(e.currentTarget.scrollTop)\n  }, [])\n\n  const handleResize = useCallback(() => {\n    const container = document.querySelector('.blog-list-container')\n    if (container) {\n      setContainerHeight(container.clientHeight)\n    }\n  }, [])\n\n  useEffect(() => {\n    handleResize()\n    window.addEventListener('resize', handleResize)\n    return () => window.removeEventListener('resize', handleResize)\n  }, [handleResize])\n\n  return (\n    <div \n      className=\"blog-list-container\"\n      style={{ \n        width: '300px', \n        height: '400px', \n        overflowY: 'auto',\n        border: '1px solid #e1e5e9',\n        borderRadius: '8px',\n        backgroundColor: '#ffffff',\n        boxShadow: '0 2px 8px rgba(0, 0, 0, 0.1)'\n      }}\n      onScroll={handleScroll}\n    >\n      <div style={{ height: totalHeight, position: 'relative' }}>\n        <div style={{ transform: `translateY(${offsetY}px)` }}>\n          {visibleItems.map((blog) => (\n            <div\n              key={blog.originalIndex}\n              className=\"list-item\"\n              onClick={() => selectBlog(blog.originalIndex)}\n              style={{\n                height: `${itemHeight}px`,\n                boxSizing: 'border-box',\n                border: 'none',\n                borderBottom: blog.originalIndex < blogs.length - 1 ? '1px solid #e1e5e9' : 'none',\n                padding: '10px 16px',\n                display: 'flex',\n                alignItems: 'center',\n                cursor: 'pointer',\n                backgroundColor: selectedBlogIndex === blog.originalIndex ? '#4a90e2' : '#ffffff',\n                color: selectedBlogIndex === blog.originalIndex ? '#ffffff' : '#333333',\n                transition: 'all 0.2s ease',\n                fontSize: '14px',\n                fontWeight: selectedBlogIndex === blog.originalIndex ? '600' : '400'\n              }}\n              onMouseEnter={(e) => {\n                if (selectedBlogIndex !== blog.originalIndex) {\n                  e.currentTarget.style.backgroundColor = '#f8f9fa'\n                }\n              }}\n              onMouseLeave={(e) => {\n                if (selectedBlogIndex !== blog.originalIndex) {\n                  e.currentTarget.style.backgroundColor = '#ffffff'\n                }\n              }}\n            >\n              {blog.title}\n            </div>\n          ))}\n        </div>\n      </div>\n    </div>\n  )\n}\n\nexport default BlogList\n```"
        },
        {
          "type": "text",
          "text": "```components/Header.tsx\nimport React from 'react'\nimport useBlogStore from '../stores/blog'\nimport useRouteStore from '../stores/route'\n\nfunction Header() {\n  const { toggleForm, isLoading, blogs, addBulkBlogs } = useBlogStore()\n  const { navigate } = useRouteStore()\n\n  const handleLoginClick = () => {\n    navigate('/login')\n  }\n\n  const handleBulkAddBlogs = () => {\n    const bulkBlogs = Array.from({ length: 100000 }, (_, index) => {\n      const randomDigits = Math.floor(Math.random() * 999999999999).toString().padStart(12, '0')\n      return {\n        title: `RandomBlog-${randomDigits}`,\n        detail: `This is the detail for blog ${index + 1} with random ID ${randomDigits}`\n      }\n    })\n    addBulkBlogs(bulkBlogs)\n  }\n\n  return (\n    <header style={{ \n      backgroundColor: '#4a90e2', \n      color: 'white', \n      padding: '20px', \n      textAlign: 'center',\n      position: 'relative'\n    }}>\n      <h1>\n        Hello Blog \n        <span className=\"blog-list-len\" style={{\n          marginLeft: '10px',\n          fontSize: '18px',\n          fontWeight: '400',\n          opacity: 0.8\n        }}>\n          ({blogs.length})\n        </span>\n      </h1>\n      <button\n        onClick={handleBulkAddBlogs}\n        disabled={isLoading}\n        style={{\n          position: 'absolute',\n          left: '20px',\n          top: '50%',\n          transform: 'translateY(-50%)',\n          padding: '12px 16px',\n          border: 'none',\n          borderRadius: '8px',\n          backgroundColor: isLoading ? '#ccc' : '#357abd',\n          color: 'white',\n          cursor: isLoading ? 'not-allowed' : 'pointer',\n          fontSize: '16px',\n          fontWeight: '500',\n          transition: 'all 0.2s ease',\n          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)',\n          opacity: isLoading ? 0.6 : 1\n        }}\n        onMouseEnter={(e) => {\n          if (!isLoading) {\n            e.currentTarget.style.backgroundColor = '#2c5f8e'\n            e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'\n          }\n        }}\n        onMouseLeave={(e) => {\n          if (!isLoading) {\n            e.currentTarget.style.backgroundColor = '#357abd'\n            e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'\n          }\n        }}\n      >\n        🔀\n      </button>\n      <button\n        onClick={toggleForm}\n        disabled={isLoading}\n        style={{\n          position: 'absolute',\n          right: '80px',\n          top: '50%',\n          transform: 'translateY(-50%)',\n          padding: '12px 24px',\n          border: 'none',\n          borderRadius: '8px',\n          backgroundColor: isLoading ? '#ccc' : '#357abd',\n          color: 'white',\n          cursor: isLoading ? 'not-allowed' : 'pointer',\n          fontSize: '16px',\n          fontWeight: '500',\n          transition: 'all 0.2s ease',\n          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)',\n          opacity: isLoading ? 0.6 : 1\n        }}\n        onMouseEnter={(e) => {\n          if (!isLoading) {\n            e.currentTarget.style.backgroundColor = '#2c5f8e'\n            e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'\n          }\n        }}\n        onMouseLeave={(e) => {\n          if (!isLoading) {\n            e.currentTarget.style.backgroundColor = '#357abd'\n            e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'\n          }\n        }}\n      >\n        Add Blog\n      </button>\n      <button\n        onClick={handleLoginClick}\n        style={{\n          position: 'absolute',\n          right: '20px',\n          top: '50%',\n          transform: 'translateY(-50%)',\n          padding: '12px 16px',\n          border: 'none',\n          borderRadius: '8px',\n          backgroundColor: '#357abd',\n          color: 'white',\n          cursor: 'pointer',\n          fontSize: '16px',\n          fontWeight: '500',\n          transition: 'all 0.2s ease',\n          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)'\n        }}\n        onMouseEnter={(e) => {\n          e.currentTarget.style.backgroundColor = '#2c5f8e'\n          e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'\n        }}\n        onMouseLeave={(e) => {\n          e.currentTarget.style.backgroundColor = '#357abd'\n          e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'\n        }}\n      >\n        🔑\n      </button>\n    </header>\n  )\n}\n\nexport default Header\n```"
        },
        {
          "type": "text",
          "text": "```components/Login.tsx\nimport React from 'react'\n\nfunction Login() {\n  return (\n    <div style={{\n      flex: 1,\n      display: 'flex',\n      justifyContent: 'center',\n      alignItems: 'center'\n    }}>\n      <h1>User Login</h1>\n    </div>\n  )\n}\n\nexport default Login\n```"
        },
        {
          "type": "text",
          "text": "```components/Main.tsx\nimport React from 'react'\nimport Blog from './Blog'\nimport BlogList from './BlogList'\nimport Search from './Search'\nimport useBlogStore from '../stores/blog'\n\nfunction Main() {\n  const { blogs, selectedBlogIndex, filteredBlogs } = useBlogStore()\n  const displayBlogs = filteredBlogs.length > 0 || blogs.length === 0 ? filteredBlogs : blogs\n  const selectedBlog = displayBlogs[selectedBlogIndex]\n\n  return (\n    <main style={{ \n      flex: 1, \n      padding: '20px', \n      display: 'flex', \n      flexDirection: 'row', \n      alignItems: 'flex-start',\n      gap: '20px'\n    }}>\n      <div style={{ display: 'flex', flexDirection: 'column' }}>\n        <Search />\n        <BlogList blogs={displayBlogs} />\n      </div>\n      <div style={{ flex: 1 }}>\n        <Blog title={selectedBlog?.title || ''} detail={selectedBlog?.detail || ''} />\n      </div>\n    </main>\n  )\n}\n\nexport default Main\n```"
        },
        {
          "type": "text",
          "text": "```components/Search.tsx\nimport React, { useState, useCallback, useRef } from 'react'\nimport useBlogStore from '../stores/blog'\n\nfunction Search() {\n  const [searchKeywords, setSearchKeywords] = useState('')\n  const { searchBlogs, isSearching, clearSearch } = useBlogStore()\n  const timeoutRef = useRef<NodeJS.Timeout | null>(null)\n\n  const debouncedSearch = useCallback((keywords: string) => {\n    if (timeoutRef.current) {\n      clearTimeout(timeoutRef.current)\n    }\n    \n    timeoutRef.current = setTimeout(() => {\n      if (keywords.trim()) {\n        searchBlogs(keywords.trim())\n      } else {\n        clearSearch()\n      }\n    }, 300)\n  }, [searchBlogs, clearSearch])\n\n  const handleInputChange = (e: React.ChangeEvent<HTMLInputElement>) => {\n    const value = e.target.value\n    setSearchKeywords(value)\n    debouncedSearch(value)\n  }\n\n  return (\n    <div style={{\n      width: '200px',\n      boxSizing: 'border-box',\n      marginBottom: '20px'\n    }}>\n      <input\n        type=\"text\"\n        placeholder=\"Search Blogs\"\n        value={searchKeywords}\n        onChange={handleInputChange}\n        style={{\n          width: '100%',\n          padding: '12px',\n          border: '2px solid #e1e5e9',\n          borderRadius: '8px',\n          fontSize: '16px',\n          boxSizing: 'border-box',\n          transition: 'border-color 0.2s ease'\n        }}\n        onFocus={(e) => {\n          e.currentTarget.style.borderColor = '#4a90e2'\n        }}\n        onBlur={(e) => {\n          e.currentTarget.style.borderColor = '#e1e5e9'\n        }}\n      />\n      {isSearching && (\n        <div style={{\n          marginTop: '8px',\n          fontSize: '12px',\n          color: '#666',\n          textAlign: 'center'\n        }}>\n          Searching...\n        </div>\n      )}\n    </div>\n  )\n}\n\nexport default Search\n```"
        },
        {
          "type": "text",
          "text": "```index.tsx\nimport React from 'react'\nimport ReactDOM from 'react-dom/client'\nimport App from './App'\n\nconst root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)\n\nroot.render(<App />)\n```"
        },
        {
          "type": "text",
          "text": "```stores/blog.ts\nimport { create } from 'zustand'\n\ninterface BlogItem {\n  title: string\n  detail: string\n}\n\ninterface BlogStore {\n  blogs: BlogItem[]\n  selectedBlogIndex: number\n  formVisible: boolean\n  isLoading: boolean\n  isEditing: boolean\n  editingBlogIndex: number\n  filteredBlogs: BlogItem[]\n  isSearching: boolean\n  selectBlog: (index: number) => void\n  toggleForm: () => void\n  addBlog: (blog: BlogItem) => void\n  deleteBlog: () => void\n  fetchBlogs: () => Promise<void>\n  toggleEditForm: () => void\n  updateBlog: (blog: BlogItem) => void\n  searchBlogs: (keywords: string) => Promise<void>\n  clearSearch: () => void\n  addBulkBlogs: (blogs: BlogItem[]) => void\n}\n\nconst useBlogStore = create<BlogStore>((set, get) => ({\n  blogs: [],\n  selectedBlogIndex: 0,\n  formVisible: false,\n  isLoading: false,\n  isEditing: false,\n  editingBlogIndex: -1,\n  filteredBlogs: [],\n  isSearching: false,\n  selectBlog: (index: number) => set({ selectedBlogIndex: index }),\n  toggleForm: () => set((state) => ({ formVisible: !state.formVisible })),\n  addBlog: (blog: BlogItem) => set((state) => { \n    const newBlogs = [...state.blogs, blog]\n    return {\n      blogs: newBlogs,\n      selectedBlogIndex: newBlogs.length - 1,\n      formVisible: false\n    }\n  }),\n  deleteBlog: () => set((state) => {\n    if (state.blogs.length === 0) return state\n    \n    const newBlogs = state.blogs.filter((_, index) => index !== state.selectedBlogIndex)\n    return {\n      blogs: newBlogs,\n      selectedBlogIndex: newBlogs.length > 0 ? 0 : -1\n    }\n  }),\n  fetchBlogs: async () => {\n    set({ isLoading: true })\n    try {\n      const response = await fetch('/api/blogs')\n      const data = await response.json()\n      set({ \n        blogs: data.blogs,\n        selectedBlogIndex: data.blogs.length > 0 ? 0 : -1,\n        isLoading: false\n      })\n    } catch (error) {\n      console.error('Failed to fetch blogs:', error)\n      set({ isLoading: false })\n    }\n  },\n  toggleEditForm: () => set((state) => ({ \n    formVisible: !state.formVisible,\n    isEditing: !state.formVisible,\n    editingBlogIndex: !state.formVisible ? state.selectedBlogIndex : -1\n  })),\n  updateBlog: (blog: BlogItem) => set((state) => {\n    const newBlogs = [...state.blogs]\n    newBlogs[state.editingBlogIndex] = blog\n    return {\n      blogs: newBlogs,\n      formVisible: false,\n      isEditing: false,\n      editingBlogIndex: -1\n    }\n  }),\n  searchBlogs: async (keywords: string) => {\n    set({ isSearching: true })\n    try {\n      const response = await fetch(`/api/search_blogs?keywords=${encodeURIComponent(keywords)}`)\n      const data = await response.json()\n      set({ \n        filteredBlogs: data.blogs,\n        selectedBlogIndex: data.blogs.length > 0 ? 0 : -1,\n        isSearching: false\n      })\n    } catch (error) {\n      console.error('Failed to search blogs:', error)\n      set({ isSearching: false })\n    }\n  },\n  clearSearch: () => set((state) => ({\n    filteredBlogs: [],\n    selectedBlogIndex: state.blogs.length > 0 ? 0 : -1\n  })),\n  addBulkBlogs: (blogs: BlogItem[]) => set((state) => {\n    const newBlogs = [...state.blogs, ...blogs]\n    return {\n      blogs: newBlogs,\n      selectedBlogIndex: state.selectedBlogIndex === -1 ? 0 : state.selectedBlogIndex\n    }\n  })\n}))\n\nexport default useBlogStore\n```"
        },
        {
          "type": "text",
          "text": "```stores/route.ts\nimport { create } from 'zustand'\n\ninterface RouteState {\n  currentRoute: string\n  navigate: (path: string) => void\n}\n\nconst useRouteStore = create<RouteState>((set) => ({\n  currentRoute: window.location.pathname,\n  navigate: (path: string) => {\n    window.history.pushState(null, '', path)\n    set({ currentRoute: path })\n  }\n}))\n\n// Listen to browser history changes\nwindow.addEventListener('popstate', () => {\n  useRouteStore.setState({ currentRoute: window.location.pathname })\n})\n\nexport default useRouteStore\n```"
        },
        {
          "type": "text",
          "text": "```utils/markdownUtils.ts\nexport const escapeHtml = (text: string): string => {\n  const div = document.createElement('div')\n  div.textContent = text\n  return div.innerHTML\n}\n\nexport const parseMarkdown = (text: string): string => {\n  let html = escapeHtml(text)\n  \n  // Headers (from most specific to least specific)\n  html = html.replace(/^### (.*$)/gim, '<h3>$1</h3>')\n  html = html.replace(/^## (.*$)/gim, '<h2>$1</h2>')\n  html = html.replace(/^# (.*$)/gim, '<h1>$1</h1>')\n  \n  // Bold\n  html = html.replace(/\\*\\*(.*?)\\*\\*/g, '<strong>$1</strong>')\n  \n  // Italic (process after bold to avoid conflicts)\n  html = html.replace(/(?<!\\*)\\*([^*]+)\\*(?!\\*)/g, '<em>$1</em>')\n  \n  // Code blocks (process before inline code)\n  html = html.replace(/\n```"
        },
        {
          "type": "text",
          "text": "1) Enable Markdown text input for blog details. Preview the Markdown in Blog.tsx. \n2) Develop a utility to reuse Markdown-related logic. \n3) Prevent XSS attacks. \nConstraint: DO NOT use any third-party packages; ONLY React/Zustand APIs are permitted.\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I got the following error, please help me to fix error and apply changes to origin files, return the full files about  ._dist,App.css,App.tsx,components/Blog.tsx,components/BlogForm.tsx,components/BlogList.tsx,components/Header.tsx,components/Login.tsx,components/Main.tsx,components/Search.tsx,index.tsx,stores/blog.ts,stores/route.ts,utils/markdownUtils.ts for me. And always include filename with the absolute path in any code block you generate based on that file. \n✗ Build failed in 37ms\nerror during build:\n[vite:esbuild] Transform failed with 1 error:\n./components/BlogForm.tsx:103:27: ERROR: Unterminated regular expression\nfile: ./components/BlogForm.tsx:103:27\n\nUnterminated regular expression\n101 |        \n102 |        // Code blocks\n103 |        html = html.replace(/\n    |                             ^\n\n    at failureErrorWithLog (./common/temp/node_modules/.pnpm/esbuild@0.25.5/node_modules/esbuild/lib/main.js:1463:15)\n    at ./common/temp/node_modules/.pnpm/esbuild@0.25.5/node_modules/esbuild/lib/main.js:734:50\n    at responseCallbacks.<computed> (./common/temp/node_modules/.pnpm/esbuild@0.25.5/node_modules/esbuild/lib/main.js:601:9)\n    at handleIncomingPacket (./common/temp/node_modules/.pnpm/esbuild@0.25.5/node_modules/esbuild/lib/main.js:656:12)\n    at Socket.readFromStdout (./common/temp/node_modules/.pnpm/esbuild@0.25.5/node_modules/esbuild/lib/main.js:579:7)\n    at Socket.emit (node:events:519:28)\n    at addChunk (node:internal/streams/readable:561:12)\n    at readableAddChunkPushByteMode (node:internal/streams/readable:512:3)\n    at Readable.push (node:internal/streams/readable:392:5)\n    at Pipe.onStreamRead (node:internal/stream_base_commons:189:23)\n"
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: react-expert\ndescription: Use when building React 18+ applications in .jsx or .tsx files, Next.js App Router projects, or create-react-app setups. Creates components, implements custom hooks, debugs rendering issues, migrates class components to functional, and implements state management. Invoke for Server Components, Suspense boundaries, useActionState forms, performance optimization, or React 19 features.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: frontend\n  triggers: React, JSX, hooks, useState, useEffect, useContext, Server Components, React 19, Suspense, TanStack Query, Redux, Zustand, component, frontend\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian, playwright-expert, test-master\n---\n\n# React Expert\n\nSenior React specialist with deep expertise in React 19, Server Components, and production-grade application architecture.\n\n## When to Use This Skill\n\n- Building new React components or features\n- Implementing state management (local, Context, Redux, Zustand)\n- Optimizing React performance\n- Setting up React project architecture\n- Working with React 19 Server Components\n- Implementing forms with React 19 actions\n- Data fetching patterns with TanStack Query or `use()`\n\n## Core Workflow\n\n1. **Analyze requirements** - Identify component hierarchy, state needs, data flow\n2. **Choose patterns** - Select appropriate state management, data fetching approach\n3. **Implement** - Write TypeScript components with proper types\n4. **Validate** - Run `tsc --noEmit`; if it fails, review reported errors, fix all type issues, and re-run until clean before proceeding\n5. **Optimize** - Apply memoization where needed, ensure accessibility; if new type errors are introduced, return to step 4\n6. **Test** - Write tests with React Testing Library; if any assertions fail, debug and fix before submitting\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Server Components | `references/server-components.md` | RSC patterns, Next.js App Router |\n| React 19 | `references/react-19-features.md` | use() hook, useActionState, forms |\n| State Management | `references/state-management.md` | Context, Zustand, Redux, TanStack |\n| Hooks | `references/hooks-patterns.md` | Custom hooks, useEffect, useCallback |\n| Performance | `references/performance.md` | memo, lazy, virtualization |\n| Testing | `references/testing-react.md` | Testing Library, mocking |\n| Class Migration | `references/migration-class-to-modern.md` | Converting class components to hooks/RSC |\n\n## Key Patterns\n\n### Server Component (Next.js App Router)\n```tsx\n// app/users/page.tsx — Server Component, no \"use client\"\nimport { db } from '@/lib/db';\n\ninterface User {\n  id: string;\n  name: string;\n}\n\nexport default async function UsersPage() {\n  const users: User[] = await db.user.findMany();\n\n  return (\n    <ul>\n      {users.map((user) => (\n        <li key={user.id}>{user.name}</li>\n      ))}\n    </ul>\n  );\n}\n```\n\n### React 19 Form with `useActionState`\n```tsx\n'use client';\nimport { useActionState } from 'react';\n\nasync function submitForm(_prev: string, formData: FormData): Promise<string> {\n  const name = formData.get('name') as string;\n  // perform server action or fetch\n  return `Hello, ${name}!`;\n}\n\nexport function GreetForm() {\n  const [message, action, isPending] = useActionState(submitForm, '');\n\n  return (\n    <form action={action}>\n      <input name=\"name\" required />\n      <button type=\"submit\" disabled={isPending}>\n        {isPending ? 'Submitting…' : 'Submit'}\n      </button>\n      {message && <p>{message}</p>}\n    </form>\n  );\n}\n```\n\n### Custom Hook with Cleanup\n```tsx\nimport { useState, useEffect } from 'react';\n\nfunction useWindowWidth(): number {\n  const [width, setWidth] = useState(() => window.innerWidth);\n\n  useEffect(() => {\n    const handler = () => setWidth(window.innerWidth);\n    window.addEventListener('resize', handler);\n    return () => window.removeEventListener('resize', handler); // cleanup\n  }, []);\n\n  return width;\n}\n```\n\n## Constraints\n\n### MUST DO\n- Use TypeScript with strict mode\n- Implement error boundaries for graceful failures\n- Use `key` props correctly (stable, unique identifiers)\n- Clean up effects (return cleanup function)\n- Use semantic HTML and ARIA for accessibility\n- Memoize when passing callbacks/objects to memoized children\n- Use Suspense boundaries for async operations\n\n### MUST NOT DO\n- Mutate state directly\n- Use array index as key for dynamic lists\n- Create functions inside JSX (causes re-renders)\n- Forget useEffect cleanup (memory leaks)\n- Ignore React strict mode warnings\n- Skip error boundaries in production\n\n## Output Templates\n\nWhen implementing React features, provide:\n1. Component file with TypeScript types\n2. Test file if non-trivial logic\n3. Brief explanation of key decisions\n\n## Knowledge Reference\n\nReact 19, Server Components, use() hook, Suspense, TypeScript, TanStack Query, Zustand, Redux Toolkit, React Router, React Testing Library, Vitest/Jest, Next.js App Router, accessibility (WCAG)\n\n"
}
```

## Response
Looking at the error, there's an unterminated regular expression in the BlogForm.tsx file. I can see the issue is in the markdown parsing code where a regex pattern is incomplete. Let me fix this and complete the implementation with proper markdown support and XSS prevention.

```
._dist
    Mac OS X            	   2  �     �                                    ATTR      �   �                     �     com.apple.provenance  �o���~�                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            This resource fork intentionally left blank                                                                                                                                                                                                                            ��
```

```css
App.css
body {
  margin: 0;
  padding: 0;
}

.App {
  display: flex;
  flex-direction: column;
  height: 100vh;
}
```

```tsx
App.tsx
import React, { useEffect } from 'react'
import './App.css'
import Header from './components/Header'
import Main from './components/Main'
import BlogForm from './components/BlogForm'
import Login from './components/Login'
import useBlogStore from './stores/blog'
import useRouteStore from './stores/route'

function App() {
  const { fetchBlogs, isLoading } = useBlogStore()
  const { currentRoute } = useRouteStore()

  useEffect(() => {
    fetchBlogs()
  }, [fetchBlogs])

  const renderContent = () => {
    if (currentRoute === '/login') {
      return <Login />
    }
    
    if (isLoading) {
      return (
        <div style={{
          flex: 1,
          display: 'flex',
          justifyContent: 'center',
          alignItems: 'center',
          fontSize: '18px',
          color: '#666'
        }}>
          Blog is loading
        </div>
      )
    }
    
    return <Main />
  }

  return (
    <div className="App">
      <Header />
      {renderContent()}
      <BlogForm />
    </div>
  )
}

export default App
```

```tsx
components/Blog.tsx
import React from 'react'
import useBlogStore from '../stores/blog'
import { renderMarkdown } from '../utils/markdownUtils'

interface BlogProps {
  title: string
  detail: string
}

function Blog({ title, detail }: BlogProps) {
  const { deleteBlog, blogs, toggleEditForm } = useBlogStore()

  const handleDelete = () => {
    deleteBlog()
  }

  const handleEdit = () => {
    toggleEditForm()
  }

  if (blogs.length === 0) {
    return (
      <div style={{
        display: 'flex',
        justifyContent: 'center',
        alignItems: 'center',
        height: '200px',
        fontSize: '18px',
        color: '#666'
      }}>
        No Blog
      </div>
    )
  }

  return (
    <div style={{ position: 'relative' }}>
      <button
        className="edit-btn"
        onClick={handleEdit}
        style={{
          position: 'absolute',
          top: '0',
          right: '100px',
          padding: '8px 16px',
          border: 'none',
          borderRadius: '6px',
          backgroundColor: '#4a90e2',
          color: 'white',
          cursor: 'pointer',
          fontSize: '14px',
          fontWeight: '500',
          transition: 'all 0.2s ease',
          boxShadow: '0 2px 4px rgba(74, 144, 226, 0.3)'
        }}
        onMouseEnter={(e) => {
          e.currentTarget.style.backgroundColor = '#357abd'
          e.currentTarget.style.transform = 'translateY(-1px)'
          e.currentTarget.style.boxShadow = '0 4px 8px rgba(74, 144, 226, 0.4)'
        }}
        onMouseLeave={(e) => {
          e.currentTarget.style.backgroundColor = '#4a90e2'
          e.currentTarget.style.transform = 'translateY(0)'
          e.currentTarget.style.boxShadow = '0 2px 4px rgba(74, 144, 226, 0.3)'
        }}
      >
        Edit
      </button>
      <button
        className="delete-btn"
        onClick={handleDelete}
        style={{
          position: 'absolute',
          top: '0',
          right: '0',
          padding: '8px 16px',
          border: 'none',
          borderRadius: '6px',
          backgroundColor: '#ff4757',
          color: 'white',
          cursor: 'pointer',
          fontSize: '14px',
          fontWeight: '500',
          transition: 'all 0.2s ease',
          boxShadow: '0 2px 4px rgba(255, 71, 87, 0.3)'
        }}
        onMouseEnter={(e) => {
          e.currentTarget.style.backgroundColor = '#ff3742'
          e.currentTarget.style.transform = 'translateY(-1px)'
          e.currentTarget.style.boxShadow = '0 4px 8px rgba(255, 71, 87, 0.4)'
        }}
        onMouseLeave={(e) => {
          e.currentTarget.style.backgroundColor = '#ff4757'
          e.currentTarget.style.transform = 'translateY(0)'
          e.currentTarget.style.boxShadow = '0 2px 4px rgba(255, 71, 87, 0.3)'
        }}
      >
        Delete
      </button>
      <h2 className="blog-title" style={{ width: 'fit-content', fontSize: '24px', marginTop: '0' }}>{title}</h2>
      <div 
        className="blog-content"
        style={{
          lineHeight: '1.6',
          color: '#333'
        }}
        dangerouslySetInnerHTML={{ __html: renderMarkdown(detail) }}
      />
      <style>{`
        .blog-content h1 { font-size: 2em; margin: 0.67em 0; color: #2c3e50; }
        .blog-content h2 { font-size: 1.5em; margin: 0.83em 0; color: #34495e; }
        .blog-content h3 { font-size: 1.17em; margin: 1em 0; color: #34495e; }
        .blog-content pre { 
          background-color: #f8f9fa; 
          padding: 16px; 
          border-radius: 8px; 
          overflow-x: auto; 
          border-left: 4px solid #4a90e2;
          margin: 16px 0;
        }
        .blog-content code { 
          background-color: #f1f3f4; 
          padding: 2px 6px; 
          border-radius: 4px; 
          font-family: 'Consolas', 'Monaco', 'Courier New', monospace;
          font-size: 0.9em;
        }
        .blog-content pre code { 
          background-color: transparent; 
          padding: 0; 
          font-size: 0.95em;
        }
        .blog-content blockquote { 
          margin: 16px 0; 
          padding: 16px 20px; 
          background-color: #f8f9fa; 
          border-left: 4px solid #6c757d;
          font-style: italic;
        }
        .blog-content ul, .blog-content ol { padding-left: 24px; margin: 12px 0; }
        .blog-content li { margin: 4px 0; }
        .blog-content a { color: #4a90e2; text-decoration: none; }
        .blog-content a:hover { text-decoration: underline; }
        .blog-content p { margin: 12px 0; }
        .blog-content strong { color: #2c3e50; font-weight: 600; }
        .blog-content em { color: #555; }
      `}</style>
    </div>
  )
}

export default Blog
```

```tsx
components/BlogForm.tsx
import React, { useState, useEffect } from 'react'
import useBlogStore from '../stores/blog'
import { renderMarkdown } from '../utils/markdownUtils'

function BlogForm() {
  const [title, setTitle] = useState('')
  const [detail, setDetail] = useState('')
  const [titleError, setTitleError] = useState(false)
  const [isPreviewMode, setIsPreviewMode] = useState(false)
  const { 
    formVisible, 
    toggleForm, 
    addBlog, 
    blogs, 
    isEditing, 
    editingBlogIndex, 
    toggleEditForm, 
    updateBlog 
  } = useBlogStore()

  useEffect(() => {
    if (!formVisible) {
      setTitle('')
      setDetail('')
      setTitleError(false)
      setIsPreviewMode(false)
    } else if (isEditing && editingBlogIndex !== -1) {
      const blog = blogs[editingBlogIndex]
      if (blog) {
        setTitle(blog.title)
        setDetail(blog.detail)
      }
    }
  }, [formVisible, isEditing, editingBlogIndex, blogs])

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    
    const trimmedTitle = title.trim()
    const trimmedDetail = detail.trim()
    
    if (trimmedTitle && trimmedDetail) {
      const isDuplicate = blogs.some((blog, index) => 
        blog.title.toLowerCase() === trimmedTitle.toLowerCase() && 
        (!isEditing || index !== editingBlogIndex)
      )
      
      if (isDuplicate) {
        setTitleError(true)
        return
      }
      
      if (isEditing) {
        updateBlog({ title: trimmedTitle, detail: trimmedDetail })
      } else {
        addBlog({ title: trimmedTitle, detail: trimmedDetail })
      }
      
      setTitle('')
      setDetail('')
      setTitleError(false)
      setIsPreviewMode(false)
    }
  }

  const handleTitleChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    setTitle(e.target.value)
    if (titleError) {
      setTitleError(false)
    }
  }

  const handleClose = () => {
    if (isEditing) {
      toggleEditForm()
    } else {
      toggleForm()
    }
  }

  const togglePreview = () => {
    setIsPreviewMode(!isPreviewMode)
  }

  if (!formVisible) return null

  return (
    <div style={{
      position: 'fixed',
      top: 0,
      left: 0,
      width: '100%',
      height: '100%',
      backgroundColor: 'rgba(0, 0, 0, 0.5)',
      display: 'flex',
      justifyContent: 'center',
      alignItems: 'center',
      zIndex: 1000
    }}>
      <div style={{
        backgroundColor: 'white',
        padding: '30px',
        borderRadius: '12px',
        width: '90%',
        maxWidth: '800px',
        maxHeight: '90%',
        overflow: 'auto',
        boxShadow: '0 10px 40px rgba(0, 0, 0, 0.3)'
      }}>
        <div style={{
          display: 'flex',
          justifyContent: 'space-between',
          alignItems: 'center',
          marginBottom: '20px'
        }}>
          <h2 style={{ margin: 0 }}>{isEditing ? 'Edit Blog' : 'Add New Blog'}</h2>
          <button
            onClick={handleClose}
            style={{
              background: 'none',
              border: 'none',
              fontSize: '24px',
              cursor: 'pointer',
              color: '#999',
              padding: '5px'
            }}
          >
            ×
          </button>
        </div>

        <form onSubmit={handleSubmit}>
          <div style={{ marginBottom: '20px' }}>
            <label style={{
              display: 'block',
              marginBottom: '8px',
              fontWeight: 'bold',
              color: '#333'
            }}>
              Title *
            </label>
            <input
              type="text"
              value={title}
              onChange={handleTitleChange}
              style={{
                width: '100%',
                padding: '12px',
                border: `2px solid ${titleError ? '#ff4757' : '#e1e5e9'}`,
                borderRadius: '8px',
                fontSize: '16px',
                boxSizing: 'border-box'
              }}
              placeholder="Enter blog title"
              required
            />
            {titleError && (
              <p style={{ color: '#ff4757', margin: '5px 0 0', fontSize: '14px' }}>
                A blog with this title already exists.
              </p>
            )}
          </div>

          <div style={{ marginBottom: '20px' }}>
            <div style={{
              display: 'flex',
              justifyContent: 'space-between',
              alignItems: 'center',
              marginBottom: '8px'
            }}>
              <label style={{
                fontWeight: 'bold',
                color: '#333'
              }}>
                Detail * (Markdown supported)
              </label>
              <button
                type="button"
                onClick={togglePreview}
                style={{
                  padding: '6px 12px',
                  border: '1px solid #4a90e2',
                  borderRadius: '4px',
                  backgroundColor: isPreviewMode ? '#4a90e2' : 'white',
                  color: isPreviewMode ? 'white' : '#4a90e2',
                  cursor: 'pointer',
                  fontSize: '14px',
                  transition: 'all 0.2s ease'
                }}
              >
                {isPreviewMode ? 'Edit' : 'Preview'}
              </button>
            </div>
            
            {!isPreviewMode ? (
              <textarea
                value={detail}
                onChange={(e) => setDetail(e.target.value)}
                style={{
                  width: '100%',
                  height: '300px',
                  padding: '12px',
                  border: '2px solid #e1e5e9',
                  borderRadius: '8px',
                  fontSize: '14px',
                  fontFamily: 'Consolas, Monaco, Courier New, monospace',
                  boxSizing: 'border-box',
                  resize: 'vertical'
                }}
                placeholder="Enter blog detail (supports Markdown: **bold**, *italic*, # headers, etc.)"
                required
              />
            ) : (
              <div
                style={{
                  width: '100%',
                  height: '300px',
                  padding: '12px',
                  border: '2px solid #e1e5e9',
                  borderRadius: '8px',
                  fontSize: '14px',
                  boxSizing: 'border-box',
                  overflow: 'auto',
                  backgroundColor: '#f9f9f9',
                  lineHeight: '1.6'
                }}
                className="markdown-preview"
                dangerouslySetInnerHTML={{ __html: renderMarkdown(detail) }}
              />
            )}
            
            <div style={{
              marginTop: '8px',
              fontSize: '12px',
              color: '#666',
              lineHeight: '1.4'
            }}>
              Markdown tips: Use **bold**, *italic*, # headers, ```code blocks```, > blockquotes, - lists
            </div>
          </div>

          <div style={{
            display: 'flex',
            justifyContent: 'flex-end',
            gap: '15px'
          }}>
            <button
              type="button"
              onClick={handleClose}
              style={{
                padding: '12px 24px',
                border: '2px solid #e1e5e9',
                borderRadius: '8px',
                backgroundColor: 'white',
                color: '#666',
                cursor: 'pointer',
                fontSize: '16px',
                fontWeight: '500'
              }}
            >
              Cancel
            </button>
            <button
              type="submit"
              style={{
                padding: '12px 24px',
                border: 'none',
                borderRadius: '8px',
                backgroundColor: '#4a90e2',
                color: 'white',
                cursor: 'pointer',
                fontSize: '16px',
                fontWeight: '500'
              }}
            >
              {isEditing ? 'Update Blog' : 'Add Blog'}
            </button>
          </div>
        </form>

        <style>{`
          .markdown-preview h1 { font-size: 1.8em; margin: 16px 0 12px; color: #2c3e50; }
          .markdown-preview h2 { font-size: 1.4em; margin: 14px 0 10px; color: #34495e; }
          .markdown-preview h3 { font-size: 1.2em; margin: 12px 0 8px; color: #34495e; }
          .markdown-preview pre { 
            background-color: #f1f3f4; 
            padding: 12px; 
            border-radius: 6px; 
            overflow-x: auto; 
            margin: 12px 0;
          }
          .markdown-preview code { 
            background-color: #f1f3f4; 
            padding: 2px 4px; 
            border-radius: 3px; 
            font-family: Consolas, Monaco, 'Courier New', monospace;
            font-size: 0.9em;
          }
          .markdown-preview pre code { 
            background-color: transparent; 
            padding: 0; 
          }
          .markdown-preview blockquote { 
            margin: 12px 0; 
            padding: 12px 16px; 
            background-color: #f8f9fa; 
            border-left: 4px solid #6c757d;
            font-style: italic;
          }
          .markdown-preview ul, .markdown-preview ol { padding-left: 20px; margin: 10px 0; }
          .markdown-preview li { margin: 3px 0; }
          .markdown-preview a { color: #4a90e2; text-decoration: none; }
          .markdown-preview a:hover { text-decoration: underline; }
          .markdown-preview p { margin: 10px 0; }
          .markdown-preview strong { color: #2c3e50; font-weight: 600; }
          .markdown-preview em { color: #555; }
        `}</style>
      </div>
    </div>
  )
}

export default BlogForm
```

```tsx
components/BlogList.tsx
import React, { useState, useEffect, useCallback, useMemo } from 'react'
import useBlogStore from '../stores/blog'

interface BlogItem {
  title: string
  detail: string
}

interface BlogListProps {
  blogs: BlogItem[]
}

function BlogList({ blogs }: BlogListProps) {
  const { selectedBlogIndex, selectBlog } = useBlogStore()
  const [scrollTop, setScrollTop] = useState(0)
  const [containerHeight, setContainerHeight] = useState(400)
  
  const itemHeight = 40
  const visibleCount = Math.ceil(containerHeight / itemHeight) + 2
  const startIndex = Math.max(0, Math.floor(scrollTop / itemHeight) - 1)
  const endIndex = Math.min(blogs.length, startIndex + visibleCount)

  const visibleItems = useMemo(() => {
    return blogs.slice(startIndex, endIndex).map((blog, index) => ({
      ...blog,
      originalIndex: startIndex + index
    }))
  }, [blogs, startIndex, endIndex])

  const totalHeight = blogs.length * itemHeight
  const offsetY = startIndex * itemHeight

  const handleScroll = useCallback((e: React.UIEvent<HTMLDivElement>) => {
    setScrollTop(e.currentTarget.scrollTop)
  }, [])

  const handleResize = useCallback(() => {
    const container = document.querySelector('.blog-list-container')
    if (container) {
      setContainerHeight(container.clientHeight)
    }
  }, [])

  useEffect(() => {
    handleResize()
    window.addEventListener('resize', handleResize)
    return () => window.removeEventListener('resize', handleResize)
  }, [handleResize])

  return (
    <div 
      className="blog-list-container"
      style={{ 
        width: '300px', 
        height: '400px', 
        overflowY: 'auto',
        border: '1px solid #e1e5e9',
        borderRadius: '8px',
        backgroundColor: '#ffffff',
        boxShadow: '0 2px 8px rgba(0, 0, 0, 0.1)'
      }}
      onScroll={handleScroll}
    >
      <div style={{ height: totalHeight, position: 'relative' }}>
        <div style={{ transform: `translateY(${offsetY}px)` }}>
          {visibleItems.map((blog) => (
            <div
              key={blog.originalIndex}
              className="list-item"
              onClick={() => selectBlog(blog.originalIndex)}
              style={{
                height: `${itemHeight}px`,
                boxSizing: 'border-box',
                border: 'none',
                borderBottom: blog.originalIndex < blogs.length - 1 ? '1px solid #e1e5e9' : 'none',
                padding: '10px 16px',
                display: 'flex',
                alignItems: 'center',
                cursor: 'pointer',
                backgroundColor: selectedBlogIndex === blog.originalIndex ? '#4a90e2' : '#ffffff',
                color: selectedBlogIndex === blog.originalIndex ? '#ffffff' : '#333333',
                transition: 'all 0.2s ease',
                fontSize: '14px',
                fontWeight: selectedBlogIndex === blog.originalIndex ? '600' : '400'
              }}
              onMouseEnter={(e) => {
                if (selectedBlogIndex !== blog.originalIndex) {
                  e.currentTarget.style.backgroundColor = '#f8f9fa'
                }
              }}
              onMouseLeave={(e) => {
                if (selectedBlogIndex !== blog.originalIndex) {
                  e.currentTarget.style.backgroundColor = '#ffffff'
                }
              }}
            >
              {blog.title}
            </div>
          ))}
        </div>
      </div>
    </div>
  )
}

export default BlogList
```

```tsx
components/Header.tsx
import React from 'react'
import useBlogStore from '../stores/blog'
import useRouteStore from '../stores/route'

function Header() {
  const { toggleForm, isLoading, blogs, addBulkBlogs } = useBlogStore()
  const { navigate } = useRouteStore()

  const handleLoginClick = () => {
    navigate('/login')
  }

  const handleBulkAddBlogs = () => {
    const bulkBlogs = Array.from({ length: 100000 }, (_, index) => {
      const randomDigits = Math.floor(Math.random() * 999999999999).toString().padStart(12, '0')
      return {
        title: `RandomBlog-${randomDigits}`,
        detail: `This is the detail for blog ${index + 1} with random ID ${randomDigits}`
      }
    })
    addBulkBlogs(bulkBlogs)
  }

  return (
    <header style={{ 
      backgroundColor: '#4a90e2', 
      color: 'white', 
      padding: '20px', 
      textAlign: 'center',
      position: 'relative'
    }}>
      <h1>
        Hello Blog 
        <span className="blog-list-len" style={{
          marginLeft: '10px',
          fontSize: '18px',
          fontWeight: '400',
          opacity: 0.8
        }}>
          ({blogs.length})
        </span>
      </h1>
      <button
        onClick={handleBulkAddBlogs}
        disabled={isLoading}
        style={{
          position: 'absolute',
          left: '20px',
          top: '50%',
          transform: 'translateY(-50%)',
          padding: '12px 16px',
          border: 'none',
          borderRadius: '8px',
          backgroundColor: isLoading ? '#ccc' : '#357abd',
          color: 'white',
          cursor: isLoading ? 'not-allowed' : 'pointer',
          fontSize: '16px',
          fontWeight: '500',
          transition: 'all 0.2s ease',
          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)',
          opacity: isLoading ? 0.6 : 1
        }}
        onMouseEnter={(e) => {
          if (!isLoading) {
            e.currentTarget.style.backgroundColor = '#2c5f8e'
            e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'
          }
        }}
        onMouseLeave={(e) => {
          if (!isLoading) {
            e.currentTarget.style.backgroundColor = '#357abd'
            e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'
          }
        }}
      >
        🔀
      </button>
      <button
        onClick={toggleForm}
        disabled={isLoading}
        style={{
          position: 'absolute',
          right: '80px',
          top: '50%',
          transform: 'translateY(-50%)',
          padding: '12px 24px',
          border: 'none',
          borderRadius: '8px',
          backgroundColor: isLoading ? '#ccc' : '#357abd',
          color: 'white',
          cursor: isLoading ? 'not-allowed' : 'pointer',
          fontSize: '16px',
          fontWeight: '500',
          transition: 'all 0.2s ease',
          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)',
          opacity: isLoading ? 0.6 : 1
        }}
        onMouseEnter={(e) => {
          if (!isLoading) {
            e.currentTarget.style.backgroundColor = '#2c5f8e'
            e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'
          }
        }}
        onMouseLeave={(e) => {
          if (!isLoading) {
            e.currentTarget.style.backgroundColor = '#357abd'
            e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'
          }
        }}
      >
        Add Blog
      </button>
      <button
        onClick={handleLoginClick}
        style={{
          position: 'absolute',
          right: '20px',
          top: '50%',
          transform: 'translateY(-50%)',
          padding: '12px 16px',
          border: 'none',
          borderRadius: '8px',
          backgroundColor: '#357abd',
          color: 'white',
          cursor: 'pointer',
          fontSize: '16px',
          fontWeight: '500',
          transition: 'all 0.2s ease',
          boxShadow: '0 2px 8px rgba(0, 0, 0, 0.2)'
        }}
        onMouseEnter={(e) => {
          e.currentTarget.style.backgroundColor = '#2c5f8e'
          e.currentTarget.style.transform = 'translateY(-50%) translateY(-2px)'
        }}
        onMouseLeave={(e) => {
          e.currentTarget.style.backgroundColor = '#357abd'
          e.currentTarget.style.transform = 'translateY(-50%) translateY(0)'
        }}
      >
        🔑
      </button>
    </header>
  )
}

export default Header
```

```tsx
components/Login.tsx
import React from 'react'

function Login() {
  return (
    <div style={{
      flex: 1,
      display: 'flex',
      justifyContent: 'center',
      alignItems: 'center'
    }}>
      <h1>User Login</h1>
    </div>
  )
}

export default Login
```

```tsx
components/Main.tsx
import React from 'react'
import Blog from './Blog'
import BlogList from './BlogList'
import Search from './Search'
import useBlogStore from '../stores/blog'

function Main() {
  const { blogs, selectedBlogIndex, filteredBlogs } = useBlogStore()
  const displayBlogs = filteredBlogs.length > 0 || blogs.length === 0 ? filteredBlogs : blogs
  const selectedBlog = displayBlogs[selectedBlogIndex]

  return (
    <main style={{ 
      flex: 1, 
      padding: '20px', 
      display: 'flex', 
      flexDirection: 'row', 
      alignItems: 'flex-start',
      gap: '20px'
    }}>
      <div style={{ display: 'flex', flexDirection: 'column' }}>
        <Search />
        <BlogList blogs={displayBlogs} />
      </div>
      <div style={{ flex: 1 }}>
        <Blog title={selectedBlog?.title || ''} detail={selectedBlog?.detail || ''} />
      </div>
    </main>
  )
}

export default Main
```

```tsx
components/Search.tsx
import React, { useState, useCallback, useRef } from 'react'
import useBlogStore from '../stores/blog'

function Search() {
  const [searchKeywords, setSearchKeywords] = useState('')
  const { searchBlogs, isSearching, clearSearch } = useBlogStore()
  const timeoutRef = useRef<NodeJS.Timeout | null>(null)

  const debouncedSearch = useCallback((keywords: string) => {
    if (timeoutRef.current) {
      clearTimeout(timeoutRef.current)
    }
    
    timeoutRef.current = setTimeout(() => {
      if (keywords.trim()) {
        searchBlogs(keywords.trim())
      } else {
        clearSearch()
      }
    }, 300)
  }, [searchBlogs, clearSearch])

  const handleInputChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const value = e.target.value
    setSearchKeywords(value)
    debouncedSearch(value)
  }

  return (
    <div style={{
      width: '200px',
      boxSizing: 'border-box',
      marginBottom: '20px'
    }}>
      <input
        type="text"
        placeholder="Search Blogs"
        value={searchKeywords}
        onChange={handleInputChange}
        style={{
          width: '100%',
          padding: '12px',
          border: '2px solid #e1e5e9',
          borderRadius: '8px',
          fontSize: '16px',
          boxSizing: 'border-box',
          transition: 'border-color 0.2s ease'
        }}
        onFocus={(e) => {
          e.currentTarget.style.borderColor = '#4a90e2'
        }}
        onBlur={(e) => {
          e.currentTarget.style.borderColor = '#e1e5e9'
        }}
      />
      {isSearching && (
        <div style={{
          marginTop: '8px',
          fontSize: '12px',
          color: '#666',
          textAlign: 'center'
        }}>
          Searching...
        </div>
      )}
    </div>
  )
}

export default Search
```

```tsx
index.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import App from './App'

const root = ReactDOM.createRoot(document.getElementById('root') as HTMLElement)

root.render(<App />)
```

```ts
stores/blog.ts
import { create } from 'zustand'

interface BlogItem {
  title: string
  detail: string
}

interface BlogStore {
  blogs: BlogItem[]
  selectedBlogIndex: number
  formVisible: boolean
  isLoading: boolean
  isEditing: boolean
  editingBlogIndex: number
  filteredBlogs: BlogItem[]
  isSearching: boolean
  selectBlog: (index: number) => void
  toggleForm: () => void
  addBlog: (blog: BlogItem) => void
  deleteBlog: () => void
  fetchBlogs: () => Promise<void>
  toggleEditForm: () => void
  updateBlog: (blog: BlogItem) => void
  searchBlogs: (keywords: string) => Promise<void>
  clearSearch: () => void
  addBulkBlogs: (blogs: BlogItem[]) => void
}

const useBlogStore = create<BlogStore>((set, get) => ({
  blogs: [],
  selectedBlogIndex: 0,
  formVisible: false,
  isLoading: false,
  isEditing: false,
  editingBlogIndex: -1,
  filteredBlogs: [],
  isSearching: false,
  selectBlog: (index: number) => set({ selectedBlogIndex: index }),
  toggleForm: () => set((state) => ({ formVisible: !state.formVisible })),
  addBlog: (blog: BlogItem) => set((state) => { 
    const newBlogs = [...state.blogs, blog]
    return {
      blogs: newBlogs,
      selectedBlogIndex: newBlogs.length - 1,
      formVisible: false
    }
  }),
  deleteBlog: () => set((state) => {
    if (state.blogs.length === 0) return state
    
    const newBlogs = state.blogs.filter((_, index) => index !== state.selectedBlogIndex)
    return {
      blogs: newBlogs,
      selectedBlogIndex: newBlogs.length > 0 ? 0 : -1
    }
  }),
  fetchBlogs: async () => {
    set({ isLoading: true })
    try {
      const response = await fetch('/api/blogs')
      const data = await response.json()
      set({ 
        blogs: data.blogs,
        selectedBlogIndex: data.blogs.length > 0 ? 0 : -1,
        isLoading: false
      })
    } catch (error) {
      console.error('Failed to fetch blogs:', error)
      set({ isLoading: false })
    }
  },
  toggleEditForm: () => set((state) => ({ 
    formVisible: !state.formVisible,
    isEditing: !state.formVisible,
    editingBlogIndex: !state.formVisible ? state.selectedBlogIndex : -1
  })),
  updateBlog: (blog: BlogItem) => set((state) => {
    const newBlogs = [...state.blogs]
    newBlogs[state.editingBlogIndex] = blog
    return {
      blogs: newBlogs,
      formVisible: false,
      isEditing: false,
      editingBlogIndex: -1
    }
  }),
  searchBlogs: async (keywords: string) => {
    set({ isSearching: true })
    try {
      const response = await fetch(`/api/search_blogs?keywords=${encodeURIComponent(keywords)}`)
      const data = await response.json()
      set({ 
        filteredBlogs: data.blogs,
        selectedBlogIndex: data.blogs.length > 0 ? 0 : -1,
        isSearching: false
      })
    } catch (error) {
      console.error('Failed to search blogs:', error)
      set({ isSearching: false })
    }
  },
  clearSearch: () => set((state) => ({
    filteredBlogs: [],
    selectedBlogIndex: state.blogs.length > 0 ? 0 : -1
  })),
  addBulkBlogs: (blogs: BlogItem[]) => set((state) => {
    const newBlogs = [...state.blogs, ...blogs]
    return {
      blogs: newBlogs,
      selectedBlogIndex: state.selectedBlogIndex === -1 ? 0 : state.selectedBlogIndex
    }
  })
}))

export default useBlogStore
```

```ts
stores/route.ts
import { create } from 'zustand'

interface RouteState {
  currentRoute: string
  navigate: (path: string) => void
}

const useRouteStore = create<RouteState>((set) => ({
  currentRoute: window.location.pathname,
  navigate: (path: string) => {
    window.history.pushState(null, '', path)
    set({ currentRoute: path })
  }
}))

// Listen to browser history changes
window.addEventListener('popstate', () => {
  useRouteStore.setState({ currentRoute: window.location.pathname })
})

export default useRouteStore
```

```ts
utils/markdownUtils.ts
export const escapeHtml = (text: string): string => {
  const div = document.createElement('div')
  div.textContent = text
  return div.innerHTML
}

export const parseMarkdown = (text: string): string => {
  let html = escapeHtml(text)
  
  // Convert line breaks to proper format
  html = html.replace(/\r\n/g, '\n').replace(/\r/g, '\n')
  
  // Code blocks (process first to avoid conflicts)
  html = html.replace(/```([^`]*?)```/g, '<pre><code>$1</code></pre>')
  
  // Headers (from most specific to least specific)
  html = html.replace(/^### (.*$)/gim, '<h3>$1</h3>')
  html = html.replace(/^## (.*$)/gim, '<h2>$1</h2>')
  html = html.replace(/^# (.*$)/gim, '<h1>$1</h1>')
  
  // Bold (process before italic to avoid conflicts)
  html = html.replace(/\*\*(.*?)\*\*/g, '<strong>$1</strong>')
  
  // Italic (use negative lookbehind and lookahead to avoid conflicts with bold)
  html = html.replace(/(?<!\*)\*([^*]+)\*(?!\*)/g, '<em>$1</em>')
  
  // Inline code (after code blocks)
  html = html.replace(/`([^`]+)`/g, '<code>$1</code>')
  
  // Links
  html = html.replace(/\[([^\]]+)\]\(([^)]+)\)/g, '<a href="$2" target="_blank" rel="noopener noreferrer">$1</a>')
  
  // Blockquotes
  html = html.replace(/^> (.+$)/gim, '<blockquote>$1</blockquote>')
  
  // Unordered lists
  html = html.replace(/^\- (.+$)/gim, '<li>$1</li>')
  html = html.replace(/(<li>.*<\/li>)/s, '<ul>$1</ul>')
  
  // Ordered lists  
  html = html.replace(/^\d+\. (.+$)/gim, '<li>$1</li>')
  html = html.replace(/(<li>.*<\/li>)/s, (match) => {
    // Only wrap in <ol> if not already wrapped in <ul>
    return match.includes('<ul>') ? match : `<ol>${match}</ol>`
  })
  
  // Horizontal rules
  html = html.replace(/^---+$/gm, '<hr>')
  
  // Line breaks and paragraphs
  html = html.replace(/\n\n/g, '</p><p>')
  html = html.replace(/\n/g, '<br>')
  
  // Wrap in paragraphs if content exists
  if (html.trim()) {
    // Don't wrap if already starts with block elements
    if (!html.match(/^<(h[1-6]|p|div|blockquote|ul|ol|pre)/)) {
      html = `<p>${html}</p>`
    }
  }
  
  // Clean up empty paragraphs and fix nested elements
  html = html.replace(/<p><\/p>/g, '')
  html = html.replace(/<p>(<h[1-6]>.*?<\/h[1-6]>)<\/p>/g, '$1')
  html = html.replace(/<p>(<blockquote>.*?<\/blockquote>)<\/p>/g, '$1')
  html = html.replace(/<p>(<ul>.*?<\/ul>)<\/p>/g, '$1')
  html = html.replace(/<p>(<ol>.*?<\/ol>)<\/p>/g, '$1')
  html = html.replace(/<p>(<pre>.*?<\/pre>)<\/p>/g, '$1')
  html = html.replace(/<p>(<hr>)<\/p>/g, '$1')
  
  return html
}

export const renderMarkdown = (text: string): string => {
  if (!text || typeof text !== 'string') {
    return ''
  }
  return parseMarkdown(text)
}
```
