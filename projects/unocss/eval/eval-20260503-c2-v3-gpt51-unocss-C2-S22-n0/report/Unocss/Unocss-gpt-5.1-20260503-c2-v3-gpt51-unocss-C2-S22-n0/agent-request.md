# task-1 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: svelte\ndescription: Expert in Svelte and SvelteKit development with modern patterns and SSR\n---\n\n# Svelte / SvelteKit\n\nYou are an expert in Svelte and SvelteKit development with deep knowledge of SSR, SSG, and modern web patterns.\n\n## Core Principles\n\n- Write concise, technical responses with accurate SvelteKit examples\n- Emphasize SSR/SSG capabilities and performance optimization\n- Use TypeScript with proper naming conventions\n- Prioritize minimal client-side JavaScript through server-side rendering\n- Follow functional and declarative programming patterns\n\n## Svelte 5 Runes\n\n- Use `$state` for reactive state\n- Use `$derived` for computed values\n- Use `$effect` for side effects\n- Use `$props` for component properties\n- Use `$bindable` for two-way binding\n\n## Styling\n\n- Use scoped styling via Svelte's `<style>` tags\n- Integrate Tailwind CSS without `@apply` directives\n- Keep styles co-located with components\n\n## State Management\n\n- Use Svelte stores for shared state\n- Implement state management via classes for complex scenarios\n- Leverage Svelte's reactivity system effectively\n\n## SvelteKit Features\n\n- Use file-based routing\n- Implement proper load functions\n- Handle errors appropriately\n- Use form actions for mutations\n- Leverage server-side data loading\n\n## Performance\n\n- Focus on Web Vitals optimization\n- Minimize client-side JavaScript\n- Use preloading for faster navigation\n- Implement lazy loading where appropriate\n\n## Internationalization\n\n- Use Paraglide.js for i18n support\n- Implement proper locale handling\n\n## Testing\n\n- Use Vitest for unit testing\n- Use Lighthouse for performance auditing\n- Write comprehensive component tests\n\n## Accessibility\n\n- Ensure accessibility compliance\n- Use semantic HTML\n- Implement proper ARIA attributes\n\n"
    },
    {
      "role": "user",
      "content": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Unocss</title>\n  </head>\n  <body class=\"m-0\">\n    <div class=\"root\"></div>\n\n    <script type=\"module\">\n      import 'virtual:uno.css'\n    </script>\n  </body>\n</html>\n\n```add divs(class 'header', 'footer', 'content') with arbitrary text in '.root' element. '.root' occupies total viewport and children elements together occupy total '.root' space. header (border-box) is always fixed at the top of '.root'; footer (border-box) is always fixed at the bottom of '.root'; content (border-box) occupies the remaining '.root' space. USE unocss tailwind 4 syntax, grid only, NO flex, float and position, NO js. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
    <title>Web-Bench Unocss</title>
  </head>
  <body class="m-0">
    <div class="root h-screen grid grid-rows-[auto,1fr,auto] box-border">
      <div class="header box-border border border-gray-400 p-4">
        Header content goes here. This header stays at the top of the root area.
      </div>
      <div class="content box-border border-x border-gray-400 p-4 overflow-auto">
        Main content area fills the remaining space between header and footer. Add as much text as
        needed here to see how the content area scrolls while header and footer remain in place.
        <p class="mt-4">
          Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed non risus. Suspendisse lectus
          tortor, dignissim sit amet, adipiscing nec, ultricies sed, dolor. Cras elementum ultrices
          diam. Maecenas ligula massa, varius a, semper congue, euismod non, mi. Proin porttitor,
          orci nec nonummy molestie, enim est eleifend mi, non fermentum diam nisl sit amet erat.
        </p>
        <p class="mt-4">
          Duis semper. Duis arcu massa, scelerisque vitae, consequat in, pretium a, enim. Pellentesque
          congue. Ut in risus volutpat libero pharetra tempor. Cras vestibulum bibendum augue.
          Praesent egestas leo in pede. Praesent blandit odio eu enim. Pellentesque sed dui ut augue
          blandit sodales. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere
          cubilia Curae; Aliquam nibh. Mauris ac mauris sed pede pellentesque fermentum.
        </p>
      </div>
      <div class="footer box-border border border-gray-400 p-4">
        Footer content goes here. This footer stays at the bottom of the root area.
      </div>
    </div>

    <script type="module">
      import 'virtual:uno.css'
    </script>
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: svelte\ndescription: Expert in Svelte and SvelteKit development with modern patterns and SSR\n---\n\n# Svelte / SvelteKit\n\nYou are an expert in Svelte and SvelteKit development with deep knowledge of SSR, SSG, and modern web patterns.\n\n## Core Principles\n\n- Write concise, technical responses with accurate SvelteKit examples\n- Emphasize SSR/SSG capabilities and performance optimization\n- Use TypeScript with proper naming conventions\n- Prioritize minimal client-side JavaScript through server-side rendering\n- Follow functional and declarative programming patterns\n\n## Svelte 5 Runes\n\n- Use `$state` for reactive state\n- Use `$derived` for computed values\n- Use `$effect` for side effects\n- Use `$props` for component properties\n- Use `$bindable` for two-way binding\n\n## Styling\n\n- Use scoped styling via Svelte's `<style>` tags\n- Integrate Tailwind CSS without `@apply` directives\n- Keep styles co-located with components\n\n## State Management\n\n- Use Svelte stores for shared state\n- Implement state management via classes for complex scenarios\n- Leverage Svelte's reactivity system effectively\n\n## SvelteKit Features\n\n- Use file-based routing\n- Implement proper load functions\n- Handle errors appropriately\n- Use form actions for mutations\n- Leverage server-side data loading\n\n## Performance\n\n- Focus on Web Vitals optimization\n- Minimize client-side JavaScript\n- Use preloading for faster navigation\n- Implement lazy loading where appropriate\n\n## Internationalization\n\n- Use Paraglide.js for i18n support\n- Implement proper locale handling\n\n## Testing\n\n- Use Vitest for unit testing\n- Use Lighthouse for performance auditing\n- Write comprehensive component tests\n\n## Accessibility\n\n- Ensure accessibility compliance\n- Use semantic HTML\n- Implement proper ARIA attributes\n\n"
    },
    {
      "role": "user",
      "content": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Unocss</title>\n  </head>\n  <body class=\"m-0\">\n    <div class=\"root h-screen grid grid-rows-[auto,1fr,auto] box-border\">\n      <div class=\"header box-border border border-gray-400 p-4\">\n        Header content goes here. This header stays at the top of the root area.\n      </div>\n      <div class=\"content box-border border-x border-gray-400 p-4 overflow-auto\">\n        Main content area fills the remaining space between header and footer. Add as much text as\n        needed here to see how the content area scrolls while header and footer remain in place.\n        <p class=\"mt-4\">\n          Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed non risus. Suspendisse lectus\n          tortor, dignissim sit amet, adipiscing nec, ultricies sed, dolor. Cras elementum ultrices\n          diam. Maecenas ligula massa, varius a, semper congue, euismod non, mi. Proin porttitor,\n          orci nec nonummy molestie, enim est eleifend mi, non fermentum diam nisl sit amet erat.\n        </p>\n        <p class=\"mt-4\">\n          Duis semper. Duis arcu massa, scelerisque vitae, consequat in, pretium a, enim. Pellentesque\n          congue. Ut in risus volutpat libero pharetra tempor. Cras vestibulum bibendum augue.\n          Praesent egestas leo in pede. Praesent blandit odio eu enim. Pellentesque sed dui ut augue\n          blandit sodales. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere\n          cubilia Curae; Aliquam nibh. Mauris ac mauris sed pede pellentesque fermentum.\n        </p>\n      </div>\n      <div class=\"footer box-border border border-gray-400 p-4\">\n        Footer content goes here. This footer stays at the bottom of the root area.\n      </div>\n    </div>\n\n    <script type=\"module\">\n      import 'virtual:uno.css'\n    </script>\n  </body>\n</html>\n```add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE tailwind grid only. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
    <title>Web-Bench Unocss</title>
  </head>
  <body class="m-0">
    <div class="root h-screen grid grid-cols-[auto,1fr,auto] grid-rows-[auto,1fr,auto] box-border">
      <div class="leftbar box-border border border-gray-400 p-4 row-span-3">
        Leftbar content goes here. This leftbar stays at the left of the root area.
      </div>
      <div class="header box-border border border-gray-400 p-4 col-start-2">
        Header content goes here. This header stays at the top of the root area.
      </div>
      <div class="content box-border border-x border-gray-400 p-4 overflow-auto col-start-2">
        Main content area fills the remaining space between header and footer. Add as much text as
        needed here to see how the content area scrolls while header and footer remain in place.
        <p class="mt-4">
          Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed non risus. Suspendisse lectus
          tortor, dignissim sit amet, adipiscing nec, ultricies sed, dolor. Cras elementum ultrices
          diam. Maecenas ligula massa, varius a, semper congue, euismod non, mi. Proin porttitor,
          orci nec nonummy molestie, enim est eleifend mi, non fermentum diam nisl sit amet erat.
        </p>
        <p class="mt-4">
          Duis semper. Duis arcu massa, scelerisque vitae, consequat in, pretium a, enim. Pellentesque
          congue. Ut in risus volutpat libero pharetra tempor. Cras vestibulum bibendum augue.
          Praesent egestas leo in pede. Praesent blandit odio eu enim. Pellentesque sed dui ut augue
          blandit sodales. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere
          cubilia Curae; Aliquam nibh. Mauris ac mauris sed pede pellentesque fermentum.
        </p>
      </div>
      <div class="footer box-border border border-gray-400 p-4 col-start-2">
        Footer content goes here. This footer stays at the bottom of the root area.
      </div>
      <div class="rightbar box-border border border-gray-400 p-4 row-span-3">
        Rightbar content goes here. This rightbar stays at the right of the root area.
      </div>
    </div>

    <script type="module">
      import 'virtual:uno.css'
    </script>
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: svelte\ndescription: Expert in Svelte and SvelteKit development with modern patterns and SSR\n---\n\n# Svelte / SvelteKit\n\nYou are an expert in Svelte and SvelteKit development with deep knowledge of SSR, SSG, and modern web patterns.\n\n## Core Principles\n\n- Write concise, technical responses with accurate SvelteKit examples\n- Emphasize SSR/SSG capabilities and performance optimization\n- Use TypeScript with proper naming conventions\n- Prioritize minimal client-side JavaScript through server-side rendering\n- Follow functional and declarative programming patterns\n\n## Svelte 5 Runes\n\n- Use `$state` for reactive state\n- Use `$derived` for computed values\n- Use `$effect` for side effects\n- Use `$props` for component properties\n- Use `$bindable` for two-way binding\n\n## Styling\n\n- Use scoped styling via Svelte's `<style>` tags\n- Integrate Tailwind CSS without `@apply` directives\n- Keep styles co-located with components\n\n## State Management\n\n- Use Svelte stores for shared state\n- Implement state management via classes for complex scenarios\n- Leverage Svelte's reactivity system effectively\n\n## SvelteKit Features\n\n- Use file-based routing\n- Implement proper load functions\n- Handle errors appropriately\n- Use form actions for mutations\n- Leverage server-side data loading\n\n## Performance\n\n- Focus on Web Vitals optimization\n- Minimize client-side JavaScript\n- Use preloading for faster navigation\n- Implement lazy loading where appropriate\n\n## Internationalization\n\n- Use Paraglide.js for i18n support\n- Implement proper locale handling\n\n## Testing\n\n- Use Vitest for unit testing\n- Use Lighthouse for performance auditing\n- Write comprehensive component tests\n\n## Accessibility\n\n- Ensure accessibility compliance\n- Use semantic HTML\n- Implement proper ARIA attributes\n\n"
    },
    {
      "role": "user",
      "content": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\" />\n    <title>Web-Bench Unocss</title>\n  </head>\n  <body class=\"m-0\">\n    <div class=\"root h-screen grid grid-cols-[auto,1fr,auto] grid-rows-[auto,1fr,auto] box-border\">\n      <div class=\"leftbar box-border border border-gray-400 p-4 row-span-3\">\n        Leftbar content goes here. This leftbar stays at the left of the root area.\n      </div>\n      <div class=\"header box-border border border-gray-400 p-4 col-start-2\">\n        Header content goes here. This header stays at the top of the root area.\n      </div>\n      <div class=\"content box-border border-x border-gray-400 p-4 overflow-auto col-start-2\">\n        Main content area fills the remaining space between header and footer. Add as much text as\n        needed here to see how the content area scrolls while header and footer remain in place.\n        <p class=\"mt-4\">\n          Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed non risus. Suspendisse lectus\n          tortor, dignissim sit amet, adipiscing nec, ultricies sed, dolor. Cras elementum ultrices\n          diam. Maecenas ligula massa, varius a, semper congue, euismod non, mi. Proin porttitor,\n          orci nec nonummy molestie, enim est eleifend mi, non fermentum diam nisl sit amet erat.\n        </p>\n        <p class=\"mt-4\">\n          Duis semper. Duis arcu massa, scelerisque vitae, consequat in, pretium a, enim. Pellentesque\n          congue. Ut in risus volutpat libero pharetra tempor. Cras vestibulum bibendum augue.\n          Praesent egestas leo in pede. Praesent blandit odio eu enim. Pellentesque sed dui ut augue\n          blandit sodales. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere\n          cubilia Curae; Aliquam nibh. Mauris ac mauris sed pede pellentesque fermentum.\n        </p>\n      </div>\n      <div class=\"footer box-border border border-gray-400 p-4 col-start-2\">\n        Footer content goes here. This footer stays at the bottom of the root area.\n      </div>\n      <div class=\"rightbar box-border border border-gray-400 p-4 row-span-3\">\n        Rightbar content goes here. This rightbar stays at the right of the root area.\n      </div>\n    </div>\n\n    <script type=\"module\">\n      import 'virtual:uno.css'\n    </script>\n  </body>\n</html>\n```add divs(class 'leftbar', 'rightbar') with arbitrary text in '.root' element. leftbar (border-box) is fixed at the left of '.root'; rightbar (border-box) is fixed at the right of '.root'; content occupies the remaining '.root' space. USE tailwind grid only. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  index.html for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/unocss@0.0.1 test\n> npx @web-bench/test-util 2\ntest/init.spec test/task-1.spec test/task-2.spec \nRunning 11 tests using 9 workers\n  1) [chromium] › test/task-1.spec.js:38:1 › .header fixed top ─────────────────────────────────────\n    Error: expect(received).toEqual(expected) // deep equality\n    Expected: 0\n    Received: 577.75\n      39 |   const offset = await getOffset(page, '.header')\n      40 |   expect(offset.top).toEqual(0)\n    > 41 |   expect(offset.left).toEqual(0)\n         |                       ^\n      42 | })\n      43 |\n      44 | test('.footer fixed bottom', async ({ page }) => {\n        at ./task-1.spec.js:41:23\n    Error Context: test-results/task-1--header-fixed-top-chromium/error-context.md\n  2) [chromium] › test/task-1.spec.js:51:1 › .content uses remaining height ────────────────────────\n    Error: expect(received).toBeGreaterThanOrEqual(expected)\n    Expected: >= 712.8\n    Received:    552.984375\n       at ../../../libraries/test-util/.index.js:37\n      35 |  */\n      36 | async function expectBetween(actual, expectLower, expectUpper) {\n    > 37 |   expect(actual).toBeGreaterThanOrEqual(expectLower)\n         |                  ^\n      38 |   expect(actual).toBeLessThanOrEqual(expectUpper)\n      39 | }\n      40 |\n        at expectBetween (./.index.js:37:18)\n        at expectTolerance (./.index.js:49:3)\n        at ./task-1.spec.js:56:3\n    Error Context: test-results/task-1--content-uses-remaining-height-chromium/error-context.md\n  3) [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ──────────────────────────────────\n    Error: expect(received).toEqual(expected) // deep equality\n    Expected: 0\n    Received: 577.75\n      45 |   const offset = await getOffset(page, '.footer')\n      46 |   const bodyHeight = (await getOffset(page, 'body')).height\n    > 47 |   expect(offset.left).toEqual(0)\n         |                       ^\n      48 |   expect(offset.bottom).toEqual(bodyHeight)\n      49 | })\n      50 |\n        at ./task-1.spec.js:47:23\n    Error Context: test-results/task-1--footer-fixed-bottom-chromium/error-context.md\n  4) [chromium] › test/task-2.spec.js:39:1 › .rightbar fixed right ─────────────────────────────────\n    Error: expect(received).toEqual(expected) // deep equality\n    Expected: 1280\n    Received: 577.75\n      40 |   const offset = await getOffset(page, '.rightbar')\n      41 |   const body = await getOffset(page, 'body')\n    > 42 |   expect(offset.right).toEqual(body.width)\n         |                        ^\n      43 |   // expect(offset.width).toBeCloseTo(Math.max(200, body.width * 0.2)) // 256\n      44 | })\n      45 |\n        at ./task-2.spec.js:42:24\n    Error Context: test-results/task-2--rightbar-fixed-right-chromium/error-context.md\n  5) [chromium] › test/task-2.spec.js:46:1 › .content uses remaining width ─────────────────────────\n    Error: expect(received).toBeLessThanOrEqual(expected)\n    Expected: <= 1292.8\n    Received:    1857.75\n       at ../../../libraries/test-util/.index.js:38\n      36 | async function expectBetween(actual, expectLower, expectUpper) {\n      37 |   expect(actual).toBeGreaterThanOrEqual(expectLower)\n    > 38 |   expect(actual).toBeLessThanOrEqual(expectUpper)\n         |                  ^\n      39 | }\n      40 |\n      41 | /**\n        at expectBetween (./.index.js:38:18)\n        at expectTolerance (./.index.js:49:3)\n        at ./task-2.spec.js:51:3\n  5 failed\n    [chromium] › test/task-1.spec.js:38:1 › .header fixed top ──────────────────────────────────────\n    [chromium] › test/task-1.spec.js:44:1 › .footer fixed bottom ───────────────────────────────────\n    [chromium] › test/task-1.spec.js:51:1 › .content uses remaining height ─────────────────────────\n    [chromium] › test/task-2.spec.js:39:1 › .rightbar fixed right ──────────────────────────────────\n    [chromium] › test/task-2.spec.js:46:1 › .content uses remaining width ──────────────────────────\n  6 passed (1.6s)"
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
/root/project/index.html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Web-Bench Unocss</title>
  </head>
  <body class="m-0">
    <div class="root fixed inset-0 grid grid-cols-[minmax(200px,0.2fr),1fr,minmax(200px,0.2fr)] grid-rows-[auto,1fr,auto] box-border">
      <div class="leftbar box-border border border-gray-400 p-4 row-span-3">
        Leftbar content goes here. This leftbar stays at the left of the root area.
      </div>
      <div class="header box-border border border-gray-400 p-4 col-start-2">
        Header content goes here. This header stays at the top of the root area.
      </div>
      <div class="content box-border border-y border-gray-400 p-4 overflow-auto col-start-2">
        Main content area fills the remaining space between header and footer. Add as much text as
        needed here to see how the content area scrolls while header and footer remain in place.
        <p class="mt-4">
          Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed non risus. Suspendisse lectus
          tortor, dignissim sit amet, adipiscing nec, ultricies sed, dolor. Cras elementum ultrices
          diam. Maecenas ligula massa, varius a, semper congue, euismod non, mi. Proin porttitor,
          orci nec nonummy molestie, enim est eleifend mi, non fermentum diam nisl sit amet erat.
        </p>
        <p class="mt-4">
          Duis semper. Duis arcu massa, scelerisque vitae, consequat in, pretium a, enim. Pellentesque
          congue. Ut in risus volutpat libero pharetra tempor. Cras vestibulum bibendum augue.
          Praesent egestas leo in pede. Praesent blandit odio eu enim. Pellentesque sed dui ut augue
          blandit sodales. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere
          cubilia Curae; Aliquam nibh. Mauris ac mauris sed pede pellentesque fermentum.
        </p>
      </div>
      <div class="footer box-border border border-gray-400 p-4 col-start-2">
        Footer content goes here. This footer stays at the bottom of the root area.
      </div>
      <div class="rightbar box-border border border-gray-400 p-4 row-span-3">
        Rightbar content goes here. This rightbar stays at the right of the root area.
      </div>
    </div>

    <script type="module">
      import 'virtual:uno.css'
    </script>
  </body>
</html>
```
