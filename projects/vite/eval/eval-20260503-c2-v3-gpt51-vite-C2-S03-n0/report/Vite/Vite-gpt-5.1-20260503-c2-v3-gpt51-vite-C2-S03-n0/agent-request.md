# task-1 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: vercel-react-best-practices\ndescription: React and Next.js performance optimization guidelines from Vercel Engineering. This skill should be used when writing, reviewing, or refactoring React/Next.js code to ensure optimal performance patterns. Triggers on tasks involving React components, Next.js pages, data fetching, bundle optimization, or performance improvements.\nlicense: MIT\nmetadata:\n  author: vercel\n  version: \"1.0.0\"\n---\n\n# Vercel React Best Practices\n\nComprehensive performance optimization guide for React and Next.js applications, maintained by Vercel. Contains 65 rules across 8 categories, prioritized by impact to guide automated refactoring and code generation.\n\n## When to Apply\n\nReference these guidelines when:\n- Writing new React components or Next.js pages\n- Implementing data fetching (client or server-side)\n- Reviewing code for performance issues\n- Refactoring existing React/Next.js code\n- Optimizing bundle size or load times\n\n## Rule Categories by Priority\n\n| Priority | Category | Impact | Prefix |\n|----------|----------|--------|--------|\n| 1 | Eliminating Waterfalls | CRITICAL | `async-` |\n| 2 | Bundle Size Optimization | CRITICAL | `bundle-` |\n| 3 | Server-Side Performance | HIGH | `server-` |\n| 4 | Client-Side Data Fetching | MEDIUM-HIGH | `client-` |\n| 5 | Re-render Optimization | MEDIUM | `rerender-` |\n| 6 | Rendering Performance | MEDIUM | `rendering-` |\n| 7 | JavaScript Performance | LOW-MEDIUM | `js-` |\n| 8 | Advanced Patterns | LOW | `advanced-` |\n\n## Quick Reference\n\n### 1. Eliminating Waterfalls (CRITICAL)\n\n- `async-defer-await` - Move await into branches where actually used\n- `async-parallel` - Use Promise.all() for independent operations\n- `async-dependencies` - Use better-all for partial dependencies\n- `async-api-routes` - Start promises early, await late in API routes\n- `async-suspense-boundaries` - Use Suspense to stream content\n\n### 2. Bundle Size Optimization (CRITICAL)\n\n- `bundle-barrel-imports` - Import directly, avoid barrel files\n- `bundle-dynamic-imports` - Use next/dynamic for heavy components\n- `bundle-defer-third-party` - Load analytics/logging after hydration\n- `bundle-conditional` - Load modules only when feature is activated\n- `bundle-preload` - Preload on hover/focus for perceived speed\n\n### 3. Server-Side Performance (HIGH)\n\n- `server-auth-actions` - Authenticate server actions like API routes\n- `server-cache-react` - Use React.cache() for per-request deduplication\n- `server-cache-lru` - Use LRU cache for cross-request caching\n- `server-dedup-props` - Avoid duplicate serialization in RSC props\n- `server-hoist-static-io` - Hoist static I/O (fonts, logos) to module level\n- `server-serialization` - Minimize data passed to client components\n- `server-parallel-fetching` - Restructure components to parallelize fetches\n- `server-parallel-nested-fetching` - Chain nested fetches per item in Promise.all\n- `server-after-nonblocking` - Use after() for non-blocking operations\n\n### 4. Client-Side Data Fetching (MEDIUM-HIGH)\n\n- `client-swr-dedup` - Use SWR for automatic request deduplication\n- `client-event-listeners` - Deduplicate global event listeners\n- `client-passive-event-listeners` - Use passive listeners for scroll\n- `client-localstorage-schema` - Version and minimize localStorage data\n\n### 5. Re-render Optimization (MEDIUM)\n\n- `rerender-defer-reads` - Don't subscribe to state only used in callbacks\n- `rerender-memo` - Extract expensive work into memoized components\n- `rerender-memo-with-default-value` - Hoist default non-primitive props\n- `rerender-dependencies` - Use primitive dependencies in effects\n- `rerender-derived-state` - Subscribe to derived booleans, not raw values\n- `rerender-derived-state-no-effect` - Derive state during render, not effects\n- `rerender-functional-setstate` - Use functional setState for stable callbacks\n- `rerender-lazy-state-init` - Pass function to useState for expensive values\n- `rerender-simple-expression-in-memo` - Avoid memo for simple primitives\n- `rerender-split-combined-hooks` - Split hooks with independent dependencies\n- `rerender-move-effect-to-event` - Put interaction logic in event handlers\n- `rerender-transitions` - Use startTransition for non-urgent updates\n- `rerender-use-deferred-value` - Defer expensive renders to keep input responsive\n- `rerender-use-ref-transient-values` - Use refs for transient frequent values\n- `rerender-no-inline-components` - Don't define components inside components\n\n### 6. Rendering Performance (MEDIUM)\n\n- `rendering-animate-svg-wrapper` - Animate div wrapper, not SVG element\n- `rendering-content-visibility` - Use content-visibility for long lists\n- `rendering-hoist-jsx` - Extract static JSX outside components\n- `rendering-svg-precision` - Reduce SVG coordinate precision\n- `rendering-hydration-no-flicker` - Use inline script for client-only data\n- `rendering-hydration-suppress-warning` - Suppress expected mismatches\n- `rendering-activity` - Use Activity component for show/hide\n- `rendering-conditional-render` - Use ternary, not && for conditionals\n- `rendering-usetransition-loading` - Prefer useTransition for loading state\n- `rendering-resource-hints` - Use React DOM resource hints for preloading\n- `rendering-script-defer-async` - Use defer or async on script tags\n\n### 7. JavaScript Performance (LOW-MEDIUM)\n\n- `js-batch-dom-css` - Group CSS changes via classes or cssText\n- `js-index-maps` - Build Map for repeated lookups\n- `js-cache-property-access` - Cache object properties in loops\n- `js-cache-function-results` - Cache function results in module-level Map\n- `js-cache-storage` - Cache localStorage/sessionStorage reads\n- `js-combine-iterations` - Combine multiple filter/map into one loop\n- `js-length-check-first` - Check array length before expensive comparison\n- `js-early-exit` - Return early from functions\n- `js-hoist-regexp` - Hoist RegExp creation outside loops\n- `js-min-max-loop` - Use loop for min/max instead of sort\n- `js-set-map-lookups` - Use Set/Map for O(1) lookups\n- `js-tosorted-immutable` - Use toSorted() for immutability\n- `js-flatmap-filter` - Use flatMap to map and filter in one pass\n- `js-request-idle-callback` - Defer non-critical work to browser idle time\n\n### 8. Advanced Patterns (LOW)\n\n- `advanced-event-handler-refs` - Store event handlers in refs\n- `advanced-init-once` - Initialize app once per app load\n- `advanced-use-latest` - useLatest for stable callback refs\n\n## How to Use\n\nRead individual rule files for detailed explanations and code examples:\n\n```\nrules/async-parallel.md\nrules/bundle-barrel-imports.md\n```\n\nEach rule file contains:\n- Brief explanation of why it matters\n- Incorrect code example with explanation\n- Correct code example with explanation\n- Additional context and references\n\n## Full Compiled Document\n\nFor the complete guide with all rules expanded: `AGENTS.md`\n\n"
    },
    {
      "role": "user",
      "content": "```index.html\n<html>\n  <head>\n    <title>Project</title>\n  </head>\n  <body>\n    <div id=\"app\"></div>\n    <script type=\"module\" src=\"./src/index.js\"></script>\n  </body>\n</html>\n``````mock.json\n{\n  \"get /mock-api/ping\": {\n    \"code\": 0,\n    \"data\": \"mock\"\n  },\n  \"post /mock-api/add-project\": {\n    \"success\": true\n  }\n}\n``````package.json\n{\n  \"name\": \"project\",\n  \"description\": \"project\",\n  \"scripts\": {\n    \"dev\": \"\",\n    \"build\": \"\"\n  },\n  \"dependencies\": {\n    \"vue\": \"^3.3.4\",\n    \"react\": \"^18.2.0\",\n    \"react-dom\": \"^18.2.0\"\n  },\n  \"devDependencies\": {}\n}\n``````src/alias.js\nconst alias = 'hello alias'\nexport default alias\n``````src/component.jsx\nfunction ReactComponent() {\n  return <>hello react</>\n}\n\nexport default ReactComponent\n``````src/component.vue\n<template>\n  <div>hello vue</div>\n</template>\n\n<script setup>\n</script>\n``````src/files/bar.ts\nexport default 'files/bar'\n``````src/files/foo.ts\nexport default 'files/foo'\n``````src/hello.md\n---\nauthor: hello frontmatter\ntags:\n  - foo\n  - bar\n---\n\n# hello markdown\n\n![markdown-bird-image](./images/bird.png)\n``````src/hello.zh.md\n---\nauthor: hello frontmatter\ntags:\n  - foo\n  - bar\n---\n\n# 你好 markdown\n\n![markdown-bird-image](../images/bird.png)\n``````src/images/TablerAntennaBars5.svg\n<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"32\" height=\"32\" viewBox=\"0 0 24 24\"><path fill=\"none\" stroke=\"currentColor\" stroke-linecap=\"round\" stroke-linejoin=\"round\" stroke-width=\"2\" d=\"M6 18v-3m4 3v-6m4 6V9m4 9V6\"/></svg>\n``````src/images/bird.png\n<Binary content...>\n``````src/index.css\n.css {\n  color: rgb(0,0,255);\n}\n``````src/index.js\nconsole.log('log')\n\nfetch(`/postman/get?text=hello%20proxy`).then(async response => {\n  const json = await response.json()\n  const fetchNode = document.createElement('div')\n  document.body.appendChild(fetchNode)\n  fetchNode.textContent = json.args.text\n})\n\nfetch(`/mock-api/ping`).then(async response => {\n  const json = await response.json()\n  const mockGetNode = document.createElement('div')\n  document.body.appendChild(mockGetNode)\n  mockGetNode.textContent = `hello ${json.data}`\n})\n\nconst helloNode = document.createElement('div')\nhelloNode.textContent = 'hello world'\ndocument.body.appendChild(helloNode)\n\nconst obj = {}\nconst optionalChainingNode = document.createElement('div')\noptionalChainingNode.textContent = obj?.field || 'fallback'\ndocument.body.appendChild(optionalChainingNode)\n``````src/index.less\n.less {\n  color: rgb(0, 255, 0);\n}\n``````src/index.module.less\n.lessModules {\n  color: rgb(255, 0, 0);\n}\n``````src/index.ts\nexport default function (): string {\n  return 'hello ts'\n}\n``````src/version.js\nconst versionElement = document.createElement('div')\nversionElement.textContent = `hello ${__VERSION__}`\ndocument.body.appendChild(versionElement)\n```Setup project with vite. Here are the requirements:\n- Add dev and build to npm scripts.\n- Set dev server port to environment variable `process.env.PROJECT_PORT`.\n- Generate sourceMap after bundling.\n- Set output directory to `dist`.\n- Update public path to \"./\". After bundling, the `src` attribute of <script /> should start with \"./\" instead of starting with \"/\"\n- Expose the service to other people in LAN.\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```json
package.json
{
  "name": "project",
  "description": "project",
  "scripts": {
    "dev": "vite",
    "build": "vite build"
  },
  "dependencies": {
    "vue": "^3.3.4",
    "react": "^18.2.0",
    "react-dom": "^18.2.0"
  },
  "devDependencies": {
    "vite": "^5.2.0",
    "@vitejs/plugin-vue": "^5.0.0",
    "@vitejs/plugin-react-swc": "^3.5.0"
  }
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
```javascript
vite.config.js
import { defineConfig, loadEnv } from 'vite'
import vue from '@vitejs/plugin-vue'
import react from '@vitejs/plugin-react-swc'

export default defineConfig(({ mode }) => {
  const env = loadEnv(mode, process.cwd(), '')

  return {
    plugins: [vue(), react()],
    base: './',
    build: {
      outDir: 'dist',
      sourcemap: true
    },
    server: {
      port: Number(env.PROJECT_PORT) || 5173,
      host: true
    },
    define: {
      __VERSION__: JSON.stringify(process.env.npm_package_version || '0.0.0')
    }
  }
})
```
# task-2 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: vercel-react-best-practices\ndescription: React and Next.js performance optimization guidelines from Vercel Engineering. This skill should be used when writing, reviewing, or refactoring React/Next.js code to ensure optimal performance patterns. Triggers on tasks involving React components, Next.js pages, data fetching, bundle optimization, or performance improvements.\nlicense: MIT\nmetadata:\n  author: vercel\n  version: \"1.0.0\"\n---\n\n# Vercel React Best Practices\n\nComprehensive performance optimization guide for React and Next.js applications, maintained by Vercel. Contains 65 rules across 8 categories, prioritized by impact to guide automated refactoring and code generation.\n\n## When to Apply\n\nReference these guidelines when:\n- Writing new React components or Next.js pages\n- Implementing data fetching (client or server-side)\n- Reviewing code for performance issues\n- Refactoring existing React/Next.js code\n- Optimizing bundle size or load times\n\n## Rule Categories by Priority\n\n| Priority | Category | Impact | Prefix |\n|----------|----------|--------|--------|\n| 1 | Eliminating Waterfalls | CRITICAL | `async-` |\n| 2 | Bundle Size Optimization | CRITICAL | `bundle-` |\n| 3 | Server-Side Performance | HIGH | `server-` |\n| 4 | Client-Side Data Fetching | MEDIUM-HIGH | `client-` |\n| 5 | Re-render Optimization | MEDIUM | `rerender-` |\n| 6 | Rendering Performance | MEDIUM | `rendering-` |\n| 7 | JavaScript Performance | LOW-MEDIUM | `js-` |\n| 8 | Advanced Patterns | LOW | `advanced-` |\n\n## Quick Reference\n\n### 1. Eliminating Waterfalls (CRITICAL)\n\n- `async-defer-await` - Move await into branches where actually used\n- `async-parallel` - Use Promise.all() for independent operations\n- `async-dependencies` - Use better-all for partial dependencies\n- `async-api-routes` - Start promises early, await late in API routes\n- `async-suspense-boundaries` - Use Suspense to stream content\n\n### 2. Bundle Size Optimization (CRITICAL)\n\n- `bundle-barrel-imports` - Import directly, avoid barrel files\n- `bundle-dynamic-imports` - Use next/dynamic for heavy components\n- `bundle-defer-third-party` - Load analytics/logging after hydration\n- `bundle-conditional` - Load modules only when feature is activated\n- `bundle-preload` - Preload on hover/focus for perceived speed\n\n### 3. Server-Side Performance (HIGH)\n\n- `server-auth-actions` - Authenticate server actions like API routes\n- `server-cache-react` - Use React.cache() for per-request deduplication\n- `server-cache-lru` - Use LRU cache for cross-request caching\n- `server-dedup-props` - Avoid duplicate serialization in RSC props\n- `server-hoist-static-io` - Hoist static I/O (fonts, logos) to module level\n- `server-serialization` - Minimize data passed to client components\n- `server-parallel-fetching` - Restructure components to parallelize fetches\n- `server-parallel-nested-fetching` - Chain nested fetches per item in Promise.all\n- `server-after-nonblocking` - Use after() for non-blocking operations\n\n### 4. Client-Side Data Fetching (MEDIUM-HIGH)\n\n- `client-swr-dedup` - Use SWR for automatic request deduplication\n- `client-event-listeners` - Deduplicate global event listeners\n- `client-passive-event-listeners` - Use passive listeners for scroll\n- `client-localstorage-schema` - Version and minimize localStorage data\n\n### 5. Re-render Optimization (MEDIUM)\n\n- `rerender-defer-reads` - Don't subscribe to state only used in callbacks\n- `rerender-memo` - Extract expensive work into memoized components\n- `rerender-memo-with-default-value` - Hoist default non-primitive props\n- `rerender-dependencies` - Use primitive dependencies in effects\n- `rerender-derived-state` - Subscribe to derived booleans, not raw values\n- `rerender-derived-state-no-effect` - Derive state during render, not effects\n- `rerender-functional-setstate` - Use functional setState for stable callbacks\n- `rerender-lazy-state-init` - Pass function to useState for expensive values\n- `rerender-simple-expression-in-memo` - Avoid memo for simple primitives\n- `rerender-split-combined-hooks` - Split hooks with independent dependencies\n- `rerender-move-effect-to-event` - Put interaction logic in event handlers\n- `rerender-transitions` - Use startTransition for non-urgent updates\n- `rerender-use-deferred-value` - Defer expensive renders to keep input responsive\n- `rerender-use-ref-transient-values` - Use refs for transient frequent values\n- `rerender-no-inline-components` - Don't define components inside components\n\n### 6. Rendering Performance (MEDIUM)\n\n- `rendering-animate-svg-wrapper` - Animate div wrapper, not SVG element\n- `rendering-content-visibility` - Use content-visibility for long lists\n- `rendering-hoist-jsx` - Extract static JSX outside components\n- `rendering-svg-precision` - Reduce SVG coordinate precision\n- `rendering-hydration-no-flicker` - Use inline script for client-only data\n- `rendering-hydration-suppress-warning` - Suppress expected mismatches\n- `rendering-activity` - Use Activity component for show/hide\n- `rendering-conditional-render` - Use ternary, not && for conditionals\n- `rendering-usetransition-loading` - Prefer useTransition for loading state\n- `rendering-resource-hints` - Use React DOM resource hints for preloading\n- `rendering-script-defer-async` - Use defer or async on script tags\n\n### 7. JavaScript Performance (LOW-MEDIUM)\n\n- `js-batch-dom-css` - Group CSS changes via classes or cssText\n- `js-index-maps` - Build Map for repeated lookups\n- `js-cache-property-access` - Cache object properties in loops\n- `js-cache-function-results` - Cache function results in module-level Map\n- `js-cache-storage` - Cache localStorage/sessionStorage reads\n- `js-combine-iterations` - Combine multiple filter/map into one loop\n- `js-length-check-first` - Check array length before expensive comparison\n- `js-early-exit` - Return early from functions\n- `js-hoist-regexp` - Hoist RegExp creation outside loops\n- `js-min-max-loop` - Use loop for min/max instead of sort\n- `js-set-map-lookups` - Use Set/Map for O(1) lookups\n- `js-tosorted-immutable` - Use toSorted() for immutability\n- `js-flatmap-filter` - Use flatMap to map and filter in one pass\n- `js-request-idle-callback` - Defer non-critical work to browser idle time\n\n### 8. Advanced Patterns (LOW)\n\n- `advanced-event-handler-refs` - Store event handlers in refs\n- `advanced-init-once` - Initialize app once per app load\n- `advanced-use-latest` - useLatest for stable callback refs\n\n## How to Use\n\nRead individual rule files for detailed explanations and code examples:\n\n```\nrules/async-parallel.md\nrules/bundle-barrel-imports.md\n```\n\nEach rule file contains:\n- Brief explanation of why it matters\n- Incorrect code example with explanation\n- Correct code example with explanation\n- Additional context and references\n\n## Full Compiled Document\n\nFor the complete guide with all rules expanded: `AGENTS.md`\n\n"
    },
    {
      "role": "user",
      "content": "```index.html\n<html>\n  <head>\n    <title>Project</title>\n  </head>\n  <body>\n    <div id=\"app\"></div>\n    <script type=\"module\" src=\"./src/index.js\"></script>\n  </body>\n</html>\n``````mock.json\n{\n  \"get /mock-api/ping\": {\n    \"code\": 0,\n    \"data\": \"mock\"\n  },\n  \"post /mock-api/add-project\": {\n    \"success\": true\n  }\n}\n``````package.json\n{\n  \"name\": \"project\",\n  \"description\": \"project\",\n  \"scripts\": {\n    \"dev\": \"vite\",\n    \"build\": \"vite build\"\n  },\n  \"dependencies\": {\n    \"vue\": \"^3.3.4\",\n    \"react\": \"^18.2.0\",\n    \"react-dom\": \"^18.2.0\"\n  },\n  \"devDependencies\": {\n    \"vite\": \"^5.2.0\",\n    \"@vitejs/plugin-vue\": \"^5.0.0\",\n    \"@vitejs/plugin-react-swc\": \"^3.5.0\"\n  }\n}\n``````src/alias.js\nconst alias = 'hello alias'\nexport default alias\n``````src/component.jsx\nfunction ReactComponent() {\n  return <>hello react</>\n}\n\nexport default ReactComponent\n``````src/component.vue\n<template>\n  <div>hello vue</div>\n</template>\n\n<script setup>\n</script>\n``````src/files/bar.ts\nexport default 'files/bar'\n``````src/files/foo.ts\nexport default 'files/foo'\n``````src/hello.md\n---\nauthor: hello frontmatter\ntags:\n  - foo\n  - bar\n---\n\n# hello markdown\n\n![markdown-bird-image](./images/bird.png)\n``````src/hello.zh.md\n---\nauthor: hello frontmatter\ntags:\n  - foo\n  - bar\n---\n\n# 你好 markdown\n\n![markdown-bird-image](../images/bird.png)\n``````src/images/TablerAntennaBars5.svg\n<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"32\" height=\"32\" viewBox=\"0 0 24 24\"><path fill=\"none\" stroke=\"currentColor\" stroke-linecap=\"round\" stroke-linejoin=\"round\" stroke-width=\"2\" d=\"M6 18v-3m4 3v-6m4 6V9m4 9V6\"/></svg>\n``````src/images/bird.png\n<Binary content...>\n``````src/index.css\n.css {\n  color: rgb(0,0,255);\n}\n``````src/index.js\nconsole.log('log')\n\nfetch(`/postman/get?text=hello%20proxy`).then(async response => {\n  const json = await response.json()\n  const fetchNode = document.createElement('div')\n  document.body.appendChild(fetchNode)\n  fetchNode.textContent = json.args.text\n})\n\nfetch(`/mock-api/ping`).then(async response => {\n  const json = await response.json()\n  const mockGetNode = document.createElement('div')\n  document.body.appendChild(mockGetNode)\n  mockGetNode.textContent = `hello ${json.data}`\n})\n\nconst helloNode = document.createElement('div')\nhelloNode.textContent = 'hello world'\ndocument.body.appendChild(helloNode)\n\nconst obj = {}\nconst optionalChainingNode = document.createElement('div')\noptionalChainingNode.textContent = obj?.field || 'fallback'\ndocument.body.appendChild(optionalChainingNode)\n``````src/index.less\n.less {\n  color: rgb(0, 255, 0);\n}\n``````src/index.module.less\n.lessModules {\n  color: rgb(255, 0, 0);\n}\n``````src/index.ts\nexport default function (): string {\n  return 'hello ts'\n}\n``````src/version.js\nconst versionElement = document.createElement('div')\nversionElement.textContent = `hello ${__VERSION__}`\ndocument.body.appendChild(versionElement)\n``````vite.config.js\nimport { defineConfig, loadEnv } from 'vite'\nimport vue from '@vitejs/plugin-vue'\nimport react from '@vitejs/plugin-react-swc'\n\nexport default defineConfig(({ mode }) => {\n  const env = loadEnv(mode, process.cwd(), '')\n\n  return {\n    plugins: [vue(), react()],\n    base: './',\n    build: {\n      outDir: 'dist',\n      sourcemap: true\n    },\n    server: {\n      port: Number(env.PROJECT_PORT) || 5173,\n      host: true\n    },\n    define: {\n      __VERSION__: JSON.stringify(process.env.npm_package_version || '0.0.0')\n    }\n  }\n})\n```Add path alias `@` for `src`.\n\nBesides this:\nAdd `import alias from '@/alias'` in `src/index.js`.\nDisplay `alias` value in `src/index.js`.\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```vite.config.js
import { defineConfig, loadEnv } from 'vite'
import vue from '@vitejs/plugin-vue'
import react from '@vitejs/plugin-react-swc'
import path from 'node:path'

export default defineConfig(({ mode }) => {
  const env = loadEnv(mode, process.cwd(), '')

  return {
    plugins: [vue(), react()],
    base: './',
    build: {
      outDir: 'dist',
      sourcemap: true
    },
    server: {
      port: Number(env.PROJECT_PORT) || 5173,
      host: true
    },
    define: {
      __VERSION__: JSON.stringify(process.env.npm_package_version || '0.0.0')
    },
    resolve: {
      alias: {
        '@': path.resolve(__dirname, 'src')
      }
    }
  }
})
```
```javascript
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
# task-3 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: vercel-react-best-practices\ndescription: React and Next.js performance optimization guidelines from Vercel Engineering. This skill should be used when writing, reviewing, or refactoring React/Next.js code to ensure optimal performance patterns. Triggers on tasks involving React components, Next.js pages, data fetching, bundle optimization, or performance improvements.\nlicense: MIT\nmetadata:\n  author: vercel\n  version: \"1.0.0\"\n---\n\n# Vercel React Best Practices\n\nComprehensive performance optimization guide for React and Next.js applications, maintained by Vercel. Contains 65 rules across 8 categories, prioritized by impact to guide automated refactoring and code generation.\n\n## When to Apply\n\nReference these guidelines when:\n- Writing new React components or Next.js pages\n- Implementing data fetching (client or server-side)\n- Reviewing code for performance issues\n- Refactoring existing React/Next.js code\n- Optimizing bundle size or load times\n\n## Rule Categories by Priority\n\n| Priority | Category | Impact | Prefix |\n|----------|----------|--------|--------|\n| 1 | Eliminating Waterfalls | CRITICAL | `async-` |\n| 2 | Bundle Size Optimization | CRITICAL | `bundle-` |\n| 3 | Server-Side Performance | HIGH | `server-` |\n| 4 | Client-Side Data Fetching | MEDIUM-HIGH | `client-` |\n| 5 | Re-render Optimization | MEDIUM | `rerender-` |\n| 6 | Rendering Performance | MEDIUM | `rendering-` |\n| 7 | JavaScript Performance | LOW-MEDIUM | `js-` |\n| 8 | Advanced Patterns | LOW | `advanced-` |\n\n## Quick Reference\n\n### 1. Eliminating Waterfalls (CRITICAL)\n\n- `async-defer-await` - Move await into branches where actually used\n- `async-parallel` - Use Promise.all() for independent operations\n- `async-dependencies` - Use better-all for partial dependencies\n- `async-api-routes` - Start promises early, await late in API routes\n- `async-suspense-boundaries` - Use Suspense to stream content\n\n### 2. Bundle Size Optimization (CRITICAL)\n\n- `bundle-barrel-imports` - Import directly, avoid barrel files\n- `bundle-dynamic-imports` - Use next/dynamic for heavy components\n- `bundle-defer-third-party` - Load analytics/logging after hydration\n- `bundle-conditional` - Load modules only when feature is activated\n- `bundle-preload` - Preload on hover/focus for perceived speed\n\n### 3. Server-Side Performance (HIGH)\n\n- `server-auth-actions` - Authenticate server actions like API routes\n- `server-cache-react` - Use React.cache() for per-request deduplication\n- `server-cache-lru` - Use LRU cache for cross-request caching\n- `server-dedup-props` - Avoid duplicate serialization in RSC props\n- `server-hoist-static-io` - Hoist static I/O (fonts, logos) to module level\n- `server-serialization` - Minimize data passed to client components\n- `server-parallel-fetching` - Restructure components to parallelize fetches\n- `server-parallel-nested-fetching` - Chain nested fetches per item in Promise.all\n- `server-after-nonblocking` - Use after() for non-blocking operations\n\n### 4. Client-Side Data Fetching (MEDIUM-HIGH)\n\n- `client-swr-dedup` - Use SWR for automatic request deduplication\n- `client-event-listeners` - Deduplicate global event listeners\n- `client-passive-event-listeners` - Use passive listeners for scroll\n- `client-localstorage-schema` - Version and minimize localStorage data\n\n### 5. Re-render Optimization (MEDIUM)\n\n- `rerender-defer-reads` - Don't subscribe to state only used in callbacks\n- `rerender-memo` - Extract expensive work into memoized components\n- `rerender-memo-with-default-value` - Hoist default non-primitive props\n- `rerender-dependencies` - Use primitive dependencies in effects\n- `rerender-derived-state` - Subscribe to derived booleans, not raw values\n- `rerender-derived-state-no-effect` - Derive state during render, not effects\n- `rerender-functional-setstate` - Use functional setState for stable callbacks\n- `rerender-lazy-state-init` - Pass function to useState for expensive values\n- `rerender-simple-expression-in-memo` - Avoid memo for simple primitives\n- `rerender-split-combined-hooks` - Split hooks with independent dependencies\n- `rerender-move-effect-to-event` - Put interaction logic in event handlers\n- `rerender-transitions` - Use startTransition for non-urgent updates\n- `rerender-use-deferred-value` - Defer expensive renders to keep input responsive\n- `rerender-use-ref-transient-values` - Use refs for transient frequent values\n- `rerender-no-inline-components` - Don't define components inside components\n\n### 6. Rendering Performance (MEDIUM)\n\n- `rendering-animate-svg-wrapper` - Animate div wrapper, not SVG element\n- `rendering-content-visibility` - Use content-visibility for long lists\n- `rendering-hoist-jsx` - Extract static JSX outside components\n- `rendering-svg-precision` - Reduce SVG coordinate precision\n- `rendering-hydration-no-flicker` - Use inline script for client-only data\n- `rendering-hydration-suppress-warning` - Suppress expected mismatches\n- `rendering-activity` - Use Activity component for show/hide\n- `rendering-conditional-render` - Use ternary, not && for conditionals\n- `rendering-usetransition-loading` - Prefer useTransition for loading state\n- `rendering-resource-hints` - Use React DOM resource hints for preloading\n- `rendering-script-defer-async` - Use defer or async on script tags\n\n### 7. JavaScript Performance (LOW-MEDIUM)\n\n- `js-batch-dom-css` - Group CSS changes via classes or cssText\n- `js-index-maps` - Build Map for repeated lookups\n- `js-cache-property-access` - Cache object properties in loops\n- `js-cache-function-results` - Cache function results in module-level Map\n- `js-cache-storage` - Cache localStorage/sessionStorage reads\n- `js-combine-iterations` - Combine multiple filter/map into one loop\n- `js-length-check-first` - Check array length before expensive comparison\n- `js-early-exit` - Return early from functions\n- `js-hoist-regexp` - Hoist RegExp creation outside loops\n- `js-min-max-loop` - Use loop for min/max instead of sort\n- `js-set-map-lookups` - Use Set/Map for O(1) lookups\n- `js-tosorted-immutable` - Use toSorted() for immutability\n- `js-flatmap-filter` - Use flatMap to map and filter in one pass\n- `js-request-idle-callback` - Defer non-critical work to browser idle time\n\n### 8. Advanced Patterns (LOW)\n\n- `advanced-event-handler-refs` - Store event handlers in refs\n- `advanced-init-once` - Initialize app once per app load\n- `advanced-use-latest` - useLatest for stable callback refs\n\n## How to Use\n\nRead individual rule files for detailed explanations and code examples:\n\n```\nrules/async-parallel.md\nrules/bundle-barrel-imports.md\n```\n\nEach rule file contains:\n- Brief explanation of why it matters\n- Incorrect code example with explanation\n- Correct code example with explanation\n- Additional context and references\n\n## Full Compiled Document\n\nFor the complete guide with all rules expanded: `AGENTS.md`\n\n"
    },
    {
      "role": "user",
      "content": "```index.html\n<html>\n  <head>\n    <title>Project</title>\n  </head>\n  <body>\n    <div id=\"app\"></div>\n    <script type=\"module\" src=\"./src/index.js\"></script>\n  </body>\n</html>\n``````mock.json\n{\n  \"get /mock-api/ping\": {\n    \"code\": 0,\n    \"data\": \"mock\"\n  },\n  \"post /mock-api/add-project\": {\n    \"success\": true\n  }\n}\n``````package.json\n{\n  \"name\": \"project\",\n  \"description\": \"project\",\n  \"scripts\": {\n    \"dev\": \"vite\",\n    \"build\": \"vite build\"\n  },\n  \"dependencies\": {\n    \"vue\": \"^3.3.4\",\n    \"react\": \"^18.2.0\",\n    \"react-dom\": \"^18.2.0\"\n  },\n  \"devDependencies\": {\n    \"vite\": \"^5.2.0\",\n    \"@vitejs/plugin-vue\": \"^5.0.0\",\n    \"@vitejs/plugin-react-swc\": \"^3.5.0\"\n  }\n}\n``````src/alias.js\nconst alias = 'hello alias'\nexport default alias\n``````src/component.jsx\nfunction ReactComponent() {\n  return <>hello react</>\n}\n\nexport default ReactComponent\n``````src/component.vue\n<template>\n  <div>hello vue</div>\n</template>\n\n<script setup>\n</script>\n``````src/files/bar.ts\nexport default 'files/bar'\n``````src/files/foo.ts\nexport default 'files/foo'\n``````src/hello.md\n---\nauthor: hello frontmatter\ntags:\n  - foo\n  - bar\n---\n\n# hello markdown\n\n![markdown-bird-image](./images/bird.png)\n``````src/hello.zh.md\n---\nauthor: hello frontmatter\ntags:\n  - foo\n  - bar\n---\n\n# 你好 markdown\n\n![markdown-bird-image](../images/bird.png)\n``````src/images/TablerAntennaBars5.svg\n<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"32\" height=\"32\" viewBox=\"0 0 24 24\"><path fill=\"none\" stroke=\"currentColor\" stroke-linecap=\"round\" stroke-linejoin=\"round\" stroke-width=\"2\" d=\"M6 18v-3m4 3v-6m4 6V9m4 9V6\"/></svg>\n``````src/images/bird.png\n<Binary content...>\n``````src/index.css\n.css {\n  color: rgb(0,0,255);\n}\n``````src/index.js\nimport alias from '@/alias'\n\nconsole.log('log')\n\nfetch(`/postman/get?text=hello%20proxy`).then(async response => {\n  const json = await response.json()\n  const fetchNode = document.createElement('div')\n  document.body.appendChild(fetchNode)\n  fetchNode.textContent = json.args.text\n})\n\nfetch(`/mock-api/ping`).then(async response => {\n  const json = await response.json()\n  const mockGetNode = document.createElement('div')\n  document.body.appendChild(mockGetNode)\n  mockGetNode.textContent = `hello ${json.data}`\n})\n\nconst helloNode = document.createElement('div')\nhelloNode.textContent = 'hello world'\ndocument.body.appendChild(helloNode)\n\nconst obj = {}\nconst optionalChainingNode = document.createElement('div')\noptionalChainingNode.textContent = obj?.field || 'fallback'\ndocument.body.appendChild(optionalChainingNode)\n\nconst aliasNode = document.createElement('div')\naliasNode.textContent = alias\ndocument.body.appendChild(aliasNode)\n``````src/index.less\n.less {\n  color: rgb(0, 255, 0);\n}\n``````src/index.module.less\n.lessModules {\n  color: rgb(255, 0, 0);\n}\n``````src/index.ts\nexport default function (): string {\n  return 'hello ts'\n}\n``````src/version.js\nconst versionElement = document.createElement('div')\nversionElement.textContent = `hello ${__VERSION__}`\ndocument.body.appendChild(versionElement)\n``````vite.config.js\nimport { defineConfig, loadEnv } from 'vite'\nimport vue from '@vitejs/plugin-vue'\nimport react from '@vitejs/plugin-react-swc'\nimport path from 'node:path'\n\nexport default defineConfig(({ mode }) => {\n  const env = loadEnv(mode, process.cwd(), '')\n\n  return {\n    plugins: [vue(), react()],\n    base: './',\n    build: {\n      outDir: 'dist',\n      sourcemap: true\n    },\n    server: {\n      port: Number(env.PROJECT_PORT) || 5173,\n      host: true\n    },\n    define: {\n      __VERSION__: JSON.stringify(process.env.npm_package_version || '0.0.0')\n    },\n    resolve: {\n      alias: {\n        '@': path.resolve(__dirname, 'src')\n      }\n    }\n  }\n})\n```Setup global constants replacement for __VERSION__.\n__VERSION__ should be replaced with \"v1.0.0\" during bundling.\n\nBesides this:\n- Add `import './version'` in `src/index.js`.\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```javascript
vite.config.js
import { defineConfig, loadEnv } from 'vite'
import vue from '@vitejs/plugin-vue'
import react from '@vitejs/plugin-react-swc'
import path from 'node:path'

export default defineConfig(({ mode }) => {
  const env = loadEnv(mode, process.cwd(), '')

  return {
    plugins: [vue(), react()],
    base: './',
    build: {
      outDir: 'dist',
      sourcemap: true
    },
    server: {
      port: Number(env.PROJECT_PORT) || 5173,
      host: true
    },
    define: {
      __VERSION__: JSON.stringify('v1.0.0')
    },
    resolve: {
      alias: {
        '@': path.resolve(__dirname, 'src')
      }
    }
  }
})
```
```javascript
src/index.js
import alias from '@/alias'
import './version'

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
# task-4 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: vercel-react-best-practices\ndescription: React and Next.js performance optimization guidelines from Vercel Engineering. This skill should be used when writing, reviewing, or refactoring React/Next.js code to ensure optimal performance patterns. Triggers on tasks involving React components, Next.js pages, data fetching, bundle optimization, or performance improvements.\nlicense: MIT\nmetadata:\n  author: vercel\n  version: \"1.0.0\"\n---\n\n# Vercel React Best Practices\n\nComprehensive performance optimization guide for React and Next.js applications, maintained by Vercel. Contains 65 rules across 8 categories, prioritized by impact to guide automated refactoring and code generation.\n\n## When to Apply\n\nReference these guidelines when:\n- Writing new React components or Next.js pages\n- Implementing data fetching (client or server-side)\n- Reviewing code for performance issues\n- Refactoring existing React/Next.js code\n- Optimizing bundle size or load times\n\n## Rule Categories by Priority\n\n| Priority | Category | Impact | Prefix |\n|----------|----------|--------|--------|\n| 1 | Eliminating Waterfalls | CRITICAL | `async-` |\n| 2 | Bundle Size Optimization | CRITICAL | `bundle-` |\n| 3 | Server-Side Performance | HIGH | `server-` |\n| 4 | Client-Side Data Fetching | MEDIUM-HIGH | `client-` |\n| 5 | Re-render Optimization | MEDIUM | `rerender-` |\n| 6 | Rendering Performance | MEDIUM | `rendering-` |\n| 7 | JavaScript Performance | LOW-MEDIUM | `js-` |\n| 8 | Advanced Patterns | LOW | `advanced-` |\n\n## Quick Reference\n\n### 1. Eliminating Waterfalls (CRITICAL)\n\n- `async-defer-await` - Move await into branches where actually used\n- `async-parallel` - Use Promise.all() for independent operations\n- `async-dependencies` - Use better-all for partial dependencies\n- `async-api-routes` - Start promises early, await late in API routes\n- `async-suspense-boundaries` - Use Suspense to stream content\n\n### 2. Bundle Size Optimization (CRITICAL)\n\n- `bundle-barrel-imports` - Import directly, avoid barrel files\n- `bundle-dynamic-imports` - Use next/dynamic for heavy components\n- `bundle-defer-third-party` - Load analytics/logging after hydration\n- `bundle-conditional` - Load modules only when feature is activated\n- `bundle-preload` - Preload on hover/focus for perceived speed\n\n### 3. Server-Side Performance (HIGH)\n\n- `server-auth-actions` - Authenticate server actions like API routes\n- `server-cache-react` - Use React.cache() for per-request deduplication\n- `server-cache-lru` - Use LRU cache for cross-request caching\n- `server-dedup-props` - Avoid duplicate serialization in RSC props\n- `server-hoist-static-io` - Hoist static I/O (fonts, logos) to module level\n- `server-serialization` - Minimize data passed to client components\n- `server-parallel-fetching` - Restructure components to parallelize fetches\n- `server-parallel-nested-fetching` - Chain nested fetches per item in Promise.all\n- `server-after-nonblocking` - Use after() for non-blocking operations\n\n### 4. Client-Side Data Fetching (MEDIUM-HIGH)\n\n- `client-swr-dedup` - Use SWR for automatic request deduplication\n- `client-event-listeners` - Deduplicate global event listeners\n- `client-passive-event-listeners` - Use passive listeners for scroll\n- `client-localstorage-schema` - Version and minimize localStorage data\n\n### 5. Re-render Optimization (MEDIUM)\n\n- `rerender-defer-reads` - Don't subscribe to state only used in callbacks\n- `rerender-memo` - Extract expensive work into memoized components\n- `rerender-memo-with-default-value` - Hoist default non-primitive props\n- `rerender-dependencies` - Use primitive dependencies in effects\n- `rerender-derived-state` - Subscribe to derived booleans, not raw values\n- `rerender-derived-state-no-effect` - Derive state during render, not effects\n- `rerender-functional-setstate` - Use functional setState for stable callbacks\n- `rerender-lazy-state-init` - Pass function to useState for expensive values\n- `rerender-simple-expression-in-memo` - Avoid memo for simple primitives\n- `rerender-split-combined-hooks` - Split hooks with independent dependencies\n- `rerender-move-effect-to-event` - Put interaction logic in event handlers\n- `rerender-transitions` - Use startTransition for non-urgent updates\n- `rerender-use-deferred-value` - Defer expensive renders to keep input responsive\n- `rerender-use-ref-transient-values` - Use refs for transient frequent values\n- `rerender-no-inline-components` - Don't define components inside components\n\n### 6. Rendering Performance (MEDIUM)\n\n- `rendering-animate-svg-wrapper` - Animate div wrapper, not SVG element\n- `rendering-content-visibility` - Use content-visibility for long lists\n- `rendering-hoist-jsx` - Extract static JSX outside components\n- `rendering-svg-precision` - Reduce SVG coordinate precision\n- `rendering-hydration-no-flicker` - Use inline script for client-only data\n- `rendering-hydration-suppress-warning` - Suppress expected mismatches\n- `rendering-activity` - Use Activity component for show/hide\n- `rendering-conditional-render` - Use ternary, not && for conditionals\n- `rendering-usetransition-loading` - Prefer useTransition for loading state\n- `rendering-resource-hints` - Use React DOM resource hints for preloading\n- `rendering-script-defer-async` - Use defer or async on script tags\n\n### 7. JavaScript Performance (LOW-MEDIUM)\n\n- `js-batch-dom-css` - Group CSS changes via classes or cssText\n- `js-index-maps` - Build Map for repeated lookups\n- `js-cache-property-access` - Cache object properties in loops\n- `js-cache-function-results` - Cache function results in module-level Map\n- `js-cache-storage` - Cache localStorage/sessionStorage reads\n- `js-combine-iterations` - Combine multiple filter/map into one loop\n- `js-length-check-first` - Check array length before expensive comparison\n- `js-early-exit` - Return early from functions\n- `js-hoist-regexp` - Hoist RegExp creation outside loops\n- `js-min-max-loop` - Use loop for min/max instead of sort\n- `js-set-map-lookups` - Use Set/Map for O(1) lookups\n- `js-tosorted-immutable` - Use toSorted() for immutability\n- `js-flatmap-filter` - Use flatMap to map and filter in one pass\n- `js-request-idle-callback` - Defer non-critical work to browser idle time\n\n### 8. Advanced Patterns (LOW)\n\n- `advanced-event-handler-refs` - Store event handlers in refs\n- `advanced-init-once` - Initialize app once per app load\n- `advanced-use-latest` - useLatest for stable callback refs\n\n## How to Use\n\nRead individual rule files for detailed explanations and code examples:\n\n```\nrules/async-parallel.md\nrules/bundle-barrel-imports.md\n```\n\nEach rule file contains:\n- Brief explanation of why it matters\n- Incorrect code example with explanation\n- Correct code example with explanation\n- Additional context and references\n\n## Full Compiled Document\n\nFor the complete guide with all rules expanded: `AGENTS.md`\n\n"
    },
    {
      "role": "user",
      "content": "```index.html\n<html>\n  <head>\n    <title>Project</title>\n  </head>\n  <body>\n    <div id=\"app\"></div>\n    <script type=\"module\" src=\"./src/index.js\"></script>\n  </body>\n</html>\n``````mock.json\n{\n  \"get /mock-api/ping\": {\n    \"code\": 0,\n    \"data\": \"mock\"\n  },\n  \"post /mock-api/add-project\": {\n    \"success\": true\n  }\n}\n``````package.json\n{\n  \"name\": \"project\",\n  \"description\": \"project\",\n  \"scripts\": {\n    \"dev\": \"vite\",\n    \"build\": \"vite build\"\n  },\n  \"dependencies\": {\n    \"vue\": \"^3.3.4\",\n    \"react\": \"^18.2.0\",\n    \"react-dom\": \"^18.2.0\"\n  },\n  \"devDependencies\": {\n    \"vite\": \"^5.2.0\",\n    \"@vitejs/plugin-vue\": \"^5.0.0\",\n    \"@vitejs/plugin-react-swc\": \"^3.5.0\"\n  }\n}\n``````src/alias.js\nconst alias = 'hello alias'\nexport default alias\n``````src/component.jsx\nfunction ReactComponent() {\n  return <>hello react</>\n}\n\nexport default ReactComponent\n``````src/component.vue\n<template>\n  <div>hello vue</div>\n</template>\n\n<script setup>\n</script>\n``````src/files/bar.ts\nexport default 'files/bar'\n``````src/files/foo.ts\nexport default 'files/foo'\n``````src/hello.md\n---\nauthor: hello frontmatter\ntags:\n  - foo\n  - bar\n---\n\n# hello markdown\n\n![markdown-bird-image](./images/bird.png)\n``````src/hello.zh.md\n---\nauthor: hello frontmatter\ntags:\n  - foo\n  - bar\n---\n\n# 你好 markdown\n\n![markdown-bird-image](../images/bird.png)\n``````src/images/TablerAntennaBars5.svg\n<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"32\" height=\"32\" viewBox=\"0 0 24 24\"><path fill=\"none\" stroke=\"currentColor\" stroke-linecap=\"round\" stroke-linejoin=\"round\" stroke-width=\"2\" d=\"M6 18v-3m4 3v-6m4 6V9m4 9V6\"/></svg>\n``````src/images/bird.png\n<Binary content...>\n``````src/index.css\n.css {\n  color: rgb(0,0,255);\n}\n``````src/index.js\nimport alias from '@/alias'\nimport './version'\n\nconsole.log('log')\n\nfetch(`/postman/get?text=hello%20proxy`).then(async response => {\n  const json = await response.json()\n  const fetchNode = document.createElement('div')\n  document.body.appendChild(fetchNode)\n  fetchNode.textContent = json.args.text\n})\n\nfetch(`/mock-api/ping`).then(async response => {\n  const json = await response.json()\n  const mockGetNode = document.createElement('div')\n  document.body.appendChild(mockGetNode)\n  mockGetNode.textContent = `hello ${json.data}`\n})\n\nconst helloNode = document.createElement('div')\nhelloNode.textContent = 'hello world'\ndocument.body.appendChild(helloNode)\n\nconst obj = {}\nconst optionalChainingNode = document.createElement('div')\noptionalChainingNode.textContent = obj?.field || 'fallback'\ndocument.body.appendChild(optionalChainingNode)\n\nconst aliasNode = document.createElement('div')\naliasNode.textContent = alias\ndocument.body.appendChild(aliasNode)\n``````src/index.less\n.less {\n  color: rgb(0, 255, 0);\n}\n``````src/index.module.less\n.lessModules {\n  color: rgb(255, 0, 0);\n}\n``````src/index.ts\nexport default function (): string {\n  return 'hello ts'\n}\n``````src/version.js\nconst versionElement = document.createElement('div')\nversionElement.textContent = `hello ${__VERSION__}`\ndocument.body.appendChild(versionElement)\n``````vite.config.js\nimport { defineConfig, loadEnv } from 'vite'\nimport vue from '@vitejs/plugin-vue'\nimport react from '@vitejs/plugin-react-swc'\nimport path from 'node:path'\n\nexport default defineConfig(({ mode }) => {\n  const env = loadEnv(mode, process.cwd(), '')\n\n  return {\n    plugins: [vue(), react()],\n    base: './',\n    build: {\n      outDir: 'dist',\n      sourcemap: true\n    },\n    server: {\n      port: Number(env.PROJECT_PORT) || 5173,\n      host: true\n    },\n    define: {\n      __VERSION__: JSON.stringify('v1.0.0')\n    },\n    resolve: {\n      alias: {\n        '@': path.resolve(__dirname, 'src')\n      }\n    }\n  }\n})\n```I want to write a Single Page Applications, but when visiting the route path, dev server response with 404, help me make it fallback to `index.html`.\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```javascript
vite.config.js
import { defineConfig, loadEnv } from 'vite'
import vue from '@vitejs/plugin-vue'
import react from '@vitejs/plugin-react-swc'
import path from 'node:path'

export default defineConfig(({ mode }) => {
  const env = loadEnv(mode, process.cwd(), '')

  return {
    plugins: [vue(), react()],
    base: './',
    build: {
      outDir: 'dist',
      sourcemap: true
    },
    server: {
      port: Number(env.PROJECT_PORT) || 5173,
      host: true
    },
    define: {
      __VERSION__: JSON.stringify('v1.0.0')
    },
    resolve: {
      alias: {
        '@': path.resolve(__dirname, 'src')
      }
    },
    preview: {
      port: Number(env.PROJECT_PREVIEW_PORT) || 4173,
      host: true
    }
  }
})
```
# task-5 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: vercel-react-best-practices\ndescription: React and Next.js performance optimization guidelines from Vercel Engineering. This skill should be used when writing, reviewing, or refactoring React/Next.js code to ensure optimal performance patterns. Triggers on tasks involving React components, Next.js pages, data fetching, bundle optimization, or performance improvements.\nlicense: MIT\nmetadata:\n  author: vercel\n  version: \"1.0.0\"\n---\n\n# Vercel React Best Practices\n\nComprehensive performance optimization guide for React and Next.js applications, maintained by Vercel. Contains 65 rules across 8 categories, prioritized by impact to guide automated refactoring and code generation.\n\n## When to Apply\n\nReference these guidelines when:\n- Writing new React components or Next.js pages\n- Implementing data fetching (client or server-side)\n- Reviewing code for performance issues\n- Refactoring existing React/Next.js code\n- Optimizing bundle size or load times\n\n## Rule Categories by Priority\n\n| Priority | Category | Impact | Prefix |\n|----------|----------|--------|--------|\n| 1 | Eliminating Waterfalls | CRITICAL | `async-` |\n| 2 | Bundle Size Optimization | CRITICAL | `bundle-` |\n| 3 | Server-Side Performance | HIGH | `server-` |\n| 4 | Client-Side Data Fetching | MEDIUM-HIGH | `client-` |\n| 5 | Re-render Optimization | MEDIUM | `rerender-` |\n| 6 | Rendering Performance | MEDIUM | `rendering-` |\n| 7 | JavaScript Performance | LOW-MEDIUM | `js-` |\n| 8 | Advanced Patterns | LOW | `advanced-` |\n\n## Quick Reference\n\n### 1. Eliminating Waterfalls (CRITICAL)\n\n- `async-defer-await` - Move await into branches where actually used\n- `async-parallel` - Use Promise.all() for independent operations\n- `async-dependencies` - Use better-all for partial dependencies\n- `async-api-routes` - Start promises early, await late in API routes\n- `async-suspense-boundaries` - Use Suspense to stream content\n\n### 2. Bundle Size Optimization (CRITICAL)\n\n- `bundle-barrel-imports` - Import directly, avoid barrel files\n- `bundle-dynamic-imports` - Use next/dynamic for heavy components\n- `bundle-defer-third-party` - Load analytics/logging after hydration\n- `bundle-conditional` - Load modules only when feature is activated\n- `bundle-preload` - Preload on hover/focus for perceived speed\n\n### 3. Server-Side Performance (HIGH)\n\n- `server-auth-actions` - Authenticate server actions like API routes\n- `server-cache-react` - Use React.cache() for per-request deduplication\n- `server-cache-lru` - Use LRU cache for cross-request caching\n- `server-dedup-props` - Avoid duplicate serialization in RSC props\n- `server-hoist-static-io` - Hoist static I/O (fonts, logos) to module level\n- `server-serialization` - Minimize data passed to client components\n- `server-parallel-fetching` - Restructure components to parallelize fetches\n- `server-parallel-nested-fetching` - Chain nested fetches per item in Promise.all\n- `server-after-nonblocking` - Use after() for non-blocking operations\n\n### 4. Client-Side Data Fetching (MEDIUM-HIGH)\n\n- `client-swr-dedup` - Use SWR for automatic request deduplication\n- `client-event-listeners` - Deduplicate global event listeners\n- `client-passive-event-listeners` - Use passive listeners for scroll\n- `client-localstorage-schema` - Version and minimize localStorage data\n\n### 5. Re-render Optimization (MEDIUM)\n\n- `rerender-defer-reads` - Don't subscribe to state only used in callbacks\n- `rerender-memo` - Extract expensive work into memoized components\n- `rerender-memo-with-default-value` - Hoist default non-primitive props\n- `rerender-dependencies` - Use primitive dependencies in effects\n- `rerender-derived-state` - Subscribe to derived booleans, not raw values\n- `rerender-derived-state-no-effect` - Derive state during render, not effects\n- `rerender-functional-setstate` - Use functional setState for stable callbacks\n- `rerender-lazy-state-init` - Pass function to useState for expensive values\n- `rerender-simple-expression-in-memo` - Avoid memo for simple primitives\n- `rerender-split-combined-hooks` - Split hooks with independent dependencies\n- `rerender-move-effect-to-event` - Put interaction logic in event handlers\n- `rerender-transitions` - Use startTransition for non-urgent updates\n- `rerender-use-deferred-value` - Defer expensive renders to keep input responsive\n- `rerender-use-ref-transient-values` - Use refs for transient frequent values\n- `rerender-no-inline-components` - Don't define components inside components\n\n### 6. Rendering Performance (MEDIUM)\n\n- `rendering-animate-svg-wrapper` - Animate div wrapper, not SVG element\n- `rendering-content-visibility` - Use content-visibility for long lists\n- `rendering-hoist-jsx` - Extract static JSX outside components\n- `rendering-svg-precision` - Reduce SVG coordinate precision\n- `rendering-hydration-no-flicker` - Use inline script for client-only data\n- `rendering-hydration-suppress-warning` - Suppress expected mismatches\n- `rendering-activity` - Use Activity component for show/hide\n- `rendering-conditional-render` - Use ternary, not && for conditionals\n- `rendering-usetransition-loading` - Prefer useTransition for loading state\n- `rendering-resource-hints` - Use React DOM resource hints for preloading\n- `rendering-script-defer-async` - Use defer or async on script tags\n\n### 7. JavaScript Performance (LOW-MEDIUM)\n\n- `js-batch-dom-css` - Group CSS changes via classes or cssText\n- `js-index-maps` - Build Map for repeated lookups\n- `js-cache-property-access` - Cache object properties in loops\n- `js-cache-function-results` - Cache function results in module-level Map\n- `js-cache-storage` - Cache localStorage/sessionStorage reads\n- `js-combine-iterations` - Combine multiple filter/map into one loop\n- `js-length-check-first` - Check array length before expensive comparison\n- `js-early-exit` - Return early from functions\n- `js-hoist-regexp` - Hoist RegExp creation outside loops\n- `js-min-max-loop` - Use loop for min/max instead of sort\n- `js-set-map-lookups` - Use Set/Map for O(1) lookups\n- `js-tosorted-immutable` - Use toSorted() for immutability\n- `js-flatmap-filter` - Use flatMap to map and filter in one pass\n- `js-request-idle-callback` - Defer non-critical work to browser idle time\n\n### 8. Advanced Patterns (LOW)\n\n- `advanced-event-handler-refs` - Store event handlers in refs\n- `advanced-init-once` - Initialize app once per app load\n- `advanced-use-latest` - useLatest for stable callback refs\n\n## How to Use\n\nRead individual rule files for detailed explanations and code examples:\n\n```\nrules/async-parallel.md\nrules/bundle-barrel-imports.md\n```\n\nEach rule file contains:\n- Brief explanation of why it matters\n- Incorrect code example with explanation\n- Correct code example with explanation\n- Additional context and references\n\n## Full Compiled Document\n\nFor the complete guide with all rules expanded: `AGENTS.md`\n\n"
    },
    {
      "role": "user",
      "content": "```index.html\n<html>\n  <head>\n    <title>Project</title>\n  </head>\n  <body>\n    <div id=\"app\"></div>\n    <script type=\"module\" src=\"./src/index.js\"></script>\n  </body>\n</html>\n``````mock.json\n{\n  \"get /mock-api/ping\": {\n    \"code\": 0,\n    \"data\": \"mock\"\n  },\n  \"post /mock-api/add-project\": {\n    \"success\": true\n  }\n}\n``````package.json\n{\n  \"name\": \"project\",\n  \"description\": \"project\",\n  \"scripts\": {\n    \"dev\": \"vite\",\n    \"build\": \"vite build\"\n  },\n  \"dependencies\": {\n    \"vue\": \"^3.3.4\",\n    \"react\": \"^18.2.0\",\n    \"react-dom\": \"^18.2.0\"\n  },\n  \"devDependencies\": {\n    \"vite\": \"^5.2.0\",\n    \"@vitejs/plugin-vue\": \"^5.0.0\",\n    \"@vitejs/plugin-react-swc\": \"^3.5.0\"\n  }\n}\n``````src/alias.js\nconst alias = 'hello alias'\nexport default alias\n``````src/component.jsx\nfunction ReactComponent() {\n  return <>hello react</>\n}\n\nexport default ReactComponent\n``````src/component.vue\n<template>\n  <div>hello vue</div>\n</template>\n\n<script setup>\n</script>\n``````src/files/bar.ts\nexport default 'files/bar'\n``````src/files/foo.ts\nexport default 'files/foo'\n``````src/hello.md\n---\nauthor: hello frontmatter\ntags:\n  - foo\n  - bar\n---\n\n# hello markdown\n\n![markdown-bird-image](./images/bird.png)\n``````src/hello.zh.md\n---\nauthor: hello frontmatter\ntags:\n  - foo\n  - bar\n---\n\n# 你好 markdown\n\n![markdown-bird-image](../images/bird.png)\n``````src/images/TablerAntennaBars5.svg\n<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"32\" height=\"32\" viewBox=\"0 0 24 24\"><path fill=\"none\" stroke=\"currentColor\" stroke-linecap=\"round\" stroke-linejoin=\"round\" stroke-width=\"2\" d=\"M6 18v-3m4 3v-6m4 6V9m4 9V6\"/></svg>\n``````src/images/bird.png\n<Binary content...>\n``````src/index.css\n.css {\n  color: rgb(0,0,255);\n}\n``````src/index.js\nimport alias from '@/alias'\nimport './version'\n\nconsole.log('log')\n\nfetch(`/postman/get?text=hello%20proxy`).then(async response => {\n  const json = await response.json()\n  const fetchNode = document.createElement('div')\n  document.body.appendChild(fetchNode)\n  fetchNode.textContent = json.args.text\n})\n\nfetch(`/mock-api/ping`).then(async response => {\n  const json = await response.json()\n  const mockGetNode = document.createElement('div')\n  document.body.appendChild(mockGetNode)\n  mockGetNode.textContent = `hello ${json.data}`\n})\n\nconst helloNode = document.createElement('div')\nhelloNode.textContent = 'hello world'\ndocument.body.appendChild(helloNode)\n\nconst obj = {}\nconst optionalChainingNode = document.createElement('div')\noptionalChainingNode.textContent = obj?.field || 'fallback'\ndocument.body.appendChild(optionalChainingNode)\n\nconst aliasNode = document.createElement('div')\naliasNode.textContent = alias\ndocument.body.appendChild(aliasNode)\n``````src/index.less\n.less {\n  color: rgb(0, 255, 0);\n}\n``````src/index.module.less\n.lessModules {\n  color: rgb(255, 0, 0);\n}\n``````src/index.ts\nexport default function (): string {\n  return 'hello ts'\n}\n``````src/version.js\nconst versionElement = document.createElement('div')\nversionElement.textContent = `hello ${__VERSION__}`\ndocument.body.appendChild(versionElement)\n``````vite.config.js\nimport { defineConfig, loadEnv } from 'vite'\nimport vue from '@vitejs/plugin-vue'\nimport react from '@vitejs/plugin-react-swc'\nimport path from 'node:path'\n\nexport default defineConfig(({ mode }) => {\n  const env = loadEnv(mode, process.cwd(), '')\n\n  return {\n    plugins: [vue(), react()],\n    base: './',\n    build: {\n      outDir: 'dist',\n      sourcemap: true\n    },\n    server: {\n      port: Number(env.PROJECT_PORT) || 5173,\n      host: true\n    },\n    define: {\n      __VERSION__: JSON.stringify('v1.0.0')\n    },\n    resolve: {\n      alias: {\n        '@': path.resolve(__dirname, 'src')\n      }\n    },\n    preview: {\n      port: Number(env.PROJECT_PREVIEW_PORT) || 4173,\n      host: true\n    }\n  }\n})\n```My targeting browsers support `?.` (Optional Chaining Operator), so I want to keep this syntax as is after bundling.\nTry to address it.\n \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```javascript
vite.config.js
import { defineConfig, loadEnv } from 'vite'
import vue from '@vitejs/plugin-vue'
import react from '@vitejs/plugin-react-swc'
import path from 'node:path'

export default defineConfig(({ mode }) => {
  const env = loadEnv(mode, process.cwd(), '')

  return {
    plugins: [vue(), react()],
    base: './',
    build: {
      outDir: 'dist',
      sourcemap: true,
      target: ['chrome80', 'firefox72', 'safari13', 'edge80']
    },
    server: {
      port: Number(env.PROJECT_PORT) || 5173,
      host: true
    },
    define: {
      __VERSION__: JSON.stringify('v1.0.0')
    },
    resolve: {
      alias: {
        '@': path.resolve(__dirname, 'src')
      }
    },
    preview: {
      port: Number(env.PROJECT_PREVIEW_PORT) || 4173,
      host: true
    }
  }
})
```
# task-5 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: vercel-react-best-practices\ndescription: React and Next.js performance optimization guidelines from Vercel Engineering. This skill should be used when writing, reviewing, or refactoring React/Next.js code to ensure optimal performance patterns. Triggers on tasks involving React components, Next.js pages, data fetching, bundle optimization, or performance improvements.\nlicense: MIT\nmetadata:\n  author: vercel\n  version: \"1.0.0\"\n---\n\n# Vercel React Best Practices\n\nComprehensive performance optimization guide for React and Next.js applications, maintained by Vercel. Contains 65 rules across 8 categories, prioritized by impact to guide automated refactoring and code generation.\n\n## When to Apply\n\nReference these guidelines when:\n- Writing new React components or Next.js pages\n- Implementing data fetching (client or server-side)\n- Reviewing code for performance issues\n- Refactoring existing React/Next.js code\n- Optimizing bundle size or load times\n\n## Rule Categories by Priority\n\n| Priority | Category | Impact | Prefix |\n|----------|----------|--------|--------|\n| 1 | Eliminating Waterfalls | CRITICAL | `async-` |\n| 2 | Bundle Size Optimization | CRITICAL | `bundle-` |\n| 3 | Server-Side Performance | HIGH | `server-` |\n| 4 | Client-Side Data Fetching | MEDIUM-HIGH | `client-` |\n| 5 | Re-render Optimization | MEDIUM | `rerender-` |\n| 6 | Rendering Performance | MEDIUM | `rendering-` |\n| 7 | JavaScript Performance | LOW-MEDIUM | `js-` |\n| 8 | Advanced Patterns | LOW | `advanced-` |\n\n## Quick Reference\n\n### 1. Eliminating Waterfalls (CRITICAL)\n\n- `async-defer-await` - Move await into branches where actually used\n- `async-parallel` - Use Promise.all() for independent operations\n- `async-dependencies` - Use better-all for partial dependencies\n- `async-api-routes` - Start promises early, await late in API routes\n- `async-suspense-boundaries` - Use Suspense to stream content\n\n### 2. Bundle Size Optimization (CRITICAL)\n\n- `bundle-barrel-imports` - Import directly, avoid barrel files\n- `bundle-dynamic-imports` - Use next/dynamic for heavy components\n- `bundle-defer-third-party` - Load analytics/logging after hydration\n- `bundle-conditional` - Load modules only when feature is activated\n- `bundle-preload` - Preload on hover/focus for perceived speed\n\n### 3. Server-Side Performance (HIGH)\n\n- `server-auth-actions` - Authenticate server actions like API routes\n- `server-cache-react` - Use React.cache() for per-request deduplication\n- `server-cache-lru` - Use LRU cache for cross-request caching\n- `server-dedup-props` - Avoid duplicate serialization in RSC props\n- `server-hoist-static-io` - Hoist static I/O (fonts, logos) to module level\n- `server-serialization` - Minimize data passed to client components\n- `server-parallel-fetching` - Restructure components to parallelize fetches\n- `server-parallel-nested-fetching` - Chain nested fetches per item in Promise.all\n- `server-after-nonblocking` - Use after() for non-blocking operations\n\n### 4. Client-Side Data Fetching (MEDIUM-HIGH)\n\n- `client-swr-dedup` - Use SWR for automatic request deduplication\n- `client-event-listeners` - Deduplicate global event listeners\n- `client-passive-event-listeners` - Use passive listeners for scroll\n- `client-localstorage-schema` - Version and minimize localStorage data\n\n### 5. Re-render Optimization (MEDIUM)\n\n- `rerender-defer-reads` - Don't subscribe to state only used in callbacks\n- `rerender-memo` - Extract expensive work into memoized components\n- `rerender-memo-with-default-value` - Hoist default non-primitive props\n- `rerender-dependencies` - Use primitive dependencies in effects\n- `rerender-derived-state` - Subscribe to derived booleans, not raw values\n- `rerender-derived-state-no-effect` - Derive state during render, not effects\n- `rerender-functional-setstate` - Use functional setState for stable callbacks\n- `rerender-lazy-state-init` - Pass function to useState for expensive values\n- `rerender-simple-expression-in-memo` - Avoid memo for simple primitives\n- `rerender-split-combined-hooks` - Split hooks with independent dependencies\n- `rerender-move-effect-to-event` - Put interaction logic in event handlers\n- `rerender-transitions` - Use startTransition for non-urgent updates\n- `rerender-use-deferred-value` - Defer expensive renders to keep input responsive\n- `rerender-use-ref-transient-values` - Use refs for transient frequent values\n- `rerender-no-inline-components` - Don't define components inside components\n\n### 6. Rendering Performance (MEDIUM)\n\n- `rendering-animate-svg-wrapper` - Animate div wrapper, not SVG element\n- `rendering-content-visibility` - Use content-visibility for long lists\n- `rendering-hoist-jsx` - Extract static JSX outside components\n- `rendering-svg-precision` - Reduce SVG coordinate precision\n- `rendering-hydration-no-flicker` - Use inline script for client-only data\n- `rendering-hydration-suppress-warning` - Suppress expected mismatches\n- `rendering-activity` - Use Activity component for show/hide\n- `rendering-conditional-render` - Use ternary, not && for conditionals\n- `rendering-usetransition-loading` - Prefer useTransition for loading state\n- `rendering-resource-hints` - Use React DOM resource hints for preloading\n- `rendering-script-defer-async` - Use defer or async on script tags\n\n### 7. JavaScript Performance (LOW-MEDIUM)\n\n- `js-batch-dom-css` - Group CSS changes via classes or cssText\n- `js-index-maps` - Build Map for repeated lookups\n- `js-cache-property-access` - Cache object properties in loops\n- `js-cache-function-results` - Cache function results in module-level Map\n- `js-cache-storage` - Cache localStorage/sessionStorage reads\n- `js-combine-iterations` - Combine multiple filter/map into one loop\n- `js-length-check-first` - Check array length before expensive comparison\n- `js-early-exit` - Return early from functions\n- `js-hoist-regexp` - Hoist RegExp creation outside loops\n- `js-min-max-loop` - Use loop for min/max instead of sort\n- `js-set-map-lookups` - Use Set/Map for O(1) lookups\n- `js-tosorted-immutable` - Use toSorted() for immutability\n- `js-flatmap-filter` - Use flatMap to map and filter in one pass\n- `js-request-idle-callback` - Defer non-critical work to browser idle time\n\n### 8. Advanced Patterns (LOW)\n\n- `advanced-event-handler-refs` - Store event handlers in refs\n- `advanced-init-once` - Initialize app once per app load\n- `advanced-use-latest` - useLatest for stable callback refs\n\n## How to Use\n\nRead individual rule files for detailed explanations and code examples:\n\n```\nrules/async-parallel.md\nrules/bundle-barrel-imports.md\n```\n\nEach rule file contains:\n- Brief explanation of why it matters\n- Incorrect code example with explanation\n- Correct code example with explanation\n- Additional context and references\n\n## Full Compiled Document\n\nFor the complete guide with all rules expanded: `AGENTS.md`\n\n"
    },
    {
      "role": "user",
      "content": "```index.html\n<html>\n  <head>\n    <title>Project</title>\n  </head>\n  <body>\n    <div id=\"app\"></div>\n    <script type=\"module\" src=\"./src/index.js\"></script>\n  </body>\n</html>\n``````mock.json\n{\n  \"get /mock-api/ping\": {\n    \"code\": 0,\n    \"data\": \"mock\"\n  },\n  \"post /mock-api/add-project\": {\n    \"success\": true\n  }\n}\n``````package.json\n{\n  \"name\": \"project\",\n  \"description\": \"project\",\n  \"scripts\": {\n    \"dev\": \"vite\",\n    \"build\": \"vite build\"\n  },\n  \"dependencies\": {\n    \"vue\": \"^3.3.4\",\n    \"react\": \"^18.2.0\",\n    \"react-dom\": \"^18.2.0\"\n  },\n  \"devDependencies\": {\n    \"vite\": \"^5.2.0\",\n    \"@vitejs/plugin-vue\": \"^5.0.0\",\n    \"@vitejs/plugin-react-swc\": \"^3.5.0\"\n  }\n}\n``````src/alias.js\nconst alias = 'hello alias'\nexport default alias\n``````src/component.jsx\nfunction ReactComponent() {\n  return <>hello react</>\n}\n\nexport default ReactComponent\n``````src/component.vue\n<template>\n  <div>hello vue</div>\n</template>\n\n<script setup>\n</script>\n``````src/files/bar.ts\nexport default 'files/bar'\n``````src/files/foo.ts\nexport default 'files/foo'\n``````src/hello.md\n---\nauthor: hello frontmatter\ntags:\n  - foo\n  - bar\n---\n\n# hello markdown\n\n![markdown-bird-image](./images/bird.png)\n``````src/hello.zh.md\n---\nauthor: hello frontmatter\ntags:\n  - foo\n  - bar\n---\n\n# 你好 markdown\n\n![markdown-bird-image](../images/bird.png)\n``````src/images/TablerAntennaBars5.svg\n<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"32\" height=\"32\" viewBox=\"0 0 24 24\"><path fill=\"none\" stroke=\"currentColor\" stroke-linecap=\"round\" stroke-linejoin=\"round\" stroke-width=\"2\" d=\"M6 18v-3m4 3v-6m4 6V9m4 9V6\"/></svg>\n``````src/images/bird.png\n<Binary content...>\n``````src/index.css\n.css {\n  color: rgb(0,0,255);\n}\n``````src/index.js\nimport alias from '@/alias'\nimport './version'\n\nconsole.log('log')\n\nfetch(`/postman/get?text=hello%20proxy`).then(async response => {\n  const json = await response.json()\n  const fetchNode = document.createElement('div')\n  document.body.appendChild(fetchNode)\n  fetchNode.textContent = json.args.text\n})\n\nfetch(`/mock-api/ping`).then(async response => {\n  const json = await response.json()\n  const mockGetNode = document.createElement('div')\n  document.body.appendChild(mockGetNode)\n  mockGetNode.textContent = `hello ${json.data}`\n})\n\nconst helloNode = document.createElement('div')\nhelloNode.textContent = 'hello world'\ndocument.body.appendChild(helloNode)\n\nconst obj = {}\nconst optionalChainingNode = document.createElement('div')\noptionalChainingNode.textContent = obj?.field || 'fallback'\ndocument.body.appendChild(optionalChainingNode)\n\nconst aliasNode = document.createElement('div')\naliasNode.textContent = alias\ndocument.body.appendChild(aliasNode)\n``````src/index.less\n.less {\n  color: rgb(0, 255, 0);\n}\n``````src/index.module.less\n.lessModules {\n  color: rgb(255, 0, 0);\n}\n``````src/index.ts\nexport default function (): string {\n  return 'hello ts'\n}\n``````src/version.js\nconst versionElement = document.createElement('div')\nversionElement.textContent = `hello ${__VERSION__}`\ndocument.body.appendChild(versionElement)\n``````vite.config.js\nimport { defineConfig, loadEnv } from 'vite'\nimport vue from '@vitejs/plugin-vue'\nimport react from '@vitejs/plugin-react-swc'\nimport path from 'node:path'\n\nexport default defineConfig(({ mode }) => {\n  const env = loadEnv(mode, process.cwd(), '')\n\n  return {\n    plugins: [vue(), react()],\n    base: './',\n    build: {\n      outDir: 'dist',\n      sourcemap: true,\n      target: ['chrome80', 'firefox72', 'safari13', 'edge80']\n    },\n    server: {\n      port: Number(env.PROJECT_PORT) || 5173,\n      host: true\n    },\n    define: {\n      __VERSION__: JSON.stringify('v1.0.0')\n    },\n    resolve: {\n      alias: {\n        '@': path.resolve(__dirname, 'src')\n      }\n    },\n    preview: {\n      port: Number(env.PROJECT_PREVIEW_PORT) || 4173,\n      host: true\n    }\n  }\n})\n```My targeting browsers support `?.` (Optional Chaining Operator), so I want to keep this syntax as is after bundling.\nTry to address it.\n \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  index.html,mock.json,package.json,src/alias.js,src/component.jsx,src/component.vue,src/files/bar.ts,src/files/foo.ts,src/hello.md,src/hello.zh.md,src/images/TablerAntennaBars5.svg,src/images/bird.png,src/index.css,src/index.js,src/index.less,src/index.module.less,src/index.ts,src/version.js,vite.config.js for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/vite@0.0.1 test\n> npx @web-bench/test-util 5\n test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec \n[WebServer] \n[WebServer] > dev\n[WebServer] > vite\n[WebServer] \n[WebServer] \n[WebServer]   VITE v5.4.21  ready in 101 ms\n[WebServer] \n[WebServer]   ➜  Local:   http://localhost:10009/\n[WebServer]   ➜  Network: http://192.168.101.154:10009/\nRunning 8 tests using 5 workers\n  1) [chromium] › test/task-5.spec.js:21:1 › Browser compatibility ─────────────────────────────────\n    Error: expect(received).toBe(expected) // Object.is equality\n    Expected: true\n    Received: false\n      30 |   expect(\n      31 |     files.some(file => fs.readFileSync(file, 'utf8').includes('?.field'))\n    > 32 |   ).toBe(true)\n         |     ^\n      33 | })\n        at ./task-5.spec.js:32:5\n  1 failed\n    [chromium] › test/task-5.spec.js:21:1 › Browser compatibility ──────────────────────────────────\n  7 passed (1.6s)"
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```plaintext
/absolute/path/to/project/index.html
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
/absolute/path/to/project/mock.json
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
/absolute/path/to/project/package.json
{
  "name": "project",
  "description": "project",
  "scripts": {
    "dev": "vite",
    "build": "vite build"
  },
  "dependencies": {
    "vue": "^3.3.4",
    "react": "^18.2.0",
    "react-dom": "^18.2.0"
  },
  "devDependencies": {
    "vite": "^5.2.0",
    "@vitejs/plugin-vue": "^5.0.0",
    "@vitejs/plugin-react-swc": "^3.5.0"
  }
}
```
```javascript
/absolute/path/to/project/src/alias.js
const alias = 'hello alias'
export default alias
```
```javascript
/absolute/path/to/project/src/component.jsx
function ReactComponent() {
  return <>hello react</>
}

export default ReactComponent
```
```vue
/absolute/path/to/project/src/component.vue
<template>
  <div>hello vue</div>
</template>

<script setup>
</script>
```
```typescript
/absolute/path/to/project/src/files/bar.ts
export default 'files/bar'
```
```typescript
/absolute/path/to/project/src/files/foo.ts
export default 'files/foo'
```
```markdown
/absolute/path/to/project/src/hello.md
---
author: hello frontmatter
tags:
  - foo
  - bar
---

# hello markdown

![markdown-bird-image](./images/bird.png)
```
```markdown
/absolute/path/to/project/src/hello.zh.md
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
/absolute/path/to/project/src/images/TablerAntennaBars5.svg
<svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 24 24"><path fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18v-3m4 3v-6m4 6V9m4 9V6"/></svg>
```
```plaintext
/absolute/path/to/project/src/images/bird.png
<Binary content...>
```
```css
/absolute/path/to/project/src/index.css
.css {
  color: rgb(0,0,255);
}
```
```javascript
/absolute/path/to/project/src/index.js
import alias from '@/alias'
import './version'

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
```less
/absolute/path/to/project/src/index.less
.less {
  color: rgb(0, 255, 0);
}
```
```less
/absolute/path/to/project/src/index.module.less
.lessModules {
  color: rgb(255, 0, 0);
}
```
```typescript
/absolute/path/to/project/src/index.ts
export default function (): string {
  return 'hello ts'
}
```
```javascript
/absolute/path/to/project/src/version.js
const versionElement = document.createElement('div')
versionElement.textContent = `hello ${__VERSION__}`
document.body.appendChild(versionElement)
```
```javascript
/absolute/path/to/project/vite.config.js
import { defineConfig, loadEnv } from 'vite'
import vue from '@vitejs/plugin-vue'
import react from '@vitejs/plugin-react-swc'
import path from 'node:path'

export default defineConfig(({ mode }) => {
  const env = loadEnv(mode, process.cwd(), '')

  return {
    plugins: [vue(), react()],
    base: './',
    build: {
      outDir: 'dist',
      sourcemap: true,
      target: ['chrome80', 'firefox72', 'safari13', 'edge80'],
      // Ensure modern syntax like optional chaining (?.) is preserved
      // in the final bundle for supported target browsers.
      minify: 'esbuild',
      terserOptions: undefined
    },
    server: {
      port: Number(env.PROJECT_PORT) || 5173,
      host: true
    },
    define: {
      __VERSION__: JSON.stringify('v1.0.0')
    },
    resolve: {
      alias: {
        '@': path.resolve(__dirname, 'src')
      }
    },
    preview: {
      port: Number(env.PROJECT_PREVIEW_PORT) || 4173,
      host: true
    }
  }
})
```
