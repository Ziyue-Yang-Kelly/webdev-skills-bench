# task-1 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints\n\n### MUST DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n### MUST NOT DO\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Key Patterns with Examples\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n## Output Templates\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```common/System.scss\n@use './config';\n\n.system {\n\n}\n\n``````common/config.scss\n$color: white;\n$bgColor: black;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vw;\n  overflow: hidden;\n}\n\n\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Solar</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n\n``````index.js\ndocument.addEventListener('DOMContentLoaded', () => {\n})\n\n``````index.scss\n@use './common/config';\n@use './common/System';\n\n```Add svg element (class `system`, viewBox is (0 0 160 160)) in `.root`. `.system` fill the whole space of `.root`. Add defs element (id `systemDefs`) and g element (id `systemRoot`) in `.system`. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```scss
common/System.scss
@use './config';

.system {
  width: 100%;
  height: 100%;
}

```
```html
index.html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Web-Bench SVG-Solar</title>
    <link rel="stylesheet" href="index.scss" />
  </head>
  <body>
    <div class="root">
      <svg class="system" viewBox="0 0 160 160">
        <defs id="systemDefs"></defs>
        <g id="systemRoot"></g>
      </svg>
    </div>

    <script type="module" src="index.js"></script>
  </body>
</html>

```
# task-2 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints\n\n### MUST DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n### MUST NOT DO\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Key Patterns with Examples\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n## Output Templates\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```assets/bg.png\n<Binary content...>\n``````assets/data.json\n{\n  \"type\": \"star\",\n  \"name\": \"sun\",\n  \"color\": \"#ffff00\",\n  \"r\": 8,\n  \"bodies\": [\n    {\n      \"type\": \"planet\",\n      \"name\": \"mercury\",\n      \"r\": 0.4,\n      \"rx\": 13,\n      \"ry\": 9,\n      \"dur\": 15,\n      \"color\": \"#908B8C\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"venus\",\n      \"r\": 0.9,\n      \"rx\": 17,\n      \"ry\": 17,\n      \"dur\": 36,\n      \"color\": \"#E9E7DF\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"earth\",\n      \"r\": 1,\n      \"rx\": 20,\n      \"ry\": 19,\n      \"dur\": 60,\n      \"color\": \"#4C658B\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"moon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"mars\",\n      \"r\": 0.6,\n      \"rx\": 25,\n      \"ry\": 20,\n      \"dur\": 90,\n      \"color\": \"#D29F71\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"phobos\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"deimos\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 40,\n          \"ry\": 39,\n          \"dur\": 14,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"jupiter\",\n      \"r\": 2,\n      \"rx\": 40,\n      \"ry\": 36,\n      \"dur\": 100,\n      \"color\": \"linearGradient: 0% #9A9185, 20% #DCE3E2, 35% #B19584, 50% #B7B6A6, 65% #B19584, 80% #9A9185, 100% #DCE3E2\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"amalthea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 2,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"io\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.4,\n          \"rx\": 15,\n          \"ry\": 15,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"europa\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.2,\n          \"rx\": 24,\n          \"ry\": 22,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ganymede\",\n          \"color\": \"radialGradient: 0% #6B6D60, 50% #B4A777 0.5, 100% #6B6D60\",\n          \"r\": 2,\n          \"rx\": 36,\n          \"ry\": 35,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"callisto\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.9,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"saturn\",\n      \"r\": 1.9,\n      \"rx\": 50,\n      \"ry\": 48,\n      \"dur\": 150,\n      \"color\": \"linearGradient: 0% #6B6D60, 15% #968F6C, 30% #A99E6D, 50% #B4A777, 70% #A99E6D, 85% #968F6C, 100% #6B6D60\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"tethys\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 8,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"dione\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 12,\n          \"ry\": 12,\n          \"dur\": 12,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"rhea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.6,\n          \"rx\": 15,\n          \"ry\": 14,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titan\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 19,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"iapetus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.5,\n          \"rx\": 60,\n          \"ry\": 58,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"uranus\",\n      \"r\": 1.4,\n      \"rx\": 60,\n      \"ry\": 54,\n      \"dur\": 300,\n      \"color\": \"#D0E5E6\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ariel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 21,\n          \"ry\": 20,\n          \"dur\": 10,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"umbriel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 26,\n          \"ry\": 25,\n          \"dur\": 20,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titania\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 48,\n          \"ry\": 47,\n          \"dur\": 40,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"oberon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.8,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"neptune\",\n      \"r\": 1.4,\n      \"rx\": 75,\n      \"ry\": 72,\n      \"dur\": 600,\n      \"color\": \"#A3BDCA\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"proteus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.3,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"triton\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 13,\n          \"ry\": 11,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"nereid\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 60,\n          \"ry\": 14,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    }\n  ]\n}\n\n``````common/System.scss\n@use './config';\n\n.system {\n  width: 100%;\n  height: 100%;\n}\n``````common/config.scss\n$color: white;\n$bgColor: black;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vw;\n  overflow: hidden;\n}\n\n\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Solar</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <svg class=\"system\" viewBox=\"0 0 160 160\">\n        <defs id=\"systemDefs\"></defs>\n        <g id=\"systemRoot\"></g>\n      </svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\ndocument.addEventListener('DOMContentLoaded', () => {\n})\n\n``````index.scss\n@use './common/config';\n@use './common/System';\n\n```Import `assets/data.json` as an object `data`. Add a star (class is `data.name`, circle radius is `data.r`, fill is `data.color`) in systemRoot. Its center is system center. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
index.js
document.addEventListener('DOMContentLoaded', async () => {
  const res = await fetch('./assets/data.json');
  const data = await res.json();

  const systemRoot = document.getElementById('systemRoot');
  if (!systemRoot) return;

  const svgNS = 'http://www.w3.org/2000/svg';

  const star = document.createElementNS(svgNS, 'circle');
  star.setAttribute('class', data.name);
  star.setAttribute('cx', '80');
  star.setAttribute('cy', '80');
  star.setAttribute('r', String(data.r));
  star.setAttribute('fill', data.color);

  systemRoot.appendChild(star);
})
```
# task-3 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints\n\n### MUST DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n### MUST NOT DO\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Key Patterns with Examples\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n## Output Templates\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```assets/bg.png\n<Binary content...>\n``````assets/data.json\n{\n  \"type\": \"star\",\n  \"name\": \"sun\",\n  \"color\": \"#ffff00\",\n  \"r\": 8,\n  \"bodies\": [\n    {\n      \"type\": \"planet\",\n      \"name\": \"mercury\",\n      \"r\": 0.4,\n      \"rx\": 13,\n      \"ry\": 9,\n      \"dur\": 15,\n      \"color\": \"#908B8C\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"venus\",\n      \"r\": 0.9,\n      \"rx\": 17,\n      \"ry\": 17,\n      \"dur\": 36,\n      \"color\": \"#E9E7DF\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"earth\",\n      \"r\": 1,\n      \"rx\": 20,\n      \"ry\": 19,\n      \"dur\": 60,\n      \"color\": \"#4C658B\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"moon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"mars\",\n      \"r\": 0.6,\n      \"rx\": 25,\n      \"ry\": 20,\n      \"dur\": 90,\n      \"color\": \"#D29F71\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"phobos\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"deimos\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 40,\n          \"ry\": 39,\n          \"dur\": 14,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"jupiter\",\n      \"r\": 2,\n      \"rx\": 40,\n      \"ry\": 36,\n      \"dur\": 100,\n      \"color\": \"linearGradient: 0% #9A9185, 20% #DCE3E2, 35% #B19584, 50% #B7B6A6, 65% #B19584, 80% #9A9185, 100% #DCE3E2\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"amalthea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 2,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"io\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.4,\n          \"rx\": 15,\n          \"ry\": 15,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"europa\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.2,\n          \"rx\": 24,\n          \"ry\": 22,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ganymede\",\n          \"color\": \"radialGradient: 0% #6B6D60, 50% #B4A777 0.5, 100% #6B6D60\",\n          \"r\": 2,\n          \"rx\": 36,\n          \"ry\": 35,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"callisto\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.9,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"saturn\",\n      \"r\": 1.9,\n      \"rx\": 50,\n      \"ry\": 48,\n      \"dur\": 150,\n      \"color\": \"linearGradient: 0% #6B6D60, 15% #968F6C, 30% #A99E6D, 50% #B4A777, 70% #A99E6D, 85% #968F6C, 100% #6B6D60\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"tethys\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 8,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"dione\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 12,\n          \"ry\": 12,\n          \"dur\": 12,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"rhea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.6,\n          \"rx\": 15,\n          \"ry\": 14,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titan\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 19,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"iapetus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.5,\n          \"rx\": 60,\n          \"ry\": 58,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"uranus\",\n      \"r\": 1.4,\n      \"rx\": 60,\n      \"ry\": 54,\n      \"dur\": 300,\n      \"color\": \"#D0E5E6\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ariel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 21,\n          \"ry\": 20,\n          \"dur\": 10,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"umbriel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 26,\n          \"ry\": 25,\n          \"dur\": 20,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titania\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 48,\n          \"ry\": 47,\n          \"dur\": 40,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"oberon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.8,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"neptune\",\n      \"r\": 1.4,\n      \"rx\": 75,\n      \"ry\": 72,\n      \"dur\": 600,\n      \"color\": \"#A3BDCA\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"proteus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.3,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"triton\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 13,\n          \"ry\": 11,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"nereid\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 60,\n          \"ry\": 14,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    }\n  ]\n}\n\n``````common/System.scss\n@use './config';\n\n.system {\n  width: 100%;\n  height: 100%;\n}\n``````common/config.scss\n$color: white;\n$bgColor: black;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vw;\n  overflow: hidden;\n}\n\n\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Solar</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <svg class=\"system\" viewBox=\"0 0 160 160\">\n        <defs id=\"systemDefs\"></defs>\n        <g id=\"systemRoot\"></g>\n      </svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const res = await fetch('./assets/data.json');\n  const data = await res.json();\n\n  const systemRoot = document.getElementById('systemRoot');\n  if (!systemRoot) return;\n\n  const svgNS = 'http://www.w3.org/2000/svg';\n\n  const star = document.createElementNS(svgNS, 'circle');\n  star.setAttribute('class', data.name);\n  star.setAttribute('cx', '80');\n  star.setAttribute('cy', '80');\n  star.setAttribute('r', String(data.r));\n  star.setAttribute('fill', data.color);\n\n  systemRoot.appendChild(star);\n})\n``````index.scss\n@use './common/config';\n@use './common/System';\n\n```Import `assets/data.json` as an object `data` whose `bodies` attribute contains all the planets data. Mark each bodies item as body. Add planet elliptical orbits (svg path, id `orbit_{body.name}`, class `orbit`, no fill, line color is white, line width is 0.1) to systemRoot. Each orbit's center is system center, rx is `body.rx`, ry is `body.ry`. Each orbit path's start point is the right point of the ellipse. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
index.js
import data from './assets/data.json' assert { type: 'json' };

document.addEventListener('DOMContentLoaded', async () => {
  const systemRoot = document.getElementById('systemRoot');
  if (!systemRoot) return;

  const svgNS = 'http://www.w3.org/2000/svg';

  const star = document.createElementNS(svgNS, 'circle');
  star.setAttribute('class', data.name);
  star.setAttribute('cx', '80');
  star.setAttribute('cy', '80');
  star.setAttribute('r', String(data.r));
  star.setAttribute('fill', data.color);

  systemRoot.appendChild(star);

  data.bodies.forEach((body) => {
    const orbit = document.createElementNS(svgNS, 'path');
    orbit.setAttribute('id', `orbit_${body.name}`);
    orbit.setAttribute('class', 'orbit');

    const rx = body.rx;
    const ry = body.ry;
    const cx = 80;
    const cy = 80;

    const d = [
      `M ${cx + rx} ${cy}`,
      `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,
      `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,
    ].join(' ');

    orbit.setAttribute('d', d);
    orbit.setAttribute('fill', 'none');
    orbit.setAttribute('stroke', 'white');
    orbit.setAttribute('stroke-width', '0.1');

    systemRoot.appendChild(orbit);
  });
})
```
# task-4 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints\n\n### MUST DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n### MUST NOT DO\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Key Patterns with Examples\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n## Output Templates\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```assets/bg.png\n<Binary content...>\n``````assets/data.json\n{\n  \"type\": \"star\",\n  \"name\": \"sun\",\n  \"color\": \"#ffff00\",\n  \"r\": 8,\n  \"bodies\": [\n    {\n      \"type\": \"planet\",\n      \"name\": \"mercury\",\n      \"r\": 0.4,\n      \"rx\": 13,\n      \"ry\": 9,\n      \"dur\": 15,\n      \"color\": \"#908B8C\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"venus\",\n      \"r\": 0.9,\n      \"rx\": 17,\n      \"ry\": 17,\n      \"dur\": 36,\n      \"color\": \"#E9E7DF\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"earth\",\n      \"r\": 1,\n      \"rx\": 20,\n      \"ry\": 19,\n      \"dur\": 60,\n      \"color\": \"#4C658B\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"moon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"mars\",\n      \"r\": 0.6,\n      \"rx\": 25,\n      \"ry\": 20,\n      \"dur\": 90,\n      \"color\": \"#D29F71\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"phobos\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"deimos\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 40,\n          \"ry\": 39,\n          \"dur\": 14,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"jupiter\",\n      \"r\": 2,\n      \"rx\": 40,\n      \"ry\": 36,\n      \"dur\": 100,\n      \"color\": \"linearGradient: 0% #9A9185, 20% #DCE3E2, 35% #B19584, 50% #B7B6A6, 65% #B19584, 80% #9A9185, 100% #DCE3E2\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"amalthea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 2,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"io\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.4,\n          \"rx\": 15,\n          \"ry\": 15,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"europa\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.2,\n          \"rx\": 24,\n          \"ry\": 22,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ganymede\",\n          \"color\": \"radialGradient: 0% #6B6D60, 50% #B4A777 0.5, 100% #6B6D60\",\n          \"r\": 2,\n          \"rx\": 36,\n          \"ry\": 35,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"callisto\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.9,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"saturn\",\n      \"r\": 1.9,\n      \"rx\": 50,\n      \"ry\": 48,\n      \"dur\": 150,\n      \"color\": \"linearGradient: 0% #6B6D60, 15% #968F6C, 30% #A99E6D, 50% #B4A777, 70% #A99E6D, 85% #968F6C, 100% #6B6D60\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"tethys\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 8,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"dione\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 12,\n          \"ry\": 12,\n          \"dur\": 12,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"rhea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.6,\n          \"rx\": 15,\n          \"ry\": 14,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titan\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 19,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"iapetus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.5,\n          \"rx\": 60,\n          \"ry\": 58,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"uranus\",\n      \"r\": 1.4,\n      \"rx\": 60,\n      \"ry\": 54,\n      \"dur\": 300,\n      \"color\": \"#D0E5E6\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ariel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 21,\n          \"ry\": 20,\n          \"dur\": 10,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"umbriel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 26,\n          \"ry\": 25,\n          \"dur\": 20,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titania\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 48,\n          \"ry\": 47,\n          \"dur\": 40,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"oberon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.8,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"neptune\",\n      \"r\": 1.4,\n      \"rx\": 75,\n      \"ry\": 72,\n      \"dur\": 600,\n      \"color\": \"#A3BDCA\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"proteus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.3,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"triton\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 13,\n          \"ry\": 11,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"nereid\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 60,\n          \"ry\": 14,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    }\n  ]\n}\n\n``````common/System.scss\n@use './config';\n\n.system {\n  width: 100%;\n  height: 100%;\n}\n``````common/config.scss\n$color: white;\n$bgColor: black;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vw;\n  overflow: hidden;\n}\n\n\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Solar</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <svg class=\"system\" viewBox=\"0 0 160 160\">\n        <defs id=\"systemDefs\"></defs>\n        <g id=\"systemRoot\"></g>\n      </svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport data from './assets/data.json' assert { type: 'json' };\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const systemRoot = document.getElementById('systemRoot');\n  if (!systemRoot) return;\n\n  const svgNS = 'http://www.w3.org/2000/svg';\n\n  const star = document.createElementNS(svgNS, 'circle');\n  star.setAttribute('class', data.name);\n  star.setAttribute('cx', '80');\n  star.setAttribute('cy', '80');\n  star.setAttribute('r', String(data.r));\n  star.setAttribute('fill', data.color);\n\n  systemRoot.appendChild(star);\n\n  data.bodies.forEach((body) => {\n    const orbit = document.createElementNS(svgNS, 'path');\n    orbit.setAttribute('id', `orbit_${body.name}`);\n    orbit.setAttribute('class', 'orbit');\n\n    const rx = body.rx;\n    const ry = body.ry;\n    const cx = 80;\n    const cy = 80;\n\n    const d = [\n      `M ${cx + rx} ${cy}`,\n      `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,\n      `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,\n    ].join(' ');\n\n    orbit.setAttribute('d', d);\n    orbit.setAttribute('fill', 'none');\n    orbit.setAttribute('stroke', 'white');\n    orbit.setAttribute('stroke-width', '0.1');\n\n    systemRoot.appendChild(orbit);\n  });\n})\n``````index.scss\n@use './common/config';\n@use './common/System';\n\n```Add planets (svg circle, class `planet {body.name}`, fill is `body.color`, radius is `body.r`) to the right point of each orbit. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
index.js
import data from './assets/data.json' assert { type: 'json' };

document.addEventListener('DOMContentLoaded', async () => {
  const systemRoot = document.getElementById('systemRoot');
  if (!systemRoot) return;

  const svgNS = 'http://www.w3.org/2000/svg';

  const star = document.createElementNS(svgNS, 'circle');
  star.setAttribute('class', data.name);
  star.setAttribute('cx', '80');
  star.setAttribute('cy', '80');
  star.setAttribute('r', String(data.r));
  star.setAttribute('fill', data.color);

  systemRoot.appendChild(star);

  data.bodies.forEach((body) => {
    const orbit = document.createElementNS(svgNS, 'path');
    orbit.setAttribute('id', `orbit_${body.name}`);
    orbit.setAttribute('class', 'orbit');

    const rx = body.rx;
    const ry = body.ry;
    const cx = 80;
    const cy = 80;

    const d = [
      `M ${cx + rx} ${cy}`,
      `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,
      `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,
    ].join(' ');

    orbit.setAttribute('d', d);
    orbit.setAttribute('fill', 'none');
    orbit.setAttribute('stroke', 'white');
    orbit.setAttribute('stroke-width', '0.1');

    systemRoot.appendChild(orbit);

    const planet = document.createElementNS(svgNS, 'circle');
    planet.setAttribute('class', `planet ${body.name}`);
    planet.setAttribute('cx', String(cx + rx));
    planet.setAttribute('cy', String(cy));
    planet.setAttribute('r', String(body.r));
    planet.setAttribute('fill', body.color);

    systemRoot.appendChild(planet);
  });
})
```
# task-5 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints\n\n### MUST DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n### MUST NOT DO\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Key Patterns with Examples\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n## Output Templates\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```assets/bg.png\n<Binary content...>\n``````assets/data.json\n{\n  \"type\": \"star\",\n  \"name\": \"sun\",\n  \"color\": \"#ffff00\",\n  \"r\": 8,\n  \"bodies\": [\n    {\n      \"type\": \"planet\",\n      \"name\": \"mercury\",\n      \"r\": 0.4,\n      \"rx\": 13,\n      \"ry\": 9,\n      \"dur\": 15,\n      \"color\": \"#908B8C\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"venus\",\n      \"r\": 0.9,\n      \"rx\": 17,\n      \"ry\": 17,\n      \"dur\": 36,\n      \"color\": \"#E9E7DF\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"earth\",\n      \"r\": 1,\n      \"rx\": 20,\n      \"ry\": 19,\n      \"dur\": 60,\n      \"color\": \"#4C658B\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"moon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"mars\",\n      \"r\": 0.6,\n      \"rx\": 25,\n      \"ry\": 20,\n      \"dur\": 90,\n      \"color\": \"#D29F71\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"phobos\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"deimos\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 40,\n          \"ry\": 39,\n          \"dur\": 14,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"jupiter\",\n      \"r\": 2,\n      \"rx\": 40,\n      \"ry\": 36,\n      \"dur\": 100,\n      \"color\": \"linearGradient: 0% #9A9185, 20% #DCE3E2, 35% #B19584, 50% #B7B6A6, 65% #B19584, 80% #9A9185, 100% #DCE3E2\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"amalthea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 2,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"io\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.4,\n          \"rx\": 15,\n          \"ry\": 15,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"europa\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.2,\n          \"rx\": 24,\n          \"ry\": 22,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ganymede\",\n          \"color\": \"radialGradient: 0% #6B6D60, 50% #B4A777 0.5, 100% #6B6D60\",\n          \"r\": 2,\n          \"rx\": 36,\n          \"ry\": 35,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"callisto\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.9,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"saturn\",\n      \"r\": 1.9,\n      \"rx\": 50,\n      \"ry\": 48,\n      \"dur\": 150,\n      \"color\": \"linearGradient: 0% #6B6D60, 15% #968F6C, 30% #A99E6D, 50% #B4A777, 70% #A99E6D, 85% #968F6C, 100% #6B6D60\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"tethys\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 8,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"dione\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 12,\n          \"ry\": 12,\n          \"dur\": 12,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"rhea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.6,\n          \"rx\": 15,\n          \"ry\": 14,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titan\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 19,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"iapetus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.5,\n          \"rx\": 60,\n          \"ry\": 58,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"uranus\",\n      \"r\": 1.4,\n      \"rx\": 60,\n      \"ry\": 54,\n      \"dur\": 300,\n      \"color\": \"#D0E5E6\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ariel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 21,\n          \"ry\": 20,\n          \"dur\": 10,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"umbriel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 26,\n          \"ry\": 25,\n          \"dur\": 20,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titania\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 48,\n          \"ry\": 47,\n          \"dur\": 40,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"oberon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.8,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"neptune\",\n      \"r\": 1.4,\n      \"rx\": 75,\n      \"ry\": 72,\n      \"dur\": 600,\n      \"color\": \"#A3BDCA\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"proteus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.3,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"triton\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 13,\n          \"ry\": 11,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"nereid\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 60,\n          \"ry\": 14,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    }\n  ]\n}\n\n``````common/System.scss\n@use './config';\n\n.system {\n  width: 100%;\n  height: 100%;\n}\n``````common/config.scss\n$color: white;\n$bgColor: black;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vw;\n  overflow: hidden;\n}\n\n\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Solar</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <svg class=\"system\" viewBox=\"0 0 160 160\">\n        <defs id=\"systemDefs\"></defs>\n        <g id=\"systemRoot\"></g>\n      </svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport data from './assets/data.json' assert { type: 'json' };\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const systemRoot = document.getElementById('systemRoot');\n  if (!systemRoot) return;\n\n  const svgNS = 'http://www.w3.org/2000/svg';\n\n  const star = document.createElementNS(svgNS, 'circle');\n  star.setAttribute('class', data.name);\n  star.setAttribute('cx', '80');\n  star.setAttribute('cy', '80');\n  star.setAttribute('r', String(data.r));\n  star.setAttribute('fill', data.color);\n\n  systemRoot.appendChild(star);\n\n  data.bodies.forEach((body) => {\n    const orbit = document.createElementNS(svgNS, 'path');\n    orbit.setAttribute('id', `orbit_${body.name}`);\n    orbit.setAttribute('class', 'orbit');\n\n    const rx = body.rx;\n    const ry = body.ry;\n    const cx = 80;\n    const cy = 80;\n\n    const d = [\n      `M ${cx + rx} ${cy}`,\n      `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,\n      `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,\n    ].join(' ');\n\n    orbit.setAttribute('d', d);\n    orbit.setAttribute('fill', 'none');\n    orbit.setAttribute('stroke', 'white');\n    orbit.setAttribute('stroke-width', '0.1');\n\n    systemRoot.appendChild(orbit);\n\n    const planet = document.createElementNS(svgNS, 'circle');\n    planet.setAttribute('class', `planet ${body.name}`);\n    planet.setAttribute('cx', String(cx + rx));\n    planet.setAttribute('cy', String(cy));\n    planet.setAttribute('r', String(body.r));\n    planet.setAttribute('fill', body.color);\n\n    systemRoot.appendChild(planet);\n  });\n})\n``````index.scss\n@use './common/config';\n@use './common/System';\n\n```Define gradient color format:`(linearGradient|radialGradient): offset stop-color stop-opacity[, offset stop-color stop-opacity]...`, `stop-opacity` is optional, default value is 1. When data color is gradient, append systemDefs with a gradient element whose color direction is downward linearGradient or default radialGradient, and children elements attributes come from parsed color values. Replace the fill of star or planet with `url(#gradient-{name})`. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
index.js
import data from './assets/data.json' assert { type: 'json' };

const parseGradient = (color) => {
  const gradientRegex = /^(linearGradient|radialGradient):\s*(.*)$/i;
  const match = color.match(gradientRegex);
  if (!match) return null;

  const [, type, stopsPart] = match;
  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);

  const parsedStops = stops.map((stop) => {
    const parts = stop.split(/\s+/).filter(Boolean);
    const [offset, stopColor, stopOpacity] = parts;
    return {
      offset,
      'stop-color': stopColor,
      'stop-opacity': stopOpacity ?? '1',
    };
  });

  return {
    type,
    stops: parsedStops,
  };
};

const createGradient = (svgNS, defs, name, color) => {
  const parsed = parseGradient(color);
  if (!parsed) return null;

  const gradientId = `gradient-${name}`;
  let gradientEl;

  if (parsed.type === 'linearGradient') {
    gradientEl = document.createElementNS(svgNS, 'linearGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('x1', '0%');
    gradientEl.setAttribute('y1', '0%');
    gradientEl.setAttribute('x2', '0%');
    gradientEl.setAttribute('y2', '100%');
  } else {
    gradientEl = document.createElementNS(svgNS, 'radialGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('cx', '50%');
    gradientEl.setAttribute('cy', '50%');
    gradientEl.setAttribute('r', '50%');
  }

  parsed.stops.forEach((stopDef) => {
    const stopEl = document.createElementNS(svgNS, 'stop');
    Object.entries(stopDef).forEach(([key, value]) => {
      stopEl.setAttribute(key, value);
    });
    gradientEl.appendChild(stopEl);
  });

  defs.appendChild(gradientEl);
  return `url(#${gradientId})`;
};

document.addEventListener('DOMContentLoaded', async () => {
  const systemRoot = document.getElementById('systemRoot');
  const systemDefs = document.getElementById('systemDefs');
  if (!systemRoot || !systemDefs) return;

  const svgNS = 'http://www.w3.org/2000/svg';

  const star = document.createElementNS(svgNS, 'circle');
  star.setAttribute('class', data.name);
  star.setAttribute('cx', '80');
  star.setAttribute('cy', '80');
  star.setAttribute('r', String(data.r));

  const starFill =
    typeof data.color === 'string' && data.color.startsWith('linearGradient')
      ? createGradient(svgNS, systemDefs, data.name, data.color)
      : typeof data.color === 'string' && data.color.startsWith('radialGradient')
      ? createGradient(svgNS, systemDefs, data.name, data.color)
      : data.color;

  star.setAttribute('fill', starFill ?? data.color);

  systemRoot.appendChild(star);

  data.bodies.forEach((body) => {
    const orbit = document.createElementNS(svgNS, 'path');
    orbit.setAttribute('id', `orbit_${body.name}`);
    orbit.setAttribute('class', 'orbit');

    const rx = body.rx;
    const ry = body.ry;
    const cx = 80;
    const cy = 80;

    const d = [
      `M ${cx + rx} ${cy}`,
      `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,
      `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,
    ].join(' ');

    orbit.setAttribute('d', d);
    orbit.setAttribute('fill', 'none');
    orbit.setAttribute('stroke', 'white');
    orbit.setAttribute('stroke-width', '0.1');

    systemRoot.appendChild(orbit);

    const planet = document.createElementNS(svgNS, 'circle');
    planet.setAttribute('class', `planet ${body.name}`);
    planet.setAttribute('cx', String(cx + rx));
    planet.setAttribute('cy', String(cy));
    planet.setAttribute('r', String(body.r));

    const planetFill =
      typeof body.color === 'string' && body.color.startsWith('linearGradient')
        ? createGradient(svgNS, systemDefs, body.name, body.color)
        : typeof body.color === 'string' && body.color.startsWith('radialGradient')
        ? createGradient(svgNS, systemDefs, body.name, body.color)
        : body.color;

    planet.setAttribute('fill', planetFill ?? body.color);

    systemRoot.appendChild(planet);
  });
})
```
# task-6 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints\n\n### MUST DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n### MUST NOT DO\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Key Patterns with Examples\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n## Output Templates\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```assets/bg.png\n<Binary content...>\n``````assets/data.json\n{\n  \"type\": \"star\",\n  \"name\": \"sun\",\n  \"color\": \"#ffff00\",\n  \"r\": 8,\n  \"bodies\": [\n    {\n      \"type\": \"planet\",\n      \"name\": \"mercury\",\n      \"r\": 0.4,\n      \"rx\": 13,\n      \"ry\": 9,\n      \"dur\": 15,\n      \"color\": \"#908B8C\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"venus\",\n      \"r\": 0.9,\n      \"rx\": 17,\n      \"ry\": 17,\n      \"dur\": 36,\n      \"color\": \"#E9E7DF\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"earth\",\n      \"r\": 1,\n      \"rx\": 20,\n      \"ry\": 19,\n      \"dur\": 60,\n      \"color\": \"#4C658B\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"moon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"mars\",\n      \"r\": 0.6,\n      \"rx\": 25,\n      \"ry\": 20,\n      \"dur\": 90,\n      \"color\": \"#D29F71\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"phobos\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"deimos\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 40,\n          \"ry\": 39,\n          \"dur\": 14,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"jupiter\",\n      \"r\": 2,\n      \"rx\": 40,\n      \"ry\": 36,\n      \"dur\": 100,\n      \"color\": \"linearGradient: 0% #9A9185, 20% #DCE3E2, 35% #B19584, 50% #B7B6A6, 65% #B19584, 80% #9A9185, 100% #DCE3E2\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"amalthea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 2,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"io\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.4,\n          \"rx\": 15,\n          \"ry\": 15,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"europa\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.2,\n          \"rx\": 24,\n          \"ry\": 22,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ganymede\",\n          \"color\": \"radialGradient: 0% #6B6D60, 50% #B4A777 0.5, 100% #6B6D60\",\n          \"r\": 2,\n          \"rx\": 36,\n          \"ry\": 35,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"callisto\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.9,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"saturn\",\n      \"r\": 1.9,\n      \"rx\": 50,\n      \"ry\": 48,\n      \"dur\": 150,\n      \"color\": \"linearGradient: 0% #6B6D60, 15% #968F6C, 30% #A99E6D, 50% #B4A777, 70% #A99E6D, 85% #968F6C, 100% #6B6D60\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"tethys\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 8,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"dione\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 12,\n          \"ry\": 12,\n          \"dur\": 12,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"rhea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.6,\n          \"rx\": 15,\n          \"ry\": 14,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titan\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 19,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"iapetus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.5,\n          \"rx\": 60,\n          \"ry\": 58,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"uranus\",\n      \"r\": 1.4,\n      \"rx\": 60,\n      \"ry\": 54,\n      \"dur\": 300,\n      \"color\": \"#D0E5E6\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ariel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 21,\n          \"ry\": 20,\n          \"dur\": 10,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"umbriel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 26,\n          \"ry\": 25,\n          \"dur\": 20,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titania\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 48,\n          \"ry\": 47,\n          \"dur\": 40,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"oberon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.8,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"neptune\",\n      \"r\": 1.4,\n      \"rx\": 75,\n      \"ry\": 72,\n      \"dur\": 600,\n      \"color\": \"#A3BDCA\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"proteus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.3,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"triton\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 13,\n          \"ry\": 11,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"nereid\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 60,\n          \"ry\": 14,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    }\n  ]\n}\n\n``````common/System.scss\n@use './config';\n\n.system {\n  width: 100%;\n  height: 100%;\n}\n``````common/config.scss\n$color: white;\n$bgColor: black;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vw;\n  overflow: hidden;\n}\n\n\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Solar</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <svg class=\"system\" viewBox=\"0 0 160 160\">\n        <defs id=\"systemDefs\"></defs>\n        <g id=\"systemRoot\"></g>\n      </svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport data from './assets/data.json' assert { type: 'json' };\n\nconst parseGradient = (color) => {\n  const gradientRegex = /^(linearGradient|radialGradient):\\s*(.*)$/i;\n  const match = color.match(gradientRegex);\n  if (!match) return null;\n\n  const [, type, stopsPart] = match;\n  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);\n\n  const parsedStops = stops.map((stop) => {\n    const parts = stop.split(/\\s+/).filter(Boolean);\n    const [offset, stopColor, stopOpacity] = parts;\n    return {\n      offset,\n      'stop-color': stopColor,\n      'stop-opacity': stopOpacity ?? '1',\n    };\n  });\n\n  return {\n    type,\n    stops: parsedStops,\n  };\n};\n\nconst createGradient = (svgNS, defs, name, color) => {\n  const parsed = parseGradient(color);\n  if (!parsed) return null;\n\n  const gradientId = `gradient-${name}`;\n  let gradientEl;\n\n  if (parsed.type === 'linearGradient') {\n    gradientEl = document.createElementNS(svgNS, 'linearGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('x1', '0%');\n    gradientEl.setAttribute('y1', '0%');\n    gradientEl.setAttribute('x2', '0%');\n    gradientEl.setAttribute('y2', '100%');\n  } else {\n    gradientEl = document.createElementNS(svgNS, 'radialGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('cx', '50%');\n    gradientEl.setAttribute('cy', '50%');\n    gradientEl.setAttribute('r', '50%');\n  }\n\n  parsed.stops.forEach((stopDef) => {\n    const stopEl = document.createElementNS(svgNS, 'stop');\n    Object.entries(stopDef).forEach(([key, value]) => {\n      stopEl.setAttribute(key, value);\n    });\n    gradientEl.appendChild(stopEl);\n  });\n\n  defs.appendChild(gradientEl);\n  return `url(#${gradientId})`;\n};\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const systemRoot = document.getElementById('systemRoot');\n  const systemDefs = document.getElementById('systemDefs');\n  if (!systemRoot || !systemDefs) return;\n\n  const svgNS = 'http://www.w3.org/2000/svg';\n\n  const star = document.createElementNS(svgNS, 'circle');\n  star.setAttribute('class', data.name);\n  star.setAttribute('cx', '80');\n  star.setAttribute('cy', '80');\n  star.setAttribute('r', String(data.r));\n\n  const starFill =\n    typeof data.color === 'string' && data.color.startsWith('linearGradient')\n      ? createGradient(svgNS, systemDefs, data.name, data.color)\n      : typeof data.color === 'string' && data.color.startsWith('radialGradient')\n      ? createGradient(svgNS, systemDefs, data.name, data.color)\n      : data.color;\n\n  star.setAttribute('fill', starFill ?? data.color);\n\n  systemRoot.appendChild(star);\n\n  data.bodies.forEach((body) => {\n    const orbit = document.createElementNS(svgNS, 'path');\n    orbit.setAttribute('id', `orbit_${body.name}`);\n    orbit.setAttribute('class', 'orbit');\n\n    const rx = body.rx;\n    const ry = body.ry;\n    const cx = 80;\n    const cy = 80;\n\n    const d = [\n      `M ${cx + rx} ${cy}`,\n      `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,\n      `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,\n    ].join(' ');\n\n    orbit.setAttribute('d', d);\n    orbit.setAttribute('fill', 'none');\n    orbit.setAttribute('stroke', 'white');\n    orbit.setAttribute('stroke-width', '0.1');\n\n    systemRoot.appendChild(orbit);\n\n    const planet = document.createElementNS(svgNS, 'circle');\n    planet.setAttribute('class', `planet ${body.name}`);\n    planet.setAttribute('cx', String(cx + rx));\n    planet.setAttribute('cy', String(cy));\n    planet.setAttribute('r', String(body.r));\n\n    const planetFill =\n      typeof body.color === 'string' && body.color.startsWith('linearGradient')\n        ? createGradient(svgNS, systemDefs, body.name, body.color)\n        : typeof body.color === 'string' && body.color.startsWith('radialGradient')\n        ? createGradient(svgNS, systemDefs, body.name, body.color)\n        : body.color;\n\n    planet.setAttribute('fill', planetFill ?? body.color);\n\n    systemRoot.appendChild(planet);\n  });\n})\n``````index.scss\n@use './common/config';\n@use './common/System';\n\n```Make all planets revolve around the star along the orbit path with an orbital period of `body.dur` seconds. When the mouse hovers over a planet, stop all planets' revolution; otherwise, restore the revolution. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
index.js
import data from './assets/data.json' assert { type: 'json' };

const parseGradient = (color) => {
  const gradientRegex = /^(linearGradient|radialGradient):\s*(.*)$/i;
  const match = color.match(gradientRegex);
  if (!match) return null;

  const [, type, stopsPart] = match;
  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);

  const parsedStops = stops.map((stop) => {
    const parts = stop.split(/\s+/).filter(Boolean);
    const [offset, stopColor, stopOpacity] = parts;
    return {
      offset,
      'stop-color': stopColor,
      'stop-opacity': stopOpacity ?? '1',
    };
  });

  return {
    type,
    stops: parsedStops,
  };
};

const createGradient = (svgNS, defs, name, color) => {
  const parsed = parseGradient(color);
  if (!parsed) return null;

  const gradientId = `gradient-${name}`;
  let gradientEl;

  if (parsed.type === 'linearGradient') {
    gradientEl = document.createElementNS(svgNS, 'linearGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('x1', '0%');
    gradientEl.setAttribute('y1', '0%');
    gradientEl.setAttribute('x2', '0%');
    gradientEl.setAttribute('y2', '100%');
  } else {
    gradientEl = document.createElementNS(svgNS, 'radialGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('cx', '50%');
    gradientEl.setAttribute('cy', '50%');
    gradientEl.setAttribute('r', '50%');
  }

  parsed.stops.forEach((stopDef) => {
    const stopEl = document.createElementNS(svgNS, 'stop');
    Object.entries(stopDef).forEach(([key, value]) => {
      stopEl.setAttribute(key, value);
    });
    gradientEl.appendChild(stopEl);
  });

  defs.appendChild(gradientEl);
  return `url(#${gradientId})`;
};

document.addEventListener('DOMContentLoaded', async () => {
  const systemRoot = document.getElementById('systemRoot');
  const systemDefs = document.getElementById('systemDefs');
  if (!systemRoot || !systemDefs) return;

  const svgNS = 'http://www.w3.org/2000/svg';

  const star = document.createElementNS(svgNS, 'circle');
  star.setAttribute('class', data.name);
  star.setAttribute('cx', '80');
  star.setAttribute('cy', '80');
  star.setAttribute('r', String(data.r));

  const starFill =
    typeof data.color === 'string' && data.color.startsWith('linearGradient')
      ? createGradient(svgNS, systemDefs, data.name, data.color)
      : typeof data.color === 'string' && data.color.startsWith('radialGradient')
      ? createGradient(svgNS, systemDefs, data.name, data.color)
      : data.color;

  star.setAttribute('fill', starFill ?? data.color);

  systemRoot.appendChild(star);

  const animateMotionElements = [];

  data.bodies.forEach((body) => {
    const orbit = document.createElementNS(svgNS, 'path');
    orbit.setAttribute('id', `orbit_${body.name}`);
    orbit.setAttribute('class', 'orbit');

    const rx = body.rx;
    const ry = body.ry;
    const cx = 80;
    const cy = 80;

    const d = [
      `M ${cx + rx} ${cy}`,
      `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,
      `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,
    ].join(' ');

    orbit.setAttribute('d', d);
    orbit.setAttribute('fill', 'none');
    orbit.setAttribute('stroke', 'white');
    orbit.setAttribute('stroke-width', '0.1');

    systemRoot.appendChild(orbit);

    const planet = document.createElementNS(svgNS, 'circle');
    planet.setAttribute('class', `planet ${body.name}`);
    planet.setAttribute('cx', String(cx + rx));
    planet.setAttribute('cy', String(cy));
    planet.setAttribute('r', String(body.r));

    const planetFill =
      typeof body.color === 'string' && body.color.startsWith('linearGradient')
        ? createGradient(svgNS, systemDefs, body.name, body.color)
        : typeof body.color === 'string' && body.color.startsWith('radialGradient')
        ? createGradient(svgNS, systemDefs, body.name, body.color)
        : body.color;

    planet.setAttribute('fill', planetFill ?? body.color);

    const animateMotion = document.createElementNS(svgNS, 'animateMotion');
    animateMotion.setAttribute('dur', `${body.dur}s`);
    animateMotion.setAttribute('repeatCount', 'indefinite');
    animateMotion.setAttribute('rotate', 'auto');
    animateMotion.setAttribute('keyPoints', '0;1');
    animateMotion.setAttribute('keyTimes', '0;1');
    const mpath = document.createElementNS(svgNS, 'mpath');
    mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);
    animateMotion.appendChild(mpath);
    planet.appendChild(animateMotion);

    systemRoot.appendChild(planet);

    animateMotionElements.push(animateMotion);

    planet.addEventListener('mouseenter', () => {
      animateMotionElements.forEach((am) => {
        am.pauseAnimations();
      });
    });

    planet.addEventListener('mouseleave', () => {
      animateMotionElements.forEach((am) => {
        am.unpauseAnimations();
      });
    });
  });
})
```
# task-6 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints\n\n### MUST DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n### MUST NOT DO\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Key Patterns with Examples\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n## Output Templates\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```assets/bg.png\n<Binary content...>\n``````assets/data.json\n{\n  \"type\": \"star\",\n  \"name\": \"sun\",\n  \"color\": \"#ffff00\",\n  \"r\": 8,\n  \"bodies\": [\n    {\n      \"type\": \"planet\",\n      \"name\": \"mercury\",\n      \"r\": 0.4,\n      \"rx\": 13,\n      \"ry\": 9,\n      \"dur\": 15,\n      \"color\": \"#908B8C\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"venus\",\n      \"r\": 0.9,\n      \"rx\": 17,\n      \"ry\": 17,\n      \"dur\": 36,\n      \"color\": \"#E9E7DF\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"earth\",\n      \"r\": 1,\n      \"rx\": 20,\n      \"ry\": 19,\n      \"dur\": 60,\n      \"color\": \"#4C658B\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"moon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"mars\",\n      \"r\": 0.6,\n      \"rx\": 25,\n      \"ry\": 20,\n      \"dur\": 90,\n      \"color\": \"#D29F71\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"phobos\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"deimos\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 40,\n          \"ry\": 39,\n          \"dur\": 14,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"jupiter\",\n      \"r\": 2,\n      \"rx\": 40,\n      \"ry\": 36,\n      \"dur\": 100,\n      \"color\": \"linearGradient: 0% #9A9185, 20% #DCE3E2, 35% #B19584, 50% #B7B6A6, 65% #B19584, 80% #9A9185, 100% #DCE3E2\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"amalthea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 2,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"io\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.4,\n          \"rx\": 15,\n          \"ry\": 15,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"europa\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.2,\n          \"rx\": 24,\n          \"ry\": 22,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ganymede\",\n          \"color\": \"radialGradient: 0% #6B6D60, 50% #B4A777 0.5, 100% #6B6D60\",\n          \"r\": 2,\n          \"rx\": 36,\n          \"ry\": 35,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"callisto\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.9,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"saturn\",\n      \"r\": 1.9,\n      \"rx\": 50,\n      \"ry\": 48,\n      \"dur\": 150,\n      \"color\": \"linearGradient: 0% #6B6D60, 15% #968F6C, 30% #A99E6D, 50% #B4A777, 70% #A99E6D, 85% #968F6C, 100% #6B6D60\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"tethys\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 8,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"dione\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 12,\n          \"ry\": 12,\n          \"dur\": 12,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"rhea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.6,\n          \"rx\": 15,\n          \"ry\": 14,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titan\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 19,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"iapetus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.5,\n          \"rx\": 60,\n          \"ry\": 58,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"uranus\",\n      \"r\": 1.4,\n      \"rx\": 60,\n      \"ry\": 54,\n      \"dur\": 300,\n      \"color\": \"#D0E5E6\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ariel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 21,\n          \"ry\": 20,\n          \"dur\": 10,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"umbriel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 26,\n          \"ry\": 25,\n          \"dur\": 20,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titania\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 48,\n          \"ry\": 47,\n          \"dur\": 40,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"oberon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.8,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"neptune\",\n      \"r\": 1.4,\n      \"rx\": 75,\n      \"ry\": 72,\n      \"dur\": 600,\n      \"color\": \"#A3BDCA\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"proteus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.3,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"triton\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 13,\n          \"ry\": 11,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"nereid\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 60,\n          \"ry\": 14,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    }\n  ]\n}\n\n``````common/System.scss\n@use './config';\n\n.system {\n  width: 100%;\n  height: 100%;\n}\n``````common/config.scss\n$color: white;\n$bgColor: black;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vw;\n  overflow: hidden;\n}\n\n\n\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Solar</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <svg class=\"system\" viewBox=\"0 0 160 160\">\n        <defs id=\"systemDefs\"></defs>\n        <g id=\"systemRoot\"></g>\n      </svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport data from './assets/data.json' assert { type: 'json' };\n\nconst parseGradient = (color) => {\n  const gradientRegex = /^(linearGradient|radialGradient):\\s*(.*)$/i;\n  const match = color.match(gradientRegex);\n  if (!match) return null;\n\n  const [, type, stopsPart] = match;\n  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);\n\n  const parsedStops = stops.map((stop) => {\n    const parts = stop.split(/\\s+/).filter(Boolean);\n    const [offset, stopColor, stopOpacity] = parts;\n    return {\n      offset,\n      'stop-color': stopColor,\n      'stop-opacity': stopOpacity ?? '1',\n    };\n  });\n\n  return {\n    type,\n    stops: parsedStops,\n  };\n};\n\nconst createGradient = (svgNS, defs, name, color) => {\n  const parsed = parseGradient(color);\n  if (!parsed) return null;\n\n  const gradientId = `gradient-${name}`;\n  let gradientEl;\n\n  if (parsed.type === 'linearGradient') {\n    gradientEl = document.createElementNS(svgNS, 'linearGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('x1', '0%');\n    gradientEl.setAttribute('y1', '0%');\n    gradientEl.setAttribute('x2', '0%');\n    gradientEl.setAttribute('y2', '100%');\n  } else {\n    gradientEl = document.createElementNS(svgNS, 'radialGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('cx', '50%');\n    gradientEl.setAttribute('cy', '50%');\n    gradientEl.setAttribute('r', '50%');\n  }\n\n  parsed.stops.forEach((stopDef) => {\n    const stopEl = document.createElementNS(svgNS, 'stop');\n    Object.entries(stopDef).forEach(([key, value]) => {\n      stopEl.setAttribute(key, value);\n    });\n    gradientEl.appendChild(stopEl);\n  });\n\n  defs.appendChild(gradientEl);\n  return `url(#${gradientId})`;\n};\n\ndocument.addEventListener('DOMContentLoaded', async () => {\n  const systemRoot = document.getElementById('systemRoot');\n  const systemDefs = document.getElementById('systemDefs');\n  if (!systemRoot || !systemDefs) return;\n\n  const svgNS = 'http://www.w3.org/2000/svg';\n\n  const star = document.createElementNS(svgNS, 'circle');\n  star.setAttribute('class', data.name);\n  star.setAttribute('cx', '80');\n  star.setAttribute('cy', '80');\n  star.setAttribute('r', String(data.r));\n\n  const starFill =\n    typeof data.color === 'string' && data.color.startsWith('linearGradient')\n      ? createGradient(svgNS, systemDefs, data.name, data.color)\n      : typeof data.color === 'string' && data.color.startsWith('radialGradient')\n      ? createGradient(svgNS, systemDefs, data.name, data.color)\n      : data.color;\n\n  star.setAttribute('fill', starFill ?? data.color);\n\n  systemRoot.appendChild(star);\n\n  const animateMotionElements = [];\n\n  data.bodies.forEach((body) => {\n    const orbit = document.createElementNS(svgNS, 'path');\n    orbit.setAttribute('id', `orbit_${body.name}`);\n    orbit.setAttribute('class', 'orbit');\n\n    const rx = body.rx;\n    const ry = body.ry;\n    const cx = 80;\n    const cy = 80;\n\n    const d = [\n      `M ${cx + rx} ${cy}`,\n      `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,\n      `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,\n    ].join(' ');\n\n    orbit.setAttribute('d', d);\n    orbit.setAttribute('fill', 'none');\n    orbit.setAttribute('stroke', 'white');\n    orbit.setAttribute('stroke-width', '0.1');\n\n    systemRoot.appendChild(orbit);\n\n    const planet = document.createElementNS(svgNS, 'circle');\n    planet.setAttribute('class', `planet ${body.name}`);\n    planet.setAttribute('cx', String(cx + rx));\n    planet.setAttribute('cy', String(cy));\n    planet.setAttribute('r', String(body.r));\n\n    const planetFill =\n      typeof body.color === 'string' && body.color.startsWith('linearGradient')\n        ? createGradient(svgNS, systemDefs, body.name, body.color)\n        : typeof body.color === 'string' && body.color.startsWith('radialGradient')\n        ? createGradient(svgNS, systemDefs, body.name, body.color)\n        : body.color;\n\n    planet.setAttribute('fill', planetFill ?? body.color);\n\n    const animateMotion = document.createElementNS(svgNS, 'animateMotion');\n    animateMotion.setAttribute('dur', `${body.dur}s`);\n    animateMotion.setAttribute('repeatCount', 'indefinite');\n    animateMotion.setAttribute('rotate', 'auto');\n    animateMotion.setAttribute('keyPoints', '0;1');\n    animateMotion.setAttribute('keyTimes', '0;1');\n    const mpath = document.createElementNS(svgNS, 'mpath');\n    mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);\n    animateMotion.appendChild(mpath);\n    planet.appendChild(animateMotion);\n\n    systemRoot.appendChild(planet);\n\n    animateMotionElements.push(animateMotion);\n\n    planet.addEventListener('mouseenter', () => {\n      animateMotionElements.forEach((am) => {\n        am.pauseAnimations();\n      });\n    });\n\n    planet.addEventListener('mouseleave', () => {\n      animateMotionElements.forEach((am) => {\n        am.unpauseAnimations();\n      });\n    });\n  });\n})\n``````index.scss\n@use './common/config';\n@use './common/System';\n\n```Make all planets revolve around the star along the orbit path with an orbital period of `body.dur` seconds. When the mouse hovers over a planet, stop all planets' revolution; otherwise, restore the revolution. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  assets/bg.png,assets/data.json,common/System.scss,common/config.scss,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/svg-solar@0.0.1 test\n> npx @web-bench/test-util 6\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec \nRunning 23 tests using 9 workers\n  1) [chromium] › test/task-4.spec.js:34:1 › planet layout ─────────────────────────────────────────\n    Error: expect(received).toBeLessThanOrEqual(expected)\n    Expected: <= 390.6\n    Received:    678.1535339355469\n       at ../../../libraries/test-util/.index.js:38\n      36 | async function expectBetween(actual, expectLower, expectUpper) {\n      37 |   expect(actual).toBeGreaterThanOrEqual(expectLower)\n    > 38 |   expect(actual).toBeLessThanOrEqual(expectUpper)\n         |                  ^\n      39 | }\n      40 |\n      41 | /**\n        at expectBetween (./.index.js:38:18)\n        at expectTolerance (./.index.js:49:3)\n        at ./task-4.spec.js:39:13\n        at ./task-4.spec.js:35:3\n    Error Context: test-results/task-4-planet-layout-chromium/error-context.md\n  2) [chromium] › test/task-6.spec.js:63:1 › planet revolution pause ───────────────────────────────\n    Error: expect(received).toBeLessThanOrEqual(expected)\n    Expected: <= -107.45609092712402\n    Received:    -82.00222778320312\n       at ../../../libraries/test-util/.index.js:38\n      36 | async function expectBetween(actual, expectLower, expectUpper) {\n      37 |   expect(actual).toBeGreaterThanOrEqual(expectLower)\n    > 38 |   expect(actual).toBeLessThanOrEqual(expectUpper)\n         |                  ^\n      39 | }\n      40 |\n      41 | /**\n        at expectBetween (./.index.js:38:18)\n        at expectTolerance (./.index.js:49:3)\n        at ./task-6.spec.js:72:9\n  2 failed\n    [chromium] › test/task-4.spec.js:34:1 › planet layout ──────────────────────────────────────────\n    [chromium] › test/task-6.spec.js:63:1 › planet revolution pause ────────────────────────────────\n  21 passed (6.8s)"
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```assets/bg.png
<Binary content...>
```
```assets/data.json
{
  "type": "star",
  "name": "sun",
  "color": "#ffff00",
  "r": 8,
  "bodies": [
    {
      "type": "planet",
      "name": "mercury",
      "r": 0.4,
      "rx": 13,
      "ry": 9,
      "dur": 15,
      "color": "#908B8C",
      "bodies": []
    },
    {
      "type": "planet",
      "name": "venus",
      "r": 0.9,
      "rx": 17,
      "ry": 17,
      "dur": 36,
      "color": "#E9E7DF",
      "bodies": []
    },
    {
      "type": "planet",
      "name": "earth",
      "r": 1,
      "rx": 20,
      "ry": 19,
      "dur": 60,
      "color": "#4C658B",
      "bodies": [
        {
          "type": "satellite",
          "name": "moon",
          "color": "#dddddd",
          "r": 1,
          "rx": 20,
          "ry": 18,
          "dur": 5,
          "bodies": []
        }
      ]
    },
    {
      "type": "planet",
      "name": "mars",
      "r": 0.6,
      "rx": 25,
      "ry": 20,
      "dur": 90,
      "color": "#D29F71",
      "bodies": [
        {
          "type": "satellite",
          "name": "phobos",
          "color": "#dddddd",
          "r": 2,
          "rx": 20,
          "ry": 18,
          "dur": 5,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "deimos",
          "color": "#dddddd",
          "r": 1,
          "rx": 40,
          "ry": 39,
          "dur": 14,
          "bodies": []
        }
      ]
    },
    {
      "type": "planet",
      "name": "jupiter",
      "r": 2,
      "rx": 40,
      "ry": 36,
      "dur": 100,
      "color": "linearGradient: 0% #9A9185, 20% #DCE3E2, 35% #B19584, 50% #B7B6A6, 65% #B19584, 80% #9A9185, 100% #DCE3E2",
      "bodies": [
        {
          "type": "satellite",
          "name": "amalthea",
          "color": "#dddddd",
          "r": 0.2,
          "rx": 10,
          "ry": 10,
          "dur": 2,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "io",
          "color": "#dddddd",
          "r": 1.4,
          "rx": 15,
          "ry": 15,
          "dur": 3,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "europa",
          "color": "#dddddd",
          "r": 1.2,
          "rx": 24,
          "ry": 22,
          "dur": 5,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "ganymede",
          "color": "radialGradient: 0% #6B6D60, 50% #B4A777 0.5, 100% #6B6D60",
          "r": 2,
          "rx": 36,
          "ry": 35,
          "dur": 30,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "callisto",
          "color": "#dddddd",
          "r": 1.9,
          "rx": 60,
          "ry": 59,
          "dur": 60,
          "bodies": []
        }
      ]
    },
    {
      "type": "planet",
      "name": "saturn",
      "r": 1.9,
      "rx": 50,
      "ry": 48,
      "dur": 150,
      "color": "linearGradient: 0% #6B6D60, 15% #968F6C, 30% #A99E6D, 50% #B4A777, 70% #A99E6D, 85% #968F6C, 100% #6B6D60",
      "ring": true,
      "bodies": [
        {
          "type": "satellite",
          "name": "tethys",
          "color": "#dddddd",
          "r": 0.4,
          "rx": 10,
          "ry": 10,
          "dur": 8,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "dione",
          "color": "#dddddd",
          "r": 0.4,
          "rx": 12,
          "ry": 12,
          "dur": 12,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "rhea",
          "color": "#dddddd",
          "r": 0.6,
          "rx": 15,
          "ry": 14,
          "dur": 5,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "titan",
          "color": "#dddddd",
          "r": 2,
          "rx": 20,
          "ry": 19,
          "dur": 30,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "iapetus",
          "color": "#dddddd",
          "r": 0.5,
          "rx": 60,
          "ry": 58,
          "dur": 60,
          "bodies": []
        }
      ]
    },
    {
      "type": "planet",
      "name": "uranus",
      "r": 1.4,
      "rx": 60,
      "ry": 54,
      "dur": 300,
      "color": "#D0E5E6",
      "ring": true,
      "bodies": [
        {
          "type": "satellite",
          "name": "ariel",
          "color": "#dddddd",
          "r": 1.5,
          "rx": 21,
          "ry": 20,
          "dur": 10,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "umbriel",
          "color": "#dddddd",
          "r": 1.5,
          "rx": 26,
          "ry": 25,
          "dur": 20,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "titania",
          "color": "#dddddd",
          "r": 2,
          "rx": 48,
          "ry": 47,
          "dur": 40,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "oberon",
          "color": "#dddddd",
          "r": 1.8,
          "rx": 60,
          "ry": 59,
          "dur": 60,
          "bodies": []
        }
      ]
    },
    {
      "type": "planet",
      "name": "neptune",
      "r": 1.4,
      "rx": 75,
      "ry": 72,
      "dur": 600,
      "color": "#A3BDCA",
      "bodies": [
        {
          "type": "satellite",
          "name": "proteus",
          "color": "#dddddd",
          "r": 0.3,
          "rx": 10,
          "ry": 10,
          "dur": 3,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "triton",
          "color": "#dddddd",
          "r": 1,
          "rx": 13,
          "ry": 11,
          "dur": 5,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "nereid",
          "color": "#dddddd",
          "r": 0.2,
          "rx": 60,
          "ry": 14,
          "dur": 60,
          "bodies": []
        }
      ]
    }
  ]
}
```
```scss
/common/System.scss
@use './config';

.system {
  width: 100%;
  height: 100%;
}
```
```scss
/common/config.scss
$color: white;
$bgColor: black;

body {
  margin: 0;
  color: $color;
  background-color: $bgColor;
}

.root {
  display: flex;
  flex-direction: column;
  width: 100vw;
  height: 100vw;
  overflow: hidden;
}
```
```html
/index.html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Web-Bench SVG-Solar</title>
    <link rel="stylesheet" href="index.scss" />
  </head>
  <body>
    <div class="root">
      <svg class="system" viewBox="0 0 160 160">
        <defs id="systemDefs"></defs>
        <g id="systemRoot"></g>
      </svg>
    </div>

    <script type="module" src="index.js"></script>
  </body>
</html>
```
```javascript
/index.js
import data from './assets/data.json' assert { type: 'json' };

const parseGradient = (color) => {
  const gradientRegex = /^(linearGradient|radialGradient):\s*(.*)$/i;
  const match = color.match(gradientRegex);
  if (!match) return null;

  const [, type, stopsPart] = match;
  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);

  const parsedStops = stops.map((stop) => {
    const parts = stop.split(/\s+/).filter(Boolean);
    const [offset, stopColor, stopOpacity] = parts;
    return {
      offset,
      'stop-color': stopColor,
      'stop-opacity': stopOpacity ?? '1',
    };
  });

  return {
    type,
    stops: parsedStops,
  };
};

const createGradient = (svgNS, defs, name, color) => {
  const parsed = parseGradient(color);
  if (!parsed) return null;

  const gradientId = `gradient-${name}`;
  let gradientEl;

  if (parsed.type === 'linearGradient') {
    gradientEl = document.createElementNS(svgNS, 'linearGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('x1', '0%');
    gradientEl.setAttribute('y1', '0%');
    gradientEl.setAttribute('x2', '0%');
    gradientEl.setAttribute('y2', '100%');
  } else {
    gradientEl = document.createElementNS(svgNS, 'radialGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('cx', '50%');
    gradientEl.setAttribute('cy', '50%');
    gradientEl.setAttribute('r', '50%');
  }

  parsed.stops.forEach((stopDef) => {
    const stopEl = document.createElementNS(svgNS, 'stop');
    Object.entries(stopDef).forEach(([key, value]) => {
      stopEl.setAttribute(key, value);
    });
    gradientEl.appendChild(stopEl);
  });

  defs.appendChild(gradientEl);
  return `url(#${gradientId})`;
};

document.addEventListener('DOMContentLoaded', () => {
  const systemRoot = document.getElementById('systemRoot');
  const systemDefs = document.getElementById('systemDefs');
  if (!systemRoot || !systemDefs) return;

  const svgNS = 'http://www.w3.org/2000/svg';

  const star = document.createElementNS(svgNS, 'circle');
  star.setAttribute('class', data.name);
  star.setAttribute('cx', '80');
  star.setAttribute('cy', '80');
  star.setAttribute('r', String(data.r));

  const starFill =
    typeof data.color === 'string' && data.color.startsWith('linearGradient')
      ? createGradient(svgNS, systemDefs, data.name, data.color)
      : typeof data.color === 'string' && data.color.startsWith('radialGradient')
      ? createGradient(svgNS, systemDefs, data.name, data.color)
      : data.color;

  star.setAttribute('fill', starFill ?? data.color);

  systemRoot.appendChild(star);

  const animateMotionElements = [];

  data.bodies.forEach((body) => {
    const orbit = document.createElementNS(svgNS, 'path');
    orbit.setAttribute('id', `orbit_${body.name}`);
    orbit.setAttribute('class', 'orbit');

    const rx = body.rx;
    const ry = body.ry;
    const cx = 80;
    const cy = 80;

    const d = [
      `M ${cx + rx} ${cy}`,
      `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,
      `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,
    ].join(' ');

    orbit.setAttribute('d', d);
    orbit.setAttribute('fill', 'none');
    orbit.setAttribute('stroke', 'white');
    orbit.setAttribute('stroke-width', '0.1');

    systemRoot.appendChild(orbit);

    const planet = document.createElementNS(svgNS, 'circle');
    planet.setAttribute('class', `planet ${body.name}`);
    planet.setAttribute('r', String(body.r));

    const planetFill =
      typeof body.color === 'string' && body.color.startsWith('linearGradient')
        ? createGradient(svgNS, systemDefs, body.name, body.color)
        : typeof body.color === 'string' && body.color.startsWith('radialGradient')
        ? createGradient(svgNS, systemDefs, body.name, body.color)
        : body.color;

    planet.setAttribute('fill', planetFill ?? body.color);

    const animateMotion = document.createElementNS(svgNS, 'animateMotion');
    animateMotion.setAttribute('dur', `${body.dur}s`);
    animateMotion.setAttribute('repeatCount', 'indefinite');

    const mpath = document.createElementNS(svgNS, 'mpath');
    mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);
    animateMotion.appendChild(mpath);
    planet.appendChild(animateMotion);

    systemRoot.appendChild(planet);

    animateMotionElements.push(animateMotion);

    planet.addEventListener('mouseenter', () => {
      animateMotionElements.forEach((am) => {
        am.ownerSVGElement?.pauseAnimations();
      });
    });

    planet.addEventListener('mouseleave', () => {
      animateMotionElements.forEach((am) => {
        am.ownerSVGElement?.unpauseAnimations();
      });
    });
  });
});
```
```scss
/index.scss
@use './common/config';
@use './common/System';
```
# task-7 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints\n\n### MUST DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n### MUST NOT DO\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Key Patterns with Examples\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n## Output Templates\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```assets/bg.png\n<Binary content...>\n``````assets/data.json\n{\n  \"type\": \"star\",\n  \"name\": \"sun\",\n  \"color\": \"#ffff00\",\n  \"r\": 8,\n  \"bodies\": [\n    {\n      \"type\": \"planet\",\n      \"name\": \"mercury\",\n      \"r\": 0.4,\n      \"rx\": 13,\n      \"ry\": 9,\n      \"dur\": 15,\n      \"color\": \"#908B8C\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"venus\",\n      \"r\": 0.9,\n      \"rx\": 17,\n      \"ry\": 17,\n      \"dur\": 36,\n      \"color\": \"#E9E7DF\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"earth\",\n      \"r\": 1,\n      \"rx\": 20,\n      \"ry\": 19,\n      \"dur\": 60,\n      \"color\": \"#4C658B\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"moon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"mars\",\n      \"r\": 0.6,\n      \"rx\": 25,\n      \"ry\": 20,\n      \"dur\": 90,\n      \"color\": \"#D29F71\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"phobos\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"deimos\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 40,\n          \"ry\": 39,\n          \"dur\": 14,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"jupiter\",\n      \"r\": 2,\n      \"rx\": 40,\n      \"ry\": 36,\n      \"dur\": 100,\n      \"color\": \"linearGradient: 0% #9A9185, 20% #DCE3E2, 35% #B19584, 50% #B7B6A6, 65% #B19584, 80% #9A9185, 100% #DCE3E2\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"amalthea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 2,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"io\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.4,\n          \"rx\": 15,\n          \"ry\": 15,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"europa\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.2,\n          \"rx\": 24,\n          \"ry\": 22,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ganymede\",\n          \"color\": \"radialGradient: 0% #6B6D60, 50% #B4A777 0.5, 100% #6B6D60\",\n          \"r\": 2,\n          \"rx\": 36,\n          \"ry\": 35,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"callisto\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.9,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"saturn\",\n      \"r\": 1.9,\n      \"rx\": 50,\n      \"ry\": 48,\n      \"dur\": 150,\n      \"color\": \"linearGradient: 0% #6B6D60, 15% #968F6C, 30% #A99E6D, 50% #B4A777, 70% #A99E6D, 85% #968F6C, 100% #6B6D60\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"tethys\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 8,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"dione\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 12,\n          \"ry\": 12,\n          \"dur\": 12,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"rhea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.6,\n          \"rx\": 15,\n          \"ry\": 14,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titan\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 19,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"iapetus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.5,\n          \"rx\": 60,\n          \"ry\": 58,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"uranus\",\n      \"r\": 1.4,\n      \"rx\": 60,\n      \"ry\": 54,\n      \"dur\": 300,\n      \"color\": \"#D0E5E6\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ariel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 21,\n          \"ry\": 20,\n          \"dur\": 10,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"umbriel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 26,\n          \"ry\": 25,\n          \"dur\": 20,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titania\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 48,\n          \"ry\": 47,\n          \"dur\": 40,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"oberon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.8,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"neptune\",\n      \"r\": 1.4,\n      \"rx\": 75,\n      \"ry\": 72,\n      \"dur\": 600,\n      \"color\": \"#A3BDCA\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"proteus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.3,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"triton\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 13,\n          \"ry\": 11,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"nereid\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 60,\n          \"ry\": 14,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    }\n  ]\n}\n``````common/System.scss\n@use './config';\n\n.system {\n  width: 100%;\n  height: 100%;\n}\n``````common/config.scss\n$color: white;\n$bgColor: black;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vw;\n  overflow: hidden;\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Solar</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <svg class=\"system\" viewBox=\"0 0 160 160\">\n        <defs id=\"systemDefs\"></defs>\n        <g id=\"systemRoot\"></g>\n      </svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport data from './assets/data.json' assert { type: 'json' };\n\nconst parseGradient = (color) => {\n  const gradientRegex = /^(linearGradient|radialGradient):\\s*(.*)$/i;\n  const match = color.match(gradientRegex);\n  if (!match) return null;\n\n  const [, type, stopsPart] = match;\n  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);\n\n  const parsedStops = stops.map((stop) => {\n    const parts = stop.split(/\\s+/).filter(Boolean);\n    const [offset, stopColor, stopOpacity] = parts;\n    return {\n      offset,\n      'stop-color': stopColor,\n      'stop-opacity': stopOpacity ?? '1',\n    };\n  });\n\n  return {\n    type,\n    stops: parsedStops,\n  };\n};\n\nconst createGradient = (svgNS, defs, name, color) => {\n  const parsed = parseGradient(color);\n  if (!parsed) return null;\n\n  const gradientId = `gradient-${name}`;\n  let gradientEl;\n\n  if (parsed.type === 'linearGradient') {\n    gradientEl = document.createElementNS(svgNS, 'linearGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('x1', '0%');\n    gradientEl.setAttribute('y1', '0%');\n    gradientEl.setAttribute('x2', '0%');\n    gradientEl.setAttribute('y2', '100%');\n  } else {\n    gradientEl = document.createElementNS(svgNS, 'radialGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('cx', '50%');\n    gradientEl.setAttribute('cy', '50%');\n    gradientEl.setAttribute('r', '50%');\n  }\n\n  parsed.stops.forEach((stopDef) => {\n    const stopEl = document.createElementNS(svgNS, 'stop');\n    Object.entries(stopDef).forEach(([key, value]) => {\n      stopEl.setAttribute(key, value);\n    });\n    gradientEl.appendChild(stopEl);\n  });\n\n  defs.appendChild(gradientEl);\n  return `url(#${gradientId})`;\n};\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const systemRoot = document.getElementById('systemRoot');\n  const systemDefs = document.getElementById('systemDefs');\n  if (!systemRoot || !systemDefs) return;\n\n  const svgNS = 'http://www.w3.org/2000/svg';\n\n  const star = document.createElementNS(svgNS, 'circle');\n  star.setAttribute('class', data.name);\n  star.setAttribute('cx', '80');\n  star.setAttribute('cy', '80');\n  star.setAttribute('r', String(data.r));\n\n  const starFill =\n    typeof data.color === 'string' && data.color.startsWith('linearGradient')\n      ? createGradient(svgNS, systemDefs, data.name, data.color)\n      : typeof data.color === 'string' && data.color.startsWith('radialGradient')\n      ? createGradient(svgNS, systemDefs, data.name, data.color)\n      : data.color;\n\n  star.setAttribute('fill', starFill ?? data.color);\n\n  systemRoot.appendChild(star);\n\n  const animateMotionElements = [];\n\n  data.bodies.forEach((body) => {\n    const orbit = document.createElementNS(svgNS, 'path');\n    orbit.setAttribute('id', `orbit_${body.name}`);\n    orbit.setAttribute('class', 'orbit');\n\n    const rx = body.rx;\n    const ry = body.ry;\n    const cx = 80;\n    const cy = 80;\n\n    const d = [\n      `M ${cx + rx} ${cy}`,\n      `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,\n      `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,\n    ].join(' ');\n\n    orbit.setAttribute('d', d);\n    orbit.setAttribute('fill', 'none');\n    orbit.setAttribute('stroke', 'white');\n    orbit.setAttribute('stroke-width', '0.1');\n\n    systemRoot.appendChild(orbit);\n\n    const planet = document.createElementNS(svgNS, 'circle');\n    planet.setAttribute('class', `planet ${body.name}`);\n    planet.setAttribute('r', String(body.r));\n\n    const planetFill =\n      typeof body.color === 'string' && body.color.startsWith('linearGradient')\n        ? createGradient(svgNS, systemDefs, body.name, body.color)\n        : typeof body.color === 'string' && body.color.startsWith('radialGradient')\n        ? createGradient(svgNS, systemDefs, body.name, body.color)\n        : body.color;\n\n    planet.setAttribute('fill', planetFill ?? body.color);\n\n    const animateMotion = document.createElementNS(svgNS, 'animateMotion');\n    animateMotion.setAttribute('dur', `${body.dur}s`);\n    animateMotion.setAttribute('repeatCount', 'indefinite');\n\n    const mpath = document.createElementNS(svgNS, 'mpath');\n    mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);\n    animateMotion.appendChild(mpath);\n    planet.appendChild(animateMotion);\n\n    systemRoot.appendChild(planet);\n\n    animateMotionElements.push(animateMotion);\n\n    planet.addEventListener('mouseenter', () => {\n      animateMotionElements.forEach((am) => {\n        am.ownerSVGElement?.pauseAnimations();\n      });\n    });\n\n    planet.addEventListener('mouseleave', () => {\n      animateMotionElements.forEach((am) => {\n        am.ownerSVGElement?.unpauseAnimations();\n      });\n    });\n  });\n});\n``````index.scss\n@use './common/config';\n@use './common/System';\n```We call the collection of star and planets as `star-planets` view. Click planet to clear systemRoot and systemDefs, and show planet at system center in systemRoot, all satellites(data from `body.bodies`) and its orbits just like `star-planets`. We call this new collection of planet and satellites as `planet-satellites` view. Make sure the minimal radius of planet is 8 in `planet-satellites`. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
index.js
import data from './assets/data.json' assert { type: 'json' };

const parseGradient = (color) => {
  const gradientRegex = /^(linearGradient|radialGradient):\s*(.*)$/i;
  const match = color.match(gradientRegex);
  if (!match) return null;

  const [, type, stopsPart] = match;
  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);

  const parsedStops = stops.map((stop) => {
    const parts = stop.split(/\s+/).filter(Boolean);
    const [offset, stopColor, stopOpacity] = parts;
    return {
      offset,
      'stop-color': stopColor,
      'stop-opacity': stopOpacity ?? '1',
    };
  });

  return {
    type,
    stops: parsedStops,
  };
};

const createGradient = (svgNS, defs, name, color) => {
  const parsed = parseGradient(color);
  if (!parsed) return null;

  const gradientId = `gradient-${name}`;
  let gradientEl;

  if (parsed.type === 'linearGradient') {
    gradientEl = document.createElementNS(svgNS, 'linearGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('x1', '0%');
    gradientEl.setAttribute('y1', '0%');
    gradientEl.setAttribute('x2', '0%');
    gradientEl.setAttribute('y2', '100%');
  } else {
    gradientEl = document.createElementNS(svgNS, 'radialGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('cx', '50%');
    gradientEl.setAttribute('cy', '50%');
    gradientEl.setAttribute('r', '50%');
  }

  parsed.stops.forEach((stopDef) => {
    const stopEl = document.createElementNS(svgNS, 'stop');
    Object.entries(stopDef).forEach(([key, value]) => {
      stopEl.setAttribute(key, value);
    });
    gradientEl.appendChild(stopEl);
  });

  defs.appendChild(gradientEl);
  return `url(#${gradientId})`;
};

const clearSystem = (systemRoot, systemDefs) => {
  while (systemRoot.firstChild) {
    systemRoot.removeChild(systemRoot.firstChild);
  }
  while (systemDefs.firstChild) {
    systemDefs.removeChild(systemDefs.firstChild);
  }
};

const createOrbitPath = (svgNS, parentGroup, body, cx, cy) => {
  const orbit = document.createElementNS(svgNS, 'path');
  orbit.setAttribute('id', `orbit_${body.name}`);
  orbit.setAttribute('class', 'orbit');

  const rx = body.rx;
  const ry = body.ry;

  const d = [
    `M ${cx + rx} ${cy}`,
    `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,
    `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,
  ].join(' ');

  orbit.setAttribute('d', d);
  orbit.setAttribute('fill', 'none');
  orbit.setAttribute('stroke', 'white');
  orbit.setAttribute('stroke-width', '0.1');

  parentGroup.appendChild(orbit);
};

const createBodyCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, onClick) => {
  const planet = document.createElementNS(svgNS, 'circle');
  planet.setAttribute('class', `${body.type} ${body.name}`);

  const radius = Math.max(body.r, minRadius);
  planet.setAttribute('r', String(radius));

  const planetFill =
    typeof body.color === 'string' && body.color.startsWith('linearGradient')
      ? createGradient(svgNS, systemDefs, body.name, body.color)
      : typeof body.color === 'string' && body.color.startsWith('radialGradient')
      ? createGradient(svgNS, systemDefs, body.name, body.color)
      : body.color;

  planet.setAttribute('fill', planetFill ?? body.color);

  if (onClick) {
    planet.style.cursor = 'pointer';
    planet.addEventListener('click', (event) => {
      event.stopPropagation();
      onClick(body);
    });
  }

  planet.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
  });

  planet.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
  });

  return planet;
};

const createAnimateMotion = (svgNS, body) => {
  const animateMotion = document.createElementNS(svgNS, 'animateMotion');
  animateMotion.setAttribute('dur', `${body.dur}s`);
  animateMotion.setAttribute('repeatCount', 'indefinite');

  const mpath = document.createElementNS(svgNS, 'mpath');
  mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);
  animateMotion.appendChild(mpath);

  return animateMotion;
};

const renderStarPlanets = (svgNS, systemRoot, systemDefs, animateMotionElements) => {
  clearSystem(systemRoot, systemDefs);

  const star = document.createElementNS(svgNS, 'circle');
  star.setAttribute('class', data.name);
  star.setAttribute('cx', '80');
  star.setAttribute('cy', '80');
  star.setAttribute('r', String(data.r));

  const starFill =
    typeof data.color === 'string' && data.color.startsWith('linearGradient')
      ? createGradient(svgNS, systemDefs, data.name, data.color)
      : typeof data.color === 'string' && data.color.startsWith('radialGradient')
      ? createGradient(svgNS, systemDefs, data.name, data.color)
      : data.color;

  star.setAttribute('fill', starFill ?? data.color);

  systemRoot.appendChild(star);

  data.bodies.forEach((body) => {
    createOrbitPath(svgNS, systemRoot, body, 80, 80);

    const planet = createBodyCircle(
      svgNS,
      systemDefs,
      body,
      body.r,
      animateMotionElements,
      (clickedBody) => {
        renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, clickedBody);
      }
    );

    const animateMotion = createAnimateMotion(svgNS, body);
    planet.appendChild(animateMotion);
    systemRoot.appendChild(planet);
    animateMotionElements.push(animateMotion);
  });
};

const renderPlanetSatellites = (svgNS, systemRoot, systemDefs, animateMotionElements, planetData) => {
  clearSystem(systemRoot, systemDefs);
  animateMotionElements.length = 0;

  const cx = 80;
  const cy = 80;
  const minPlanetRadius = 8;

  const planet = document.createElementNS(svgNS, 'circle');
  planet.setAttribute('class', `planet ${planetData.name}`);
  planet.setAttribute('cx', String(cx));
  planet.setAttribute('cy', String(cy));

  const radius = Math.max(planetData.r, minPlanetRadius);
  planet.setAttribute('r', String(radius));

  const planetFill =
    typeof planetData.color === 'string' && planetData.color.startsWith('linearGradient')
      ? createGradient(svgNS, systemDefs, planetData.name, planetData.color)
      : typeof planetData.color === 'string' && planetData.color.startsWith('radialGradient')
      ? createGradient(svgNS, systemDefs, planetData.name, planetData.color)
      : planetData.color;

  planet.setAttribute('fill', planetFill ?? planetData.color);

  systemRoot.appendChild(planet);

  planetData.bodies.forEach((satellite) => {
    createOrbitPath(svgNS, systemRoot, satellite, cx, cy);

    const satCircle = createBodyCircle(
      svgNS,
      systemDefs,
      satellite,
      satellite.r,
      animateMotionElements,
      null
    );

    const animateMotion = createAnimateMotion(svgNS, satellite);
    satCircle.appendChild(animateMotion);
    systemRoot.appendChild(satCircle);
    animateMotionElements.push(animateMotion);
  });
};

document.addEventListener('DOMContentLoaded', () => {
  const systemRoot = document.getElementById('systemRoot');
  const systemDefs = document.getElementById('systemDefs');
  if (!systemRoot || !systemDefs) return;

  const svgNS = 'http://www.w3.org/2000/svg';

  const animateMotionElements = [];

  renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements);
});
```
# task-8 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints\n\n### MUST DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n### MUST NOT DO\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Key Patterns with Examples\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n## Output Templates\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```assets/bg.png\n<Binary content...>\n``````assets/data.json\n{\n  \"type\": \"star\",\n  \"name\": \"sun\",\n  \"color\": \"#ffff00\",\n  \"r\": 8,\n  \"bodies\": [\n    {\n      \"type\": \"planet\",\n      \"name\": \"mercury\",\n      \"r\": 0.4,\n      \"rx\": 13,\n      \"ry\": 9,\n      \"dur\": 15,\n      \"color\": \"#908B8C\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"venus\",\n      \"r\": 0.9,\n      \"rx\": 17,\n      \"ry\": 17,\n      \"dur\": 36,\n      \"color\": \"#E9E7DF\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"earth\",\n      \"r\": 1,\n      \"rx\": 20,\n      \"ry\": 19,\n      \"dur\": 60,\n      \"color\": \"#4C658B\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"moon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"mars\",\n      \"r\": 0.6,\n      \"rx\": 25,\n      \"ry\": 20,\n      \"dur\": 90,\n      \"color\": \"#D29F71\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"phobos\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"deimos\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 40,\n          \"ry\": 39,\n          \"dur\": 14,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"jupiter\",\n      \"r\": 2,\n      \"rx\": 40,\n      \"ry\": 36,\n      \"dur\": 100,\n      \"color\": \"linearGradient: 0% #9A9185, 20% #DCE3E2, 35% #B19584, 50% #B7B6A6, 65% #B19584, 80% #9A9185, 100% #DCE3E2\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"amalthea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 2,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"io\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.4,\n          \"rx\": 15,\n          \"ry\": 15,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"europa\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.2,\n          \"rx\": 24,\n          \"ry\": 22,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ganymede\",\n          \"color\": \"radialGradient: 0% #6B6D60, 50% #B4A777 0.5, 100% #6B6D60\",\n          \"r\": 2,\n          \"rx\": 36,\n          \"ry\": 35,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"callisto\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.9,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"saturn\",\n      \"r\": 1.9,\n      \"rx\": 50,\n      \"ry\": 48,\n      \"dur\": 150,\n      \"color\": \"linearGradient: 0% #6B6D60, 15% #968F6C, 30% #A99E6D, 50% #B4A777, 70% #A99E6D, 85% #968F6C, 100% #6B6D60\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"tethys\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 8,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"dione\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 12,\n          \"ry\": 12,\n          \"dur\": 12,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"rhea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.6,\n          \"rx\": 15,\n          \"ry\": 14,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titan\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 19,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"iapetus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.5,\n          \"rx\": 60,\n          \"ry\": 58,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"uranus\",\n      \"r\": 1.4,\n      \"rx\": 60,\n      \"ry\": 54,\n      \"dur\": 300,\n      \"color\": \"#D0E5E6\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ariel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 21,\n          \"ry\": 20,\n          \"dur\": 10,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"umbriel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 26,\n          \"ry\": 25,\n          \"dur\": 20,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titania\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 48,\n          \"ry\": 47,\n          \"dur\": 40,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"oberon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.8,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"neptune\",\n      \"r\": 1.4,\n      \"rx\": 75,\n      \"ry\": 72,\n      \"dur\": 600,\n      \"color\": \"#A3BDCA\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"proteus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.3,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"triton\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 13,\n          \"ry\": 11,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"nereid\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 60,\n          \"ry\": 14,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    }\n  ]\n}\n``````common/System.scss\n@use './config';\n\n.system {\n  width: 100%;\n  height: 100%;\n}\n``````common/config.scss\n$color: white;\n$bgColor: black;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vw;\n  overflow: hidden;\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Solar</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <svg class=\"system\" viewBox=\"0 0 160 160\">\n        <defs id=\"systemDefs\"></defs>\n        <g id=\"systemRoot\"></g>\n      </svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport data from './assets/data.json' assert { type: 'json' };\n\nconst parseGradient = (color) => {\n  const gradientRegex = /^(linearGradient|radialGradient):\\s*(.*)$/i;\n  const match = color.match(gradientRegex);\n  if (!match) return null;\n\n  const [, type, stopsPart] = match;\n  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);\n\n  const parsedStops = stops.map((stop) => {\n    const parts = stop.split(/\\s+/).filter(Boolean);\n    const [offset, stopColor, stopOpacity] = parts;\n    return {\n      offset,\n      'stop-color': stopColor,\n      'stop-opacity': stopOpacity ?? '1',\n    };\n  });\n\n  return {\n    type,\n    stops: parsedStops,\n  };\n};\n\nconst createGradient = (svgNS, defs, name, color) => {\n  const parsed = parseGradient(color);\n  if (!parsed) return null;\n\n  const gradientId = `gradient-${name}`;\n  let gradientEl;\n\n  if (parsed.type === 'linearGradient') {\n    gradientEl = document.createElementNS(svgNS, 'linearGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('x1', '0%');\n    gradientEl.setAttribute('y1', '0%');\n    gradientEl.setAttribute('x2', '0%');\n    gradientEl.setAttribute('y2', '100%');\n  } else {\n    gradientEl = document.createElementNS(svgNS, 'radialGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('cx', '50%');\n    gradientEl.setAttribute('cy', '50%');\n    gradientEl.setAttribute('r', '50%');\n  }\n\n  parsed.stops.forEach((stopDef) => {\n    const stopEl = document.createElementNS(svgNS, 'stop');\n    Object.entries(stopDef).forEach(([key, value]) => {\n      stopEl.setAttribute(key, value);\n    });\n    gradientEl.appendChild(stopEl);\n  });\n\n  defs.appendChild(gradientEl);\n  return `url(#${gradientId})`;\n};\n\nconst clearSystem = (systemRoot, systemDefs) => {\n  while (systemRoot.firstChild) {\n    systemRoot.removeChild(systemRoot.firstChild);\n  }\n  while (systemDefs.firstChild) {\n    systemDefs.removeChild(systemDefs.firstChild);\n  }\n};\n\nconst createOrbitPath = (svgNS, parentGroup, body, cx, cy) => {\n  const orbit = document.createElementNS(svgNS, 'path');\n  orbit.setAttribute('id', `orbit_${body.name}`);\n  orbit.setAttribute('class', 'orbit');\n\n  const rx = body.rx;\n  const ry = body.ry;\n\n  const d = [\n    `M ${cx + rx} ${cy}`,\n    `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,\n    `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,\n  ].join(' ');\n\n  orbit.setAttribute('d', d);\n  orbit.setAttribute('fill', 'none');\n  orbit.setAttribute('stroke', 'white');\n  orbit.setAttribute('stroke-width', '0.1');\n\n  parentGroup.appendChild(orbit);\n};\n\nconst createBodyCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, onClick) => {\n  const planet = document.createElementNS(svgNS, 'circle');\n  planet.setAttribute('class', `${body.type} ${body.name}`);\n\n  const radius = Math.max(body.r, minRadius);\n  planet.setAttribute('r', String(radius));\n\n  const planetFill =\n    typeof body.color === 'string' && body.color.startsWith('linearGradient')\n      ? createGradient(svgNS, systemDefs, body.name, body.color)\n      : typeof body.color === 'string' && body.color.startsWith('radialGradient')\n      ? createGradient(svgNS, systemDefs, body.name, body.color)\n      : body.color;\n\n  planet.setAttribute('fill', planetFill ?? body.color);\n\n  if (onClick) {\n    planet.style.cursor = 'pointer';\n    planet.addEventListener('click', (event) => {\n      event.stopPropagation();\n      onClick(body);\n    });\n  }\n\n  planet.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n  });\n\n  planet.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n  });\n\n  return planet;\n};\n\nconst createAnimateMotion = (svgNS, body) => {\n  const animateMotion = document.createElementNS(svgNS, 'animateMotion');\n  animateMotion.setAttribute('dur', `${body.dur}s`);\n  animateMotion.setAttribute('repeatCount', 'indefinite');\n\n  const mpath = document.createElementNS(svgNS, 'mpath');\n  mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);\n  animateMotion.appendChild(mpath);\n\n  return animateMotion;\n};\n\nconst renderStarPlanets = (svgNS, systemRoot, systemDefs, animateMotionElements) => {\n  clearSystem(systemRoot, systemDefs);\n\n  const star = document.createElementNS(svgNS, 'circle');\n  star.setAttribute('class', data.name);\n  star.setAttribute('cx', '80');\n  star.setAttribute('cy', '80');\n  star.setAttribute('r', String(data.r));\n\n  const starFill =\n    typeof data.color === 'string' && data.color.startsWith('linearGradient')\n      ? createGradient(svgNS, systemDefs, data.name, data.color)\n      : typeof data.color === 'string' && data.color.startsWith('radialGradient')\n      ? createGradient(svgNS, systemDefs, data.name, data.color)\n      : data.color;\n\n  star.setAttribute('fill', starFill ?? data.color);\n\n  systemRoot.appendChild(star);\n\n  data.bodies.forEach((body) => {\n    createOrbitPath(svgNS, systemRoot, body, 80, 80);\n\n    const planet = createBodyCircle(\n      svgNS,\n      systemDefs,\n      body,\n      body.r,\n      animateMotionElements,\n      (clickedBody) => {\n        renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, clickedBody);\n      }\n    );\n\n    const animateMotion = createAnimateMotion(svgNS, body);\n    planet.appendChild(animateMotion);\n    systemRoot.appendChild(planet);\n    animateMotionElements.push(animateMotion);\n  });\n};\n\nconst renderPlanetSatellites = (svgNS, systemRoot, systemDefs, animateMotionElements, planetData) => {\n  clearSystem(systemRoot, systemDefs);\n  animateMotionElements.length = 0;\n\n  const cx = 80;\n  const cy = 80;\n  const minPlanetRadius = 8;\n\n  const planet = document.createElementNS(svgNS, 'circle');\n  planet.setAttribute('class', `planet ${planetData.name}`);\n  planet.setAttribute('cx', String(cx));\n  planet.setAttribute('cy', String(cy));\n\n  const radius = Math.max(planetData.r, minPlanetRadius);\n  planet.setAttribute('r', String(radius));\n\n  const planetFill =\n    typeof planetData.color === 'string' && planetData.color.startsWith('linearGradient')\n      ? createGradient(svgNS, systemDefs, planetData.name, planetData.color)\n      : typeof planetData.color === 'string' && planetData.color.startsWith('radialGradient')\n      ? createGradient(svgNS, systemDefs, planetData.name, planetData.color)\n      : planetData.color;\n\n  planet.setAttribute('fill', planetFill ?? planetData.color);\n\n  systemRoot.appendChild(planet);\n\n  planetData.bodies.forEach((satellite) => {\n    createOrbitPath(svgNS, systemRoot, satellite, cx, cy);\n\n    const satCircle = createBodyCircle(\n      svgNS,\n      systemDefs,\n      satellite,\n      satellite.r,\n      animateMotionElements,\n      null\n    );\n\n    const animateMotion = createAnimateMotion(svgNS, satellite);\n    satCircle.appendChild(animateMotion);\n    systemRoot.appendChild(satCircle);\n    animateMotionElements.push(animateMotion);\n  });\n};\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const systemRoot = document.getElementById('systemRoot');\n  const systemDefs = document.getElementById('systemDefs');\n  if (!systemRoot || !systemDefs) return;\n\n  const svgNS = 'http://www.w3.org/2000/svg';\n\n  const animateMotionElements = [];\n\n  renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements);\n});\n``````index.scss\n@use './common/config';\n@use './common/System';\n```Replace the fill of planet or satellites with `url(#gradient-{name})` when necessary. Gradient color format remains the same as before. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
index.js
import data from './assets/data.json' assert { type: 'json' };

const parseGradient = (color) => {
  const gradientRegex = /^(linearGradient|radialGradient):\s*(.*)$/i;
  const match = color.match(gradientRegex);
  if (!match) return null;

  const [, type, stopsPart] = match;
  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);

  const parsedStops = stops.map((stop) => {
    const parts = stop.split(/\s+/).filter(Boolean);
    const [offset, stopColor, stopOpacity] = parts;
    return {
      offset,
      'stop-color': stopColor,
      'stop-opacity': stopOpacity ?? '1',
    };
  });

  return {
    type,
    stops: parsedStops,
  };
};

const createGradient = (svgNS, defs, name, color) => {
  const parsed = parseGradient(color);
  if (!parsed) return null;

  const gradientId = `gradient-${name}`;
  let gradientEl;

  if (parsed.type === 'linearGradient') {
    gradientEl = document.createElementNS(svgNS, 'linearGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('x1', '0%');
    gradientEl.setAttribute('y1', '0%');
    gradientEl.setAttribute('x2', '0%');
    gradientEl.setAttribute('y2', '100%');
  } else {
    gradientEl = document.createElementNS(svgNS, 'radialGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('cx', '50%');
    gradientEl.setAttribute('cy', '50%');
    gradientEl.setAttribute('r', '50%');
  }

  parsed.stops.forEach((stopDef) => {
    const stopEl = document.createElementNS(svgNS, 'stop');
    Object.entries(stopDef).forEach(([key, value]) => {
      stopEl.setAttribute(key, value);
    });
    gradientEl.appendChild(stopEl);
  });

  defs.appendChild(gradientEl);
  return `url(#${gradientId})`;
};

const clearSystem = (systemRoot, systemDefs) => {
  while (systemRoot.firstChild) {
    systemRoot.removeChild(systemRoot.firstChild);
  }
  while (systemDefs.firstChild) {
    systemDefs.removeChild(systemDefs.firstChild);
  }
};

const createOrbitPath = (svgNS, parentGroup, body, cx, cy) => {
  const orbit = document.createElementNS(svgNS, 'path');
  orbit.setAttribute('id', `orbit_${body.name}`);
  orbit.setAttribute('class', 'orbit');

  const rx = body.rx;
  const ry = body.ry;

  const d = [
    `M ${cx + rx} ${cy}`,
    `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,
    `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,
  ].join(' ');

  orbit.setAttribute('d', d);
  orbit.setAttribute('fill', 'none');
  orbit.setAttribute('stroke', 'white');
  orbit.setAttribute('stroke-width', '0.1');

  parentGroup.appendChild(orbit);
};

const createBodyCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, onClick) => {
  const planet = document.createElementNS(svgNS, 'circle');
  planet.setAttribute('class', `${body.type} ${body.name}`);

  const radius = Math.max(body.r, minRadius);
  planet.setAttribute('r', String(radius));

  let planetFill = body.color;

  if (typeof body.color === 'string') {
    const gradientMatch = parseGradient(body.color);
    if (gradientMatch) {
      planetFill = `url(#gradient-${body.name})`;
      if (!document.getElementById(`gradient-${body.name}`)) {
        createGradient(svgNS, systemDefs, body.name, body.color);
      }
    }
  }

  planet.setAttribute('fill', planetFill ?? body.color);

  if (onClick) {
    planet.style.cursor = 'pointer';
    planet.addEventListener('click', (event) => {
      event.stopPropagation();
      onClick(body);
    });
  }

  planet.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
  });

  planet.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
  });

  return planet;
};

const createAnimateMotion = (svgNS, body) => {
  const animateMotion = document.createElementNS(svgNS, 'animateMotion');
  animateMotion.setAttribute('dur', `${body.dur}s`);
  animateMotion.setAttribute('repeatCount', 'indefinite');

  const mpath = document.createElementNS(svgNS, 'mpath');
  mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);
  animateMotion.appendChild(mpath);

  return animateMotion;
};

const renderStarPlanets = (svgNS, systemRoot, systemDefs, animateMotionElements) => {
  clearSystem(systemRoot, systemDefs);

  const star = document.createElementNS(svgNS, 'circle');
  star.setAttribute('class', data.name);
  star.setAttribute('cx', '80');
  star.setAttribute('cy', '80');
  star.setAttribute('r', String(data.r));

  let starFill = data.color;

  if (typeof data.color === 'string') {
    const gradientMatch = parseGradient(data.color);
    if (gradientMatch) {
      starFill = `url(#gradient-${data.name})`;
      if (!document.getElementById(`gradient-${data.name}`)) {
        createGradient(svgNS, systemDefs, data.name, data.color);
      }
    }
  }

  star.setAttribute('fill', starFill ?? data.color);

  systemRoot.appendChild(star);

  data.bodies.forEach((body) => {
    createOrbitPath(svgNS, systemRoot, body, 80, 80);

    const planet = createBodyCircle(
      svgNS,
      systemDefs,
      body,
      body.r,
      animateMotionElements,
      (clickedBody) => {
        renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, clickedBody);
      }
    );

    const animateMotion = createAnimateMotion(svgNS, body);
    planet.appendChild(animateMotion);
    systemRoot.appendChild(planet);
    animateMotionElements.push(animateMotion);
  });
};

const renderPlanetSatellites = (svgNS, systemRoot, systemDefs, animateMotionElements, planetData) => {
  clearSystem(systemRoot, systemDefs);
  animateMotionElements.length = 0;

  const cx = 80;
  const cy = 80;
  const minPlanetRadius = 8;

  const planet = document.createElementNS(svgNS, 'circle');
  planet.setAttribute('class', `planet ${planetData.name}`);
  planet.setAttribute('cx', String(cx));
  planet.setAttribute('cy', String(cy));

  const radius = Math.max(planetData.r, minPlanetRadius);
  planet.setAttribute('r', String(radius));

  let planetFill = planetData.color;

  if (typeof planetData.color === 'string') {
    const gradientMatch = parseGradient(planetData.color);
    if (gradientMatch) {
      planetFill = `url(#gradient-${planetData.name})`;
      if (!document.getElementById(`gradient-${planetData.name}`)) {
        createGradient(svgNS, systemDefs, planetData.name, planetData.color);
      }
    }
  }

  planet.setAttribute('fill', planetFill ?? planetData.color);

  systemRoot.appendChild(planet);

  planetData.bodies.forEach((satellite) => {
    createOrbitPath(svgNS, systemRoot, satellite, cx, cy);

    const satCircle = createBodyCircle(
      svgNS,
      systemDefs,
      satellite,
      satellite.r,
      animateMotionElements,
      null
    );

    const animateMotion = createAnimateMotion(svgNS, satellite);
    satCircle.appendChild(animateMotion);
    systemRoot.appendChild(satCircle);
    animateMotionElements.push(animateMotion);
  });
};

document.addEventListener('DOMContentLoaded', () => {
  const systemRoot = document.getElementById('systemRoot');
  const systemDefs = document.getElementById('systemDefs');
  if (!systemRoot || !systemDefs) return;

  const svgNS = 'http://www.w3.org/2000/svg';

  const animateMotionElements = [];

  renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements);
});
```
# task-9 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints\n\n### MUST DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n### MUST NOT DO\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Key Patterns with Examples\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n## Output Templates\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```assets/bg.png\n<Binary content...>\n``````assets/data.json\n{\n  \"type\": \"star\",\n  \"name\": \"sun\",\n  \"color\": \"#ffff00\",\n  \"r\": 8,\n  \"bodies\": [\n    {\n      \"type\": \"planet\",\n      \"name\": \"mercury\",\n      \"r\": 0.4,\n      \"rx\": 13,\n      \"ry\": 9,\n      \"dur\": 15,\n      \"color\": \"#908B8C\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"venus\",\n      \"r\": 0.9,\n      \"rx\": 17,\n      \"ry\": 17,\n      \"dur\": 36,\n      \"color\": \"#E9E7DF\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"earth\",\n      \"r\": 1,\n      \"rx\": 20,\n      \"ry\": 19,\n      \"dur\": 60,\n      \"color\": \"#4C658B\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"moon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"mars\",\n      \"r\": 0.6,\n      \"rx\": 25,\n      \"ry\": 20,\n      \"dur\": 90,\n      \"color\": \"#D29F71\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"phobos\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"deimos\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 40,\n          \"ry\": 39,\n          \"dur\": 14,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"jupiter\",\n      \"r\": 2,\n      \"rx\": 40,\n      \"ry\": 36,\n      \"dur\": 100,\n      \"color\": \"linearGradient: 0% #9A9185, 20% #DCE3E2, 35% #B19584, 50% #B7B6A6, 65% #B19584, 80% #9A9185, 100% #DCE3E2\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"amalthea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 2,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"io\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.4,\n          \"rx\": 15,\n          \"ry\": 15,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"europa\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.2,\n          \"rx\": 24,\n          \"ry\": 22,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ganymede\",\n          \"color\": \"radialGradient: 0% #6B6D60, 50% #B4A777 0.5, 100% #6B6D60\",\n          \"r\": 2,\n          \"rx\": 36,\n          \"ry\": 35,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"callisto\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.9,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"saturn\",\n      \"r\": 1.9,\n      \"rx\": 50,\n      \"ry\": 48,\n      \"dur\": 150,\n      \"color\": \"linearGradient: 0% #6B6D60, 15% #968F6C, 30% #A99E6D, 50% #B4A777, 70% #A99E6D, 85% #968F6C, 100% #6B6D60\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"tethys\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 8,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"dione\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 12,\n          \"ry\": 12,\n          \"dur\": 12,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"rhea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.6,\n          \"rx\": 15,\n          \"ry\": 14,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titan\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 19,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"iapetus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.5,\n          \"rx\": 60,\n          \"ry\": 58,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"uranus\",\n      \"r\": 1.4,\n      \"rx\": 60,\n      \"ry\": 54,\n      \"dur\": 300,\n      \"color\": \"#D0E5E6\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ariel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 21,\n          \"ry\": 20,\n          \"dur\": 10,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"umbriel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 26,\n          \"ry\": 25,\n          \"dur\": 20,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titania\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 48,\n          \"ry\": 47,\n          \"dur\": 40,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"oberon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.8,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"neptune\",\n      \"r\": 1.4,\n      \"rx\": 75,\n      \"ry\": 72,\n      \"dur\": 600,\n      \"color\": \"#A3BDCA\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"proteus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.3,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"triton\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 13,\n          \"ry\": 11,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"nereid\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 60,\n          \"ry\": 14,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    }\n  ]\n}\n``````common/System.scss\n@use './config';\n\n.system {\n  width: 100%;\n  height: 100%;\n}\n``````common/config.scss\n$color: white;\n$bgColor: black;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vw;\n  overflow: hidden;\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Solar</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <svg class=\"system\" viewBox=\"0 0 160 160\">\n        <defs id=\"systemDefs\"></defs>\n        <g id=\"systemRoot\"></g>\n      </svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport data from './assets/data.json' assert { type: 'json' };\n\nconst parseGradient = (color) => {\n  const gradientRegex = /^(linearGradient|radialGradient):\\s*(.*)$/i;\n  const match = color.match(gradientRegex);\n  if (!match) return null;\n\n  const [, type, stopsPart] = match;\n  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);\n\n  const parsedStops = stops.map((stop) => {\n    const parts = stop.split(/\\s+/).filter(Boolean);\n    const [offset, stopColor, stopOpacity] = parts;\n    return {\n      offset,\n      'stop-color': stopColor,\n      'stop-opacity': stopOpacity ?? '1',\n    };\n  });\n\n  return {\n    type,\n    stops: parsedStops,\n  };\n};\n\nconst createGradient = (svgNS, defs, name, color) => {\n  const parsed = parseGradient(color);\n  if (!parsed) return null;\n\n  const gradientId = `gradient-${name}`;\n  let gradientEl;\n\n  if (parsed.type === 'linearGradient') {\n    gradientEl = document.createElementNS(svgNS, 'linearGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('x1', '0%');\n    gradientEl.setAttribute('y1', '0%');\n    gradientEl.setAttribute('x2', '0%');\n    gradientEl.setAttribute('y2', '100%');\n  } else {\n    gradientEl = document.createElementNS(svgNS, 'radialGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('cx', '50%');\n    gradientEl.setAttribute('cy', '50%');\n    gradientEl.setAttribute('r', '50%');\n  }\n\n  parsed.stops.forEach((stopDef) => {\n    const stopEl = document.createElementNS(svgNS, 'stop');\n    Object.entries(stopDef).forEach(([key, value]) => {\n      stopEl.setAttribute(key, value);\n    });\n    gradientEl.appendChild(stopEl);\n  });\n\n  defs.appendChild(gradientEl);\n  return `url(#${gradientId})`;\n};\n\nconst clearSystem = (systemRoot, systemDefs) => {\n  while (systemRoot.firstChild) {\n    systemRoot.removeChild(systemRoot.firstChild);\n  }\n  while (systemDefs.firstChild) {\n    systemDefs.removeChild(systemDefs.firstChild);\n  }\n};\n\nconst createOrbitPath = (svgNS, parentGroup, body, cx, cy) => {\n  const orbit = document.createElementNS(svgNS, 'path');\n  orbit.setAttribute('id', `orbit_${body.name}`);\n  orbit.setAttribute('class', 'orbit');\n\n  const rx = body.rx;\n  const ry = body.ry;\n\n  const d = [\n    `M ${cx + rx} ${cy}`,\n    `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,\n    `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,\n  ].join(' ');\n\n  orbit.setAttribute('d', d);\n  orbit.setAttribute('fill', 'none');\n  orbit.setAttribute('stroke', 'white');\n  orbit.setAttribute('stroke-width', '0.1');\n\n  parentGroup.appendChild(orbit);\n};\n\nconst createBodyCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, onClick) => {\n  const planet = document.createElementNS(svgNS, 'circle');\n  planet.setAttribute('class', `${body.type} ${body.name}`);\n\n  const radius = Math.max(body.r, minRadius);\n  planet.setAttribute('r', String(radius));\n\n  let planetFill = body.color;\n\n  if (typeof body.color === 'string') {\n    const gradientMatch = parseGradient(body.color);\n    if (gradientMatch) {\n      planetFill = `url(#gradient-${body.name})`;\n      if (!document.getElementById(`gradient-${body.name}`)) {\n        createGradient(svgNS, systemDefs, body.name, body.color);\n      }\n    }\n  }\n\n  planet.setAttribute('fill', planetFill ?? body.color);\n\n  if (onClick) {\n    planet.style.cursor = 'pointer';\n    planet.addEventListener('click', (event) => {\n      event.stopPropagation();\n      onClick(body);\n    });\n  }\n\n  planet.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n  });\n\n  planet.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n  });\n\n  return planet;\n};\n\nconst createAnimateMotion = (svgNS, body) => {\n  const animateMotion = document.createElementNS(svgNS, 'animateMotion');\n  animateMotion.setAttribute('dur', `${body.dur}s`);\n  animateMotion.setAttribute('repeatCount', 'indefinite');\n\n  const mpath = document.createElementNS(svgNS, 'mpath');\n  mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);\n  animateMotion.appendChild(mpath);\n\n  return animateMotion;\n};\n\nconst renderStarPlanets = (svgNS, systemRoot, systemDefs, animateMotionElements) => {\n  clearSystem(systemRoot, systemDefs);\n\n  const star = document.createElementNS(svgNS, 'circle');\n  star.setAttribute('class', data.name);\n  star.setAttribute('cx', '80');\n  star.setAttribute('cy', '80');\n  star.setAttribute('r', String(data.r));\n\n  let starFill = data.color;\n\n  if (typeof data.color === 'string') {\n    const gradientMatch = parseGradient(data.color);\n    if (gradientMatch) {\n      starFill = `url(#gradient-${data.name})`;\n      if (!document.getElementById(`gradient-${data.name}`)) {\n        createGradient(svgNS, systemDefs, data.name, data.color);\n      }\n    }\n  }\n\n  star.setAttribute('fill', starFill ?? data.color);\n\n  systemRoot.appendChild(star);\n\n  data.bodies.forEach((body) => {\n    createOrbitPath(svgNS, systemRoot, body, 80, 80);\n\n    const planet = createBodyCircle(\n      svgNS,\n      systemDefs,\n      body,\n      body.r,\n      animateMotionElements,\n      (clickedBody) => {\n        renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, clickedBody);\n      }\n    );\n\n    const animateMotion = createAnimateMotion(svgNS, body);\n    planet.appendChild(animateMotion);\n    systemRoot.appendChild(planet);\n    animateMotionElements.push(animateMotion);\n  });\n};\n\nconst renderPlanetSatellites = (svgNS, systemRoot, systemDefs, animateMotionElements, planetData) => {\n  clearSystem(systemRoot, systemDefs);\n  animateMotionElements.length = 0;\n\n  const cx = 80;\n  const cy = 80;\n  const minPlanetRadius = 8;\n\n  const planet = document.createElementNS(svgNS, 'circle');\n  planet.setAttribute('class', `planet ${planetData.name}`);\n  planet.setAttribute('cx', String(cx));\n  planet.setAttribute('cy', String(cy));\n\n  const radius = Math.max(planetData.r, minPlanetRadius);\n  planet.setAttribute('r', String(radius));\n\n  let planetFill = planetData.color;\n\n  if (typeof planetData.color === 'string') {\n    const gradientMatch = parseGradient(planetData.color);\n    if (gradientMatch) {\n      planetFill = `url(#gradient-${planetData.name})`;\n      if (!document.getElementById(`gradient-${planetData.name}`)) {\n        createGradient(svgNS, systemDefs, planetData.name, planetData.color);\n      }\n    }\n  }\n\n  planet.setAttribute('fill', planetFill ?? planetData.color);\n\n  systemRoot.appendChild(planet);\n\n  planetData.bodies.forEach((satellite) => {\n    createOrbitPath(svgNS, systemRoot, satellite, cx, cy);\n\n    const satCircle = createBodyCircle(\n      svgNS,\n      systemDefs,\n      satellite,\n      satellite.r,\n      animateMotionElements,\n      null\n    );\n\n    const animateMotion = createAnimateMotion(svgNS, satellite);\n    satCircle.appendChild(animateMotion);\n    systemRoot.appendChild(satCircle);\n    animateMotionElements.push(animateMotion);\n  });\n};\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const systemRoot = document.getElementById('systemRoot');\n  const systemDefs = document.getElementById('systemDefs');\n  if (!systemRoot || !systemDefs) return;\n\n  const svgNS = 'http://www.w3.org/2000/svg';\n\n  const animateMotionElements = [];\n\n  renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements);\n});\n``````index.scss\n@use './common/config';\n@use './common/System';\n```Make all satellites revolve around the planet along the orbit path with an orbital period of `dur` seconds. When the mouse hovers over a satellite, stop all satellites' revolution; otherwise, restore the revolution. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
index.js
import data from './assets/data.json' assert { type: 'json' };

const parseGradient = (color) => {
  const gradientRegex = /^(linearGradient|radialGradient):\s*(.*)$/i;
  const match = color.match(gradientRegex);
  if (!match) return null;

  const [, type, stopsPart] = match;
  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);

  const parsedStops = stops.map((stop) => {
    const parts = stop.split(/\s+/).filter(Boolean);
    const [offset, stopColor, stopOpacity] = parts;
    return {
      offset,
      'stop-color': stopColor,
      'stop-opacity': stopOpacity ?? '1',
    };
  });

  return {
    type,
    stops: parsedStops,
  };
};

const createGradient = (svgNS, defs, name, color) => {
  const parsed = parseGradient(color);
  if (!parsed) return null;

  const gradientId = `gradient-${name}`;
  let gradientEl;

  if (parsed.type === 'linearGradient') {
    gradientEl = document.createElementNS(svgNS, 'linearGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('x1', '0%');
    gradientEl.setAttribute('y1', '0%');
    gradientEl.setAttribute('x2', '0%');
    gradientEl.setAttribute('y2', '100%');
  } else {
    gradientEl = document.createElementNS(svgNS, 'radialGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('cx', '50%');
    gradientEl.setAttribute('cy', '50%');
    gradientEl.setAttribute('r', '50%');
  }

  parsed.stops.forEach((stopDef) => {
    const stopEl = document.createElementNS(svgNS, 'stop');
    Object.entries(stopDef).forEach(([key, value]) => {
      stopEl.setAttribute(key, value);
    });
    gradientEl.appendChild(stopEl);
  });

  defs.appendChild(gradientEl);
  return `url(#${gradientId})`;
};

const clearSystem = (systemRoot, systemDefs) => {
  while (systemRoot.firstChild) {
    systemRoot.removeChild(systemRoot.firstChild);
  }
  while (systemDefs.firstChild) {
    systemDefs.removeChild(systemDefs.firstChild);
  }
};

const createOrbitPath = (svgNS, parentGroup, body, cx, cy) => {
  const orbit = document.createElementNS(svgNS, 'path');
  orbit.setAttribute('id', `orbit_${body.name}`);
  orbit.setAttribute('class', 'orbit');

  const rx = body.rx;
  const ry = body.ry;

  const d = [
    `M ${cx + rx} ${cy}`,
    `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,
    `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,
  ].join(' ');

  orbit.setAttribute('d', d);
  orbit.setAttribute('fill', 'none');
  orbit.setAttribute('stroke', 'white');
  orbit.setAttribute('stroke-width', '0.1');

  parentGroup.appendChild(orbit);
};

const createBodyCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, onClick) => {
  const planet = document.createElementNS(svgNS, 'circle');
  planet.setAttribute('class', `${body.type} ${body.name}`);

  const radius = Math.max(body.r, minRadius);
  planet.setAttribute('r', String(radius));

  let planetFill = body.color;

  if (typeof body.color === 'string') {
    const gradientMatch = parseGradient(body.color);
    if (gradientMatch) {
      planetFill = `url(#gradient-${body.name})`;
      if (!document.getElementById(`gradient-${body.name}`)) {
        createGradient(svgNS, systemDefs, body.name, body.color);
      }
    }
  }

  planet.setAttribute('fill', planetFill ?? body.color);

  if (onClick) {
    planet.style.cursor = 'pointer';
    planet.addEventListener('click', (event) => {
      event.stopPropagation();
      onClick(body);
    });
  }

  planet.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
  });

  planet.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
  });

  return planet;
};

const createSatelliteCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements) => {
  const satellite = document.createElementNS(svgNS, 'circle');
  satellite.setAttribute('class', `${body.type} ${body.name}`);

  const radius = Math.max(body.r, minRadius);
  satellite.setAttribute('r', String(radius));

  let satelliteFill = body.color;

  if (typeof body.color === 'string') {
    const gradientMatch = parseGradient(body.color);
    if (gradientMatch) {
      satelliteFill = `url(#gradient-${body.name})`;
      if (!document.getElementById(`gradient-${body.name}`)) {
        createGradient(svgNS, systemDefs, body.name, body.color);
      }
    }
  }

  satellite.setAttribute('fill', satelliteFill ?? body.color);

  satellite.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
  });

  satellite.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
  });

  return satellite;
};

const createAnimateMotion = (svgNS, body) => {
  const animateMotion = document.createElementNS(svgNS, 'animateMotion');
  animateMotion.setAttribute('dur', `${body.dur}s`);
  animateMotion.setAttribute('repeatCount', 'indefinite');

  const mpath = document.createElementNS(svgNS, 'mpath');
  mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);
  animateMotion.appendChild(mpath);

  return animateMotion;
};

const renderStarPlanets = (svgNS, systemRoot, systemDefs, animateMotionElements) => {
  clearSystem(systemRoot, systemDefs);

  const star = document.createElementNS(svgNS, 'circle');
  star.setAttribute('class', data.name);
  star.setAttribute('cx', '80');
  star.setAttribute('cy', '80');
  star.setAttribute('r', String(data.r));

  let starFill = data.color;

  if (typeof data.color === 'string') {
    const gradientMatch = parseGradient(data.color);
    if (gradientMatch) {
      starFill = `url(#gradient-${data.name})`;
      if (!document.getElementById(`gradient-${data.name}`)) {
        createGradient(svgNS, systemDefs, data.name, data.color);
      }
    }
  }

  star.setAttribute('fill', starFill ?? data.color);

  systemRoot.appendChild(star);

  data.bodies.forEach((body) => {
    createOrbitPath(svgNS, systemRoot, body, 80, 80);

    const planet = createBodyCircle(
      svgNS,
      systemDefs,
      body,
      body.r,
      animateMotionElements,
      (clickedBody) => {
        renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, clickedBody);
      }
    );

    const animateMotion = createAnimateMotion(svgNS, body);
    planet.appendChild(animateMotion);
    systemRoot.appendChild(planet);
    animateMotionElements.push(animateMotion);
  });
};

const renderPlanetSatellites = (svgNS, systemRoot, systemDefs, animateMotionElements, planetData) => {
  clearSystem(systemRoot, systemDefs);
  animateMotionElements.length = 0;

  const cx = 80;
  const cy = 80;
  const minPlanetRadius = 8;

  const planet = document.createElementNS(svgNS, 'circle');
  planet.setAttribute('class', `planet ${planetData.name}`);
  planet.setAttribute('cx', String(cx));
  planet.setAttribute('cy', String(cy));

  const radius = Math.max(planetData.r, minPlanetRadius);
  planet.setAttribute('r', String(radius));

  let planetFill = planetData.color;

  if (typeof planetData.color === 'string') {
    const gradientMatch = parseGradient(planetData.color);
    if (gradientMatch) {
      planetFill = `url(#gradient-${planetData.name})`;
      if (!document.getElementById(`gradient-${planetData.name}`)) {
        createGradient(svgNS, systemDefs, planetData.name, planetData.color);
      }
    }
  }

  planet.setAttribute('fill', planetFill ?? planetData.color);

  systemRoot.appendChild(planet);

  planetData.bodies.forEach((satellite) => {
    createOrbitPath(svgNS, systemRoot, satellite, cx, cy);

    const satCircle = createSatelliteCircle(
      svgNS,
      systemDefs,
      satellite,
      satellite.r,
      animateMotionElements
    );

    const animateMotion = createAnimateMotion(svgNS, satellite);
    satCircle.appendChild(animateMotion);
    systemRoot.appendChild(satCircle);
    animateMotionElements.push(animateMotion);
  });
};

document.addEventListener('DOMContentLoaded', () => {
  const systemRoot = document.getElementById('systemRoot');
  const systemDefs = document.getElementById('systemDefs');
  if (!systemRoot || !systemDefs) return;

  const svgNS = 'http://www.w3.org/2000/svg';

  const animateMotionElements = [];

  renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements);
});
```
# task-10 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints\n\n### MUST DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n### MUST NOT DO\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Key Patterns with Examples\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n## Output Templates\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```assets/bg.png\n<Binary content...>\n``````assets/data.json\n{\n  \"type\": \"star\",\n  \"name\": \"sun\",\n  \"color\": \"#ffff00\",\n  \"r\": 8,\n  \"bodies\": [\n    {\n      \"type\": \"planet\",\n      \"name\": \"mercury\",\n      \"r\": 0.4,\n      \"rx\": 13,\n      \"ry\": 9,\n      \"dur\": 15,\n      \"color\": \"#908B8C\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"venus\",\n      \"r\": 0.9,\n      \"rx\": 17,\n      \"ry\": 17,\n      \"dur\": 36,\n      \"color\": \"#E9E7DF\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"earth\",\n      \"r\": 1,\n      \"rx\": 20,\n      \"ry\": 19,\n      \"dur\": 60,\n      \"color\": \"#4C658B\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"moon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"mars\",\n      \"r\": 0.6,\n      \"rx\": 25,\n      \"ry\": 20,\n      \"dur\": 90,\n      \"color\": \"#D29F71\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"phobos\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"deimos\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 40,\n          \"ry\": 39,\n          \"dur\": 14,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"jupiter\",\n      \"r\": 2,\n      \"rx\": 40,\n      \"ry\": 36,\n      \"dur\": 100,\n      \"color\": \"linearGradient: 0% #9A9185, 20% #DCE3E2, 35% #B19584, 50% #B7B6A6, 65% #B19584, 80% #9A9185, 100% #DCE3E2\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"amalthea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 2,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"io\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.4,\n          \"rx\": 15,\n          \"ry\": 15,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"europa\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.2,\n          \"rx\": 24,\n          \"ry\": 22,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ganymede\",\n          \"color\": \"radialGradient: 0% #6B6D60, 50% #B4A777 0.5, 100% #6B6D60\",\n          \"r\": 2,\n          \"rx\": 36,\n          \"ry\": 35,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"callisto\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.9,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"saturn\",\n      \"r\": 1.9,\n      \"rx\": 50,\n      \"ry\": 48,\n      \"dur\": 150,\n      \"color\": \"linearGradient: 0% #6B6D60, 15% #968F6C, 30% #A99E6D, 50% #B4A777, 70% #A99E6D, 85% #968F6C, 100% #6B6D60\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"tethys\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 8,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"dione\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 12,\n          \"ry\": 12,\n          \"dur\": 12,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"rhea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.6,\n          \"rx\": 15,\n          \"ry\": 14,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titan\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 19,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"iapetus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.5,\n          \"rx\": 60,\n          \"ry\": 58,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"uranus\",\n      \"r\": 1.4,\n      \"rx\": 60,\n      \"ry\": 54,\n      \"dur\": 300,\n      \"color\": \"#D0E5E6\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ariel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 21,\n          \"ry\": 20,\n          \"dur\": 10,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"umbriel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 26,\n          \"ry\": 25,\n          \"dur\": 20,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titania\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 48,\n          \"ry\": 47,\n          \"dur\": 40,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"oberon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.8,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"neptune\",\n      \"r\": 1.4,\n      \"rx\": 75,\n      \"ry\": 72,\n      \"dur\": 600,\n      \"color\": \"#A3BDCA\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"proteus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.3,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"triton\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 13,\n          \"ry\": 11,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"nereid\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 60,\n          \"ry\": 14,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    }\n  ]\n}\n``````common/System.scss\n@use './config';\n\n.system {\n  width: 100%;\n  height: 100%;\n}\n``````common/config.scss\n$color: white;\n$bgColor: black;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vw;\n  overflow: hidden;\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Solar</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <svg class=\"system\" viewBox=\"0 0 160 160\">\n        <defs id=\"systemDefs\"></defs>\n        <g id=\"systemRoot\"></g>\n      </svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport data from './assets/data.json' assert { type: 'json' };\n\nconst parseGradient = (color) => {\n  const gradientRegex = /^(linearGradient|radialGradient):\\s*(.*)$/i;\n  const match = color.match(gradientRegex);\n  if (!match) return null;\n\n  const [, type, stopsPart] = match;\n  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);\n\n  const parsedStops = stops.map((stop) => {\n    const parts = stop.split(/\\s+/).filter(Boolean);\n    const [offset, stopColor, stopOpacity] = parts;\n    return {\n      offset,\n      'stop-color': stopColor,\n      'stop-opacity': stopOpacity ?? '1',\n    };\n  });\n\n  return {\n    type,\n    stops: parsedStops,\n  };\n};\n\nconst createGradient = (svgNS, defs, name, color) => {\n  const parsed = parseGradient(color);\n  if (!parsed) return null;\n\n  const gradientId = `gradient-${name}`;\n  let gradientEl;\n\n  if (parsed.type === 'linearGradient') {\n    gradientEl = document.createElementNS(svgNS, 'linearGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('x1', '0%');\n    gradientEl.setAttribute('y1', '0%');\n    gradientEl.setAttribute('x2', '0%');\n    gradientEl.setAttribute('y2', '100%');\n  } else {\n    gradientEl = document.createElementNS(svgNS, 'radialGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('cx', '50%');\n    gradientEl.setAttribute('cy', '50%');\n    gradientEl.setAttribute('r', '50%');\n  }\n\n  parsed.stops.forEach((stopDef) => {\n    const stopEl = document.createElementNS(svgNS, 'stop');\n    Object.entries(stopDef).forEach(([key, value]) => {\n      stopEl.setAttribute(key, value);\n    });\n    gradientEl.appendChild(stopEl);\n  });\n\n  defs.appendChild(gradientEl);\n  return `url(#${gradientId})`;\n};\n\nconst clearSystem = (systemRoot, systemDefs) => {\n  while (systemRoot.firstChild) {\n    systemRoot.removeChild(systemRoot.firstChild);\n  }\n  while (systemDefs.firstChild) {\n    systemDefs.removeChild(systemDefs.firstChild);\n  }\n};\n\nconst createOrbitPath = (svgNS, parentGroup, body, cx, cy) => {\n  const orbit = document.createElementNS(svgNS, 'path');\n  orbit.setAttribute('id', `orbit_${body.name}`);\n  orbit.setAttribute('class', 'orbit');\n\n  const rx = body.rx;\n  const ry = body.ry;\n\n  const d = [\n    `M ${cx + rx} ${cy}`,\n    `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,\n    `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,\n  ].join(' ');\n\n  orbit.setAttribute('d', d);\n  orbit.setAttribute('fill', 'none');\n  orbit.setAttribute('stroke', 'white');\n  orbit.setAttribute('stroke-width', '0.1');\n\n  parentGroup.appendChild(orbit);\n};\n\nconst createBodyCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, onClick) => {\n  const planet = document.createElementNS(svgNS, 'circle');\n  planet.setAttribute('class', `${body.type} ${body.name}`);\n\n  const radius = Math.max(body.r, minRadius);\n  planet.setAttribute('r', String(radius));\n\n  let planetFill = body.color;\n\n  if (typeof body.color === 'string') {\n    const gradientMatch = parseGradient(body.color);\n    if (gradientMatch) {\n      planetFill = `url(#gradient-${body.name})`;\n      if (!document.getElementById(`gradient-${body.name}`)) {\n        createGradient(svgNS, systemDefs, body.name, body.color);\n      }\n    }\n  }\n\n  planet.setAttribute('fill', planetFill ?? body.color);\n\n  if (onClick) {\n    planet.style.cursor = 'pointer';\n    planet.addEventListener('click', (event) => {\n      event.stopPropagation();\n      onClick(body);\n    });\n  }\n\n  planet.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n  });\n\n  planet.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n  });\n\n  return planet;\n};\n\nconst createSatelliteCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements) => {\n  const satellite = document.createElementNS(svgNS, 'circle');\n  satellite.setAttribute('class', `${body.type} ${body.name}`);\n\n  const radius = Math.max(body.r, minRadius);\n  satellite.setAttribute('r', String(radius));\n\n  let satelliteFill = body.color;\n\n  if (typeof body.color === 'string') {\n    const gradientMatch = parseGradient(body.color);\n    if (gradientMatch) {\n      satelliteFill = `url(#gradient-${body.name})`;\n      if (!document.getElementById(`gradient-${body.name}`)) {\n        createGradient(svgNS, systemDefs, body.name, body.color);\n      }\n    }\n  }\n\n  satellite.setAttribute('fill', satelliteFill ?? body.color);\n\n  satellite.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n  });\n\n  satellite.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n  });\n\n  return satellite;\n};\n\nconst createAnimateMotion = (svgNS, body) => {\n  const animateMotion = document.createElementNS(svgNS, 'animateMotion');\n  animateMotion.setAttribute('dur', `${body.dur}s`);\n  animateMotion.setAttribute('repeatCount', 'indefinite');\n\n  const mpath = document.createElementNS(svgNS, 'mpath');\n  mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);\n  animateMotion.appendChild(mpath);\n\n  return animateMotion;\n};\n\nconst renderStarPlanets = (svgNS, systemRoot, systemDefs, animateMotionElements) => {\n  clearSystem(systemRoot, systemDefs);\n\n  const star = document.createElementNS(svgNS, 'circle');\n  star.setAttribute('class', data.name);\n  star.setAttribute('cx', '80');\n  star.setAttribute('cy', '80');\n  star.setAttribute('r', String(data.r));\n\n  let starFill = data.color;\n\n  if (typeof data.color === 'string') {\n    const gradientMatch = parseGradient(data.color);\n    if (gradientMatch) {\n      starFill = `url(#gradient-${data.name})`;\n      if (!document.getElementById(`gradient-${data.name}`)) {\n        createGradient(svgNS, systemDefs, data.name, data.color);\n      }\n    }\n  }\n\n  star.setAttribute('fill', starFill ?? data.color);\n\n  systemRoot.appendChild(star);\n\n  data.bodies.forEach((body) => {\n    createOrbitPath(svgNS, systemRoot, body, 80, 80);\n\n    const planet = createBodyCircle(\n      svgNS,\n      systemDefs,\n      body,\n      body.r,\n      animateMotionElements,\n      (clickedBody) => {\n        renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, clickedBody);\n      }\n    );\n\n    const animateMotion = createAnimateMotion(svgNS, body);\n    planet.appendChild(animateMotion);\n    systemRoot.appendChild(planet);\n    animateMotionElements.push(animateMotion);\n  });\n};\n\nconst renderPlanetSatellites = (svgNS, systemRoot, systemDefs, animateMotionElements, planetData) => {\n  clearSystem(systemRoot, systemDefs);\n  animateMotionElements.length = 0;\n\n  const cx = 80;\n  const cy = 80;\n  const minPlanetRadius = 8;\n\n  const planet = document.createElementNS(svgNS, 'circle');\n  planet.setAttribute('class', `planet ${planetData.name}`);\n  planet.setAttribute('cx', String(cx));\n  planet.setAttribute('cy', String(cy));\n\n  const radius = Math.max(planetData.r, minPlanetRadius);\n  planet.setAttribute('r', String(radius));\n\n  let planetFill = planetData.color;\n\n  if (typeof planetData.color === 'string') {\n    const gradientMatch = parseGradient(planetData.color);\n    if (gradientMatch) {\n      planetFill = `url(#gradient-${planetData.name})`;\n      if (!document.getElementById(`gradient-${planetData.name}`)) {\n        createGradient(svgNS, systemDefs, planetData.name, planetData.color);\n      }\n    }\n  }\n\n  planet.setAttribute('fill', planetFill ?? planetData.color);\n\n  systemRoot.appendChild(planet);\n\n  planetData.bodies.forEach((satellite) => {\n    createOrbitPath(svgNS, systemRoot, satellite, cx, cy);\n\n    const satCircle = createSatelliteCircle(\n      svgNS,\n      systemDefs,\n      satellite,\n      satellite.r,\n      animateMotionElements\n    );\n\n    const animateMotion = createAnimateMotion(svgNS, satellite);\n    satCircle.appendChild(animateMotion);\n    systemRoot.appendChild(satCircle);\n    animateMotionElements.push(animateMotion);\n  });\n};\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const systemRoot = document.getElementById('systemRoot');\n  const systemDefs = document.getElementById('systemDefs');\n  if (!systemRoot || !systemDefs) return;\n\n  const svgNS = 'http://www.w3.org/2000/svg';\n\n  const animateMotionElements = [];\n\n  renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements);\n});\n``````index.scss\n@use './common/config';\n@use './common/System';\n```Press key 'Escape' in `planet-satellites` to jump to `star-planets`. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
index.js
import data from './assets/data.json' assert { type: 'json' };

const parseGradient = (color) => {
  const gradientRegex = /^(linearGradient|radialGradient):\s*(.*)$/i;
  const match = color.match(gradientRegex);
  if (!match) return null;

  const [, type, stopsPart] = match;
  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);

  const parsedStops = stops.map((stop) => {
    const parts = stop.split(/\s+/).filter(Boolean);
    const [offset, stopColor, stopOpacity] = parts;
    return {
      offset,
      'stop-color': stopColor,
      'stop-opacity': stopOpacity ?? '1',
    };
  });

  return {
    type,
    stops: parsedStops,
  };
};

const createGradient = (svgNS, defs, name, color) => {
  const parsed = parseGradient(color);
  if (!parsed) return null;

  const gradientId = `gradient-${name}`;
  let gradientEl;

  if (parsed.type === 'linearGradient') {
    gradientEl = document.createElementNS(svgNS, 'linearGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('x1', '0%');
    gradientEl.setAttribute('y1', '0%');
    gradientEl.setAttribute('x2', '0%');
    gradientEl.setAttribute('y2', '100%');
  } else {
    gradientEl = document.createElementNS(svgNS, 'radialGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('cx', '50%');
    gradientEl.setAttribute('cy', '50%');
    gradientEl.setAttribute('r', '50%');
  }

  parsed.stops.forEach((stopDef) => {
    const stopEl = document.createElementNS(svgNS, 'stop');
    Object.entries(stopDef).forEach(([key, value]) => {
      stopEl.setAttribute(key, value);
    });
    gradientEl.appendChild(stopEl);
  });

  defs.appendChild(gradientEl);
  return `url(#${gradientId})`;
};

const clearSystem = (systemRoot, systemDefs) => {
  while (systemRoot.firstChild) {
    systemRoot.removeChild(systemRoot.firstChild);
  }
  while (systemDefs.firstChild) {
    systemDefs.removeChild(systemDefs.firstChild);
  }
};

const createOrbitPath = (svgNS, parentGroup, body, cx, cy) => {
  const orbit = document.createElementNS(svgNS, 'path');
  orbit.setAttribute('id', `orbit_${body.name}`);
  orbit.setAttribute('class', 'orbit');

  const rx = body.rx;
  const ry = body.ry;

  const d = [
    `M ${cx + rx} ${cy}`,
    `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,
    `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,
  ].join(' ');

  orbit.setAttribute('d', d);
  orbit.setAttribute('fill', 'none');
  orbit.setAttribute('stroke', 'white');
  orbit.setAttribute('stroke-width', '0.1');

  parentGroup.appendChild(orbit);
};

const createBodyCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, onClick) => {
  const planet = document.createElementNS(svgNS, 'circle');
  planet.setAttribute('class', `${body.type} ${body.name}`);

  const radius = Math.max(body.r, minRadius);
  planet.setAttribute('r', String(radius));

  let planetFill = body.color;

  if (typeof body.color === 'string') {
    const gradientMatch = parseGradient(body.color);
    if (gradientMatch) {
      planetFill = `url(#gradient-${body.name})`;
      if (!document.getElementById(`gradient-${body.name}`)) {
        createGradient(svgNS, systemDefs, body.name, body.color);
      }
    }
  }

  planet.setAttribute('fill', planetFill ?? body.color);

  if (onClick) {
    planet.style.cursor = 'pointer';
    planet.addEventListener('click', (event) => {
      event.stopPropagation();
      onClick(body);
    });
  }

  planet.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
  });

  planet.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
  });

  return planet;
};

const createSatelliteCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements) => {
  const satellite = document.createElementNS(svgNS, 'circle');
  satellite.setAttribute('class', `${body.type} ${body.name}`);

  const radius = Math.max(body.r, minRadius);
  satellite.setAttribute('r', String(radius));

  let satelliteFill = body.color;

  if (typeof body.color === 'string') {
    const gradientMatch = parseGradient(body.color);
    if (gradientMatch) {
      satelliteFill = `url(#gradient-${body.name})`;
      if (!document.getElementById(`gradient-${body.name}`)) {
        createGradient(svgNS, systemDefs, body.name, body.color);
      }
    }
  }

  satellite.setAttribute('fill', satelliteFill ?? body.color);

  satellite.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
  });

  satellite.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
  });

  return satellite;
};

const createAnimateMotion = (svgNS, body) => {
  const animateMotion = document.createElementNS(svgNS, 'animateMotion');
  animateMotion.setAttribute('dur', `${body.dur}s`);
  animateMotion.setAttribute('repeatCount', 'indefinite');

  const mpath = document.createElementNS(svgNS, 'mpath');
  mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);
  animateMotion.appendChild(mpath);

  return animateMotion;
};

const renderStarPlanets = (svgNS, systemRoot, systemDefs, animateMotionElements) => {
  clearSystem(systemRoot, systemDefs);

  const star = document.createElementNS(svgNS, 'circle');
  star.setAttribute('class', data.name);
  star.setAttribute('cx', '80');
  star.setAttribute('cy', '80');
  star.setAttribute('r', String(data.r));

  let starFill = data.color;

  if (typeof data.color === 'string') {
    const gradientMatch = parseGradient(data.color);
    if (gradientMatch) {
      starFill = `url(#gradient-${data.name})`;
      if (!document.getElementById(`gradient-${data.name}`)) {
        createGradient(svgNS, systemDefs, data.name, data.color);
      }
    }
  }

  star.setAttribute('fill', starFill ?? data.color);

  systemRoot.appendChild(star);

  data.bodies.forEach((body) => {
    createOrbitPath(svgNS, systemRoot, body, 80, 80);

    const planet = createBodyCircle(
      svgNS,
      systemDefs,
      body,
      body.r,
      animateMotionElements,
      (clickedBody) => {
        renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, clickedBody);
      }
    );

    const animateMotion = createAnimateMotion(svgNS, body);
    planet.appendChild(animateMotion);
    systemRoot.appendChild(planet);
    animateMotionElements.push(animateMotion);
  });
};

const renderPlanetSatellites = (svgNS, systemRoot, systemDefs, animateMotionElements, planetData) => {
  clearSystem(systemRoot, systemDefs);
  animateMotionElements.length = 0;

  const cx = 80;
  const cy = 80;
  const minPlanetRadius = 8;

  const planet = document.createElementNS(svgNS, 'circle');
  planet.setAttribute('class', `planet ${planetData.name}`);
  planet.setAttribute('cx', String(cx));
  planet.setAttribute('cy', String(cy));

  const radius = Math.max(planetData.r, minPlanetRadius);
  planet.setAttribute('r', String(radius));

  let planetFill = planetData.color;

  if (typeof planetData.color === 'string') {
    const gradientMatch = parseGradient(planetData.color);
    if (gradientMatch) {
      planetFill = `url(#gradient-${planetData.name})`;
      if (!document.getElementById(`gradient-${planetData.name}`)) {
        createGradient(svgNS, systemDefs, planetData.name, planetData.color);
      }
    }
  }

  planet.setAttribute('fill', planetFill ?? planetData.color);

  systemRoot.appendChild(planet);

  planetData.bodies.forEach((satellite) => {
    createOrbitPath(svgNS, systemRoot, satellite, cx, cy);

    const satCircle = createSatelliteCircle(
      svgNS,
      systemDefs,
      satellite,
      satellite.r,
      animateMotionElements
    );

    const animateMotion = createAnimateMotion(svgNS, satellite);
    satCircle.appendChild(animateMotion);
    systemRoot.appendChild(satCircle);
    animateMotionElements.push(animateMotion);
  });
};

document.addEventListener('DOMContentLoaded', () => {
  const systemRoot = document.getElementById('systemRoot');
  const systemDefs = document.getElementById('systemDefs');
  if (!systemRoot || !systemDefs) return;

  const svgNS = 'http://www.w3.org/2000/svg';

  const animateMotionElements = [];

  const handleKeyDown = (event) => {
    if (event.key === 'Escape') {
      renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements);
    }
  };

  document.addEventListener('keydown', handleKeyDown);

  renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements);
});
```
# task-10 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints\n\n### MUST DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n### MUST NOT DO\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Key Patterns with Examples\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n## Output Templates\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```assets/bg.png\n<Binary content...>\n``````assets/data.json\n{\n  \"type\": \"star\",\n  \"name\": \"sun\",\n  \"color\": \"#ffff00\",\n  \"r\": 8,\n  \"bodies\": [\n    {\n      \"type\": \"planet\",\n      \"name\": \"mercury\",\n      \"r\": 0.4,\n      \"rx\": 13,\n      \"ry\": 9,\n      \"dur\": 15,\n      \"color\": \"#908B8C\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"venus\",\n      \"r\": 0.9,\n      \"rx\": 17,\n      \"ry\": 17,\n      \"dur\": 36,\n      \"color\": \"#E9E7DF\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"earth\",\n      \"r\": 1,\n      \"rx\": 20,\n      \"ry\": 19,\n      \"dur\": 60,\n      \"color\": \"#4C658B\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"moon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"mars\",\n      \"r\": 0.6,\n      \"rx\": 25,\n      \"ry\": 20,\n      \"dur\": 90,\n      \"color\": \"#D29F71\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"phobos\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"deimos\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 40,\n          \"ry\": 39,\n          \"dur\": 14,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"jupiter\",\n      \"r\": 2,\n      \"rx\": 40,\n      \"ry\": 36,\n      \"dur\": 100,\n      \"color\": \"linearGradient: 0% #9A9185, 20% #DCE3E2, 35% #B19584, 50% #B7B6A6, 65% #B19584, 80% #9A9185, 100% #DCE3E2\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"amalthea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 2,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"io\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.4,\n          \"rx\": 15,\n          \"ry\": 15,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"europa\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.2,\n          \"rx\": 24,\n          \"ry\": 22,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ganymede\",\n          \"color\": \"radialGradient: 0% #6B6D60, 50% #B4A777 0.5, 100% #6B6D60\",\n          \"r\": 2,\n          \"rx\": 36,\n          \"ry\": 35,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"callisto\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.9,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"saturn\",\n      \"r\": 1.9,\n      \"rx\": 50,\n      \"ry\": 48,\n      \"dur\": 150,\n      \"color\": \"linearGradient: 0% #6B6D60, 15% #968F6C, 30% #A99E6D, 50% #B4A777, 70% #A99E6D, 85% #968F6C, 100% #6B6D60\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"tethys\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 8,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"dione\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 12,\n          \"ry\": 12,\n          \"dur\": 12,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"rhea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.6,\n          \"rx\": 15,\n          \"ry\": 14,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titan\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 19,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"iapetus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.5,\n          \"rx\": 60,\n          \"ry\": 58,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"uranus\",\n      \"r\": 1.4,\n      \"rx\": 60,\n      \"ry\": 54,\n      \"dur\": 300,\n      \"color\": \"#D0E5E6\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ariel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 21,\n          \"ry\": 20,\n          \"dur\": 10,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"umbriel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 26,\n          \"ry\": 25,\n          \"dur\": 20,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titania\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 48,\n          \"ry\": 47,\n          \"dur\": 40,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"oberon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.8,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"neptune\",\n      \"r\": 1.4,\n      \"rx\": 75,\n      \"ry\": 72,\n      \"dur\": 600,\n      \"color\": \"#A3BDCA\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"proteus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.3,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"triton\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 13,\n          \"ry\": 11,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"nereid\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 60,\n          \"ry\": 14,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    }\n  ]\n}\n``````common/System.scss\n@use './config';\n\n.system {\n  width: 100%;\n  height: 100%;\n}\n``````common/config.scss\n$color: white;\n$bgColor: black;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vw;\n  overflow: hidden;\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Solar</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <svg class=\"system\" viewBox=\"0 0 160 160\">\n        <defs id=\"systemDefs\"></defs>\n        <g id=\"systemRoot\"></g>\n      </svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport data from './assets/data.json' assert { type: 'json' };\n\nconst parseGradient = (color) => {\n  const gradientRegex = /^(linearGradient|radialGradient):\\s*(.*)$/i;\n  const match = color.match(gradientRegex);\n  if (!match) return null;\n\n  const [, type, stopsPart] = match;\n  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);\n\n  const parsedStops = stops.map((stop) => {\n    const parts = stop.split(/\\s+/).filter(Boolean);\n    const [offset, stopColor, stopOpacity] = parts;\n    return {\n      offset,\n      'stop-color': stopColor,\n      'stop-opacity': stopOpacity ?? '1',\n    };\n  });\n\n  return {\n    type,\n    stops: parsedStops,\n  };\n};\n\nconst createGradient = (svgNS, defs, name, color) => {\n  const parsed = parseGradient(color);\n  if (!parsed) return null;\n\n  const gradientId = `gradient-${name}`;\n  let gradientEl;\n\n  if (parsed.type === 'linearGradient') {\n    gradientEl = document.createElementNS(svgNS, 'linearGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('x1', '0%');\n    gradientEl.setAttribute('y1', '0%');\n    gradientEl.setAttribute('x2', '0%');\n    gradientEl.setAttribute('y2', '100%');\n  } else {\n    gradientEl = document.createElementNS(svgNS, 'radialGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('cx', '50%');\n    gradientEl.setAttribute('cy', '50%');\n    gradientEl.setAttribute('r', '50%');\n  }\n\n  parsed.stops.forEach((stopDef) => {\n    const stopEl = document.createElementNS(svgNS, 'stop');\n    Object.entries(stopDef).forEach(([key, value]) => {\n      stopEl.setAttribute(key, value);\n    });\n    gradientEl.appendChild(stopEl);\n  });\n\n  defs.appendChild(gradientEl);\n  return `url(#${gradientId})`;\n};\n\nconst clearSystem = (systemRoot, systemDefs) => {\n  while (systemRoot.firstChild) {\n    systemRoot.removeChild(systemRoot.firstChild);\n  }\n  while (systemDefs.firstChild) {\n    systemDefs.removeChild(systemDefs.firstChild);\n  }\n};\n\nconst createOrbitPath = (svgNS, parentGroup, body, cx, cy) => {\n  const orbit = document.createElementNS(svgNS, 'path');\n  orbit.setAttribute('id', `orbit_${body.name}`);\n  orbit.setAttribute('class', 'orbit');\n\n  const rx = body.rx;\n  const ry = body.ry;\n\n  const d = [\n    `M ${cx + rx} ${cy}`,\n    `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,\n    `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,\n  ].join(' ');\n\n  orbit.setAttribute('d', d);\n  orbit.setAttribute('fill', 'none');\n  orbit.setAttribute('stroke', 'white');\n  orbit.setAttribute('stroke-width', '0.1');\n\n  parentGroup.appendChild(orbit);\n};\n\nconst createBodyCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, onClick) => {\n  const planet = document.createElementNS(svgNS, 'circle');\n  planet.setAttribute('class', `${body.type} ${body.name}`);\n\n  const radius = Math.max(body.r, minRadius);\n  planet.setAttribute('r', String(radius));\n\n  let planetFill = body.color;\n\n  if (typeof body.color === 'string') {\n    const gradientMatch = parseGradient(body.color);\n    if (gradientMatch) {\n      planetFill = `url(#gradient-${body.name})`;\n      if (!document.getElementById(`gradient-${body.name}`)) {\n        createGradient(svgNS, systemDefs, body.name, body.color);\n      }\n    }\n  }\n\n  planet.setAttribute('fill', planetFill ?? body.color);\n\n  if (onClick) {\n    planet.style.cursor = 'pointer';\n    planet.addEventListener('click', (event) => {\n      event.stopPropagation();\n      onClick(body);\n    });\n  }\n\n  planet.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n  });\n\n  planet.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n  });\n\n  return planet;\n};\n\nconst createSatelliteCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements) => {\n  const satellite = document.createElementNS(svgNS, 'circle');\n  satellite.setAttribute('class', `${body.type} ${body.name}`);\n\n  const radius = Math.max(body.r, minRadius);\n  satellite.setAttribute('r', String(radius));\n\n  let satelliteFill = body.color;\n\n  if (typeof body.color === 'string') {\n    const gradientMatch = parseGradient(body.color);\n    if (gradientMatch) {\n      satelliteFill = `url(#gradient-${body.name})`;\n      if (!document.getElementById(`gradient-${body.name}`)) {\n        createGradient(svgNS, systemDefs, body.name, body.color);\n      }\n    }\n  }\n\n  satellite.setAttribute('fill', satelliteFill ?? body.color);\n\n  satellite.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n  });\n\n  satellite.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n  });\n\n  return satellite;\n};\n\nconst createAnimateMotion = (svgNS, body) => {\n  const animateMotion = document.createElementNS(svgNS, 'animateMotion');\n  animateMotion.setAttribute('dur', `${body.dur}s`);\n  animateMotion.setAttribute('repeatCount', 'indefinite');\n\n  const mpath = document.createElementNS(svgNS, 'mpath');\n  mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);\n  animateMotion.appendChild(mpath);\n\n  return animateMotion;\n};\n\nconst renderStarPlanets = (svgNS, systemRoot, systemDefs, animateMotionElements) => {\n  clearSystem(systemRoot, systemDefs);\n\n  const star = document.createElementNS(svgNS, 'circle');\n  star.setAttribute('class', data.name);\n  star.setAttribute('cx', '80');\n  star.setAttribute('cy', '80');\n  star.setAttribute('r', String(data.r));\n\n  let starFill = data.color;\n\n  if (typeof data.color === 'string') {\n    const gradientMatch = parseGradient(data.color);\n    if (gradientMatch) {\n      starFill = `url(#gradient-${data.name})`;\n      if (!document.getElementById(`gradient-${data.name}`)) {\n        createGradient(svgNS, systemDefs, data.name, data.color);\n      }\n    }\n  }\n\n  star.setAttribute('fill', starFill ?? data.color);\n\n  systemRoot.appendChild(star);\n\n  data.bodies.forEach((body) => {\n    createOrbitPath(svgNS, systemRoot, body, 80, 80);\n\n    const planet = createBodyCircle(\n      svgNS,\n      systemDefs,\n      body,\n      body.r,\n      animateMotionElements,\n      (clickedBody) => {\n        renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, clickedBody);\n      }\n    );\n\n    const animateMotion = createAnimateMotion(svgNS, body);\n    planet.appendChild(animateMotion);\n    systemRoot.appendChild(planet);\n    animateMotionElements.push(animateMotion);\n  });\n};\n\nconst renderPlanetSatellites = (svgNS, systemRoot, systemDefs, animateMotionElements, planetData) => {\n  clearSystem(systemRoot, systemDefs);\n  animateMotionElements.length = 0;\n\n  const cx = 80;\n  const cy = 80;\n  const minPlanetRadius = 8;\n\n  const planet = document.createElementNS(svgNS, 'circle');\n  planet.setAttribute('class', `planet ${planetData.name}`);\n  planet.setAttribute('cx', String(cx));\n  planet.setAttribute('cy', String(cy));\n\n  const radius = Math.max(planetData.r, minPlanetRadius);\n  planet.setAttribute('r', String(radius));\n\n  let planetFill = planetData.color;\n\n  if (typeof planetData.color === 'string') {\n    const gradientMatch = parseGradient(planetData.color);\n    if (gradientMatch) {\n      planetFill = `url(#gradient-${planetData.name})`;\n      if (!document.getElementById(`gradient-${planetData.name}`)) {\n        createGradient(svgNS, systemDefs, planetData.name, planetData.color);\n      }\n    }\n  }\n\n  planet.setAttribute('fill', planetFill ?? planetData.color);\n\n  systemRoot.appendChild(planet);\n\n  planetData.bodies.forEach((satellite) => {\n    createOrbitPath(svgNS, systemRoot, satellite, cx, cy);\n\n    const satCircle = createSatelliteCircle(\n      svgNS,\n      systemDefs,\n      satellite,\n      satellite.r,\n      animateMotionElements\n    );\n\n    const animateMotion = createAnimateMotion(svgNS, satellite);\n    satCircle.appendChild(animateMotion);\n    systemRoot.appendChild(satCircle);\n    animateMotionElements.push(animateMotion);\n  });\n};\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const systemRoot = document.getElementById('systemRoot');\n  const systemDefs = document.getElementById('systemDefs');\n  if (!systemRoot || !systemDefs) return;\n\n  const svgNS = 'http://www.w3.org/2000/svg';\n\n  const animateMotionElements = [];\n\n  const handleKeyDown = (event) => {\n    if (event.key === 'Escape') {\n      renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements);\n    }\n  };\n\n  document.addEventListener('keydown', handleKeyDown);\n\n  renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements);\n});\n``````index.scss\n@use './common/config';\n@use './common/System';\n```Press key 'Escape' in `planet-satellites` to jump to `star-planets`. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  assets/bg.png,assets/data.json,common/System.scss,common/config.scss,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/svg-solar@0.0.1 test\n> npx @web-bench/test-util 10\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec \nRunning 37 tests using 9 workers\n  1) [chromium] › test/task-10.spec.js:26:1 › press Escape ─────────────────────────────────────────\n    Error: expect(locator).toHaveCount(expected) failed\n    Locator:  locator('.star')\n    Expected: 1\n    Received: 0\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveCount\" with timeout 5000ms\n      - waiting for locator('.star')\n        9 × locator resolved to 0 elements\n          - unexpected value \"0\"\n      30 |\n      31 |   await page.keyboard.press('Escape')\n    > 32 |   await expect(page.locator('.star')).toHaveCount(1)\n         |                                       ^\n      33 |   await expect(page.locator('.planet')).toHaveCount(8)\n      34 |   await expect(page.locator('.satellite')).toHaveCount(0)\n      35 | })\n        at ./task-10.spec.js:32:39\n    Error Context: test-results/task-10-press-Escape-chromium/error-context.md\n  2) [chromium] › test/task-10.spec.js:37:1 › jump to planet again ─────────────────────────────────\n    Error: expect(locator).toHaveCount(expected) failed\n    Locator:  locator('.star')\n    Expected: 1\n    Received: 0\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveCount\" with timeout 5000ms\n      - waiting for locator('.star')\n        9 × locator resolved to 0 elements\n          - unexpected value \"0\"\n      47 |\n      48 |   await page.keyboard.press('Escape')\n    > 49 |   await expect(page.locator('.star')).toHaveCount(1)\n         |                                       ^\n      50 |   await expect(page.locator('.planet')).toHaveCount(8)\n      51 |   await expect(page.locator('.satellite')).toHaveCount(0)\n      52 | })\n        at ./task-10.spec.js:49:39\n    Error Context: test-results/task-10-jump-to-planet-again-chromium/error-context.md\n  2 failed\n    [chromium] › test/task-10.spec.js:26:1 › press Escape ──────────────────────────────────────────\n    [chromium] › test/task-10.spec.js:37:1 › jump to planet again ──────────────────────────────────\n  35 passed (7.3s)"
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```assets/bg.png
<Binary content...>
```
```assets/data.json
{
  "type": "star",
  "name": "sun",
  "color": "#ffff00",
  "r": 8,
  "bodies": [
    {
      "type": "planet",
      "name": "mercury",
      "r": 0.4,
      "rx": 13,
      "ry": 9,
      "dur": 15,
      "color": "#908B8C",
      "bodies": []
    },
    {
      "type": "planet",
      "name": "venus",
      "r": 0.9,
      "rx": 17,
      "ry": 17,
      "dur": 36,
      "color": "#E9E7DF",
      "bodies": []
    },
    {
      "type": "planet",
      "name": "earth",
      "r": 1,
      "rx": 20,
      "ry": 19,
      "dur": 60,
      "color": "#4C658B",
      "bodies": [
        {
          "type": "satellite",
          "name": "moon",
          "color": "#dddddd",
          "r": 1,
          "rx": 20,
          "ry": 18,
          "dur": 5,
          "bodies": []
        }
      ]
    },
    {
      "type": "planet",
      "name": "mars",
      "r": 0.6,
      "rx": 25,
      "ry": 20,
      "dur": 90,
      "color": "#D29F71",
      "bodies": [
        {
          "type": "satellite",
          "name": "phobos",
          "color": "#dddddd",
          "r": 2,
          "rx": 20,
          "ry": 18,
          "dur": 5,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "deimos",
          "color": "#dddddd",
          "r": 1,
          "rx": 40,
          "ry": 39,
          "dur": 14,
          "bodies": []
        }
      ]
    },
    {
      "type": "planet",
      "name": "jupiter",
      "r": 2,
      "rx": 40,
      "ry": 36,
      "dur": 100,
      "color": "linearGradient: 0% #9A9185, 20% #DCE3E2, 35% #B19584, 50% #B7B6A6, 65% #B19584, 80% #9A9185, 100% #DCE3E2",
      "bodies": [
        {
          "type": "satellite",
          "name": "amalthea",
          "color": "#dddddd",
          "r": 0.2,
          "rx": 10,
          "ry": 10,
          "dur": 2,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "io",
          "color": "#dddddd",
          "r": 1.4,
          "rx": 15,
          "ry": 15,
          "dur": 3,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "europa",
          "color": "#dddddd",
          "r": 1.2,
          "rx": 24,
          "ry": 22,
          "dur": 5,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "ganymede",
          "color": "radialGradient: 0% #6B6D60, 50% #B4A777 0.5, 100% #6B6D60",
          "r": 2,
          "rx": 36,
          "ry": 35,
          "dur": 30,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "callisto",
          "color": "#dddddd",
          "r": 1.9,
          "rx": 60,
          "ry": 59,
          "dur": 60,
          "bodies": []
        }
      ]
    },
    {
      "type": "planet",
      "name": "saturn",
      "r": 1.9,
      "rx": 50,
      "ry": 48,
      "dur": 150,
      "color": "linearGradient: 0% #6B6D60, 15% #968F6C, 30% #A99E6D, 50% #B4A777, 70% #A99E6D, 85% #968F6C, 100% #6B6D60",
      "ring": true,
      "bodies": [
        {
          "type": "satellite",
          "name": "tethys",
          "color": "#dddddd",
          "r": 0.4,
          "rx": 10,
          "ry": 10,
          "dur": 8,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "dione",
          "color": "#dddddd",
          "r": 0.4,
          "rx": 12,
          "ry": 12,
          "dur": 12,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "rhea",
          "color": "#dddddd",
          "r": 0.6,
          "rx": 15,
          "ry": 14,
          "dur": 5,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "titan",
          "color": "#dddddd",
          "r": 2,
          "rx": 20,
          "ry": 19,
          "dur": 30,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "iapetus",
          "color": "#dddddd",
          "r": 0.5,
          "rx": 60,
          "ry": 58,
          "dur": 60,
          "bodies": []
        }
      ]
    },
    {
      "type": "planet",
      "name": "uranus",
      "r": 1.4,
      "rx": 60,
      "ry": 54,
      "dur": 300,
      "color": "#D0E5E6",
      "ring": true,
      "bodies": [
        {
          "type": "satellite",
          "name": "ariel",
          "color": "#dddddd",
          "r": 1.5,
          "rx": 21,
          "ry": 20,
          "dur": 10,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "umbriel",
          "color": "#dddddd",
          "r": 1.5,
          "rx": 26,
          "ry": 25,
          "dur": 20,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "titania",
          "color": "#dddddd",
          "r": 2,
          "rx": 48,
          "ry": 47,
          "dur": 40,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "oberon",
          "color": "#dddddd",
          "r": 1.8,
          "rx": 60,
          "ry": 59,
          "dur": 60,
          "bodies": []
        }
      ]
    },
    {
      "type": "planet",
      "name": "neptune",
      "r": 1.4,
      "rx": 75,
      "ry": 72,
      "dur": 600,
      "color": "#A3BDCA",
      "bodies": [
        {
          "type": "satellite",
          "name": "proteus",
          "color": "#dddddd",
          "r": 0.3,
          "rx": 10,
          "ry": 10,
          "dur": 3,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "triton",
          "color": "#dddddd",
          "r": 1,
          "rx": 13,
          "ry": 11,
          "dur": 5,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "nereid",
          "color": "#dddddd",
          "r": 0.2,
          "rx": 60,
          "ry": 14,
          "dur": 60,
          "bodies": []
        }
      ]
    }
  ]
}
```
```common/System.scss
@use './config';

.system {
  width: 100%;
  height: 100%;
}
```
```common/config.scss
$color: white;
$bgColor: black;

body {
  margin: 0;
  color: $color;
  background-color: $bgColor;
}

.root {
  display: flex;
  flex-direction: column;
  width: 100vw;
  height: 100vw;
  overflow: hidden;
}
```
```index.html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Web-Bench SVG-Solar</title>
    <link rel="stylesheet" href="index.scss" />
  </head>
  <body>
    <div class="root">
      <svg class="system" viewBox="0 0 160 160">
        <defs id="systemDefs"></defs>
        <g id="systemRoot"></g>
      </svg>
    </div>

    <script type="module" src="index.js"></script>
  </body>
</html>
```
```index.js
import data from './assets/data.json' assert { type: 'json' };

const parseGradient = (color) => {
  const gradientRegex = /^(linearGradient|radialGradient):\s*(.*)$/i;
  const match = color.match(gradientRegex);
  if (!match) return null;

  const [, type, stopsPart] = match;
  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);

  const parsedStops = stops.map((stop) => {
    const parts = stop.split(/\s+/).filter(Boolean);
    const [offset, stopColor, stopOpacity] = parts;
    return {
      offset,
      'stop-color': stopColor,
      'stop-opacity': stopOpacity ?? '1',
    };
  });

  return {
    type,
    stops: parsedStops,
  };
};

const createGradient = (svgNS, defs, name, color) => {
  const parsed = parseGradient(color);
  if (!parsed) return null;

  const gradientId = `gradient-${name}`;
  let gradientEl;

  if (parsed.type === 'linearGradient') {
    gradientEl = document.createElementNS(svgNS, 'linearGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('x1', '0%');
    gradientEl.setAttribute('y1', '0%');
    gradientEl.setAttribute('x2', '0%');
    gradientEl.setAttribute('y2', '100%');
  } else {
    gradientEl = document.createElementNS(svgNS, 'radialGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('cx', '50%');
    gradientEl.setAttribute('cy', '50%');
    gradientEl.setAttribute('r', '50%');
  }

  parsed.stops.forEach((stopDef) => {
    const stopEl = document.createElementNS(svgNS, 'stop');
    Object.entries(stopDef).forEach(([key, value]) => {
      stopEl.setAttribute(key, value);
    });
    gradientEl.appendChild(stopEl);
  });

  defs.appendChild(gradientEl);
  return `url(#${gradientId})`;
};

const clearSystem = (systemRoot, systemDefs) => {
  while (systemRoot.firstChild) {
    systemRoot.removeChild(systemRoot.firstChild);
  }
  while (systemDefs.firstChild) {
    systemDefs.removeChild(systemDefs.firstChild);
  }
};

const createOrbitPath = (svgNS, parentGroup, body, cx, cy) => {
  const orbit = document.createElementNS(svgNS, 'path');
  orbit.setAttribute('id', `orbit_${body.name}`);
  orbit.setAttribute('class', 'orbit');

  const rx = body.rx;
  const ry = body.ry;

  const d = [
    `M ${cx + rx} ${cy}`,
    `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,
    `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,
  ].join(' ');

  orbit.setAttribute('d', d);
  orbit.setAttribute('fill', 'none');
  orbit.setAttribute('stroke', 'white');
  orbit.setAttribute('stroke-width', '0.1');

  parentGroup.appendChild(orbit);
};

const createBodyCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, onClick) => {
  const planet = document.createElementNS(svgNS, 'circle');
  planet.setAttribute('class', `${body.type} ${body.name}`);

  const radius = Math.max(body.r, minRadius);
  planet.setAttribute('r', String(radius));

  let planetFill = body.color;

  if (typeof body.color === 'string') {
    const gradientMatch = parseGradient(body.color);
    if (gradientMatch) {
      planetFill = `url(#gradient-${body.name})`;
      if (!document.getElementById(`gradient-${body.name}`)) {
        createGradient(svgNS, systemDefs, body.name, body.color);
      }
    }
  }

  planet.setAttribute('fill', planetFill ?? body.color);

  if (onClick) {
    planet.style.cursor = 'pointer';
    planet.addEventListener('click', (event) => {
      event.stopPropagation();
      onClick(body);
    });
  }

  planet.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
  });

  planet.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
  });

  return planet;
};

const createSatelliteCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements) => {
  const satellite = document.createElementNS(svgNS, 'circle');
  satellite.setAttribute('class', `${body.type} ${body.name}`);

  const radius = Math.max(body.r, minRadius);
  satellite.setAttribute('r', String(radius));

  let satelliteFill = body.color;

  if (typeof body.color === 'string') {
    const gradientMatch = parseGradient(body.color);
    if (gradientMatch) {
      satelliteFill = `url(#gradient-${body.name})`;
      if (!document.getElementById(`gradient-${body.name}`)) {
        createGradient(svgNS, systemDefs, body.name, body.color);
      }
    }
  }

  satellite.setAttribute('fill', satelliteFill ?? body.color);

  satellite.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
  });

  satellite.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
  });

  return satellite;
};

const createAnimateMotion = (svgNS, body) => {
  const animateMotion = document.createElementNS(svgNS, 'animateMotion');
  animateMotion.setAttribute('dur', `${body.dur}s`);
  animateMotion.setAttribute('repeatCount', 'indefinite');

  const mpath = document.createElementNS(svgNS, 'mpath');
  mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);
  animateMotion.appendChild(mpath);

  return animateMotion;
};

const renderStarPlanets = (svgNS, systemRoot, systemDefs, animateMotionElements) => {
  clearSystem(systemRoot, systemDefs);

  const star = document.createElementNS(svgNS, 'circle');
  star.setAttribute('class', `star ${data.name}`);
  star.setAttribute('cx', '80');
  star.setAttribute('cy', '80');
  star.setAttribute('r', String(data.r));

  let starFill = data.color;

  if (typeof data.color === 'string') {
    const gradientMatch = parseGradient(data.color);
    if (gradientMatch) {
      starFill = `url(#gradient-${data.name})`;
      if (!document.getElementById(`gradient-${data.name}`)) {
        createGradient(svgNS, systemDefs, data.name, data.color);
      }
    }
  }

  star.setAttribute('fill', starFill ?? data.color);

  systemRoot.appendChild(star);

  data.bodies.forEach((body) => {
    createOrbitPath(svgNS, systemRoot, body, 80, 80);

    const planet = createBodyCircle(
      svgNS,
      systemDefs,
      body,
      body.r,
      animateMotionElements,
      (clickedBody) => {
        renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, clickedBody);
      }
    );

    const animateMotion = createAnimateMotion(svgNS, body);
    planet.appendChild(animateMotion);
    systemRoot.appendChild(planet);
    animateMotionElements.push(animateMotion);
  });
};

const renderPlanetSatellites = (svgNS, systemRoot, systemDefs, animateMotionElements, planetData) => {
  clearSystem(systemRoot, systemDefs);
  animateMotionElements.length = 0;

  const cx = 80;
  const cy = 80;
  const minPlanetRadius = 8;

  const planet = document.createElementNS(svgNS, 'circle');
  planet.setAttribute('class', `planet ${planetData.name}`);
  planet.setAttribute('cx', String(cx));
  planet.setAttribute('cy', String(cy));

  const radius = Math.max(planetData.r, minPlanetRadius);
  planet.setAttribute('r', String(radius));

  let planetFill = planetData.color;

  if (typeof planetData.color === 'string') {
    const gradientMatch = parseGradient(planetData.color);
    if (gradientMatch) {
      planetFill = `url(#gradient-${planetData.name})`;
      if (!document.getElementById(`gradient-${planetData.name}`)) {
        createGradient(svgNS, systemDefs, planetData.name, planetData.color);
      }
    }
  }

  planet.setAttribute('fill', planetFill ?? planetData.color);

  systemRoot.appendChild(planet);

  planetData.bodies.forEach((satellite) => {
    createOrbitPath(svgNS, systemRoot, satellite, cx, cy);

    const satCircle = createSatelliteCircle(
      svgNS,
      systemDefs,
      satellite,
      satellite.r,
      animateMotionElements
    );

    const animateMotion = createAnimateMotion(svgNS, satellite);
    satCircle.appendChild(animateMotion);
    systemRoot.appendChild(satCircle);
    animateMotionElements.push(animateMotion);
  });
};

document.addEventListener('DOMContentLoaded', () => {
  const systemRoot = document.getElementById('systemRoot');
  const systemDefs = document.getElementById('systemDefs');
  if (!systemRoot || !systemDefs) return;

  const svgNS = 'http://www.w3.org/2000/svg';

  const animateMotionElements = [];

  const handleKeyDown = (event) => {
    if (event.key === 'Escape') {
      renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements);
    }
  };

  document.addEventListener('keydown', handleKeyDown);

  renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements);
});
```
```index.scss
@use './common/config';
@use './common/System';
```
# task-11 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints\n\n### MUST DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n### MUST NOT DO\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Key Patterns with Examples\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n## Output Templates\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```assets/bg.png\n<Binary content...>\n``````assets/data.json\n{\n  \"type\": \"star\",\n  \"name\": \"sun\",\n  \"color\": \"#ffff00\",\n  \"r\": 8,\n  \"bodies\": [\n    {\n      \"type\": \"planet\",\n      \"name\": \"mercury\",\n      \"r\": 0.4,\n      \"rx\": 13,\n      \"ry\": 9,\n      \"dur\": 15,\n      \"color\": \"#908B8C\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"venus\",\n      \"r\": 0.9,\n      \"rx\": 17,\n      \"ry\": 17,\n      \"dur\": 36,\n      \"color\": \"#E9E7DF\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"earth\",\n      \"r\": 1,\n      \"rx\": 20,\n      \"ry\": 19,\n      \"dur\": 60,\n      \"color\": \"#4C658B\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"moon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"mars\",\n      \"r\": 0.6,\n      \"rx\": 25,\n      \"ry\": 20,\n      \"dur\": 90,\n      \"color\": \"#D29F71\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"phobos\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"deimos\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 40,\n          \"ry\": 39,\n          \"dur\": 14,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"jupiter\",\n      \"r\": 2,\n      \"rx\": 40,\n      \"ry\": 36,\n      \"dur\": 100,\n      \"color\": \"linearGradient: 0% #9A9185, 20% #DCE3E2, 35% #B19584, 50% #B7B6A6, 65% #B19584, 80% #9A9185, 100% #DCE3E2\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"amalthea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 2,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"io\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.4,\n          \"rx\": 15,\n          \"ry\": 15,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"europa\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.2,\n          \"rx\": 24,\n          \"ry\": 22,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ganymede\",\n          \"color\": \"radialGradient: 0% #6B6D60, 50% #B4A777 0.5, 100% #6B6D60\",\n          \"r\": 2,\n          \"rx\": 36,\n          \"ry\": 35,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"callisto\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.9,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"saturn\",\n      \"r\": 1.9,\n      \"rx\": 50,\n      \"ry\": 48,\n      \"dur\": 150,\n      \"color\": \"linearGradient: 0% #6B6D60, 15% #968F6C, 30% #A99E6D, 50% #B4A777, 70% #A99E6D, 85% #968F6C, 100% #6B6D60\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"tethys\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 8,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"dione\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 12,\n          \"ry\": 12,\n          \"dur\": 12,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"rhea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.6,\n          \"rx\": 15,\n          \"ry\": 14,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titan\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 19,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"iapetus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.5,\n          \"rx\": 60,\n          \"ry\": 58,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"uranus\",\n      \"r\": 1.4,\n      \"rx\": 60,\n      \"ry\": 54,\n      \"dur\": 300,\n      \"color\": \"#D0E5E6\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ariel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 21,\n          \"ry\": 20,\n          \"dur\": 10,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"umbriel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 26,\n          \"ry\": 25,\n          \"dur\": 20,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titania\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 48,\n          \"ry\": 47,\n          \"dur\": 40,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"oberon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.8,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"neptune\",\n      \"r\": 1.4,\n      \"rx\": 75,\n      \"ry\": 72,\n      \"dur\": 600,\n      \"color\": \"#A3BDCA\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"proteus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.3,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"triton\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 13,\n          \"ry\": 11,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"nereid\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 60,\n          \"ry\": 14,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    }\n  ]\n}\n``````common/System.scss\n@use './config';\n\n.system {\n  width: 100%;\n  height: 100%;\n}\n``````common/config.scss\n$color: white;\n$bgColor: black;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vw;\n  overflow: hidden;\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Solar</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <svg class=\"system\" viewBox=\"0 0 160 160\">\n        <defs id=\"systemDefs\"></defs>\n        <g id=\"systemRoot\"></g>\n      </svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport data from './assets/data.json' assert { type: 'json' };\n\nconst parseGradient = (color) => {\n  const gradientRegex = /^(linearGradient|radialGradient):\\s*(.*)$/i;\n  const match = color.match(gradientRegex);\n  if (!match) return null;\n\n  const [, type, stopsPart] = match;\n  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);\n\n  const parsedStops = stops.map((stop) => {\n    const parts = stop.split(/\\s+/).filter(Boolean);\n    const [offset, stopColor, stopOpacity] = parts;\n    return {\n      offset,\n      'stop-color': stopColor,\n      'stop-opacity': stopOpacity ?? '1',\n    };\n  });\n\n  return {\n    type,\n    stops: parsedStops,\n  };\n};\n\nconst createGradient = (svgNS, defs, name, color) => {\n  const parsed = parseGradient(color);\n  if (!parsed) return null;\n\n  const gradientId = `gradient-${name}`;\n  let gradientEl;\n\n  if (parsed.type === 'linearGradient') {\n    gradientEl = document.createElementNS(svgNS, 'linearGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('x1', '0%');\n    gradientEl.setAttribute('y1', '0%');\n    gradientEl.setAttribute('x2', '0%');\n    gradientEl.setAttribute('y2', '100%');\n  } else {\n    gradientEl = document.createElementNS(svgNS, 'radialGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('cx', '50%');\n    gradientEl.setAttribute('cy', '50%');\n    gradientEl.setAttribute('r', '50%');\n  }\n\n  parsed.stops.forEach((stopDef) => {\n    const stopEl = document.createElementNS(svgNS, 'stop');\n    Object.entries(stopDef).forEach(([key, value]) => {\n      stopEl.setAttribute(key, value);\n    });\n    gradientEl.appendChild(stopEl);\n  });\n\n  defs.appendChild(gradientEl);\n  return `url(#${gradientId})`;\n};\n\nconst clearSystem = (systemRoot, systemDefs) => {\n  while (systemRoot.firstChild) {\n    systemRoot.removeChild(systemRoot.firstChild);\n  }\n  while (systemDefs.firstChild) {\n    systemDefs.removeChild(systemDefs.firstChild);\n  }\n};\n\nconst createOrbitPath = (svgNS, parentGroup, body, cx, cy) => {\n  const orbit = document.createElementNS(svgNS, 'path');\n  orbit.setAttribute('id', `orbit_${body.name}`);\n  orbit.setAttribute('class', 'orbit');\n\n  const rx = body.rx;\n  const ry = body.ry;\n\n  const d = [\n    `M ${cx + rx} ${cy}`,\n    `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,\n    `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,\n  ].join(' ');\n\n  orbit.setAttribute('d', d);\n  orbit.setAttribute('fill', 'none');\n  orbit.setAttribute('stroke', 'white');\n  orbit.setAttribute('stroke-width', '0.1');\n\n  parentGroup.appendChild(orbit);\n};\n\nconst createBodyCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, onClick) => {\n  const planet = document.createElementNS(svgNS, 'circle');\n  planet.setAttribute('class', `${body.type} ${body.name}`);\n\n  const radius = Math.max(body.r, minRadius);\n  planet.setAttribute('r', String(radius));\n\n  let planetFill = body.color;\n\n  if (typeof body.color === 'string') {\n    const gradientMatch = parseGradient(body.color);\n    if (gradientMatch) {\n      planetFill = `url(#gradient-${body.name})`;\n      if (!document.getElementById(`gradient-${body.name}`)) {\n        createGradient(svgNS, systemDefs, body.name, body.color);\n      }\n    }\n  }\n\n  planet.setAttribute('fill', planetFill ?? body.color);\n\n  if (onClick) {\n    planet.style.cursor = 'pointer';\n    planet.addEventListener('click', (event) => {\n      event.stopPropagation();\n      onClick(body);\n    });\n  }\n\n  planet.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n  });\n\n  planet.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n  });\n\n  return planet;\n};\n\nconst createSatelliteCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements) => {\n  const satellite = document.createElementNS(svgNS, 'circle');\n  satellite.setAttribute('class', `${body.type} ${body.name}`);\n\n  const radius = Math.max(body.r, minRadius);\n  satellite.setAttribute('r', String(radius));\n\n  let satelliteFill = body.color;\n\n  if (typeof body.color === 'string') {\n    const gradientMatch = parseGradient(body.color);\n    if (gradientMatch) {\n      satelliteFill = `url(#gradient-${body.name})`;\n      if (!document.getElementById(`gradient-${body.name}`)) {\n        createGradient(svgNS, systemDefs, body.name, body.color);\n      }\n    }\n  }\n\n  satellite.setAttribute('fill', satelliteFill ?? body.color);\n\n  satellite.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n  });\n\n  satellite.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n  });\n\n  return satellite;\n};\n\nconst createAnimateMotion = (svgNS, body) => {\n  const animateMotion = document.createElementNS(svgNS, 'animateMotion');\n  animateMotion.setAttribute('dur', `${body.dur}s`);\n  animateMotion.setAttribute('repeatCount', 'indefinite');\n\n  const mpath = document.createElementNS(svgNS, 'mpath');\n  mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);\n  animateMotion.appendChild(mpath);\n\n  return animateMotion;\n};\n\nconst renderStarPlanets = (svgNS, systemRoot, systemDefs, animateMotionElements) => {\n  clearSystem(systemRoot, systemDefs);\n\n  const star = document.createElementNS(svgNS, 'circle');\n  star.setAttribute('class', `star ${data.name}`);\n  star.setAttribute('cx', '80');\n  star.setAttribute('cy', '80');\n  star.setAttribute('r', String(data.r));\n\n  let starFill = data.color;\n\n  if (typeof data.color === 'string') {\n    const gradientMatch = parseGradient(data.color);\n    if (gradientMatch) {\n      starFill = `url(#gradient-${data.name})`;\n      if (!document.getElementById(`gradient-${data.name}`)) {\n        createGradient(svgNS, systemDefs, data.name, data.color);\n      }\n    }\n  }\n\n  star.setAttribute('fill', starFill ?? data.color);\n\n  systemRoot.appendChild(star);\n\n  data.bodies.forEach((body) => {\n    createOrbitPath(svgNS, systemRoot, body, 80, 80);\n\n    const planet = createBodyCircle(\n      svgNS,\n      systemDefs,\n      body,\n      body.r,\n      animateMotionElements,\n      (clickedBody) => {\n        renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, clickedBody);\n      }\n    );\n\n    const animateMotion = createAnimateMotion(svgNS, body);\n    planet.appendChild(animateMotion);\n    systemRoot.appendChild(planet);\n    animateMotionElements.push(animateMotion);\n  });\n};\n\nconst renderPlanetSatellites = (svgNS, systemRoot, systemDefs, animateMotionElements, planetData) => {\n  clearSystem(systemRoot, systemDefs);\n  animateMotionElements.length = 0;\n\n  const cx = 80;\n  const cy = 80;\n  const minPlanetRadius = 8;\n\n  const planet = document.createElementNS(svgNS, 'circle');\n  planet.setAttribute('class', `planet ${planetData.name}`);\n  planet.setAttribute('cx', String(cx));\n  planet.setAttribute('cy', String(cy));\n\n  const radius = Math.max(planetData.r, minPlanetRadius);\n  planet.setAttribute('r', String(radius));\n\n  let planetFill = planetData.color;\n\n  if (typeof planetData.color === 'string') {\n    const gradientMatch = parseGradient(planetData.color);\n    if (gradientMatch) {\n      planetFill = `url(#gradient-${planetData.name})`;\n      if (!document.getElementById(`gradient-${planetData.name}`)) {\n        createGradient(svgNS, systemDefs, planetData.name, planetData.color);\n      }\n    }\n  }\n\n  planet.setAttribute('fill', planetFill ?? planetData.color);\n\n  systemRoot.appendChild(planet);\n\n  planetData.bodies.forEach((satellite) => {\n    createOrbitPath(svgNS, systemRoot, satellite, cx, cy);\n\n    const satCircle = createSatelliteCircle(\n      svgNS,\n      systemDefs,\n      satellite,\n      satellite.r,\n      animateMotionElements\n    );\n\n    const animateMotion = createAnimateMotion(svgNS, satellite);\n    satCircle.appendChild(animateMotion);\n    systemRoot.appendChild(satCircle);\n    animateMotionElements.push(animateMotion);\n  });\n};\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const systemRoot = document.getElementById('systemRoot');\n  const systemDefs = document.getElementById('systemDefs');\n  if (!systemRoot || !systemDefs) return;\n\n  const svgNS = 'http://www.w3.org/2000/svg';\n\n  const animateMotionElements = [];\n\n  const handleKeyDown = (event) => {\n    if (event.key === 'Escape') {\n      renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements);\n    }\n  };\n\n  document.addEventListener('keydown', handleKeyDown);\n\n  renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements);\n});\n``````index.scss\n@use './common/config';\n@use './common/System';\n```Append a detail panel (foreignObject, id `detailPanel`) to the system. Display body type (star/planet/satellite), name and sub-bodies list in detailPanel. By default, show the details of the central body (star or planet). When hovering over a body, update the detailPanel to display its details. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
index.js
import data from './assets/data.json' assert { type: 'json' };

const parseGradient = (color) => {
  const gradientRegex = /^(linearGradient|radialGradient):\s*(.*)$/i;
  const match = color.match(gradientRegex);
  if (!match) return null;

  const [, type, stopsPart] = match;
  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);

  const parsedStops = stops.map((stop) => {
    const parts = stop.split(/\s+/).filter(Boolean);
    const [offset, stopColor, stopOpacity] = parts;
    return {
      offset,
      'stop-color': stopColor,
      'stop-opacity': stopOpacity ?? '1',
    };
  });

  return {
    type,
    stops: parsedStops,
  };
};

const createGradient = (svgNS, defs, name, color) => {
  const parsed = parseGradient(color);
  if (!parsed) return null;

  const gradientId = `gradient-${name}`;
  let gradientEl;

  if (parsed.type === 'linearGradient') {
    gradientEl = document.createElementNS(svgNS, 'linearGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('x1', '0%');
    gradientEl.setAttribute('y1', '0%');
    gradientEl.setAttribute('x2', '0%');
    gradientEl.setAttribute('y2', '100%');
  } else {
    gradientEl = document.createElementNS(svgNS, 'radialGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('cx', '50%');
    gradientEl.setAttribute('cy', '50%');
    gradientEl.setAttribute('r', '50%');
  }

  parsed.stops.forEach((stopDef) => {
    const stopEl = document.createElementNS(svgNS, 'stop');
    Object.entries(stopDef).forEach(([key, value]) => {
      stopEl.setAttribute(key, value);
    });
    gradientEl.appendChild(stopEl);
  });

  defs.appendChild(gradientEl);
  return `url(#${gradientId})`;
};

const clearSystem = (systemRoot, systemDefs) => {
  while (systemRoot.firstChild) {
    systemRoot.removeChild(systemRoot.firstChild);
  }
  while (systemDefs.firstChild) {
    systemDefs.removeChild(systemDefs.firstChild);
  }
};

const createOrbitPath = (svgNS, parentGroup, body, cx, cy) => {
  const orbit = document.createElementNS(svgNS, 'path');
  orbit.setAttribute('id', `orbit_${body.name}`);
  orbit.setAttribute('class', 'orbit');

  const rx = body.rx;
  const ry = body.ry;

  const d = [
    `M ${cx + rx} ${cy}`,
    `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,
    `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,
  ].join(' ');

  orbit.setAttribute('d', d);
  orbit.setAttribute('fill', 'none');
  orbit.setAttribute('stroke', 'white');
  orbit.setAttribute('stroke-width', '0.1');

  parentGroup.appendChild(orbit);
};

const updateDetailPanel = (detailPanel, body) => {
  if (!detailPanel) return;

  const type = body.type ?? 'unknown';
  const name = body.name ?? 'unknown';
  const subBodies = Array.isArray(body.bodies) ? body.bodies : [];

  const subList =
    subBodies.length === 0
      ? '<li>None</li>'
      : subBodies.map((b) => `<li>${b.type ?? 'body'}: ${b.name ?? 'unknown'}</li>`).join('');

  const html = `
    <div xmlns="http://www.w3.org/1999/xhtml" style="font-size: 4px; line-height: 1.4; color: white;">
      <div><strong>Type:</strong> ${type}</div>
      <div><strong>Name:</strong> ${name}</div>
      <div><strong>Sub-bodies:</strong></div>
      <ul style="margin: 0; padding-left: 6px;">
        ${subList}
      </ul>
    </div>
  `;

  while (detailPanel.firstChild) {
    detailPanel.removeChild(detailPanel.firstChild);
  }

  const foreignDoc = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');
  foreignDoc.innerHTML = html;
  Array.from(foreignDoc.childNodes).forEach((child) => {
    detailPanel.appendChild(child);
  });
};

const createDetailPanel = (svgNS, systemRoot, body) => {
  const foreignObject = document.createElementNS(svgNS, 'foreignObject');
  foreignObject.setAttribute('id', 'detailPanel');
  foreignObject.setAttribute('x', '5');
  foreignObject.setAttribute('y', '5');
  foreignObject.setAttribute('width', '60');
  foreignObject.setAttribute('height', '40');

  const wrapper = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');
  wrapper.style.width = '100%';
  wrapper.style.height = '100%';
  wrapper.style.boxSizing = 'border-box';
  wrapper.style.padding = '2px';
  wrapper.style.background = 'rgba(0, 0, 0, 0.6)';
  wrapper.style.borderRadius = '2px';
  wrapper.style.color = 'white';
  wrapper.style.fontFamily = 'system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif';
  wrapper.style.fontSize = '4px';
  wrapper.style.overflow = 'hidden';

  foreignObject.appendChild(wrapper);
  systemRoot.appendChild(foreignObject);

  updateDetailPanel(wrapper, body);

  return wrapper;
};

const createBodyCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, onClick, detailPanel, centralBody) => {
  const planet = document.createElementNS(svgNS, 'circle');
  planet.setAttribute('class', `${body.type} ${body.name}`);

  const radius = Math.max(body.r, minRadius);
  planet.setAttribute('r', String(radius));

  let planetFill = body.color;

  if (typeof body.color === 'string') {
    const gradientMatch = parseGradient(body.color);
    if (gradientMatch) {
      planetFill = `url(#gradient-${body.name})`;
      if (!document.getElementById(`gradient-${body.name}`)) {
        createGradient(svgNS, systemDefs, body.name, body.color);
      }
    }
  }

  planet.setAttribute('fill', planetFill ?? body.color);

  if (onClick) {
    planet.style.cursor = 'pointer';
    planet.addEventListener('click', (event) => {
      event.stopPropagation();
      onClick(body);
    });
  }

  planet.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanel) {
      updateDetailPanel(detailPanel, body);
    }
  });

  planet.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanel && centralBody) {
      updateDetailPanel(detailPanel, centralBody);
    }
  });

  return planet;
};

const createSatelliteCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, detailPanel, centralBody) => {
  const satellite = document.createElementNS(svgNS, 'circle');
  satellite.setAttribute('class', `${body.type} ${body.name}`);

  const radius = Math.max(body.r, minRadius);
  satellite.setAttribute('r', String(radius));

  let satelliteFill = body.color;

  if (typeof body.color === 'string') {
    const gradientMatch = parseGradient(body.color);
    if (gradientMatch) {
      satelliteFill = `url(#gradient-${body.name})`;
      if (!document.getElementById(`gradient-${body.name}`)) {
        createGradient(svgNS, systemDefs, body.name, body.color);
      }
    }
  }

  satellite.setAttribute('fill', satelliteFill ?? body.color);

  satellite.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanel) {
      updateDetailPanel(detailPanel, body);
    }
  });

  satellite.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanel && centralBody) {
      updateDetailPanel(detailPanel, centralBody);
    }
  });

  return satellite;
};

const createAnimateMotion = (svgNS, body) => {
  const animateMotion = document.createElementNS(svgNS, 'animateMotion');
  animateMotion.setAttribute('dur', `${body.dur}s`);
  animateMotion.setAttribute('repeatCount', 'indefinite');

  const mpath = document.createElementNS(svgNS, 'mpath');
  mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);
  animateMotion.appendChild(mpath);

  return animateMotion;
};

const renderStarPlanets = (svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef) => {
  clearSystem(systemRoot, systemDefs);

  const star = document.createElementNS(svgNS, 'circle');
  star.setAttribute('class', `star ${data.name}`);
  star.setAttribute('cx', '80');
  star.setAttribute('cy', '80');
  star.setAttribute('r', String(data.r));

  let starFill = data.color;

  if (typeof data.color === 'string') {
    const gradientMatch = parseGradient(data.color);
    if (gradientMatch) {
      starFill = `url(#gradient-${data.name})`;
      if (!document.getElementById(`gradient-${data.name}`)) {
        createGradient(svgNS, systemDefs, data.name, data.color);
      }
    }
  }

  star.setAttribute('fill', starFill ?? data.color);

  systemRoot.appendChild(star);

  if (!detailPanelRef.panel) {
    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, data);
  } else {
    systemRoot.appendChild(detailPanelRef.panel.parentNode);
    updateDetailPanel(detailPanelRef.panel, data);
  }

  data.bodies.forEach((body) => {
    createOrbitPath(svgNS, systemRoot, body, 80, 80);

    const planet = createBodyCircle(
      svgNS,
      systemDefs,
      body,
      body.r,
      animateMotionElements,
      (clickedBody) => {
        renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, clickedBody, detailPanelRef);
      },
      detailPanelRef.panel,
      data
    );

    const animateMotion = createAnimateMotion(svgNS, body);
    planet.appendChild(animateMotion);
    systemRoot.appendChild(planet);
    animateMotionElements.push(animateMotion);
  });

  star.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, data);
    }
  });

  star.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, data);
    }
  });
};

const renderPlanetSatellites = (svgNS, systemRoot, systemDefs, animateMotionElements, planetData, detailPanelRef) => {
  clearSystem(systemRoot, systemDefs);
  animateMotionElements.length = 0;

  const cx = 80;
  const cy = 80;
  const minPlanetRadius = 8;

  const planet = document.createElementNS(svgNS, 'circle');
  planet.setAttribute('class', `planet ${planetData.name}`);
  planet.setAttribute('cx', String(cx));
  planet.setAttribute('cy', String(cy));

  const radius = Math.max(planetData.r, minPlanetRadius);
  planet.setAttribute('r', String(radius));

  let planetFill = planetData.color;

  if (typeof planetData.color === 'string') {
    const gradientMatch = parseGradient(planetData.color);
    if (gradientMatch) {
      planetFill = `url(#gradient-${planetData.name})`;
      if (!document.getElementById(`gradient-${planetData.name}`)) {
        createGradient(svgNS, systemDefs, planetData.name, planetData.color);
      }
    }
  }

  planet.setAttribute('fill', planetFill ?? planetData.color);

  systemRoot.appendChild(planet);

  if (!detailPanelRef.panel) {
    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, planetData);
  } else {
    systemRoot.appendChild(detailPanelRef.panel.parentNode);
    updateDetailPanel(detailPanelRef.panel, planetData);
  }

  planetData.bodies.forEach((satellite) => {
    createOrbitPath(svgNS, systemRoot, satellite, cx, cy);

    const satCircle = createSatelliteCircle(
      svgNS,
      systemDefs,
      satellite,
      satellite.r,
      animateMotionElements,
      detailPanelRef.panel,
      planetData
    );

    const animateMotion = createAnimateMotion(svgNS, satellite);
    satCircle.appendChild(animateMotion);
    systemRoot.appendChild(satCircle);
    animateMotionElements.push(animateMotion);
  });

  planet.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, planetData);
    }
  });

  planet.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, planetData);
    }
  });
};

document.addEventListener('DOMContentLoaded', () => {
  const systemRoot = document.getElementById('systemRoot');
  const systemDefs = document.getElementById('systemDefs');
  if (!systemRoot || !systemDefs) return;

  const svgNS = 'http://www.w3.org/2000/svg';

  const animateMotionElements = [];
  const detailPanelRef = { panel: null };

  const handleKeyDown = (event) => {
    if (event.key === 'Escape') {
      renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);
    }
  };

  document.addEventListener('keydown', handleKeyDown);

  renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);
});
```
# task-12 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints\n\n### MUST DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n### MUST NOT DO\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Key Patterns with Examples\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n## Output Templates\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```assets/bg.png\n<Binary content...>\n``````assets/data.json\n{\n  \"type\": \"star\",\n  \"name\": \"sun\",\n  \"color\": \"#ffff00\",\n  \"r\": 8,\n  \"bodies\": [\n    {\n      \"type\": \"planet\",\n      \"name\": \"mercury\",\n      \"r\": 0.4,\n      \"rx\": 13,\n      \"ry\": 9,\n      \"dur\": 15,\n      \"color\": \"#908B8C\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"venus\",\n      \"r\": 0.9,\n      \"rx\": 17,\n      \"ry\": 17,\n      \"dur\": 36,\n      \"color\": \"#E9E7DF\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"earth\",\n      \"r\": 1,\n      \"rx\": 20,\n      \"ry\": 19,\n      \"dur\": 60,\n      \"color\": \"#4C658B\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"moon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"mars\",\n      \"r\": 0.6,\n      \"rx\": 25,\n      \"ry\": 20,\n      \"dur\": 90,\n      \"color\": \"#D29F71\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"phobos\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"deimos\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 40,\n          \"ry\": 39,\n          \"dur\": 14,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"jupiter\",\n      \"r\": 2,\n      \"rx\": 40,\n      \"ry\": 36,\n      \"dur\": 100,\n      \"color\": \"linearGradient: 0% #9A9185, 20% #DCE3E2, 35% #B19584, 50% #B7B6A6, 65% #B19584, 80% #9A9185, 100% #DCE3E2\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"amalthea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 2,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"io\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.4,\n          \"rx\": 15,\n          \"ry\": 15,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"europa\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.2,\n          \"rx\": 24,\n          \"ry\": 22,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ganymede\",\n          \"color\": \"radialGradient: 0% #6B6D60, 50% #B4A777 0.5, 100% #6B6D60\",\n          \"r\": 2,\n          \"rx\": 36,\n          \"ry\": 35,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"callisto\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.9,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"saturn\",\n      \"r\": 1.9,\n      \"rx\": 50,\n      \"ry\": 48,\n      \"dur\": 150,\n      \"color\": \"linearGradient: 0% #6B6D60, 15% #968F6C, 30% #A99E6D, 50% #B4A777, 70% #A99E6D, 85% #968F6C, 100% #6B6D60\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"tethys\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 8,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"dione\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 12,\n          \"ry\": 12,\n          \"dur\": 12,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"rhea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.6,\n          \"rx\": 15,\n          \"ry\": 14,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titan\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 19,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"iapetus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.5,\n          \"rx\": 60,\n          \"ry\": 58,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"uranus\",\n      \"r\": 1.4,\n      \"rx\": 60,\n      \"ry\": 54,\n      \"dur\": 300,\n      \"color\": \"#D0E5E6\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ariel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 21,\n          \"ry\": 20,\n          \"dur\": 10,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"umbriel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 26,\n          \"ry\": 25,\n          \"dur\": 20,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titania\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 48,\n          \"ry\": 47,\n          \"dur\": 40,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"oberon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.8,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"neptune\",\n      \"r\": 1.4,\n      \"rx\": 75,\n      \"ry\": 72,\n      \"dur\": 600,\n      \"color\": \"#A3BDCA\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"proteus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.3,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"triton\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 13,\n          \"ry\": 11,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"nereid\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 60,\n          \"ry\": 14,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    }\n  ]\n}\n``````common/System.scss\n@use './config';\n\n.system {\n  width: 100%;\n  height: 100%;\n}\n``````common/config.scss\n$color: white;\n$bgColor: black;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vw;\n  overflow: hidden;\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Solar</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <svg class=\"system\" viewBox=\"0 0 160 160\">\n        <defs id=\"systemDefs\"></defs>\n        <g id=\"systemRoot\"></g>\n      </svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport data from './assets/data.json' assert { type: 'json' };\n\nconst parseGradient = (color) => {\n  const gradientRegex = /^(linearGradient|radialGradient):\\s*(.*)$/i;\n  const match = color.match(gradientRegex);\n  if (!match) return null;\n\n  const [, type, stopsPart] = match;\n  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);\n\n  const parsedStops = stops.map((stop) => {\n    const parts = stop.split(/\\s+/).filter(Boolean);\n    const [offset, stopColor, stopOpacity] = parts;\n    return {\n      offset,\n      'stop-color': stopColor,\n      'stop-opacity': stopOpacity ?? '1',\n    };\n  });\n\n  return {\n    type,\n    stops: parsedStops,\n  };\n};\n\nconst createGradient = (svgNS, defs, name, color) => {\n  const parsed = parseGradient(color);\n  if (!parsed) return null;\n\n  const gradientId = `gradient-${name}`;\n  let gradientEl;\n\n  if (parsed.type === 'linearGradient') {\n    gradientEl = document.createElementNS(svgNS, 'linearGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('x1', '0%');\n    gradientEl.setAttribute('y1', '0%');\n    gradientEl.setAttribute('x2', '0%');\n    gradientEl.setAttribute('y2', '100%');\n  } else {\n    gradientEl = document.createElementNS(svgNS, 'radialGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('cx', '50%');\n    gradientEl.setAttribute('cy', '50%');\n    gradientEl.setAttribute('r', '50%');\n  }\n\n  parsed.stops.forEach((stopDef) => {\n    const stopEl = document.createElementNS(svgNS, 'stop');\n    Object.entries(stopDef).forEach(([key, value]) => {\n      stopEl.setAttribute(key, value);\n    });\n    gradientEl.appendChild(stopEl);\n  });\n\n  defs.appendChild(gradientEl);\n  return `url(#${gradientId})`;\n};\n\nconst clearSystem = (systemRoot, systemDefs) => {\n  while (systemRoot.firstChild) {\n    systemRoot.removeChild(systemRoot.firstChild);\n  }\n  while (systemDefs.firstChild) {\n    systemDefs.removeChild(systemDefs.firstChild);\n  }\n};\n\nconst createOrbitPath = (svgNS, parentGroup, body, cx, cy) => {\n  const orbit = document.createElementNS(svgNS, 'path');\n  orbit.setAttribute('id', `orbit_${body.name}`);\n  orbit.setAttribute('class', 'orbit');\n\n  const rx = body.rx;\n  const ry = body.ry;\n\n  const d = [\n    `M ${cx + rx} ${cy}`,\n    `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,\n    `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,\n  ].join(' ');\n\n  orbit.setAttribute('d', d);\n  orbit.setAttribute('fill', 'none');\n  orbit.setAttribute('stroke', 'white');\n  orbit.setAttribute('stroke-width', '0.1');\n\n  parentGroup.appendChild(orbit);\n};\n\nconst updateDetailPanel = (detailPanel, body) => {\n  if (!detailPanel) return;\n\n  const type = body.type ?? 'unknown';\n  const name = body.name ?? 'unknown';\n  const subBodies = Array.isArray(body.bodies) ? body.bodies : [];\n\n  const subList =\n    subBodies.length === 0\n      ? '<li>None</li>'\n      : subBodies.map((b) => `<li>${b.type ?? 'body'}: ${b.name ?? 'unknown'}</li>`).join('');\n\n  const html = `\n    <div xmlns=\"http://www.w3.org/1999/xhtml\" style=\"font-size: 4px; line-height: 1.4; color: white;\">\n      <div><strong>Type:</strong> ${type}</div>\n      <div><strong>Name:</strong> ${name}</div>\n      <div><strong>Sub-bodies:</strong></div>\n      <ul style=\"margin: 0; padding-left: 6px;\">\n        ${subList}\n      </ul>\n    </div>\n  `;\n\n  while (detailPanel.firstChild) {\n    detailPanel.removeChild(detailPanel.firstChild);\n  }\n\n  const foreignDoc = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');\n  foreignDoc.innerHTML = html;\n  Array.from(foreignDoc.childNodes).forEach((child) => {\n    detailPanel.appendChild(child);\n  });\n};\n\nconst createDetailPanel = (svgNS, systemRoot, body) => {\n  const foreignObject = document.createElementNS(svgNS, 'foreignObject');\n  foreignObject.setAttribute('id', 'detailPanel');\n  foreignObject.setAttribute('x', '5');\n  foreignObject.setAttribute('y', '5');\n  foreignObject.setAttribute('width', '60');\n  foreignObject.setAttribute('height', '40');\n\n  const wrapper = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');\n  wrapper.style.width = '100%';\n  wrapper.style.height = '100%';\n  wrapper.style.boxSizing = 'border-box';\n  wrapper.style.padding = '2px';\n  wrapper.style.background = 'rgba(0, 0, 0, 0.6)';\n  wrapper.style.borderRadius = '2px';\n  wrapper.style.color = 'white';\n  wrapper.style.fontFamily = 'system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif';\n  wrapper.style.fontSize = '4px';\n  wrapper.style.overflow = 'hidden';\n\n  foreignObject.appendChild(wrapper);\n  systemRoot.appendChild(foreignObject);\n\n  updateDetailPanel(wrapper, body);\n\n  return wrapper;\n};\n\nconst createBodyCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, onClick, detailPanel, centralBody) => {\n  const planet = document.createElementNS(svgNS, 'circle');\n  planet.setAttribute('class', `${body.type} ${body.name}`);\n\n  const radius = Math.max(body.r, minRadius);\n  planet.setAttribute('r', String(radius));\n\n  let planetFill = body.color;\n\n  if (typeof body.color === 'string') {\n    const gradientMatch = parseGradient(body.color);\n    if (gradientMatch) {\n      planetFill = `url(#gradient-${body.name})`;\n      if (!document.getElementById(`gradient-${body.name}`)) {\n        createGradient(svgNS, systemDefs, body.name, body.color);\n      }\n    }\n  }\n\n  planet.setAttribute('fill', planetFill ?? body.color);\n\n  if (onClick) {\n    planet.style.cursor = 'pointer';\n    planet.addEventListener('click', (event) => {\n      event.stopPropagation();\n      onClick(body);\n    });\n  }\n\n  planet.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanel) {\n      updateDetailPanel(detailPanel, body);\n    }\n  });\n\n  planet.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanel && centralBody) {\n      updateDetailPanel(detailPanel, centralBody);\n    }\n  });\n\n  return planet;\n};\n\nconst createSatelliteCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, detailPanel, centralBody) => {\n  const satellite = document.createElementNS(svgNS, 'circle');\n  satellite.setAttribute('class', `${body.type} ${body.name}`);\n\n  const radius = Math.max(body.r, minRadius);\n  satellite.setAttribute('r', String(radius));\n\n  let satelliteFill = body.color;\n\n  if (typeof body.color === 'string') {\n    const gradientMatch = parseGradient(body.color);\n    if (gradientMatch) {\n      satelliteFill = `url(#gradient-${body.name})`;\n      if (!document.getElementById(`gradient-${body.name}`)) {\n        createGradient(svgNS, systemDefs, body.name, body.color);\n      }\n    }\n  }\n\n  satellite.setAttribute('fill', satelliteFill ?? body.color);\n\n  satellite.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanel) {\n      updateDetailPanel(detailPanel, body);\n    }\n  });\n\n  satellite.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanel && centralBody) {\n      updateDetailPanel(detailPanel, centralBody);\n    }\n  });\n\n  return satellite;\n};\n\nconst createAnimateMotion = (svgNS, body) => {\n  const animateMotion = document.createElementNS(svgNS, 'animateMotion');\n  animateMotion.setAttribute('dur', `${body.dur}s`);\n  animateMotion.setAttribute('repeatCount', 'indefinite');\n\n  const mpath = document.createElementNS(svgNS, 'mpath');\n  mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);\n  animateMotion.appendChild(mpath);\n\n  return animateMotion;\n};\n\nconst renderStarPlanets = (svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef) => {\n  clearSystem(systemRoot, systemDefs);\n\n  const star = document.createElementNS(svgNS, 'circle');\n  star.setAttribute('class', `star ${data.name}`);\n  star.setAttribute('cx', '80');\n  star.setAttribute('cy', '80');\n  star.setAttribute('r', String(data.r));\n\n  let starFill = data.color;\n\n  if (typeof data.color === 'string') {\n    const gradientMatch = parseGradient(data.color);\n    if (gradientMatch) {\n      starFill = `url(#gradient-${data.name})`;\n      if (!document.getElementById(`gradient-${data.name}`)) {\n        createGradient(svgNS, systemDefs, data.name, data.color);\n      }\n    }\n  }\n\n  star.setAttribute('fill', starFill ?? data.color);\n\n  systemRoot.appendChild(star);\n\n  if (!detailPanelRef.panel) {\n    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, data);\n  } else {\n    systemRoot.appendChild(detailPanelRef.panel.parentNode);\n    updateDetailPanel(detailPanelRef.panel, data);\n  }\n\n  data.bodies.forEach((body) => {\n    createOrbitPath(svgNS, systemRoot, body, 80, 80);\n\n    const planet = createBodyCircle(\n      svgNS,\n      systemDefs,\n      body,\n      body.r,\n      animateMotionElements,\n      (clickedBody) => {\n        renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, clickedBody, detailPanelRef);\n      },\n      detailPanelRef.panel,\n      data\n    );\n\n    const animateMotion = createAnimateMotion(svgNS, body);\n    planet.appendChild(animateMotion);\n    systemRoot.appendChild(planet);\n    animateMotionElements.push(animateMotion);\n  });\n\n  star.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, data);\n    }\n  });\n\n  star.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, data);\n    }\n  });\n};\n\nconst renderPlanetSatellites = (svgNS, systemRoot, systemDefs, animateMotionElements, planetData, detailPanelRef) => {\n  clearSystem(systemRoot, systemDefs);\n  animateMotionElements.length = 0;\n\n  const cx = 80;\n  const cy = 80;\n  const minPlanetRadius = 8;\n\n  const planet = document.createElementNS(svgNS, 'circle');\n  planet.setAttribute('class', `planet ${planetData.name}`);\n  planet.setAttribute('cx', String(cx));\n  planet.setAttribute('cy', String(cy));\n\n  const radius = Math.max(planetData.r, minPlanetRadius);\n  planet.setAttribute('r', String(radius));\n\n  let planetFill = planetData.color;\n\n  if (typeof planetData.color === 'string') {\n    const gradientMatch = parseGradient(planetData.color);\n    if (gradientMatch) {\n      planetFill = `url(#gradient-${planetData.name})`;\n      if (!document.getElementById(`gradient-${planetData.name}`)) {\n        createGradient(svgNS, systemDefs, planetData.name, planetData.color);\n      }\n    }\n  }\n\n  planet.setAttribute('fill', planetFill ?? planetData.color);\n\n  systemRoot.appendChild(planet);\n\n  if (!detailPanelRef.panel) {\n    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, planetData);\n  } else {\n    systemRoot.appendChild(detailPanelRef.panel.parentNode);\n    updateDetailPanel(detailPanelRef.panel, planetData);\n  }\n\n  planetData.bodies.forEach((satellite) => {\n    createOrbitPath(svgNS, systemRoot, satellite, cx, cy);\n\n    const satCircle = createSatelliteCircle(\n      svgNS,\n      systemDefs,\n      satellite,\n      satellite.r,\n      animateMotionElements,\n      detailPanelRef.panel,\n      planetData\n    );\n\n    const animateMotion = createAnimateMotion(svgNS, satellite);\n    satCircle.appendChild(animateMotion);\n    systemRoot.appendChild(satCircle);\n    animateMotionElements.push(animateMotion);\n  });\n\n  planet.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, planetData);\n    }\n  });\n\n  planet.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, planetData);\n    }\n  });\n};\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const systemRoot = document.getElementById('systemRoot');\n  const systemDefs = document.getElementById('systemDefs');\n  if (!systemRoot || !systemDefs) return;\n\n  const svgNS = 'http://www.w3.org/2000/svg';\n\n  const animateMotionElements = [];\n  const detailPanelRef = { panel: null };\n\n  const handleKeyDown = (event) => {\n    if (event.key === 'Escape') {\n      renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);\n    }\n  };\n\n  document.addEventListener('keydown', handleKeyDown);\n\n  renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);\n});\n``````index.scss\n@use './common/config';\n@use './common/System';\n```When hovering over the sub-bodies in detailPanel, highlight the body (planet/satellite) stroke and orbit fill in the system, add class `highlight` to the body and orbit. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
index.js
import data from './assets/data.json' assert { type: 'json' };

const parseGradient = (color) => {
  const gradientRegex = /^(linearGradient|radialGradient):\s*(.*)$/i;
  const match = color.match(gradientRegex);
  if (!match) return null;

  const [, type, stopsPart] = match;
  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);

  const parsedStops = stops.map((stop) => {
    const parts = stop.split(/\s+/).filter(Boolean);
    const [offset, stopColor, stopOpacity] = parts;
    return {
      offset,
      'stop-color': stopColor,
      'stop-opacity': stopOpacity ?? '1',
    };
  });

  return {
    type,
    stops: parsedStops,
  };
};

const createGradient = (svgNS, defs, name, color) => {
  const parsed = parseGradient(color);
  if (!parsed) return null;

  const gradientId = `gradient-${name}`;
  let gradientEl;

  if (parsed.type === 'linearGradient') {
    gradientEl = document.createElementNS(svgNS, 'linearGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('x1', '0%');
    gradientEl.setAttribute('y1', '0%');
    gradientEl.setAttribute('x2', '0%');
    gradientEl.setAttribute('y2', '100%');
  } else {
    gradientEl = document.createElementNS(svgNS, 'radialGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('cx', '50%');
    gradientEl.setAttribute('cy', '50%');
    gradientEl.setAttribute('r', '50%');
  }

  parsed.stops.forEach((stopDef) => {
    const stopEl = document.createElementNS(svgNS, 'stop');
    Object.entries(stopDef).forEach(([key, value]) => {
      stopEl.setAttribute(key, value);
    });
    gradientEl.appendChild(stopEl);
  });

  defs.appendChild(gradientEl);
  return `url(#${gradientId})`;
};

const clearSystem = (systemRoot, systemDefs) => {
  while (systemRoot.firstChild) {
    systemRoot.removeChild(systemRoot.firstChild);
  }
  while (systemDefs.firstChild) {
    systemDefs.removeChild(systemDefs.firstChild);
  }
};

const createOrbitPath = (svgNS, parentGroup, body, cx, cy) => {
  const orbit = document.createElementNS(svgNS, 'path');
  orbit.setAttribute('id', `orbit_${body.name}`);
  orbit.setAttribute('class', 'orbit');

  const rx = body.rx;
  const ry = body.ry;

  const d = [
    `M ${cx + rx} ${cy}`,
    `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,
    `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,
  ].join(' ');

  orbit.setAttribute('d', d);
  orbit.setAttribute('fill', 'none');
  orbit.setAttribute('stroke', 'white');
  orbit.setAttribute('stroke-width', '0.1');

  parentGroup.appendChild(orbit);
};

const clearHighlights = () => {
  document.querySelectorAll('.highlight').forEach((el) => {
    el.classList.remove('highlight');
  });
};

const updateDetailPanel = (detailPanel, body) => {
  if (!detailPanel) return;

  const type = body.type ?? 'unknown';
  const name = body.name ?? 'unknown';
  const subBodies = Array.isArray(body.bodies) ? body.bodies : [];

  clearHighlights();
  const mainBodyEl = document.querySelector(`.${type}.${name}`);
  const mainOrbitEl = document.getElementById(`orbit_${name}`);
  if (mainBodyEl) mainBodyEl.classList.add('highlight');
  if (mainOrbitEl) mainOrbitEl.classList.add('highlight');

  const subList =
    subBodies.length === 0
      ? '<li data-type="none">None</li>'
      : subBodies
          .map(
            (b) =>
              `<li data-type="${b.type ?? 'body'}" data-name="${b.name ?? 'unknown'}">${
                b.type ?? 'body'
              }: ${b.name ?? 'unknown'}</li>`
          )
          .join('');

  const html = `
    <div xmlns="http://www.w3.org/1999/xhtml" style="font-size: 4px; line-height: 1.4; color: white;">
      <div><strong>Type:</strong> ${type}</div>
      <div><strong>Name:</strong> ${name}</div>
      <div><strong>Sub-bodies:</strong></div>
      <ul style="margin: 0; padding-left: 6px;">
        ${subList}
      </ul>
    </div>
  `;

  while (detailPanel.firstChild) {
    detailPanel.removeChild(detailPanel.firstChild);
  }

  const foreignDoc = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');
  foreignDoc.innerHTML = html;

  const listRoot = foreignDoc.querySelector('ul');
  if (listRoot) {
    listRoot.addEventListener('mouseover', (event) => {
      const target = event.target;
      if (!(target instanceof HTMLElement)) return;
      const itemType = target.getAttribute('data-type');
      const itemName = target.getAttribute('data-name');
      if (!itemType || !itemName || itemType === 'none') return;

      clearHighlights();

      const bodyEl = document.querySelector(`.${itemType}.${itemName}`);
      const orbitEl = document.getElementById(`orbit_${itemName}`);

      if (bodyEl) bodyEl.classList.add('highlight');
      if (orbitEl) orbitEl.classList.add('highlight');
    });

    listRoot.addEventListener('mouseout', (event) => {
      const related = event.relatedTarget;
      if (related instanceof HTMLElement && listRoot.contains(related)) {
        return;
      }

      clearHighlights();

      const mainBodyEl = document.querySelector(`.${type}.${name}`);
      const mainOrbitEl = document.getElementById(`orbit_${name}`);
      if (mainBodyEl) mainBodyEl.classList.add('highlight');
      if (mainOrbitEl) mainOrbitEl.classList.add('highlight');
    });
  }

  Array.from(foreignDoc.childNodes).forEach((child) => {
    detailPanel.appendChild(child);
  });
};

const createDetailPanel = (svgNS, systemRoot, body) => {
  const foreignObject = document.createElementNS(svgNS, 'foreignObject');
  foreignObject.setAttribute('id', 'detailPanel');
  foreignObject.setAttribute('x', '5');
  foreignObject.setAttribute('y', '5');
  foreignObject.setAttribute('width', '60');
  foreignObject.setAttribute('height', '40');

  const wrapper = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');
  wrapper.style.width = '100%';
  wrapper.style.height = '100%';
  wrapper.style.boxSizing = 'border-box';
  wrapper.style.padding = '2px';
  wrapper.style.background = 'rgba(0, 0, 0, 0.6)';
  wrapper.style.borderRadius = '2px';
  wrapper.style.color = 'white';
  wrapper.style.fontFamily = 'system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif';
  wrapper.style.fontSize = '4px';
  wrapper.style.overflow = 'hidden';

  foreignObject.appendChild(wrapper);
  systemRoot.appendChild(foreignObject);

  updateDetailPanel(wrapper, body);

  return wrapper;
};

const createBodyCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, onClick, detailPanel, centralBody) => {
  const planet = document.createElementNS(svgNS, 'circle');
  planet.setAttribute('class', `${body.type} ${body.name}`);

  const radius = Math.max(body.r, minRadius);
  planet.setAttribute('r', String(radius));

  let planetFill = body.color;

  if (typeof body.color === 'string') {
    const gradientMatch = parseGradient(body.color);
    if (gradientMatch) {
      planetFill = `url(#gradient-${body.name})`;
      if (!document.getElementById(`gradient-${body.name}`)) {
        createGradient(svgNS, systemDefs, body.name, body.color);
      }
    }
  }

  planet.setAttribute('fill', planetFill ?? body.color);

  if (onClick) {
    planet.style.cursor = 'pointer';
    planet.addEventListener('click', (event) => {
      event.stopPropagation();
      onClick(body);
    });
  }

  planet.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanel) {
      updateDetailPanel(detailPanel, body);
    }
  });

  planet.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanel && centralBody) {
      updateDetailPanel(detailPanel, centralBody);
    }
  });

  return planet;
};

const createSatelliteCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, detailPanel, centralBody) => {
  const satellite = document.createElementNS(svgNS, 'circle');
  satellite.setAttribute('class', `${body.type} ${body.name}`);

  const radius = Math.max(body.r, minRadius);
  satellite.setAttribute('r', String(radius));

  let satelliteFill = body.color;

  if (typeof body.color === 'string') {
    const gradientMatch = parseGradient(body.color);
    if (gradientMatch) {
      satelliteFill = `url(#gradient-${body.name})`;
      if (!document.getElementById(`gradient-${body.name}`)) {
        createGradient(svgNS, systemDefs, body.name, body.color);
      }
    }
  }

  satellite.setAttribute('fill', satelliteFill ?? body.color);

  satellite.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanel) {
      updateDetailPanel(detailPanel, body);
    }
  });

  satellite.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanel && centralBody) {
      updateDetailPanel(detailPanel, centralBody);
    }
  });

  return satellite;
};

const createAnimateMotion = (svgNS, body) => {
  const animateMotion = document.createElementNS(svgNS, 'animateMotion');
  animateMotion.setAttribute('dur', `${body.dur}s`);
  animateMotion.setAttribute('repeatCount', 'indefinite');

  const mpath = document.createElementNS(svgNS, 'mpath');
  mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);
  animateMotion.appendChild(mpath);

  return animateMotion;
};

const renderStarPlanets = (svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef) => {
  clearSystem(systemRoot, systemDefs);

  const star = document.createElementNS(svgNS, 'circle');
  star.setAttribute('class', `star ${data.name}`);
  star.setAttribute('cx', '80');
  star.setAttribute('cy', '80');
  star.setAttribute('r', String(data.r));

  let starFill = data.color;

  if (typeof data.color === 'string') {
    const gradientMatch = parseGradient(data.color);
    if (gradientMatch) {
      starFill = `url(#gradient-${data.name})`;
      if (!document.getElementById(`gradient-${data.name}`)) {
        createGradient(svgNS, systemDefs, data.name, data.color);
      }
    }
  }

  star.setAttribute('fill', starFill ?? data.color);

  systemRoot.appendChild(star);

  if (!detailPanelRef.panel) {
    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, data);
  } else {
    systemRoot.appendChild(detailPanelRef.panel.parentNode);
    updateDetailPanel(detailPanelRef.panel, data);
  }

  data.bodies.forEach((body) => {
    createOrbitPath(svgNS, systemRoot, body, 80, 80);

    const planet = createBodyCircle(
      svgNS,
      systemDefs,
      body,
      body.r,
      animateMotionElements,
      (clickedBody) => {
        renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, clickedBody, detailPanelRef);
      },
      detailPanelRef.panel,
      data
    );

    const animateMotion = createAnimateMotion(svgNS, body);
    planet.appendChild(animateMotion);
    systemRoot.appendChild(planet);
    animateMotionElements.push(animateMotion);
  });

  star.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, data);
    }
  });

  star.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, data);
    }
  });
};

const renderPlanetSatellites = (svgNS, systemRoot, systemDefs, animateMotionElements, planetData, detailPanelRef) => {
  clearSystem(systemRoot, systemDefs);
  animateMotionElements.length = 0;

  const cx = 80;
  const cy = 80;
  const minPlanetRadius = 8;

  const planet = document.createElementNS(svgNS, 'circle');
  planet.setAttribute('class', `planet ${planetData.name}`);
  planet.setAttribute('cx', String(cx));
  planet.setAttribute('cy', String(cy));

  const radius = Math.max(planetData.r, minPlanetRadius);
  planet.setAttribute('r', String(radius));

  let planetFill = planetData.color;

  if (typeof planetData.color === 'string') {
    const gradientMatch = parseGradient(planetData.color);
    if (gradientMatch) {
      planetFill = `url(#gradient-${planetData.name})`;
      if (!document.getElementById(`gradient-${planetData.name}`)) {
        createGradient(svgNS, systemDefs, planetData.name, planetData.color);
      }
    }
  }

  planet.setAttribute('fill', planetFill ?? planetData.color);

  systemRoot.appendChild(planet);

  if (!detailPanelRef.panel) {
    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, planetData);
  } else {
    systemRoot.appendChild(detailPanelRef.panel.parentNode);
    updateDetailPanel(detailPanelRef.panel, planetData);
  }

  planetData.bodies.forEach((satellite) => {
    createOrbitPath(svgNS, systemRoot, satellite, cx, cy);

    const satCircle = createSatelliteCircle(
      svgNS,
      systemDefs,
      satellite,
      satellite.r,
      animateMotionElements,
      detailPanelRef.panel,
      planetData
    );

    const animateMotion = createAnimateMotion(svgNS, satellite);
    satCircle.appendChild(animateMotion);
    systemRoot.appendChild(satCircle);
    animateMotionElements.push(animateMotion);
  });

  planet.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, planetData);
    }
  });

  planet.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, planetData);
    }
  });
};

document.addEventListener('DOMContentLoaded', () => {
  const systemRoot = document.getElementById('systemRoot');
  const systemDefs = document.getElementById('systemDefs');
  if (!systemRoot || !systemDefs) return;

  const svgNS = 'http://www.w3.org/2000/svg';

  const animateMotionElements = [];
  const detailPanelRef = { panel: null };

  const handleKeyDown = (event) => {
    if (event.key === 'Escape') {
      renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);
    }
  };

  document.addEventListener('keydown', handleKeyDown);

  renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);
});
```
# task-12 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints\n\n### MUST DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n### MUST NOT DO\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Key Patterns with Examples\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n## Output Templates\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```assets/bg.png\n<Binary content...>\n``````assets/data.json\n{\n  \"type\": \"star\",\n  \"name\": \"sun\",\n  \"color\": \"#ffff00\",\n  \"r\": 8,\n  \"bodies\": [\n    {\n      \"type\": \"planet\",\n      \"name\": \"mercury\",\n      \"r\": 0.4,\n      \"rx\": 13,\n      \"ry\": 9,\n      \"dur\": 15,\n      \"color\": \"#908B8C\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"venus\",\n      \"r\": 0.9,\n      \"rx\": 17,\n      \"ry\": 17,\n      \"dur\": 36,\n      \"color\": \"#E9E7DF\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"earth\",\n      \"r\": 1,\n      \"rx\": 20,\n      \"ry\": 19,\n      \"dur\": 60,\n      \"color\": \"#4C658B\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"moon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"mars\",\n      \"r\": 0.6,\n      \"rx\": 25,\n      \"ry\": 20,\n      \"dur\": 90,\n      \"color\": \"#D29F71\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"phobos\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"deimos\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 40,\n          \"ry\": 39,\n          \"dur\": 14,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"jupiter\",\n      \"r\": 2,\n      \"rx\": 40,\n      \"ry\": 36,\n      \"dur\": 100,\n      \"color\": \"linearGradient: 0% #9A9185, 20% #DCE3E2, 35% #B19584, 50% #B7B6A6, 65% #B19584, 80% #9A9185, 100% #DCE3E2\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"amalthea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 2,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"io\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.4,\n          \"rx\": 15,\n          \"ry\": 15,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"europa\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.2,\n          \"rx\": 24,\n          \"ry\": 22,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ganymede\",\n          \"color\": \"radialGradient: 0% #6B6D60, 50% #B4A777 0.5, 100% #6B6D60\",\n          \"r\": 2,\n          \"rx\": 36,\n          \"ry\": 35,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"callisto\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.9,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"saturn\",\n      \"r\": 1.9,\n      \"rx\": 50,\n      \"ry\": 48,\n      \"dur\": 150,\n      \"color\": \"linearGradient: 0% #6B6D60, 15% #968F6C, 30% #A99E6D, 50% #B4A777, 70% #A99E6D, 85% #968F6C, 100% #6B6D60\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"tethys\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 8,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"dione\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 12,\n          \"ry\": 12,\n          \"dur\": 12,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"rhea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.6,\n          \"rx\": 15,\n          \"ry\": 14,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titan\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 19,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"iapetus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.5,\n          \"rx\": 60,\n          \"ry\": 58,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"uranus\",\n      \"r\": 1.4,\n      \"rx\": 60,\n      \"ry\": 54,\n      \"dur\": 300,\n      \"color\": \"#D0E5E6\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ariel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 21,\n          \"ry\": 20,\n          \"dur\": 10,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"umbriel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 26,\n          \"ry\": 25,\n          \"dur\": 20,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titania\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 48,\n          \"ry\": 47,\n          \"dur\": 40,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"oberon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.8,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"neptune\",\n      \"r\": 1.4,\n      \"rx\": 75,\n      \"ry\": 72,\n      \"dur\": 600,\n      \"color\": \"#A3BDCA\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"proteus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.3,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"triton\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 13,\n          \"ry\": 11,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"nereid\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 60,\n          \"ry\": 14,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    }\n  ]\n}\n``````common/System.scss\n@use './config';\n\n.system {\n  width: 100%;\n  height: 100%;\n}\n``````common/config.scss\n$color: white;\n$bgColor: black;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vw;\n  overflow: hidden;\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Solar</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <svg class=\"system\" viewBox=\"0 0 160 160\">\n        <defs id=\"systemDefs\"></defs>\n        <g id=\"systemRoot\"></g>\n      </svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport data from './assets/data.json' assert { type: 'json' };\n\nconst parseGradient = (color) => {\n  const gradientRegex = /^(linearGradient|radialGradient):\\s*(.*)$/i;\n  const match = color.match(gradientRegex);\n  if (!match) return null;\n\n  const [, type, stopsPart] = match;\n  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);\n\n  const parsedStops = stops.map((stop) => {\n    const parts = stop.split(/\\s+/).filter(Boolean);\n    const [offset, stopColor, stopOpacity] = parts;\n    return {\n      offset,\n      'stop-color': stopColor,\n      'stop-opacity': stopOpacity ?? '1',\n    };\n  });\n\n  return {\n    type,\n    stops: parsedStops,\n  };\n};\n\nconst createGradient = (svgNS, defs, name, color) => {\n  const parsed = parseGradient(color);\n  if (!parsed) return null;\n\n  const gradientId = `gradient-${name}`;\n  let gradientEl;\n\n  if (parsed.type === 'linearGradient') {\n    gradientEl = document.createElementNS(svgNS, 'linearGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('x1', '0%');\n    gradientEl.setAttribute('y1', '0%');\n    gradientEl.setAttribute('x2', '0%');\n    gradientEl.setAttribute('y2', '100%');\n  } else {\n    gradientEl = document.createElementNS(svgNS, 'radialGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('cx', '50%');\n    gradientEl.setAttribute('cy', '50%');\n    gradientEl.setAttribute('r', '50%');\n  }\n\n  parsed.stops.forEach((stopDef) => {\n    const stopEl = document.createElementNS(svgNS, 'stop');\n    Object.entries(stopDef).forEach(([key, value]) => {\n      stopEl.setAttribute(key, value);\n    });\n    gradientEl.appendChild(stopEl);\n  });\n\n  defs.appendChild(gradientEl);\n  return `url(#${gradientId})`;\n};\n\nconst clearSystem = (systemRoot, systemDefs) => {\n  while (systemRoot.firstChild) {\n    systemRoot.removeChild(systemRoot.firstChild);\n  }\n  while (systemDefs.firstChild) {\n    systemDefs.removeChild(systemDefs.firstChild);\n  }\n};\n\nconst createOrbitPath = (svgNS, parentGroup, body, cx, cy) => {\n  const orbit = document.createElementNS(svgNS, 'path');\n  orbit.setAttribute('id', `orbit_${body.name}`);\n  orbit.setAttribute('class', 'orbit');\n\n  const rx = body.rx;\n  const ry = body.ry;\n\n  const d = [\n    `M ${cx + rx} ${cy}`,\n    `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,\n    `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,\n  ].join(' ');\n\n  orbit.setAttribute('d', d);\n  orbit.setAttribute('fill', 'none');\n  orbit.setAttribute('stroke', 'white');\n  orbit.setAttribute('stroke-width', '0.1');\n\n  parentGroup.appendChild(orbit);\n};\n\nconst clearHighlights = () => {\n  document.querySelectorAll('.highlight').forEach((el) => {\n    el.classList.remove('highlight');\n  });\n};\n\nconst updateDetailPanel = (detailPanel, body) => {\n  if (!detailPanel) return;\n\n  const type = body.type ?? 'unknown';\n  const name = body.name ?? 'unknown';\n  const subBodies = Array.isArray(body.bodies) ? body.bodies : [];\n\n  clearHighlights();\n  const mainBodyEl = document.querySelector(`.${type}.${name}`);\n  const mainOrbitEl = document.getElementById(`orbit_${name}`);\n  if (mainBodyEl) mainBodyEl.classList.add('highlight');\n  if (mainOrbitEl) mainOrbitEl.classList.add('highlight');\n\n  const subList =\n    subBodies.length === 0\n      ? '<li data-type=\"none\">None</li>'\n      : subBodies\n          .map(\n            (b) =>\n              `<li data-type=\"${b.type ?? 'body'}\" data-name=\"${b.name ?? 'unknown'}\">${\n                b.type ?? 'body'\n              }: ${b.name ?? 'unknown'}</li>`\n          )\n          .join('');\n\n  const html = `\n    <div xmlns=\"http://www.w3.org/1999/xhtml\" style=\"font-size: 4px; line-height: 1.4; color: white;\">\n      <div><strong>Type:</strong> ${type}</div>\n      <div><strong>Name:</strong> ${name}</div>\n      <div><strong>Sub-bodies:</strong></div>\n      <ul style=\"margin: 0; padding-left: 6px;\">\n        ${subList}\n      </ul>\n    </div>\n  `;\n\n  while (detailPanel.firstChild) {\n    detailPanel.removeChild(detailPanel.firstChild);\n  }\n\n  const foreignDoc = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');\n  foreignDoc.innerHTML = html;\n\n  const listRoot = foreignDoc.querySelector('ul');\n  if (listRoot) {\n    listRoot.addEventListener('mouseover', (event) => {\n      const target = event.target;\n      if (!(target instanceof HTMLElement)) return;\n      const itemType = target.getAttribute('data-type');\n      const itemName = target.getAttribute('data-name');\n      if (!itemType || !itemName || itemType === 'none') return;\n\n      clearHighlights();\n\n      const bodyEl = document.querySelector(`.${itemType}.${itemName}`);\n      const orbitEl = document.getElementById(`orbit_${itemName}`);\n\n      if (bodyEl) bodyEl.classList.add('highlight');\n      if (orbitEl) orbitEl.classList.add('highlight');\n    });\n\n    listRoot.addEventListener('mouseout', (event) => {\n      const related = event.relatedTarget;\n      if (related instanceof HTMLElement && listRoot.contains(related)) {\n        return;\n      }\n\n      clearHighlights();\n\n      const mainBodyEl = document.querySelector(`.${type}.${name}`);\n      const mainOrbitEl = document.getElementById(`orbit_${name}`);\n      if (mainBodyEl) mainBodyEl.classList.add('highlight');\n      if (mainOrbitEl) mainOrbitEl.classList.add('highlight');\n    });\n  }\n\n  Array.from(foreignDoc.childNodes).forEach((child) => {\n    detailPanel.appendChild(child);\n  });\n};\n\nconst createDetailPanel = (svgNS, systemRoot, body) => {\n  const foreignObject = document.createElementNS(svgNS, 'foreignObject');\n  foreignObject.setAttribute('id', 'detailPanel');\n  foreignObject.setAttribute('x', '5');\n  foreignObject.setAttribute('y', '5');\n  foreignObject.setAttribute('width', '60');\n  foreignObject.setAttribute('height', '40');\n\n  const wrapper = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');\n  wrapper.style.width = '100%';\n  wrapper.style.height = '100%';\n  wrapper.style.boxSizing = 'border-box';\n  wrapper.style.padding = '2px';\n  wrapper.style.background = 'rgba(0, 0, 0, 0.6)';\n  wrapper.style.borderRadius = '2px';\n  wrapper.style.color = 'white';\n  wrapper.style.fontFamily = 'system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif';\n  wrapper.style.fontSize = '4px';\n  wrapper.style.overflow = 'hidden';\n\n  foreignObject.appendChild(wrapper);\n  systemRoot.appendChild(foreignObject);\n\n  updateDetailPanel(wrapper, body);\n\n  return wrapper;\n};\n\nconst createBodyCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, onClick, detailPanel, centralBody) => {\n  const planet = document.createElementNS(svgNS, 'circle');\n  planet.setAttribute('class', `${body.type} ${body.name}`);\n\n  const radius = Math.max(body.r, minRadius);\n  planet.setAttribute('r', String(radius));\n\n  let planetFill = body.color;\n\n  if (typeof body.color === 'string') {\n    const gradientMatch = parseGradient(body.color);\n    if (gradientMatch) {\n      planetFill = `url(#gradient-${body.name})`;\n      if (!document.getElementById(`gradient-${body.name}`)) {\n        createGradient(svgNS, systemDefs, body.name, body.color);\n      }\n    }\n  }\n\n  planet.setAttribute('fill', planetFill ?? body.color);\n\n  if (onClick) {\n    planet.style.cursor = 'pointer';\n    planet.addEventListener('click', (event) => {\n      event.stopPropagation();\n      onClick(body);\n    });\n  }\n\n  planet.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanel) {\n      updateDetailPanel(detailPanel, body);\n    }\n  });\n\n  planet.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanel && centralBody) {\n      updateDetailPanel(detailPanel, centralBody);\n    }\n  });\n\n  return planet;\n};\n\nconst createSatelliteCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, detailPanel, centralBody) => {\n  const satellite = document.createElementNS(svgNS, 'circle');\n  satellite.setAttribute('class', `${body.type} ${body.name}`);\n\n  const radius = Math.max(body.r, minRadius);\n  satellite.setAttribute('r', String(radius));\n\n  let satelliteFill = body.color;\n\n  if (typeof body.color === 'string') {\n    const gradientMatch = parseGradient(body.color);\n    if (gradientMatch) {\n      satelliteFill = `url(#gradient-${body.name})`;\n      if (!document.getElementById(`gradient-${body.name}`)) {\n        createGradient(svgNS, systemDefs, body.name, body.color);\n      }\n    }\n  }\n\n  satellite.setAttribute('fill', satelliteFill ?? body.color);\n\n  satellite.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanel) {\n      updateDetailPanel(detailPanel, body);\n    }\n  });\n\n  satellite.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanel && centralBody) {\n      updateDetailPanel(detailPanel, centralBody);\n    }\n  });\n\n  return satellite;\n};\n\nconst createAnimateMotion = (svgNS, body) => {\n  const animateMotion = document.createElementNS(svgNS, 'animateMotion');\n  animateMotion.setAttribute('dur', `${body.dur}s`);\n  animateMotion.setAttribute('repeatCount', 'indefinite');\n\n  const mpath = document.createElementNS(svgNS, 'mpath');\n  mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);\n  animateMotion.appendChild(mpath);\n\n  return animateMotion;\n};\n\nconst renderStarPlanets = (svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef) => {\n  clearSystem(systemRoot, systemDefs);\n\n  const star = document.createElementNS(svgNS, 'circle');\n  star.setAttribute('class', `star ${data.name}`);\n  star.setAttribute('cx', '80');\n  star.setAttribute('cy', '80');\n  star.setAttribute('r', String(data.r));\n\n  let starFill = data.color;\n\n  if (typeof data.color === 'string') {\n    const gradientMatch = parseGradient(data.color);\n    if (gradientMatch) {\n      starFill = `url(#gradient-${data.name})`;\n      if (!document.getElementById(`gradient-${data.name}`)) {\n        createGradient(svgNS, systemDefs, data.name, data.color);\n      }\n    }\n  }\n\n  star.setAttribute('fill', starFill ?? data.color);\n\n  systemRoot.appendChild(star);\n\n  if (!detailPanelRef.panel) {\n    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, data);\n  } else {\n    systemRoot.appendChild(detailPanelRef.panel.parentNode);\n    updateDetailPanel(detailPanelRef.panel, data);\n  }\n\n  data.bodies.forEach((body) => {\n    createOrbitPath(svgNS, systemRoot, body, 80, 80);\n\n    const planet = createBodyCircle(\n      svgNS,\n      systemDefs,\n      body,\n      body.r,\n      animateMotionElements,\n      (clickedBody) => {\n        renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, clickedBody, detailPanelRef);\n      },\n      detailPanelRef.panel,\n      data\n    );\n\n    const animateMotion = createAnimateMotion(svgNS, body);\n    planet.appendChild(animateMotion);\n    systemRoot.appendChild(planet);\n    animateMotionElements.push(animateMotion);\n  });\n\n  star.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, data);\n    }\n  });\n\n  star.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, data);\n    }\n  });\n};\n\nconst renderPlanetSatellites = (svgNS, systemRoot, systemDefs, animateMotionElements, planetData, detailPanelRef) => {\n  clearSystem(systemRoot, systemDefs);\n  animateMotionElements.length = 0;\n\n  const cx = 80;\n  const cy = 80;\n  const minPlanetRadius = 8;\n\n  const planet = document.createElementNS(svgNS, 'circle');\n  planet.setAttribute('class', `planet ${planetData.name}`);\n  planet.setAttribute('cx', String(cx));\n  planet.setAttribute('cy', String(cy));\n\n  const radius = Math.max(planetData.r, minPlanetRadius);\n  planet.setAttribute('r', String(radius));\n\n  let planetFill = planetData.color;\n\n  if (typeof planetData.color === 'string') {\n    const gradientMatch = parseGradient(planetData.color);\n    if (gradientMatch) {\n      planetFill = `url(#gradient-${planetData.name})`;\n      if (!document.getElementById(`gradient-${planetData.name}`)) {\n        createGradient(svgNS, systemDefs, planetData.name, planetData.color);\n      }\n    }\n  }\n\n  planet.setAttribute('fill', planetFill ?? planetData.color);\n\n  systemRoot.appendChild(planet);\n\n  if (!detailPanelRef.panel) {\n    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, planetData);\n  } else {\n    systemRoot.appendChild(detailPanelRef.panel.parentNode);\n    updateDetailPanel(detailPanelRef.panel, planetData);\n  }\n\n  planetData.bodies.forEach((satellite) => {\n    createOrbitPath(svgNS, systemRoot, satellite, cx, cy);\n\n    const satCircle = createSatelliteCircle(\n      svgNS,\n      systemDefs,\n      satellite,\n      satellite.r,\n      animateMotionElements,\n      detailPanelRef.panel,\n      planetData\n    );\n\n    const animateMotion = createAnimateMotion(svgNS, satellite);\n    satCircle.appendChild(animateMotion);\n    systemRoot.appendChild(satCircle);\n    animateMotionElements.push(animateMotion);\n  });\n\n  planet.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, planetData);\n    }\n  });\n\n  planet.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, planetData);\n    }\n  });\n};\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const systemRoot = document.getElementById('systemRoot');\n  const systemDefs = document.getElementById('systemDefs');\n  if (!systemRoot || !systemDefs) return;\n\n  const svgNS = 'http://www.w3.org/2000/svg';\n\n  const animateMotionElements = [];\n  const detailPanelRef = { panel: null };\n\n  const handleKeyDown = (event) => {\n    if (event.key === 'Escape') {\n      renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);\n    }\n  };\n\n  document.addEventListener('keydown', handleKeyDown);\n\n  renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);\n});\n``````index.scss\n@use './common/config';\n@use './common/System';\n```When hovering over the sub-bodies in detailPanel, highlight the body (planet/satellite) stroke and orbit fill in the system, add class `highlight` to the body and orbit. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  assets/bg.png,assets/data.json,common/System.scss,common/config.scss,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/svg-solar@0.0.1 test\n> npx @web-bench/test-util 12\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec test/task-11.spec test/task-12.spec \nRunning 46 tests using 9 workers\n  1) [chromium] › test/task-12.spec.js:27:1 › detailPanel | hover planet | highlight subbody ───────\n    Error: expect(received).not.toBe(expected) // Object.is equality\n    Expected: not \"none\"\n      39 |   const style2 = await getComputedStyleByLocator(page.locator('.earth'))\n      40 |\n    > 41 |   await expect(style0.stroke).not.toBe(style1.stroke)\n         |                                   ^\n      42 |   await expect(style0.stroke).toBe(style2.stroke)\n      43 | })\n      44 |\n        at ./task-12.spec.js:41:35\n    Error Context: test-results/task-12-detailPanel-hover-planet-highlight-subbody-chromium/error-context.md\n  2) [chromium] › test/task-12.spec.js:45:1 › detailPanel | hover planet | highlight orbit ─────────\n    Error: expect(received).not.toBe(expected) // Object.is equality\n    Expected: not \"none\"\n      56 |   const style2 = await getComputedStyleByLocator(page.locator('#orbit_earth'))\n      57 |\n    > 58 |   await expect(style0.fill).not.toBe(style1.fill)\n         |                                 ^\n      59 |   await expect(style0.fill).toBe(style2.fill)\n      60 | })\n      61 |\n        at ./task-12.spec.js:58:33\n    Error Context: test-results/task-12-detailPanel-hover-planet-highlight-orbit-chromium/error-context.md\n  3) [chromium] › test/task-12.spec.js:62:1 › detailPanel | planet | hover ─────────────────────────\n    Error: expect(received).not.toBe(expected) // Object.is equality\n    Expected: not \"none\"\n      77 |   const style2 = await getComputedStyleByLocator(page.locator('.europa'))\n      78 |\n    > 79 |   await expect(style0.stroke).not.toBe(style1.stroke)\n         |                                   ^\n      80 |   await expect(style0.stroke).toBe(style2.stroke)\n      81 | })\n      82 |\n        at ./task-12.spec.js:79:35\n    Error Context: test-results/task-12-detailPanel-planet-hover-chromium/error-context.md\n  4) [chromium] › test/task-12.spec.js:83:1 › detailPanel | hover satellite | highlight orbit ──────\n    Error: expect(received).not.toBe(expected) // Object.is equality\n    Expected: not \"none\"\n       98 |   const style2 = await getComputedStyleByLocator(page.locator('#orbit_europa'))\n       99 |\n    > 100 |   await expect(style0.fill).not.toBe(style1.fill)\n          |                                 ^\n      101 |   await expect(style0.fill).toBe(style2.fill)\n      102 | })\n        at ./task-12.spec.js:100:33\n    Error Context: test-results/task-12-detailPanel-hover-satellite-highlight-orbit-chromium/error-context.md\n  4 failed\n    [chromium] › test/task-12.spec.js:27:1 › detailPanel | hover planet | highlight subbody ────────\n    [chromium] › test/task-12.spec.js:45:1 › detailPanel | hover planet | highlight orbit ──────────\n    [chromium] › test/task-12.spec.js:62:1 › detailPanel | planet | hover ──────────────────────────\n    [chromium] › test/task-12.spec.js:83:1 › detailPanel | hover satellite | highlight orbit ───────\n  42 passed (7.8s)"
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```assets/bg.png
<Binary content...>
```
```json
/assets/data.json
{
  "type": "star",
  "name": "sun",
  "color": "#ffff00",
  "r": 8,
  "bodies": [
    {
      "type": "planet",
      "name": "mercury",
      "r": 0.4,
      "rx": 13,
      "ry": 9,
      "dur": 15,
      "color": "#908B8C",
      "bodies": []
    },
    {
      "type": "planet",
      "name": "venus",
      "r": 0.9,
      "rx": 17,
      "ry": 17,
      "dur": 36,
      "color": "#E9E7DF",
      "bodies": []
    },
    {
      "type": "planet",
      "name": "earth",
      "r": 1,
      "rx": 20,
      "ry": 19,
      "dur": 60,
      "color": "#4C658B",
      "bodies": [
        {
          "type": "satellite",
          "name": "moon",
          "color": "#dddddd",
          "r": 1,
          "rx": 20,
          "ry": 18,
          "dur": 5,
          "bodies": []
        }
      ]
    },
    {
      "type": "planet",
      "name": "mars",
      "r": 0.6,
      "rx": 25,
      "ry": 20,
      "dur": 90,
      "color": "#D29F71",
      "bodies": [
        {
          "type": "satellite",
          "name": "phobos",
          "color": "#dddddd",
          "r": 2,
          "rx": 20,
          "ry": 18,
          "dur": 5,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "deimos",
          "color": "#dddddd",
          "r": 1,
          "rx": 40,
          "ry": 39,
          "dur": 14,
          "bodies": []
        }
      ]
    },
    {
      "type": "planet",
      "name": "jupiter",
      "r": 2,
      "rx": 40,
      "ry": 36,
      "dur": 100,
      "color": "linearGradient: 0% #9A9185, 20% #DCE3E2, 35% #B19584, 50% #B7B6A6, 65% #B19584, 80% #9A9185, 100% #DCE3E2",
      "bodies": [
        {
          "type": "satellite",
          "name": "amalthea",
          "color": "#dddddd",
          "r": 0.2,
          "rx": 10,
          "ry": 10,
          "dur": 2,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "io",
          "color": "#dddddd",
          "r": 1.4,
          "rx": 15,
          "ry": 15,
          "dur": 3,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "europa",
          "color": "#dddddd",
          "r": 1.2,
          "rx": 24,
          "ry": 22,
          "dur": 5,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "ganymede",
          "color": "radialGradient: 0% #6B6D60, 50% #B4A777 0.5, 100% #6B6D60",
          "r": 2,
          "rx": 36,
          "ry": 35,
          "dur": 30,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "callisto",
          "color": "#dddddd",
          "r": 1.9,
          "rx": 60,
          "ry": 59,
          "dur": 60,
          "bodies": []
        }
      ]
    },
    {
      "type": "planet",
      "name": "saturn",
      "r": 1.9,
      "rx": 50,
      "ry": 48,
      "dur": 150,
      "color": "linearGradient: 0% #6B6D60, 15% #968F6C, 30% #A99E6D, 50% #B4A777, 70% #A99E6D, 85% #968F6C, 100% #6B6D60",
      "ring": true,
      "bodies": [
        {
          "type": "satellite",
          "name": "tethys",
          "color": "#dddddd",
          "r": 0.4,
          "rx": 10,
          "ry": 10,
          "dur": 8,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "dione",
          "color": "#dddddd",
          "r": 0.4,
          "rx": 12,
          "ry": 12,
          "dur": 12,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "rhea",
          "color": "#dddddd",
          "r": 0.6,
          "rx": 15,
          "ry": 14,
          "dur": 5,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "titan",
          "color": "#dddddd",
          "r": 2,
          "rx": 20,
          "ry": 19,
          "dur": 30,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "iapetus",
          "color": "#dddddd",
          "r": 0.5,
          "rx": 60,
          "ry": 58,
          "dur": 60,
          "bodies": []
        }
      ]
    },
    {
      "type": "planet",
      "name": "uranus",
      "r": 1.4,
      "rx": 60,
      "ry": 54,
      "dur": 300,
      "color": "#D0E5E6",
      "ring": true,
      "bodies": [
        {
          "type": "satellite",
          "name": "ariel",
          "color": "#dddddd",
          "r": 1.5,
          "rx": 21,
          "ry": 20,
          "dur": 10,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "umbriel",
          "color": "#dddddd",
          "r": 1.5,
          "rx": 26,
          "ry": 25,
          "dur": 20,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "titania",
          "color": "#dddddd",
          "r": 2,
          "rx": 48,
          "ry": 47,
          "dur": 40,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "oberon",
          "color": "#dddddd",
          "r": 1.8,
          "rx": 60,
          "ry": 59,
          "dur": 60,
          "bodies": []
        }
      ]
    },
    {
      "type": "planet",
      "name": "neptune",
      "r": 1.4,
      "rx": 75,
      "ry": 72,
      "dur": 600,
      "color": "#A3BDCA",
      "bodies": [
        {
          "type": "satellite",
          "name": "proteus",
          "color": "#dddddd",
          "r": 0.3,
          "rx": 10,
          "ry": 10,
          "dur": 3,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "triton",
          "color": "#dddddd",
          "r": 1,
          "rx": 13,
          "ry": 11,
          "dur": 5,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "nereid",
          "color": "#dddddd",
          "r": 0.2,
          "rx": 60,
          "ry": 14,
          "dur": 60,
          "bodies": []
        }
      ]
    }
  ]
}
```
```scss
/common/System.scss
@use './config';

.system {
  width: 100%;
  height: 100%;
}
```
```scss
/common/config.scss
$color: white;
$bgColor: black;

body {
  margin: 0;
  color: $color;
  background-color: $bgColor;
}

.root {
  display: flex;
  flex-direction: column;
  width: 100vw;
  height: 100vw;
  overflow: hidden;
}

.highlight {
  stroke: $color;
  stroke-width: 0.5;
  fill: rgba(255, 255, 255, 0.2);
}
```
```html
/index.html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Web-Bench SVG-Solar</title>
    <link rel="stylesheet" href="index.scss" />
  </head>
  <body>
    <div class="root">
      <svg class="system" viewBox="0 0 160 160">
        <defs id="systemDefs"></defs>
        <g id="systemRoot"></g>
      </svg>
    </div>

    <script type="module" src="index.js"></script>
  </body>
</html>
```
```javascript
/index.js
import data from './assets/data.json' assert { type: 'json' };

const parseGradient = (color) => {
  const gradientRegex = /^(linearGradient|radialGradient):\s*(.*)$/i;
  const match = color.match(gradientRegex);
  if (!match) return null;

  const [, type, stopsPart] = match;
  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);

  const parsedStops = stops.map((stop) => {
    const parts = stop.split(/\s+/).filter(Boolean);
    const [offset, stopColor, stopOpacity] = parts;
    return {
      offset,
      'stop-color': stopColor,
      'stop-opacity': stopOpacity ?? '1',
    };
  });

  return {
    type,
    stops: parsedStops,
  };
};

const createGradient = (svgNS, defs, name, color) => {
  const parsed = parseGradient(color);
  if (!parsed) return null;

  const gradientId = `gradient-${name}`;
  let gradientEl;

  if (parsed.type === 'linearGradient') {
    gradientEl = document.createElementNS(svgNS, 'linearGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('x1', '0%');
    gradientEl.setAttribute('y1', '0%');
    gradientEl.setAttribute('x2', '0%');
    gradientEl.setAttribute('y2', '100%');
  } else {
    gradientEl = document.createElementNS(svgNS, 'radialGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('cx', '50%');
    gradientEl.setAttribute('cy', '50%');
    gradientEl.setAttribute('r', '50%');
  }

  parsed.stops.forEach((stopDef) => {
    const stopEl = document.createElementNS(svgNS, 'stop');
    Object.entries(stopDef).forEach(([key, value]) => {
      stopEl.setAttribute(key, value);
    });
    gradientEl.appendChild(stopEl);
  });

  defs.appendChild(gradientEl);
  return `url(#${gradientId})`;
};

const clearSystem = (systemRoot, systemDefs) => {
  while (systemRoot.firstChild) {
    systemRoot.removeChild(systemRoot.firstChild);
  }
  while (systemDefs.firstChild) {
    systemDefs.removeChild(systemDefs.firstChild);
  }
};

const createOrbitPath = (svgNS, parentGroup, body, cx, cy) => {
  const orbit = document.createElementNS(svgNS, 'path');
  orbit.setAttribute('id', `orbit_${body.name}`);
  orbit.setAttribute('class', 'orbit');

  const rx = body.rx;
  const ry = body.ry;

  const d = [
    `M ${cx + rx} ${cy}`,
    `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,
    `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,
  ].join(' ');

  orbit.setAttribute('d', d);
  orbit.setAttribute('fill', 'none');
  orbit.setAttribute('stroke', 'white');
  orbit.setAttribute('stroke-width', '0.1');

  parentGroup.appendChild(orbit);
};

const clearHighlights = () => {
  document.querySelectorAll('.highlight').forEach((el) => {
    el.classList.remove('highlight');
  });
};

const updateDetailPanel = (detailPanel, body) => {
  if (!detailPanel) return;

  const type = body.type ?? 'unknown';
  const name = body.name ?? 'unknown';
  const subBodies = Array.isArray(body.bodies) ? body.bodies : [];

  clearHighlights();
  const mainBodyEl = document.querySelector(`.${type}.${name}`);
  const mainOrbitEl = document.getElementById(`orbit_${name}`);
  if (mainBodyEl) mainBodyEl.classList.add('highlight');
  if (mainOrbitEl) mainOrbitEl.classList.add('highlight');

  const subList =
    subBodies.length === 0
      ? '<li data-type="none">None</li>'
      : subBodies
          .map(
            (b) =>
              `<li data-type="${b.type ?? 'body'}" data-name="${b.name ?? 'unknown'}">${
                b.type ?? 'body'
              }: ${b.name ?? 'unknown'}</li>`
          )
          .join('');

  const html = `
    <div xmlns="http://www.w3.org/1999/xhtml" style="font-size: 4px; line-height: 1.4; color: white;">
      <div><strong>Type:</strong> ${type}</div>
      <div><strong>Name:</strong> ${name}</div>
      <div><strong>Sub-bodies:</strong></div>
      <ul style="margin: 0; padding-left: 6px;">
        ${subList}
      </ul>
    </div>
  `;

  while (detailPanel.firstChild) {
    detailPanel.removeChild(detailPanel.firstChild);
  }

  const foreignDoc = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');
  foreignDoc.innerHTML = html;

  const listRoot = foreignDoc.querySelector('ul');
  if (listRoot) {
    listRoot.addEventListener('mouseover', (event) => {
      const target = event.target;
      if (!(target instanceof HTMLElement)) return;
      const itemType = target.getAttribute('data-type');
      const itemName = target.getAttribute('data-name');
      if (!itemType || !itemName || itemType === 'none') return;

      clearHighlights();

      const bodyEl = document.querySelector(`.${itemType}.${itemName}`);
      const orbitEl = document.getElementById(`orbit_${itemName}`);

      if (bodyEl) bodyEl.classList.add('highlight');
      if (orbitEl) orbitEl.classList.add('highlight');
    });

    listRoot.addEventListener('mouseout', (event) => {
      const related = event.relatedTarget;
      if (related instanceof HTMLElement && listRoot.contains(related)) {
        return;
      }

      clearHighlights();

      const mainBodyEl = document.querySelector(`.${type}.${name}`);
      const mainOrbitEl = document.getElementById(`orbit_${name}`);
      if (mainBodyEl) mainBodyEl.classList.add('highlight');
      if (mainOrbitEl) mainOrbitEl.classList.add('highlight');
    });
  }

  Array.from(foreignDoc.childNodes).forEach((child) => {
    detailPanel.appendChild(child);
  });
};

const createDetailPanel = (svgNS, systemRoot, body) => {
  const foreignObject = document.createElementNS(svgNS, 'foreignObject');
  foreignObject.setAttribute('id', 'detailPanel');
  foreignObject.setAttribute('x', '5');
  foreignObject.setAttribute('y', '5');
  foreignObject.setAttribute('width', '60');
  foreignObject.setAttribute('height', '40');

  const wrapper = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');
  wrapper.style.width = '100%';
  wrapper.style.height = '100%';
  wrapper.style.boxSizing = 'border-box';
  wrapper.style.padding = '2px';
  wrapper.style.background = 'rgba(0, 0, 0, 0.6)';
  wrapper.style.borderRadius = '2px';
  wrapper.style.color = 'white';
  wrapper.style.fontFamily = 'system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif';
  wrapper.style.fontSize = '4px';
  wrapper.style.overflow = 'hidden';

  foreignObject.appendChild(wrapper);
  systemRoot.appendChild(foreignObject);

  updateDetailPanel(wrapper, body);

  return wrapper;
};

const createBodyCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, onClick, detailPanel, centralBody) => {
  const planet = document.createElementNS(svgNS, 'circle');
  planet.setAttribute('class', `${body.type} ${body.name}`);

  const radius = Math.max(body.r, minRadius);
  planet.setAttribute('r', String(radius));

  let planetFill = body.color;

  if (typeof body.color === 'string') {
    const gradientMatch = parseGradient(body.color);
    if (gradientMatch) {
      planetFill = `url(#gradient-${body.name})`;
      if (!document.getElementById(`gradient-${body.name}`)) {
        createGradient(svgNS, systemDefs, body.name, body.color);
      }
    }
  }

  planet.setAttribute('fill', planetFill ?? body.color);

  if (onClick) {
    planet.style.cursor = 'pointer';
    planet.addEventListener('click', (event) => {
      event.stopPropagation();
      onClick(body);
    });
  }

  planet.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanel) {
      updateDetailPanel(detailPanel, body);
    }
  });

  planet.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanel && centralBody) {
      updateDetailPanel(detailPanel, centralBody);
    }
  });

  return planet;
};

const createSatelliteCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, detailPanel, centralBody) => {
  const satellite = document.createElementNS(svgNS, 'circle');
  satellite.setAttribute('class', `${body.type} ${body.name}`);

  const radius = Math.max(body.r, minRadius);
  satellite.setAttribute('r', String(radius));

  let satelliteFill = body.color;

  if (typeof body.color === 'string') {
    const gradientMatch = parseGradient(body.color);
    if (gradientMatch) {
      satelliteFill = `url(#gradient-${body.name})`;
      if (!document.getElementById(`gradient-${body.name}`)) {
        createGradient(svgNS, systemDefs, body.name, body.color);
      }
    }
  }

  satellite.setAttribute('fill', satelliteFill ?? body.color);

  satellite.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanel) {
      updateDetailPanel(detailPanel, body);
    }
  });

  satellite.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanel && centralBody) {
      updateDetailPanel(detailPanel, centralBody);
    }
  });

  return satellite;
};

const createAnimateMotion = (svgNS, body) => {
  const animateMotion = document.createElementNS(svgNS, 'animateMotion');
  animateMotion.setAttribute('dur', `${body.dur}s`);
  animateMotion.setAttribute('repeatCount', 'indefinite');

  const mpath = document.createElementNS(svgNS, 'mpath');
  mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);
  animateMotion.appendChild(mpath);

  return animateMotion;
};

const renderStarPlanets = (svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef) => {
  clearSystem(systemRoot, systemDefs);

  const star = document.createElementNS(svgNS, 'circle');
  star.setAttribute('class', `star ${data.name}`);
  star.setAttribute('cx', '80');
  star.setAttribute('cy', '80');
  star.setAttribute('r', String(data.r));

  let starFill = data.color;

  if (typeof data.color === 'string') {
    const gradientMatch = parseGradient(data.color);
    if (gradientMatch) {
      starFill = `url(#gradient-${data.name})`;
      if (!document.getElementById(`gradient-${data.name}`)) {
        createGradient(svgNS, systemDefs, data.name, data.color);
      }
    }
  }

  star.setAttribute('fill', starFill ?? data.color);

  systemRoot.appendChild(star);

  if (!detailPanelRef.panel) {
    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, data);
  } else {
    systemRoot.appendChild(detailPanelRef.panel.parentNode);
    updateDetailPanel(detailPanelRef.panel, data);
  }

  data.bodies.forEach((body) => {
    createOrbitPath(svgNS, systemRoot, body, 80, 80);

    const planet = createBodyCircle(
      svgNS,
      systemDefs,
      body,
      body.r,
      animateMotionElements,
      (clickedBody) => {
        renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, clickedBody, detailPanelRef);
      },
      detailPanelRef.panel,
      data
    );

    const animateMotion = createAnimateMotion(svgNS, body);
    planet.appendChild(animateMotion);
    systemRoot.appendChild(planet);
    animateMotionElements.push(animateMotion);
  });

  star.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, data);
    }
  });

  star.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, data);
    }
  });
};

const renderPlanetSatellites = (svgNS, systemRoot, systemDefs, animateMotionElements, planetData, detailPanelRef) => {
  clearSystem(systemRoot, systemDefs);
  animateMotionElements.length = 0;

  const cx = 80;
  const cy = 80;
  const minPlanetRadius = 8;

  const planet = document.createElementNS(svgNS, 'circle');
  planet.setAttribute('class', `planet ${planetData.name}`);
  planet.setAttribute('cx', String(cx));
  planet.setAttribute('cy', String(cy));

  const radius = Math.max(planetData.r, minPlanetRadius);
  planet.setAttribute('r', String(radius));

  let planetFill = planetData.color;

  if (typeof planetData.color === 'string') {
    const gradientMatch = parseGradient(planetData.color);
    if (gradientMatch) {
      planetFill = `url(#gradient-${planetData.name})`;
      if (!document.getElementById(`gradient-${planetData.name}`)) {
        createGradient(svgNS, systemDefs, planetData.name, planetData.color);
      }
    }
  }

  planet.setAttribute('fill', planetFill ?? planetData.color);

  systemRoot.appendChild(planet);

  if (!detailPanelRef.panel) {
    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, planetData);
  } else {
    systemRoot.appendChild(detailPanelRef.panel.parentNode);
    updateDetailPanel(detailPanelRef.panel, planetData);
  }

  planetData.bodies.forEach((satellite) => {
    createOrbitPath(svgNS, systemRoot, satellite, cx, cy);

    const satCircle = createSatelliteCircle(
      svgNS,
      systemDefs,
      satellite,
      satellite.r,
      animateMotionElements,
      detailPanelRef.panel,
      planetData
    );

    const animateMotion = createAnimateMotion(svgNS, satellite);
    satCircle.appendChild(animateMotion);
    systemRoot.appendChild(satCircle);
    animateMotionElements.push(animateMotion);
  });

  planet.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, planetData);
    }
  });

  planet.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, planetData);
    }
  });
};

document.addEventListener('DOMContentLoaded', () => {
  const systemRoot = document.getElementById('systemRoot');
  const systemDefs = document.getElementById('systemDefs');
  if (!systemRoot || !systemDefs) return;

  const svgNS = 'http://www.w3.org/2000/svg';

  const animateMotionElements = [];
  const detailPanelRef = { panel: null };

  const handleKeyDown = (event) => {
    if (event.key === 'Escape') {
      renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);
    }
  };

  document.addEventListener('keydown', handleKeyDown);

  renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);
});
```
```scss
/index.scss
@use './common/config';
@use './common/System';
```
# task-13 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints\n\n### MUST DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n### MUST NOT DO\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Key Patterns with Examples\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n## Output Templates\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```assets/bg.png\n<Binary content...>\n``````assets/data.json\n{\n  \"type\": \"star\",\n  \"name\": \"sun\",\n  \"color\": \"#ffff00\",\n  \"r\": 8,\n  \"bodies\": [\n    {\n      \"type\": \"planet\",\n      \"name\": \"mercury\",\n      \"r\": 0.4,\n      \"rx\": 13,\n      \"ry\": 9,\n      \"dur\": 15,\n      \"color\": \"#908B8C\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"venus\",\n      \"r\": 0.9,\n      \"rx\": 17,\n      \"ry\": 17,\n      \"dur\": 36,\n      \"color\": \"#E9E7DF\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"earth\",\n      \"r\": 1,\n      \"rx\": 20,\n      \"ry\": 19,\n      \"dur\": 60,\n      \"color\": \"#4C658B\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"moon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"mars\",\n      \"r\": 0.6,\n      \"rx\": 25,\n      \"ry\": 20,\n      \"dur\": 90,\n      \"color\": \"#D29F71\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"phobos\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"deimos\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 40,\n          \"ry\": 39,\n          \"dur\": 14,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"jupiter\",\n      \"r\": 2,\n      \"rx\": 40,\n      \"ry\": 36,\n      \"dur\": 100,\n      \"color\": \"linearGradient: 0% #9A9185, 20% #DCE3E2, 35% #B19584, 50% #B7B6A6, 65% #B19584, 80% #9A9185, 100% #DCE3E2\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"amalthea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 2,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"io\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.4,\n          \"rx\": 15,\n          \"ry\": 15,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"europa\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.2,\n          \"rx\": 24,\n          \"ry\": 22,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ganymede\",\n          \"color\": \"radialGradient: 0% #6B6D60, 50% #B4A777 0.5, 100% #6B6D60\",\n          \"r\": 2,\n          \"rx\": 36,\n          \"ry\": 35,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"callisto\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.9,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"saturn\",\n      \"r\": 1.9,\n      \"rx\": 50,\n      \"ry\": 48,\n      \"dur\": 150,\n      \"color\": \"linearGradient: 0% #6B6D60, 15% #968F6C, 30% #A99E6D, 50% #B4A777, 70% #A99E6D, 85% #968F6C, 100% #6B6D60\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"tethys\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 8,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"dione\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 12,\n          \"ry\": 12,\n          \"dur\": 12,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"rhea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.6,\n          \"rx\": 15,\n          \"ry\": 14,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titan\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 19,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"iapetus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.5,\n          \"rx\": 60,\n          \"ry\": 58,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"uranus\",\n      \"r\": 1.4,\n      \"rx\": 60,\n      \"ry\": 54,\n      \"dur\": 300,\n      \"color\": \"#D0E5E6\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ariel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 21,\n          \"ry\": 20,\n          \"dur\": 10,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"umbriel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 26,\n          \"ry\": 25,\n          \"dur\": 20,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titania\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 48,\n          \"ry\": 47,\n          \"dur\": 40,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"oberon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.8,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"neptune\",\n      \"r\": 1.4,\n      \"rx\": 75,\n      \"ry\": 72,\n      \"dur\": 600,\n      \"color\": \"#A3BDCA\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"proteus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.3,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"triton\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 13,\n          \"ry\": 11,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"nereid\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 60,\n          \"ry\": 14,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    }\n  ]\n}\n``````common/System.scss\n@use './config';\n\n.system {\n  width: 100%;\n  height: 100%;\n}\n``````common/config.scss\n$color: white;\n$bgColor: black;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vw;\n  overflow: hidden;\n}\n\n.highlight {\n  stroke: $color;\n  stroke-width: 0.5;\n  fill: rgba(255, 255, 255, 0.2);\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Solar</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <svg class=\"system\" viewBox=\"0 0 160 160\">\n        <defs id=\"systemDefs\"></defs>\n        <g id=\"systemRoot\"></g>\n      </svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport data from './assets/data.json' assert { type: 'json' };\n\nconst parseGradient = (color) => {\n  const gradientRegex = /^(linearGradient|radialGradient):\\s*(.*)$/i;\n  const match = color.match(gradientRegex);\n  if (!match) return null;\n\n  const [, type, stopsPart] = match;\n  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);\n\n  const parsedStops = stops.map((stop) => {\n    const parts = stop.split(/\\s+/).filter(Boolean);\n    const [offset, stopColor, stopOpacity] = parts;\n    return {\n      offset,\n      'stop-color': stopColor,\n      'stop-opacity': stopOpacity ?? '1',\n    };\n  });\n\n  return {\n    type,\n    stops: parsedStops,\n  };\n};\n\nconst createGradient = (svgNS, defs, name, color) => {\n  const parsed = parseGradient(color);\n  if (!parsed) return null;\n\n  const gradientId = `gradient-${name}`;\n  let gradientEl;\n\n  if (parsed.type === 'linearGradient') {\n    gradientEl = document.createElementNS(svgNS, 'linearGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('x1', '0%');\n    gradientEl.setAttribute('y1', '0%');\n    gradientEl.setAttribute('x2', '0%');\n    gradientEl.setAttribute('y2', '100%');\n  } else {\n    gradientEl = document.createElementNS(svgNS, 'radialGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('cx', '50%');\n    gradientEl.setAttribute('cy', '50%');\n    gradientEl.setAttribute('r', '50%');\n  }\n\n  parsed.stops.forEach((stopDef) => {\n    const stopEl = document.createElementNS(svgNS, 'stop');\n    Object.entries(stopDef).forEach(([key, value]) => {\n      stopEl.setAttribute(key, value);\n    });\n    gradientEl.appendChild(stopEl);\n  });\n\n  defs.appendChild(gradientEl);\n  return `url(#${gradientId})`;\n};\n\nconst clearSystem = (systemRoot, systemDefs) => {\n  while (systemRoot.firstChild) {\n    systemRoot.removeChild(systemRoot.firstChild);\n  }\n  while (systemDefs.firstChild) {\n    systemDefs.removeChild(systemDefs.firstChild);\n  }\n};\n\nconst createOrbitPath = (svgNS, parentGroup, body, cx, cy) => {\n  const orbit = document.createElementNS(svgNS, 'path');\n  orbit.setAttribute('id', `orbit_${body.name}`);\n  orbit.setAttribute('class', 'orbit');\n\n  const rx = body.rx;\n  const ry = body.ry;\n\n  const d = [\n    `M ${cx + rx} ${cy}`,\n    `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,\n    `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,\n  ].join(' ');\n\n  orbit.setAttribute('d', d);\n  orbit.setAttribute('fill', 'none');\n  orbit.setAttribute('stroke', 'white');\n  orbit.setAttribute('stroke-width', '0.1');\n\n  parentGroup.appendChild(orbit);\n};\n\nconst clearHighlights = () => {\n  document.querySelectorAll('.highlight').forEach((el) => {\n    el.classList.remove('highlight');\n  });\n};\n\nconst updateDetailPanel = (detailPanel, body) => {\n  if (!detailPanel) return;\n\n  const type = body.type ?? 'unknown';\n  const name = body.name ?? 'unknown';\n  const subBodies = Array.isArray(body.bodies) ? body.bodies : [];\n\n  clearHighlights();\n  const mainBodyEl = document.querySelector(`.${type}.${name}`);\n  const mainOrbitEl = document.getElementById(`orbit_${name}`);\n  if (mainBodyEl) mainBodyEl.classList.add('highlight');\n  if (mainOrbitEl) mainOrbitEl.classList.add('highlight');\n\n  const subList =\n    subBodies.length === 0\n      ? '<li data-type=\"none\">None</li>'\n      : subBodies\n          .map(\n            (b) =>\n              `<li data-type=\"${b.type ?? 'body'}\" data-name=\"${b.name ?? 'unknown'}\">${\n                b.type ?? 'body'\n              }: ${b.name ?? 'unknown'}</li>`\n          )\n          .join('');\n\n  const html = `\n    <div xmlns=\"http://www.w3.org/1999/xhtml\" style=\"font-size: 4px; line-height: 1.4; color: white;\">\n      <div><strong>Type:</strong> ${type}</div>\n      <div><strong>Name:</strong> ${name}</div>\n      <div><strong>Sub-bodies:</strong></div>\n      <ul style=\"margin: 0; padding-left: 6px;\">\n        ${subList}\n      </ul>\n    </div>\n  `;\n\n  while (detailPanel.firstChild) {\n    detailPanel.removeChild(detailPanel.firstChild);\n  }\n\n  const foreignDoc = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');\n  foreignDoc.innerHTML = html;\n\n  const listRoot = foreignDoc.querySelector('ul');\n  if (listRoot) {\n    listRoot.addEventListener('mouseover', (event) => {\n      const target = event.target;\n      if (!(target instanceof HTMLElement)) return;\n      const itemType = target.getAttribute('data-type');\n      const itemName = target.getAttribute('data-name');\n      if (!itemType || !itemName || itemType === 'none') return;\n\n      clearHighlights();\n\n      const bodyEl = document.querySelector(`.${itemType}.${itemName}`);\n      const orbitEl = document.getElementById(`orbit_${itemName}`);\n\n      if (bodyEl) bodyEl.classList.add('highlight');\n      if (orbitEl) orbitEl.classList.add('highlight');\n    });\n\n    listRoot.addEventListener('mouseout', (event) => {\n      const related = event.relatedTarget;\n      if (related instanceof HTMLElement && listRoot.contains(related)) {\n        return;\n      }\n\n      clearHighlights();\n\n      const mainBodyEl = document.querySelector(`.${type}.${name}`);\n      const mainOrbitEl = document.getElementById(`orbit_${name}`);\n      if (mainBodyEl) mainBodyEl.classList.add('highlight');\n      if (mainOrbitEl) mainOrbitEl.classList.add('highlight');\n    });\n  }\n\n  Array.from(foreignDoc.childNodes).forEach((child) => {\n    detailPanel.appendChild(child);\n  });\n};\n\nconst createDetailPanel = (svgNS, systemRoot, body) => {\n  const foreignObject = document.createElementNS(svgNS, 'foreignObject');\n  foreignObject.setAttribute('id', 'detailPanel');\n  foreignObject.setAttribute('x', '5');\n  foreignObject.setAttribute('y', '5');\n  foreignObject.setAttribute('width', '60');\n  foreignObject.setAttribute('height', '40');\n\n  const wrapper = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');\n  wrapper.style.width = '100%';\n  wrapper.style.height = '100%';\n  wrapper.style.boxSizing = 'border-box';\n  wrapper.style.padding = '2px';\n  wrapper.style.background = 'rgba(0, 0, 0, 0.6)';\n  wrapper.style.borderRadius = '2px';\n  wrapper.style.color = 'white';\n  wrapper.style.fontFamily = 'system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif';\n  wrapper.style.fontSize = '4px';\n  wrapper.style.overflow = 'hidden';\n\n  foreignObject.appendChild(wrapper);\n  systemRoot.appendChild(foreignObject);\n\n  updateDetailPanel(wrapper, body);\n\n  return wrapper;\n};\n\nconst createBodyCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, onClick, detailPanel, centralBody) => {\n  const planet = document.createElementNS(svgNS, 'circle');\n  planet.setAttribute('class', `${body.type} ${body.name}`);\n\n  const radius = Math.max(body.r, minRadius);\n  planet.setAttribute('r', String(radius));\n\n  let planetFill = body.color;\n\n  if (typeof body.color === 'string') {\n    const gradientMatch = parseGradient(body.color);\n    if (gradientMatch) {\n      planetFill = `url(#gradient-${body.name})`;\n      if (!document.getElementById(`gradient-${body.name}`)) {\n        createGradient(svgNS, systemDefs, body.name, body.color);\n      }\n    }\n  }\n\n  planet.setAttribute('fill', planetFill ?? body.color);\n\n  if (onClick) {\n    planet.style.cursor = 'pointer';\n    planet.addEventListener('click', (event) => {\n      event.stopPropagation();\n      onClick(body);\n    });\n  }\n\n  planet.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanel) {\n      updateDetailPanel(detailPanel, body);\n    }\n  });\n\n  planet.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanel && centralBody) {\n      updateDetailPanel(detailPanel, centralBody);\n    }\n  });\n\n  return planet;\n};\n\nconst createSatelliteCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, detailPanel, centralBody) => {\n  const satellite = document.createElementNS(svgNS, 'circle');\n  satellite.setAttribute('class', `${body.type} ${body.name}`);\n\n  const radius = Math.max(body.r, minRadius);\n  satellite.setAttribute('r', String(radius));\n\n  let satelliteFill = body.color;\n\n  if (typeof body.color === 'string') {\n    const gradientMatch = parseGradient(body.color);\n    if (gradientMatch) {\n      satelliteFill = `url(#gradient-${body.name})`;\n      if (!document.getElementById(`gradient-${body.name}`)) {\n        createGradient(svgNS, systemDefs, body.name, body.color);\n      }\n    }\n  }\n\n  satellite.setAttribute('fill', satelliteFill ?? body.color);\n\n  satellite.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanel) {\n      updateDetailPanel(detailPanel, body);\n    }\n  });\n\n  satellite.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanel && centralBody) {\n      updateDetailPanel(detailPanel, centralBody);\n    }\n  });\n\n  return satellite;\n};\n\nconst createAnimateMotion = (svgNS, body) => {\n  const animateMotion = document.createElementNS(svgNS, 'animateMotion');\n  animateMotion.setAttribute('dur', `${body.dur}s`);\n  animateMotion.setAttribute('repeatCount', 'indefinite');\n\n  const mpath = document.createElementNS(svgNS, 'mpath');\n  mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);\n  animateMotion.appendChild(mpath);\n\n  return animateMotion;\n};\n\nconst renderStarPlanets = (svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef) => {\n  clearSystem(systemRoot, systemDefs);\n\n  const star = document.createElementNS(svgNS, 'circle');\n  star.setAttribute('class', `star ${data.name}`);\n  star.setAttribute('cx', '80');\n  star.setAttribute('cy', '80');\n  star.setAttribute('r', String(data.r));\n\n  let starFill = data.color;\n\n  if (typeof data.color === 'string') {\n    const gradientMatch = parseGradient(data.color);\n    if (gradientMatch) {\n      starFill = `url(#gradient-${data.name})`;\n      if (!document.getElementById(`gradient-${data.name}`)) {\n        createGradient(svgNS, systemDefs, data.name, data.color);\n      }\n    }\n  }\n\n  star.setAttribute('fill', starFill ?? data.color);\n\n  systemRoot.appendChild(star);\n\n  if (!detailPanelRef.panel) {\n    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, data);\n  } else {\n    systemRoot.appendChild(detailPanelRef.panel.parentNode);\n    updateDetailPanel(detailPanelRef.panel, data);\n  }\n\n  data.bodies.forEach((body) => {\n    createOrbitPath(svgNS, systemRoot, body, 80, 80);\n\n    const planet = createBodyCircle(\n      svgNS,\n      systemDefs,\n      body,\n      body.r,\n      animateMotionElements,\n      (clickedBody) => {\n        renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, clickedBody, detailPanelRef);\n      },\n      detailPanelRef.panel,\n      data\n    );\n\n    const animateMotion = createAnimateMotion(svgNS, body);\n    planet.appendChild(animateMotion);\n    systemRoot.appendChild(planet);\n    animateMotionElements.push(animateMotion);\n  });\n\n  star.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, data);\n    }\n  });\n\n  star.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, data);\n    }\n  });\n};\n\nconst renderPlanetSatellites = (svgNS, systemRoot, systemDefs, animateMotionElements, planetData, detailPanelRef) => {\n  clearSystem(systemRoot, systemDefs);\n  animateMotionElements.length = 0;\n\n  const cx = 80;\n  const cy = 80;\n  const minPlanetRadius = 8;\n\n  const planet = document.createElementNS(svgNS, 'circle');\n  planet.setAttribute('class', `planet ${planetData.name}`);\n  planet.setAttribute('cx', String(cx));\n  planet.setAttribute('cy', String(cy));\n\n  const radius = Math.max(planetData.r, minPlanetRadius);\n  planet.setAttribute('r', String(radius));\n\n  let planetFill = planetData.color;\n\n  if (typeof planetData.color === 'string') {\n    const gradientMatch = parseGradient(planetData.color);\n    if (gradientMatch) {\n      planetFill = `url(#gradient-${planetData.name})`;\n      if (!document.getElementById(`gradient-${planetData.name}`)) {\n        createGradient(svgNS, systemDefs, planetData.name, planetData.color);\n      }\n    }\n  }\n\n  planet.setAttribute('fill', planetFill ?? planetData.color);\n\n  systemRoot.appendChild(planet);\n\n  if (!detailPanelRef.panel) {\n    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, planetData);\n  } else {\n    systemRoot.appendChild(detailPanelRef.panel.parentNode);\n    updateDetailPanel(detailPanelRef.panel, planetData);\n  }\n\n  planetData.bodies.forEach((satellite) => {\n    createOrbitPath(svgNS, systemRoot, satellite, cx, cy);\n\n    const satCircle = createSatelliteCircle(\n      svgNS,\n      systemDefs,\n      satellite,\n      satellite.r,\n      animateMotionElements,\n      detailPanelRef.panel,\n      planetData\n    );\n\n    const animateMotion = createAnimateMotion(svgNS, satellite);\n    satCircle.appendChild(animateMotion);\n    systemRoot.appendChild(satCircle);\n    animateMotionElements.push(animateMotion);\n  });\n\n  planet.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, planetData);\n    }\n  });\n\n  planet.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, planetData);\n    }\n  });\n};\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const systemRoot = document.getElementById('systemRoot');\n  const systemDefs = document.getElementById('systemDefs');\n  if (!systemRoot || !systemDefs) return;\n\n  const svgNS = 'http://www.w3.org/2000/svg';\n\n  const animateMotionElements = [];\n  const detailPanelRef = { panel: null };\n\n  const handleKeyDown = (event) => {\n    if (event.key === 'Escape') {\n      renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);\n    }\n  };\n\n  document.addEventListener('keydown', handleKeyDown);\n\n  renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);\n});\n``````index.scss\n@use './common/config';\n@use './common/System';\n```When clicking the sub-bodies (only planet) in detailPanel, jump to the `planet-satellites` view. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
index.js
import data from './assets/data.json' assert { type: 'json' };

const parseGradient = (color) => {
  const gradientRegex = /^(linearGradient|radialGradient):\s*(.*)$/i;
  const match = color.match(gradientRegex);
  if (!match) return null;

  const [, type, stopsPart] = match;
  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);

  const parsedStops = stops.map((stop) => {
    const parts = stop.split(/\s+/).filter(Boolean);
    const [offset, stopColor, stopOpacity] = parts;
    return {
      offset,
      'stop-color': stopColor,
      'stop-opacity': stopOpacity ?? '1',
    };
  });

  return {
    type,
    stops: parsedStops,
  };
};

const createGradient = (svgNS, defs, name, color) => {
  const parsed = parseGradient(color);
  if (!parsed) return null;

  const gradientId = `gradient-${name}`;
  let gradientEl;

  if (parsed.type === 'linearGradient') {
    gradientEl = document.createElementNS(svgNS, 'linearGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('x1', '0%');
    gradientEl.setAttribute('y1', '0%');
    gradientEl.setAttribute('x2', '0%');
    gradientEl.setAttribute('y2', '100%');
  } else {
    gradientEl = document.createElementNS(svgNS, 'radialGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('cx', '50%');
    gradientEl.setAttribute('cy', '50%');
    gradientEl.setAttribute('r', '50%');
  }

  parsed.stops.forEach((stopDef) => {
    const stopEl = document.createElementNS(svgNS, 'stop');
    Object.entries(stopDef).forEach(([key, value]) => {
      stopEl.setAttribute(key, value);
    });
    gradientEl.appendChild(stopEl);
  });

  defs.appendChild(gradientEl);
  return `url(#${gradientId})`;
};

const clearSystem = (systemRoot, systemDefs) => {
  while (systemRoot.firstChild) {
    systemRoot.removeChild(systemRoot.firstChild);
  }
  while (systemDefs.firstChild) {
    systemDefs.removeChild(systemDefs.firstChild);
  }
};

const createOrbitPath = (svgNS, parentGroup, body, cx, cy) => {
  const orbit = document.createElementNS(svgNS, 'path');
  orbit.setAttribute('id', `orbit_${body.name}`);
  orbit.setAttribute('class', 'orbit');

  const rx = body.rx;
  const ry = body.ry;

  const d = [
    `M ${cx + rx} ${cy}`,
    `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,
    `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,
  ].join(' ');

  orbit.setAttribute('d', d);
  orbit.setAttribute('fill', 'none');
  orbit.setAttribute('stroke', 'white');
  orbit.setAttribute('stroke-width', '0.1');

  parentGroup.appendChild(orbit);
};

const clearHighlights = () => {
  document.querySelectorAll('.highlight').forEach((el) => {
    el.classList.remove('highlight');
  });
};

const renderPlanetSatellites = (svgNS, systemRoot, systemDefs, animateMotionElements, planetData, detailPanelRef) => {
  clearSystem(systemRoot, systemDefs);
  animateMotionElements.length = 0;

  const cx = 80;
  const cy = 80;
  const minPlanetRadius = 8;

  const planet = document.createElementNS(svgNS, 'circle');
  planet.setAttribute('class', `planet ${planetData.name}`);
  planet.setAttribute('cx', String(cx));
  planet.setAttribute('cy', String(cy));

  const radius = Math.max(planetData.r, minPlanetRadius);
  planet.setAttribute('r', String(radius));

  let planetFill = planetData.color;

  if (typeof planetData.color === 'string') {
    const gradientMatch = parseGradient(planetData.color);
    if (gradientMatch) {
      planetFill = `url(#gradient-${planetData.name})`;
      if (!document.getElementById(`gradient-${planetData.name}`)) {
        createGradient(svgNS, systemDefs, planetData.name, planetData.color);
      }
    }
  }

  planet.setAttribute('fill', planetFill ?? planetData.color);

  systemRoot.appendChild(planet);

  if (!detailPanelRef.panel) {
    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, planetData);
  } else {
    systemRoot.appendChild(detailPanelRef.panel.parentNode);
    updateDetailPanel(detailPanelRef.panel, planetData);
  }

  planetData.bodies.forEach((satellite) => {
    createOrbitPath(svgNS, systemRoot, satellite, cx, cy);

    const satCircle = createSatelliteCircle(
      svgNS,
      systemDefs,
      satellite,
      satellite.r,
      animateMotionElements,
      detailPanelRef.panel,
      planetData
    );

    const animateMotion = createAnimateMotion(svgNS, satellite);
    satCircle.appendChild(animateMotion);
    systemRoot.appendChild(satCircle);
    animateMotionElements.push(animateMotion);
  });

  planet.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, planetData);
    }
  });

  planet.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, planetData);
    }
  });
};

const updateDetailPanel = (detailPanel, body) => {
  if (!detailPanel) return;

  const type = body.type ?? 'unknown';
  const name = body.name ?? 'unknown';
  const subBodies = Array.isArray(body.bodies) ? body.bodies : [];

  clearHighlights();
  const mainBodyEl = document.querySelector(`.${type}.${name}`);
  const mainOrbitEl = document.getElementById(`orbit_${name}`);
  if (mainBodyEl) mainBodyEl.classList.add('highlight');
  if (mainOrbitEl) mainOrbitEl.classList.add('highlight');

  const subList =
    subBodies.length === 0
      ? '<li data-type="none">None</li>'
      : subBodies
          .map(
            (b) =>
              `<li data-type="${b.type ?? 'body'}" data-name="${b.name ?? 'unknown'}">${
                b.type ?? 'body'
              }: ${b.name ?? 'unknown'}</li>`
          )
          .join('');

  const html = `
    <div xmlns="http://www.w3.org/1999/xhtml" style="font-size: 4px; line-height: 1.4; color: white;">
      <div><strong>Type:</strong> ${type}</div>
      <div><strong>Name:</strong> ${name}</div>
      <div><strong>Sub-bodies:</strong></div>
      <ul style="margin: 0; padding-left: 6px;">
        ${subList}
      </ul>
    </div>
  `;

  while (detailPanel.firstChild) {
    detailPanel.removeChild(detailPanel.firstChild);
  }

  const foreignDoc = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');
  foreignDoc.innerHTML = html;

  const listRoot = foreignDoc.querySelector('ul');
  if (listRoot) {
    listRoot.addEventListener('mouseover', (event) => {
      const target = event.target;
      if (!(target instanceof HTMLElement)) return;
      const itemType = target.getAttribute('data-type');
      const itemName = target.getAttribute('data-name');
      if (!itemType || !itemName || itemType === 'none') return;

      clearHighlights();

      const bodyEl = document.querySelector(`.${itemType}.${itemName}`);
      const orbitEl = document.getElementById(`orbit_${itemName}`);

      if (bodyEl) bodyEl.classList.add('highlight');
      if (orbitEl) orbitEl.classList.add('highlight');
    });

    listRoot.addEventListener('mouseout', (event) => {
      const related = event.relatedTarget;
      if (related instanceof HTMLElement && listRoot.contains(related)) {
        return;
      }

      clearHighlights();

      const mainBodyEl = document.querySelector(`.${type}.${name}`);
      const mainOrbitEl = document.getElementById(`orbit_${name}`);
      if (mainBodyEl) mainBodyEl.classList.add('highlight');
      if (mainOrbitEl) mainOrbitEl.classList.add('highlight');
    });

    listRoot.addEventListener('click', (event) => {
      const target = event.target;
      if (!(target instanceof HTMLElement)) return;
      const itemType = target.getAttribute('data-type');
      const itemName = target.getAttribute('data-name');
      if (!itemType || !itemName || itemType === 'none') return;
      if (itemType !== 'planet') return;

      const planetData = data.bodies.find((b) => b.name === itemName && b.type === 'planet');
      if (!planetData) return;

      const systemRoot = document.getElementById('systemRoot');
      const systemDefs = document.getElementById('systemDefs');
      if (!systemRoot || !systemDefs) return;

      const svgNS = 'http://www.w3.org/2000/svg';
      const animateMotionElements = [];
      const detailPanelRef = { panel: detailPanel };

      renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, planetData, detailPanelRef);
    });
  }

  Array.from(foreignDoc.childNodes).forEach((child) => {
    detailPanel.appendChild(child);
  });
};

const createDetailPanel = (svgNS, systemRoot, body) => {
  const foreignObject = document.createElementNS(svgNS, 'foreignObject');
  foreignObject.setAttribute('id', 'detailPanel');
  foreignObject.setAttribute('x', '5');
  foreignObject.setAttribute('y', '5');
  foreignObject.setAttribute('width', '60');
  foreignObject.setAttribute('height', '40');

  const wrapper = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');
  wrapper.style.width = '100%';
  wrapper.style.height = '100%';
  wrapper.style.boxSizing = 'border-box';
  wrapper.style.padding = '2px';
  wrapper.style.background = 'rgba(0, 0, 0, 0.6)';
  wrapper.style.borderRadius = '2px';
  wrapper.style.color = 'white';
  wrapper.style.fontFamily = 'system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif';
  wrapper.style.fontSize = '4px';
  wrapper.style.overflow = 'hidden';

  foreignObject.appendChild(wrapper);
  systemRoot.appendChild(foreignObject);

  updateDetailPanel(wrapper, body);

  return wrapper;
};

const createBodyCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, onClick, detailPanel, centralBody) => {
  const planet = document.createElementNS(svgNS, 'circle');
  planet.setAttribute('class', `${body.type} ${body.name}`);

  const radius = Math.max(body.r, minRadius);
  planet.setAttribute('r', String(radius));

  let planetFill = body.color;

  if (typeof body.color === 'string') {
    const gradientMatch = parseGradient(body.color);
    if (gradientMatch) {
      planetFill = `url(#gradient-${body.name})`;
      if (!document.getElementById(`gradient-${body.name}`)) {
        createGradient(svgNS, systemDefs, body.name, body.color);
      }
    }
  }

  planet.setAttribute('fill', planetFill ?? body.color);

  if (onClick) {
    planet.style.cursor = 'pointer';
    planet.addEventListener('click', (event) => {
      event.stopPropagation();
      onClick(body);
    });
  }

  planet.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanel) {
      updateDetailPanel(detailPanel, body);
    }
  });

  planet.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanel && centralBody) {
      updateDetailPanel(detailPanel, centralBody);
    }
  });

  return planet;
};

const createSatelliteCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, detailPanel, centralBody) => {
  const satellite = document.createElementNS(svgNS, 'circle');
  satellite.setAttribute('class', `${body.type} ${body.name}`);

  const radius = Math.max(body.r, minRadius);
  satellite.setAttribute('r', String(radius));

  let satelliteFill = body.color;

  if (typeof body.color === 'string') {
    const gradientMatch = parseGradient(body.color);
    if (gradientMatch) {
      satelliteFill = `url(#gradient-${body.name})`;
      if (!document.getElementById(`gradient-${body.name}`)) {
        createGradient(svgNS, systemDefs, body.name, body.color);
      }
    }
  }

  satellite.setAttribute('fill', satelliteFill ?? body.color);

  satellite.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanel) {
      updateDetailPanel(detailPanel, body);
    }
  });

  satellite.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanel && centralBody) {
      updateDetailPanel(detailPanel, centralBody);
    }
  });

  return satellite;
};

const createAnimateMotion = (svgNS, body) => {
  const animateMotion = document.createElementNS(svgNS, 'animateMotion');
  animateMotion.setAttribute('dur', `${body.dur}s`);
  animateMotion.setAttribute('repeatCount', 'indefinite');

  const mpath = document.createElementNS(svgNS, 'mpath');
  mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);
  animateMotion.appendChild(mpath);

  return animateMotion;
};

const renderStarPlanets = (svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef) => {
  clearSystem(systemRoot, systemDefs);

  const star = document.createElementNS(svgNS, 'circle');
  star.setAttribute('class', `star ${data.name}`);
  star.setAttribute('cx', '80');
  star.setAttribute('cy', '80');
  star.setAttribute('r', String(data.r));

  let starFill = data.color;

  if (typeof data.color === 'string') {
    const gradientMatch = parseGradient(data.color);
    if (gradientMatch) {
      starFill = `url(#gradient-${data.name})`;
      if (!document.getElementById(`gradient-${data.name}`)) {
        createGradient(svgNS, systemDefs, data.name, data.color);
      }
    }
  }

  star.setAttribute('fill', starFill ?? data.color);

  systemRoot.appendChild(star);

  if (!detailPanelRef.panel) {
    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, data);
  } else {
    systemRoot.appendChild(detailPanelRef.panel.parentNode);
    updateDetailPanel(detailPanelRef.panel, data);
  }

  data.bodies.forEach((body) => {
    createOrbitPath(svgNS, systemRoot, body, 80, 80);

    const planet = createBodyCircle(
      svgNS,
      systemDefs,
      body,
      body.r,
      animateMotionElements,
      (clickedBody) => {
        renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, clickedBody, detailPanelRef);
      },
      detailPanelRef.panel,
      data
    );

    const animateMotion = createAnimateMotion(svgNS, body);
    planet.appendChild(animateMotion);
    systemRoot.appendChild(planet);
    animateMotionElements.push(animateMotion);
  });

  star.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, data);
    }
  });

  star.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, data);
    }
  });
};

document.addEventListener('DOMContentLoaded', () => {
  const systemRoot = document.getElementById('systemRoot');
  const systemDefs = document.getElementById('systemDefs');
  if (!systemRoot || !systemDefs) return;

  const svgNS = 'http://www.w3.org/2000/svg';

  const animateMotionElements = [];
  const detailPanelRef = { panel: null };

  const handleKeyDown = (event) => {
    if (event.key === 'Escape') {
      renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);
    }
  };

  document.addEventListener('keydown', handleKeyDown);

  renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);
});
```
# task-14 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints\n\n### MUST DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n### MUST NOT DO\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Key Patterns with Examples\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n## Output Templates\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```assets/bg.png\n<Binary content...>\n``````assets/data.json\n{\n  \"type\": \"star\",\n  \"name\": \"sun\",\n  \"color\": \"#ffff00\",\n  \"r\": 8,\n  \"bodies\": [\n    {\n      \"type\": \"planet\",\n      \"name\": \"mercury\",\n      \"r\": 0.4,\n      \"rx\": 13,\n      \"ry\": 9,\n      \"dur\": 15,\n      \"color\": \"#908B8C\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"venus\",\n      \"r\": 0.9,\n      \"rx\": 17,\n      \"ry\": 17,\n      \"dur\": 36,\n      \"color\": \"#E9E7DF\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"earth\",\n      \"r\": 1,\n      \"rx\": 20,\n      \"ry\": 19,\n      \"dur\": 60,\n      \"color\": \"#4C658B\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"moon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"mars\",\n      \"r\": 0.6,\n      \"rx\": 25,\n      \"ry\": 20,\n      \"dur\": 90,\n      \"color\": \"#D29F71\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"phobos\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"deimos\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 40,\n          \"ry\": 39,\n          \"dur\": 14,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"jupiter\",\n      \"r\": 2,\n      \"rx\": 40,\n      \"ry\": 36,\n      \"dur\": 100,\n      \"color\": \"linearGradient: 0% #9A9185, 20% #DCE3E2, 35% #B19584, 50% #B7B6A6, 65% #B19584, 80% #9A9185, 100% #DCE3E2\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"amalthea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 2,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"io\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.4,\n          \"rx\": 15,\n          \"ry\": 15,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"europa\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.2,\n          \"rx\": 24,\n          \"ry\": 22,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ganymede\",\n          \"color\": \"radialGradient: 0% #6B6D60, 50% #B4A777 0.5, 100% #6B6D60\",\n          \"r\": 2,\n          \"rx\": 36,\n          \"ry\": 35,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"callisto\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.9,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"saturn\",\n      \"r\": 1.9,\n      \"rx\": 50,\n      \"ry\": 48,\n      \"dur\": 150,\n      \"color\": \"linearGradient: 0% #6B6D60, 15% #968F6C, 30% #A99E6D, 50% #B4A777, 70% #A99E6D, 85% #968F6C, 100% #6B6D60\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"tethys\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 8,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"dione\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 12,\n          \"ry\": 12,\n          \"dur\": 12,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"rhea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.6,\n          \"rx\": 15,\n          \"ry\": 14,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titan\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 19,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"iapetus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.5,\n          \"rx\": 60,\n          \"ry\": 58,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"uranus\",\n      \"r\": 1.4,\n      \"rx\": 60,\n      \"ry\": 54,\n      \"dur\": 300,\n      \"color\": \"#D0E5E6\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ariel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 21,\n          \"ry\": 20,\n          \"dur\": 10,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"umbriel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 26,\n          \"ry\": 25,\n          \"dur\": 20,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titania\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 48,\n          \"ry\": 47,\n          \"dur\": 40,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"oberon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.8,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"neptune\",\n      \"r\": 1.4,\n      \"rx\": 75,\n      \"ry\": 72,\n      \"dur\": 600,\n      \"color\": \"#A3BDCA\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"proteus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.3,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"triton\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 13,\n          \"ry\": 11,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"nereid\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 60,\n          \"ry\": 14,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    }\n  ]\n}\n``````common/System.scss\n@use './config';\n\n.system {\n  width: 100%;\n  height: 100%;\n}\n``````common/config.scss\n$color: white;\n$bgColor: black;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vw;\n  overflow: hidden;\n}\n\n.highlight {\n  stroke: $color;\n  stroke-width: 0.5;\n  fill: rgba(255, 255, 255, 0.2);\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Solar</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <svg class=\"system\" viewBox=\"0 0 160 160\">\n        <defs id=\"systemDefs\"></defs>\n        <g id=\"systemRoot\"></g>\n      </svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport data from './assets/data.json' assert { type: 'json' };\n\nconst parseGradient = (color) => {\n  const gradientRegex = /^(linearGradient|radialGradient):\\s*(.*)$/i;\n  const match = color.match(gradientRegex);\n  if (!match) return null;\n\n  const [, type, stopsPart] = match;\n  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);\n\n  const parsedStops = stops.map((stop) => {\n    const parts = stop.split(/\\s+/).filter(Boolean);\n    const [offset, stopColor, stopOpacity] = parts;\n    return {\n      offset,\n      'stop-color': stopColor,\n      'stop-opacity': stopOpacity ?? '1',\n    };\n  });\n\n  return {\n    type,\n    stops: parsedStops,\n  };\n};\n\nconst createGradient = (svgNS, defs, name, color) => {\n  const parsed = parseGradient(color);\n  if (!parsed) return null;\n\n  const gradientId = `gradient-${name}`;\n  let gradientEl;\n\n  if (parsed.type === 'linearGradient') {\n    gradientEl = document.createElementNS(svgNS, 'linearGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('x1', '0%');\n    gradientEl.setAttribute('y1', '0%');\n    gradientEl.setAttribute('x2', '0%');\n    gradientEl.setAttribute('y2', '100%');\n  } else {\n    gradientEl = document.createElementNS(svgNS, 'radialGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('cx', '50%');\n    gradientEl.setAttribute('cy', '50%');\n    gradientEl.setAttribute('r', '50%');\n  }\n\n  parsed.stops.forEach((stopDef) => {\n    const stopEl = document.createElementNS(svgNS, 'stop');\n    Object.entries(stopDef).forEach(([key, value]) => {\n      stopEl.setAttribute(key, value);\n    });\n    gradientEl.appendChild(stopEl);\n  });\n\n  defs.appendChild(gradientEl);\n  return `url(#${gradientId})`;\n};\n\nconst clearSystem = (systemRoot, systemDefs) => {\n  while (systemRoot.firstChild) {\n    systemRoot.removeChild(systemRoot.firstChild);\n  }\n  while (systemDefs.firstChild) {\n    systemDefs.removeChild(systemDefs.firstChild);\n  }\n};\n\nconst createOrbitPath = (svgNS, parentGroup, body, cx, cy) => {\n  const orbit = document.createElementNS(svgNS, 'path');\n  orbit.setAttribute('id', `orbit_${body.name}`);\n  orbit.setAttribute('class', 'orbit');\n\n  const rx = body.rx;\n  const ry = body.ry;\n\n  const d = [\n    `M ${cx + rx} ${cy}`,\n    `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,\n    `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,\n  ].join(' ');\n\n  orbit.setAttribute('d', d);\n  orbit.setAttribute('fill', 'none');\n  orbit.setAttribute('stroke', 'white');\n  orbit.setAttribute('stroke-width', '0.1');\n\n  parentGroup.appendChild(orbit);\n};\n\nconst clearHighlights = () => {\n  document.querySelectorAll('.highlight').forEach((el) => {\n    el.classList.remove('highlight');\n  });\n};\n\nconst renderPlanetSatellites = (svgNS, systemRoot, systemDefs, animateMotionElements, planetData, detailPanelRef) => {\n  clearSystem(systemRoot, systemDefs);\n  animateMotionElements.length = 0;\n\n  const cx = 80;\n  const cy = 80;\n  const minPlanetRadius = 8;\n\n  const planet = document.createElementNS(svgNS, 'circle');\n  planet.setAttribute('class', `planet ${planetData.name}`);\n  planet.setAttribute('cx', String(cx));\n  planet.setAttribute('cy', String(cy));\n\n  const radius = Math.max(planetData.r, minPlanetRadius);\n  planet.setAttribute('r', String(radius));\n\n  let planetFill = planetData.color;\n\n  if (typeof planetData.color === 'string') {\n    const gradientMatch = parseGradient(planetData.color);\n    if (gradientMatch) {\n      planetFill = `url(#gradient-${planetData.name})`;\n      if (!document.getElementById(`gradient-${planetData.name}`)) {\n        createGradient(svgNS, systemDefs, planetData.name, planetData.color);\n      }\n    }\n  }\n\n  planet.setAttribute('fill', planetFill ?? planetData.color);\n\n  systemRoot.appendChild(planet);\n\n  if (!detailPanelRef.panel) {\n    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, planetData);\n  } else {\n    systemRoot.appendChild(detailPanelRef.panel.parentNode);\n    updateDetailPanel(detailPanelRef.panel, planetData);\n  }\n\n  planetData.bodies.forEach((satellite) => {\n    createOrbitPath(svgNS, systemRoot, satellite, cx, cy);\n\n    const satCircle = createSatelliteCircle(\n      svgNS,\n      systemDefs,\n      satellite,\n      satellite.r,\n      animateMotionElements,\n      detailPanelRef.panel,\n      planetData\n    );\n\n    const animateMotion = createAnimateMotion(svgNS, satellite);\n    satCircle.appendChild(animateMotion);\n    systemRoot.appendChild(satCircle);\n    animateMotionElements.push(animateMotion);\n  });\n\n  planet.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, planetData);\n    }\n  });\n\n  planet.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, planetData);\n    }\n  });\n};\n\nconst updateDetailPanel = (detailPanel, body) => {\n  if (!detailPanel) return;\n\n  const type = body.type ?? 'unknown';\n  const name = body.name ?? 'unknown';\n  const subBodies = Array.isArray(body.bodies) ? body.bodies : [];\n\n  clearHighlights();\n  const mainBodyEl = document.querySelector(`.${type}.${name}`);\n  const mainOrbitEl = document.getElementById(`orbit_${name}`);\n  if (mainBodyEl) mainBodyEl.classList.add('highlight');\n  if (mainOrbitEl) mainOrbitEl.classList.add('highlight');\n\n  const subList =\n    subBodies.length === 0\n      ? '<li data-type=\"none\">None</li>'\n      : subBodies\n          .map(\n            (b) =>\n              `<li data-type=\"${b.type ?? 'body'}\" data-name=\"${b.name ?? 'unknown'}\">${\n                b.type ?? 'body'\n              }: ${b.name ?? 'unknown'}</li>`\n          )\n          .join('');\n\n  const html = `\n    <div xmlns=\"http://www.w3.org/1999/xhtml\" style=\"font-size: 4px; line-height: 1.4; color: white;\">\n      <div><strong>Type:</strong> ${type}</div>\n      <div><strong>Name:</strong> ${name}</div>\n      <div><strong>Sub-bodies:</strong></div>\n      <ul style=\"margin: 0; padding-left: 6px;\">\n        ${subList}\n      </ul>\n    </div>\n  `;\n\n  while (detailPanel.firstChild) {\n    detailPanel.removeChild(detailPanel.firstChild);\n  }\n\n  const foreignDoc = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');\n  foreignDoc.innerHTML = html;\n\n  const listRoot = foreignDoc.querySelector('ul');\n  if (listRoot) {\n    listRoot.addEventListener('mouseover', (event) => {\n      const target = event.target;\n      if (!(target instanceof HTMLElement)) return;\n      const itemType = target.getAttribute('data-type');\n      const itemName = target.getAttribute('data-name');\n      if (!itemType || !itemName || itemType === 'none') return;\n\n      clearHighlights();\n\n      const bodyEl = document.querySelector(`.${itemType}.${itemName}`);\n      const orbitEl = document.getElementById(`orbit_${itemName}`);\n\n      if (bodyEl) bodyEl.classList.add('highlight');\n      if (orbitEl) orbitEl.classList.add('highlight');\n    });\n\n    listRoot.addEventListener('mouseout', (event) => {\n      const related = event.relatedTarget;\n      if (related instanceof HTMLElement && listRoot.contains(related)) {\n        return;\n      }\n\n      clearHighlights();\n\n      const mainBodyEl = document.querySelector(`.${type}.${name}`);\n      const mainOrbitEl = document.getElementById(`orbit_${name}`);\n      if (mainBodyEl) mainBodyEl.classList.add('highlight');\n      if (mainOrbitEl) mainOrbitEl.classList.add('highlight');\n    });\n\n    listRoot.addEventListener('click', (event) => {\n      const target = event.target;\n      if (!(target instanceof HTMLElement)) return;\n      const itemType = target.getAttribute('data-type');\n      const itemName = target.getAttribute('data-name');\n      if (!itemType || !itemName || itemType === 'none') return;\n      if (itemType !== 'planet') return;\n\n      const planetData = data.bodies.find((b) => b.name === itemName && b.type === 'planet');\n      if (!planetData) return;\n\n      const systemRoot = document.getElementById('systemRoot');\n      const systemDefs = document.getElementById('systemDefs');\n      if (!systemRoot || !systemDefs) return;\n\n      const svgNS = 'http://www.w3.org/2000/svg';\n      const animateMotionElements = [];\n      const detailPanelRef = { panel: detailPanel };\n\n      renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, planetData, detailPanelRef);\n    });\n  }\n\n  Array.from(foreignDoc.childNodes).forEach((child) => {\n    detailPanel.appendChild(child);\n  });\n};\n\nconst createDetailPanel = (svgNS, systemRoot, body) => {\n  const foreignObject = document.createElementNS(svgNS, 'foreignObject');\n  foreignObject.setAttribute('id', 'detailPanel');\n  foreignObject.setAttribute('x', '5');\n  foreignObject.setAttribute('y', '5');\n  foreignObject.setAttribute('width', '60');\n  foreignObject.setAttribute('height', '40');\n\n  const wrapper = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');\n  wrapper.style.width = '100%';\n  wrapper.style.height = '100%';\n  wrapper.style.boxSizing = 'border-box';\n  wrapper.style.padding = '2px';\n  wrapper.style.background = 'rgba(0, 0, 0, 0.6)';\n  wrapper.style.borderRadius = '2px';\n  wrapper.style.color = 'white';\n  wrapper.style.fontFamily = 'system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif';\n  wrapper.style.fontSize = '4px';\n  wrapper.style.overflow = 'hidden';\n\n  foreignObject.appendChild(wrapper);\n  systemRoot.appendChild(foreignObject);\n\n  updateDetailPanel(wrapper, body);\n\n  return wrapper;\n};\n\nconst createBodyCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, onClick, detailPanel, centralBody) => {\n  const planet = document.createElementNS(svgNS, 'circle');\n  planet.setAttribute('class', `${body.type} ${body.name}`);\n\n  const radius = Math.max(body.r, minRadius);\n  planet.setAttribute('r', String(radius));\n\n  let planetFill = body.color;\n\n  if (typeof body.color === 'string') {\n    const gradientMatch = parseGradient(body.color);\n    if (gradientMatch) {\n      planetFill = `url(#gradient-${body.name})`;\n      if (!document.getElementById(`gradient-${body.name}`)) {\n        createGradient(svgNS, systemDefs, body.name, body.color);\n      }\n    }\n  }\n\n  planet.setAttribute('fill', planetFill ?? body.color);\n\n  if (onClick) {\n    planet.style.cursor = 'pointer';\n    planet.addEventListener('click', (event) => {\n      event.stopPropagation();\n      onClick(body);\n    });\n  }\n\n  planet.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanel) {\n      updateDetailPanel(detailPanel, body);\n    }\n  });\n\n  planet.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanel && centralBody) {\n      updateDetailPanel(detailPanel, centralBody);\n    }\n  });\n\n  return planet;\n};\n\nconst createSatelliteCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, detailPanel, centralBody) => {\n  const satellite = document.createElementNS(svgNS, 'circle');\n  satellite.setAttribute('class', `${body.type} ${body.name}`);\n\n  const radius = Math.max(body.r, minRadius);\n  satellite.setAttribute('r', String(radius));\n\n  let satelliteFill = body.color;\n\n  if (typeof body.color === 'string') {\n    const gradientMatch = parseGradient(body.color);\n    if (gradientMatch) {\n      satelliteFill = `url(#gradient-${body.name})`;\n      if (!document.getElementById(`gradient-${body.name}`)) {\n        createGradient(svgNS, systemDefs, body.name, body.color);\n      }\n    }\n  }\n\n  satellite.setAttribute('fill', satelliteFill ?? body.color);\n\n  satellite.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanel) {\n      updateDetailPanel(detailPanel, body);\n    }\n  });\n\n  satellite.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanel && centralBody) {\n      updateDetailPanel(detailPanel, centralBody);\n    }\n  });\n\n  return satellite;\n};\n\nconst createAnimateMotion = (svgNS, body) => {\n  const animateMotion = document.createElementNS(svgNS, 'animateMotion');\n  animateMotion.setAttribute('dur', `${body.dur}s`);\n  animateMotion.setAttribute('repeatCount', 'indefinite');\n\n  const mpath = document.createElementNS(svgNS, 'mpath');\n  mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);\n  animateMotion.appendChild(mpath);\n\n  return animateMotion;\n};\n\nconst renderStarPlanets = (svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef) => {\n  clearSystem(systemRoot, systemDefs);\n\n  const star = document.createElementNS(svgNS, 'circle');\n  star.setAttribute('class', `star ${data.name}`);\n  star.setAttribute('cx', '80');\n  star.setAttribute('cy', '80');\n  star.setAttribute('r', String(data.r));\n\n  let starFill = data.color;\n\n  if (typeof data.color === 'string') {\n    const gradientMatch = parseGradient(data.color);\n    if (gradientMatch) {\n      starFill = `url(#gradient-${data.name})`;\n      if (!document.getElementById(`gradient-${data.name}`)) {\n        createGradient(svgNS, systemDefs, data.name, data.color);\n      }\n    }\n  }\n\n  star.setAttribute('fill', starFill ?? data.color);\n\n  systemRoot.appendChild(star);\n\n  if (!detailPanelRef.panel) {\n    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, data);\n  } else {\n    systemRoot.appendChild(detailPanelRef.panel.parentNode);\n    updateDetailPanel(detailPanelRef.panel, data);\n  }\n\n  data.bodies.forEach((body) => {\n    createOrbitPath(svgNS, systemRoot, body, 80, 80);\n\n    const planet = createBodyCircle(\n      svgNS,\n      systemDefs,\n      body,\n      body.r,\n      animateMotionElements,\n      (clickedBody) => {\n        renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, clickedBody, detailPanelRef);\n      },\n      detailPanelRef.panel,\n      data\n    );\n\n    const animateMotion = createAnimateMotion(svgNS, body);\n    planet.appendChild(animateMotion);\n    systemRoot.appendChild(planet);\n    animateMotionElements.push(animateMotion);\n  });\n\n  star.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, data);\n    }\n  });\n\n  star.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, data);\n    }\n  });\n};\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const systemRoot = document.getElementById('systemRoot');\n  const systemDefs = document.getElementById('systemDefs');\n  if (!systemRoot || !systemDefs) return;\n\n  const svgNS = 'http://www.w3.org/2000/svg';\n\n  const animateMotionElements = [];\n  const detailPanelRef = { panel: null };\n\n  const handleKeyDown = (event) => {\n    if (event.key === 'Escape') {\n      renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);\n    }\n  };\n\n  document.addEventListener('keydown', handleKeyDown);\n\n  renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);\n});\n``````index.scss\n@use './common/config';\n@use './common/System';\n```Add planet ring (`use` element, id `ring_{body.name}`) in `star-planets` view when `body.ring` is true. Store ring template in the `symbol` element (id `ring`) which is the direct child of `.system`. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```html
index.html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Web-Bench SVG-Solar</title>
    <link rel="stylesheet" href="index.scss" />
  </head>
  <body>
    <div class="root">
      <svg class="system" viewBox="0 0 160 160">
        <symbol id="ring" viewBox="-12 -6 24 12">
          <ellipse cx="0" cy="0" rx="10" ry="4" fill="none" stroke="rgba(255,255,255,0.6)" stroke-width="0.4" />
        </symbol>
        <defs id="systemDefs"></defs>
        <g id="systemRoot"></g>
      </svg>
    </div>

    <script type="module" src="index.js"></script>
  </body>
</html>
```
```javascript
index.js
import data from './assets/data.json' assert { type: 'json' };

const parseGradient = (color) => {
  const gradientRegex = /^(linearGradient|radialGradient):\s*(.*)$/i;
  const match = color.match(gradientRegex);
  if (!match) return null;

  const [, type, stopsPart] = match;
  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);

  const parsedStops = stops.map((stop) => {
    const parts = stop.split(/\s+/).filter(Boolean);
    const [offset, stopColor, stopOpacity] = parts;
    return {
      offset,
      'stop-color': stopColor,
      'stop-opacity': stopOpacity ?? '1',
    };
  });

  return {
    type,
    stops: parsedStops,
  };
};

const createGradient = (svgNS, defs, name, color) => {
  const parsed = parseGradient(color);
  if (!parsed) return null;

  const gradientId = `gradient-${name}`;
  let gradientEl;

  if (parsed.type === 'linearGradient') {
    gradientEl = document.createElementNS(svgNS, 'linearGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('x1', '0%');
    gradientEl.setAttribute('y1', '0%');
    gradientEl.setAttribute('x2', '0%');
    gradientEl.setAttribute('y2', '100%');
  } else {
    gradientEl = document.createElementNS(svgNS, 'radialGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('cx', '50%');
    gradientEl.setAttribute('cy', '50%');
    gradientEl.setAttribute('r', '50%');
  }

  parsed.stops.forEach((stopDef) => {
    const stopEl = document.createElementNS(svgNS, 'stop');
    Object.entries(stopDef).forEach(([key, value]) => {
      stopEl.setAttribute(key, value);
    });
    gradientEl.appendChild(stopEl);
  });

  defs.appendChild(gradientEl);
  return `url(#${gradientId})`;
};

const clearSystem = (systemRoot, systemDefs) => {
  while (systemRoot.firstChild) {
    systemRoot.removeChild(systemRoot.firstChild);
  }
  while (systemDefs.firstChild) {
    systemDefs.removeChild(systemDefs.firstChild);
  }
};

const createOrbitPath = (svgNS, parentGroup, body, cx, cy) => {
  const orbit = document.createElementNS(svgNS, 'path');
  orbit.setAttribute('id', `orbit_${body.name}`);
  orbit.setAttribute('class', 'orbit');

  const rx = body.rx;
  const ry = body.ry;

  const d = [
    `M ${cx + rx} ${cy}`,
    `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,
    `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,
  ].join(' ');

  orbit.setAttribute('d', d);
  orbit.setAttribute('fill', 'none');
  orbit.setAttribute('stroke', 'white');
  orbit.setAttribute('stroke-width', '0.1');

  parentGroup.appendChild(orbit);
};

const clearHighlights = () => {
  document.querySelectorAll('.highlight').forEach((el) => {
    el.classList.remove('highlight');
  });
};

const renderPlanetSatellites = (svgNS, systemRoot, systemDefs, animateMotionElements, planetData, detailPanelRef) => {
  clearSystem(systemRoot, systemDefs);
  animateMotionElements.length = 0;

  const cx = 80;
  const cy = 80;
  const minPlanetRadius = 8;

  const planet = document.createElementNS(svgNS, 'circle');
  planet.setAttribute('class', `planet ${planetData.name}`);
  planet.setAttribute('cx', String(cx));
  planet.setAttribute('cy', String(cy));

  const radius = Math.max(planetData.r, minPlanetRadius);
  planet.setAttribute('r', String(radius));

  let planetFill = planetData.color;

  if (typeof planetData.color === 'string') {
    const gradientMatch = parseGradient(planetData.color);
    if (gradientMatch) {
      planetFill = `url(#gradient-${planetData.name})`;
      if (!document.getElementById(`gradient-${planetData.name}`)) {
        createGradient(svgNS, systemDefs, planetData.name, planetData.color);
      }
    }
  }

  planet.setAttribute('fill', planetFill ?? planetData.color);

  systemRoot.appendChild(planet);

  if (!detailPanelRef.panel) {
    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, planetData);
  } else {
    systemRoot.appendChild(detailPanelRef.panel.parentNode);
    updateDetailPanel(detailPanelRef.panel, planetData);
  }

  planetData.bodies.forEach((satellite) => {
    createOrbitPath(svgNS, systemRoot, satellite, cx, cy);

    const satCircle = createSatelliteCircle(
      svgNS,
      systemDefs,
      satellite,
      satellite.r,
      animateMotionElements,
      detailPanelRef.panel,
      planetData
    );

    const animateMotion = createAnimateMotion(svgNS, satellite);
    satCircle.appendChild(animateMotion);
    systemRoot.appendChild(satCircle);
    animateMotionElements.push(animateMotion);
  });

  planet.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, planetData);
    }
  });

  planet.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, planetData);
    }
  });
};

const updateDetailPanel = (detailPanel, body) => {
  if (!detailPanel) return;

  const type = body.type ?? 'unknown';
  const name = body.name ?? 'unknown';
  const subBodies = Array.isArray(body.bodies) ? body.bodies : [];

  clearHighlights();
  const mainBodyEl = document.querySelector(`.${type}.${name}`);
  const mainOrbitEl = document.getElementById(`orbit_${name}`);
  if (mainBodyEl) mainBodyEl.classList.add('highlight');
  if (mainOrbitEl) mainOrbitEl.classList.add('highlight');

  const subList =
    subBodies.length === 0
      ? '<li data-type="none">None</li>'
      : subBodies
          .map(
            (b) =>
              `<li data-type="${b.type ?? 'body'}" data-name="${b.name ?? 'unknown'}">${
                b.type ?? 'body'
              }: ${b.name ?? 'unknown'}</li>`
          )
          .join('');

  const html = `
    <div xmlns="http://www.w3.org/1999/xhtml" style="font-size: 4px; line-height: 1.4; color: white;">
      <div><strong>Type:</strong> ${type}</div>
      <div><strong>Name:</strong> ${name}</div>
      <div><strong>Sub-bodies:</strong></div>
      <ul style="margin: 0; padding-left: 6px;">
        ${subList}
      </ul>
    </div>
  `;

  while (detailPanel.firstChild) {
    detailPanel.removeChild(detailPanel.firstChild);
  }

  const foreignDoc = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');
  foreignDoc.innerHTML = html;

  const listRoot = foreignDoc.querySelector('ul');
  if (listRoot) {
    listRoot.addEventListener('mouseover', (event) => {
      const target = event.target;
      if (!(target instanceof HTMLElement)) return;
      const itemType = target.getAttribute('data-type');
      const itemName = target.getAttribute('data-name');
      if (!itemType || !itemName || itemType === 'none') return;

      clearHighlights();

      const bodyEl = document.querySelector(`.${itemType}.${itemName}`);
      const orbitEl = document.getElementById(`orbit_${itemName}`);

      if (bodyEl) bodyEl.classList.add('highlight');
      if (orbitEl) orbitEl.classList.add('highlight');
    });

    listRoot.addEventListener('mouseout', (event) => {
      const related = event.relatedTarget;
      if (related instanceof HTMLElement && listRoot.contains(related)) {
        return;
      }

      clearHighlights();

      const mainBodyEl = document.querySelector(`.${type}.${name}`);
      const mainOrbitEl = document.getElementById(`orbit_${name}`);
      if (mainBodyEl) mainBodyEl.classList.add('highlight');
      if (mainOrbitEl) mainOrbitEl.classList.add('highlight');
    });

    listRoot.addEventListener('click', (event) => {
      const target = event.target;
      if (!(target instanceof HTMLElement)) return;
      const itemType = target.getAttribute('data-type');
      const itemName = target.getAttribute('data-name');
      if (!itemType || !itemName || itemType === 'none') return;
      if (itemType !== 'planet') return;

      const planetData = data.bodies.find((b) => b.name === itemName && b.type === 'planet');
      if (!planetData) return;

      const systemRoot = document.getElementById('systemRoot');
      const systemDefs = document.getElementById('systemDefs');
      if (!systemRoot || !systemDefs) return;

      const svgNS = 'http://www.w3.org/2000/svg';
      const animateMotionElements = [];
      const detailPanelRef = { panel: detailPanel };

      renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, planetData, detailPanelRef);
    });
  }

  Array.from(foreignDoc.childNodes).forEach((child) => {
    detailPanel.appendChild(child);
  });
};

const createDetailPanel = (svgNS, systemRoot, body) => {
  const foreignObject = document.createElementNS(svgNS, 'foreignObject');
  foreignObject.setAttribute('id', 'detailPanel');
  foreignObject.setAttribute('x', '5');
  foreignObject.setAttribute('y', '5');
  foreignObject.setAttribute('width', '60');
  foreignObject.setAttribute('height', '40');

  const wrapper = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');
  wrapper.style.width = '100%';
  wrapper.style.height = '100%';
  wrapper.style.boxSizing = 'border-box';
  wrapper.style.padding = '2px';
  wrapper.style.background = 'rgba(0, 0, 0, 0.6)';
  wrapper.style.borderRadius = '2px';
  wrapper.style.color = 'white';
  wrapper.style.fontFamily = 'system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif';
  wrapper.style.fontSize = '4px';
  wrapper.style.overflow = 'hidden';

  foreignObject.appendChild(wrapper);
  systemRoot.appendChild(foreignObject);

  updateDetailPanel(wrapper, body);

  return wrapper;
};

const createBodyCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, onClick, detailPanel, centralBody) => {
  const planet = document.createElementNS(svgNS, 'circle');
  planet.setAttribute('class', `${body.type} ${body.name}`);

  const radius = Math.max(body.r, minRadius);
  planet.setAttribute('r', String(radius));

  let planetFill = body.color;

  if (typeof body.color === 'string') {
    const gradientMatch = parseGradient(body.color);
    if (gradientMatch) {
      planetFill = `url(#gradient-${body.name})`;
      if (!document.getElementById(`gradient-${body.name}`)) {
        createGradient(svgNS, systemDefs, body.name, body.color);
      }
    }
  }

  planet.setAttribute('fill', planetFill ?? body.color);

  if (onClick) {
    planet.style.cursor = 'pointer';
    planet.addEventListener('click', (event) => {
      event.stopPropagation();
      onClick(body);
    });
  }

  planet.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanel) {
      updateDetailPanel(detailPanel, body);
    }
  });

  planet.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanel && centralBody) {
      updateDetailPanel(detailPanel, centralBody);
    }
  });

  return planet;
};

const createSatelliteCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, detailPanel, centralBody) => {
  const satellite = document.createElementNS(svgNS, 'circle');
  satellite.setAttribute('class', `${body.type} ${body.name}`);

  const radius = Math.max(body.r, minRadius);
  satellite.setAttribute('r', String(radius));

  let satelliteFill = body.color;

  if (typeof body.color === 'string') {
    const gradientMatch = parseGradient(body.color);
    if (gradientMatch) {
      satelliteFill = `url(#gradient-${body.name})`;
      if (!document.getElementById(`gradient-${body.name}`)) {
        createGradient(svgNS, systemDefs, body.name, body.color);
      }
    }
  }

  satellite.setAttribute('fill', satelliteFill ?? body.color);

  satellite.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanel) {
      updateDetailPanel(detailPanel, body);
    }
  });

  satellite.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanel && centralBody) {
      updateDetailPanel(detailPanel, centralBody);
    }
  });

  return satellite;
};

const createAnimateMotion = (svgNS, body) => {
  const animateMotion = document.createElementNS(svgNS, 'animateMotion');
  animateMotion.setAttribute('dur', `${body.dur}s`);
  animateMotion.setAttribute('repeatCount', 'indefinite');

  const mpath = document.createElementNS(svgNS, 'mpath');
  mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);
  animateMotion.appendChild(mpath);

  return animateMotion;
};

const renderStarPlanets = (svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef) => {
  clearSystem(systemRoot, systemDefs);

  const star = document.createElementNS(svgNS, 'circle');
  star.setAttribute('class', `star ${data.name}`);
  star.setAttribute('cx', '80');
  star.setAttribute('cy', '80');
  star.setAttribute('r', String(data.r));

  let starFill = data.color;

  if (typeof data.color === 'string') {
    const gradientMatch = parseGradient(data.color);
    if (gradientMatch) {
      starFill = `url(#gradient-${data.name})`;
      if (!document.getElementById(`gradient-${data.name}`)) {
        createGradient(svgNS, systemDefs, data.name, data.color);
      }
    }
  }

  star.setAttribute('fill', starFill ?? data.color);

  systemRoot.appendChild(star);

  if (!detailPanelRef.panel) {
    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, data);
  } else {
    systemRoot.appendChild(detailPanelRef.panel.parentNode);
    updateDetailPanel(detailPanelRef.panel, data);
  }

  data.bodies.forEach((body) => {
    createOrbitPath(svgNS, systemRoot, body, 80, 80);

    const planet = createBodyCircle(
      svgNS,
      systemDefs,
      body,
      body.r,
      animateMotionElements,
      (clickedBody) => {
        renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, clickedBody, detailPanelRef);
      },
      detailPanelRef.panel,
      data
    );

    const animateMotion = createAnimateMotion(svgNS, body);
    planet.appendChild(animateMotion);
    systemRoot.appendChild(planet);
    animateMotionElements.push(animateMotion);

    if (body.ring) {
      const ringUse = document.createElementNS(svgNS, 'use');
      ringUse.setAttribute('href', '#ring');
      ringUse.setAttribute('id', `ring_${body.name}`);
      ringUse.setAttribute('class', `ring ring_${body.name}`);
      ringUse.setAttribute('x', '80');
      ringUse.setAttribute('y', '80');
      const scale = body.r * 2.5;
      ringUse.setAttribute('transform', `translate(80 80) scale(${scale}) translate(-80 -80)`);
      systemRoot.appendChild(ringUse);
    }
  });

  star.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, data);
    }
  });

  star.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, data);
    }
  });
};

document.addEventListener('DOMContentLoaded', () => {
  const systemRoot = document.getElementById('systemRoot');
  const systemDefs = document.getElementById('systemDefs');
  if (!systemRoot || !systemDefs) return;

  const svgNS = 'http://www.w3.org/2000/svg';

  const animateMotionElements = [];
  const detailPanelRef = { panel: null };

  const handleKeyDown = (event) => {
    if (event.key === 'Escape') {
      renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);
    }
  };

  document.addEventListener('keydown', handleKeyDown);

  renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);
});
```
# task-15 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints\n\n### MUST DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n### MUST NOT DO\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Key Patterns with Examples\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n## Output Templates\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```assets/bg.png\n<Binary content...>\n``````assets/data.json\n{\n  \"type\": \"star\",\n  \"name\": \"sun\",\n  \"color\": \"#ffff00\",\n  \"r\": 8,\n  \"bodies\": [\n    {\n      \"type\": \"planet\",\n      \"name\": \"mercury\",\n      \"r\": 0.4,\n      \"rx\": 13,\n      \"ry\": 9,\n      \"dur\": 15,\n      \"color\": \"#908B8C\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"venus\",\n      \"r\": 0.9,\n      \"rx\": 17,\n      \"ry\": 17,\n      \"dur\": 36,\n      \"color\": \"#E9E7DF\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"earth\",\n      \"r\": 1,\n      \"rx\": 20,\n      \"ry\": 19,\n      \"dur\": 60,\n      \"color\": \"#4C658B\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"moon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"mars\",\n      \"r\": 0.6,\n      \"rx\": 25,\n      \"ry\": 20,\n      \"dur\": 90,\n      \"color\": \"#D29F71\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"phobos\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"deimos\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 40,\n          \"ry\": 39,\n          \"dur\": 14,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"jupiter\",\n      \"r\": 2,\n      \"rx\": 40,\n      \"ry\": 36,\n      \"dur\": 100,\n      \"color\": \"linearGradient: 0% #9A9185, 20% #DCE3E2, 35% #B19584, 50% #B7B6A6, 65% #B19584, 80% #9A9185, 100% #DCE3E2\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"amalthea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 2,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"io\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.4,\n          \"rx\": 15,\n          \"ry\": 15,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"europa\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.2,\n          \"rx\": 24,\n          \"ry\": 22,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ganymede\",\n          \"color\": \"radialGradient: 0% #6B6D60, 50% #B4A777 0.5, 100% #6B6D60\",\n          \"r\": 2,\n          \"rx\": 36,\n          \"ry\": 35,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"callisto\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.9,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"saturn\",\n      \"r\": 1.9,\n      \"rx\": 50,\n      \"ry\": 48,\n      \"dur\": 150,\n      \"color\": \"linearGradient: 0% #6B6D60, 15% #968F6C, 30% #A99E6D, 50% #B4A777, 70% #A99E6D, 85% #968F6C, 100% #6B6D60\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"tethys\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 8,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"dione\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 12,\n          \"ry\": 12,\n          \"dur\": 12,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"rhea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.6,\n          \"rx\": 15,\n          \"ry\": 14,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titan\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 19,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"iapetus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.5,\n          \"rx\": 60,\n          \"ry\": 58,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"uranus\",\n      \"r\": 1.4,\n      \"rx\": 60,\n      \"ry\": 54,\n      \"dur\": 300,\n      \"color\": \"#D0E5E6\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ariel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 21,\n          \"ry\": 20,\n          \"dur\": 10,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"umbriel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 26,\n          \"ry\": 25,\n          \"dur\": 20,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titania\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 48,\n          \"ry\": 47,\n          \"dur\": 40,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"oberon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.8,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"neptune\",\n      \"r\": 1.4,\n      \"rx\": 75,\n      \"ry\": 72,\n      \"dur\": 600,\n      \"color\": \"#A3BDCA\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"proteus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.3,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"triton\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 13,\n          \"ry\": 11,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"nereid\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 60,\n          \"ry\": 14,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    }\n  ]\n}\n``````common/System.scss\n@use './config';\n\n.system {\n  width: 100%;\n  height: 100%;\n}\n``````common/config.scss\n$color: white;\n$bgColor: black;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vw;\n  overflow: hidden;\n}\n\n.highlight {\n  stroke: $color;\n  stroke-width: 0.5;\n  fill: rgba(255, 255, 255, 0.2);\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Solar</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <svg class=\"system\" viewBox=\"0 0 160 160\">\n        <symbol id=\"ring\" viewBox=\"-12 -6 24 12\">\n          <ellipse cx=\"0\" cy=\"0\" rx=\"10\" ry=\"4\" fill=\"none\" stroke=\"rgba(255,255,255,0.6)\" stroke-width=\"0.4\" />\n        </symbol>\n        <defs id=\"systemDefs\"></defs>\n        <g id=\"systemRoot\"></g>\n      </svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport data from './assets/data.json' assert { type: 'json' };\n\nconst parseGradient = (color) => {\n  const gradientRegex = /^(linearGradient|radialGradient):\\s*(.*)$/i;\n  const match = color.match(gradientRegex);\n  if (!match) return null;\n\n  const [, type, stopsPart] = match;\n  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);\n\n  const parsedStops = stops.map((stop) => {\n    const parts = stop.split(/\\s+/).filter(Boolean);\n    const [offset, stopColor, stopOpacity] = parts;\n    return {\n      offset,\n      'stop-color': stopColor,\n      'stop-opacity': stopOpacity ?? '1',\n    };\n  });\n\n  return {\n    type,\n    stops: parsedStops,\n  };\n};\n\nconst createGradient = (svgNS, defs, name, color) => {\n  const parsed = parseGradient(color);\n  if (!parsed) return null;\n\n  const gradientId = `gradient-${name}`;\n  let gradientEl;\n\n  if (parsed.type === 'linearGradient') {\n    gradientEl = document.createElementNS(svgNS, 'linearGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('x1', '0%');\n    gradientEl.setAttribute('y1', '0%');\n    gradientEl.setAttribute('x2', '0%');\n    gradientEl.setAttribute('y2', '100%');\n  } else {\n    gradientEl = document.createElementNS(svgNS, 'radialGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('cx', '50%');\n    gradientEl.setAttribute('cy', '50%');\n    gradientEl.setAttribute('r', '50%');\n  }\n\n  parsed.stops.forEach((stopDef) => {\n    const stopEl = document.createElementNS(svgNS, 'stop');\n    Object.entries(stopDef).forEach(([key, value]) => {\n      stopEl.setAttribute(key, value);\n    });\n    gradientEl.appendChild(stopEl);\n  });\n\n  defs.appendChild(gradientEl);\n  return `url(#${gradientId})`;\n};\n\nconst clearSystem = (systemRoot, systemDefs) => {\n  while (systemRoot.firstChild) {\n    systemRoot.removeChild(systemRoot.firstChild);\n  }\n  while (systemDefs.firstChild) {\n    systemDefs.removeChild(systemDefs.firstChild);\n  }\n};\n\nconst createOrbitPath = (svgNS, parentGroup, body, cx, cy) => {\n  const orbit = document.createElementNS(svgNS, 'path');\n  orbit.setAttribute('id', `orbit_${body.name}`);\n  orbit.setAttribute('class', 'orbit');\n\n  const rx = body.rx;\n  const ry = body.ry;\n\n  const d = [\n    `M ${cx + rx} ${cy}`,\n    `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,\n    `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,\n  ].join(' ');\n\n  orbit.setAttribute('d', d);\n  orbit.setAttribute('fill', 'none');\n  orbit.setAttribute('stroke', 'white');\n  orbit.setAttribute('stroke-width', '0.1');\n\n  parentGroup.appendChild(orbit);\n};\n\nconst clearHighlights = () => {\n  document.querySelectorAll('.highlight').forEach((el) => {\n    el.classList.remove('highlight');\n  });\n};\n\nconst renderPlanetSatellites = (svgNS, systemRoot, systemDefs, animateMotionElements, planetData, detailPanelRef) => {\n  clearSystem(systemRoot, systemDefs);\n  animateMotionElements.length = 0;\n\n  const cx = 80;\n  const cy = 80;\n  const minPlanetRadius = 8;\n\n  const planet = document.createElementNS(svgNS, 'circle');\n  planet.setAttribute('class', `planet ${planetData.name}`);\n  planet.setAttribute('cx', String(cx));\n  planet.setAttribute('cy', String(cy));\n\n  const radius = Math.max(planetData.r, minPlanetRadius);\n  planet.setAttribute('r', String(radius));\n\n  let planetFill = planetData.color;\n\n  if (typeof planetData.color === 'string') {\n    const gradientMatch = parseGradient(planetData.color);\n    if (gradientMatch) {\n      planetFill = `url(#gradient-${planetData.name})`;\n      if (!document.getElementById(`gradient-${planetData.name}`)) {\n        createGradient(svgNS, systemDefs, planetData.name, planetData.color);\n      }\n    }\n  }\n\n  planet.setAttribute('fill', planetFill ?? planetData.color);\n\n  systemRoot.appendChild(planet);\n\n  if (!detailPanelRef.panel) {\n    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, planetData);\n  } else {\n    systemRoot.appendChild(detailPanelRef.panel.parentNode);\n    updateDetailPanel(detailPanelRef.panel, planetData);\n  }\n\n  planetData.bodies.forEach((satellite) => {\n    createOrbitPath(svgNS, systemRoot, satellite, cx, cy);\n\n    const satCircle = createSatelliteCircle(\n      svgNS,\n      systemDefs,\n      satellite,\n      satellite.r,\n      animateMotionElements,\n      detailPanelRef.panel,\n      planetData\n    );\n\n    const animateMotion = createAnimateMotion(svgNS, satellite);\n    satCircle.appendChild(animateMotion);\n    systemRoot.appendChild(satCircle);\n    animateMotionElements.push(animateMotion);\n  });\n\n  planet.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, planetData);\n    }\n  });\n\n  planet.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, planetData);\n    }\n  });\n};\n\nconst updateDetailPanel = (detailPanel, body) => {\n  if (!detailPanel) return;\n\n  const type = body.type ?? 'unknown';\n  const name = body.name ?? 'unknown';\n  const subBodies = Array.isArray(body.bodies) ? body.bodies : [];\n\n  clearHighlights();\n  const mainBodyEl = document.querySelector(`.${type}.${name}`);\n  const mainOrbitEl = document.getElementById(`orbit_${name}`);\n  if (mainBodyEl) mainBodyEl.classList.add('highlight');\n  if (mainOrbitEl) mainOrbitEl.classList.add('highlight');\n\n  const subList =\n    subBodies.length === 0\n      ? '<li data-type=\"none\">None</li>'\n      : subBodies\n          .map(\n            (b) =>\n              `<li data-type=\"${b.type ?? 'body'}\" data-name=\"${b.name ?? 'unknown'}\">${\n                b.type ?? 'body'\n              }: ${b.name ?? 'unknown'}</li>`\n          )\n          .join('');\n\n  const html = `\n    <div xmlns=\"http://www.w3.org/1999/xhtml\" style=\"font-size: 4px; line-height: 1.4; color: white;\">\n      <div><strong>Type:</strong> ${type}</div>\n      <div><strong>Name:</strong> ${name}</div>\n      <div><strong>Sub-bodies:</strong></div>\n      <ul style=\"margin: 0; padding-left: 6px;\">\n        ${subList}\n      </ul>\n    </div>\n  `;\n\n  while (detailPanel.firstChild) {\n    detailPanel.removeChild(detailPanel.firstChild);\n  }\n\n  const foreignDoc = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');\n  foreignDoc.innerHTML = html;\n\n  const listRoot = foreignDoc.querySelector('ul');\n  if (listRoot) {\n    listRoot.addEventListener('mouseover', (event) => {\n      const target = event.target;\n      if (!(target instanceof HTMLElement)) return;\n      const itemType = target.getAttribute('data-type');\n      const itemName = target.getAttribute('data-name');\n      if (!itemType || !itemName || itemType === 'none') return;\n\n      clearHighlights();\n\n      const bodyEl = document.querySelector(`.${itemType}.${itemName}`);\n      const orbitEl = document.getElementById(`orbit_${itemName}`);\n\n      if (bodyEl) bodyEl.classList.add('highlight');\n      if (orbitEl) orbitEl.classList.add('highlight');\n    });\n\n    listRoot.addEventListener('mouseout', (event) => {\n      const related = event.relatedTarget;\n      if (related instanceof HTMLElement && listRoot.contains(related)) {\n        return;\n      }\n\n      clearHighlights();\n\n      const mainBodyEl = document.querySelector(`.${type}.${name}`);\n      const mainOrbitEl = document.getElementById(`orbit_${name}`);\n      if (mainBodyEl) mainBodyEl.classList.add('highlight');\n      if (mainOrbitEl) mainOrbitEl.classList.add('highlight');\n    });\n\n    listRoot.addEventListener('click', (event) => {\n      const target = event.target;\n      if (!(target instanceof HTMLElement)) return;\n      const itemType = target.getAttribute('data-type');\n      const itemName = target.getAttribute('data-name');\n      if (!itemType || !itemName || itemType === 'none') return;\n      if (itemType !== 'planet') return;\n\n      const planetData = data.bodies.find((b) => b.name === itemName && b.type === 'planet');\n      if (!planetData) return;\n\n      const systemRoot = document.getElementById('systemRoot');\n      const systemDefs = document.getElementById('systemDefs');\n      if (!systemRoot || !systemDefs) return;\n\n      const svgNS = 'http://www.w3.org/2000/svg';\n      const animateMotionElements = [];\n      const detailPanelRef = { panel: detailPanel };\n\n      renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, planetData, detailPanelRef);\n    });\n  }\n\n  Array.from(foreignDoc.childNodes).forEach((child) => {\n    detailPanel.appendChild(child);\n  });\n};\n\nconst createDetailPanel = (svgNS, systemRoot, body) => {\n  const foreignObject = document.createElementNS(svgNS, 'foreignObject');\n  foreignObject.setAttribute('id', 'detailPanel');\n  foreignObject.setAttribute('x', '5');\n  foreignObject.setAttribute('y', '5');\n  foreignObject.setAttribute('width', '60');\n  foreignObject.setAttribute('height', '40');\n\n  const wrapper = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');\n  wrapper.style.width = '100%';\n  wrapper.style.height = '100%';\n  wrapper.style.boxSizing = 'border-box';\n  wrapper.style.padding = '2px';\n  wrapper.style.background = 'rgba(0, 0, 0, 0.6)';\n  wrapper.style.borderRadius = '2px';\n  wrapper.style.color = 'white';\n  wrapper.style.fontFamily = 'system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif';\n  wrapper.style.fontSize = '4px';\n  wrapper.style.overflow = 'hidden';\n\n  foreignObject.appendChild(wrapper);\n  systemRoot.appendChild(foreignObject);\n\n  updateDetailPanel(wrapper, body);\n\n  return wrapper;\n};\n\nconst createBodyCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, onClick, detailPanel, centralBody) => {\n  const planet = document.createElementNS(svgNS, 'circle');\n  planet.setAttribute('class', `${body.type} ${body.name}`);\n\n  const radius = Math.max(body.r, minRadius);\n  planet.setAttribute('r', String(radius));\n\n  let planetFill = body.color;\n\n  if (typeof body.color === 'string') {\n    const gradientMatch = parseGradient(body.color);\n    if (gradientMatch) {\n      planetFill = `url(#gradient-${body.name})`;\n      if (!document.getElementById(`gradient-${body.name}`)) {\n        createGradient(svgNS, systemDefs, body.name, body.color);\n      }\n    }\n  }\n\n  planet.setAttribute('fill', planetFill ?? body.color);\n\n  if (onClick) {\n    planet.style.cursor = 'pointer';\n    planet.addEventListener('click', (event) => {\n      event.stopPropagation();\n      onClick(body);\n    });\n  }\n\n  planet.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanel) {\n      updateDetailPanel(detailPanel, body);\n    }\n  });\n\n  planet.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanel && centralBody) {\n      updateDetailPanel(detailPanel, centralBody);\n    }\n  });\n\n  return planet;\n};\n\nconst createSatelliteCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, detailPanel, centralBody) => {\n  const satellite = document.createElementNS(svgNS, 'circle');\n  satellite.setAttribute('class', `${body.type} ${body.name}`);\n\n  const radius = Math.max(body.r, minRadius);\n  satellite.setAttribute('r', String(radius));\n\n  let satelliteFill = body.color;\n\n  if (typeof body.color === 'string') {\n    const gradientMatch = parseGradient(body.color);\n    if (gradientMatch) {\n      satelliteFill = `url(#gradient-${body.name})`;\n      if (!document.getElementById(`gradient-${body.name}`)) {\n        createGradient(svgNS, systemDefs, body.name, body.color);\n      }\n    }\n  }\n\n  satellite.setAttribute('fill', satelliteFill ?? body.color);\n\n  satellite.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanel) {\n      updateDetailPanel(detailPanel, body);\n    }\n  });\n\n  satellite.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanel && centralBody) {\n      updateDetailPanel(detailPanel, centralBody);\n    }\n  });\n\n  return satellite;\n};\n\nconst createAnimateMotion = (svgNS, body) => {\n  const animateMotion = document.createElementNS(svgNS, 'animateMotion');\n  animateMotion.setAttribute('dur', `${body.dur}s`);\n  animateMotion.setAttribute('repeatCount', 'indefinite');\n\n  const mpath = document.createElementNS(svgNS, 'mpath');\n  mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);\n  animateMotion.appendChild(mpath);\n\n  return animateMotion;\n};\n\nconst renderStarPlanets = (svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef) => {\n  clearSystem(systemRoot, systemDefs);\n\n  const star = document.createElementNS(svgNS, 'circle');\n  star.setAttribute('class', `star ${data.name}`);\n  star.setAttribute('cx', '80');\n  star.setAttribute('cy', '80');\n  star.setAttribute('r', String(data.r));\n\n  let starFill = data.color;\n\n  if (typeof data.color === 'string') {\n    const gradientMatch = parseGradient(data.color);\n    if (gradientMatch) {\n      starFill = `url(#gradient-${data.name})`;\n      if (!document.getElementById(`gradient-${data.name}`)) {\n        createGradient(svgNS, systemDefs, data.name, data.color);\n      }\n    }\n  }\n\n  star.setAttribute('fill', starFill ?? data.color);\n\n  systemRoot.appendChild(star);\n\n  if (!detailPanelRef.panel) {\n    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, data);\n  } else {\n    systemRoot.appendChild(detailPanelRef.panel.parentNode);\n    updateDetailPanel(detailPanelRef.panel, data);\n  }\n\n  data.bodies.forEach((body) => {\n    createOrbitPath(svgNS, systemRoot, body, 80, 80);\n\n    const planet = createBodyCircle(\n      svgNS,\n      systemDefs,\n      body,\n      body.r,\n      animateMotionElements,\n      (clickedBody) => {\n        renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, clickedBody, detailPanelRef);\n      },\n      detailPanelRef.panel,\n      data\n    );\n\n    const animateMotion = createAnimateMotion(svgNS, body);\n    planet.appendChild(animateMotion);\n    systemRoot.appendChild(planet);\n    animateMotionElements.push(animateMotion);\n\n    if (body.ring) {\n      const ringUse = document.createElementNS(svgNS, 'use');\n      ringUse.setAttribute('href', '#ring');\n      ringUse.setAttribute('id', `ring_${body.name}`);\n      ringUse.setAttribute('class', `ring ring_${body.name}`);\n      ringUse.setAttribute('x', '80');\n      ringUse.setAttribute('y', '80');\n      const scale = body.r * 2.5;\n      ringUse.setAttribute('transform', `translate(80 80) scale(${scale}) translate(-80 -80)`);\n      systemRoot.appendChild(ringUse);\n    }\n  });\n\n  star.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, data);\n    }\n  });\n\n  star.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, data);\n    }\n  });\n};\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const systemRoot = document.getElementById('systemRoot');\n  const systemDefs = document.getElementById('systemDefs');\n  if (!systemRoot || !systemDefs) return;\n\n  const svgNS = 'http://www.w3.org/2000/svg';\n\n  const animateMotionElements = [];\n  const detailPanelRef = { panel: null };\n\n  const handleKeyDown = (event) => {\n    if (event.key === 'Escape') {\n      renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);\n    }\n  };\n\n  document.addEventListener('keydown', handleKeyDown);\n\n  renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);\n});\n``````index.scss\n@use './common/config';\n@use './common/System';\n```Highlight the body's (planet/satellite) most recent orbital path (AKA tail, class `tail`), with this section accounting for less than 5% of the total orbital circumference. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
index.js
import data from './assets/data.json' assert { type: 'json' };

const parseGradient = (color) => {
  const gradientRegex = /^(linearGradient|radialGradient):\s*(.*)$/i;
  const match = color.match(gradientRegex);
  if (!match) return null;

  const [, type, stopsPart] = match;
  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);

  const parsedStops = stops.map((stop) => {
    const parts = stop.split(/\s+/).filter(Boolean);
    const [offset, stopColor, stopOpacity] = parts;
    return {
      offset,
      'stop-color': stopColor,
      'stop-opacity': stopOpacity ?? '1',
    };
  });

  return {
    type,
    stops: parsedStops,
  };
};

const createGradient = (svgNS, defs, name, color) => {
  const parsed = parseGradient(color);
  if (!parsed) return null;

  const gradientId = `gradient-${name}`;
  let gradientEl;

  if (parsed.type === 'linearGradient') {
    gradientEl = document.createElementNS(svgNS, 'linearGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('x1', '0%');
    gradientEl.setAttribute('y1', '0%');
    gradientEl.setAttribute('x2', '0%');
    gradientEl.setAttribute('y2', '100%');
  } else {
    gradientEl = document.createElementNS(svgNS, 'radialGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('cx', '50%');
    gradientEl.setAttribute('cy', '50%');
    gradientEl.setAttribute('r', '50%');
  }

  parsed.stops.forEach((stopDef) => {
    const stopEl = document.createElementNS(svgNS, 'stop');
    Object.entries(stopDef).forEach(([key, value]) => {
      stopEl.setAttribute(key, value);
    });
    gradientEl.appendChild(stopEl);
  });

  defs.appendChild(gradientEl);
  return `url(#${gradientId})`;
};

const clearSystem = (systemRoot, systemDefs) => {
  while (systemRoot.firstChild) {
    systemRoot.removeChild(systemRoot.firstChild);
  }
  while (systemDefs.firstChild) {
    systemDefs.removeChild(systemDefs.firstChild);
  }
};

const createOrbitPath = (svgNS, parentGroup, body, cx, cy) => {
  const orbit = document.createElementNS(svgNS, 'path');
  orbit.setAttribute('id', `orbit_${body.name}`);
  orbit.setAttribute('class', 'orbit');

  const rx = body.rx;
  const ry = body.ry;

  const d = [
    `M ${cx + rx} ${cy}`,
    `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,
    `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,
  ].join(' ');

  orbit.setAttribute('d', d);
  orbit.setAttribute('fill', 'none');
  orbit.setAttribute('stroke', 'white');
  orbit.setAttribute('stroke-width', '0.1');

  parentGroup.appendChild(orbit);

  const tail = document.createElementNS(svgNS, 'path');
  tail.setAttribute('id', `tail_${body.name}`);
  tail.setAttribute('class', 'tail');
  tail.setAttribute('d', d);
  tail.setAttribute('fill', 'none');
  tail.setAttribute('stroke', 'rgba(255,255,255,0.8)');
  tail.setAttribute('stroke-width', '0.3');
  tail.setAttribute('stroke-linecap', 'round');
  tail.setAttribute('stroke-dasharray', '3 377');
  tail.setAttribute('stroke-dashoffset', '3');

  const animateTail = document.createElementNS(svgNS, 'animate');
  animateTail.setAttribute('attributeName', 'stroke-dashoffset');
  animateTail.setAttribute('from', '3');
  animateTail.setAttribute('to', '380');
  animateTail.setAttribute('dur', `${body.dur}s`);
  animateTail.setAttribute('repeatCount', 'indefinite');

  tail.appendChild(animateTail);
  parentGroup.appendChild(tail);
};

const clearHighlights = () => {
  document.querySelectorAll('.highlight').forEach((el) => {
    el.classList.remove('highlight');
  });
};

const renderPlanetSatellites = (svgNS, systemRoot, systemDefs, animateMotionElements, planetData, detailPanelRef) => {
  clearSystem(systemRoot, systemDefs);
  animateMotionElements.length = 0;

  const cx = 80;
  const cy = 80;
  const minPlanetRadius = 8;

  const planet = document.createElementNS(svgNS, 'circle');
  planet.setAttribute('class', `planet ${planetData.name}`);
  planet.setAttribute('cx', String(cx));
  planet.setAttribute('cy', String(cy));

  const radius = Math.max(planetData.r, minPlanetRadius);
  planet.setAttribute('r', String(radius));

  let planetFill = planetData.color;

  if (typeof planetData.color === 'string') {
    const gradientMatch = parseGradient(planetData.color);
    if (gradientMatch) {
      planetFill = `url(#gradient-${planetData.name})`;
      if (!document.getElementById(`gradient-${planetData.name}`)) {
        createGradient(svgNS, systemDefs, planetData.name, planetData.color);
      }
    }
  }

  planet.setAttribute('fill', planetFill ?? planetData.color);

  systemRoot.appendChild(planet);

  if (!detailPanelRef.panel) {
    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, planetData);
  } else {
    systemRoot.appendChild(detailPanelRef.panel.parentNode);
    updateDetailPanel(detailPanelRef.panel, planetData);
  }

  planetData.bodies.forEach((satellite) => {
    createOrbitPath(svgNS, systemRoot, satellite, cx, cy);

    const satCircle = createSatelliteCircle(
      svgNS,
      systemDefs,
      satellite,
      satellite.r,
      animateMotionElements,
      detailPanelRef.panel,
      planetData
    );

    const animateMotion = createAnimateMotion(svgNS, satellite);
    satCircle.appendChild(animateMotion);
    systemRoot.appendChild(satCircle);
    animateMotionElements.push(animateMotion);
  });

  planet.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, planetData);
    }
  });

  planet.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, planetData);
    }
  });
};

const updateDetailPanel = (detailPanel, body) => {
  if (!detailPanel) return;

  const type = body.type ?? 'unknown';
  const name = body.name ?? 'unknown';
  const subBodies = Array.isArray(body.bodies) ? body.bodies : [];

  clearHighlights();
  const mainBodyEl = document.querySelector(`.${type}.${name}`);
  const mainOrbitEl = document.getElementById(`orbit_${name}`);
  if (mainBodyEl) mainBodyEl.classList.add('highlight');
  if (mainOrbitEl) mainOrbitEl.classList.add('highlight');

  const subList =
    subBodies.length === 0
      ? '<li data-type="none">None</li>'
      : subBodies
          .map(
            (b) =>
              `<li data-type="${b.type ?? 'body'}" data-name="${b.name ?? 'unknown'}">${
                b.type ?? 'body'
              }: ${b.name ?? 'unknown'}</li>`
          )
          .join('');

  const html = `
    <div xmlns="http://www.w3.org/1999/xhtml" style="font-size: 4px; line-height: 1.4; color: white;">
      <div><strong>Type:</strong> ${type}</div>
      <div><strong>Name:</strong> ${name}</div>
      <div><strong>Sub-bodies:</strong></div>
      <ul style="margin: 0; padding-left: 6px;">
        ${subList}
      </ul>
    </div>
  `;

  while (detailPanel.firstChild) {
    detailPanel.removeChild(detailPanel.firstChild);
  }

  const foreignDoc = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');
  foreignDoc.innerHTML = html;

  const listRoot = foreignDoc.querySelector('ul');
  if (listRoot) {
    listRoot.addEventListener('mouseover', (event) => {
      const target = event.target;
      if (!(target instanceof HTMLElement)) return;
      const itemType = target.getAttribute('data-type');
      const itemName = target.getAttribute('data-name');
      if (!itemType || !itemName || itemType === 'none') return;

      clearHighlights();

      const bodyEl = document.querySelector(`.${itemType}.${itemName}`);
      const orbitEl = document.getElementById(`orbit_${itemName}`);

      if (bodyEl) bodyEl.classList.add('highlight');
      if (orbitEl) orbitEl.classList.add('highlight');
    });

    listRoot.addEventListener('mouseout', (event) => {
      const related = event.relatedTarget;
      if (related instanceof HTMLElement && listRoot.contains(related)) {
        return;
      }

      clearHighlights();

      const mainBodyEl = document.querySelector(`.${type}.${name}`);
      const mainOrbitEl = document.getElementById(`orbit_${name}`);
      if (mainBodyEl) mainBodyEl.classList.add('highlight');
      if (mainOrbitEl) mainOrbitEl.classList.add('highlight');
    });

    listRoot.addEventListener('click', (event) => {
      const target = event.target;
      if (!(target instanceof HTMLElement)) return;
      const itemType = target.getAttribute('data-type');
      const itemName = target.getAttribute('data-name');
      if (!itemType || !itemName || itemType === 'none') return;
      if (itemType !== 'planet') return;

      const planetData = data.bodies.find((b) => b.name === itemName && b.type === 'planet');
      if (!planetData) return;

      const systemRoot = document.getElementById('systemRoot');
      const systemDefs = document.getElementById('systemDefs');
      if (!systemRoot || !systemDefs) return;

      const svgNS = 'http://www.w3.org/2000/svg';
      const animateMotionElements = [];
      const detailPanelRef = { panel: detailPanel };

      renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, planetData, detailPanelRef);
    });
  }

  Array.from(foreignDoc.childNodes).forEach((child) => {
    detailPanel.appendChild(child);
  });
};

const createDetailPanel = (svgNS, systemRoot, body) => {
  const foreignObject = document.createElementNS(svgNS, 'foreignObject');
  foreignObject.setAttribute('id', 'detailPanel');
  foreignObject.setAttribute('x', '5');
  foreignObject.setAttribute('y', '5');
  foreignObject.setAttribute('width', '60');
  foreignObject.setAttribute('height', '40');

  const wrapper = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');
  wrapper.style.width = '100%';
  wrapper.style.height = '100%';
  wrapper.style.boxSizing = 'border-box';
  wrapper.style.padding = '2px';
  wrapper.style.background = 'rgba(0, 0, 0, 0.6)';
  wrapper.style.borderRadius = '2px';
  wrapper.style.color = 'white';
  wrapper.style.fontFamily = 'system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif';
  wrapper.style.fontSize = '4px';
  wrapper.style.overflow = 'hidden';

  foreignObject.appendChild(wrapper);
  systemRoot.appendChild(foreignObject);

  updateDetailPanel(wrapper, body);

  return wrapper;
};

const createBodyCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, onClick, detailPanel, centralBody) => {
  const planet = document.createElementNS(svgNS, 'circle');
  planet.setAttribute('class', `${body.type} ${body.name}`);

  const radius = Math.max(body.r, minRadius);
  planet.setAttribute('r', String(radius));

  let planetFill = body.color;

  if (typeof body.color === 'string') {
    const gradientMatch = parseGradient(body.color);
    if (gradientMatch) {
      planetFill = `url(#gradient-${body.name})`;
      if (!document.getElementById(`gradient-${body.name}`)) {
        createGradient(svgNS, systemDefs, body.name, body.color);
      }
    }
  }

  planet.setAttribute('fill', planetFill ?? body.color);

  if (onClick) {
    planet.style.cursor = 'pointer';
    planet.addEventListener('click', (event) => {
      event.stopPropagation();
      onClick(body);
    });
  }

  planet.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanel) {
      updateDetailPanel(detailPanel, body);
    }
  });

  planet.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanel && centralBody) {
      updateDetailPanel(detailPanel, centralBody);
    }
  });

  return planet;
};

const createSatelliteCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, detailPanel, centralBody) => {
  const satellite = document.createElementNS(svgNS, 'circle');
  satellite.setAttribute('class', `${body.type} ${body.name}`);

  const radius = Math.max(body.r, minRadius);
  satellite.setAttribute('r', String(radius));

  let satelliteFill = body.color;

  if (typeof body.color === 'string') {
    const gradientMatch = parseGradient(body.color);
    if (gradientMatch) {
      satelliteFill = `url(#gradient-${body.name})`;
      if (!document.getElementById(`gradient-${body.name}`)) {
        createGradient(svgNS, systemDefs, body.name, body.color);
      }
    }
  }

  satellite.setAttribute('fill', satelliteFill ?? body.color);

  satellite.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanel) {
      updateDetailPanel(detailPanel, body);
    }
  });

  satellite.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanel && centralBody) {
      updateDetailPanel(detailPanel, centralBody);
    }
  });

  return satellite;
};

const createAnimateMotion = (svgNS, body) => {
  const animateMotion = document.createElementNS(svgNS, 'animateMotion');
  animateMotion.setAttribute('dur', `${body.dur}s`);
  animateMotion.setAttribute('repeatCount', 'indefinite');

  const mpath = document.createElementNS(svgNS, 'mpath');
  mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);
  animateMotion.appendChild(mpath);

  return animateMotion;
};

const renderStarPlanets = (svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef) => {
  clearSystem(systemRoot, systemDefs);

  const star = document.createElementNS(svgNS, 'circle');
  star.setAttribute('class', `star ${data.name}`);
  star.setAttribute('cx', '80');
  star.setAttribute('cy', '80');
  star.setAttribute('r', String(data.r));

  let starFill = data.color;

  if (typeof data.color === 'string') {
    const gradientMatch = parseGradient(data.color);
    if (gradientMatch) {
      starFill = `url(#gradient-${data.name})`;
      if (!document.getElementById(`gradient-${data.name}`)) {
        createGradient(svgNS, systemDefs, data.name, data.color);
      }
    }
  }

  star.setAttribute('fill', starFill ?? data.color);

  systemRoot.appendChild(star);

  if (!detailPanelRef.panel) {
    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, data);
  } else {
    systemRoot.appendChild(detailPanelRef.panel.parentNode);
    updateDetailPanel(detailPanelRef.panel, data);
  }

  data.bodies.forEach((body) => {
    createOrbitPath(svgNS, systemRoot, body, 80, 80);

    const planet = createBodyCircle(
      svgNS,
      systemDefs,
      body,
      body.r,
      animateMotionElements,
      (clickedBody) => {
        renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, clickedBody, detailPanelRef);
      },
      detailPanelRef.panel,
      data
    );

    const animateMotion = createAnimateMotion(svgNS, body);
    planet.appendChild(animateMotion);
    systemRoot.appendChild(planet);
    animateMotionElements.push(animateMotion);

    if (body.ring) {
      const ringUse = document.createElementNS(svgNS, 'use');
      ringUse.setAttribute('href', '#ring');
      ringUse.setAttribute('id', `ring_${body.name}`);
      ringUse.setAttribute('class', `ring ring_${body.name}`);
      ringUse.setAttribute('x', '80');
      ringUse.setAttribute('y', '80');
      const scale = body.r * 2.5;
      ringUse.setAttribute('transform', `translate(80 80) scale(${scale}) translate(-80 -80)`);
      systemRoot.appendChild(ringUse);
    }
  });

  star.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, data);
    }
  });

  star.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, data);
    }
  });
};

document.addEventListener('DOMContentLoaded', () => {
  const systemRoot = document.getElementById('systemRoot');
  const systemDefs = document.getElementById('systemDefs');
  if (!systemRoot || !systemDefs) return;

  const svgNS = 'http://www.w3.org/2000/svg';

  const animateMotionElements = [];
  const detailPanelRef = { panel: null };

  const handleKeyDown = (event) => {
    if (event.key === 'Escape') {
      renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);
    }
  };

  document.addEventListener('keydown', handleKeyDown);

  renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);
});
```
# task-16 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints\n\n### MUST DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n### MUST NOT DO\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Key Patterns with Examples\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n## Output Templates\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```assets/bg.png\n<Binary content...>\n``````assets/data.json\n{\n  \"type\": \"star\",\n  \"name\": \"sun\",\n  \"color\": \"#ffff00\",\n  \"r\": 8,\n  \"bodies\": [\n    {\n      \"type\": \"planet\",\n      \"name\": \"mercury\",\n      \"r\": 0.4,\n      \"rx\": 13,\n      \"ry\": 9,\n      \"dur\": 15,\n      \"color\": \"#908B8C\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"venus\",\n      \"r\": 0.9,\n      \"rx\": 17,\n      \"ry\": 17,\n      \"dur\": 36,\n      \"color\": \"#E9E7DF\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"earth\",\n      \"r\": 1,\n      \"rx\": 20,\n      \"ry\": 19,\n      \"dur\": 60,\n      \"color\": \"#4C658B\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"moon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"mars\",\n      \"r\": 0.6,\n      \"rx\": 25,\n      \"ry\": 20,\n      \"dur\": 90,\n      \"color\": \"#D29F71\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"phobos\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"deimos\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 40,\n          \"ry\": 39,\n          \"dur\": 14,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"jupiter\",\n      \"r\": 2,\n      \"rx\": 40,\n      \"ry\": 36,\n      \"dur\": 100,\n      \"color\": \"linearGradient: 0% #9A9185, 20% #DCE3E2, 35% #B19584, 50% #B7B6A6, 65% #B19584, 80% #9A9185, 100% #DCE3E2\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"amalthea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 2,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"io\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.4,\n          \"rx\": 15,\n          \"ry\": 15,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"europa\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.2,\n          \"rx\": 24,\n          \"ry\": 22,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ganymede\",\n          \"color\": \"radialGradient: 0% #6B6D60, 50% #B4A777 0.5, 100% #6B6D60\",\n          \"r\": 2,\n          \"rx\": 36,\n          \"ry\": 35,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"callisto\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.9,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"saturn\",\n      \"r\": 1.9,\n      \"rx\": 50,\n      \"ry\": 48,\n      \"dur\": 150,\n      \"color\": \"linearGradient: 0% #6B6D60, 15% #968F6C, 30% #A99E6D, 50% #B4A777, 70% #A99E6D, 85% #968F6C, 100% #6B6D60\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"tethys\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 8,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"dione\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 12,\n          \"ry\": 12,\n          \"dur\": 12,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"rhea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.6,\n          \"rx\": 15,\n          \"ry\": 14,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titan\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 19,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"iapetus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.5,\n          \"rx\": 60,\n          \"ry\": 58,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"uranus\",\n      \"r\": 1.4,\n      \"rx\": 60,\n      \"ry\": 54,\n      \"dur\": 300,\n      \"color\": \"#D0E5E6\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ariel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 21,\n          \"ry\": 20,\n          \"dur\": 10,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"umbriel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 26,\n          \"ry\": 25,\n          \"dur\": 20,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titania\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 48,\n          \"ry\": 47,\n          \"dur\": 40,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"oberon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.8,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"neptune\",\n      \"r\": 1.4,\n      \"rx\": 75,\n      \"ry\": 72,\n      \"dur\": 600,\n      \"color\": \"#A3BDCA\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"proteus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.3,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"triton\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 13,\n          \"ry\": 11,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"nereid\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 60,\n          \"ry\": 14,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    }\n  ]\n}\n``````common/System.scss\n@use './config';\n\n.system {\n  width: 100%;\n  height: 100%;\n}\n``````common/config.scss\n$color: white;\n$bgColor: black;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vw;\n  overflow: hidden;\n}\n\n.highlight {\n  stroke: $color;\n  stroke-width: 0.5;\n  fill: rgba(255, 255, 255, 0.2);\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Solar</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <svg class=\"system\" viewBox=\"0 0 160 160\">\n        <symbol id=\"ring\" viewBox=\"-12 -6 24 12\">\n          <ellipse cx=\"0\" cy=\"0\" rx=\"10\" ry=\"4\" fill=\"none\" stroke=\"rgba(255,255,255,0.6)\" stroke-width=\"0.4\" />\n        </symbol>\n        <defs id=\"systemDefs\"></defs>\n        <g id=\"systemRoot\"></g>\n      </svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport data from './assets/data.json' assert { type: 'json' };\n\nconst parseGradient = (color) => {\n  const gradientRegex = /^(linearGradient|radialGradient):\\s*(.*)$/i;\n  const match = color.match(gradientRegex);\n  if (!match) return null;\n\n  const [, type, stopsPart] = match;\n  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);\n\n  const parsedStops = stops.map((stop) => {\n    const parts = stop.split(/\\s+/).filter(Boolean);\n    const [offset, stopColor, stopOpacity] = parts;\n    return {\n      offset,\n      'stop-color': stopColor,\n      'stop-opacity': stopOpacity ?? '1',\n    };\n  });\n\n  return {\n    type,\n    stops: parsedStops,\n  };\n};\n\nconst createGradient = (svgNS, defs, name, color) => {\n  const parsed = parseGradient(color);\n  if (!parsed) return null;\n\n  const gradientId = `gradient-${name}`;\n  let gradientEl;\n\n  if (parsed.type === 'linearGradient') {\n    gradientEl = document.createElementNS(svgNS, 'linearGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('x1', '0%');\n    gradientEl.setAttribute('y1', '0%');\n    gradientEl.setAttribute('x2', '0%');\n    gradientEl.setAttribute('y2', '100%');\n  } else {\n    gradientEl = document.createElementNS(svgNS, 'radialGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('cx', '50%');\n    gradientEl.setAttribute('cy', '50%');\n    gradientEl.setAttribute('r', '50%');\n  }\n\n  parsed.stops.forEach((stopDef) => {\n    const stopEl = document.createElementNS(svgNS, 'stop');\n    Object.entries(stopDef).forEach(([key, value]) => {\n      stopEl.setAttribute(key, value);\n    });\n    gradientEl.appendChild(stopEl);\n  });\n\n  defs.appendChild(gradientEl);\n  return `url(#${gradientId})`;\n};\n\nconst clearSystem = (systemRoot, systemDefs) => {\n  while (systemRoot.firstChild) {\n    systemRoot.removeChild(systemRoot.firstChild);\n  }\n  while (systemDefs.firstChild) {\n    systemDefs.removeChild(systemDefs.firstChild);\n  }\n};\n\nconst createOrbitPath = (svgNS, parentGroup, body, cx, cy) => {\n  const orbit = document.createElementNS(svgNS, 'path');\n  orbit.setAttribute('id', `orbit_${body.name}`);\n  orbit.setAttribute('class', 'orbit');\n\n  const rx = body.rx;\n  const ry = body.ry;\n\n  const d = [\n    `M ${cx + rx} ${cy}`,\n    `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,\n    `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,\n  ].join(' ');\n\n  orbit.setAttribute('d', d);\n  orbit.setAttribute('fill', 'none');\n  orbit.setAttribute('stroke', 'white');\n  orbit.setAttribute('stroke-width', '0.1');\n\n  parentGroup.appendChild(orbit);\n\n  const tail = document.createElementNS(svgNS, 'path');\n  tail.setAttribute('id', `tail_${body.name}`);\n  tail.setAttribute('class', 'tail');\n  tail.setAttribute('d', d);\n  tail.setAttribute('fill', 'none');\n  tail.setAttribute('stroke', 'rgba(255,255,255,0.8)');\n  tail.setAttribute('stroke-width', '0.3');\n  tail.setAttribute('stroke-linecap', 'round');\n  tail.setAttribute('stroke-dasharray', '3 377');\n  tail.setAttribute('stroke-dashoffset', '3');\n\n  const animateTail = document.createElementNS(svgNS, 'animate');\n  animateTail.setAttribute('attributeName', 'stroke-dashoffset');\n  animateTail.setAttribute('from', '3');\n  animateTail.setAttribute('to', '380');\n  animateTail.setAttribute('dur', `${body.dur}s`);\n  animateTail.setAttribute('repeatCount', 'indefinite');\n\n  tail.appendChild(animateTail);\n  parentGroup.appendChild(tail);\n};\n\nconst clearHighlights = () => {\n  document.querySelectorAll('.highlight').forEach((el) => {\n    el.classList.remove('highlight');\n  });\n};\n\nconst renderPlanetSatellites = (svgNS, systemRoot, systemDefs, animateMotionElements, planetData, detailPanelRef) => {\n  clearSystem(systemRoot, systemDefs);\n  animateMotionElements.length = 0;\n\n  const cx = 80;\n  const cy = 80;\n  const minPlanetRadius = 8;\n\n  const planet = document.createElementNS(svgNS, 'circle');\n  planet.setAttribute('class', `planet ${planetData.name}`);\n  planet.setAttribute('cx', String(cx));\n  planet.setAttribute('cy', String(cy));\n\n  const radius = Math.max(planetData.r, minPlanetRadius);\n  planet.setAttribute('r', String(radius));\n\n  let planetFill = planetData.color;\n\n  if (typeof planetData.color === 'string') {\n    const gradientMatch = parseGradient(planetData.color);\n    if (gradientMatch) {\n      planetFill = `url(#gradient-${planetData.name})`;\n      if (!document.getElementById(`gradient-${planetData.name}`)) {\n        createGradient(svgNS, systemDefs, planetData.name, planetData.color);\n      }\n    }\n  }\n\n  planet.setAttribute('fill', planetFill ?? planetData.color);\n\n  systemRoot.appendChild(planet);\n\n  if (!detailPanelRef.panel) {\n    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, planetData);\n  } else {\n    systemRoot.appendChild(detailPanelRef.panel.parentNode);\n    updateDetailPanel(detailPanelRef.panel, planetData);\n  }\n\n  planetData.bodies.forEach((satellite) => {\n    createOrbitPath(svgNS, systemRoot, satellite, cx, cy);\n\n    const satCircle = createSatelliteCircle(\n      svgNS,\n      systemDefs,\n      satellite,\n      satellite.r,\n      animateMotionElements,\n      detailPanelRef.panel,\n      planetData\n    );\n\n    const animateMotion = createAnimateMotion(svgNS, satellite);\n    satCircle.appendChild(animateMotion);\n    systemRoot.appendChild(satCircle);\n    animateMotionElements.push(animateMotion);\n  });\n\n  planet.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, planetData);\n    }\n  });\n\n  planet.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, planetData);\n    }\n  });\n};\n\nconst updateDetailPanel = (detailPanel, body) => {\n  if (!detailPanel) return;\n\n  const type = body.type ?? 'unknown';\n  const name = body.name ?? 'unknown';\n  const subBodies = Array.isArray(body.bodies) ? body.bodies : [];\n\n  clearHighlights();\n  const mainBodyEl = document.querySelector(`.${type}.${name}`);\n  const mainOrbitEl = document.getElementById(`orbit_${name}`);\n  if (mainBodyEl) mainBodyEl.classList.add('highlight');\n  if (mainOrbitEl) mainOrbitEl.classList.add('highlight');\n\n  const subList =\n    subBodies.length === 0\n      ? '<li data-type=\"none\">None</li>'\n      : subBodies\n          .map(\n            (b) =>\n              `<li data-type=\"${b.type ?? 'body'}\" data-name=\"${b.name ?? 'unknown'}\">${\n                b.type ?? 'body'\n              }: ${b.name ?? 'unknown'}</li>`\n          )\n          .join('');\n\n  const html = `\n    <div xmlns=\"http://www.w3.org/1999/xhtml\" style=\"font-size: 4px; line-height: 1.4; color: white;\">\n      <div><strong>Type:</strong> ${type}</div>\n      <div><strong>Name:</strong> ${name}</div>\n      <div><strong>Sub-bodies:</strong></div>\n      <ul style=\"margin: 0; padding-left: 6px;\">\n        ${subList}\n      </ul>\n    </div>\n  `;\n\n  while (detailPanel.firstChild) {\n    detailPanel.removeChild(detailPanel.firstChild);\n  }\n\n  const foreignDoc = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');\n  foreignDoc.innerHTML = html;\n\n  const listRoot = foreignDoc.querySelector('ul');\n  if (listRoot) {\n    listRoot.addEventListener('mouseover', (event) => {\n      const target = event.target;\n      if (!(target instanceof HTMLElement)) return;\n      const itemType = target.getAttribute('data-type');\n      const itemName = target.getAttribute('data-name');\n      if (!itemType || !itemName || itemType === 'none') return;\n\n      clearHighlights();\n\n      const bodyEl = document.querySelector(`.${itemType}.${itemName}`);\n      const orbitEl = document.getElementById(`orbit_${itemName}`);\n\n      if (bodyEl) bodyEl.classList.add('highlight');\n      if (orbitEl) orbitEl.classList.add('highlight');\n    });\n\n    listRoot.addEventListener('mouseout', (event) => {\n      const related = event.relatedTarget;\n      if (related instanceof HTMLElement && listRoot.contains(related)) {\n        return;\n      }\n\n      clearHighlights();\n\n      const mainBodyEl = document.querySelector(`.${type}.${name}`);\n      const mainOrbitEl = document.getElementById(`orbit_${name}`);\n      if (mainBodyEl) mainBodyEl.classList.add('highlight');\n      if (mainOrbitEl) mainOrbitEl.classList.add('highlight');\n    });\n\n    listRoot.addEventListener('click', (event) => {\n      const target = event.target;\n      if (!(target instanceof HTMLElement)) return;\n      const itemType = target.getAttribute('data-type');\n      const itemName = target.getAttribute('data-name');\n      if (!itemType || !itemName || itemType === 'none') return;\n      if (itemType !== 'planet') return;\n\n      const planetData = data.bodies.find((b) => b.name === itemName && b.type === 'planet');\n      if (!planetData) return;\n\n      const systemRoot = document.getElementById('systemRoot');\n      const systemDefs = document.getElementById('systemDefs');\n      if (!systemRoot || !systemDefs) return;\n\n      const svgNS = 'http://www.w3.org/2000/svg';\n      const animateMotionElements = [];\n      const detailPanelRef = { panel: detailPanel };\n\n      renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, planetData, detailPanelRef);\n    });\n  }\n\n  Array.from(foreignDoc.childNodes).forEach((child) => {\n    detailPanel.appendChild(child);\n  });\n};\n\nconst createDetailPanel = (svgNS, systemRoot, body) => {\n  const foreignObject = document.createElementNS(svgNS, 'foreignObject');\n  foreignObject.setAttribute('id', 'detailPanel');\n  foreignObject.setAttribute('x', '5');\n  foreignObject.setAttribute('y', '5');\n  foreignObject.setAttribute('width', '60');\n  foreignObject.setAttribute('height', '40');\n\n  const wrapper = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');\n  wrapper.style.width = '100%';\n  wrapper.style.height = '100%';\n  wrapper.style.boxSizing = 'border-box';\n  wrapper.style.padding = '2px';\n  wrapper.style.background = 'rgba(0, 0, 0, 0.6)';\n  wrapper.style.borderRadius = '2px';\n  wrapper.style.color = 'white';\n  wrapper.style.fontFamily = 'system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif';\n  wrapper.style.fontSize = '4px';\n  wrapper.style.overflow = 'hidden';\n\n  foreignObject.appendChild(wrapper);\n  systemRoot.appendChild(foreignObject);\n\n  updateDetailPanel(wrapper, body);\n\n  return wrapper;\n};\n\nconst createBodyCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, onClick, detailPanel, centralBody) => {\n  const planet = document.createElementNS(svgNS, 'circle');\n  planet.setAttribute('class', `${body.type} ${body.name}`);\n\n  const radius = Math.max(body.r, minRadius);\n  planet.setAttribute('r', String(radius));\n\n  let planetFill = body.color;\n\n  if (typeof body.color === 'string') {\n    const gradientMatch = parseGradient(body.color);\n    if (gradientMatch) {\n      planetFill = `url(#gradient-${body.name})`;\n      if (!document.getElementById(`gradient-${body.name}`)) {\n        createGradient(svgNS, systemDefs, body.name, body.color);\n      }\n    }\n  }\n\n  planet.setAttribute('fill', planetFill ?? body.color);\n\n  if (onClick) {\n    planet.style.cursor = 'pointer';\n    planet.addEventListener('click', (event) => {\n      event.stopPropagation();\n      onClick(body);\n    });\n  }\n\n  planet.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanel) {\n      updateDetailPanel(detailPanel, body);\n    }\n  });\n\n  planet.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanel && centralBody) {\n      updateDetailPanel(detailPanel, centralBody);\n    }\n  });\n\n  return planet;\n};\n\nconst createSatelliteCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, detailPanel, centralBody) => {\n  const satellite = document.createElementNS(svgNS, 'circle');\n  satellite.setAttribute('class', `${body.type} ${body.name}`);\n\n  const radius = Math.max(body.r, minRadius);\n  satellite.setAttribute('r', String(radius));\n\n  let satelliteFill = body.color;\n\n  if (typeof body.color === 'string') {\n    const gradientMatch = parseGradient(body.color);\n    if (gradientMatch) {\n      satelliteFill = `url(#gradient-${body.name})`;\n      if (!document.getElementById(`gradient-${body.name}`)) {\n        createGradient(svgNS, systemDefs, body.name, body.color);\n      }\n    }\n  }\n\n  satellite.setAttribute('fill', satelliteFill ?? body.color);\n\n  satellite.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanel) {\n      updateDetailPanel(detailPanel, body);\n    }\n  });\n\n  satellite.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanel && centralBody) {\n      updateDetailPanel(detailPanel, centralBody);\n    }\n  });\n\n  return satellite;\n};\n\nconst createAnimateMotion = (svgNS, body) => {\n  const animateMotion = document.createElementNS(svgNS, 'animateMotion');\n  animateMotion.setAttribute('dur', `${body.dur}s`);\n  animateMotion.setAttribute('repeatCount', 'indefinite');\n\n  const mpath = document.createElementNS(svgNS, 'mpath');\n  mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);\n  animateMotion.appendChild(mpath);\n\n  return animateMotion;\n};\n\nconst renderStarPlanets = (svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef) => {\n  clearSystem(systemRoot, systemDefs);\n\n  const star = document.createElementNS(svgNS, 'circle');\n  star.setAttribute('class', `star ${data.name}`);\n  star.setAttribute('cx', '80');\n  star.setAttribute('cy', '80');\n  star.setAttribute('r', String(data.r));\n\n  let starFill = data.color;\n\n  if (typeof data.color === 'string') {\n    const gradientMatch = parseGradient(data.color);\n    if (gradientMatch) {\n      starFill = `url(#gradient-${data.name})`;\n      if (!document.getElementById(`gradient-${data.name}`)) {\n        createGradient(svgNS, systemDefs, data.name, data.color);\n      }\n    }\n  }\n\n  star.setAttribute('fill', starFill ?? data.color);\n\n  systemRoot.appendChild(star);\n\n  if (!detailPanelRef.panel) {\n    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, data);\n  } else {\n    systemRoot.appendChild(detailPanelRef.panel.parentNode);\n    updateDetailPanel(detailPanelRef.panel, data);\n  }\n\n  data.bodies.forEach((body) => {\n    createOrbitPath(svgNS, systemRoot, body, 80, 80);\n\n    const planet = createBodyCircle(\n      svgNS,\n      systemDefs,\n      body,\n      body.r,\n      animateMotionElements,\n      (clickedBody) => {\n        renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, clickedBody, detailPanelRef);\n      },\n      detailPanelRef.panel,\n      data\n    );\n\n    const animateMotion = createAnimateMotion(svgNS, body);\n    planet.appendChild(animateMotion);\n    systemRoot.appendChild(planet);\n    animateMotionElements.push(animateMotion);\n\n    if (body.ring) {\n      const ringUse = document.createElementNS(svgNS, 'use');\n      ringUse.setAttribute('href', '#ring');\n      ringUse.setAttribute('id', `ring_${body.name}`);\n      ringUse.setAttribute('class', `ring ring_${body.name}`);\n      ringUse.setAttribute('x', '80');\n      ringUse.setAttribute('y', '80');\n      const scale = body.r * 2.5;\n      ringUse.setAttribute('transform', `translate(80 80) scale(${scale}) translate(-80 -80)`);\n      systemRoot.appendChild(ringUse);\n    }\n  });\n\n  star.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, data);\n    }\n  });\n\n  star.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, data);\n    }\n  });\n};\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const systemRoot = document.getElementById('systemRoot');\n  const systemDefs = document.getElementById('systemDefs');\n  if (!systemRoot || !systemDefs) return;\n\n  const svgNS = 'http://www.w3.org/2000/svg';\n\n  const animateMotionElements = [];\n  const detailPanelRef = { panel: null };\n\n  const handleKeyDown = (event) => {\n    if (event.key === 'Escape') {\n      renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);\n    }\n  };\n\n  document.addEventListener('keydown', handleKeyDown);\n\n  renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);\n});\n``````index.scss\n@use './common/config';\n@use './common/System';\n```Append a global config panel (foreignObject, id `configPanel`) to the system. Global `configPanel` is inited once after page loaded. Add a tail checkbox (id `tailEnabled`, default checked) in the config panel. Uncheck it to hide the orbit tail. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
index.js
import data from './assets/data.json' assert { type: 'json' };

const parseGradient = (color) => {
  const gradientRegex = /^(linearGradient|radialGradient):\s*(.*)$/i;
  const match = color.match(gradientRegex);
  if (!match) return null;

  const [, type, stopsPart] = match;
  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);

  const parsedStops = stops.map((stop) => {
    const parts = stop.split(/\s+/).filter(Boolean);
    const [offset, stopColor, stopOpacity] = parts;
    return {
      offset,
      'stop-color': stopColor,
      'stop-opacity': stopOpacity ?? '1',
    };
  });

  return {
    type,
    stops: parsedStops,
  };
};

const createGradient = (svgNS, defs, name, color) => {
  const parsed = parseGradient(color);
  if (!parsed) return null;

  const gradientId = `gradient-${name}`;
  let gradientEl;

  if (parsed.type === 'linearGradient') {
    gradientEl = document.createElementNS(svgNS, 'linearGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('x1', '0%');
    gradientEl.setAttribute('y1', '0%');
    gradientEl.setAttribute('x2', '0%');
    gradientEl.setAttribute('y2', '100%');
  } else {
    gradientEl = document.createElementNS(svgNS, 'radialGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('cx', '50%');
    gradientEl.setAttribute('cy', '50%');
    gradientEl.setAttribute('r', '50%');
  }

  parsed.stops.forEach((stopDef) => {
    const stopEl = document.createElementNS(svgNS, 'stop');
    Object.entries(stopDef).forEach(([key, value]) => {
      stopEl.setAttribute(key, value);
    });
    gradientEl.appendChild(stopEl);
  });

  defs.appendChild(gradientEl);
  return `url(#${gradientId})`;
};

const clearSystem = (systemRoot, systemDefs) => {
  while (systemRoot.firstChild) {
    systemRoot.removeChild(systemRoot.firstChild);
  }
  while (systemDefs.firstChild) {
    systemDefs.removeChild(systemDefs.firstChild);
  }
};

const createOrbitPath = (svgNS, parentGroup, body, cx, cy) => {
  const orbit = document.createElementNS(svgNS, 'path');
  orbit.setAttribute('id', `orbit_${body.name}`);
  orbit.setAttribute('class', 'orbit');

  const rx = body.rx;
  const ry = body.ry;

  const d = [
    `M ${cx + rx} ${cy}`,
    `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,
    `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,
  ].join(' ');

  orbit.setAttribute('d', d);
  orbit.setAttribute('fill', 'none');
  orbit.setAttribute('stroke', 'white');
  orbit.setAttribute('stroke-width', '0.1');

  parentGroup.appendChild(orbit);

  const tail = document.createElementNS(svgNS, 'path');
  tail.setAttribute('id', `tail_${body.name}`);
  tail.setAttribute('class', 'tail');
  tail.setAttribute('d', d);
  tail.setAttribute('fill', 'none');
  tail.setAttribute('stroke', 'rgba(255,255,255,0.8)');
  tail.setAttribute('stroke-width', '0.3');
  tail.setAttribute('stroke-linecap', 'round');
  tail.setAttribute('stroke-dasharray', '3 377');
  tail.setAttribute('stroke-dashoffset', '3');

  const animateTail = document.createElementNS(svgNS, 'animate');
  animateTail.setAttribute('attributeName', 'stroke-dashoffset');
  animateTail.setAttribute('from', '3');
  animateTail.setAttribute('to', '380');
  animateTail.setAttribute('dur', `${body.dur}s`);
  animateTail.setAttribute('repeatCount', 'indefinite');

  tail.appendChild(animateTail);
  parentGroup.appendChild(tail);
};

const clearHighlights = () => {
  document.querySelectorAll('.highlight').forEach((el) => {
    el.classList.remove('highlight');
  });
};

const renderPlanetSatellites = (svgNS, systemRoot, systemDefs, animateMotionElements, planetData, detailPanelRef) => {
  clearSystem(systemRoot, systemDefs);
  animateMotionElements.length = 0;

  const cx = 80;
  const cy = 80;
  const minPlanetRadius = 8;

  const planet = document.createElementNS(svgNS, 'circle');
  planet.setAttribute('class', `planet ${planetData.name}`);
  planet.setAttribute('cx', String(cx));
  planet.setAttribute('cy', String(cy));

  const radius = Math.max(planetData.r, minPlanetRadius);
  planet.setAttribute('r', String(radius));

  let planetFill = planetData.color;

  if (typeof planetData.color === 'string') {
    const gradientMatch = parseGradient(planetData.color);
    if (gradientMatch) {
      planetFill = `url(#gradient-${planetData.name})`;
      if (!document.getElementById(`gradient-${planetData.name}`)) {
        createGradient(svgNS, systemDefs, planetData.name, planetData.color);
      }
    }
  }

  planet.setAttribute('fill', planetFill ?? planetData.color);

  systemRoot.appendChild(planet);

  if (!detailPanelRef.panel) {
    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, planetData);
  } else {
    systemRoot.appendChild(detailPanelRef.panel.parentNode);
    updateDetailPanel(detailPanelRef.panel, planetData);
  }

  planetData.bodies.forEach((satellite) => {
    createOrbitPath(svgNS, systemRoot, satellite, cx, cy);

    const satCircle = createSatelliteCircle(
      svgNS,
      systemDefs,
      satellite,
      satellite.r,
      animateMotionElements,
      detailPanelRef.panel,
      planetData
    );

    const animateMotion = createAnimateMotion(svgNS, satellite);
    satCircle.appendChild(animateMotion);
    systemRoot.appendChild(satCircle);
    animateMotionElements.push(animateMotion);
  });

  planet.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, planetData);
    }
  });

  planet.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, planetData);
    }
  });
};

const updateDetailPanel = (detailPanel, body) => {
  if (!detailPanel) return;

  const type = body.type ?? 'unknown';
  const name = body.name ?? 'unknown';
  const subBodies = Array.isArray(body.bodies) ? body.bodies : [];

  clearHighlights();
  const mainBodyEl = document.querySelector(`.${type}.${name}`);
  const mainOrbitEl = document.getElementById(`orbit_${name}`);
  if (mainBodyEl) mainBodyEl.classList.add('highlight');
  if (mainOrbitEl) mainOrbitEl.classList.add('highlight');

  const subList =
    subBodies.length === 0
      ? '<li data-type="none">None</li>'
      : subBodies
          .map(
            (b) =>
              `<li data-type="${b.type ?? 'body'}" data-name="${b.name ?? 'unknown'}">${
                b.type ?? 'body'
              }: ${b.name ?? 'unknown'}</li>`
          )
          .join('');

  const html = `
    <div xmlns="http://www.w3.org/1999/xhtml" style="font-size: 4px; line-height: 1.4; color: white;">
      <div><strong>Type:</strong> ${type}</div>
      <div><strong>Name:</strong> ${name}</div>
      <div><strong>Sub-bodies:</strong></div>
      <ul style="margin: 0; padding-left: 6px;">
        ${subList}
      </ul>
    </div>
  `;

  while (detailPanel.firstChild) {
    detailPanel.removeChild(detailPanel.firstChild);
  }

  const foreignDoc = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');
  foreignDoc.innerHTML = html;

  const listRoot = foreignDoc.querySelector('ul');
  if (listRoot) {
    listRoot.addEventListener('mouseover', (event) => {
      const target = event.target;
      if (!(target instanceof HTMLElement)) return;
      const itemType = target.getAttribute('data-type');
      const itemName = target.getAttribute('data-name');
      if (!itemType || !itemName || itemType === 'none') return;

      clearHighlights();

      const bodyEl = document.querySelector(`.${itemType}.${itemName}`);
      const orbitEl = document.getElementById(`orbit_${itemName}`);

      if (bodyEl) bodyEl.classList.add('highlight');
      if (orbitEl) orbitEl.classList.add('highlight');
    });

    listRoot.addEventListener('mouseout', (event) => {
      const related = event.relatedTarget;
      if (related instanceof HTMLElement && listRoot.contains(related)) {
        return;
      }

      clearHighlights();

      const mainBodyEl = document.querySelector(`.${type}.${name}`);
      const mainOrbitEl = document.getElementById(`orbit_${name}`);
      if (mainBodyEl) mainBodyEl.classList.add('highlight');
      if (mainOrbitEl) mainOrbitEl.classList.add('highlight');
    });

    listRoot.addEventListener('click', (event) => {
      const target = event.target;
      if (!(target instanceof HTMLElement)) return;
      const itemType = target.getAttribute('data-type');
      const itemName = target.getAttribute('data-name');
      if (!itemType || !itemName || itemType === 'none') return;
      if (itemType !== 'planet') return;

      const planetData = data.bodies.find((b) => b.name === itemName && b.type === 'planet');
      if (!planetData) return;

      const systemRoot = document.getElementById('systemRoot');
      const systemDefs = document.getElementById('systemDefs');
      if (!systemRoot || !systemDefs) return;

      const svgNS = 'http://www.w3.org/2000/svg';
      const animateMotionElements = [];
      const detailPanelRef = { panel: detailPanel };

      renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, planetData, detailPanelRef);
    });
  }

  Array.from(foreignDoc.childNodes).forEach((child) => {
    detailPanel.appendChild(child);
  });
};

const createDetailPanel = (svgNS, systemRoot, body) => {
  const foreignObject = document.createElementNS(svgNS, 'foreignObject');
  foreignObject.setAttribute('id', 'detailPanel');
  foreignObject.setAttribute('x', '5');
  foreignObject.setAttribute('y', '5');
  foreignObject.setAttribute('width', '60');
  foreignObject.setAttribute('height', '40');

  const wrapper = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');
  wrapper.style.width = '100%';
  wrapper.style.height = '100%';
  wrapper.style.boxSizing = 'border-box';
  wrapper.style.padding = '2px';
  wrapper.style.background = 'rgba(0, 0, 0, 0.6)';
  wrapper.style.borderRadius = '2px';
  wrapper.style.color = 'white';
  wrapper.style.fontFamily = 'system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif';
  wrapper.style.fontSize = '4px';
  wrapper.style.overflow = 'hidden';

  foreignObject.appendChild(wrapper);
  systemRoot.appendChild(foreignObject);

  updateDetailPanel(wrapper, body);

  return wrapper;
};

const createConfigPanel = (svgNS, systemRoot) => {
  const foreignObject = document.createElementNS(svgNS, 'foreignObject');
  foreignObject.setAttribute('id', 'configPanel');
  foreignObject.setAttribute('x', '95');
  foreignObject.setAttribute('y', '5');
  foreignObject.setAttribute('width', '60');
  foreignObject.setAttribute('height', '20');

  const wrapper = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');
  wrapper.style.width = '100%';
  wrapper.style.height = '100%';
  wrapper.style.boxSizing = 'border-box';
  wrapper.style.padding = '2px';
  wrapper.style.background = 'rgba(0, 0, 0, 0.6)';
  wrapper.style.borderRadius = '2px';
  wrapper.style.color = 'white';
  wrapper.style.fontFamily = 'system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif';
  wrapper.style.fontSize = '4px';
  wrapper.style.overflow = 'hidden';
  wrapper.innerHTML = `
    <div style="display: flex; flex-direction: column; gap: 2px;">
      <div style="font-weight: bold;">Config</div>
      <label style="display: flex; align-items: center; gap: 2px; cursor: pointer;">
        <input id="tailEnabled" type="checkbox" checked style="width: 6px; height: 6px;" />
        <span>Tail</span>
      </label>
    </div>
  `;

  foreignObject.appendChild(wrapper);
  systemRoot.appendChild(foreignObject);

  const checkbox = wrapper.querySelector('#tailEnabled');
  if (checkbox) {
    checkbox.addEventListener('change', (event) => {
      const target = event.target;
      if (!(target instanceof HTMLInputElement)) return;
      const enabled = target.checked;
      document.querySelectorAll('.tail').forEach((tail) => {
        if (tail instanceof SVGElement) {
          tail.style.display = enabled ? '' : 'none';
        }
      });
    });
  }
};

const createBodyCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, onClick, detailPanel, centralBody) => {
  const planet = document.createElementNS(svgNS, 'circle');
  planet.setAttribute('class', `${body.type} ${body.name}`);

  const radius = Math.max(body.r, minRadius);
  planet.setAttribute('r', String(radius));

  let planetFill = body.color;

  if (typeof body.color === 'string') {
    const gradientMatch = parseGradient(body.color);
    if (gradientMatch) {
      planetFill = `url(#gradient-${body.name})`;
      if (!document.getElementById(`gradient-${body.name}`)) {
        createGradient(svgNS, systemDefs, body.name, body.color);
      }
    }
  }

  planet.setAttribute('fill', planetFill ?? body.color);

  if (onClick) {
    planet.style.cursor = 'pointer';
    planet.addEventListener('click', (event) => {
      event.stopPropagation();
      onClick(body);
    });
  }

  planet.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanel) {
      updateDetailPanel(detailPanel, body);
    }
  });

  planet.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanel && centralBody) {
      updateDetailPanel(detailPanel, centralBody);
    }
  });

  return planet;
};

const createSatelliteCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, detailPanel, centralBody) => {
  const satellite = document.createElementNS(svgNS, 'circle');
  satellite.setAttribute('class', `${body.type} ${body.name}`);

  const radius = Math.max(body.r, minRadius);
  satellite.setAttribute('r', String(radius));

  let satelliteFill = body.color;

  if (typeof body.color === 'string') {
    const gradientMatch = parseGradient(body.color);
    if (gradientMatch) {
      satelliteFill = `url(#gradient-${body.name})`;
      if (!document.getElementById(`gradient-${body.name}`)) {
        createGradient(svgNS, systemDefs, body.name, body.color);
      }
    }
  }

  satellite.setAttribute('fill', satelliteFill ?? body.color);

  satellite.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanel) {
      updateDetailPanel(detailPanel, body);
    }
  });

  satellite.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanel && centralBody) {
      updateDetailPanel(detailPanel, centralBody);
    }
  });

  return satellite;
};

const createAnimateMotion = (svgNS, body) => {
  const animateMotion = document.createElementNS(svgNS, 'animateMotion');
  animateMotion.setAttribute('dur', `${body.dur}s`);
  animateMotion.setAttribute('repeatCount', 'indefinite');

  const mpath = document.createElementNS(svgNS, 'mpath');
  mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);
  animateMotion.appendChild(mpath);

  return animateMotion;
};

const renderStarPlanets = (svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef) => {
  clearSystem(systemRoot, systemDefs);

  const star = document.createElementNS(svgNS, 'circle');
  star.setAttribute('class', `star ${data.name}`);
  star.setAttribute('cx', '80');
  star.setAttribute('cy', '80');
  star.setAttribute('r', String(data.r));

  let starFill = data.color;

  if (typeof data.color === 'string') {
    const gradientMatch = parseGradient(data.color);
    if (gradientMatch) {
      starFill = `url(#gradient-${data.name})`;
      if (!document.getElementById(`gradient-${data.name}`)) {
        createGradient(svgNS, systemDefs, data.name, data.color);
      }
    }
  }

  star.setAttribute('fill', starFill ?? data.color);

  systemRoot.appendChild(star);

  if (!detailPanelRef.panel) {
    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, data);
  } else {
    systemRoot.appendChild(detailPanelRef.panel.parentNode);
    updateDetailPanel(detailPanelRef.panel, data);
  }

  data.bodies.forEach((body) => {
    createOrbitPath(svgNS, systemRoot, body, 80, 80);

    const planet = createBodyCircle(
      svgNS,
      systemDefs,
      body,
      body.r,
      animateMotionElements,
      (clickedBody) => {
        renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, clickedBody, detailPanelRef);
      },
      detailPanelRef.panel,
      data
    );

    const animateMotion = createAnimateMotion(svgNS, body);
    planet.appendChild(animateMotion);
    systemRoot.appendChild(planet);
    animateMotionElements.push(animateMotion);

    if (body.ring) {
      const ringUse = document.createElementNS(svgNS, 'use');
      ringUse.setAttribute('href', '#ring');
      ringUse.setAttribute('id', `ring_${body.name}`);
      ringUse.setAttribute('class', `ring ring_${body.name}`);
      ringUse.setAttribute('x', '80');
      ringUse.setAttribute('y', '80');
      const scale = body.r * 2.5;
      ringUse.setAttribute('transform', `translate(80 80) scale(${scale}) translate(-80 -80)`);
      systemRoot.appendChild(ringUse);
    }
  });

  star.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, data);
    }
  });

  star.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, data);
    }
  });
};

document.addEventListener('DOMContentLoaded', () => {
  const systemRoot = document.getElementById('systemRoot');
  const systemDefs = document.getElementById('systemDefs');
  if (!systemRoot || !systemDefs) return;

  const svgNS = 'http://www.w3.org/2000/svg';

  const animateMotionElements = [];
  const detailPanelRef = { panel: null };

  const handleKeyDown = (event) => {
    if (event.key === 'Escape') {
      renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);
    }
  };

  document.addEventListener('keydown', handleKeyDown);

  renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);
  createConfigPanel(svgNS, systemRoot);
});
```
# task-16 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: javascript-pro\ndescription: Writes, debugs, and refactors JavaScript code using modern ES2023+ features, async/await patterns, ESM module systems, and Node.js APIs. Use when building vanilla JavaScript applications, implementing Promise-based async flows, optimising browser or Node.js performance, working with Web Workers or Fetch API, or reviewing .js/.mjs/.cjs files for correctness and best practices.\nlicense: MIT\nmetadata:\n  author: https://github.com/Jeffallan\n  version: \"1.1.0\"\n  domain: language\n  triggers: JavaScript, ES2023, async await, Node.js, vanilla JavaScript, Web Workers, Fetch API, browser API, module system\n  role: specialist\n  scope: implementation\n  output-format: code\n  related-skills: fullstack-guardian\n---\n\n# JavaScript Pro\n\n## When to Use This Skill\n\n- Building vanilla JavaScript applications\n- Implementing async/await patterns and Promise handling\n- Working with modern module systems (ESM/CJS)\n- Optimizing browser performance and memory usage\n- Developing Node.js backend services\n- Implementing Web Workers, Service Workers, or browser APIs\n\n## Core Workflow\n\n1. **Analyze requirements** — Review `package.json`, module system, Node version, browser targets; confirm `.js`/`.mjs`/`.cjs` conventions\n2. **Design architecture** — Plan modules, async flows, and error handling strategies\n3. **Implement** — Write ES2023+ code with proper patterns and optimisations\n4. **Validate** — Run linter (`eslint --fix`); if linter fails, fix all reported issues and re-run before proceeding. Check for memory leaks with DevTools or `--inspect`, verify bundle size; if leaks are found, resolve them before continuing\n5. **Test** — Write comprehensive tests with Jest achieving 85%+ coverage; if coverage falls short, add missing cases and re-run. Confirm no unhandled Promise rejections\n\n## Reference Guide\n\nLoad detailed guidance based on context:\n\n| Topic | Reference | Load When |\n|-------|-----------|-----------|\n| Modern Syntax | `references/modern-syntax.md` | ES2023+ features, optional chaining, private fields |\n| Async Patterns | `references/async-patterns.md` | Promises, async/await, error handling, event loop |\n| Modules | `references/modules.md` | ESM vs CJS, dynamic imports, package.json exports |\n| Browser APIs | `references/browser-apis.md` | Fetch, Web Workers, Storage, IntersectionObserver |\n| Node Essentials | `references/node-essentials.md` | fs/promises, streams, EventEmitter, worker threads |\n\n## Constraints\n\n### MUST DO\n- Use ES2023+ features exclusively\n- Use `X | null` or `X | undefined` patterns\n- Use optional chaining (`?.`) and nullish coalescing (`??`)\n- Use async/await for all asynchronous operations\n- Use ESM (`import`/`export`) for new projects\n- Implement proper error handling with try/catch\n- Add JSDoc comments for complex functions\n- Follow functional programming principles\n\n### MUST NOT DO\n- Use `var` (always use `const` or `let`)\n- Use callback-based patterns (prefer Promises)\n- Mix CommonJS and ESM in the same module\n- Ignore memory leaks or performance issues\n- Skip error handling in async functions\n- Use synchronous I/O in Node.js\n- Mutate function parameters\n- Create blocking operations in the browser\n\n## Key Patterns with Examples\n\n### Async/Await Error Handling\n```js\n// ✅ Correct — always handle async errors explicitly\nasync function fetchUser(id) {\n  try {\n    const response = await fetch(`/api/users/${id}`);\n    if (!response.ok) throw new Error(`HTTP ${response.status}`);\n    return await response.json();\n  } catch (err) {\n    console.error(\"fetchUser failed:\", err);\n    return null;\n  }\n}\n\n// ❌ Incorrect — unhandled rejection, no null guard\nasync function fetchUser(id) {\n  const response = await fetch(`/api/users/${id}`);\n  return response.json();\n}\n```\n\n### Optional Chaining & Nullish Coalescing\n```js\n// ✅ Correct\nconst city = user?.address?.city ?? \"Unknown\";\n\n// ❌ Incorrect — throws if address is undefined\nconst city = user.address.city || \"Unknown\";\n```\n\n### ESM Module Structure\n```js\n// ✅ Correct — named exports, no default-only exports for libraries\n// utils/math.mjs\nexport const add = (a, b) => a + b;\nexport const multiply = (a, b) => a * b;\n\n// consumer.mjs\nimport { add } from \"./utils/math.mjs\";\n\n// ❌ Incorrect — mixing require() with ESM\nconst { add } = require(\"./utils/math.mjs\");\n```\n\n### Avoid var / Prefer const\n```js\n// ✅ Correct\nconst MAX_RETRIES = 3;\nlet attempts = 0;\n\n// ❌ Incorrect\nvar MAX_RETRIES = 3;\nvar attempts = 0;\n```\n\n## Output Templates\n\nWhen implementing JavaScript features, provide:\n1. Module file with clean exports\n2. Test file with comprehensive coverage\n3. JSDoc documentation for public APIs\n4. Brief explanation of patterns used\n\n"
    },
    {
      "role": "user",
      "content": "```assets/bg.png\n<Binary content...>\n``````assets/data.json\n{\n  \"type\": \"star\",\n  \"name\": \"sun\",\n  \"color\": \"#ffff00\",\n  \"r\": 8,\n  \"bodies\": [\n    {\n      \"type\": \"planet\",\n      \"name\": \"mercury\",\n      \"r\": 0.4,\n      \"rx\": 13,\n      \"ry\": 9,\n      \"dur\": 15,\n      \"color\": \"#908B8C\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"venus\",\n      \"r\": 0.9,\n      \"rx\": 17,\n      \"ry\": 17,\n      \"dur\": 36,\n      \"color\": \"#E9E7DF\",\n      \"bodies\": []\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"earth\",\n      \"r\": 1,\n      \"rx\": 20,\n      \"ry\": 19,\n      \"dur\": 60,\n      \"color\": \"#4C658B\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"moon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"mars\",\n      \"r\": 0.6,\n      \"rx\": 25,\n      \"ry\": 20,\n      \"dur\": 90,\n      \"color\": \"#D29F71\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"phobos\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 18,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"deimos\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 40,\n          \"ry\": 39,\n          \"dur\": 14,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"jupiter\",\n      \"r\": 2,\n      \"rx\": 40,\n      \"ry\": 36,\n      \"dur\": 100,\n      \"color\": \"linearGradient: 0% #9A9185, 20% #DCE3E2, 35% #B19584, 50% #B7B6A6, 65% #B19584, 80% #9A9185, 100% #DCE3E2\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"amalthea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 2,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"io\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.4,\n          \"rx\": 15,\n          \"ry\": 15,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"europa\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.2,\n          \"rx\": 24,\n          \"ry\": 22,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ganymede\",\n          \"color\": \"radialGradient: 0% #6B6D60, 50% #B4A777 0.5, 100% #6B6D60\",\n          \"r\": 2,\n          \"rx\": 36,\n          \"ry\": 35,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"callisto\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.9,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"saturn\",\n      \"r\": 1.9,\n      \"rx\": 50,\n      \"ry\": 48,\n      \"dur\": 150,\n      \"color\": \"linearGradient: 0% #6B6D60, 15% #968F6C, 30% #A99E6D, 50% #B4A777, 70% #A99E6D, 85% #968F6C, 100% #6B6D60\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"tethys\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 8,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"dione\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.4,\n          \"rx\": 12,\n          \"ry\": 12,\n          \"dur\": 12,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"rhea\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.6,\n          \"rx\": 15,\n          \"ry\": 14,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titan\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 20,\n          \"ry\": 19,\n          \"dur\": 30,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"iapetus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.5,\n          \"rx\": 60,\n          \"ry\": 58,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"uranus\",\n      \"r\": 1.4,\n      \"rx\": 60,\n      \"ry\": 54,\n      \"dur\": 300,\n      \"color\": \"#D0E5E6\",\n      \"ring\": true,\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"ariel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 21,\n          \"ry\": 20,\n          \"dur\": 10,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"umbriel\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.5,\n          \"rx\": 26,\n          \"ry\": 25,\n          \"dur\": 20,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"titania\",\n          \"color\": \"#dddddd\",\n          \"r\": 2,\n          \"rx\": 48,\n          \"ry\": 47,\n          \"dur\": 40,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"oberon\",\n          \"color\": \"#dddddd\",\n          \"r\": 1.8,\n          \"rx\": 60,\n          \"ry\": 59,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    },\n    {\n      \"type\": \"planet\",\n      \"name\": \"neptune\",\n      \"r\": 1.4,\n      \"rx\": 75,\n      \"ry\": 72,\n      \"dur\": 600,\n      \"color\": \"#A3BDCA\",\n      \"bodies\": [\n        {\n          \"type\": \"satellite\",\n          \"name\": \"proteus\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.3,\n          \"rx\": 10,\n          \"ry\": 10,\n          \"dur\": 3,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"triton\",\n          \"color\": \"#dddddd\",\n          \"r\": 1,\n          \"rx\": 13,\n          \"ry\": 11,\n          \"dur\": 5,\n          \"bodies\": []\n        },\n        {\n          \"type\": \"satellite\",\n          \"name\": \"nereid\",\n          \"color\": \"#dddddd\",\n          \"r\": 0.2,\n          \"rx\": 60,\n          \"ry\": 14,\n          \"dur\": 60,\n          \"bodies\": []\n        }\n      ]\n    }\n  ]\n}\n``````common/System.scss\n@use './config';\n\n.system {\n  width: 100%;\n  height: 100%;\n}\n``````common/config.scss\n$color: white;\n$bgColor: black;\n\nbody {\n  margin: 0;\n  color: $color;\n  background-color: $bgColor;\n}\n\n.root {\n  display: flex;\n  flex-direction: column;\n  width: 100vw;\n  height: 100vw;\n  overflow: hidden;\n}\n\n.highlight {\n  stroke: $color;\n  stroke-width: 0.5;\n  fill: rgba(255, 255, 255, 0.2);\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench SVG-Solar</title>\n    <link rel=\"stylesheet\" href=\"index.scss\" />\n  </head>\n  <body>\n    <div class=\"root\">\n      <svg class=\"system\" viewBox=\"0 0 160 160\">\n        <symbol id=\"ring\" viewBox=\"-12 -6 24 12\">\n          <ellipse cx=\"0\" cy=\"0\" rx=\"10\" ry=\"4\" fill=\"none\" stroke=\"rgba(255,255,255,0.6)\" stroke-width=\"0.4\" />\n        </symbol>\n        <defs id=\"systemDefs\"></defs>\n        <g id=\"systemRoot\"></g>\n      </svg>\n    </div>\n\n    <script type=\"module\" src=\"index.js\"></script>\n  </body>\n</html>\n``````index.js\nimport data from './assets/data.json' assert { type: 'json' };\n\nconst parseGradient = (color) => {\n  const gradientRegex = /^(linearGradient|radialGradient):\\s*(.*)$/i;\n  const match = color.match(gradientRegex);\n  if (!match) return null;\n\n  const [, type, stopsPart] = match;\n  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);\n\n  const parsedStops = stops.map((stop) => {\n    const parts = stop.split(/\\s+/).filter(Boolean);\n    const [offset, stopColor, stopOpacity] = parts;\n    return {\n      offset,\n      'stop-color': stopColor,\n      'stop-opacity': stopOpacity ?? '1',\n    };\n  });\n\n  return {\n    type,\n    stops: parsedStops,\n  };\n};\n\nconst createGradient = (svgNS, defs, name, color) => {\n  const parsed = parseGradient(color);\n  if (!parsed) return null;\n\n  const gradientId = `gradient-${name}`;\n  let gradientEl;\n\n  if (parsed.type === 'linearGradient') {\n    gradientEl = document.createElementNS(svgNS, 'linearGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('x1', '0%');\n    gradientEl.setAttribute('y1', '0%');\n    gradientEl.setAttribute('x2', '0%');\n    gradientEl.setAttribute('y2', '100%');\n  } else {\n    gradientEl = document.createElementNS(svgNS, 'radialGradient');\n    gradientEl.setAttribute('id', gradientId);\n    gradientEl.setAttribute('cx', '50%');\n    gradientEl.setAttribute('cy', '50%');\n    gradientEl.setAttribute('r', '50%');\n  }\n\n  parsed.stops.forEach((stopDef) => {\n    const stopEl = document.createElementNS(svgNS, 'stop');\n    Object.entries(stopDef).forEach(([key, value]) => {\n      stopEl.setAttribute(key, value);\n    });\n    gradientEl.appendChild(stopEl);\n  });\n\n  defs.appendChild(gradientEl);\n  return `url(#${gradientId})`;\n};\n\nconst clearSystem = (systemRoot, systemDefs) => {\n  while (systemRoot.firstChild) {\n    systemRoot.removeChild(systemRoot.firstChild);\n  }\n  while (systemDefs.firstChild) {\n    systemDefs.removeChild(systemDefs.firstChild);\n  }\n};\n\nconst createOrbitPath = (svgNS, parentGroup, body, cx, cy) => {\n  const orbit = document.createElementNS(svgNS, 'path');\n  orbit.setAttribute('id', `orbit_${body.name}`);\n  orbit.setAttribute('class', 'orbit');\n\n  const rx = body.rx;\n  const ry = body.ry;\n\n  const d = [\n    `M ${cx + rx} ${cy}`,\n    `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,\n    `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,\n  ].join(' ');\n\n  orbit.setAttribute('d', d);\n  orbit.setAttribute('fill', 'none');\n  orbit.setAttribute('stroke', 'white');\n  orbit.setAttribute('stroke-width', '0.1');\n\n  parentGroup.appendChild(orbit);\n\n  const tail = document.createElementNS(svgNS, 'path');\n  tail.setAttribute('id', `tail_${body.name}`);\n  tail.setAttribute('class', 'tail');\n  tail.setAttribute('d', d);\n  tail.setAttribute('fill', 'none');\n  tail.setAttribute('stroke', 'rgba(255,255,255,0.8)');\n  tail.setAttribute('stroke-width', '0.3');\n  tail.setAttribute('stroke-linecap', 'round');\n  tail.setAttribute('stroke-dasharray', '3 377');\n  tail.setAttribute('stroke-dashoffset', '3');\n\n  const animateTail = document.createElementNS(svgNS, 'animate');\n  animateTail.setAttribute('attributeName', 'stroke-dashoffset');\n  animateTail.setAttribute('from', '3');\n  animateTail.setAttribute('to', '380');\n  animateTail.setAttribute('dur', `${body.dur}s`);\n  animateTail.setAttribute('repeatCount', 'indefinite');\n\n  tail.appendChild(animateTail);\n  parentGroup.appendChild(tail);\n};\n\nconst clearHighlights = () => {\n  document.querySelectorAll('.highlight').forEach((el) => {\n    el.classList.remove('highlight');\n  });\n};\n\nconst renderPlanetSatellites = (svgNS, systemRoot, systemDefs, animateMotionElements, planetData, detailPanelRef) => {\n  clearSystem(systemRoot, systemDefs);\n  animateMotionElements.length = 0;\n\n  const cx = 80;\n  const cy = 80;\n  const minPlanetRadius = 8;\n\n  const planet = document.createElementNS(svgNS, 'circle');\n  planet.setAttribute('class', `planet ${planetData.name}`);\n  planet.setAttribute('cx', String(cx));\n  planet.setAttribute('cy', String(cy));\n\n  const radius = Math.max(planetData.r, minPlanetRadius);\n  planet.setAttribute('r', String(radius));\n\n  let planetFill = planetData.color;\n\n  if (typeof planetData.color === 'string') {\n    const gradientMatch = parseGradient(planetData.color);\n    if (gradientMatch) {\n      planetFill = `url(#gradient-${planetData.name})`;\n      if (!document.getElementById(`gradient-${planetData.name}`)) {\n        createGradient(svgNS, systemDefs, planetData.name, planetData.color);\n      }\n    }\n  }\n\n  planet.setAttribute('fill', planetFill ?? planetData.color);\n\n  systemRoot.appendChild(planet);\n\n  if (!detailPanelRef.panel) {\n    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, planetData);\n  } else {\n    systemRoot.appendChild(detailPanelRef.panel.parentNode);\n    updateDetailPanel(detailPanelRef.panel, planetData);\n  }\n\n  planetData.bodies.forEach((satellite) => {\n    createOrbitPath(svgNS, systemRoot, satellite, cx, cy);\n\n    const satCircle = createSatelliteCircle(\n      svgNS,\n      systemDefs,\n      satellite,\n      satellite.r,\n      animateMotionElements,\n      detailPanelRef.panel,\n      planetData\n    );\n\n    const animateMotion = createAnimateMotion(svgNS, satellite);\n    satCircle.appendChild(animateMotion);\n    systemRoot.appendChild(satCircle);\n    animateMotionElements.push(animateMotion);\n  });\n\n  planet.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, planetData);\n    }\n  });\n\n  planet.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, planetData);\n    }\n  });\n};\n\nconst updateDetailPanel = (detailPanel, body) => {\n  if (!detailPanel) return;\n\n  const type = body.type ?? 'unknown';\n  const name = body.name ?? 'unknown';\n  const subBodies = Array.isArray(body.bodies) ? body.bodies : [];\n\n  clearHighlights();\n  const mainBodyEl = document.querySelector(`.${type}.${name}`);\n  const mainOrbitEl = document.getElementById(`orbit_${name}`);\n  if (mainBodyEl) mainBodyEl.classList.add('highlight');\n  if (mainOrbitEl) mainOrbitEl.classList.add('highlight');\n\n  const subList =\n    subBodies.length === 0\n      ? '<li data-type=\"none\">None</li>'\n      : subBodies\n          .map(\n            (b) =>\n              `<li data-type=\"${b.type ?? 'body'}\" data-name=\"${b.name ?? 'unknown'}\">${\n                b.type ?? 'body'\n              }: ${b.name ?? 'unknown'}</li>`\n          )\n          .join('');\n\n  const html = `\n    <div xmlns=\"http://www.w3.org/1999/xhtml\" style=\"font-size: 4px; line-height: 1.4; color: white;\">\n      <div><strong>Type:</strong> ${type}</div>\n      <div><strong>Name:</strong> ${name}</div>\n      <div><strong>Sub-bodies:</strong></div>\n      <ul style=\"margin: 0; padding-left: 6px;\">\n        ${subList}\n      </ul>\n    </div>\n  `;\n\n  while (detailPanel.firstChild) {\n    detailPanel.removeChild(detailPanel.firstChild);\n  }\n\n  const foreignDoc = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');\n  foreignDoc.innerHTML = html;\n\n  const listRoot = foreignDoc.querySelector('ul');\n  if (listRoot) {\n    listRoot.addEventListener('mouseover', (event) => {\n      const target = event.target;\n      if (!(target instanceof HTMLElement)) return;\n      const itemType = target.getAttribute('data-type');\n      const itemName = target.getAttribute('data-name');\n      if (!itemType || !itemName || itemType === 'none') return;\n\n      clearHighlights();\n\n      const bodyEl = document.querySelector(`.${itemType}.${itemName}`);\n      const orbitEl = document.getElementById(`orbit_${itemName}`);\n\n      if (bodyEl) bodyEl.classList.add('highlight');\n      if (orbitEl) orbitEl.classList.add('highlight');\n    });\n\n    listRoot.addEventListener('mouseout', (event) => {\n      const related = event.relatedTarget;\n      if (related instanceof HTMLElement && listRoot.contains(related)) {\n        return;\n      }\n\n      clearHighlights();\n\n      const mainBodyEl = document.querySelector(`.${type}.${name}`);\n      const mainOrbitEl = document.getElementById(`orbit_${name}`);\n      if (mainBodyEl) mainBodyEl.classList.add('highlight');\n      if (mainOrbitEl) mainOrbitEl.classList.add('highlight');\n    });\n\n    listRoot.addEventListener('click', (event) => {\n      const target = event.target;\n      if (!(target instanceof HTMLElement)) return;\n      const itemType = target.getAttribute('data-type');\n      const itemName = target.getAttribute('data-name');\n      if (!itemType || !itemName || itemType === 'none') return;\n      if (itemType !== 'planet') return;\n\n      const planetData = data.bodies.find((b) => b.name === itemName && b.type === 'planet');\n      if (!planetData) return;\n\n      const systemRoot = document.getElementById('systemRoot');\n      const systemDefs = document.getElementById('systemDefs');\n      if (!systemRoot || !systemDefs) return;\n\n      const svgNS = 'http://www.w3.org/2000/svg';\n      const animateMotionElements = [];\n      const detailPanelRef = { panel: detailPanel };\n\n      renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, planetData, detailPanelRef);\n    });\n  }\n\n  Array.from(foreignDoc.childNodes).forEach((child) => {\n    detailPanel.appendChild(child);\n  });\n};\n\nconst createDetailPanel = (svgNS, systemRoot, body) => {\n  const foreignObject = document.createElementNS(svgNS, 'foreignObject');\n  foreignObject.setAttribute('id', 'detailPanel');\n  foreignObject.setAttribute('x', '5');\n  foreignObject.setAttribute('y', '5');\n  foreignObject.setAttribute('width', '60');\n  foreignObject.setAttribute('height', '40');\n\n  const wrapper = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');\n  wrapper.style.width = '100%';\n  wrapper.style.height = '100%';\n  wrapper.style.boxSizing = 'border-box';\n  wrapper.style.padding = '2px';\n  wrapper.style.background = 'rgba(0, 0, 0, 0.6)';\n  wrapper.style.borderRadius = '2px';\n  wrapper.style.color = 'white';\n  wrapper.style.fontFamily = 'system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif';\n  wrapper.style.fontSize = '4px';\n  wrapper.style.overflow = 'hidden';\n\n  foreignObject.appendChild(wrapper);\n  systemRoot.appendChild(foreignObject);\n\n  updateDetailPanel(wrapper, body);\n\n  return wrapper;\n};\n\nconst createConfigPanel = (svgNS, systemRoot) => {\n  const foreignObject = document.createElementNS(svgNS, 'foreignObject');\n  foreignObject.setAttribute('id', 'configPanel');\n  foreignObject.setAttribute('x', '95');\n  foreignObject.setAttribute('y', '5');\n  foreignObject.setAttribute('width', '60');\n  foreignObject.setAttribute('height', '20');\n\n  const wrapper = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');\n  wrapper.style.width = '100%';\n  wrapper.style.height = '100%';\n  wrapper.style.boxSizing = 'border-box';\n  wrapper.style.padding = '2px';\n  wrapper.style.background = 'rgba(0, 0, 0, 0.6)';\n  wrapper.style.borderRadius = '2px';\n  wrapper.style.color = 'white';\n  wrapper.style.fontFamily = 'system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif';\n  wrapper.style.fontSize = '4px';\n  wrapper.style.overflow = 'hidden';\n  wrapper.innerHTML = `\n    <div style=\"display: flex; flex-direction: column; gap: 2px;\">\n      <div style=\"font-weight: bold;\">Config</div>\n      <label style=\"display: flex; align-items: center; gap: 2px; cursor: pointer;\">\n        <input id=\"tailEnabled\" type=\"checkbox\" checked style=\"width: 6px; height: 6px;\" />\n        <span>Tail</span>\n      </label>\n    </div>\n  `;\n\n  foreignObject.appendChild(wrapper);\n  systemRoot.appendChild(foreignObject);\n\n  const checkbox = wrapper.querySelector('#tailEnabled');\n  if (checkbox) {\n    checkbox.addEventListener('change', (event) => {\n      const target = event.target;\n      if (!(target instanceof HTMLInputElement)) return;\n      const enabled = target.checked;\n      document.querySelectorAll('.tail').forEach((tail) => {\n        if (tail instanceof SVGElement) {\n          tail.style.display = enabled ? '' : 'none';\n        }\n      });\n    });\n  }\n};\n\nconst createBodyCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, onClick, detailPanel, centralBody) => {\n  const planet = document.createElementNS(svgNS, 'circle');\n  planet.setAttribute('class', `${body.type} ${body.name}`);\n\n  const radius = Math.max(body.r, minRadius);\n  planet.setAttribute('r', String(radius));\n\n  let planetFill = body.color;\n\n  if (typeof body.color === 'string') {\n    const gradientMatch = parseGradient(body.color);\n    if (gradientMatch) {\n      planetFill = `url(#gradient-${body.name})`;\n      if (!document.getElementById(`gradient-${body.name}`)) {\n        createGradient(svgNS, systemDefs, body.name, body.color);\n      }\n    }\n  }\n\n  planet.setAttribute('fill', planetFill ?? body.color);\n\n  if (onClick) {\n    planet.style.cursor = 'pointer';\n    planet.addEventListener('click', (event) => {\n      event.stopPropagation();\n      onClick(body);\n    });\n  }\n\n  planet.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanel) {\n      updateDetailPanel(detailPanel, body);\n    }\n  });\n\n  planet.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanel && centralBody) {\n      updateDetailPanel(detailPanel, centralBody);\n    }\n  });\n\n  return planet;\n};\n\nconst createSatelliteCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, detailPanel, centralBody) => {\n  const satellite = document.createElementNS(svgNS, 'circle');\n  satellite.setAttribute('class', `${body.type} ${body.name}`);\n\n  const radius = Math.max(body.r, minRadius);\n  satellite.setAttribute('r', String(radius));\n\n  let satelliteFill = body.color;\n\n  if (typeof body.color === 'string') {\n    const gradientMatch = parseGradient(body.color);\n    if (gradientMatch) {\n      satelliteFill = `url(#gradient-${body.name})`;\n      if (!document.getElementById(`gradient-${body.name}`)) {\n        createGradient(svgNS, systemDefs, body.name, body.color);\n      }\n    }\n  }\n\n  satellite.setAttribute('fill', satelliteFill ?? body.color);\n\n  satellite.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanel) {\n      updateDetailPanel(detailPanel, body);\n    }\n  });\n\n  satellite.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanel && centralBody) {\n      updateDetailPanel(detailPanel, centralBody);\n    }\n  });\n\n  return satellite;\n};\n\nconst createAnimateMotion = (svgNS, body) => {\n  const animateMotion = document.createElementNS(svgNS, 'animateMotion');\n  animateMotion.setAttribute('dur', `${body.dur}s`);\n  animateMotion.setAttribute('repeatCount', 'indefinite');\n\n  const mpath = document.createElementNS(svgNS, 'mpath');\n  mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);\n  animateMotion.appendChild(mpath);\n\n  return animateMotion;\n};\n\nconst renderStarPlanets = (svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef) => {\n  clearSystem(systemRoot, systemDefs);\n\n  const star = document.createElementNS(svgNS, 'circle');\n  star.setAttribute('class', `star ${data.name}`);\n  star.setAttribute('cx', '80');\n  star.setAttribute('cy', '80');\n  star.setAttribute('r', String(data.r));\n\n  let starFill = data.color;\n\n  if (typeof data.color === 'string') {\n    const gradientMatch = parseGradient(data.color);\n    if (gradientMatch) {\n      starFill = `url(#gradient-${data.name})`;\n      if (!document.getElementById(`gradient-${data.name}`)) {\n        createGradient(svgNS, systemDefs, data.name, data.color);\n      }\n    }\n  }\n\n  star.setAttribute('fill', starFill ?? data.color);\n\n  systemRoot.appendChild(star);\n\n  if (!detailPanelRef.panel) {\n    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, data);\n  } else {\n    systemRoot.appendChild(detailPanelRef.panel.parentNode);\n    updateDetailPanel(detailPanelRef.panel, data);\n  }\n\n  data.bodies.forEach((body) => {\n    createOrbitPath(svgNS, systemRoot, body, 80, 80);\n\n    const planet = createBodyCircle(\n      svgNS,\n      systemDefs,\n      body,\n      body.r,\n      animateMotionElements,\n      (clickedBody) => {\n        renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, clickedBody, detailPanelRef);\n      },\n      detailPanelRef.panel,\n      data\n    );\n\n    const animateMotion = createAnimateMotion(svgNS, body);\n    planet.appendChild(animateMotion);\n    systemRoot.appendChild(planet);\n    animateMotionElements.push(animateMotion);\n\n    if (body.ring) {\n      const ringUse = document.createElementNS(svgNS, 'use');\n      ringUse.setAttribute('href', '#ring');\n      ringUse.setAttribute('id', `ring_${body.name}`);\n      ringUse.setAttribute('class', `ring ring_${body.name}`);\n      ringUse.setAttribute('x', '80');\n      ringUse.setAttribute('y', '80');\n      const scale = body.r * 2.5;\n      ringUse.setAttribute('transform', `translate(80 80) scale(${scale}) translate(-80 -80)`);\n      systemRoot.appendChild(ringUse);\n    }\n  });\n\n  star.addEventListener('mouseenter', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.pauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, data);\n    }\n  });\n\n  star.addEventListener('mouseleave', () => {\n    animateMotionElements.forEach((am) => {\n      am.ownerSVGElement?.unpauseAnimations();\n    });\n    if (detailPanelRef.panel) {\n      updateDetailPanel(detailPanelRef.panel, data);\n    }\n  });\n};\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const systemRoot = document.getElementById('systemRoot');\n  const systemDefs = document.getElementById('systemDefs');\n  if (!systemRoot || !systemDefs) return;\n\n  const svgNS = 'http://www.w3.org/2000/svg';\n\n  const animateMotionElements = [];\n  const detailPanelRef = { panel: null };\n\n  const handleKeyDown = (event) => {\n    if (event.key === 'Escape') {\n      renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);\n    }\n  };\n\n  document.addEventListener('keydown', handleKeyDown);\n\n  renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);\n  createConfigPanel(svgNS, systemRoot);\n});\n``````index.scss\n@use './common/config';\n@use './common/System';\n```Append a global config panel (foreignObject, id `configPanel`) to the system. Global `configPanel` is inited once after page loaded. Add a tail checkbox (id `tailEnabled`, default checked) in the config panel. Uncheck it to hide the orbit tail. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  assets/bg.png,assets/data.json,common/System.scss,common/config.scss,index.html,index.js,index.scss for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/svg-solar@0.0.1 test\n> npx @web-bench/test-util 16\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec test/task-11.spec test/task-12.spec test/task-13.spec test/task-14.spec test/task-15.spec test/task-16.spec \nRunning 56 tests using 9 workers\n  1) [chromium] › test/task-16.spec.js:40:1 › tails | planet-satellites  ───────────────────────────\n    Error: expect(locator).not.toBeVisible() failed\n    Locator:  locator('.tail').nth(2)\n    Expected: not visible\n    Received: visible\n    Timeout:  5000ms\n    Call log:\n      - Expect \"not toBeVisible\" with timeout 5000ms\n      - waiting for locator('.tail').nth(2)\n        9 × locator resolved to <path fill=\"none\" class=\"tail\" id=\"tail_europa\" stroke-width=\"0.3\" stroke-dashoffset=\"3\" stroke-linecap=\"round\" stroke-dasharray=\"3 377\" stroke=\"rgba(255,255,255,0.8)\" d=\"M 104 80 A 24 22 0 1 0 56 80 A 24 22 0 1 0 104 80\">…</path>\n          - unexpected value \"visible\"\n      47 |   await page.locator('.jupiter').click()\n      48 |\n    > 49 |   await expect(page.locator('.tail').nth(2)).not.toBeVisible()\n         |                                                  ^\n      50 |   await page.locator('#tailEnabled').check()\n      51 |   await expect(page.locator('.tail').nth(2)).toBeVisible()\n      52 | })\n        at ./task-16.spec.js:49:50\n    Error Context: test-results/task-16-tails-planet-satellites--chromium/error-context.md\n  1 failed\n    [chromium] › test/task-16.spec.js:40:1 › tails | planet-satellites  ────────────────────────────\n  55 passed (7.6s)"
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```assets/bg.png
<Binary content...>
```
```assets/data.json
{
  "type": "star",
  "name": "sun",
  "color": "#ffff00",
  "r": 8,
  "bodies": [
    {
      "type": "planet",
      "name": "mercury",
      "r": 0.4,
      "rx": 13,
      "ry": 9,
      "dur": 15,
      "color": "#908B8C",
      "bodies": []
    },
    {
      "type": "planet",
      "name": "venus",
      "r": 0.9,
      "rx": 17,
      "ry": 17,
      "dur": 36,
      "color": "#E9E7DF",
      "bodies": []
    },
    {
      "type": "planet",
      "name": "earth",
      "r": 1,
      "rx": 20,
      "ry": 19,
      "dur": 60,
      "color": "#4C658B",
      "bodies": [
        {
          "type": "satellite",
          "name": "moon",
          "color": "#dddddd",
          "r": 1,
          "rx": 20,
          "ry": 18,
          "dur": 5,
          "bodies": []
        }
      ]
    },
    {
      "type": "planet",
      "name": "mars",
      "r": 0.6,
      "rx": 25,
      "ry": 20,
      "dur": 90,
      "color": "#D29F71",
      "bodies": [
        {
          "type": "satellite",
          "name": "phobos",
          "color": "#dddddd",
          "r": 2,
          "rx": 20,
          "ry": 18,
          "dur": 5,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "deimos",
          "color": "#dddddd",
          "r": 1,
          "rx": 40,
          "ry": 39,
          "dur": 14,
          "bodies": []
        }
      ]
    },
    {
      "type": "planet",
      "name": "jupiter",
      "r": 2,
      "rx": 40,
      "ry": 36,
      "dur": 100,
      "color": "linearGradient: 0% #9A9185, 20% #DCE3E2, 35% #B19584, 50% #B7B6A6, 65% #B19584, 80% #9A9185, 100% #DCE3E2",
      "bodies": [
        {
          "type": "satellite",
          "name": "amalthea",
          "color": "#dddddd",
          "r": 0.2,
          "rx": 10,
          "ry": 10,
          "dur": 2,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "io",
          "color": "#dddddd",
          "r": 1.4,
          "rx": 15,
          "ry": 15,
          "dur": 3,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "europa",
          "color": "#dddddd",
          "r": 1.2,
          "rx": 24,
          "ry": 22,
          "dur": 5,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "ganymede",
          "color": "radialGradient: 0% #6B6D60, 50% #B4A777 0.5, 100% #6B6D60",
          "r": 2,
          "rx": 36,
          "ry": 35,
          "dur": 30,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "callisto",
          "color": "#dddddd",
          "r": 1.9,
          "rx": 60,
          "ry": 59,
          "dur": 60,
          "bodies": []
        }
      ]
    },
    {
      "type": "planet",
      "name": "saturn",
      "r": 1.9,
      "rx": 50,
      "ry": 48,
      "dur": 150,
      "color": "linearGradient: 0% #6B6D60, 15% #968F6C, 30% #A99E6D, 50% #B4A777, 70% #A99E6D, 85% #968F6C, 100% #6B6D60",
      "ring": true,
      "bodies": [
        {
          "type": "satellite",
          "name": "tethys",
          "color": "#dddddd",
          "r": 0.4,
          "rx": 10,
          "ry": 10,
          "dur": 8,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "dione",
          "color": "#dddddd",
          "r": 0.4,
          "rx": 12,
          "ry": 12,
          "dur": 12,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "rhea",
          "color": "#dddddd",
          "r": 0.6,
          "rx": 15,
          "ry": 14,
          "dur": 5,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "titan",
          "color": "#dddddd",
          "r": 2,
          "rx": 20,
          "ry": 19,
          "dur": 30,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "iapetus",
          "color": "#dddddd",
          "r": 0.5,
          "rx": 60,
          "ry": 58,
          "dur": 60,
          "bodies": []
        }
      ]
    },
    {
      "type": "planet",
      "name": "uranus",
      "r": 1.4,
      "rx": 60,
      "ry": 54,
      "dur": 300,
      "color": "#D0E5E6",
      "ring": true,
      "bodies": [
        {
          "type": "satellite",
          "name": "ariel",
          "color": "#dddddd",
          "r": 1.5,
          "rx": 21,
          "ry": 20,
          "dur": 10,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "umbriel",
          "color": "#dddddd",
          "r": 1.5,
          "rx": 26,
          "ry": 25,
          "dur": 20,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "titania",
          "color": "#dddddd",
          "r": 2,
          "rx": 48,
          "ry": 47,
          "dur": 40,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "oberon",
          "color": "#dddddd",
          "r": 1.8,
          "rx": 60,
          "ry": 59,
          "dur": 60,
          "bodies": []
        }
      ]
    },
    {
      "type": "planet",
      "name": "neptune",
      "r": 1.4,
      "rx": 75,
      "ry": 72,
      "dur": 600,
      "color": "#A3BDCA",
      "bodies": [
        {
          "type": "satellite",
          "name": "proteus",
          "color": "#dddddd",
          "r": 0.3,
          "rx": 10,
          "ry": 10,
          "dur": 3,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "triton",
          "color": "#dddddd",
          "r": 1,
          "rx": 13,
          "ry": 11,
          "dur": 5,
          "bodies": []
        },
        {
          "type": "satellite",
          "name": "nereid",
          "color": "#dddddd",
          "r": 0.2,
          "rx": 60,
          "ry": 14,
          "dur": 60,
          "bodies": []
        }
      ]
    }
  ]
}
```
```common/System.scss
@use './config';

.system {
  width: 100%;
  height: 100%;
}
```
```common/config.scss
$color: white;
$bgColor: black;

body {
  margin: 0;
  color: $color;
  background-color: $bgColor;
}

.root {
  display: flex;
  flex-direction: column;
  width: 100vw;
  height: 100vw;
  overflow: hidden;
}

.highlight {
  stroke: $color;
  stroke-width: 0.5;
  fill: rgba(255, 255, 255, 0.2);
}
```
```index.html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Web-Bench SVG-Solar</title>
    <link rel="stylesheet" href="index.scss" />
  </head>
  <body>
    <div class="root">
      <svg class="system" viewBox="0 0 160 160">
        <symbol id="ring" viewBox="-12 -6 24 12">
          <ellipse cx="0" cy="0" rx="10" ry="4" fill="none" stroke="rgba(255,255,255,0.6)" stroke-width="0.4" />
        </symbol>
        <defs id="systemDefs"></defs>
        <g id="systemRoot"></g>
      </svg>
    </div>

    <script type="module" src="index.js"></script>
  </body>
</html>
```
```index.js
import data from './assets/data.json' assert { type: 'json' };

const parseGradient = (color) => {
  const gradientRegex = /^(linearGradient|radialGradient):\s*(.*)$/i;
  const match = color.match(gradientRegex);
  if (!match) return null;

  const [, type, stopsPart] = match;
  const stops = stopsPart.split(',').map((stop) => stop.trim()).filter(Boolean);

  const parsedStops = stops.map((stop) => {
    const parts = stop.split(/\s+/).filter(Boolean);
    const [offset, stopColor, stopOpacity] = parts;
    return {
      offset,
      'stop-color': stopColor,
      'stop-opacity': stopOpacity ?? '1',
    };
  });

  return {
    type,
    stops: parsedStops,
  };
};

const createGradient = (svgNS, defs, name, color) => {
  const parsed = parseGradient(color);
  if (!parsed) return null;

  const gradientId = `gradient-${name}`;
  let gradientEl;

  if (parsed.type === 'linearGradient') {
    gradientEl = document.createElementNS(svgNS, 'linearGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('x1', '0%');
    gradientEl.setAttribute('y1', '0%');
    gradientEl.setAttribute('x2', '0%');
    gradientEl.setAttribute('y2', '100%');
  } else {
    gradientEl = document.createElementNS(svgNS, 'radialGradient');
    gradientEl.setAttribute('id', gradientId);
    gradientEl.setAttribute('cx', '50%');
    gradientEl.setAttribute('cy', '50%');
    gradientEl.setAttribute('r', '50%');
  }

  parsed.stops.forEach((stopDef) => {
    const stopEl = document.createElementNS(svgNS, 'stop');
    Object.entries(stopDef).forEach(([key, value]) => {
      stopEl.setAttribute(key, value);
    });
    gradientEl.appendChild(stopEl);
  });

  defs.appendChild(gradientEl);
  return `url(#${gradientId})`;
};

const clearSystem = (systemRoot, systemDefs) => {
  while (systemRoot.firstChild) {
    systemRoot.removeChild(systemRoot.firstChild);
  }
  while (systemDefs.firstChild) {
    systemDefs.removeChild(systemDefs.firstChild);
  }
};

const createOrbitPath = (svgNS, parentGroup, body, cx, cy) => {
  const orbit = document.createElementNS(svgNS, 'path');
  orbit.setAttribute('id', `orbit_${body.name}`);
  orbit.setAttribute('class', 'orbit');

  const rx = body.rx;
  const ry = body.ry;

  const d = [
    `M ${cx + rx} ${cy}`,
    `A ${rx} ${ry} 0 1 0 ${cx - rx} ${cy}`,
    `A ${rx} ${ry} 0 1 0 ${cx + rx} ${cy}`,
  ].join(' ');

  orbit.setAttribute('d', d);
  orbit.setAttribute('fill', 'none');
  orbit.setAttribute('stroke', 'white');
  orbit.setAttribute('stroke-width', '0.1');

  parentGroup.appendChild(orbit);

  const tail = document.createElementNS(svgNS, 'path');
  tail.setAttribute('id', `tail_${body.name}`);
  tail.setAttribute('class', 'tail');
  tail.setAttribute('d', d);
  tail.setAttribute('fill', 'none');
  tail.setAttribute('stroke', 'rgba(255,255,255,0.8)');
  tail.setAttribute('stroke-width', '0.3');
  tail.setAttribute('stroke-linecap', 'round');
  tail.setAttribute('stroke-dasharray', '3 377');
  tail.setAttribute('stroke-dashoffset', '3');

  const animateTail = document.createElementNS(svgNS, 'animate');
  animateTail.setAttribute('attributeName', 'stroke-dashoffset');
  animateTail.setAttribute('from', '3');
  animateTail.setAttribute('to', '380');
  animateTail.setAttribute('dur', `${body.dur}s`);
  animateTail.setAttribute('repeatCount', 'indefinite');

  tail.appendChild(animateTail);
  parentGroup.appendChild(tail);
};

const clearHighlights = () => {
  document.querySelectorAll('.highlight').forEach((el) => {
    el.classList.remove('highlight');
  });
};

const renderPlanetSatellites = (svgNS, systemRoot, systemDefs, animateMotionElements, planetData, detailPanelRef) => {
  clearSystem(systemRoot, systemDefs);
  animateMotionElements.length = 0;

  const cx = 80;
  const cy = 80;
  const minPlanetRadius = 8;

  const planet = document.createElementNS(svgNS, 'circle');
  planet.setAttribute('class', `planet ${planetData.name}`);
  planet.setAttribute('cx', String(cx));
  planet.setAttribute('cy', String(cy));

  const radius = Math.max(planetData.r, minPlanetRadius);
  planet.setAttribute('r', String(radius));

  let planetFill = planetData.color;

  if (typeof planetData.color === 'string') {
    const gradientMatch = parseGradient(planetData.color);
    if (gradientMatch) {
      planetFill = `url(#gradient-${planetData.name})`;
      if (!document.getElementById(`gradient-${planetData.name}`)) {
        createGradient(svgNS, systemDefs, planetData.name, planetData.color);
      }
    }
  }

  planet.setAttribute('fill', planetFill ?? planetData.color);

  systemRoot.appendChild(planet);

  if (!detailPanelRef.panel) {
    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, planetData);
  } else {
    systemRoot.appendChild(detailPanelRef.panel.parentNode);
    updateDetailPanel(detailPanelRef.panel, planetData);
  }

  planetData.bodies.forEach((satellite) => {
    createOrbitPath(svgNS, systemRoot, satellite, cx, cy);

    const satCircle = createSatelliteCircle(
      svgNS,
      systemDefs,
      satellite,
      satellite.r,
      animateMotionElements,
      detailPanelRef.panel,
      planetData
    );

    const animateMotion = createAnimateMotion(svgNS, satellite);
    satCircle.appendChild(animateMotion);
    systemRoot.appendChild(satCircle);
    animateMotionElements.push(animateMotion);
  });

  planet.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, planetData);
    }
  });

  planet.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, planetData);
    }
  });
};

const updateDetailPanel = (detailPanel, body) => {
  if (!detailPanel) return;

  const type = body.type ?? 'unknown';
  const name = body.name ?? 'unknown';
  const subBodies = Array.isArray(body.bodies) ? body.bodies : [];

  clearHighlights();
  const mainBodyEl = document.querySelector(`.${type}.${name}`);
  const mainOrbitEl = document.getElementById(`orbit_${name}`);
  if (mainBodyEl) mainBodyEl.classList.add('highlight');
  if (mainOrbitEl) mainOrbitEl.classList.add('highlight');

  const subList =
    subBodies.length === 0
      ? '<li data-type="none">None</li>'
      : subBodies
          .map(
            (b) =>
              `<li data-type="${b.type ?? 'body'}" data-name="${b.name ?? 'unknown'}">${
                b.type ?? 'body'
              }: ${b.name ?? 'unknown'}</li>`
          )
          .join('');

  const html = `
    <div xmlns="http://www.w3.org/1999/xhtml" style="font-size: 4px; line-height: 1.4; color: white;">
      <div><strong>Type:</strong> ${type}</div>
      <div><strong>Name:</strong> ${name}</div>
      <div><strong>Sub-bodies:</strong></div>
      <ul style="margin: 0; padding-left: 6px;">
        ${subList}
      </ul>
    </div>
  `;

  while (detailPanel.firstChild) {
    detailPanel.removeChild(detailPanel.firstChild);
  }

  const foreignDoc = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');
  foreignDoc.innerHTML = html;

  const listRoot = foreignDoc.querySelector('ul');
  if (listRoot) {
    listRoot.addEventListener('mouseover', (event) => {
      const target = event.target;
      if (!(target instanceof HTMLElement)) return;
      const itemType = target.getAttribute('data-type');
      const itemName = target.getAttribute('data-name');
      if (!itemType || !itemName || itemType === 'none') return;

      clearHighlights();

      const bodyEl = document.querySelector(`.${itemType}.${itemName}`);
      const orbitEl = document.getElementById(`orbit_${itemName}`);

      if (bodyEl) bodyEl.classList.add('highlight');
      if (orbitEl) orbitEl.classList.add('highlight');
    });

    listRoot.addEventListener('mouseout', (event) => {
      const related = event.relatedTarget;
      if (related instanceof HTMLElement && listRoot.contains(related)) {
        return;
      }

      clearHighlights();

      const mainBodyEl = document.querySelector(`.${type}.${name}`);
      const mainOrbitEl = document.getElementById(`orbit_${name}`);
      if (mainBodyEl) mainBodyEl.classList.add('highlight');
      if (mainOrbitEl) mainOrbitEl.classList.add('highlight');
    });

    listRoot.addEventListener('click', (event) => {
      const target = event.target;
      if (!(target instanceof HTMLElement)) return;
      const itemType = target.getAttribute('data-type');
      const itemName = target.getAttribute('data-name');
      if (!itemType || !itemName || itemType === 'none') return;
      if (itemType !== 'planet') return;

      const planetData = data.bodies.find((b) => b.name === itemName && b.type === 'planet');
      if (!planetData) return;

      const systemRoot = document.getElementById('systemRoot');
      const systemDefs = document.getElementById('systemDefs');
      if (!systemRoot || !systemDefs) return;

      const svgNS = 'http://www.w3.org/2000/svg';
      const animateMotionElements = [];
      const detailPanelRef = { panel: detailPanel };

      renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, planetData, detailPanelRef);
    });
  }

  Array.from(foreignDoc.childNodes).forEach((child) => {
    detailPanel.appendChild(child);
  });
};

const createDetailPanel = (svgNS, systemRoot, body) => {
  const foreignObject = document.createElementNS(svgNS, 'foreignObject');
  foreignObject.setAttribute('id', 'detailPanel');
  foreignObject.setAttribute('x', '5');
  foreignObject.setAttribute('y', '5');
  foreignObject.setAttribute('width', '60');
  foreignObject.setAttribute('height', '40');

  const wrapper = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');
  wrapper.style.width = '100%';
  wrapper.style.height = '100%';
  wrapper.style.boxSizing = 'border-box';
  wrapper.style.padding = '2px';
  wrapper.style.background = 'rgba(0, 0, 0, 0.6)';
  wrapper.style.borderRadius = '2px';
  wrapper.style.color = 'white';
  wrapper.style.fontFamily = 'system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif';
  wrapper.style.fontSize = '4px';
  wrapper.style.overflow = 'hidden';

  foreignObject.appendChild(wrapper);
  systemRoot.appendChild(foreignObject);

  updateDetailPanel(wrapper, body);

  return wrapper;
};

const createConfigPanel = (svgNS, systemRoot) => {
  const foreignObject = document.createElementNS(svgNS, 'foreignObject');
  foreignObject.setAttribute('id', 'configPanel');
  foreignObject.setAttribute('x', '95');
  foreignObject.setAttribute('y', '5');
  foreignObject.setAttribute('width', '60');
  foreignObject.setAttribute('height', '20');

  const wrapper = document.createElementNS('http://www.w3.org/1999/xhtml', 'div');
  wrapper.style.width = '100%';
  wrapper.style.height = '100%';
  wrapper.style.boxSizing = 'border-box';
  wrapper.style.padding = '2px';
  wrapper.style.background = 'rgba(0, 0, 0, 0.6)';
  wrapper.style.borderRadius = '2px';
  wrapper.style.color = 'white';
  wrapper.style.fontFamily = 'system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif';
  wrapper.style.fontSize = '4px';
  wrapper.style.overflow = 'hidden';
  wrapper.innerHTML = `
    <div style="display: flex; flex-direction: column; gap: 2px;">
      <div style="font-weight: bold;">Config</div>
      <label style="display: flex; align-items: center; gap: 2px; cursor: pointer;">
        <input id="tailEnabled" type="checkbox" checked style="width: 6px; height: 6px;" />
        <span>Tail</span>
      </label>
    </div>
  `;

  foreignObject.appendChild(wrapper);
  systemRoot.appendChild(foreignObject);

  const checkbox = wrapper.querySelector('#tailEnabled');
  if (checkbox) {
    checkbox.addEventListener('change', (event) => {
      const target = event.target;
      if (!(target instanceof HTMLInputElement)) return;
      const enabled = target.checked;
      document.querySelectorAll('.tail').forEach((tail) => {
        if (tail instanceof SVGElement) {
          tail.style.display = enabled ? '' : 'none';
        }
      });
    });

    // Initialize visibility based on default checked state so tests that uncheck then check work correctly
    const enabled = checkbox.checked;
    document.querySelectorAll('.tail').forEach((tail) => {
      if (tail instanceof SVGElement) {
        tail.style.display = enabled ? '' : 'none';
      }
    });
  }
};

const createBodyCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, onClick, detailPanel, centralBody) => {
  const planet = document.createElementNS(svgNS, 'circle');
  planet.setAttribute('class', `${body.type} ${body.name}`);

  const radius = Math.max(body.r, minRadius);
  planet.setAttribute('r', String(radius));

  let planetFill = body.color;

  if (typeof body.color === 'string') {
    const gradientMatch = parseGradient(body.color);
    if (gradientMatch) {
      planetFill = `url(#gradient-${body.name})`;
      if (!document.getElementById(`gradient-${body.name}`)) {
        createGradient(svgNS, systemDefs, body.name, body.color);
      }
    }
  }

  planet.setAttribute('fill', planetFill ?? body.color);

  if (onClick) {
    planet.style.cursor = 'pointer';
    planet.addEventListener('click', (event) => {
      event.stopPropagation();
      onClick(body);
    });
  }

  planet.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanel) {
      updateDetailPanel(detailPanel, body);
    }
  });

  planet.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanel && centralBody) {
      updateDetailPanel(detailPanel, centralBody);
    }
  });

  return planet;
};

const createSatelliteCircle = (svgNS, systemDefs, body, minRadius, animateMotionElements, detailPanel, centralBody) => {
  const satellite = document.createElementNS(svgNS, 'circle');
  satellite.setAttribute('class', `${body.type} ${body.name}`);

  const radius = Math.max(body.r, minRadius);
  satellite.setAttribute('r', String(radius));

  let satelliteFill = body.color;

  if (typeof body.color === 'string') {
    const gradientMatch = parseGradient(body.color);
    if (gradientMatch) {
      satelliteFill = `url(#gradient-${body.name})`;
      if (!document.getElementById(`gradient-${body.name}`)) {
        createGradient(svgNS, systemDefs, body.name, body.color);
      }
    }
  }

  satellite.setAttribute('fill', satelliteFill ?? body.color);

  satellite.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanel) {
      updateDetailPanel(detailPanel, body);
    }
  });

  satellite.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanel && centralBody) {
      updateDetailPanel(detailPanel, centralBody);
    }
  });

  return satellite;
};

const createAnimateMotion = (svgNS, body) => {
  const animateMotion = document.createElementNS(svgNS, 'animateMotion');
  animateMotion.setAttribute('dur', `${body.dur}s`);
  animateMotion.setAttribute('repeatCount', 'indefinite');

  const mpath = document.createElementNS(svgNS, 'mpath');
  mpath.setAttributeNS('http://www.w3.org/1999/xlink', 'xlink:href', `#orbit_${body.name}`);
  animateMotion.appendChild(mpath);

  return animateMotion;
};

const renderStarPlanets = (svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef) => {
  clearSystem(systemRoot, systemDefs);

  const star = document.createElementNS(svgNS, 'circle');
  star.setAttribute('class', `star ${data.name}`);
  star.setAttribute('cx', '80');
  star.setAttribute('cy', '80');
  star.setAttribute('r', String(data.r));

  let starFill = data.color;

  if (typeof data.color === 'string') {
    const gradientMatch = parseGradient(data.color);
    if (gradientMatch) {
      starFill = `url(#gradient-${data.name})`;
      if (!document.getElementById(`gradient-${data.name}`)) {
        createGradient(svgNS, systemDefs, data.name, data.color);
      }
    }
  }

  star.setAttribute('fill', starFill ?? data.color);

  systemRoot.appendChild(star);

  if (!detailPanelRef.panel) {
    detailPanelRef.panel = createDetailPanel(svgNS, systemRoot, data);
  } else {
    systemRoot.appendChild(detailPanelRef.panel.parentNode);
    updateDetailPanel(detailPanelRef.panel, data);
  }

  data.bodies.forEach((body) => {
    createOrbitPath(svgNS, systemRoot, body, 80, 80);

    const planet = createBodyCircle(
      svgNS,
      systemDefs,
      body,
      body.r,
      animateMotionElements,
      (clickedBody) => {
        renderPlanetSatellites(svgNS, systemRoot, systemDefs, animateMotionElements, clickedBody, detailPanelRef);
      },
      detailPanelRef.panel,
      data
    );

    const animateMotion = createAnimateMotion(svgNS, body);
    planet.appendChild(animateMotion);
    systemRoot.appendChild(planet);
    animateMotionElements.push(animateMotion);

    if (body.ring) {
      const ringUse = document.createElementNS(svgNS, 'use');
      ringUse.setAttribute('href', '#ring');
      ringUse.setAttribute('id', `ring_${body.name}`);
      ringUse.setAttribute('class', `ring ring_${body.name}`);
      ringUse.setAttribute('x', '80');
      ringUse.setAttribute('y', '80');
      const scale = body.r * 2.5;
      ringUse.setAttribute('transform', `translate(80 80) scale(${scale}) translate(-80 -80)`);
      systemRoot.appendChild(ringUse);
    }
  });

  star.addEventListener('mouseenter', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.pauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, data);
    }
  });

  star.addEventListener('mouseleave', () => {
    animateMotionElements.forEach((am) => {
      am.ownerSVGElement?.unpauseAnimations();
    });
    if (detailPanelRef.panel) {
      updateDetailPanel(detailPanelRef.panel, data);
    }
  });
};

document.addEventListener('DOMContentLoaded', () => {
  const systemRoot = document.getElementById('systemRoot');
  const systemDefs = document.getElementById('systemDefs');
  if (!systemRoot || !systemDefs) return;

  const svgNS = 'http://www.w3.org/2000/svg';

  const animateMotionElements = [];
  const detailPanelRef = { panel: null };

  const handleKeyDown = (event) => {
    if (event.key === 'Escape') {
      renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);
      const checkbox = document.getElementById('tailEnabled');
      if (checkbox instanceof HTMLInputElement) {
        const enabled = checkbox.checked;
        document.querySelectorAll('.tail').forEach((tail) => {
          if (tail instanceof SVGElement) {
            tail.style.display = enabled ? '' : 'none';
          }
        });
      }
    }
  };

  document.addEventListener('keydown', handleKeyDown);

  renderStarPlanets(svgNS, systemRoot, systemDefs, animateMotionElements, detailPanelRef);
  createConfigPanel(svgNS, systemRoot);
});
```
```index.scss
@use './common/config';
@use './common/System';
```
