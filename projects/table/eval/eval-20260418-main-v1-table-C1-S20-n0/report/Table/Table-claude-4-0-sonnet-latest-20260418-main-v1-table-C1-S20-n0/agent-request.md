# init 1st Attempt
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
          "text": "Generate a page with HTML/CSS/JS (ES module) files. 'index.js' and 'index.css' are used by 'index.html'. The '.table' table element contains thead, and tbody elements. thead contains 1 row and 3 columns (th). tbody contains 2 rows and 3 columns (td). All cells (th and td) are border-box and contain content like 'cell x y'.\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: index.css,index.html,index.js \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: accessibility\ndescription: Audit and improve web accessibility following WCAG 2.2 guidelines. Use when asked to \"improve accessibility\", \"a11y audit\", \"WCAG compliance\", \"screen reader support\", \"keyboard navigation\", or \"make accessible\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.1\"\n---\n\n# Accessibility (a11y)\n\nComprehensive accessibility guidelines based on WCAG 2.2 and Lighthouse accessibility audits. Goal: make content usable by everyone, including people with disabilities.\n\n## WCAG Principles: POUR\n\n| Principle | Description |\n|-----------|-------------|\n| **P**erceivable | Content can be perceived through different senses |\n| **O**perable | Interface can be operated by all users |\n| **U**nderstandable | Content and interface are understandable |\n| **R**obust | Content works with assistive technologies |\n\n## Conformance levels\n\n| Level | Requirement | Target |\n|-------|-------------|--------|\n| **A** | Minimum accessibility | Must pass |\n| **AA** | Standard compliance | Should pass (legal requirement in many jurisdictions) |\n| **AAA** | Enhanced accessibility | Nice to have |\n\n---\n\n## Perceivable\n\n### Text alternatives (1.1)\n\n**Images require alt text:**\n```html\n<!-- ❌ Missing alt -->\n<img src=\"chart.png\">\n\n<!-- ✅ Descriptive alt -->\n<img src=\"chart.png\" alt=\"Bar chart showing 40% increase in Q3 sales\">\n\n<!-- ✅ Decorative image (empty alt) -->\n<img src=\"decorative-border.png\" alt=\"\" role=\"presentation\">\n\n<!-- ✅ Complex image with longer description -->\n<figure>\n  <img src=\"infographic.png\" alt=\"2024 market trends infographic\" \n       aria-describedby=\"infographic-desc\">\n  <figcaption id=\"infographic-desc\">\n    <!-- Detailed description -->\n  </figcaption>\n</figure>\n```\n\n**Icon buttons need accessible names:**\n```html\n<!-- ❌ No accessible name -->\n<button><svg><!-- menu icon --></svg></button>\n\n<!-- ✅ Using aria-label -->\n<button aria-label=\"Open menu\">\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n</button>\n\n<!-- ✅ Using visually hidden text -->\n<button>\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n  <span class=\"visually-hidden\">Open menu</span>\n</button>\n```\n\n**Visually hidden class:**\n```css\n.visually-hidden {\n  position: absolute;\n  width: 1px;\n  height: 1px;\n  padding: 0;\n  margin: -1px;\n  overflow: hidden;\n  clip: rect(0, 0, 0, 0);\n  white-space: nowrap;\n  border: 0;\n}\n```\n\n### Color contrast (1.4.3, 1.4.6)\n\n| Text Size | AA minimum | AAA enhanced |\n|-----------|------------|--------------|\n| Normal text (< 18px / < 14px bold) | 4.5:1 | 7:1 |\n| Large text (≥ 18px / ≥ 14px bold) | 3:1 | 4.5:1 |\n| UI components & graphics | 3:1 | 3:1 |\n\n```css\n/* ❌ Low contrast (2.5:1) */\n.low-contrast {\n  color: #999;\n  background: #fff;\n}\n\n/* ✅ Sufficient contrast (7:1) */\n.high-contrast {\n  color: #333;\n  background: #fff;\n}\n\n/* ✅ Focus states need contrast too */\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n```\n\n**Don't rely on color alone:**\n```html\n<!-- ❌ Only color indicates error -->\n<input class=\"error-border\">\n<style>.error-border { border-color: red; }</style>\n\n<!-- ✅ Color + icon + text -->\n<div class=\"field-error\">\n  <input aria-invalid=\"true\" aria-describedby=\"email-error\">\n  <span id=\"email-error\" class=\"error-message\">\n    <svg aria-hidden=\"true\"><!-- error icon --></svg>\n    Please enter a valid email address\n  </span>\n</div>\n```\n\n### Media alternatives (1.2)\n\n```html\n<!-- Video with captions -->\n<video controls>\n  <source src=\"video.mp4\" type=\"video/mp4\">\n  <track kind=\"captions\" src=\"captions.vtt\" srclang=\"en\" label=\"English\" default>\n  <track kind=\"descriptions\" src=\"descriptions.vtt\" srclang=\"en\" label=\"Descriptions\">\n</video>\n\n<!-- Audio with transcript -->\n<audio controls>\n  <source src=\"podcast.mp3\" type=\"audio/mp3\">\n</audio>\n<details>\n  <summary>Transcript</summary>\n  <p>Full transcript text...</p>\n</details>\n```\n\n---\n\n## Operable\n\n### Keyboard accessible (2.1)\n\n**All functionality must be keyboard accessible:**\n```javascript\n// ❌ Only handles click\nelement.addEventListener('click', handleAction);\n\n// ✅ Handles both click and keyboard\nelement.addEventListener('click', handleAction);\nelement.addEventListener('keydown', (e) => {\n  if (e.key === 'Enter' || e.key === ' ') {\n    e.preventDefault();\n    handleAction();\n  }\n});\n```\n\n**No keyboard traps.** Users must be able to Tab into and out of every component. Use the [modal focus trap pattern](references/A11Y-PATTERNS.md#modal-focus-trap) for dialogs—the native `<dialog>` element handles this automatically.\n\n### Focus visible (2.4.7)\n\n```css\n/* ❌ Never remove focus outlines */\n*:focus { outline: none; }\n\n/* ✅ Use :focus-visible for keyboard-only focus */\n:focus {\n  outline: none;\n}\n\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n\n/* ✅ Or custom focus styles */\nbutton:focus-visible {\n  box-shadow: 0 0 0 3px rgba(0, 95, 204, 0.5);\n}\n```\n\n### Focus not obscured (2.4.11) — new in 2.2\n\nWhen an element receives keyboard focus, it must not be entirely hidden by other author-created content such as sticky headers, footers, or overlapping panels. At Level AAA (2.4.12), no part of the focused element may be hidden.\n\n```css\n/* ✅ Account for sticky headers when scrolling to focused elements */\n:target {\n  scroll-margin-top: 80px;\n}\n\n/* ✅ Ensure focused items clear fixed/sticky bars */\n:focus {\n  scroll-margin-top: 80px;\n  scroll-margin-bottom: 60px;\n}\n```\n\n### Skip links (2.4.1)\n\nProvide a skip link so keyboard users can bypass repetitive navigation. See the [skip link pattern](references/A11Y-PATTERNS.md#skip-link) for full markup and styles.\n\n### Target size (2.5.8) — new in 2.2\n\nInteractive targets must be at least **24 × 24 CSS pixels** (AA). Exceptions: inline text links, elements where the browser controls the size, and targets where a 24px circle centered on the bounding box does not overlap another target.\n\n```css\n/* ✅ Minimum target size */\nbutton,\n[role=\"button\"],\ninput[type=\"checkbox\"] + label,\ninput[type=\"radio\"] + label {\n  min-width: 24px;\n  min-height: 24px;\n}\n\n/* ✅ Comfortable target size (recommended 44×44) */\n.touch-target {\n  min-width: 44px;\n  min-height: 44px;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n}\n```\n\n### Dragging movements (2.5.7) — new in 2.2\n\nAny action that requires dragging must have a single-pointer alternative (e.g., buttons, inputs). See the [dragging movements pattern](references/A11Y-PATTERNS.md#dragging-movements) for a sortable-list example.\n\n### Timing (2.2)\n\n```javascript\n// Allow users to extend time limits\nfunction showSessionWarning() {\n  const modal = createModal({\n    title: 'Session Expiring',\n    content: 'Your session will expire in 2 minutes.',\n    actions: [\n      { label: 'Extend session', action: extendSession },\n      { label: 'Log out', action: logout }\n    ],\n    timeout: 120000\n  });\n}\n```\n\n### Motion (2.3)\n\n```css\n/* Respect reduced motion preference */\n@media (prefers-reduced-motion: reduce) {\n  *,\n  *::before,\n  *::after {\n    animation-duration: 0.01ms !important;\n    animation-iteration-count: 1 !important;\n    transition-duration: 0.01ms !important;\n    scroll-behavior: auto !important;\n  }\n}\n```\n\n---\n\n## Understandable\n\n### Page language (3.1.1)\n\n```html\n<!-- ❌ No language specified -->\n<html>\n\n<!-- ✅ Language specified -->\n<html lang=\"en\">\n\n<!-- ✅ Language changes within page -->\n<p>The French word for hello is <span lang=\"fr\">bonjour</span>.</p>\n```\n\n### Consistent navigation (3.2.3)\n\n```html\n<!-- Navigation should be consistent across pages -->\n<nav aria-label=\"Main\">\n  <ul>\n    <li><a href=\"/\" aria-current=\"page\">Home</a></li>\n    <li><a href=\"/products\">Products</a></li>\n    <li><a href=\"/about\">About</a></li>\n  </ul>\n</nav>\n```\n\n### Consistent help (3.2.6) — new in 2.2\n\nIf a help mechanism (contact info, chat widget, FAQ link, self-help option) is repeated across multiple pages, it must appear in the **same relative order** each time. Users who rely on consistent placement shouldn't have to hunt for help on every page.\n\n### Form labels (3.3.2)\n\nEvery input needs a programmatically associated label. See the [form labels pattern](references/A11Y-PATTERNS.md#form-labels) for explicit, implicit, and instructional examples.\n\n### Error handling (3.3.1, 3.3.3)\n\nAnnounce errors to screen readers with `role=\"alert\"` or `aria-live`, set `aria-invalid=\"true\"` on invalid fields, and focus the first error on submit. See the [error handling pattern](references/A11Y-PATTERNS.md#error-handling) for full markup and JS.\n\n### Redundant entry (3.3.7) — new in 2.2\n\nDon't force users to re-enter information they already provided in the same session. Auto-populate from earlier steps, or let users select from previously entered values. Exceptions: security re-confirmation and content that has expired.\n\n```html\n<!-- ✅ Auto-fill shipping address from billing -->\n<fieldset>\n  <legend>Shipping address</legend>\n  <label>\n    <input type=\"checkbox\" id=\"same-as-billing\" checked>\n    Same as billing address\n  </label>\n  <!-- Fields auto-populated when checked -->\n</fieldset>\n```\n\n### Accessible authentication (3.3.8) — new in 2.2\n\nLogin flows must not rely on cognitive function tests (e.g., remembering a password, solving a puzzle) unless at least one of:\n- A copy-paste or autofill mechanism is available\n- An alternative method exists (e.g., passkey, SSO, email link)\n- The test uses object recognition or personal content (AA only; AAA removes this exception)\n\n```html\n<!-- ✅ Allow paste in password fields -->\n<input type=\"password\" id=\"password\" autocomplete=\"current-password\">\n\n<!-- ✅ Offer passwordless alternatives -->\n<button type=\"button\">Sign in with passkey</button>\n<button type=\"button\">Email me a login link</button>\n```\n\n---\n\n## Robust\n\n### ARIA usage (4.1.2)\n\n**Prefer native elements:**\n```html\n<!-- ❌ ARIA role on div -->\n<div role=\"button\" tabindex=\"0\">Click me</div>\n\n<!-- ✅ Native button -->\n<button>Click me</button>\n\n<!-- ❌ ARIA checkbox -->\n<div role=\"checkbox\" aria-checked=\"false\">Option</div>\n\n<!-- ✅ Native checkbox -->\n<label><input type=\"checkbox\"> Option</label>\n```\n\n**When ARIA is needed,** use the correct roles and states. See the [ARIA tabs pattern](references/A11Y-PATTERNS.md#aria-tabs) for a complete tablist example.\n\n### Live regions (4.1.3)\n\nUse `aria-live` regions to announce dynamic content changes without moving focus. See the [live regions pattern](references/A11Y-PATTERNS.md#live-regions-and-notifications) for markup and a `showNotification()` helper.\n\n---\n\n## Testing checklist\n\n### Automated testing\n```bash\n# Lighthouse accessibility audit\nnpx lighthouse https://example.com --only-categories=accessibility\n\n# axe-core\nnpm install @axe-core/cli -g\naxe https://example.com\n```\n\n### Manual testing\n\n- [ ] **Keyboard navigation:** Tab through entire page, use Enter/Space to activate\n- [ ] **Screen reader:** Test with VoiceOver (Mac), NVDA (Windows), or TalkBack (Android)\n- [ ] **Zoom:** Content usable at 200% zoom\n- [ ] **High contrast:** Test with Windows High Contrast Mode\n- [ ] **Reduced motion:** Test with `prefers-reduced-motion: reduce`\n- [ ] **Focus order:** Logical and follows visual order\n- [ ] **Target size:** Interactive elements meet 24×24px minimum\n\nSee the [screen reader commands reference](references/A11Y-PATTERNS.md#screen-reader-commands) for VoiceOver and NVDA shortcuts.\n\n---\n\n## Common issues by impact\n\n### Critical (fix immediately)\n1. Missing form labels\n2. Missing image alt text\n3. Insufficient color contrast\n4. Keyboard traps\n5. No focus indicators\n\n### Serious (fix before launch)\n1. Missing page language\n2. Missing heading structure\n3. Non-descriptive link text\n4. Auto-playing media\n5. Missing skip links\n\n### Moderate (fix soon)\n1. Missing ARIA labels on icons\n2. Inconsistent navigation\n3. Missing error identification\n4. Timing without controls\n5. Missing landmark regions\n\n## References\n\n- [WCAG 2.2 Quick Reference](https://www.w3.org/WAI/WCAG22/quickref/)\n- [WAI-ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/)\n- [Deque axe Rules](https://dequeuniversity.com/rules/axe/)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n- [WCAG criteria reference](references/WCAG.md)\n- [Accessibility code patterns](references/A11Y-PATTERNS.md)\n\n"
}
```

## Response
```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Table Example</title>
    <link rel="stylesheet" href="index.css">
</head>
<body>
    <table class="table">
        <thead>
            <tr>
                <th>cell 1 1</th>
                <th>cell 1 2</th>
                <th>cell 1 3</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>cell 2 1</td>
                <td>cell 2 2</td>
                <td>cell 2 3</td>
            </tr>
            <tr>
                <td>cell 3 1</td>
                <td>cell 3 2</td>
                <td>cell 3 3</td>
            </tr>
        </tbody>
    </table>
    <script type="module" src="index.js"></script>
</body>
</html>
```

```css
index.css
.table {
    border-collapse: collapse;
    width: 100%;
}

.table th,
.table td {
    box-sizing: border-box;
    border: 1px solid #000;
    padding: 8px;
    text-align: left;
}
```

```javascript
index.js
console.log('Table module loaded');
```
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
          "text": "```index.css\n.table {\n    border-collapse: collapse;\n    width: 100%;\n}\n\n.table th,\n.table td {\n    box-sizing: border-box;\n    border: 1px solid #000;\n    padding: 8px;\n    text-align: left;\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Table Example</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <table class=\"table\">\n        <thead>\n            <tr>\n                <th>cell 1 1</th>\n                <th>cell 1 2</th>\n                <th>cell 1 3</th>\n            </tr>\n        </thead>\n        <tbody>\n            <tr>\n                <td>cell 2 1</td>\n                <td>cell 2 2</td>\n                <td>cell 2 3</td>\n            </tr>\n            <tr>\n                <td>cell 3 1</td>\n                <td>cell 3 2</td>\n                <td>cell 3 3</td>\n            </tr>\n        </tbody>\n    </table>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nconsole.log('Table module loaded');\n```"
        },
        {
          "type": "text",
          "text": "Add a context menu (class menu, absolute position, min-width/height 100px) in the page. Display context menu when right-clicking on the table. Hide the menu when clicking anywhere else on the page, including the menu space. Save codes to es-module 'common/menu.js' imported by 'index.js'. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: accessibility\ndescription: Audit and improve web accessibility following WCAG 2.2 guidelines. Use when asked to \"improve accessibility\", \"a11y audit\", \"WCAG compliance\", \"screen reader support\", \"keyboard navigation\", or \"make accessible\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.1\"\n---\n\n# Accessibility (a11y)\n\nComprehensive accessibility guidelines based on WCAG 2.2 and Lighthouse accessibility audits. Goal: make content usable by everyone, including people with disabilities.\n\n## WCAG Principles: POUR\n\n| Principle | Description |\n|-----------|-------------|\n| **P**erceivable | Content can be perceived through different senses |\n| **O**perable | Interface can be operated by all users |\n| **U**nderstandable | Content and interface are understandable |\n| **R**obust | Content works with assistive technologies |\n\n## Conformance levels\n\n| Level | Requirement | Target |\n|-------|-------------|--------|\n| **A** | Minimum accessibility | Must pass |\n| **AA** | Standard compliance | Should pass (legal requirement in many jurisdictions) |\n| **AAA** | Enhanced accessibility | Nice to have |\n\n---\n\n## Perceivable\n\n### Text alternatives (1.1)\n\n**Images require alt text:**\n```html\n<!-- ❌ Missing alt -->\n<img src=\"chart.png\">\n\n<!-- ✅ Descriptive alt -->\n<img src=\"chart.png\" alt=\"Bar chart showing 40% increase in Q3 sales\">\n\n<!-- ✅ Decorative image (empty alt) -->\n<img src=\"decorative-border.png\" alt=\"\" role=\"presentation\">\n\n<!-- ✅ Complex image with longer description -->\n<figure>\n  <img src=\"infographic.png\" alt=\"2024 market trends infographic\" \n       aria-describedby=\"infographic-desc\">\n  <figcaption id=\"infographic-desc\">\n    <!-- Detailed description -->\n  </figcaption>\n</figure>\n```\n\n**Icon buttons need accessible names:**\n```html\n<!-- ❌ No accessible name -->\n<button><svg><!-- menu icon --></svg></button>\n\n<!-- ✅ Using aria-label -->\n<button aria-label=\"Open menu\">\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n</button>\n\n<!-- ✅ Using visually hidden text -->\n<button>\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n  <span class=\"visually-hidden\">Open menu</span>\n</button>\n```\n\n**Visually hidden class:**\n```css\n.visually-hidden {\n  position: absolute;\n  width: 1px;\n  height: 1px;\n  padding: 0;\n  margin: -1px;\n  overflow: hidden;\n  clip: rect(0, 0, 0, 0);\n  white-space: nowrap;\n  border: 0;\n}\n```\n\n### Color contrast (1.4.3, 1.4.6)\n\n| Text Size | AA minimum | AAA enhanced |\n|-----------|------------|--------------|\n| Normal text (< 18px / < 14px bold) | 4.5:1 | 7:1 |\n| Large text (≥ 18px / ≥ 14px bold) | 3:1 | 4.5:1 |\n| UI components & graphics | 3:1 | 3:1 |\n\n```css\n/* ❌ Low contrast (2.5:1) */\n.low-contrast {\n  color: #999;\n  background: #fff;\n}\n\n/* ✅ Sufficient contrast (7:1) */\n.high-contrast {\n  color: #333;\n  background: #fff;\n}\n\n/* ✅ Focus states need contrast too */\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n```\n\n**Don't rely on color alone:**\n```html\n<!-- ❌ Only color indicates error -->\n<input class=\"error-border\">\n<style>.error-border { border-color: red; }</style>\n\n<!-- ✅ Color + icon + text -->\n<div class=\"field-error\">\n  <input aria-invalid=\"true\" aria-describedby=\"email-error\">\n  <span id=\"email-error\" class=\"error-message\">\n    <svg aria-hidden=\"true\"><!-- error icon --></svg>\n    Please enter a valid email address\n  </span>\n</div>\n```\n\n### Media alternatives (1.2)\n\n```html\n<!-- Video with captions -->\n<video controls>\n  <source src=\"video.mp4\" type=\"video/mp4\">\n  <track kind=\"captions\" src=\"captions.vtt\" srclang=\"en\" label=\"English\" default>\n  <track kind=\"descriptions\" src=\"descriptions.vtt\" srclang=\"en\" label=\"Descriptions\">\n</video>\n\n<!-- Audio with transcript -->\n<audio controls>\n  <source src=\"podcast.mp3\" type=\"audio/mp3\">\n</audio>\n<details>\n  <summary>Transcript</summary>\n  <p>Full transcript text...</p>\n</details>\n```\n\n---\n\n## Operable\n\n### Keyboard accessible (2.1)\n\n**All functionality must be keyboard accessible:**\n```javascript\n// ❌ Only handles click\nelement.addEventListener('click', handleAction);\n\n// ✅ Handles both click and keyboard\nelement.addEventListener('click', handleAction);\nelement.addEventListener('keydown', (e) => {\n  if (e.key === 'Enter' || e.key === ' ') {\n    e.preventDefault();\n    handleAction();\n  }\n});\n```\n\n**No keyboard traps.** Users must be able to Tab into and out of every component. Use the [modal focus trap pattern](references/A11Y-PATTERNS.md#modal-focus-trap) for dialogs—the native `<dialog>` element handles this automatically.\n\n### Focus visible (2.4.7)\n\n```css\n/* ❌ Never remove focus outlines */\n*:focus { outline: none; }\n\n/* ✅ Use :focus-visible for keyboard-only focus */\n:focus {\n  outline: none;\n}\n\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n\n/* ✅ Or custom focus styles */\nbutton:focus-visible {\n  box-shadow: 0 0 0 3px rgba(0, 95, 204, 0.5);\n}\n```\n\n### Focus not obscured (2.4.11) — new in 2.2\n\nWhen an element receives keyboard focus, it must not be entirely hidden by other author-created content such as sticky headers, footers, or overlapping panels. At Level AAA (2.4.12), no part of the focused element may be hidden.\n\n```css\n/* ✅ Account for sticky headers when scrolling to focused elements */\n:target {\n  scroll-margin-top: 80px;\n}\n\n/* ✅ Ensure focused items clear fixed/sticky bars */\n:focus {\n  scroll-margin-top: 80px;\n  scroll-margin-bottom: 60px;\n}\n```\n\n### Skip links (2.4.1)\n\nProvide a skip link so keyboard users can bypass repetitive navigation. See the [skip link pattern](references/A11Y-PATTERNS.md#skip-link) for full markup and styles.\n\n### Target size (2.5.8) — new in 2.2\n\nInteractive targets must be at least **24 × 24 CSS pixels** (AA). Exceptions: inline text links, elements where the browser controls the size, and targets where a 24px circle centered on the bounding box does not overlap another target.\n\n```css\n/* ✅ Minimum target size */\nbutton,\n[role=\"button\"],\ninput[type=\"checkbox\"] + label,\ninput[type=\"radio\"] + label {\n  min-width: 24px;\n  min-height: 24px;\n}\n\n/* ✅ Comfortable target size (recommended 44×44) */\n.touch-target {\n  min-width: 44px;\n  min-height: 44px;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n}\n```\n\n### Dragging movements (2.5.7) — new in 2.2\n\nAny action that requires dragging must have a single-pointer alternative (e.g., buttons, inputs). See the [dragging movements pattern](references/A11Y-PATTERNS.md#dragging-movements) for a sortable-list example.\n\n### Timing (2.2)\n\n```javascript\n// Allow users to extend time limits\nfunction showSessionWarning() {\n  const modal = createModal({\n    title: 'Session Expiring',\n    content: 'Your session will expire in 2 minutes.',\n    actions: [\n      { label: 'Extend session', action: extendSession },\n      { label: 'Log out', action: logout }\n    ],\n    timeout: 120000\n  });\n}\n```\n\n### Motion (2.3)\n\n```css\n/* Respect reduced motion preference */\n@media (prefers-reduced-motion: reduce) {\n  *,\n  *::before,\n  *::after {\n    animation-duration: 0.01ms !important;\n    animation-iteration-count: 1 !important;\n    transition-duration: 0.01ms !important;\n    scroll-behavior: auto !important;\n  }\n}\n```\n\n---\n\n## Understandable\n\n### Page language (3.1.1)\n\n```html\n<!-- ❌ No language specified -->\n<html>\n\n<!-- ✅ Language specified -->\n<html lang=\"en\">\n\n<!-- ✅ Language changes within page -->\n<p>The French word for hello is <span lang=\"fr\">bonjour</span>.</p>\n```\n\n### Consistent navigation (3.2.3)\n\n```html\n<!-- Navigation should be consistent across pages -->\n<nav aria-label=\"Main\">\n  <ul>\n    <li><a href=\"/\" aria-current=\"page\">Home</a></li>\n    <li><a href=\"/products\">Products</a></li>\n    <li><a href=\"/about\">About</a></li>\n  </ul>\n</nav>\n```\n\n### Consistent help (3.2.6) — new in 2.2\n\nIf a help mechanism (contact info, chat widget, FAQ link, self-help option) is repeated across multiple pages, it must appear in the **same relative order** each time. Users who rely on consistent placement shouldn't have to hunt for help on every page.\n\n### Form labels (3.3.2)\n\nEvery input needs a programmatically associated label. See the [form labels pattern](references/A11Y-PATTERNS.md#form-labels) for explicit, implicit, and instructional examples.\n\n### Error handling (3.3.1, 3.3.3)\n\nAnnounce errors to screen readers with `role=\"alert\"` or `aria-live`, set `aria-invalid=\"true\"` on invalid fields, and focus the first error on submit. See the [error handling pattern](references/A11Y-PATTERNS.md#error-handling) for full markup and JS.\n\n### Redundant entry (3.3.7) — new in 2.2\n\nDon't force users to re-enter information they already provided in the same session. Auto-populate from earlier steps, or let users select from previously entered values. Exceptions: security re-confirmation and content that has expired.\n\n```html\n<!-- ✅ Auto-fill shipping address from billing -->\n<fieldset>\n  <legend>Shipping address</legend>\n  <label>\n    <input type=\"checkbox\" id=\"same-as-billing\" checked>\n    Same as billing address\n  </label>\n  <!-- Fields auto-populated when checked -->\n</fieldset>\n```\n\n### Accessible authentication (3.3.8) — new in 2.2\n\nLogin flows must not rely on cognitive function tests (e.g., remembering a password, solving a puzzle) unless at least one of:\n- A copy-paste or autofill mechanism is available\n- An alternative method exists (e.g., passkey, SSO, email link)\n- The test uses object recognition or personal content (AA only; AAA removes this exception)\n\n```html\n<!-- ✅ Allow paste in password fields -->\n<input type=\"password\" id=\"password\" autocomplete=\"current-password\">\n\n<!-- ✅ Offer passwordless alternatives -->\n<button type=\"button\">Sign in with passkey</button>\n<button type=\"button\">Email me a login link</button>\n```\n\n---\n\n## Robust\n\n### ARIA usage (4.1.2)\n\n**Prefer native elements:**\n```html\n<!-- ❌ ARIA role on div -->\n<div role=\"button\" tabindex=\"0\">Click me</div>\n\n<!-- ✅ Native button -->\n<button>Click me</button>\n\n<!-- ❌ ARIA checkbox -->\n<div role=\"checkbox\" aria-checked=\"false\">Option</div>\n\n<!-- ✅ Native checkbox -->\n<label><input type=\"checkbox\"> Option</label>\n```\n\n**When ARIA is needed,** use the correct roles and states. See the [ARIA tabs pattern](references/A11Y-PATTERNS.md#aria-tabs) for a complete tablist example.\n\n### Live regions (4.1.3)\n\nUse `aria-live` regions to announce dynamic content changes without moving focus. See the [live regions pattern](references/A11Y-PATTERNS.md#live-regions-and-notifications) for markup and a `showNotification()` helper.\n\n---\n\n## Testing checklist\n\n### Automated testing\n```bash\n# Lighthouse accessibility audit\nnpx lighthouse https://example.com --only-categories=accessibility\n\n# axe-core\nnpm install @axe-core/cli -g\naxe https://example.com\n```\n\n### Manual testing\n\n- [ ] **Keyboard navigation:** Tab through entire page, use Enter/Space to activate\n- [ ] **Screen reader:** Test with VoiceOver (Mac), NVDA (Windows), or TalkBack (Android)\n- [ ] **Zoom:** Content usable at 200% zoom\n- [ ] **High contrast:** Test with Windows High Contrast Mode\n- [ ] **Reduced motion:** Test with `prefers-reduced-motion: reduce`\n- [ ] **Focus order:** Logical and follows visual order\n- [ ] **Target size:** Interactive elements meet 24×24px minimum\n\nSee the [screen reader commands reference](references/A11Y-PATTERNS.md#screen-reader-commands) for VoiceOver and NVDA shortcuts.\n\n---\n\n## Common issues by impact\n\n### Critical (fix immediately)\n1. Missing form labels\n2. Missing image alt text\n3. Insufficient color contrast\n4. Keyboard traps\n5. No focus indicators\n\n### Serious (fix before launch)\n1. Missing page language\n2. Missing heading structure\n3. Non-descriptive link text\n4. Auto-playing media\n5. Missing skip links\n\n### Moderate (fix soon)\n1. Missing ARIA labels on icons\n2. Inconsistent navigation\n3. Missing error identification\n4. Timing without controls\n5. Missing landmark regions\n\n## References\n\n- [WCAG 2.2 Quick Reference](https://www.w3.org/WAI/WCAG22/quickref/)\n- [WAI-ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/)\n- [Deque axe Rules](https://dequeuniversity.com/rules/axe/)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n- [WCAG criteria reference](references/WCAG.md)\n- [Accessibility code patterns](references/A11Y-PATTERNS.md)\n\n"
}
```

## Response
```index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Table Example</title>
    <link rel="stylesheet" href="index.css">
</head>
<body>
    <table class="table">
        <thead>
            <tr>
                <th>cell 1 1</th>
                <th>cell 1 2</th>
                <th>cell 1 3</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>cell 2 1</td>
                <td>cell 2 2</td>
                <td>cell 2 3</td>
            </tr>
            <tr>
                <td>cell 3 1</td>
                <td>cell 3 2</td>
                <td>cell 3 3</td>
            </tr>
        </tbody>
    </table>
    <div class="menu" id="contextMenu">
        <div class="menu-item">Option 1</div>
        <div class="menu-item">Option 2</div>
        <div class="menu-item">Option 3</div>
    </div>
    <script type="module" src="index.js"></script>
</body>
</html>
```

```index.css
.table {
    border-collapse: collapse;
    width: 100%;
}

.table th,
.table td {
    box-sizing: border-box;
    border: 1px solid #000;
    padding: 8px;
    text-align: left;
}

.menu {
    position: absolute;
    min-width: 100px;
    min-height: 100px;
    background-color: #fff;
    border: 1px solid #ccc;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);
    display: none;
    z-index: 1000;
}

.menu-item {
    padding: 8px 12px;
    cursor: pointer;
}

.menu-item:hover {
    background-color: #f5f5f5;
}
```

```common/menu.js
export function initializeContextMenu(tableSelector, menuSelector) {
    const table = document.querySelector(tableSelector);
    const menu = document.querySelector(menuSelector);

    table.addEventListener('contextmenu', (e) => {
        e.preventDefault();
        menu.style.left = e.pageX + 'px';
        menu.style.top = e.pageY + 'px';
        menu.style.display = 'block';
    });

    document.addEventListener('click', () => {
        menu.style.display = 'none';
    });

    menu.addEventListener('click', () => {
        menu.style.display = 'none';
    });
}
```

```index.js
import { initializeContextMenu } from './common/menu.js';

console.log('Table module loaded');

initializeContextMenu('.table', '#contextMenu');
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
          "text": "```common/menu.js\nexport function initializeContextMenu(tableSelector, menuSelector) {\n    const table = document.querySelector(tableSelector);\n    const menu = document.querySelector(menuSelector);\n\n    table.addEventListener('contextmenu', (e) => {\n        e.preventDefault();\n        menu.style.left = e.pageX + 'px';\n        menu.style.top = e.pageY + 'px';\n        menu.style.display = 'block';\n    });\n\n    document.addEventListener('click', () => {\n        menu.style.display = 'none';\n    });\n\n    menu.addEventListener('click', () => {\n        menu.style.display = 'none';\n    });\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.css\n.table {\n    border-collapse: collapse;\n    width: 100%;\n}\n\n.table th,\n.table td {\n    box-sizing: border-box;\n    border: 1px solid #000;\n    padding: 8px;\n    text-align: left;\n}\n\n.menu {\n    position: absolute;\n    min-width: 100px;\n    min-height: 100px;\n    background-color: #fff;\n    border: 1px solid #ccc;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);\n    display: none;\n    z-index: 1000;\n}\n\n.menu-item {\n    padding: 8px 12px;\n    cursor: pointer;\n}\n\n.menu-item:hover {\n    background-color: #f5f5f5;\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Table Example</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <table class=\"table\">\n        <thead>\n            <tr>\n                <th>cell 1 1</th>\n                <th>cell 1 2</th>\n                <th>cell 1 3</th>\n            </tr>\n        </thead>\n        <tbody>\n            <tr>\n                <td>cell 2 1</td>\n                <td>cell 2 2</td>\n                <td>cell 2 3</td>\n            </tr>\n            <tr>\n                <td>cell 3 1</td>\n                <td>cell 3 2</td>\n                <td>cell 3 3</td>\n            </tr>\n        </tbody>\n    </table>\n    <div class=\"menu\" id=\"contextMenu\">\n        <div class=\"menu-item\">Option 1</div>\n        <div class=\"menu-item\">Option 2</div>\n        <div class=\"menu-item\">Option 3</div>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { initializeContextMenu } from './common/menu.js';\n\nconsole.log('Table module loaded');\n\ninitializeContextMenu('.table', '#contextMenu');\n```"
        },
        {
          "type": "text",
          "text": "When right clicking td cell in tbody row, add menu item 'Insert Row Above' (class menu-item-insert-row-above), 'Insert Row Below' (class menu-item-insert-row-below),  'Delete Row' (class menu-item-delete-row). Click these menu items to do the corresponding actions. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: accessibility\ndescription: Audit and improve web accessibility following WCAG 2.2 guidelines. Use when asked to \"improve accessibility\", \"a11y audit\", \"WCAG compliance\", \"screen reader support\", \"keyboard navigation\", or \"make accessible\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.1\"\n---\n\n# Accessibility (a11y)\n\nComprehensive accessibility guidelines based on WCAG 2.2 and Lighthouse accessibility audits. Goal: make content usable by everyone, including people with disabilities.\n\n## WCAG Principles: POUR\n\n| Principle | Description |\n|-----------|-------------|\n| **P**erceivable | Content can be perceived through different senses |\n| **O**perable | Interface can be operated by all users |\n| **U**nderstandable | Content and interface are understandable |\n| **R**obust | Content works with assistive technologies |\n\n## Conformance levels\n\n| Level | Requirement | Target |\n|-------|-------------|--------|\n| **A** | Minimum accessibility | Must pass |\n| **AA** | Standard compliance | Should pass (legal requirement in many jurisdictions) |\n| **AAA** | Enhanced accessibility | Nice to have |\n\n---\n\n## Perceivable\n\n### Text alternatives (1.1)\n\n**Images require alt text:**\n```html\n<!-- ❌ Missing alt -->\n<img src=\"chart.png\">\n\n<!-- ✅ Descriptive alt -->\n<img src=\"chart.png\" alt=\"Bar chart showing 40% increase in Q3 sales\">\n\n<!-- ✅ Decorative image (empty alt) -->\n<img src=\"decorative-border.png\" alt=\"\" role=\"presentation\">\n\n<!-- ✅ Complex image with longer description -->\n<figure>\n  <img src=\"infographic.png\" alt=\"2024 market trends infographic\" \n       aria-describedby=\"infographic-desc\">\n  <figcaption id=\"infographic-desc\">\n    <!-- Detailed description -->\n  </figcaption>\n</figure>\n```\n\n**Icon buttons need accessible names:**\n```html\n<!-- ❌ No accessible name -->\n<button><svg><!-- menu icon --></svg></button>\n\n<!-- ✅ Using aria-label -->\n<button aria-label=\"Open menu\">\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n</button>\n\n<!-- ✅ Using visually hidden text -->\n<button>\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n  <span class=\"visually-hidden\">Open menu</span>\n</button>\n```\n\n**Visually hidden class:**\n```css\n.visually-hidden {\n  position: absolute;\n  width: 1px;\n  height: 1px;\n  padding: 0;\n  margin: -1px;\n  overflow: hidden;\n  clip: rect(0, 0, 0, 0);\n  white-space: nowrap;\n  border: 0;\n}\n```\n\n### Color contrast (1.4.3, 1.4.6)\n\n| Text Size | AA minimum | AAA enhanced |\n|-----------|------------|--------------|\n| Normal text (< 18px / < 14px bold) | 4.5:1 | 7:1 |\n| Large text (≥ 18px / ≥ 14px bold) | 3:1 | 4.5:1 |\n| UI components & graphics | 3:1 | 3:1 |\n\n```css\n/* ❌ Low contrast (2.5:1) */\n.low-contrast {\n  color: #999;\n  background: #fff;\n}\n\n/* ✅ Sufficient contrast (7:1) */\n.high-contrast {\n  color: #333;\n  background: #fff;\n}\n\n/* ✅ Focus states need contrast too */\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n```\n\n**Don't rely on color alone:**\n```html\n<!-- ❌ Only color indicates error -->\n<input class=\"error-border\">\n<style>.error-border { border-color: red; }</style>\n\n<!-- ✅ Color + icon + text -->\n<div class=\"field-error\">\n  <input aria-invalid=\"true\" aria-describedby=\"email-error\">\n  <span id=\"email-error\" class=\"error-message\">\n    <svg aria-hidden=\"true\"><!-- error icon --></svg>\n    Please enter a valid email address\n  </span>\n</div>\n```\n\n### Media alternatives (1.2)\n\n```html\n<!-- Video with captions -->\n<video controls>\n  <source src=\"video.mp4\" type=\"video/mp4\">\n  <track kind=\"captions\" src=\"captions.vtt\" srclang=\"en\" label=\"English\" default>\n  <track kind=\"descriptions\" src=\"descriptions.vtt\" srclang=\"en\" label=\"Descriptions\">\n</video>\n\n<!-- Audio with transcript -->\n<audio controls>\n  <source src=\"podcast.mp3\" type=\"audio/mp3\">\n</audio>\n<details>\n  <summary>Transcript</summary>\n  <p>Full transcript text...</p>\n</details>\n```\n\n---\n\n## Operable\n\n### Keyboard accessible (2.1)\n\n**All functionality must be keyboard accessible:**\n```javascript\n// ❌ Only handles click\nelement.addEventListener('click', handleAction);\n\n// ✅ Handles both click and keyboard\nelement.addEventListener('click', handleAction);\nelement.addEventListener('keydown', (e) => {\n  if (e.key === 'Enter' || e.key === ' ') {\n    e.preventDefault();\n    handleAction();\n  }\n});\n```\n\n**No keyboard traps.** Users must be able to Tab into and out of every component. Use the [modal focus trap pattern](references/A11Y-PATTERNS.md#modal-focus-trap) for dialogs—the native `<dialog>` element handles this automatically.\n\n### Focus visible (2.4.7)\n\n```css\n/* ❌ Never remove focus outlines */\n*:focus { outline: none; }\n\n/* ✅ Use :focus-visible for keyboard-only focus */\n:focus {\n  outline: none;\n}\n\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n\n/* ✅ Or custom focus styles */\nbutton:focus-visible {\n  box-shadow: 0 0 0 3px rgba(0, 95, 204, 0.5);\n}\n```\n\n### Focus not obscured (2.4.11) — new in 2.2\n\nWhen an element receives keyboard focus, it must not be entirely hidden by other author-created content such as sticky headers, footers, or overlapping panels. At Level AAA (2.4.12), no part of the focused element may be hidden.\n\n```css\n/* ✅ Account for sticky headers when scrolling to focused elements */\n:target {\n  scroll-margin-top: 80px;\n}\n\n/* ✅ Ensure focused items clear fixed/sticky bars */\n:focus {\n  scroll-margin-top: 80px;\n  scroll-margin-bottom: 60px;\n}\n```\n\n### Skip links (2.4.1)\n\nProvide a skip link so keyboard users can bypass repetitive navigation. See the [skip link pattern](references/A11Y-PATTERNS.md#skip-link) for full markup and styles.\n\n### Target size (2.5.8) — new in 2.2\n\nInteractive targets must be at least **24 × 24 CSS pixels** (AA). Exceptions: inline text links, elements where the browser controls the size, and targets where a 24px circle centered on the bounding box does not overlap another target.\n\n```css\n/* ✅ Minimum target size */\nbutton,\n[role=\"button\"],\ninput[type=\"checkbox\"] + label,\ninput[type=\"radio\"] + label {\n  min-width: 24px;\n  min-height: 24px;\n}\n\n/* ✅ Comfortable target size (recommended 44×44) */\n.touch-target {\n  min-width: 44px;\n  min-height: 44px;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n}\n```\n\n### Dragging movements (2.5.7) — new in 2.2\n\nAny action that requires dragging must have a single-pointer alternative (e.g., buttons, inputs). See the [dragging movements pattern](references/A11Y-PATTERNS.md#dragging-movements) for a sortable-list example.\n\n### Timing (2.2)\n\n```javascript\n// Allow users to extend time limits\nfunction showSessionWarning() {\n  const modal = createModal({\n    title: 'Session Expiring',\n    content: 'Your session will expire in 2 minutes.',\n    actions: [\n      { label: 'Extend session', action: extendSession },\n      { label: 'Log out', action: logout }\n    ],\n    timeout: 120000\n  });\n}\n```\n\n### Motion (2.3)\n\n```css\n/* Respect reduced motion preference */\n@media (prefers-reduced-motion: reduce) {\n  *,\n  *::before,\n  *::after {\n    animation-duration: 0.01ms !important;\n    animation-iteration-count: 1 !important;\n    transition-duration: 0.01ms !important;\n    scroll-behavior: auto !important;\n  }\n}\n```\n\n---\n\n## Understandable\n\n### Page language (3.1.1)\n\n```html\n<!-- ❌ No language specified -->\n<html>\n\n<!-- ✅ Language specified -->\n<html lang=\"en\">\n\n<!-- ✅ Language changes within page -->\n<p>The French word for hello is <span lang=\"fr\">bonjour</span>.</p>\n```\n\n### Consistent navigation (3.2.3)\n\n```html\n<!-- Navigation should be consistent across pages -->\n<nav aria-label=\"Main\">\n  <ul>\n    <li><a href=\"/\" aria-current=\"page\">Home</a></li>\n    <li><a href=\"/products\">Products</a></li>\n    <li><a href=\"/about\">About</a></li>\n  </ul>\n</nav>\n```\n\n### Consistent help (3.2.6) — new in 2.2\n\nIf a help mechanism (contact info, chat widget, FAQ link, self-help option) is repeated across multiple pages, it must appear in the **same relative order** each time. Users who rely on consistent placement shouldn't have to hunt for help on every page.\n\n### Form labels (3.3.2)\n\nEvery input needs a programmatically associated label. See the [form labels pattern](references/A11Y-PATTERNS.md#form-labels) for explicit, implicit, and instructional examples.\n\n### Error handling (3.3.1, 3.3.3)\n\nAnnounce errors to screen readers with `role=\"alert\"` or `aria-live`, set `aria-invalid=\"true\"` on invalid fields, and focus the first error on submit. See the [error handling pattern](references/A11Y-PATTERNS.md#error-handling) for full markup and JS.\n\n### Redundant entry (3.3.7) — new in 2.2\n\nDon't force users to re-enter information they already provided in the same session. Auto-populate from earlier steps, or let users select from previously entered values. Exceptions: security re-confirmation and content that has expired.\n\n```html\n<!-- ✅ Auto-fill shipping address from billing -->\n<fieldset>\n  <legend>Shipping address</legend>\n  <label>\n    <input type=\"checkbox\" id=\"same-as-billing\" checked>\n    Same as billing address\n  </label>\n  <!-- Fields auto-populated when checked -->\n</fieldset>\n```\n\n### Accessible authentication (3.3.8) — new in 2.2\n\nLogin flows must not rely on cognitive function tests (e.g., remembering a password, solving a puzzle) unless at least one of:\n- A copy-paste or autofill mechanism is available\n- An alternative method exists (e.g., passkey, SSO, email link)\n- The test uses object recognition or personal content (AA only; AAA removes this exception)\n\n```html\n<!-- ✅ Allow paste in password fields -->\n<input type=\"password\" id=\"password\" autocomplete=\"current-password\">\n\n<!-- ✅ Offer passwordless alternatives -->\n<button type=\"button\">Sign in with passkey</button>\n<button type=\"button\">Email me a login link</button>\n```\n\n---\n\n## Robust\n\n### ARIA usage (4.1.2)\n\n**Prefer native elements:**\n```html\n<!-- ❌ ARIA role on div -->\n<div role=\"button\" tabindex=\"0\">Click me</div>\n\n<!-- ✅ Native button -->\n<button>Click me</button>\n\n<!-- ❌ ARIA checkbox -->\n<div role=\"checkbox\" aria-checked=\"false\">Option</div>\n\n<!-- ✅ Native checkbox -->\n<label><input type=\"checkbox\"> Option</label>\n```\n\n**When ARIA is needed,** use the correct roles and states. See the [ARIA tabs pattern](references/A11Y-PATTERNS.md#aria-tabs) for a complete tablist example.\n\n### Live regions (4.1.3)\n\nUse `aria-live` regions to announce dynamic content changes without moving focus. See the [live regions pattern](references/A11Y-PATTERNS.md#live-regions-and-notifications) for markup and a `showNotification()` helper.\n\n---\n\n## Testing checklist\n\n### Automated testing\n```bash\n# Lighthouse accessibility audit\nnpx lighthouse https://example.com --only-categories=accessibility\n\n# axe-core\nnpm install @axe-core/cli -g\naxe https://example.com\n```\n\n### Manual testing\n\n- [ ] **Keyboard navigation:** Tab through entire page, use Enter/Space to activate\n- [ ] **Screen reader:** Test with VoiceOver (Mac), NVDA (Windows), or TalkBack (Android)\n- [ ] **Zoom:** Content usable at 200% zoom\n- [ ] **High contrast:** Test with Windows High Contrast Mode\n- [ ] **Reduced motion:** Test with `prefers-reduced-motion: reduce`\n- [ ] **Focus order:** Logical and follows visual order\n- [ ] **Target size:** Interactive elements meet 24×24px minimum\n\nSee the [screen reader commands reference](references/A11Y-PATTERNS.md#screen-reader-commands) for VoiceOver and NVDA shortcuts.\n\n---\n\n## Common issues by impact\n\n### Critical (fix immediately)\n1. Missing form labels\n2. Missing image alt text\n3. Insufficient color contrast\n4. Keyboard traps\n5. No focus indicators\n\n### Serious (fix before launch)\n1. Missing page language\n2. Missing heading structure\n3. Non-descriptive link text\n4. Auto-playing media\n5. Missing skip links\n\n### Moderate (fix soon)\n1. Missing ARIA labels on icons\n2. Inconsistent navigation\n3. Missing error identification\n4. Timing without controls\n5. Missing landmark regions\n\n## References\n\n- [WCAG 2.2 Quick Reference](https://www.w3.org/WAI/WCAG22/quickref/)\n- [WAI-ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/)\n- [Deque axe Rules](https://dequeuniversity.com/rules/axe/)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n- [WCAG criteria reference](references/WCAG.md)\n- [Accessibility code patterns](references/A11Y-PATTERNS.md)\n\n"
}
```

## Response
```common/menu.js
export function initializeContextMenu(tableSelector, menuSelector) {
    const table = document.querySelector(tableSelector);
    const menu = document.querySelector(menuSelector);
    let currentRow = null;

    table.addEventListener('contextmenu', (e) => {
        e.preventDefault();
        
        // Find the closest row
        currentRow = e.target.closest('tr');
        
        // Only show row operations if we're in tbody
        const isInTbody = currentRow && currentRow.closest('tbody');
        
        // Show/hide row operation menu items
        const insertAbove = menu.querySelector('.menu-item-insert-row-above');
        const insertBelow = menu.querySelector('.menu-item-insert-row-below');
        const deleteRow = menu.querySelector('.menu-item-delete-row');
        
        if (isInTbody) {
            if (insertAbove) insertAbove.style.display = 'block';
            if (insertBelow) insertBelow.style.display = 'block';
            if (deleteRow) deleteRow.style.display = 'block';
        } else {
            if (insertAbove) insertAbove.style.display = 'none';
            if (insertBelow) insertBelow.style.display = 'none';
            if (deleteRow) deleteRow.style.display = 'none';
        }
        
        menu.style.left = e.pageX + 'px';
        menu.style.top = e.pageY + 'px';
        menu.style.display = 'block';
    });

    document.addEventListener('click', () => {
        menu.style.display = 'none';
    });

    menu.addEventListener('click', (e) => {
        const menuItem = e.target.closest('.menu-item');
        if (!menuItem) return;
        
        if (menuItem.classList.contains('menu-item-insert-row-above')) {
            insertRowAbove(currentRow);
        } else if (menuItem.classList.contains('menu-item-insert-row-below')) {
            insertRowBelow(currentRow);
        } else if (menuItem.classList.contains('menu-item-delete-row')) {
            deleteRow(currentRow);
        }
        
        menu.style.display = 'none';
    });
    
    function insertRowAbove(row) {
        if (!row) return;
        const newRow = createNewRow(row);
        row.parentNode.insertBefore(newRow, row);
    }
    
    function insertRowBelow(row) {
        if (!row) return;
        const newRow = createNewRow(row);
        row.parentNode.insertBefore(newRow, row.nextSibling);
    }
    
    function deleteRow(row) {
        if (!row) return;
        row.remove();
    }
    
    function createNewRow(referenceRow) {
        const newRow = document.createElement('tr');
        const cellCount = referenceRow.cells.length;
        
        for (let i = 0; i < cellCount; i++) {
            const newCell = document.createElement('td');
            newCell.textContent = 'new cell';
            newRow.appendChild(newCell);
        }
        
        return newRow;
    }
}
```

```index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Table Example</title>
    <link rel="stylesheet" href="index.css">
</head>
<body>
    <table class="table">
        <thead>
            <tr>
                <th>cell 1 1</th>
                <th>cell 1 2</th>
                <th>cell 1 3</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>cell 2 1</td>
                <td>cell 2 2</td>
                <td>cell 2 3</td>
            </tr>
            <tr>
                <td>cell 3 1</td>
                <td>cell 3 2</td>
                <td>cell 3 3</td>
            </tr>
        </tbody>
    </table>
    <div class="menu" id="contextMenu">
        <div class="menu-item">Option 1</div>
        <div class="menu-item">Option 2</div>
        <div class="menu-item">Option 3</div>
        <div class="menu-item menu-item-insert-row-above">Insert Row Above</div>
        <div class="menu-item menu-item-insert-row-below">Insert Row Below</div>
        <div class="menu-item menu-item-delete-row">Delete Row</div>
    </div>
    <script type="module" src="index.js"></script>
</body>
</html>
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
          "text": "```common/menu.js\nexport function initializeContextMenu(tableSelector, menuSelector) {\n    const table = document.querySelector(tableSelector);\n    const menu = document.querySelector(menuSelector);\n    let currentRow = null;\n\n    table.addEventListener('contextmenu', (e) => {\n        e.preventDefault();\n        \n        // Find the closest row\n        currentRow = e.target.closest('tr');\n        \n        // Only show row operations if we're in tbody\n        const isInTbody = currentRow && currentRow.closest('tbody');\n        \n        // Show/hide row operation menu items\n        const insertAbove = menu.querySelector('.menu-item-insert-row-above');\n        const insertBelow = menu.querySelector('.menu-item-insert-row-below');\n        const deleteRow = menu.querySelector('.menu-item-delete-row');\n        \n        if (isInTbody) {\n            if (insertAbove) insertAbove.style.display = 'block';\n            if (insertBelow) insertBelow.style.display = 'block';\n            if (deleteRow) deleteRow.style.display = 'block';\n        } else {\n            if (insertAbove) insertAbove.style.display = 'none';\n            if (insertBelow) insertBelow.style.display = 'none';\n            if (deleteRow) deleteRow.style.display = 'none';\n        }\n        \n        menu.style.left = e.pageX + 'px';\n        menu.style.top = e.pageY + 'px';\n        menu.style.display = 'block';\n    });\n\n    document.addEventListener('click', () => {\n        menu.style.display = 'none';\n    });\n\n    menu.addEventListener('click', (e) => {\n        const menuItem = e.target.closest('.menu-item');\n        if (!menuItem) return;\n        \n        if (menuItem.classList.contains('menu-item-insert-row-above')) {\n            insertRowAbove(currentRow);\n        } else if (menuItem.classList.contains('menu-item-insert-row-below')) {\n            insertRowBelow(currentRow);\n        } else if (menuItem.classList.contains('menu-item-delete-row')) {\n            deleteRow(currentRow);\n        }\n        \n        menu.style.display = 'none';\n    });\n    \n    function insertRowAbove(row) {\n        if (!row) return;\n        const newRow = createNewRow(row);\n        row.parentNode.insertBefore(newRow, row);\n    }\n    \n    function insertRowBelow(row) {\n        if (!row) return;\n        const newRow = createNewRow(row);\n        row.parentNode.insertBefore(newRow, row.nextSibling);\n    }\n    \n    function deleteRow(row) {\n        if (!row) return;\n        row.remove();\n    }\n    \n    function createNewRow(referenceRow) {\n        const newRow = document.createElement('tr');\n        const cellCount = referenceRow.cells.length;\n        \n        for (let i = 0; i < cellCount; i++) {\n            const newCell = document.createElement('td');\n            newCell.textContent = 'new cell';\n            newRow.appendChild(newCell);\n        }\n        \n        return newRow;\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.css\n.table {\n    border-collapse: collapse;\n    width: 100%;\n}\n\n.table th,\n.table td {\n    box-sizing: border-box;\n    border: 1px solid #000;\n    padding: 8px;\n    text-align: left;\n}\n\n.menu {\n    position: absolute;\n    min-width: 100px;\n    min-height: 100px;\n    background-color: #fff;\n    border: 1px solid #ccc;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);\n    display: none;\n    z-index: 1000;\n}\n\n.menu-item {\n    padding: 8px 12px;\n    cursor: pointer;\n}\n\n.menu-item:hover {\n    background-color: #f5f5f5;\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Table Example</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <table class=\"table\">\n        <thead>\n            <tr>\n                <th>cell 1 1</th>\n                <th>cell 1 2</th>\n                <th>cell 1 3</th>\n            </tr>\n        </thead>\n        <tbody>\n            <tr>\n                <td>cell 2 1</td>\n                <td>cell 2 2</td>\n                <td>cell 2 3</td>\n            </tr>\n            <tr>\n                <td>cell 3 1</td>\n                <td>cell 3 2</td>\n                <td>cell 3 3</td>\n            </tr>\n        </tbody>\n    </table>\n    <div class=\"menu\" id=\"contextMenu\">\n        <div class=\"menu-item\">Option 1</div>\n        <div class=\"menu-item\">Option 2</div>\n        <div class=\"menu-item\">Option 3</div>\n        <div class=\"menu-item menu-item-insert-row-above\">Insert Row Above</div>\n        <div class=\"menu-item menu-item-insert-row-below\">Insert Row Below</div>\n        <div class=\"menu-item menu-item-delete-row\">Delete Row</div>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { initializeContextMenu } from './common/menu.js';\n\nconsole.log('Table module loaded');\n\ninitializeContextMenu('.table', '#contextMenu');\n```"
        },
        {
          "type": "text",
          "text": "When right clicking th cell in thead row, add menu item 'Insert Col Left' (class menu-item-insert-col-left), 'Insert Col Right' (class menu-item-insert-col-right), 'Delete Col' (class menu-item-delete-col). Insert th cell in thead row and td cell in tbody row. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: accessibility\ndescription: Audit and improve web accessibility following WCAG 2.2 guidelines. Use when asked to \"improve accessibility\", \"a11y audit\", \"WCAG compliance\", \"screen reader support\", \"keyboard navigation\", or \"make accessible\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.1\"\n---\n\n# Accessibility (a11y)\n\nComprehensive accessibility guidelines based on WCAG 2.2 and Lighthouse accessibility audits. Goal: make content usable by everyone, including people with disabilities.\n\n## WCAG Principles: POUR\n\n| Principle | Description |\n|-----------|-------------|\n| **P**erceivable | Content can be perceived through different senses |\n| **O**perable | Interface can be operated by all users |\n| **U**nderstandable | Content and interface are understandable |\n| **R**obust | Content works with assistive technologies |\n\n## Conformance levels\n\n| Level | Requirement | Target |\n|-------|-------------|--------|\n| **A** | Minimum accessibility | Must pass |\n| **AA** | Standard compliance | Should pass (legal requirement in many jurisdictions) |\n| **AAA** | Enhanced accessibility | Nice to have |\n\n---\n\n## Perceivable\n\n### Text alternatives (1.1)\n\n**Images require alt text:**\n```html\n<!-- ❌ Missing alt -->\n<img src=\"chart.png\">\n\n<!-- ✅ Descriptive alt -->\n<img src=\"chart.png\" alt=\"Bar chart showing 40% increase in Q3 sales\">\n\n<!-- ✅ Decorative image (empty alt) -->\n<img src=\"decorative-border.png\" alt=\"\" role=\"presentation\">\n\n<!-- ✅ Complex image with longer description -->\n<figure>\n  <img src=\"infographic.png\" alt=\"2024 market trends infographic\" \n       aria-describedby=\"infographic-desc\">\n  <figcaption id=\"infographic-desc\">\n    <!-- Detailed description -->\n  </figcaption>\n</figure>\n```\n\n**Icon buttons need accessible names:**\n```html\n<!-- ❌ No accessible name -->\n<button><svg><!-- menu icon --></svg></button>\n\n<!-- ✅ Using aria-label -->\n<button aria-label=\"Open menu\">\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n</button>\n\n<!-- ✅ Using visually hidden text -->\n<button>\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n  <span class=\"visually-hidden\">Open menu</span>\n</button>\n```\n\n**Visually hidden class:**\n```css\n.visually-hidden {\n  position: absolute;\n  width: 1px;\n  height: 1px;\n  padding: 0;\n  margin: -1px;\n  overflow: hidden;\n  clip: rect(0, 0, 0, 0);\n  white-space: nowrap;\n  border: 0;\n}\n```\n\n### Color contrast (1.4.3, 1.4.6)\n\n| Text Size | AA minimum | AAA enhanced |\n|-----------|------------|--------------|\n| Normal text (< 18px / < 14px bold) | 4.5:1 | 7:1 |\n| Large text (≥ 18px / ≥ 14px bold) | 3:1 | 4.5:1 |\n| UI components & graphics | 3:1 | 3:1 |\n\n```css\n/* ❌ Low contrast (2.5:1) */\n.low-contrast {\n  color: #999;\n  background: #fff;\n}\n\n/* ✅ Sufficient contrast (7:1) */\n.high-contrast {\n  color: #333;\n  background: #fff;\n}\n\n/* ✅ Focus states need contrast too */\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n```\n\n**Don't rely on color alone:**\n```html\n<!-- ❌ Only color indicates error -->\n<input class=\"error-border\">\n<style>.error-border { border-color: red; }</style>\n\n<!-- ✅ Color + icon + text -->\n<div class=\"field-error\">\n  <input aria-invalid=\"true\" aria-describedby=\"email-error\">\n  <span id=\"email-error\" class=\"error-message\">\n    <svg aria-hidden=\"true\"><!-- error icon --></svg>\n    Please enter a valid email address\n  </span>\n</div>\n```\n\n### Media alternatives (1.2)\n\n```html\n<!-- Video with captions -->\n<video controls>\n  <source src=\"video.mp4\" type=\"video/mp4\">\n  <track kind=\"captions\" src=\"captions.vtt\" srclang=\"en\" label=\"English\" default>\n  <track kind=\"descriptions\" src=\"descriptions.vtt\" srclang=\"en\" label=\"Descriptions\">\n</video>\n\n<!-- Audio with transcript -->\n<audio controls>\n  <source src=\"podcast.mp3\" type=\"audio/mp3\">\n</audio>\n<details>\n  <summary>Transcript</summary>\n  <p>Full transcript text...</p>\n</details>\n```\n\n---\n\n## Operable\n\n### Keyboard accessible (2.1)\n\n**All functionality must be keyboard accessible:**\n```javascript\n// ❌ Only handles click\nelement.addEventListener('click', handleAction);\n\n// ✅ Handles both click and keyboard\nelement.addEventListener('click', handleAction);\nelement.addEventListener('keydown', (e) => {\n  if (e.key === 'Enter' || e.key === ' ') {\n    e.preventDefault();\n    handleAction();\n  }\n});\n```\n\n**No keyboard traps.** Users must be able to Tab into and out of every component. Use the [modal focus trap pattern](references/A11Y-PATTERNS.md#modal-focus-trap) for dialogs—the native `<dialog>` element handles this automatically.\n\n### Focus visible (2.4.7)\n\n```css\n/* ❌ Never remove focus outlines */\n*:focus { outline: none; }\n\n/* ✅ Use :focus-visible for keyboard-only focus */\n:focus {\n  outline: none;\n}\n\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n\n/* ✅ Or custom focus styles */\nbutton:focus-visible {\n  box-shadow: 0 0 0 3px rgba(0, 95, 204, 0.5);\n}\n```\n\n### Focus not obscured (2.4.11) — new in 2.2\n\nWhen an element receives keyboard focus, it must not be entirely hidden by other author-created content such as sticky headers, footers, or overlapping panels. At Level AAA (2.4.12), no part of the focused element may be hidden.\n\n```css\n/* ✅ Account for sticky headers when scrolling to focused elements */\n:target {\n  scroll-margin-top: 80px;\n}\n\n/* ✅ Ensure focused items clear fixed/sticky bars */\n:focus {\n  scroll-margin-top: 80px;\n  scroll-margin-bottom: 60px;\n}\n```\n\n### Skip links (2.4.1)\n\nProvide a skip link so keyboard users can bypass repetitive navigation. See the [skip link pattern](references/A11Y-PATTERNS.md#skip-link) for full markup and styles.\n\n### Target size (2.5.8) — new in 2.2\n\nInteractive targets must be at least **24 × 24 CSS pixels** (AA). Exceptions: inline text links, elements where the browser controls the size, and targets where a 24px circle centered on the bounding box does not overlap another target.\n\n```css\n/* ✅ Minimum target size */\nbutton,\n[role=\"button\"],\ninput[type=\"checkbox\"] + label,\ninput[type=\"radio\"] + label {\n  min-width: 24px;\n  min-height: 24px;\n}\n\n/* ✅ Comfortable target size (recommended 44×44) */\n.touch-target {\n  min-width: 44px;\n  min-height: 44px;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n}\n```\n\n### Dragging movements (2.5.7) — new in 2.2\n\nAny action that requires dragging must have a single-pointer alternative (e.g., buttons, inputs). See the [dragging movements pattern](references/A11Y-PATTERNS.md#dragging-movements) for a sortable-list example.\n\n### Timing (2.2)\n\n```javascript\n// Allow users to extend time limits\nfunction showSessionWarning() {\n  const modal = createModal({\n    title: 'Session Expiring',\n    content: 'Your session will expire in 2 minutes.',\n    actions: [\n      { label: 'Extend session', action: extendSession },\n      { label: 'Log out', action: logout }\n    ],\n    timeout: 120000\n  });\n}\n```\n\n### Motion (2.3)\n\n```css\n/* Respect reduced motion preference */\n@media (prefers-reduced-motion: reduce) {\n  *,\n  *::before,\n  *::after {\n    animation-duration: 0.01ms !important;\n    animation-iteration-count: 1 !important;\n    transition-duration: 0.01ms !important;\n    scroll-behavior: auto !important;\n  }\n}\n```\n\n---\n\n## Understandable\n\n### Page language (3.1.1)\n\n```html\n<!-- ❌ No language specified -->\n<html>\n\n<!-- ✅ Language specified -->\n<html lang=\"en\">\n\n<!-- ✅ Language changes within page -->\n<p>The French word for hello is <span lang=\"fr\">bonjour</span>.</p>\n```\n\n### Consistent navigation (3.2.3)\n\n```html\n<!-- Navigation should be consistent across pages -->\n<nav aria-label=\"Main\">\n  <ul>\n    <li><a href=\"/\" aria-current=\"page\">Home</a></li>\n    <li><a href=\"/products\">Products</a></li>\n    <li><a href=\"/about\">About</a></li>\n  </ul>\n</nav>\n```\n\n### Consistent help (3.2.6) — new in 2.2\n\nIf a help mechanism (contact info, chat widget, FAQ link, self-help option) is repeated across multiple pages, it must appear in the **same relative order** each time. Users who rely on consistent placement shouldn't have to hunt for help on every page.\n\n### Form labels (3.3.2)\n\nEvery input needs a programmatically associated label. See the [form labels pattern](references/A11Y-PATTERNS.md#form-labels) for explicit, implicit, and instructional examples.\n\n### Error handling (3.3.1, 3.3.3)\n\nAnnounce errors to screen readers with `role=\"alert\"` or `aria-live`, set `aria-invalid=\"true\"` on invalid fields, and focus the first error on submit. See the [error handling pattern](references/A11Y-PATTERNS.md#error-handling) for full markup and JS.\n\n### Redundant entry (3.3.7) — new in 2.2\n\nDon't force users to re-enter information they already provided in the same session. Auto-populate from earlier steps, or let users select from previously entered values. Exceptions: security re-confirmation and content that has expired.\n\n```html\n<!-- ✅ Auto-fill shipping address from billing -->\n<fieldset>\n  <legend>Shipping address</legend>\n  <label>\n    <input type=\"checkbox\" id=\"same-as-billing\" checked>\n    Same as billing address\n  </label>\n  <!-- Fields auto-populated when checked -->\n</fieldset>\n```\n\n### Accessible authentication (3.3.8) — new in 2.2\n\nLogin flows must not rely on cognitive function tests (e.g., remembering a password, solving a puzzle) unless at least one of:\n- A copy-paste or autofill mechanism is available\n- An alternative method exists (e.g., passkey, SSO, email link)\n- The test uses object recognition or personal content (AA only; AAA removes this exception)\n\n```html\n<!-- ✅ Allow paste in password fields -->\n<input type=\"password\" id=\"password\" autocomplete=\"current-password\">\n\n<!-- ✅ Offer passwordless alternatives -->\n<button type=\"button\">Sign in with passkey</button>\n<button type=\"button\">Email me a login link</button>\n```\n\n---\n\n## Robust\n\n### ARIA usage (4.1.2)\n\n**Prefer native elements:**\n```html\n<!-- ❌ ARIA role on div -->\n<div role=\"button\" tabindex=\"0\">Click me</div>\n\n<!-- ✅ Native button -->\n<button>Click me</button>\n\n<!-- ❌ ARIA checkbox -->\n<div role=\"checkbox\" aria-checked=\"false\">Option</div>\n\n<!-- ✅ Native checkbox -->\n<label><input type=\"checkbox\"> Option</label>\n```\n\n**When ARIA is needed,** use the correct roles and states. See the [ARIA tabs pattern](references/A11Y-PATTERNS.md#aria-tabs) for a complete tablist example.\n\n### Live regions (4.1.3)\n\nUse `aria-live` regions to announce dynamic content changes without moving focus. See the [live regions pattern](references/A11Y-PATTERNS.md#live-regions-and-notifications) for markup and a `showNotification()` helper.\n\n---\n\n## Testing checklist\n\n### Automated testing\n```bash\n# Lighthouse accessibility audit\nnpx lighthouse https://example.com --only-categories=accessibility\n\n# axe-core\nnpm install @axe-core/cli -g\naxe https://example.com\n```\n\n### Manual testing\n\n- [ ] **Keyboard navigation:** Tab through entire page, use Enter/Space to activate\n- [ ] **Screen reader:** Test with VoiceOver (Mac), NVDA (Windows), or TalkBack (Android)\n- [ ] **Zoom:** Content usable at 200% zoom\n- [ ] **High contrast:** Test with Windows High Contrast Mode\n- [ ] **Reduced motion:** Test with `prefers-reduced-motion: reduce`\n- [ ] **Focus order:** Logical and follows visual order\n- [ ] **Target size:** Interactive elements meet 24×24px minimum\n\nSee the [screen reader commands reference](references/A11Y-PATTERNS.md#screen-reader-commands) for VoiceOver and NVDA shortcuts.\n\n---\n\n## Common issues by impact\n\n### Critical (fix immediately)\n1. Missing form labels\n2. Missing image alt text\n3. Insufficient color contrast\n4. Keyboard traps\n5. No focus indicators\n\n### Serious (fix before launch)\n1. Missing page language\n2. Missing heading structure\n3. Non-descriptive link text\n4. Auto-playing media\n5. Missing skip links\n\n### Moderate (fix soon)\n1. Missing ARIA labels on icons\n2. Inconsistent navigation\n3. Missing error identification\n4. Timing without controls\n5. Missing landmark regions\n\n## References\n\n- [WCAG 2.2 Quick Reference](https://www.w3.org/WAI/WCAG22/quickref/)\n- [WAI-ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/)\n- [Deque axe Rules](https://dequeuniversity.com/rules/axe/)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n- [WCAG criteria reference](references/WCAG.md)\n- [Accessibility code patterns](references/A11Y-PATTERNS.md)\n\n"
}
```

## Response
```common/menu.js
export function initializeContextMenu(tableSelector, menuSelector) {
    const table = document.querySelector(tableSelector);
    const menu = document.querySelector(menuSelector);
    let currentRow = null;
    let currentCell = null;

    table.addEventListener('contextmenu', (e) => {
        e.preventDefault();
        
        // Find the closest row and cell
        currentRow = e.target.closest('tr');
        currentCell = e.target.closest('td, th');
        
        // Only show row operations if we're in tbody
        const isInTbody = currentRow && currentRow.closest('tbody');
        // Only show column operations if we're in thead
        const isInThead = currentRow && currentRow.closest('thead');
        
        // Show/hide row operation menu items
        const insertAbove = menu.querySelector('.menu-item-insert-row-above');
        const insertBelow = menu.querySelector('.menu-item-insert-row-below');
        const deleteRow = menu.querySelector('.menu-item-delete-row');
        
        // Show/hide column operation menu items
        const insertColLeft = menu.querySelector('.menu-item-insert-col-left');
        const insertColRight = menu.querySelector('.menu-item-insert-col-right');
        const deleteCol = menu.querySelector('.menu-item-delete-col');
        
        if (isInTbody) {
            if (insertAbove) insertAbove.style.display = 'block';
            if (insertBelow) insertBelow.style.display = 'block';
            if (deleteRow) deleteRow.style.display = 'block';
        } else {
            if (insertAbove) insertAbove.style.display = 'none';
            if (insertBelow) insertBelow.style.display = 'none';
            if (deleteRow) deleteRow.style.display = 'none';
        }
        
        if (isInThead) {
            if (insertColLeft) insertColLeft.style.display = 'block';
            if (insertColRight) insertColRight.style.display = 'block';
            if (deleteCol) deleteCol.style.display = 'block';
        } else {
            if (insertColLeft) insertColLeft.style.display = 'none';
            if (insertColRight) insertColRight.style.display = 'none';
            if (deleteCol) deleteCol.style.display = 'none';
        }
        
        menu.style.left = e.pageX + 'px';
        menu.style.top = e.pageY + 'px';
        menu.style.display = 'block';
    });

    document.addEventListener('click', () => {
        menu.style.display = 'none';
    });

    menu.addEventListener('click', (e) => {
        const menuItem = e.target.closest('.menu-item');
        if (!menuItem) return;
        
        if (menuItem.classList.contains('menu-item-insert-row-above')) {
            insertRowAbove(currentRow);
        } else if (menuItem.classList.contains('menu-item-insert-row-below')) {
            insertRowBelow(currentRow);
        } else if (menuItem.classList.contains('menu-item-delete-row')) {
            deleteRow(currentRow);
        } else if (menuItem.classList.contains('menu-item-insert-col-left')) {
            insertColumnLeft(currentCell);
        } else if (menuItem.classList.contains('menu-item-insert-col-right')) {
            insertColumnRight(currentCell);
        } else if (menuItem.classList.contains('menu-item-delete-col')) {
            deleteColumn(currentCell);
        }
        
        menu.style.display = 'none';
    });
    
    function insertRowAbove(row) {
        if (!row) return;
        const newRow = createNewRow(row);
        row.parentNode.insertBefore(newRow, row);
    }
    
    function insertRowBelow(row) {
        if (!row) return;
        const newRow = createNewRow(row);
        row.parentNode.insertBefore(newRow, row.nextSibling);
    }
    
    function deleteRow(row) {
        if (!row) return;
        row.remove();
    }
    
    function createNewRow(referenceRow) {
        const newRow = document.createElement('tr');
        const cellCount = referenceRow.cells.length;
        
        for (let i = 0; i < cellCount; i++) {
            const newCell = document.createElement('td');
            newCell.textContent = 'new cell';
            newRow.appendChild(newCell);
        }
        
        return newRow;
    }
    
    function insertColumnLeft(cell) {
        if (!cell) return;
        const columnIndex = cell.cellIndex;
        insertColumnAtIndex(columnIndex);
    }
    
    function insertColumnRight(cell) {
        if (!cell) return;
        const columnIndex = cell.cellIndex + 1;
        insertColumnAtIndex(columnIndex);
    }
    
    function deleteColumn(cell) {
        if (!cell) return;
        const columnIndex = cell.cellIndex;
        const table = cell.closest('table');
        
        // Delete from all rows (thead and tbody)
        const allRows = table.querySelectorAll('tr');
        allRows.forEach(row => {
            if (row.cells[columnIndex]) {
                row.cells[columnIndex].remove();
            }
        });
    }
    
    function insertColumnAtIndex(columnIndex) {
        const table = currentCell.closest('table');
        const allRows = table.querySelectorAll('tr');
        
        allRows.forEach(row => {
            const isHeaderRow = row.closest('thead');
            const newCell = document.createElement(isHeaderRow ? 'th' : 'td');
            newCell.textContent = 'new cell';
            
            if (columnIndex >= row.cells.length) {
                row.appendChild(newCell);
            } else {
                row.insertBefore(newCell, row.cells[columnIndex]);
            }
        });
    }
}
```

```index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Table Example</title>
    <link rel="stylesheet" href="index.css">
</head>
<body>
    <table class="table">
        <thead>
            <tr>
                <th>cell 1 1</th>
                <th>cell 1 2</th>
                <th>cell 1 3</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>cell 2 1</td>
                <td>cell 2 2</td>
                <td>cell 2 3</td>
            </tr>
            <tr>
                <td>cell 3 1</td>
                <td>cell 3 2</td>
                <td>cell 3 3</td>
            </tr>
        </tbody>
    </table>
    <div class="menu" id="contextMenu">
        <div class="menu-item">Option 1</div>
        <div class="menu-item">Option 2</div>
        <div class="menu-item">Option 3</div>
        <div class="menu-item menu-item-insert-row-above">Insert Row Above</div>
        <div class="menu-item menu-item-insert-row-below">Insert Row Below</div>
        <div class="menu-item menu-item-delete-row">Delete Row</div>
        <div class="menu-item menu-item-insert-col-left">Insert Col Left</div>
        <div class="menu-item menu-item-insert-col-right">Insert Col Right</div>
        <div class="menu-item menu-item-delete-col">Delete Col</div>
    </div>
    <script type="module" src="index.js"></script>
</body>
</html>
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
          "text": "```common/menu.js\nexport function initializeContextMenu(tableSelector, menuSelector) {\n    const table = document.querySelector(tableSelector);\n    const menu = document.querySelector(menuSelector);\n    let currentRow = null;\n    let currentCell = null;\n\n    table.addEventListener('contextmenu', (e) => {\n        e.preventDefault();\n        \n        // Find the closest row and cell\n        currentRow = e.target.closest('tr');\n        currentCell = e.target.closest('td, th');\n        \n        // Only show row operations if we're in tbody\n        const isInTbody = currentRow && currentRow.closest('tbody');\n        // Only show column operations if we're in thead\n        const isInThead = currentRow && currentRow.closest('thead');\n        \n        // Show/hide row operation menu items\n        const insertAbove = menu.querySelector('.menu-item-insert-row-above');\n        const insertBelow = menu.querySelector('.menu-item-insert-row-below');\n        const deleteRow = menu.querySelector('.menu-item-delete-row');\n        \n        // Show/hide column operation menu items\n        const insertColLeft = menu.querySelector('.menu-item-insert-col-left');\n        const insertColRight = menu.querySelector('.menu-item-insert-col-right');\n        const deleteCol = menu.querySelector('.menu-item-delete-col');\n        \n        if (isInTbody) {\n            if (insertAbove) insertAbove.style.display = 'block';\n            if (insertBelow) insertBelow.style.display = 'block';\n            if (deleteRow) deleteRow.style.display = 'block';\n        } else {\n            if (insertAbove) insertAbove.style.display = 'none';\n            if (insertBelow) insertBelow.style.display = 'none';\n            if (deleteRow) deleteRow.style.display = 'none';\n        }\n        \n        if (isInThead) {\n            if (insertColLeft) insertColLeft.style.display = 'block';\n            if (insertColRight) insertColRight.style.display = 'block';\n            if (deleteCol) deleteCol.style.display = 'block';\n        } else {\n            if (insertColLeft) insertColLeft.style.display = 'none';\n            if (insertColRight) insertColRight.style.display = 'none';\n            if (deleteCol) deleteCol.style.display = 'none';\n        }\n        \n        menu.style.left = e.pageX + 'px';\n        menu.style.top = e.pageY + 'px';\n        menu.style.display = 'block';\n    });\n\n    document.addEventListener('click', () => {\n        menu.style.display = 'none';\n    });\n\n    menu.addEventListener('click', (e) => {\n        const menuItem = e.target.closest('.menu-item');\n        if (!menuItem) return;\n        \n        if (menuItem.classList.contains('menu-item-insert-row-above')) {\n            insertRowAbove(currentRow);\n        } else if (menuItem.classList.contains('menu-item-insert-row-below')) {\n            insertRowBelow(currentRow);\n        } else if (menuItem.classList.contains('menu-item-delete-row')) {\n            deleteRow(currentRow);\n        } else if (menuItem.classList.contains('menu-item-insert-col-left')) {\n            insertColumnLeft(currentCell);\n        } else if (menuItem.classList.contains('menu-item-insert-col-right')) {\n            insertColumnRight(currentCell);\n        } else if (menuItem.classList.contains('menu-item-delete-col')) {\n            deleteColumn(currentCell);\n        }\n        \n        menu.style.display = 'none';\n    });\n    \n    function insertRowAbove(row) {\n        if (!row) return;\n        const newRow = createNewRow(row);\n        row.parentNode.insertBefore(newRow, row);\n    }\n    \n    function insertRowBelow(row) {\n        if (!row) return;\n        const newRow = createNewRow(row);\n        row.parentNode.insertBefore(newRow, row.nextSibling);\n    }\n    \n    function deleteRow(row) {\n        if (!row) return;\n        row.remove();\n    }\n    \n    function createNewRow(referenceRow) {\n        const newRow = document.createElement('tr');\n        const cellCount = referenceRow.cells.length;\n        \n        for (let i = 0; i < cellCount; i++) {\n            const newCell = document.createElement('td');\n            newCell.textContent = 'new cell';\n            newRow.appendChild(newCell);\n        }\n        \n        return newRow;\n    }\n    \n    function insertColumnLeft(cell) {\n        if (!cell) return;\n        const columnIndex = cell.cellIndex;\n        insertColumnAtIndex(columnIndex);\n    }\n    \n    function insertColumnRight(cell) {\n        if (!cell) return;\n        const columnIndex = cell.cellIndex + 1;\n        insertColumnAtIndex(columnIndex);\n    }\n    \n    function deleteColumn(cell) {\n        if (!cell) return;\n        const columnIndex = cell.cellIndex;\n        const table = cell.closest('table');\n        \n        // Delete from all rows (thead and tbody)\n        const allRows = table.querySelectorAll('tr');\n        allRows.forEach(row => {\n            if (row.cells[columnIndex]) {\n                row.cells[columnIndex].remove();\n            }\n        });\n    }\n    \n    function insertColumnAtIndex(columnIndex) {\n        const table = currentCell.closest('table');\n        const allRows = table.querySelectorAll('tr');\n        \n        allRows.forEach(row => {\n            const isHeaderRow = row.closest('thead');\n            const newCell = document.createElement(isHeaderRow ? 'th' : 'td');\n            newCell.textContent = 'new cell';\n            \n            if (columnIndex >= row.cells.length) {\n                row.appendChild(newCell);\n            } else {\n                row.insertBefore(newCell, row.cells[columnIndex]);\n            }\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.css\n.table {\n    border-collapse: collapse;\n    width: 100%;\n}\n\n.table th,\n.table td {\n    box-sizing: border-box;\n    border: 1px solid #000;\n    padding: 8px;\n    text-align: left;\n}\n\n.menu {\n    position: absolute;\n    min-width: 100px;\n    min-height: 100px;\n    background-color: #fff;\n    border: 1px solid #ccc;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);\n    display: none;\n    z-index: 1000;\n}\n\n.menu-item {\n    padding: 8px 12px;\n    cursor: pointer;\n}\n\n.menu-item:hover {\n    background-color: #f5f5f5;\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Table Example</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <table class=\"table\">\n        <thead>\n            <tr>\n                <th>cell 1 1</th>\n                <th>cell 1 2</th>\n                <th>cell 1 3</th>\n            </tr>\n        </thead>\n        <tbody>\n            <tr>\n                <td>cell 2 1</td>\n                <td>cell 2 2</td>\n                <td>cell 2 3</td>\n            </tr>\n            <tr>\n                <td>cell 3 1</td>\n                <td>cell 3 2</td>\n                <td>cell 3 3</td>\n            </tr>\n        </tbody>\n    </table>\n    <div class=\"menu\" id=\"contextMenu\">\n        <div class=\"menu-item\">Option 1</div>\n        <div class=\"menu-item\">Option 2</div>\n        <div class=\"menu-item\">Option 3</div>\n        <div class=\"menu-item menu-item-insert-row-above\">Insert Row Above</div>\n        <div class=\"menu-item menu-item-insert-row-below\">Insert Row Below</div>\n        <div class=\"menu-item menu-item-delete-row\">Delete Row</div>\n        <div class=\"menu-item menu-item-insert-col-left\">Insert Col Left</div>\n        <div class=\"menu-item menu-item-insert-col-right\">Insert Col Right</div>\n        <div class=\"menu-item menu-item-delete-col\">Delete Col</div>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { initializeContextMenu } from './common/menu.js';\n\nconsole.log('Table module loaded');\n\ninitializeContextMenu('.table', '#contextMenu');\n```"
        },
        {
          "type": "text",
          "text": "Click to select and highlight a cell which is added class 'selected'. Save codes to 'common/table.js' imported by 'index.js'. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: accessibility\ndescription: Audit and improve web accessibility following WCAG 2.2 guidelines. Use when asked to \"improve accessibility\", \"a11y audit\", \"WCAG compliance\", \"screen reader support\", \"keyboard navigation\", or \"make accessible\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.1\"\n---\n\n# Accessibility (a11y)\n\nComprehensive accessibility guidelines based on WCAG 2.2 and Lighthouse accessibility audits. Goal: make content usable by everyone, including people with disabilities.\n\n## WCAG Principles: POUR\n\n| Principle | Description |\n|-----------|-------------|\n| **P**erceivable | Content can be perceived through different senses |\n| **O**perable | Interface can be operated by all users |\n| **U**nderstandable | Content and interface are understandable |\n| **R**obust | Content works with assistive technologies |\n\n## Conformance levels\n\n| Level | Requirement | Target |\n|-------|-------------|--------|\n| **A** | Minimum accessibility | Must pass |\n| **AA** | Standard compliance | Should pass (legal requirement in many jurisdictions) |\n| **AAA** | Enhanced accessibility | Nice to have |\n\n---\n\n## Perceivable\n\n### Text alternatives (1.1)\n\n**Images require alt text:**\n```html\n<!-- ❌ Missing alt -->\n<img src=\"chart.png\">\n\n<!-- ✅ Descriptive alt -->\n<img src=\"chart.png\" alt=\"Bar chart showing 40% increase in Q3 sales\">\n\n<!-- ✅ Decorative image (empty alt) -->\n<img src=\"decorative-border.png\" alt=\"\" role=\"presentation\">\n\n<!-- ✅ Complex image with longer description -->\n<figure>\n  <img src=\"infographic.png\" alt=\"2024 market trends infographic\" \n       aria-describedby=\"infographic-desc\">\n  <figcaption id=\"infographic-desc\">\n    <!-- Detailed description -->\n  </figcaption>\n</figure>\n```\n\n**Icon buttons need accessible names:**\n```html\n<!-- ❌ No accessible name -->\n<button><svg><!-- menu icon --></svg></button>\n\n<!-- ✅ Using aria-label -->\n<button aria-label=\"Open menu\">\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n</button>\n\n<!-- ✅ Using visually hidden text -->\n<button>\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n  <span class=\"visually-hidden\">Open menu</span>\n</button>\n```\n\n**Visually hidden class:**\n```css\n.visually-hidden {\n  position: absolute;\n  width: 1px;\n  height: 1px;\n  padding: 0;\n  margin: -1px;\n  overflow: hidden;\n  clip: rect(0, 0, 0, 0);\n  white-space: nowrap;\n  border: 0;\n}\n```\n\n### Color contrast (1.4.3, 1.4.6)\n\n| Text Size | AA minimum | AAA enhanced |\n|-----------|------------|--------------|\n| Normal text (< 18px / < 14px bold) | 4.5:1 | 7:1 |\n| Large text (≥ 18px / ≥ 14px bold) | 3:1 | 4.5:1 |\n| UI components & graphics | 3:1 | 3:1 |\n\n```css\n/* ❌ Low contrast (2.5:1) */\n.low-contrast {\n  color: #999;\n  background: #fff;\n}\n\n/* ✅ Sufficient contrast (7:1) */\n.high-contrast {\n  color: #333;\n  background: #fff;\n}\n\n/* ✅ Focus states need contrast too */\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n```\n\n**Don't rely on color alone:**\n```html\n<!-- ❌ Only color indicates error -->\n<input class=\"error-border\">\n<style>.error-border { border-color: red; }</style>\n\n<!-- ✅ Color + icon + text -->\n<div class=\"field-error\">\n  <input aria-invalid=\"true\" aria-describedby=\"email-error\">\n  <span id=\"email-error\" class=\"error-message\">\n    <svg aria-hidden=\"true\"><!-- error icon --></svg>\n    Please enter a valid email address\n  </span>\n</div>\n```\n\n### Media alternatives (1.2)\n\n```html\n<!-- Video with captions -->\n<video controls>\n  <source src=\"video.mp4\" type=\"video/mp4\">\n  <track kind=\"captions\" src=\"captions.vtt\" srclang=\"en\" label=\"English\" default>\n  <track kind=\"descriptions\" src=\"descriptions.vtt\" srclang=\"en\" label=\"Descriptions\">\n</video>\n\n<!-- Audio with transcript -->\n<audio controls>\n  <source src=\"podcast.mp3\" type=\"audio/mp3\">\n</audio>\n<details>\n  <summary>Transcript</summary>\n  <p>Full transcript text...</p>\n</details>\n```\n\n---\n\n## Operable\n\n### Keyboard accessible (2.1)\n\n**All functionality must be keyboard accessible:**\n```javascript\n// ❌ Only handles click\nelement.addEventListener('click', handleAction);\n\n// ✅ Handles both click and keyboard\nelement.addEventListener('click', handleAction);\nelement.addEventListener('keydown', (e) => {\n  if (e.key === 'Enter' || e.key === ' ') {\n    e.preventDefault();\n    handleAction();\n  }\n});\n```\n\n**No keyboard traps.** Users must be able to Tab into and out of every component. Use the [modal focus trap pattern](references/A11Y-PATTERNS.md#modal-focus-trap) for dialogs—the native `<dialog>` element handles this automatically.\n\n### Focus visible (2.4.7)\n\n```css\n/* ❌ Never remove focus outlines */\n*:focus { outline: none; }\n\n/* ✅ Use :focus-visible for keyboard-only focus */\n:focus {\n  outline: none;\n}\n\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n\n/* ✅ Or custom focus styles */\nbutton:focus-visible {\n  box-shadow: 0 0 0 3px rgba(0, 95, 204, 0.5);\n}\n```\n\n### Focus not obscured (2.4.11) — new in 2.2\n\nWhen an element receives keyboard focus, it must not be entirely hidden by other author-created content such as sticky headers, footers, or overlapping panels. At Level AAA (2.4.12), no part of the focused element may be hidden.\n\n```css\n/* ✅ Account for sticky headers when scrolling to focused elements */\n:target {\n  scroll-margin-top: 80px;\n}\n\n/* ✅ Ensure focused items clear fixed/sticky bars */\n:focus {\n  scroll-margin-top: 80px;\n  scroll-margin-bottom: 60px;\n}\n```\n\n### Skip links (2.4.1)\n\nProvide a skip link so keyboard users can bypass repetitive navigation. See the [skip link pattern](references/A11Y-PATTERNS.md#skip-link) for full markup and styles.\n\n### Target size (2.5.8) — new in 2.2\n\nInteractive targets must be at least **24 × 24 CSS pixels** (AA). Exceptions: inline text links, elements where the browser controls the size, and targets where a 24px circle centered on the bounding box does not overlap another target.\n\n```css\n/* ✅ Minimum target size */\nbutton,\n[role=\"button\"],\ninput[type=\"checkbox\"] + label,\ninput[type=\"radio\"] + label {\n  min-width: 24px;\n  min-height: 24px;\n}\n\n/* ✅ Comfortable target size (recommended 44×44) */\n.touch-target {\n  min-width: 44px;\n  min-height: 44px;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n}\n```\n\n### Dragging movements (2.5.7) — new in 2.2\n\nAny action that requires dragging must have a single-pointer alternative (e.g., buttons, inputs). See the [dragging movements pattern](references/A11Y-PATTERNS.md#dragging-movements) for a sortable-list example.\n\n### Timing (2.2)\n\n```javascript\n// Allow users to extend time limits\nfunction showSessionWarning() {\n  const modal = createModal({\n    title: 'Session Expiring',\n    content: 'Your session will expire in 2 minutes.',\n    actions: [\n      { label: 'Extend session', action: extendSession },\n      { label: 'Log out', action: logout }\n    ],\n    timeout: 120000\n  });\n}\n```\n\n### Motion (2.3)\n\n```css\n/* Respect reduced motion preference */\n@media (prefers-reduced-motion: reduce) {\n  *,\n  *::before,\n  *::after {\n    animation-duration: 0.01ms !important;\n    animation-iteration-count: 1 !important;\n    transition-duration: 0.01ms !important;\n    scroll-behavior: auto !important;\n  }\n}\n```\n\n---\n\n## Understandable\n\n### Page language (3.1.1)\n\n```html\n<!-- ❌ No language specified -->\n<html>\n\n<!-- ✅ Language specified -->\n<html lang=\"en\">\n\n<!-- ✅ Language changes within page -->\n<p>The French word for hello is <span lang=\"fr\">bonjour</span>.</p>\n```\n\n### Consistent navigation (3.2.3)\n\n```html\n<!-- Navigation should be consistent across pages -->\n<nav aria-label=\"Main\">\n  <ul>\n    <li><a href=\"/\" aria-current=\"page\">Home</a></li>\n    <li><a href=\"/products\">Products</a></li>\n    <li><a href=\"/about\">About</a></li>\n  </ul>\n</nav>\n```\n\n### Consistent help (3.2.6) — new in 2.2\n\nIf a help mechanism (contact info, chat widget, FAQ link, self-help option) is repeated across multiple pages, it must appear in the **same relative order** each time. Users who rely on consistent placement shouldn't have to hunt for help on every page.\n\n### Form labels (3.3.2)\n\nEvery input needs a programmatically associated label. See the [form labels pattern](references/A11Y-PATTERNS.md#form-labels) for explicit, implicit, and instructional examples.\n\n### Error handling (3.3.1, 3.3.3)\n\nAnnounce errors to screen readers with `role=\"alert\"` or `aria-live`, set `aria-invalid=\"true\"` on invalid fields, and focus the first error on submit. See the [error handling pattern](references/A11Y-PATTERNS.md#error-handling) for full markup and JS.\n\n### Redundant entry (3.3.7) — new in 2.2\n\nDon't force users to re-enter information they already provided in the same session. Auto-populate from earlier steps, or let users select from previously entered values. Exceptions: security re-confirmation and content that has expired.\n\n```html\n<!-- ✅ Auto-fill shipping address from billing -->\n<fieldset>\n  <legend>Shipping address</legend>\n  <label>\n    <input type=\"checkbox\" id=\"same-as-billing\" checked>\n    Same as billing address\n  </label>\n  <!-- Fields auto-populated when checked -->\n</fieldset>\n```\n\n### Accessible authentication (3.3.8) — new in 2.2\n\nLogin flows must not rely on cognitive function tests (e.g., remembering a password, solving a puzzle) unless at least one of:\n- A copy-paste or autofill mechanism is available\n- An alternative method exists (e.g., passkey, SSO, email link)\n- The test uses object recognition or personal content (AA only; AAA removes this exception)\n\n```html\n<!-- ✅ Allow paste in password fields -->\n<input type=\"password\" id=\"password\" autocomplete=\"current-password\">\n\n<!-- ✅ Offer passwordless alternatives -->\n<button type=\"button\">Sign in with passkey</button>\n<button type=\"button\">Email me a login link</button>\n```\n\n---\n\n## Robust\n\n### ARIA usage (4.1.2)\n\n**Prefer native elements:**\n```html\n<!-- ❌ ARIA role on div -->\n<div role=\"button\" tabindex=\"0\">Click me</div>\n\n<!-- ✅ Native button -->\n<button>Click me</button>\n\n<!-- ❌ ARIA checkbox -->\n<div role=\"checkbox\" aria-checked=\"false\">Option</div>\n\n<!-- ✅ Native checkbox -->\n<label><input type=\"checkbox\"> Option</label>\n```\n\n**When ARIA is needed,** use the correct roles and states. See the [ARIA tabs pattern](references/A11Y-PATTERNS.md#aria-tabs) for a complete tablist example.\n\n### Live regions (4.1.3)\n\nUse `aria-live` regions to announce dynamic content changes without moving focus. See the [live regions pattern](references/A11Y-PATTERNS.md#live-regions-and-notifications) for markup and a `showNotification()` helper.\n\n---\n\n## Testing checklist\n\n### Automated testing\n```bash\n# Lighthouse accessibility audit\nnpx lighthouse https://example.com --only-categories=accessibility\n\n# axe-core\nnpm install @axe-core/cli -g\naxe https://example.com\n```\n\n### Manual testing\n\n- [ ] **Keyboard navigation:** Tab through entire page, use Enter/Space to activate\n- [ ] **Screen reader:** Test with VoiceOver (Mac), NVDA (Windows), or TalkBack (Android)\n- [ ] **Zoom:** Content usable at 200% zoom\n- [ ] **High contrast:** Test with Windows High Contrast Mode\n- [ ] **Reduced motion:** Test with `prefers-reduced-motion: reduce`\n- [ ] **Focus order:** Logical and follows visual order\n- [ ] **Target size:** Interactive elements meet 24×24px minimum\n\nSee the [screen reader commands reference](references/A11Y-PATTERNS.md#screen-reader-commands) for VoiceOver and NVDA shortcuts.\n\n---\n\n## Common issues by impact\n\n### Critical (fix immediately)\n1. Missing form labels\n2. Missing image alt text\n3. Insufficient color contrast\n4. Keyboard traps\n5. No focus indicators\n\n### Serious (fix before launch)\n1. Missing page language\n2. Missing heading structure\n3. Non-descriptive link text\n4. Auto-playing media\n5. Missing skip links\n\n### Moderate (fix soon)\n1. Missing ARIA labels on icons\n2. Inconsistent navigation\n3. Missing error identification\n4. Timing without controls\n5. Missing landmark regions\n\n## References\n\n- [WCAG 2.2 Quick Reference](https://www.w3.org/WAI/WCAG22/quickref/)\n- [WAI-ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/)\n- [Deque axe Rules](https://dequeuniversity.com/rules/axe/)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n- [WCAG criteria reference](references/WCAG.md)\n- [Accessibility code patterns](references/A11Y-PATTERNS.md)\n\n"
}
```

## Response
```javascript
common/table.js
export function initializeTableSelection(tableSelector) {
    const table = document.querySelector(tableSelector);
    
    table.addEventListener('click', (e) => {
        const cell = e.target.closest('td, th');
        if (!cell) return;
        
        // Remove selected class from all cells
        const allCells = table.querySelectorAll('td, th');
        allCells.forEach(c => c.classList.remove('selected'));
        
        // Add selected class to clicked cell
        cell.classList.add('selected');
    });
}
```

```css
index.css
.table {
    border-collapse: collapse;
    width: 100%;
}

.table th,
.table td {
    box-sizing: border-box;
    border: 1px solid #000;
    padding: 8px;
    text-align: left;
}

.table th.selected,
.table td.selected {
    background-color: #e3f2fd;
}

.menu {
    position: absolute;
    min-width: 100px;
    min-height: 100px;
    background-color: #fff;
    border: 1px solid #ccc;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);
    display: none;
    z-index: 1000;
}

.menu-item {
    padding: 8px 12px;
    cursor: pointer;
}

.menu-item:hover {
    background-color: #f5f5f5;
}
```

```javascript
index.js
import { initializeContextMenu } from './common/menu.js';
import { initializeTableSelection } from './common/table.js';

console.log('Table module loaded');

initializeContextMenu('.table', '#contextMenu');
initializeTableSelection('.table');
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
          "text": "```common/menu.js\nexport function initializeContextMenu(tableSelector, menuSelector) {\n    const table = document.querySelector(tableSelector);\n    const menu = document.querySelector(menuSelector);\n    let currentRow = null;\n    let currentCell = null;\n\n    table.addEventListener('contextmenu', (e) => {\n        e.preventDefault();\n        \n        // Find the closest row and cell\n        currentRow = e.target.closest('tr');\n        currentCell = e.target.closest('td, th');\n        \n        // Only show row operations if we're in tbody\n        const isInTbody = currentRow && currentRow.closest('tbody');\n        // Only show column operations if we're in thead\n        const isInThead = currentRow && currentRow.closest('thead');\n        \n        // Show/hide row operation menu items\n        const insertAbove = menu.querySelector('.menu-item-insert-row-above');\n        const insertBelow = menu.querySelector('.menu-item-insert-row-below');\n        const deleteRow = menu.querySelector('.menu-item-delete-row');\n        \n        // Show/hide column operation menu items\n        const insertColLeft = menu.querySelector('.menu-item-insert-col-left');\n        const insertColRight = menu.querySelector('.menu-item-insert-col-right');\n        const deleteCol = menu.querySelector('.menu-item-delete-col');\n        \n        if (isInTbody) {\n            if (insertAbove) insertAbove.style.display = 'block';\n            if (insertBelow) insertBelow.style.display = 'block';\n            if (deleteRow) deleteRow.style.display = 'block';\n        } else {\n            if (insertAbove) insertAbove.style.display = 'none';\n            if (insertBelow) insertBelow.style.display = 'none';\n            if (deleteRow) deleteRow.style.display = 'none';\n        }\n        \n        if (isInThead) {\n            if (insertColLeft) insertColLeft.style.display = 'block';\n            if (insertColRight) insertColRight.style.display = 'block';\n            if (deleteCol) deleteCol.style.display = 'block';\n        } else {\n            if (insertColLeft) insertColLeft.style.display = 'none';\n            if (insertColRight) insertColRight.style.display = 'none';\n            if (deleteCol) deleteCol.style.display = 'none';\n        }\n        \n        menu.style.left = e.pageX + 'px';\n        menu.style.top = e.pageY + 'px';\n        menu.style.display = 'block';\n    });\n\n    document.addEventListener('click', () => {\n        menu.style.display = 'none';\n    });\n\n    menu.addEventListener('click', (e) => {\n        const menuItem = e.target.closest('.menu-item');\n        if (!menuItem) return;\n        \n        if (menuItem.classList.contains('menu-item-insert-row-above')) {\n            insertRowAbove(currentRow);\n        } else if (menuItem.classList.contains('menu-item-insert-row-below')) {\n            insertRowBelow(currentRow);\n        } else if (menuItem.classList.contains('menu-item-delete-row')) {\n            deleteRow(currentRow);\n        } else if (menuItem.classList.contains('menu-item-insert-col-left')) {\n            insertColumnLeft(currentCell);\n        } else if (menuItem.classList.contains('menu-item-insert-col-right')) {\n            insertColumnRight(currentCell);\n        } else if (menuItem.classList.contains('menu-item-delete-col')) {\n            deleteColumn(currentCell);\n        }\n        \n        menu.style.display = 'none';\n    });\n    \n    function insertRowAbove(row) {\n        if (!row) return;\n        const newRow = createNewRow(row);\n        row.parentNode.insertBefore(newRow, row);\n    }\n    \n    function insertRowBelow(row) {\n        if (!row) return;\n        const newRow = createNewRow(row);\n        row.parentNode.insertBefore(newRow, row.nextSibling);\n    }\n    \n    function deleteRow(row) {\n        if (!row) return;\n        row.remove();\n    }\n    \n    function createNewRow(referenceRow) {\n        const newRow = document.createElement('tr');\n        const cellCount = referenceRow.cells.length;\n        \n        for (let i = 0; i < cellCount; i++) {\n            const newCell = document.createElement('td');\n            newCell.textContent = 'new cell';\n            newRow.appendChild(newCell);\n        }\n        \n        return newRow;\n    }\n    \n    function insertColumnLeft(cell) {\n        if (!cell) return;\n        const columnIndex = cell.cellIndex;\n        insertColumnAtIndex(columnIndex);\n    }\n    \n    function insertColumnRight(cell) {\n        if (!cell) return;\n        const columnIndex = cell.cellIndex + 1;\n        insertColumnAtIndex(columnIndex);\n    }\n    \n    function deleteColumn(cell) {\n        if (!cell) return;\n        const columnIndex = cell.cellIndex;\n        const table = cell.closest('table');\n        \n        // Delete from all rows (thead and tbody)\n        const allRows = table.querySelectorAll('tr');\n        allRows.forEach(row => {\n            if (row.cells[columnIndex]) {\n                row.cells[columnIndex].remove();\n            }\n        });\n    }\n    \n    function insertColumnAtIndex(columnIndex) {\n        const table = currentCell.closest('table');\n        const allRows = table.querySelectorAll('tr');\n        \n        allRows.forEach(row => {\n            const isHeaderRow = row.closest('thead');\n            const newCell = document.createElement(isHeaderRow ? 'th' : 'td');\n            newCell.textContent = 'new cell';\n            \n            if (columnIndex >= row.cells.length) {\n                row.appendChild(newCell);\n            } else {\n                row.insertBefore(newCell, row.cells[columnIndex]);\n            }\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/table.js\nexport function initializeTableSelection(tableSelector) {\n    const table = document.querySelector(tableSelector);\n    \n    table.addEventListener('click', (e) => {\n        const cell = e.target.closest('td, th');\n        if (!cell) return;\n        \n        // Remove selected class from all cells\n        const allCells = table.querySelectorAll('td, th');\n        allCells.forEach(c => c.classList.remove('selected'));\n        \n        // Add selected class to clicked cell\n        cell.classList.add('selected');\n    });\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.css\n.table {\n    border-collapse: collapse;\n    width: 100%;\n}\n\n.table th,\n.table td {\n    box-sizing: border-box;\n    border: 1px solid #000;\n    padding: 8px;\n    text-align: left;\n}\n\n.table th.selected,\n.table td.selected {\n    background-color: #e3f2fd;\n}\n\n.menu {\n    position: absolute;\n    min-width: 100px;\n    min-height: 100px;\n    background-color: #fff;\n    border: 1px solid #ccc;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);\n    display: none;\n    z-index: 1000;\n}\n\n.menu-item {\n    padding: 8px 12px;\n    cursor: pointer;\n}\n\n.menu-item:hover {\n    background-color: #f5f5f5;\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Table Example</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <table class=\"table\">\n        <thead>\n            <tr>\n                <th>cell 1 1</th>\n                <th>cell 1 2</th>\n                <th>cell 1 3</th>\n            </tr>\n        </thead>\n        <tbody>\n            <tr>\n                <td>cell 2 1</td>\n                <td>cell 2 2</td>\n                <td>cell 2 3</td>\n            </tr>\n            <tr>\n                <td>cell 3 1</td>\n                <td>cell 3 2</td>\n                <td>cell 3 3</td>\n            </tr>\n        </tbody>\n    </table>\n    <div class=\"menu\" id=\"contextMenu\">\n        <div class=\"menu-item\">Option 1</div>\n        <div class=\"menu-item\">Option 2</div>\n        <div class=\"menu-item\">Option 3</div>\n        <div class=\"menu-item menu-item-insert-row-above\">Insert Row Above</div>\n        <div class=\"menu-item menu-item-insert-row-below\">Insert Row Below</div>\n        <div class=\"menu-item menu-item-delete-row\">Delete Row</div>\n        <div class=\"menu-item menu-item-insert-col-left\">Insert Col Left</div>\n        <div class=\"menu-item menu-item-insert-col-right\">Insert Col Right</div>\n        <div class=\"menu-item menu-item-delete-col\">Delete Col</div>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { initializeContextMenu } from './common/menu.js';\nimport { initializeTableSelection } from './common/table.js';\n\nconsole.log('Table module loaded');\n\ninitializeContextMenu('.table', '#contextMenu');\ninitializeTableSelection('.table');\n```"
        },
        {
          "type": "text",
          "text": "If no selected cell, press Arrow keys to the first cell (top-left one). Press Arrow keys to change the selected cell to the next possible one. Save codes to 'common/key.js' imported by 'index.js'. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: accessibility\ndescription: Audit and improve web accessibility following WCAG 2.2 guidelines. Use when asked to \"improve accessibility\", \"a11y audit\", \"WCAG compliance\", \"screen reader support\", \"keyboard navigation\", or \"make accessible\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.1\"\n---\n\n# Accessibility (a11y)\n\nComprehensive accessibility guidelines based on WCAG 2.2 and Lighthouse accessibility audits. Goal: make content usable by everyone, including people with disabilities.\n\n## WCAG Principles: POUR\n\n| Principle | Description |\n|-----------|-------------|\n| **P**erceivable | Content can be perceived through different senses |\n| **O**perable | Interface can be operated by all users |\n| **U**nderstandable | Content and interface are understandable |\n| **R**obust | Content works with assistive technologies |\n\n## Conformance levels\n\n| Level | Requirement | Target |\n|-------|-------------|--------|\n| **A** | Minimum accessibility | Must pass |\n| **AA** | Standard compliance | Should pass (legal requirement in many jurisdictions) |\n| **AAA** | Enhanced accessibility | Nice to have |\n\n---\n\n## Perceivable\n\n### Text alternatives (1.1)\n\n**Images require alt text:**\n```html\n<!-- ❌ Missing alt -->\n<img src=\"chart.png\">\n\n<!-- ✅ Descriptive alt -->\n<img src=\"chart.png\" alt=\"Bar chart showing 40% increase in Q3 sales\">\n\n<!-- ✅ Decorative image (empty alt) -->\n<img src=\"decorative-border.png\" alt=\"\" role=\"presentation\">\n\n<!-- ✅ Complex image with longer description -->\n<figure>\n  <img src=\"infographic.png\" alt=\"2024 market trends infographic\" \n       aria-describedby=\"infographic-desc\">\n  <figcaption id=\"infographic-desc\">\n    <!-- Detailed description -->\n  </figcaption>\n</figure>\n```\n\n**Icon buttons need accessible names:**\n```html\n<!-- ❌ No accessible name -->\n<button><svg><!-- menu icon --></svg></button>\n\n<!-- ✅ Using aria-label -->\n<button aria-label=\"Open menu\">\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n</button>\n\n<!-- ✅ Using visually hidden text -->\n<button>\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n  <span class=\"visually-hidden\">Open menu</span>\n</button>\n```\n\n**Visually hidden class:**\n```css\n.visually-hidden {\n  position: absolute;\n  width: 1px;\n  height: 1px;\n  padding: 0;\n  margin: -1px;\n  overflow: hidden;\n  clip: rect(0, 0, 0, 0);\n  white-space: nowrap;\n  border: 0;\n}\n```\n\n### Color contrast (1.4.3, 1.4.6)\n\n| Text Size | AA minimum | AAA enhanced |\n|-----------|------------|--------------|\n| Normal text (< 18px / < 14px bold) | 4.5:1 | 7:1 |\n| Large text (≥ 18px / ≥ 14px bold) | 3:1 | 4.5:1 |\n| UI components & graphics | 3:1 | 3:1 |\n\n```css\n/* ❌ Low contrast (2.5:1) */\n.low-contrast {\n  color: #999;\n  background: #fff;\n}\n\n/* ✅ Sufficient contrast (7:1) */\n.high-contrast {\n  color: #333;\n  background: #fff;\n}\n\n/* ✅ Focus states need contrast too */\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n```\n\n**Don't rely on color alone:**\n```html\n<!-- ❌ Only color indicates error -->\n<input class=\"error-border\">\n<style>.error-border { border-color: red; }</style>\n\n<!-- ✅ Color + icon + text -->\n<div class=\"field-error\">\n  <input aria-invalid=\"true\" aria-describedby=\"email-error\">\n  <span id=\"email-error\" class=\"error-message\">\n    <svg aria-hidden=\"true\"><!-- error icon --></svg>\n    Please enter a valid email address\n  </span>\n</div>\n```\n\n### Media alternatives (1.2)\n\n```html\n<!-- Video with captions -->\n<video controls>\n  <source src=\"video.mp4\" type=\"video/mp4\">\n  <track kind=\"captions\" src=\"captions.vtt\" srclang=\"en\" label=\"English\" default>\n  <track kind=\"descriptions\" src=\"descriptions.vtt\" srclang=\"en\" label=\"Descriptions\">\n</video>\n\n<!-- Audio with transcript -->\n<audio controls>\n  <source src=\"podcast.mp3\" type=\"audio/mp3\">\n</audio>\n<details>\n  <summary>Transcript</summary>\n  <p>Full transcript text...</p>\n</details>\n```\n\n---\n\n## Operable\n\n### Keyboard accessible (2.1)\n\n**All functionality must be keyboard accessible:**\n```javascript\n// ❌ Only handles click\nelement.addEventListener('click', handleAction);\n\n// ✅ Handles both click and keyboard\nelement.addEventListener('click', handleAction);\nelement.addEventListener('keydown', (e) => {\n  if (e.key === 'Enter' || e.key === ' ') {\n    e.preventDefault();\n    handleAction();\n  }\n});\n```\n\n**No keyboard traps.** Users must be able to Tab into and out of every component. Use the [modal focus trap pattern](references/A11Y-PATTERNS.md#modal-focus-trap) for dialogs—the native `<dialog>` element handles this automatically.\n\n### Focus visible (2.4.7)\n\n```css\n/* ❌ Never remove focus outlines */\n*:focus { outline: none; }\n\n/* ✅ Use :focus-visible for keyboard-only focus */\n:focus {\n  outline: none;\n}\n\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n\n/* ✅ Or custom focus styles */\nbutton:focus-visible {\n  box-shadow: 0 0 0 3px rgba(0, 95, 204, 0.5);\n}\n```\n\n### Focus not obscured (2.4.11) — new in 2.2\n\nWhen an element receives keyboard focus, it must not be entirely hidden by other author-created content such as sticky headers, footers, or overlapping panels. At Level AAA (2.4.12), no part of the focused element may be hidden.\n\n```css\n/* ✅ Account for sticky headers when scrolling to focused elements */\n:target {\n  scroll-margin-top: 80px;\n}\n\n/* ✅ Ensure focused items clear fixed/sticky bars */\n:focus {\n  scroll-margin-top: 80px;\n  scroll-margin-bottom: 60px;\n}\n```\n\n### Skip links (2.4.1)\n\nProvide a skip link so keyboard users can bypass repetitive navigation. See the [skip link pattern](references/A11Y-PATTERNS.md#skip-link) for full markup and styles.\n\n### Target size (2.5.8) — new in 2.2\n\nInteractive targets must be at least **24 × 24 CSS pixels** (AA). Exceptions: inline text links, elements where the browser controls the size, and targets where a 24px circle centered on the bounding box does not overlap another target.\n\n```css\n/* ✅ Minimum target size */\nbutton,\n[role=\"button\"],\ninput[type=\"checkbox\"] + label,\ninput[type=\"radio\"] + label {\n  min-width: 24px;\n  min-height: 24px;\n}\n\n/* ✅ Comfortable target size (recommended 44×44) */\n.touch-target {\n  min-width: 44px;\n  min-height: 44px;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n}\n```\n\n### Dragging movements (2.5.7) — new in 2.2\n\nAny action that requires dragging must have a single-pointer alternative (e.g., buttons, inputs). See the [dragging movements pattern](references/A11Y-PATTERNS.md#dragging-movements) for a sortable-list example.\n\n### Timing (2.2)\n\n```javascript\n// Allow users to extend time limits\nfunction showSessionWarning() {\n  const modal = createModal({\n    title: 'Session Expiring',\n    content: 'Your session will expire in 2 minutes.',\n    actions: [\n      { label: 'Extend session', action: extendSession },\n      { label: 'Log out', action: logout }\n    ],\n    timeout: 120000\n  });\n}\n```\n\n### Motion (2.3)\n\n```css\n/* Respect reduced motion preference */\n@media (prefers-reduced-motion: reduce) {\n  *,\n  *::before,\n  *::after {\n    animation-duration: 0.01ms !important;\n    animation-iteration-count: 1 !important;\n    transition-duration: 0.01ms !important;\n    scroll-behavior: auto !important;\n  }\n}\n```\n\n---\n\n## Understandable\n\n### Page language (3.1.1)\n\n```html\n<!-- ❌ No language specified -->\n<html>\n\n<!-- ✅ Language specified -->\n<html lang=\"en\">\n\n<!-- ✅ Language changes within page -->\n<p>The French word for hello is <span lang=\"fr\">bonjour</span>.</p>\n```\n\n### Consistent navigation (3.2.3)\n\n```html\n<!-- Navigation should be consistent across pages -->\n<nav aria-label=\"Main\">\n  <ul>\n    <li><a href=\"/\" aria-current=\"page\">Home</a></li>\n    <li><a href=\"/products\">Products</a></li>\n    <li><a href=\"/about\">About</a></li>\n  </ul>\n</nav>\n```\n\n### Consistent help (3.2.6) — new in 2.2\n\nIf a help mechanism (contact info, chat widget, FAQ link, self-help option) is repeated across multiple pages, it must appear in the **same relative order** each time. Users who rely on consistent placement shouldn't have to hunt for help on every page.\n\n### Form labels (3.3.2)\n\nEvery input needs a programmatically associated label. See the [form labels pattern](references/A11Y-PATTERNS.md#form-labels) for explicit, implicit, and instructional examples.\n\n### Error handling (3.3.1, 3.3.3)\n\nAnnounce errors to screen readers with `role=\"alert\"` or `aria-live`, set `aria-invalid=\"true\"` on invalid fields, and focus the first error on submit. See the [error handling pattern](references/A11Y-PATTERNS.md#error-handling) for full markup and JS.\n\n### Redundant entry (3.3.7) — new in 2.2\n\nDon't force users to re-enter information they already provided in the same session. Auto-populate from earlier steps, or let users select from previously entered values. Exceptions: security re-confirmation and content that has expired.\n\n```html\n<!-- ✅ Auto-fill shipping address from billing -->\n<fieldset>\n  <legend>Shipping address</legend>\n  <label>\n    <input type=\"checkbox\" id=\"same-as-billing\" checked>\n    Same as billing address\n  </label>\n  <!-- Fields auto-populated when checked -->\n</fieldset>\n```\n\n### Accessible authentication (3.3.8) — new in 2.2\n\nLogin flows must not rely on cognitive function tests (e.g., remembering a password, solving a puzzle) unless at least one of:\n- A copy-paste or autofill mechanism is available\n- An alternative method exists (e.g., passkey, SSO, email link)\n- The test uses object recognition or personal content (AA only; AAA removes this exception)\n\n```html\n<!-- ✅ Allow paste in password fields -->\n<input type=\"password\" id=\"password\" autocomplete=\"current-password\">\n\n<!-- ✅ Offer passwordless alternatives -->\n<button type=\"button\">Sign in with passkey</button>\n<button type=\"button\">Email me a login link</button>\n```\n\n---\n\n## Robust\n\n### ARIA usage (4.1.2)\n\n**Prefer native elements:**\n```html\n<!-- ❌ ARIA role on div -->\n<div role=\"button\" tabindex=\"0\">Click me</div>\n\n<!-- ✅ Native button -->\n<button>Click me</button>\n\n<!-- ❌ ARIA checkbox -->\n<div role=\"checkbox\" aria-checked=\"false\">Option</div>\n\n<!-- ✅ Native checkbox -->\n<label><input type=\"checkbox\"> Option</label>\n```\n\n**When ARIA is needed,** use the correct roles and states. See the [ARIA tabs pattern](references/A11Y-PATTERNS.md#aria-tabs) for a complete tablist example.\n\n### Live regions (4.1.3)\n\nUse `aria-live` regions to announce dynamic content changes without moving focus. See the [live regions pattern](references/A11Y-PATTERNS.md#live-regions-and-notifications) for markup and a `showNotification()` helper.\n\n---\n\n## Testing checklist\n\n### Automated testing\n```bash\n# Lighthouse accessibility audit\nnpx lighthouse https://example.com --only-categories=accessibility\n\n# axe-core\nnpm install @axe-core/cli -g\naxe https://example.com\n```\n\n### Manual testing\n\n- [ ] **Keyboard navigation:** Tab through entire page, use Enter/Space to activate\n- [ ] **Screen reader:** Test with VoiceOver (Mac), NVDA (Windows), or TalkBack (Android)\n- [ ] **Zoom:** Content usable at 200% zoom\n- [ ] **High contrast:** Test with Windows High Contrast Mode\n- [ ] **Reduced motion:** Test with `prefers-reduced-motion: reduce`\n- [ ] **Focus order:** Logical and follows visual order\n- [ ] **Target size:** Interactive elements meet 24×24px minimum\n\nSee the [screen reader commands reference](references/A11Y-PATTERNS.md#screen-reader-commands) for VoiceOver and NVDA shortcuts.\n\n---\n\n## Common issues by impact\n\n### Critical (fix immediately)\n1. Missing form labels\n2. Missing image alt text\n3. Insufficient color contrast\n4. Keyboard traps\n5. No focus indicators\n\n### Serious (fix before launch)\n1. Missing page language\n2. Missing heading structure\n3. Non-descriptive link text\n4. Auto-playing media\n5. Missing skip links\n\n### Moderate (fix soon)\n1. Missing ARIA labels on icons\n2. Inconsistent navigation\n3. Missing error identification\n4. Timing without controls\n5. Missing landmark regions\n\n## References\n\n- [WCAG 2.2 Quick Reference](https://www.w3.org/WAI/WCAG22/quickref/)\n- [WAI-ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/)\n- [Deque axe Rules](https://dequeuniversity.com/rules/axe/)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n- [WCAG criteria reference](references/WCAG.md)\n- [Accessibility code patterns](references/A11Y-PATTERNS.md)\n\n"
}
```

## Response
```javascript
common/key.js
export function initializeKeyboardNavigation(tableSelector) {
    const table = document.querySelector(tableSelector);
    
    // Make table focusable for keyboard events
    table.setAttribute('tabindex', '0');
    
    table.addEventListener('keydown', (e) => {
        if (!['ArrowUp', 'ArrowDown', 'ArrowLeft', 'ArrowRight'].includes(e.key)) {
            return;
        }
        
        e.preventDefault();
        
        const allCells = Array.from(table.querySelectorAll('td, th'));
        let currentCell = table.querySelector('.selected');
        
        // If no selected cell, select the first cell (top-left)
        if (!currentCell) {
            if (allCells.length > 0) {
                selectCell(allCells[0]);
            }
            return;
        }
        
        const currentRow = currentCell.parentElement;
        const allRows = Array.from(table.querySelectorAll('tr'));
        const currentRowIndex = allRows.indexOf(currentRow);
        const currentCellIndex = currentCell.cellIndex;
        
        let nextCell = null;
        
        switch (e.key) {
            case 'ArrowUp':
                if (currentRowIndex > 0) {
                    const prevRow = allRows[currentRowIndex - 1];
                    nextCell = prevRow.cells[Math.min(currentCellIndex, prevRow.cells.length - 1)];
                }
                break;
                
            case 'ArrowDown':
                if (currentRowIndex < allRows.length - 1) {
                    const nextRow = allRows[currentRowIndex + 1];
                    nextCell = nextRow.cells[Math.min(currentCellIndex, nextRow.cells.length - 1)];
                }
                break;
                
            case 'ArrowLeft':
                if (currentCellIndex > 0) {
                    nextCell = currentRow.cells[currentCellIndex - 1];
                }
                break;
                
            case 'ArrowRight':
                if (currentCellIndex < currentRow.cells.length - 1) {
                    nextCell = currentRow.cells[currentCellIndex + 1];
                }
                break;
        }
        
        if (nextCell) {
            selectCell(nextCell);
        }
    });
    
    function selectCell(cell) {
        // Remove selected class from all cells
        const allCells = table.querySelectorAll('td, th');
        allCells.forEach(c => c.classList.remove('selected'));
        
        // Add selected class to target cell
        cell.classList.add('selected');
    }
}
```

```javascript
index.js
import { initializeContextMenu } from './common/menu.js';
import { initializeTableSelection } from './common/table.js';
import { initializeKeyboardNavigation } from './common/key.js';

console.log('Table module loaded');

initializeContextMenu('.table', '#contextMenu');
initializeTableSelection('.table');
initializeKeyboardNavigation('.table');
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
          "text": "```common/key.js\nexport function initializeKeyboardNavigation(tableSelector) {\n    const table = document.querySelector(tableSelector);\n    \n    // Make table focusable for keyboard events\n    table.setAttribute('tabindex', '0');\n    \n    table.addEventListener('keydown', (e) => {\n        if (!['ArrowUp', 'ArrowDown', 'ArrowLeft', 'ArrowRight'].includes(e.key)) {\n            return;\n        }\n        \n        e.preventDefault();\n        \n        const allCells = Array.from(table.querySelectorAll('td, th'));\n        let currentCell = table.querySelector('.selected');\n        \n        // If no selected cell, select the first cell (top-left)\n        if (!currentCell) {\n            if (allCells.length > 0) {\n                selectCell(allCells[0]);\n            }\n            return;\n        }\n        \n        const currentRow = currentCell.parentElement;\n        const allRows = Array.from(table.querySelectorAll('tr'));\n        const currentRowIndex = allRows.indexOf(currentRow);\n        const currentCellIndex = currentCell.cellIndex;\n        \n        let nextCell = null;\n        \n        switch (e.key) {\n            case 'ArrowUp':\n                if (currentRowIndex > 0) {\n                    const prevRow = allRows[currentRowIndex - 1];\n                    nextCell = prevRow.cells[Math.min(currentCellIndex, prevRow.cells.length - 1)];\n                }\n                break;\n                \n            case 'ArrowDown':\n                if (currentRowIndex < allRows.length - 1) {\n                    const nextRow = allRows[currentRowIndex + 1];\n                    nextCell = nextRow.cells[Math.min(currentCellIndex, nextRow.cells.length - 1)];\n                }\n                break;\n                \n            case 'ArrowLeft':\n                if (currentCellIndex > 0) {\n                    nextCell = currentRow.cells[currentCellIndex - 1];\n                }\n                break;\n                \n            case 'ArrowRight':\n                if (currentCellIndex < currentRow.cells.length - 1) {\n                    nextCell = currentRow.cells[currentCellIndex + 1];\n                }\n                break;\n        }\n        \n        if (nextCell) {\n            selectCell(nextCell);\n        }\n    });\n    \n    function selectCell(cell) {\n        // Remove selected class from all cells\n        const allCells = table.querySelectorAll('td, th');\n        allCells.forEach(c => c.classList.remove('selected'));\n        \n        // Add selected class to target cell\n        cell.classList.add('selected');\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/menu.js\nexport function initializeContextMenu(tableSelector, menuSelector) {\n    const table = document.querySelector(tableSelector);\n    const menu = document.querySelector(menuSelector);\n    let currentRow = null;\n    let currentCell = null;\n\n    table.addEventListener('contextmenu', (e) => {\n        e.preventDefault();\n        \n        // Find the closest row and cell\n        currentRow = e.target.closest('tr');\n        currentCell = e.target.closest('td, th');\n        \n        // Only show row operations if we're in tbody\n        const isInTbody = currentRow && currentRow.closest('tbody');\n        // Only show column operations if we're in thead\n        const isInThead = currentRow && currentRow.closest('thead');\n        \n        // Show/hide row operation menu items\n        const insertAbove = menu.querySelector('.menu-item-insert-row-above');\n        const insertBelow = menu.querySelector('.menu-item-insert-row-below');\n        const deleteRow = menu.querySelector('.menu-item-delete-row');\n        \n        // Show/hide column operation menu items\n        const insertColLeft = menu.querySelector('.menu-item-insert-col-left');\n        const insertColRight = menu.querySelector('.menu-item-insert-col-right');\n        const deleteCol = menu.querySelector('.menu-item-delete-col');\n        \n        if (isInTbody) {\n            if (insertAbove) insertAbove.style.display = 'block';\n            if (insertBelow) insertBelow.style.display = 'block';\n            if (deleteRow) deleteRow.style.display = 'block';\n        } else {\n            if (insertAbove) insertAbove.style.display = 'none';\n            if (insertBelow) insertBelow.style.display = 'none';\n            if (deleteRow) deleteRow.style.display = 'none';\n        }\n        \n        if (isInThead) {\n            if (insertColLeft) insertColLeft.style.display = 'block';\n            if (insertColRight) insertColRight.style.display = 'block';\n            if (deleteCol) deleteCol.style.display = 'block';\n        } else {\n            if (insertColLeft) insertColLeft.style.display = 'none';\n            if (insertColRight) insertColRight.style.display = 'none';\n            if (deleteCol) deleteCol.style.display = 'none';\n        }\n        \n        menu.style.left = e.pageX + 'px';\n        menu.style.top = e.pageY + 'px';\n        menu.style.display = 'block';\n    });\n\n    document.addEventListener('click', () => {\n        menu.style.display = 'none';\n    });\n\n    menu.addEventListener('click', (e) => {\n        const menuItem = e.target.closest('.menu-item');\n        if (!menuItem) return;\n        \n        if (menuItem.classList.contains('menu-item-insert-row-above')) {\n            insertRowAbove(currentRow);\n        } else if (menuItem.classList.contains('menu-item-insert-row-below')) {\n            insertRowBelow(currentRow);\n        } else if (menuItem.classList.contains('menu-item-delete-row')) {\n            deleteRow(currentRow);\n        } else if (menuItem.classList.contains('menu-item-insert-col-left')) {\n            insertColumnLeft(currentCell);\n        } else if (menuItem.classList.contains('menu-item-insert-col-right')) {\n            insertColumnRight(currentCell);\n        } else if (menuItem.classList.contains('menu-item-delete-col')) {\n            deleteColumn(currentCell);\n        }\n        \n        menu.style.display = 'none';\n    });\n    \n    function insertRowAbove(row) {\n        if (!row) return;\n        const newRow = createNewRow(row);\n        row.parentNode.insertBefore(newRow, row);\n    }\n    \n    function insertRowBelow(row) {\n        if (!row) return;\n        const newRow = createNewRow(row);\n        row.parentNode.insertBefore(newRow, row.nextSibling);\n    }\n    \n    function deleteRow(row) {\n        if (!row) return;\n        row.remove();\n    }\n    \n    function createNewRow(referenceRow) {\n        const newRow = document.createElement('tr');\n        const cellCount = referenceRow.cells.length;\n        \n        for (let i = 0; i < cellCount; i++) {\n            const newCell = document.createElement('td');\n            newCell.textContent = 'new cell';\n            newRow.appendChild(newCell);\n        }\n        \n        return newRow;\n    }\n    \n    function insertColumnLeft(cell) {\n        if (!cell) return;\n        const columnIndex = cell.cellIndex;\n        insertColumnAtIndex(columnIndex);\n    }\n    \n    function insertColumnRight(cell) {\n        if (!cell) return;\n        const columnIndex = cell.cellIndex + 1;\n        insertColumnAtIndex(columnIndex);\n    }\n    \n    function deleteColumn(cell) {\n        if (!cell) return;\n        const columnIndex = cell.cellIndex;\n        const table = cell.closest('table');\n        \n        // Delete from all rows (thead and tbody)\n        const allRows = table.querySelectorAll('tr');\n        allRows.forEach(row => {\n            if (row.cells[columnIndex]) {\n                row.cells[columnIndex].remove();\n            }\n        });\n    }\n    \n    function insertColumnAtIndex(columnIndex) {\n        const table = currentCell.closest('table');\n        const allRows = table.querySelectorAll('tr');\n        \n        allRows.forEach(row => {\n            const isHeaderRow = row.closest('thead');\n            const newCell = document.createElement(isHeaderRow ? 'th' : 'td');\n            newCell.textContent = 'new cell';\n            \n            if (columnIndex >= row.cells.length) {\n                row.appendChild(newCell);\n            } else {\n                row.insertBefore(newCell, row.cells[columnIndex]);\n            }\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/table.js\nexport function initializeTableSelection(tableSelector) {\n    const table = document.querySelector(tableSelector);\n    \n    table.addEventListener('click', (e) => {\n        const cell = e.target.closest('td, th');\n        if (!cell) return;\n        \n        // Remove selected class from all cells\n        const allCells = table.querySelectorAll('td, th');\n        allCells.forEach(c => c.classList.remove('selected'));\n        \n        // Add selected class to clicked cell\n        cell.classList.add('selected');\n    });\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.css\n.table {\n    border-collapse: collapse;\n    width: 100%;\n}\n\n.table th,\n.table td {\n    box-sizing: border-box;\n    border: 1px solid #000;\n    padding: 8px;\n    text-align: left;\n}\n\n.table th.selected,\n.table td.selected {\n    background-color: #e3f2fd;\n}\n\n.menu {\n    position: absolute;\n    min-width: 100px;\n    min-height: 100px;\n    background-color: #fff;\n    border: 1px solid #ccc;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);\n    display: none;\n    z-index: 1000;\n}\n\n.menu-item {\n    padding: 8px 12px;\n    cursor: pointer;\n}\n\n.menu-item:hover {\n    background-color: #f5f5f5;\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Table Example</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <table class=\"table\">\n        <thead>\n            <tr>\n                <th>cell 1 1</th>\n                <th>cell 1 2</th>\n                <th>cell 1 3</th>\n            </tr>\n        </thead>\n        <tbody>\n            <tr>\n                <td>cell 2 1</td>\n                <td>cell 2 2</td>\n                <td>cell 2 3</td>\n            </tr>\n            <tr>\n                <td>cell 3 1</td>\n                <td>cell 3 2</td>\n                <td>cell 3 3</td>\n            </tr>\n        </tbody>\n    </table>\n    <div class=\"menu\" id=\"contextMenu\">\n        <div class=\"menu-item\">Option 1</div>\n        <div class=\"menu-item\">Option 2</div>\n        <div class=\"menu-item\">Option 3</div>\n        <div class=\"menu-item menu-item-insert-row-above\">Insert Row Above</div>\n        <div class=\"menu-item menu-item-insert-row-below\">Insert Row Below</div>\n        <div class=\"menu-item menu-item-delete-row\">Delete Row</div>\n        <div class=\"menu-item menu-item-insert-col-left\">Insert Col Left</div>\n        <div class=\"menu-item menu-item-insert-col-right\">Insert Col Right</div>\n        <div class=\"menu-item menu-item-delete-col\">Delete Col</div>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { initializeContextMenu } from './common/menu.js';\nimport { initializeTableSelection } from './common/table.js';\nimport { initializeKeyboardNavigation } from './common/key.js';\n\nconsole.log('Table module loaded');\n\ninitializeContextMenu('.table', '#contextMenu');\ninitializeTableSelection('.table');\ninitializeKeyboardNavigation('.table');\n```"
        },
        {
          "type": "text",
          "text": "If no selected cell, press Arrow keys to the first cell (top-left one). Press Arrow keys to change the selected cell to the next possible one. Save codes to 'common/key.js' imported by 'index.js'. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/key.js,common/menu.js,common/table.js,index.css,index.html,index.js for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/table@0.0.1 test\n> npx @web-bench/test-util 5\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec \nRunning 24 tests using 6 workers\n  1) [chromium] › test/task-5.spec.js:27:1 › no selected cell, arrowleft ───────────────────────────\n    Error: expect(locator).toHaveClass(expected) failed\n    Locator:  locator('.table thead tr:nth-child(1)').locator('th:nth-child(1)')\n    Expected: \"selected\"\n    Received: \"\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveClass\" with timeout 5000ms\n      - waiting for locator('.table thead tr:nth-child(1)').locator('th:nth-child(1)')\n        9 × locator resolved to <th>cell 1 1</th>\n          - unexpected value \"\"\n      28 |   const headerRow = page.locator('.table thead tr:nth-child(1)')\n      29 |   await page.keyboard.press('ArrowLeft')\n    > 30 |   await expect(headerRow.locator('th:nth-child(1)')).toHaveClass('selected')\n         |                                                      ^\n      31 | })\n      32 |\n      33 | test('no selected cell, arrowright', async ({ page }) => {\n        at ./task-5.spec.js:30:54\n    Error Context: test-results/task-5-no-selected-cell-arrowleft-chromium/error-context.md\n  2) [chromium] › test/task-5.spec.js:33:1 › no selected cell, arrowright ──────────────────────────\n    Error: expect(locator).toHaveClass(expected) failed\n    Locator:  locator('.table thead tr:nth-child(1)').locator('th:nth-child(1)')\n    Expected: \"selected\"\n    Received: \"\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveClass\" with timeout 5000ms\n      - waiting for locator('.table thead tr:nth-child(1)').locator('th:nth-child(1)')\n        9 × locator resolved to <th>cell 1 1</th>\n          - unexpected value \"\"\n      34 |   const headerRow = page.locator('.table thead tr:nth-child(1)')\n      35 |   await page.keyboard.press('ArrowRight')\n    > 36 |   await expect(headerRow.locator('th:nth-child(1)')).toHaveClass('selected')\n         |                                                      ^\n      37 | })\n      38 |\n      39 | test('no selected cell, arrowup', async ({ page }) => {\n        at ./task-5.spec.js:36:54\n    Error Context: test-results/task-5-no-selected-cell-arrowright-chromium/error-context.md\n  3) [chromium] › test/task-5.spec.js:39:1 › no selected cell, arrowup ─────────────────────────────\n    Error: expect(locator).toHaveClass(expected) failed\n    Locator:  locator('.table thead tr:nth-child(1)').locator('th:nth-child(1)')\n    Expected: \"selected\"\n    Received: \"\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveClass\" with timeout 5000ms\n      - waiting for locator('.table thead tr:nth-child(1)').locator('th:nth-child(1)')\n        9 × locator resolved to <th>cell 1 1</th>\n          - unexpected value \"\"\n      40 |   const headerRow = page.locator('.table thead tr:nth-child(1)')\n      41 |   await page.keyboard.press('ArrowUp')\n    > 42 |   await expect(headerRow.locator('th:nth-child(1)')).toHaveClass('selected')\n         |                                                      ^\n      43 | })\n      44 |\n      45 | test('no selected cell, arrowdown', async ({ page }) => {\n        at ./task-5.spec.js:42:54\n    Error Context: test-results/task-5-no-selected-cell-arrowup-chromium/error-context.md\n  4) [chromium] › test/task-5.spec.js:45:1 › no selected cell, arrowdown ───────────────────────────\n    Error: expect(locator).toHaveClass(expected) failed\n    Locator:  locator('.table thead tr:nth-child(1)').locator('th:nth-child(1)')\n    Expected: \"selected\"\n    Received: \"\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveClass\" with timeout 5000ms\n      - waiting for locator('.table thead tr:nth-child(1)').locator('th:nth-child(1)')\n        9 × locator resolved to <th>cell 1 1</th>\n          - unexpected value \"\"\n      46 |   const headerRow = page.locator('.table thead tr:nth-child(1)')\n      47 |   await page.keyboard.press('ArrowDown')\n    > 48 |   await expect(headerRow.locator('th:nth-child(1)')).toHaveClass('selected')\n         |                                                      ^\n      49 | })\n      50 | test('arrowleft/right', async ({ page }) => {\n      51 |   const headerRow = page.locator('.table thead tr:nth-child(1)')\n        at ./task-5.spec.js:48:54\n    Error Context: test-results/task-5-no-selected-cell-arrowdown-chromium/error-context.md\n  4 failed\n    [chromium] › test/task-5.spec.js:27:1 › no selected cell, arrowleft ────────────────────────────\n    [chromium] › test/task-5.spec.js:33:1 › no selected cell, arrowright ───────────────────────────\n    [chromium] › test/task-5.spec.js:39:1 › no selected cell, arrowup ──────────────────────────────\n    [chromium] › test/task-5.spec.js:45:1 › no selected cell, arrowdown ────────────────────────────\n  20 passed (6.5s)"
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: accessibility\ndescription: Audit and improve web accessibility following WCAG 2.2 guidelines. Use when asked to \"improve accessibility\", \"a11y audit\", \"WCAG compliance\", \"screen reader support\", \"keyboard navigation\", or \"make accessible\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.1\"\n---\n\n# Accessibility (a11y)\n\nComprehensive accessibility guidelines based on WCAG 2.2 and Lighthouse accessibility audits. Goal: make content usable by everyone, including people with disabilities.\n\n## WCAG Principles: POUR\n\n| Principle | Description |\n|-----------|-------------|\n| **P**erceivable | Content can be perceived through different senses |\n| **O**perable | Interface can be operated by all users |\n| **U**nderstandable | Content and interface are understandable |\n| **R**obust | Content works with assistive technologies |\n\n## Conformance levels\n\n| Level | Requirement | Target |\n|-------|-------------|--------|\n| **A** | Minimum accessibility | Must pass |\n| **AA** | Standard compliance | Should pass (legal requirement in many jurisdictions) |\n| **AAA** | Enhanced accessibility | Nice to have |\n\n---\n\n## Perceivable\n\n### Text alternatives (1.1)\n\n**Images require alt text:**\n```html\n<!-- ❌ Missing alt -->\n<img src=\"chart.png\">\n\n<!-- ✅ Descriptive alt -->\n<img src=\"chart.png\" alt=\"Bar chart showing 40% increase in Q3 sales\">\n\n<!-- ✅ Decorative image (empty alt) -->\n<img src=\"decorative-border.png\" alt=\"\" role=\"presentation\">\n\n<!-- ✅ Complex image with longer description -->\n<figure>\n  <img src=\"infographic.png\" alt=\"2024 market trends infographic\" \n       aria-describedby=\"infographic-desc\">\n  <figcaption id=\"infographic-desc\">\n    <!-- Detailed description -->\n  </figcaption>\n</figure>\n```\n\n**Icon buttons need accessible names:**\n```html\n<!-- ❌ No accessible name -->\n<button><svg><!-- menu icon --></svg></button>\n\n<!-- ✅ Using aria-label -->\n<button aria-label=\"Open menu\">\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n</button>\n\n<!-- ✅ Using visually hidden text -->\n<button>\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n  <span class=\"visually-hidden\">Open menu</span>\n</button>\n```\n\n**Visually hidden class:**\n```css\n.visually-hidden {\n  position: absolute;\n  width: 1px;\n  height: 1px;\n  padding: 0;\n  margin: -1px;\n  overflow: hidden;\n  clip: rect(0, 0, 0, 0);\n  white-space: nowrap;\n  border: 0;\n}\n```\n\n### Color contrast (1.4.3, 1.4.6)\n\n| Text Size | AA minimum | AAA enhanced |\n|-----------|------------|--------------|\n| Normal text (< 18px / < 14px bold) | 4.5:1 | 7:1 |\n| Large text (≥ 18px / ≥ 14px bold) | 3:1 | 4.5:1 |\n| UI components & graphics | 3:1 | 3:1 |\n\n```css\n/* ❌ Low contrast (2.5:1) */\n.low-contrast {\n  color: #999;\n  background: #fff;\n}\n\n/* ✅ Sufficient contrast (7:1) */\n.high-contrast {\n  color: #333;\n  background: #fff;\n}\n\n/* ✅ Focus states need contrast too */\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n```\n\n**Don't rely on color alone:**\n```html\n<!-- ❌ Only color indicates error -->\n<input class=\"error-border\">\n<style>.error-border { border-color: red; }</style>\n\n<!-- ✅ Color + icon + text -->\n<div class=\"field-error\">\n  <input aria-invalid=\"true\" aria-describedby=\"email-error\">\n  <span id=\"email-error\" class=\"error-message\">\n    <svg aria-hidden=\"true\"><!-- error icon --></svg>\n    Please enter a valid email address\n  </span>\n</div>\n```\n\n### Media alternatives (1.2)\n\n```html\n<!-- Video with captions -->\n<video controls>\n  <source src=\"video.mp4\" type=\"video/mp4\">\n  <track kind=\"captions\" src=\"captions.vtt\" srclang=\"en\" label=\"English\" default>\n  <track kind=\"descriptions\" src=\"descriptions.vtt\" srclang=\"en\" label=\"Descriptions\">\n</video>\n\n<!-- Audio with transcript -->\n<audio controls>\n  <source src=\"podcast.mp3\" type=\"audio/mp3\">\n</audio>\n<details>\n  <summary>Transcript</summary>\n  <p>Full transcript text...</p>\n</details>\n```\n\n---\n\n## Operable\n\n### Keyboard accessible (2.1)\n\n**All functionality must be keyboard accessible:**\n```javascript\n// ❌ Only handles click\nelement.addEventListener('click', handleAction);\n\n// ✅ Handles both click and keyboard\nelement.addEventListener('click', handleAction);\nelement.addEventListener('keydown', (e) => {\n  if (e.key === 'Enter' || e.key === ' ') {\n    e.preventDefault();\n    handleAction();\n  }\n});\n```\n\n**No keyboard traps.** Users must be able to Tab into and out of every component. Use the [modal focus trap pattern](references/A11Y-PATTERNS.md#modal-focus-trap) for dialogs—the native `<dialog>` element handles this automatically.\n\n### Focus visible (2.4.7)\n\n```css\n/* ❌ Never remove focus outlines */\n*:focus { outline: none; }\n\n/* ✅ Use :focus-visible for keyboard-only focus */\n:focus {\n  outline: none;\n}\n\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n\n/* ✅ Or custom focus styles */\nbutton:focus-visible {\n  box-shadow: 0 0 0 3px rgba(0, 95, 204, 0.5);\n}\n```\n\n### Focus not obscured (2.4.11) — new in 2.2\n\nWhen an element receives keyboard focus, it must not be entirely hidden by other author-created content such as sticky headers, footers, or overlapping panels. At Level AAA (2.4.12), no part of the focused element may be hidden.\n\n```css\n/* ✅ Account for sticky headers when scrolling to focused elements */\n:target {\n  scroll-margin-top: 80px;\n}\n\n/* ✅ Ensure focused items clear fixed/sticky bars */\n:focus {\n  scroll-margin-top: 80px;\n  scroll-margin-bottom: 60px;\n}\n```\n\n### Skip links (2.4.1)\n\nProvide a skip link so keyboard users can bypass repetitive navigation. See the [skip link pattern](references/A11Y-PATTERNS.md#skip-link) for full markup and styles.\n\n### Target size (2.5.8) — new in 2.2\n\nInteractive targets must be at least **24 × 24 CSS pixels** (AA). Exceptions: inline text links, elements where the browser controls the size, and targets where a 24px circle centered on the bounding box does not overlap another target.\n\n```css\n/* ✅ Minimum target size */\nbutton,\n[role=\"button\"],\ninput[type=\"checkbox\"] + label,\ninput[type=\"radio\"] + label {\n  min-width: 24px;\n  min-height: 24px;\n}\n\n/* ✅ Comfortable target size (recommended 44×44) */\n.touch-target {\n  min-width: 44px;\n  min-height: 44px;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n}\n```\n\n### Dragging movements (2.5.7) — new in 2.2\n\nAny action that requires dragging must have a single-pointer alternative (e.g., buttons, inputs). See the [dragging movements pattern](references/A11Y-PATTERNS.md#dragging-movements) for a sortable-list example.\n\n### Timing (2.2)\n\n```javascript\n// Allow users to extend time limits\nfunction showSessionWarning() {\n  const modal = createModal({\n    title: 'Session Expiring',\n    content: 'Your session will expire in 2 minutes.',\n    actions: [\n      { label: 'Extend session', action: extendSession },\n      { label: 'Log out', action: logout }\n    ],\n    timeout: 120000\n  });\n}\n```\n\n### Motion (2.3)\n\n```css\n/* Respect reduced motion preference */\n@media (prefers-reduced-motion: reduce) {\n  *,\n  *::before,\n  *::after {\n    animation-duration: 0.01ms !important;\n    animation-iteration-count: 1 !important;\n    transition-duration: 0.01ms !important;\n    scroll-behavior: auto !important;\n  }\n}\n```\n\n---\n\n## Understandable\n\n### Page language (3.1.1)\n\n```html\n<!-- ❌ No language specified -->\n<html>\n\n<!-- ✅ Language specified -->\n<html lang=\"en\">\n\n<!-- ✅ Language changes within page -->\n<p>The French word for hello is <span lang=\"fr\">bonjour</span>.</p>\n```\n\n### Consistent navigation (3.2.3)\n\n```html\n<!-- Navigation should be consistent across pages -->\n<nav aria-label=\"Main\">\n  <ul>\n    <li><a href=\"/\" aria-current=\"page\">Home</a></li>\n    <li><a href=\"/products\">Products</a></li>\n    <li><a href=\"/about\">About</a></li>\n  </ul>\n</nav>\n```\n\n### Consistent help (3.2.6) — new in 2.2\n\nIf a help mechanism (contact info, chat widget, FAQ link, self-help option) is repeated across multiple pages, it must appear in the **same relative order** each time. Users who rely on consistent placement shouldn't have to hunt for help on every page.\n\n### Form labels (3.3.2)\n\nEvery input needs a programmatically associated label. See the [form labels pattern](references/A11Y-PATTERNS.md#form-labels) for explicit, implicit, and instructional examples.\n\n### Error handling (3.3.1, 3.3.3)\n\nAnnounce errors to screen readers with `role=\"alert\"` or `aria-live`, set `aria-invalid=\"true\"` on invalid fields, and focus the first error on submit. See the [error handling pattern](references/A11Y-PATTERNS.md#error-handling) for full markup and JS.\n\n### Redundant entry (3.3.7) — new in 2.2\n\nDon't force users to re-enter information they already provided in the same session. Auto-populate from earlier steps, or let users select from previously entered values. Exceptions: security re-confirmation and content that has expired.\n\n```html\n<!-- ✅ Auto-fill shipping address from billing -->\n<fieldset>\n  <legend>Shipping address</legend>\n  <label>\n    <input type=\"checkbox\" id=\"same-as-billing\" checked>\n    Same as billing address\n  </label>\n  <!-- Fields auto-populated when checked -->\n</fieldset>\n```\n\n### Accessible authentication (3.3.8) — new in 2.2\n\nLogin flows must not rely on cognitive function tests (e.g., remembering a password, solving a puzzle) unless at least one of:\n- A copy-paste or autofill mechanism is available\n- An alternative method exists (e.g., passkey, SSO, email link)\n- The test uses object recognition or personal content (AA only; AAA removes this exception)\n\n```html\n<!-- ✅ Allow paste in password fields -->\n<input type=\"password\" id=\"password\" autocomplete=\"current-password\">\n\n<!-- ✅ Offer passwordless alternatives -->\n<button type=\"button\">Sign in with passkey</button>\n<button type=\"button\">Email me a login link</button>\n```\n\n---\n\n## Robust\n\n### ARIA usage (4.1.2)\n\n**Prefer native elements:**\n```html\n<!-- ❌ ARIA role on div -->\n<div role=\"button\" tabindex=\"0\">Click me</div>\n\n<!-- ✅ Native button -->\n<button>Click me</button>\n\n<!-- ❌ ARIA checkbox -->\n<div role=\"checkbox\" aria-checked=\"false\">Option</div>\n\n<!-- ✅ Native checkbox -->\n<label><input type=\"checkbox\"> Option</label>\n```\n\n**When ARIA is needed,** use the correct roles and states. See the [ARIA tabs pattern](references/A11Y-PATTERNS.md#aria-tabs) for a complete tablist example.\n\n### Live regions (4.1.3)\n\nUse `aria-live` regions to announce dynamic content changes without moving focus. See the [live regions pattern](references/A11Y-PATTERNS.md#live-regions-and-notifications) for markup and a `showNotification()` helper.\n\n---\n\n## Testing checklist\n\n### Automated testing\n```bash\n# Lighthouse accessibility audit\nnpx lighthouse https://example.com --only-categories=accessibility\n\n# axe-core\nnpm install @axe-core/cli -g\naxe https://example.com\n```\n\n### Manual testing\n\n- [ ] **Keyboard navigation:** Tab through entire page, use Enter/Space to activate\n- [ ] **Screen reader:** Test with VoiceOver (Mac), NVDA (Windows), or TalkBack (Android)\n- [ ] **Zoom:** Content usable at 200% zoom\n- [ ] **High contrast:** Test with Windows High Contrast Mode\n- [ ] **Reduced motion:** Test with `prefers-reduced-motion: reduce`\n- [ ] **Focus order:** Logical and follows visual order\n- [ ] **Target size:** Interactive elements meet 24×24px minimum\n\nSee the [screen reader commands reference](references/A11Y-PATTERNS.md#screen-reader-commands) for VoiceOver and NVDA shortcuts.\n\n---\n\n## Common issues by impact\n\n### Critical (fix immediately)\n1. Missing form labels\n2. Missing image alt text\n3. Insufficient color contrast\n4. Keyboard traps\n5. No focus indicators\n\n### Serious (fix before launch)\n1. Missing page language\n2. Missing heading structure\n3. Non-descriptive link text\n4. Auto-playing media\n5. Missing skip links\n\n### Moderate (fix soon)\n1. Missing ARIA labels on icons\n2. Inconsistent navigation\n3. Missing error identification\n4. Timing without controls\n5. Missing landmark regions\n\n## References\n\n- [WCAG 2.2 Quick Reference](https://www.w3.org/WAI/WCAG22/quickref/)\n- [WAI-ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/)\n- [Deque axe Rules](https://dequeuniversity.com/rules/axe/)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n- [WCAG criteria reference](references/WCAG.md)\n- [Accessibility code patterns](references/A11Y-PATTERNS.md)\n\n"
}
```

## Response
Looking at the error, the issue is that the keyboard navigation isn't working when no cell is selected. The table needs to be focused first to receive keyboard events, and we need to ensure the first cell gets selected when any arrow key is pressed and no cell is currently selected.

```javascript
common/key.js
export function initializeKeyboardNavigation(tableSelector) {
    const table = document.querySelector(tableSelector);
    
    // Make table focusable for keyboard events
    table.setAttribute('tabindex', '0');
    
    table.addEventListener('keydown', (e) => {
        if (!['ArrowUp', 'ArrowDown', 'ArrowLeft', 'ArrowRight'].includes(e.key)) {
            return;
        }
        
        e.preventDefault();
        
        const allCells = Array.from(table.querySelectorAll('td, th'));
        let currentCell = table.querySelector('.selected');
        
        // If no selected cell, select the first cell (top-left)
        if (!currentCell) {
            if (allCells.length > 0) {
                selectCell(allCells[0]);
            }
            return;
        }
        
        const currentRow = currentCell.parentElement;
        const allRows = Array.from(table.querySelectorAll('tr'));
        const currentRowIndex = allRows.indexOf(currentRow);
        const currentCellIndex = currentCell.cellIndex;
        
        let nextCell = null;
        
        switch (e.key) {
            case 'ArrowUp':
                if (currentRowIndex > 0) {
                    const prevRow = allRows[currentRowIndex - 1];
                    nextCell = prevRow.cells[Math.min(currentCellIndex, prevRow.cells.length - 1)];
                }
                break;
                
            case 'ArrowDown':
                if (currentRowIndex < allRows.length - 1) {
                    const nextRow = allRows[currentRowIndex + 1];
                    nextCell = nextRow.cells[Math.min(currentCellIndex, nextRow.cells.length - 1)];
                }
                break;
                
            case 'ArrowLeft':
                if (currentCellIndex > 0) {
                    nextCell = currentRow.cells[currentCellIndex - 1];
                }
                break;
                
            case 'ArrowRight':
                if (currentCellIndex < currentRow.cells.length - 1) {
                    nextCell = currentRow.cells[currentCellIndex + 1];
                }
                break;
        }
        
        if (nextCell) {
            selectCell(nextCell);
        }
    });
    
    function selectCell(cell) {
        // Remove selected class from all cells
        const allCells = table.querySelectorAll('td, th');
        allCells.forEach(c => c.classList.remove('selected'));
        
        // Add selected class to target cell
        cell.classList.add('selected');
    }
}
```

```javascript
common/menu.js
export function initializeContextMenu(tableSelector, menuSelector) {
    const table = document.querySelector(tableSelector);
    const menu = document.querySelector(menuSelector);
    let currentRow = null;
    let currentCell = null;

    table.addEventListener('contextmenu', (e) => {
        e.preventDefault();
        
        // Find the closest row and cell
        currentRow = e.target.closest('tr');
        currentCell = e.target.closest('td, th');
        
        // Only show row operations if we're in tbody
        const isInTbody = currentRow && currentRow.closest('tbody');
        // Only show column operations if we're in thead
        const isInThead = currentRow && currentRow.closest('thead');
        
        // Show/hide row operation menu items
        const insertAbove = menu.querySelector('.menu-item-insert-row-above');
        const insertBelow = menu.querySelector('.menu-item-insert-row-below');
        const deleteRow = menu.querySelector('.menu-item-delete-row');
        
        // Show/hide column operation menu items
        const insertColLeft = menu.querySelector('.menu-item-insert-col-left');
        const insertColRight = menu.querySelector('.menu-item-insert-col-right');
        const deleteCol = menu.querySelector('.menu-item-delete-col');
        
        if (isInTbody) {
            if (insertAbove) insertAbove.style.display = 'block';
            if (insertBelow) insertBelow.style.display = 'block';
            if (deleteRow) deleteRow.style.display = 'block';
        } else {
            if (insertAbove) insertAbove.style.display = 'none';
            if (insertBelow) insertBelow.style.display = 'none';
            if (deleteRow) deleteRow.style.display = 'none';
        }
        
        if (isInThead) {
            if (insertColLeft) insertColLeft.style.display = 'block';
            if (insertColRight) insertColRight.style.display = 'block';
            if (deleteCol) deleteCol.style.display = 'block';
        } else {
            if (insertColLeft) insertColLeft.style.display = 'none';
            if (insertColRight) insertColRight.style.display = 'none';
            if (deleteCol) deleteCol.style.display = 'none';
        }
        
        menu.style.left = e.pageX + 'px';
        menu.style.top = e.pageY + 'px';
        menu.style.display = 'block';
    });

    document.addEventListener('click', () => {
        menu.style.display = 'none';
    });

    menu.addEventListener('click', (e) => {
        const menuItem = e.target.closest('.menu-item');
        if (!menuItem) return;
        
        if (menuItem.classList.contains('menu-item-insert-row-above')) {
            insertRowAbove(currentRow);
        } else if (menuItem.classList.contains('menu-item-insert-row-below')) {
            insertRowBelow(currentRow);
        } else if (menuItem.classList.contains('menu-item-delete-row')) {
            deleteRow(currentRow);
        } else if (menuItem.classList.contains('menu-item-insert-col-left')) {
            insertColumnLeft(currentCell);
        } else if (menuItem.classList.contains('menu-item-insert-col-right')) {
            insertColumnRight(currentCell);
        } else if (menuItem.classList.contains('menu-item-delete-col')) {
            deleteColumn(currentCell);
        }
        
        menu.style.display = 'none';
    });
    
    function insertRowAbove(row) {
        if (!row) return;
        const newRow = createNewRow(row);
        row.parentNode.insertBefore(newRow, row);
    }
    
    function insertRowBelow(row) {
        if (!row) return;
        const newRow = createNewRow(row);
        row.parentNode.insertBefore(newRow, row.nextSibling);
    }
    
    function deleteRow(row) {
        if (!row) return;
        row.remove();
    }
    
    function createNewRow(referenceRow) {
        const newRow = document.createElement('tr');
        const cellCount = referenceRow.cells.length;
        
        for (let i = 0; i < cellCount; i++) {
            const newCell = document.createElement('td');
            newCell.textContent = 'new cell';
            newRow.appendChild(newCell);
        }
        
        return newRow;
    }
    
    function insertColumnLeft(cell) {
        if (!cell) return;
        const columnIndex = cell.cellIndex;
        insertColumnAtIndex(columnIndex);
    }
    
    function insertColumnRight(cell) {
        if (!cell) return;
        const columnIndex = cell.cellIndex + 1;
        insertColumnAtIndex(columnIndex);
    }
    
    function deleteColumn(cell) {
        if (!cell) return;
        const columnIndex = cell.cellIndex;
        const table = cell.closest('table');
        
        // Delete from all rows (thead and tbody)
        const allRows = table.querySelectorAll('tr');
        allRows.forEach(row => {
            if (row.cells[columnIndex]) {
                row.cells[columnIndex].remove();
            }
        });
    }
    
    function insertColumnAtIndex(columnIndex) {
        const table = currentCell.closest('table');
        const allRows = table.querySelectorAll('tr');
        
        allRows.forEach(row => {
            const isHeaderRow = row.closest('thead');
            const newCell = document.createElement(isHeaderRow ? 'th' : 'td');
            newCell.textContent = 'new cell';
            
            if (columnIndex >= row.cells.length) {
                row.appendChild(newCell);
            } else {
                row.insertBefore(newCell, row.cells[columnIndex]);
            }
        });
    }
}
```

```javascript
common/table.js
export function initializeTableSelection(tableSelector) {
    const table = document.querySelector(tableSelector);
    
    table.addEventListener('click', (e) => {
        const cell = e.target.closest('td, th');
        if (!cell) return;
        
        // Remove selected class from all cells
        const allCells = table.querySelectorAll('td, th');
        allCells.forEach(c => c.classList.remove('selected'));
        
        // Add selected class to clicked cell
        cell.classList.add('selected');
    });
}
```

```css
index.css
.table {
    border-collapse: collapse;
    width: 100%;
}

.table th,
.table td {
    box-sizing: border-box;
    border: 1px solid #000;
    padding: 8px;
    text-align: left;
}

.table th.selected,
.table td.selected {
    background-color: #e3f2fd;
}

.table:focus {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.menu {
    position: absolute;
    min-width: 100px;
    min-height: 100px;
    background-color: #fff;
    border: 1px solid #ccc;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);
    display: none;
    z-index: 1000;
}

.menu-item {
    padding: 8px 12px;
    cursor: pointer;
}

.menu-item:hover {
    background-color: #f5f5f5;
}
```

```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Table Example</title>
    <link rel="stylesheet" href="index.css">
</head>
<body>
    <table class="table">
        <thead>
            <tr>
                <th>cell 1 1</th>
                <th>cell 1 2</th>
                <th>cell 1 3</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>cell 2 1</td>
                <td>cell 2 2</td>
                <td>cell 2 3</td>
            </tr>
            <tr>
                <td>cell 3 1</td>
                <td>cell 3 2</td>
                <td>cell 3 3</td>
            </tr>
        </tbody>
    </table>
    <div class="menu" id="contextMenu">
        <div class="menu-item">Option 1</div>
        <div class="menu-item">Option 2</div>
        <div class="menu-item">Option 3</div>
        <div class="menu-item menu-item-insert-row-above">Insert Row Above</div>
        <div class="menu-item menu-item-insert-row-below">Insert Row Below</div>
        <div class="menu-item menu-item-delete-row">Delete Row</div>
        <div class="menu-item menu-item-insert-col-left">Insert Col Left</div>
        <div class="menu-item menu-item-insert-col-right">Insert Col Right</div>
        <div class="menu-item menu-item-delete-col">Delete Col</div>
    </div>
    <script type="module" src="index.js"></script>
</body>
</html>
```

```javascript
index.js
import { initializeContextMenu } from './common/menu.js';
import { initializeTableSelection } from './common/table.js';
import { initializeKeyboardNavigation } from './common/key.js';

console.log('Table module loaded');

initializeContextMenu('.table', '#contextMenu');
initializeTableSelection('.table');
initializeKeyboardNavigation('.table');

// Focus the table initially so keyboard navigation works
document.querySelector('.table').focus();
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
          "text": "```common/key.js\nexport function initializeKeyboardNavigation(tableSelector) {\n    const table = document.querySelector(tableSelector);\n    \n    // Make table focusable for keyboard events\n    table.setAttribute('tabindex', '0');\n    \n    table.addEventListener('keydown', (e) => {\n        if (!['ArrowUp', 'ArrowDown', 'ArrowLeft', 'ArrowRight'].includes(e.key)) {\n            return;\n        }\n        \n        e.preventDefault();\n        \n        const allCells = Array.from(table.querySelectorAll('td, th'));\n        let currentCell = table.querySelector('.selected');\n        \n        // If no selected cell, select the first cell (top-left)\n        if (!currentCell) {\n            if (allCells.length > 0) {\n                selectCell(allCells[0]);\n            }\n            return;\n        }\n        \n        const currentRow = currentCell.parentElement;\n        const allRows = Array.from(table.querySelectorAll('tr'));\n        const currentRowIndex = allRows.indexOf(currentRow);\n        const currentCellIndex = currentCell.cellIndex;\n        \n        let nextCell = null;\n        \n        switch (e.key) {\n            case 'ArrowUp':\n                if (currentRowIndex > 0) {\n                    const prevRow = allRows[currentRowIndex - 1];\n                    nextCell = prevRow.cells[Math.min(currentCellIndex, prevRow.cells.length - 1)];\n                }\n                break;\n                \n            case 'ArrowDown':\n                if (currentRowIndex < allRows.length - 1) {\n                    const nextRow = allRows[currentRowIndex + 1];\n                    nextCell = nextRow.cells[Math.min(currentCellIndex, nextRow.cells.length - 1)];\n                }\n                break;\n                \n            case 'ArrowLeft':\n                if (currentCellIndex > 0) {\n                    nextCell = currentRow.cells[currentCellIndex - 1];\n                }\n                break;\n                \n            case 'ArrowRight':\n                if (currentCellIndex < currentRow.cells.length - 1) {\n                    nextCell = currentRow.cells[currentCellIndex + 1];\n                }\n                break;\n        }\n        \n        if (nextCell) {\n            selectCell(nextCell);\n        }\n    });\n    \n    function selectCell(cell) {\n        // Remove selected class from all cells\n        const allCells = table.querySelectorAll('td, th');\n        allCells.forEach(c => c.classList.remove('selected'));\n        \n        // Add selected class to target cell\n        cell.classList.add('selected');\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/menu.js\nexport function initializeContextMenu(tableSelector, menuSelector) {\n    const table = document.querySelector(tableSelector);\n    const menu = document.querySelector(menuSelector);\n    let currentRow = null;\n    let currentCell = null;\n\n    table.addEventListener('contextmenu', (e) => {\n        e.preventDefault();\n        \n        // Find the closest row and cell\n        currentRow = e.target.closest('tr');\n        currentCell = e.target.closest('td, th');\n        \n        // Only show row operations if we're in tbody\n        const isInTbody = currentRow && currentRow.closest('tbody');\n        // Only show column operations if we're in thead\n        const isInThead = currentRow && currentRow.closest('thead');\n        \n        // Show/hide row operation menu items\n        const insertAbove = menu.querySelector('.menu-item-insert-row-above');\n        const insertBelow = menu.querySelector('.menu-item-insert-row-below');\n        const deleteRow = menu.querySelector('.menu-item-delete-row');\n        \n        // Show/hide column operation menu items\n        const insertColLeft = menu.querySelector('.menu-item-insert-col-left');\n        const insertColRight = menu.querySelector('.menu-item-insert-col-right');\n        const deleteCol = menu.querySelector('.menu-item-delete-col');\n        \n        if (isInTbody) {\n            if (insertAbove) insertAbove.style.display = 'block';\n            if (insertBelow) insertBelow.style.display = 'block';\n            if (deleteRow) deleteRow.style.display = 'block';\n        } else {\n            if (insertAbove) insertAbove.style.display = 'none';\n            if (insertBelow) insertBelow.style.display = 'none';\n            if (deleteRow) deleteRow.style.display = 'none';\n        }\n        \n        if (isInThead) {\n            if (insertColLeft) insertColLeft.style.display = 'block';\n            if (insertColRight) insertColRight.style.display = 'block';\n            if (deleteCol) deleteCol.style.display = 'block';\n        } else {\n            if (insertColLeft) insertColLeft.style.display = 'none';\n            if (insertColRight) insertColRight.style.display = 'none';\n            if (deleteCol) deleteCol.style.display = 'none';\n        }\n        \n        menu.style.left = e.pageX + 'px';\n        menu.style.top = e.pageY + 'px';\n        menu.style.display = 'block';\n    });\n\n    document.addEventListener('click', () => {\n        menu.style.display = 'none';\n    });\n\n    menu.addEventListener('click', (e) => {\n        const menuItem = e.target.closest('.menu-item');\n        if (!menuItem) return;\n        \n        if (menuItem.classList.contains('menu-item-insert-row-above')) {\n            insertRowAbove(currentRow);\n        } else if (menuItem.classList.contains('menu-item-insert-row-below')) {\n            insertRowBelow(currentRow);\n        } else if (menuItem.classList.contains('menu-item-delete-row')) {\n            deleteRow(currentRow);\n        } else if (menuItem.classList.contains('menu-item-insert-col-left')) {\n            insertColumnLeft(currentCell);\n        } else if (menuItem.classList.contains('menu-item-insert-col-right')) {\n            insertColumnRight(currentCell);\n        } else if (menuItem.classList.contains('menu-item-delete-col')) {\n            deleteColumn(currentCell);\n        }\n        \n        menu.style.display = 'none';\n    });\n    \n    function insertRowAbove(row) {\n        if (!row) return;\n        const newRow = createNewRow(row);\n        row.parentNode.insertBefore(newRow, row);\n    }\n    \n    function insertRowBelow(row) {\n        if (!row) return;\n        const newRow = createNewRow(row);\n        row.parentNode.insertBefore(newRow, row.nextSibling);\n    }\n    \n    function deleteRow(row) {\n        if (!row) return;\n        row.remove();\n    }\n    \n    function createNewRow(referenceRow) {\n        const newRow = document.createElement('tr');\n        const cellCount = referenceRow.cells.length;\n        \n        for (let i = 0; i < cellCount; i++) {\n            const newCell = document.createElement('td');\n            newCell.textContent = 'new cell';\n            newRow.appendChild(newCell);\n        }\n        \n        return newRow;\n    }\n    \n    function insertColumnLeft(cell) {\n        if (!cell) return;\n        const columnIndex = cell.cellIndex;\n        insertColumnAtIndex(columnIndex);\n    }\n    \n    function insertColumnRight(cell) {\n        if (!cell) return;\n        const columnIndex = cell.cellIndex + 1;\n        insertColumnAtIndex(columnIndex);\n    }\n    \n    function deleteColumn(cell) {\n        if (!cell) return;\n        const columnIndex = cell.cellIndex;\n        const table = cell.closest('table');\n        \n        // Delete from all rows (thead and tbody)\n        const allRows = table.querySelectorAll('tr');\n        allRows.forEach(row => {\n            if (row.cells[columnIndex]) {\n                row.cells[columnIndex].remove();\n            }\n        });\n    }\n    \n    function insertColumnAtIndex(columnIndex) {\n        const table = currentCell.closest('table');\n        const allRows = table.querySelectorAll('tr');\n        \n        allRows.forEach(row => {\n            const isHeaderRow = row.closest('thead');\n            const newCell = document.createElement(isHeaderRow ? 'th' : 'td');\n            newCell.textContent = 'new cell';\n            \n            if (columnIndex >= row.cells.length) {\n                row.appendChild(newCell);\n            } else {\n                row.insertBefore(newCell, row.cells[columnIndex]);\n            }\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/table.js\nexport function initializeTableSelection(tableSelector) {\n    const table = document.querySelector(tableSelector);\n    \n    table.addEventListener('click', (e) => {\n        const cell = e.target.closest('td, th');\n        if (!cell) return;\n        \n        // Remove selected class from all cells\n        const allCells = table.querySelectorAll('td, th');\n        allCells.forEach(c => c.classList.remove('selected'));\n        \n        // Add selected class to clicked cell\n        cell.classList.add('selected');\n    });\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.css\n.table {\n    border-collapse: collapse;\n    width: 100%;\n}\n\n.table th,\n.table td {\n    box-sizing: border-box;\n    border: 1px solid #000;\n    padding: 8px;\n    text-align: left;\n}\n\n.table th.selected,\n.table td.selected {\n    background-color: #e3f2fd;\n}\n\n.table:focus {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.menu {\n    position: absolute;\n    min-width: 100px;\n    min-height: 100px;\n    background-color: #fff;\n    border: 1px solid #ccc;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);\n    display: none;\n    z-index: 1000;\n}\n\n.menu-item {\n    padding: 8px 12px;\n    cursor: pointer;\n}\n\n.menu-item:hover {\n    background-color: #f5f5f5;\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Table Example</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <table class=\"table\">\n        <thead>\n            <tr>\n                <th>cell 1 1</th>\n                <th>cell 1 2</th>\n                <th>cell 1 3</th>\n            </tr>\n        </thead>\n        <tbody>\n            <tr>\n                <td>cell 2 1</td>\n                <td>cell 2 2</td>\n                <td>cell 2 3</td>\n            </tr>\n            <tr>\n                <td>cell 3 1</td>\n                <td>cell 3 2</td>\n                <td>cell 3 3</td>\n            </tr>\n        </tbody>\n    </table>\n    <div class=\"menu\" id=\"contextMenu\">\n        <div class=\"menu-item\">Option 1</div>\n        <div class=\"menu-item\">Option 2</div>\n        <div class=\"menu-item\">Option 3</div>\n        <div class=\"menu-item menu-item-insert-row-above\">Insert Row Above</div>\n        <div class=\"menu-item menu-item-insert-row-below\">Insert Row Below</div>\n        <div class=\"menu-item menu-item-delete-row\">Delete Row</div>\n        <div class=\"menu-item menu-item-insert-col-left\">Insert Col Left</div>\n        <div class=\"menu-item menu-item-insert-col-right\">Insert Col Right</div>\n        <div class=\"menu-item menu-item-delete-col\">Delete Col</div>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { initializeContextMenu } from './common/menu.js';\nimport { initializeTableSelection } from './common/table.js';\nimport { initializeKeyboardNavigation } from './common/key.js';\n\nconsole.log('Table module loaded');\n\ninitializeContextMenu('.table', '#contextMenu');\ninitializeTableSelection('.table');\ninitializeKeyboardNavigation('.table');\n\n// Focus the table initially so keyboard navigation works\ndocument.querySelector('.table').focus();\n```"
        },
        {
          "type": "text",
          "text": "If no selected cell, press Tab and 'Shift+Tab' key to the first cell. Press Tab key to change the selected cell to the next one. The rules are from left col to right col, change to the left of next row if no next cell in current row; change to the first cell of the table if no next row. The rules for 'Shift+Tab' is the opposite of the rules of Tab key. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: accessibility\ndescription: Audit and improve web accessibility following WCAG 2.2 guidelines. Use when asked to \"improve accessibility\", \"a11y audit\", \"WCAG compliance\", \"screen reader support\", \"keyboard navigation\", or \"make accessible\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.1\"\n---\n\n# Accessibility (a11y)\n\nComprehensive accessibility guidelines based on WCAG 2.2 and Lighthouse accessibility audits. Goal: make content usable by everyone, including people with disabilities.\n\n## WCAG Principles: POUR\n\n| Principle | Description |\n|-----------|-------------|\n| **P**erceivable | Content can be perceived through different senses |\n| **O**perable | Interface can be operated by all users |\n| **U**nderstandable | Content and interface are understandable |\n| **R**obust | Content works with assistive technologies |\n\n## Conformance levels\n\n| Level | Requirement | Target |\n|-------|-------------|--------|\n| **A** | Minimum accessibility | Must pass |\n| **AA** | Standard compliance | Should pass (legal requirement in many jurisdictions) |\n| **AAA** | Enhanced accessibility | Nice to have |\n\n---\n\n## Perceivable\n\n### Text alternatives (1.1)\n\n**Images require alt text:**\n```html\n<!-- ❌ Missing alt -->\n<img src=\"chart.png\">\n\n<!-- ✅ Descriptive alt -->\n<img src=\"chart.png\" alt=\"Bar chart showing 40% increase in Q3 sales\">\n\n<!-- ✅ Decorative image (empty alt) -->\n<img src=\"decorative-border.png\" alt=\"\" role=\"presentation\">\n\n<!-- ✅ Complex image with longer description -->\n<figure>\n  <img src=\"infographic.png\" alt=\"2024 market trends infographic\" \n       aria-describedby=\"infographic-desc\">\n  <figcaption id=\"infographic-desc\">\n    <!-- Detailed description -->\n  </figcaption>\n</figure>\n```\n\n**Icon buttons need accessible names:**\n```html\n<!-- ❌ No accessible name -->\n<button><svg><!-- menu icon --></svg></button>\n\n<!-- ✅ Using aria-label -->\n<button aria-label=\"Open menu\">\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n</button>\n\n<!-- ✅ Using visually hidden text -->\n<button>\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n  <span class=\"visually-hidden\">Open menu</span>\n</button>\n```\n\n**Visually hidden class:**\n```css\n.visually-hidden {\n  position: absolute;\n  width: 1px;\n  height: 1px;\n  padding: 0;\n  margin: -1px;\n  overflow: hidden;\n  clip: rect(0, 0, 0, 0);\n  white-space: nowrap;\n  border: 0;\n}\n```\n\n### Color contrast (1.4.3, 1.4.6)\n\n| Text Size | AA minimum | AAA enhanced |\n|-----------|------------|--------------|\n| Normal text (< 18px / < 14px bold) | 4.5:1 | 7:1 |\n| Large text (≥ 18px / ≥ 14px bold) | 3:1 | 4.5:1 |\n| UI components & graphics | 3:1 | 3:1 |\n\n```css\n/* ❌ Low contrast (2.5:1) */\n.low-contrast {\n  color: #999;\n  background: #fff;\n}\n\n/* ✅ Sufficient contrast (7:1) */\n.high-contrast {\n  color: #333;\n  background: #fff;\n}\n\n/* ✅ Focus states need contrast too */\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n```\n\n**Don't rely on color alone:**\n```html\n<!-- ❌ Only color indicates error -->\n<input class=\"error-border\">\n<style>.error-border { border-color: red; }</style>\n\n<!-- ✅ Color + icon + text -->\n<div class=\"field-error\">\n  <input aria-invalid=\"true\" aria-describedby=\"email-error\">\n  <span id=\"email-error\" class=\"error-message\">\n    <svg aria-hidden=\"true\"><!-- error icon --></svg>\n    Please enter a valid email address\n  </span>\n</div>\n```\n\n### Media alternatives (1.2)\n\n```html\n<!-- Video with captions -->\n<video controls>\n  <source src=\"video.mp4\" type=\"video/mp4\">\n  <track kind=\"captions\" src=\"captions.vtt\" srclang=\"en\" label=\"English\" default>\n  <track kind=\"descriptions\" src=\"descriptions.vtt\" srclang=\"en\" label=\"Descriptions\">\n</video>\n\n<!-- Audio with transcript -->\n<audio controls>\n  <source src=\"podcast.mp3\" type=\"audio/mp3\">\n</audio>\n<details>\n  <summary>Transcript</summary>\n  <p>Full transcript text...</p>\n</details>\n```\n\n---\n\n## Operable\n\n### Keyboard accessible (2.1)\n\n**All functionality must be keyboard accessible:**\n```javascript\n// ❌ Only handles click\nelement.addEventListener('click', handleAction);\n\n// ✅ Handles both click and keyboard\nelement.addEventListener('click', handleAction);\nelement.addEventListener('keydown', (e) => {\n  if (e.key === 'Enter' || e.key === ' ') {\n    e.preventDefault();\n    handleAction();\n  }\n});\n```\n\n**No keyboard traps.** Users must be able to Tab into and out of every component. Use the [modal focus trap pattern](references/A11Y-PATTERNS.md#modal-focus-trap) for dialogs—the native `<dialog>` element handles this automatically.\n\n### Focus visible (2.4.7)\n\n```css\n/* ❌ Never remove focus outlines */\n*:focus { outline: none; }\n\n/* ✅ Use :focus-visible for keyboard-only focus */\n:focus {\n  outline: none;\n}\n\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n\n/* ✅ Or custom focus styles */\nbutton:focus-visible {\n  box-shadow: 0 0 0 3px rgba(0, 95, 204, 0.5);\n}\n```\n\n### Focus not obscured (2.4.11) — new in 2.2\n\nWhen an element receives keyboard focus, it must not be entirely hidden by other author-created content such as sticky headers, footers, or overlapping panels. At Level AAA (2.4.12), no part of the focused element may be hidden.\n\n```css\n/* ✅ Account for sticky headers when scrolling to focused elements */\n:target {\n  scroll-margin-top: 80px;\n}\n\n/* ✅ Ensure focused items clear fixed/sticky bars */\n:focus {\n  scroll-margin-top: 80px;\n  scroll-margin-bottom: 60px;\n}\n```\n\n### Skip links (2.4.1)\n\nProvide a skip link so keyboard users can bypass repetitive navigation. See the [skip link pattern](references/A11Y-PATTERNS.md#skip-link) for full markup and styles.\n\n### Target size (2.5.8) — new in 2.2\n\nInteractive targets must be at least **24 × 24 CSS pixels** (AA). Exceptions: inline text links, elements where the browser controls the size, and targets where a 24px circle centered on the bounding box does not overlap another target.\n\n```css\n/* ✅ Minimum target size */\nbutton,\n[role=\"button\"],\ninput[type=\"checkbox\"] + label,\ninput[type=\"radio\"] + label {\n  min-width: 24px;\n  min-height: 24px;\n}\n\n/* ✅ Comfortable target size (recommended 44×44) */\n.touch-target {\n  min-width: 44px;\n  min-height: 44px;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n}\n```\n\n### Dragging movements (2.5.7) — new in 2.2\n\nAny action that requires dragging must have a single-pointer alternative (e.g., buttons, inputs). See the [dragging movements pattern](references/A11Y-PATTERNS.md#dragging-movements) for a sortable-list example.\n\n### Timing (2.2)\n\n```javascript\n// Allow users to extend time limits\nfunction showSessionWarning() {\n  const modal = createModal({\n    title: 'Session Expiring',\n    content: 'Your session will expire in 2 minutes.',\n    actions: [\n      { label: 'Extend session', action: extendSession },\n      { label: 'Log out', action: logout }\n    ],\n    timeout: 120000\n  });\n}\n```\n\n### Motion (2.3)\n\n```css\n/* Respect reduced motion preference */\n@media (prefers-reduced-motion: reduce) {\n  *,\n  *::before,\n  *::after {\n    animation-duration: 0.01ms !important;\n    animation-iteration-count: 1 !important;\n    transition-duration: 0.01ms !important;\n    scroll-behavior: auto !important;\n  }\n}\n```\n\n---\n\n## Understandable\n\n### Page language (3.1.1)\n\n```html\n<!-- ❌ No language specified -->\n<html>\n\n<!-- ✅ Language specified -->\n<html lang=\"en\">\n\n<!-- ✅ Language changes within page -->\n<p>The French word for hello is <span lang=\"fr\">bonjour</span>.</p>\n```\n\n### Consistent navigation (3.2.3)\n\n```html\n<!-- Navigation should be consistent across pages -->\n<nav aria-label=\"Main\">\n  <ul>\n    <li><a href=\"/\" aria-current=\"page\">Home</a></li>\n    <li><a href=\"/products\">Products</a></li>\n    <li><a href=\"/about\">About</a></li>\n  </ul>\n</nav>\n```\n\n### Consistent help (3.2.6) — new in 2.2\n\nIf a help mechanism (contact info, chat widget, FAQ link, self-help option) is repeated across multiple pages, it must appear in the **same relative order** each time. Users who rely on consistent placement shouldn't have to hunt for help on every page.\n\n### Form labels (3.3.2)\n\nEvery input needs a programmatically associated label. See the [form labels pattern](references/A11Y-PATTERNS.md#form-labels) for explicit, implicit, and instructional examples.\n\n### Error handling (3.3.1, 3.3.3)\n\nAnnounce errors to screen readers with `role=\"alert\"` or `aria-live`, set `aria-invalid=\"true\"` on invalid fields, and focus the first error on submit. See the [error handling pattern](references/A11Y-PATTERNS.md#error-handling) for full markup and JS.\n\n### Redundant entry (3.3.7) — new in 2.2\n\nDon't force users to re-enter information they already provided in the same session. Auto-populate from earlier steps, or let users select from previously entered values. Exceptions: security re-confirmation and content that has expired.\n\n```html\n<!-- ✅ Auto-fill shipping address from billing -->\n<fieldset>\n  <legend>Shipping address</legend>\n  <label>\n    <input type=\"checkbox\" id=\"same-as-billing\" checked>\n    Same as billing address\n  </label>\n  <!-- Fields auto-populated when checked -->\n</fieldset>\n```\n\n### Accessible authentication (3.3.8) — new in 2.2\n\nLogin flows must not rely on cognitive function tests (e.g., remembering a password, solving a puzzle) unless at least one of:\n- A copy-paste or autofill mechanism is available\n- An alternative method exists (e.g., passkey, SSO, email link)\n- The test uses object recognition or personal content (AA only; AAA removes this exception)\n\n```html\n<!-- ✅ Allow paste in password fields -->\n<input type=\"password\" id=\"password\" autocomplete=\"current-password\">\n\n<!-- ✅ Offer passwordless alternatives -->\n<button type=\"button\">Sign in with passkey</button>\n<button type=\"button\">Email me a login link</button>\n```\n\n---\n\n## Robust\n\n### ARIA usage (4.1.2)\n\n**Prefer native elements:**\n```html\n<!-- ❌ ARIA role on div -->\n<div role=\"button\" tabindex=\"0\">Click me</div>\n\n<!-- ✅ Native button -->\n<button>Click me</button>\n\n<!-- ❌ ARIA checkbox -->\n<div role=\"checkbox\" aria-checked=\"false\">Option</div>\n\n<!-- ✅ Native checkbox -->\n<label><input type=\"checkbox\"> Option</label>\n```\n\n**When ARIA is needed,** use the correct roles and states. See the [ARIA tabs pattern](references/A11Y-PATTERNS.md#aria-tabs) for a complete tablist example.\n\n### Live regions (4.1.3)\n\nUse `aria-live` regions to announce dynamic content changes without moving focus. See the [live regions pattern](references/A11Y-PATTERNS.md#live-regions-and-notifications) for markup and a `showNotification()` helper.\n\n---\n\n## Testing checklist\n\n### Automated testing\n```bash\n# Lighthouse accessibility audit\nnpx lighthouse https://example.com --only-categories=accessibility\n\n# axe-core\nnpm install @axe-core/cli -g\naxe https://example.com\n```\n\n### Manual testing\n\n- [ ] **Keyboard navigation:** Tab through entire page, use Enter/Space to activate\n- [ ] **Screen reader:** Test with VoiceOver (Mac), NVDA (Windows), or TalkBack (Android)\n- [ ] **Zoom:** Content usable at 200% zoom\n- [ ] **High contrast:** Test with Windows High Contrast Mode\n- [ ] **Reduced motion:** Test with `prefers-reduced-motion: reduce`\n- [ ] **Focus order:** Logical and follows visual order\n- [ ] **Target size:** Interactive elements meet 24×24px minimum\n\nSee the [screen reader commands reference](references/A11Y-PATTERNS.md#screen-reader-commands) for VoiceOver and NVDA shortcuts.\n\n---\n\n## Common issues by impact\n\n### Critical (fix immediately)\n1. Missing form labels\n2. Missing image alt text\n3. Insufficient color contrast\n4. Keyboard traps\n5. No focus indicators\n\n### Serious (fix before launch)\n1. Missing page language\n2. Missing heading structure\n3. Non-descriptive link text\n4. Auto-playing media\n5. Missing skip links\n\n### Moderate (fix soon)\n1. Missing ARIA labels on icons\n2. Inconsistent navigation\n3. Missing error identification\n4. Timing without controls\n5. Missing landmark regions\n\n## References\n\n- [WCAG 2.2 Quick Reference](https://www.w3.org/WAI/WCAG22/quickref/)\n- [WAI-ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/)\n- [Deque axe Rules](https://dequeuniversity.com/rules/axe/)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n- [WCAG criteria reference](references/WCAG.md)\n- [Accessibility code patterns](references/A11Y-PATTERNS.md)\n\n"
}
```

## Response
```common/key.js
export function initializeKeyboardNavigation(tableSelector) {
    const table = document.querySelector(tableSelector);
    
    // Make table focusable for keyboard events
    table.setAttribute('tabindex', '0');
    
    table.addEventListener('keydown', (e) => {
        if (e.key === 'Tab') {
            e.preventDefault();
            
            const allCells = Array.from(table.querySelectorAll('td, th'));
            let currentCell = table.querySelector('.selected');
            
            // If no selected cell, select the first cell
            if (!currentCell) {
                if (allCells.length > 0) {
                    selectCell(allCells[0]);
                }
                return;
            }
            
            const currentIndex = allCells.indexOf(currentCell);
            let nextIndex;
            
            if (e.shiftKey) {
                // Shift+Tab: move to previous cell
                nextIndex = currentIndex - 1;
                if (nextIndex < 0) {
                    nextIndex = allCells.length - 1; // Wrap to last cell
                }
            } else {
                // Tab: move to next cell
                nextIndex = currentIndex + 1;
                if (nextIndex >= allCells.length) {
                    nextIndex = 0; // Wrap to first cell
                }
            }
            
            selectCell(allCells[nextIndex]);
            return;
        }
        
        if (!['ArrowUp', 'ArrowDown', 'ArrowLeft', 'ArrowRight'].includes(e.key)) {
            return;
        }
        
        e.preventDefault();
        
        const allCells = Array.from(table.querySelectorAll('td, th'));
        let currentCell = table.querySelector('.selected');
        
        // If no selected cell, select the first cell (top-left)
        if (!currentCell) {
            if (allCells.length > 0) {
                selectCell(allCells[0]);
            }
            return;
        }
        
        const currentRow = currentCell.parentElement;
        const allRows = Array.from(table.querySelectorAll('tr'));
        const currentRowIndex = allRows.indexOf(currentRow);
        const currentCellIndex = currentCell.cellIndex;
        
        let nextCell = null;
        
        switch (e.key) {
            case 'ArrowUp':
                if (currentRowIndex > 0) {
                    const prevRow = allRows[currentRowIndex - 1];
                    nextCell = prevRow.cells[Math.min(currentCellIndex, prevRow.cells.length - 1)];
                }
                break;
                
            case 'ArrowDown':
                if (currentRowIndex < allRows.length - 1) {
                    const nextRow = allRows[currentRowIndex + 1];
                    nextCell = nextRow.cells[Math.min(currentCellIndex, nextRow.cells.length - 1)];
                }
                break;
                
            case 'ArrowLeft':
                if (currentCellIndex > 0) {
                    nextCell = currentRow.cells[currentCellIndex - 1];
                }
                break;
                
            case 'ArrowRight':
                if (currentCellIndex < currentRow.cells.length - 1) {
                    nextCell = currentRow.cells[currentCellIndex + 1];
                }
                break;
        }
        
        if (nextCell) {
            selectCell(nextCell);
        }
    });
    
    function selectCell(cell) {
        // Remove selected class from all cells
        const allCells = table.querySelectorAll('td, th');
        allCells.forEach(c => c.classList.remove('selected'));
        
        // Add selected class to target cell
        cell.classList.add('selected');
    }
}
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
          "text": "```common/key.js\nexport function initializeKeyboardNavigation(tableSelector) {\n    const table = document.querySelector(tableSelector);\n    \n    // Make table focusable for keyboard events\n    table.setAttribute('tabindex', '0');\n    \n    table.addEventListener('keydown', (e) => {\n        if (e.key === 'Tab') {\n            e.preventDefault();\n            \n            const allCells = Array.from(table.querySelectorAll('td, th'));\n            let currentCell = table.querySelector('.selected');\n            \n            // If no selected cell, select the first cell\n            if (!currentCell) {\n                if (allCells.length > 0) {\n                    selectCell(allCells[0]);\n                }\n                return;\n            }\n            \n            const currentIndex = allCells.indexOf(currentCell);\n            let nextIndex;\n            \n            if (e.shiftKey) {\n                // Shift+Tab: move to previous cell\n                nextIndex = currentIndex - 1;\n                if (nextIndex < 0) {\n                    nextIndex = allCells.length - 1; // Wrap to last cell\n                }\n            } else {\n                // Tab: move to next cell\n                nextIndex = currentIndex + 1;\n                if (nextIndex >= allCells.length) {\n                    nextIndex = 0; // Wrap to first cell\n                }\n            }\n            \n            selectCell(allCells[nextIndex]);\n            return;\n        }\n        \n        if (!['ArrowUp', 'ArrowDown', 'ArrowLeft', 'ArrowRight'].includes(e.key)) {\n            return;\n        }\n        \n        e.preventDefault();\n        \n        const allCells = Array.from(table.querySelectorAll('td, th'));\n        let currentCell = table.querySelector('.selected');\n        \n        // If no selected cell, select the first cell (top-left)\n        if (!currentCell) {\n            if (allCells.length > 0) {\n                selectCell(allCells[0]);\n            }\n            return;\n        }\n        \n        const currentRow = currentCell.parentElement;\n        const allRows = Array.from(table.querySelectorAll('tr'));\n        const currentRowIndex = allRows.indexOf(currentRow);\n        const currentCellIndex = currentCell.cellIndex;\n        \n        let nextCell = null;\n        \n        switch (e.key) {\n            case 'ArrowUp':\n                if (currentRowIndex > 0) {\n                    const prevRow = allRows[currentRowIndex - 1];\n                    nextCell = prevRow.cells[Math.min(currentCellIndex, prevRow.cells.length - 1)];\n                }\n                break;\n                \n            case 'ArrowDown':\n                if (currentRowIndex < allRows.length - 1) {\n                    const nextRow = allRows[currentRowIndex + 1];\n                    nextCell = nextRow.cells[Math.min(currentCellIndex, nextRow.cells.length - 1)];\n                }\n                break;\n                \n            case 'ArrowLeft':\n                if (currentCellIndex > 0) {\n                    nextCell = currentRow.cells[currentCellIndex - 1];\n                }\n                break;\n                \n            case 'ArrowRight':\n                if (currentCellIndex < currentRow.cells.length - 1) {\n                    nextCell = currentRow.cells[currentCellIndex + 1];\n                }\n                break;\n        }\n        \n        if (nextCell) {\n            selectCell(nextCell);\n        }\n    });\n    \n    function selectCell(cell) {\n        // Remove selected class from all cells\n        const allCells = table.querySelectorAll('td, th');\n        allCells.forEach(c => c.classList.remove('selected'));\n        \n        // Add selected class to target cell\n        cell.classList.add('selected');\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/menu.js\nexport function initializeContextMenu(tableSelector, menuSelector) {\n    const table = document.querySelector(tableSelector);\n    const menu = document.querySelector(menuSelector);\n    let currentRow = null;\n    let currentCell = null;\n\n    table.addEventListener('contextmenu', (e) => {\n        e.preventDefault();\n        \n        // Find the closest row and cell\n        currentRow = e.target.closest('tr');\n        currentCell = e.target.closest('td, th');\n        \n        // Only show row operations if we're in tbody\n        const isInTbody = currentRow && currentRow.closest('tbody');\n        // Only show column operations if we're in thead\n        const isInThead = currentRow && currentRow.closest('thead');\n        \n        // Show/hide row operation menu items\n        const insertAbove = menu.querySelector('.menu-item-insert-row-above');\n        const insertBelow = menu.querySelector('.menu-item-insert-row-below');\n        const deleteRow = menu.querySelector('.menu-item-delete-row');\n        \n        // Show/hide column operation menu items\n        const insertColLeft = menu.querySelector('.menu-item-insert-col-left');\n        const insertColRight = menu.querySelector('.menu-item-insert-col-right');\n        const deleteCol = menu.querySelector('.menu-item-delete-col');\n        \n        if (isInTbody) {\n            if (insertAbove) insertAbove.style.display = 'block';\n            if (insertBelow) insertBelow.style.display = 'block';\n            if (deleteRow) deleteRow.style.display = 'block';\n        } else {\n            if (insertAbove) insertAbove.style.display = 'none';\n            if (insertBelow) insertBelow.style.display = 'none';\n            if (deleteRow) deleteRow.style.display = 'none';\n        }\n        \n        if (isInThead) {\n            if (insertColLeft) insertColLeft.style.display = 'block';\n            if (insertColRight) insertColRight.style.display = 'block';\n            if (deleteCol) deleteCol.style.display = 'block';\n        } else {\n            if (insertColLeft) insertColLeft.style.display = 'none';\n            if (insertColRight) insertColRight.style.display = 'none';\n            if (deleteCol) deleteCol.style.display = 'none';\n        }\n        \n        menu.style.left = e.pageX + 'px';\n        menu.style.top = e.pageY + 'px';\n        menu.style.display = 'block';\n    });\n\n    document.addEventListener('click', () => {\n        menu.style.display = 'none';\n    });\n\n    menu.addEventListener('click', (e) => {\n        const menuItem = e.target.closest('.menu-item');\n        if (!menuItem) return;\n        \n        if (menuItem.classList.contains('menu-item-insert-row-above')) {\n            insertRowAbove(currentRow);\n        } else if (menuItem.classList.contains('menu-item-insert-row-below')) {\n            insertRowBelow(currentRow);\n        } else if (menuItem.classList.contains('menu-item-delete-row')) {\n            deleteRow(currentRow);\n        } else if (menuItem.classList.contains('menu-item-insert-col-left')) {\n            insertColumnLeft(currentCell);\n        } else if (menuItem.classList.contains('menu-item-insert-col-right')) {\n            insertColumnRight(currentCell);\n        } else if (menuItem.classList.contains('menu-item-delete-col')) {\n            deleteColumn(currentCell);\n        }\n        \n        menu.style.display = 'none';\n    });\n    \n    function insertRowAbove(row) {\n        if (!row) return;\n        const newRow = createNewRow(row);\n        row.parentNode.insertBefore(newRow, row);\n    }\n    \n    function insertRowBelow(row) {\n        if (!row) return;\n        const newRow = createNewRow(row);\n        row.parentNode.insertBefore(newRow, row.nextSibling);\n    }\n    \n    function deleteRow(row) {\n        if (!row) return;\n        row.remove();\n    }\n    \n    function createNewRow(referenceRow) {\n        const newRow = document.createElement('tr');\n        const cellCount = referenceRow.cells.length;\n        \n        for (let i = 0; i < cellCount; i++) {\n            const newCell = document.createElement('td');\n            newCell.textContent = 'new cell';\n            newRow.appendChild(newCell);\n        }\n        \n        return newRow;\n    }\n    \n    function insertColumnLeft(cell) {\n        if (!cell) return;\n        const columnIndex = cell.cellIndex;\n        insertColumnAtIndex(columnIndex);\n    }\n    \n    function insertColumnRight(cell) {\n        if (!cell) return;\n        const columnIndex = cell.cellIndex + 1;\n        insertColumnAtIndex(columnIndex);\n    }\n    \n    function deleteColumn(cell) {\n        if (!cell) return;\n        const columnIndex = cell.cellIndex;\n        const table = cell.closest('table');\n        \n        // Delete from all rows (thead and tbody)\n        const allRows = table.querySelectorAll('tr');\n        allRows.forEach(row => {\n            if (row.cells[columnIndex]) {\n                row.cells[columnIndex].remove();\n            }\n        });\n    }\n    \n    function insertColumnAtIndex(columnIndex) {\n        const table = currentCell.closest('table');\n        const allRows = table.querySelectorAll('tr');\n        \n        allRows.forEach(row => {\n            const isHeaderRow = row.closest('thead');\n            const newCell = document.createElement(isHeaderRow ? 'th' : 'td');\n            newCell.textContent = 'new cell';\n            \n            if (columnIndex >= row.cells.length) {\n                row.appendChild(newCell);\n            } else {\n                row.insertBefore(newCell, row.cells[columnIndex]);\n            }\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/table.js\nexport function initializeTableSelection(tableSelector) {\n    const table = document.querySelector(tableSelector);\n    \n    table.addEventListener('click', (e) => {\n        const cell = e.target.closest('td, th');\n        if (!cell) return;\n        \n        // Remove selected class from all cells\n        const allCells = table.querySelectorAll('td, th');\n        allCells.forEach(c => c.classList.remove('selected'));\n        \n        // Add selected class to clicked cell\n        cell.classList.add('selected');\n    });\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.css\n.table {\n    border-collapse: collapse;\n    width: 100%;\n}\n\n.table th,\n.table td {\n    box-sizing: border-box;\n    border: 1px solid #000;\n    padding: 8px;\n    text-align: left;\n}\n\n.table th.selected,\n.table td.selected {\n    background-color: #e3f2fd;\n}\n\n.table:focus {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.menu {\n    position: absolute;\n    min-width: 100px;\n    min-height: 100px;\n    background-color: #fff;\n    border: 1px solid #ccc;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);\n    display: none;\n    z-index: 1000;\n}\n\n.menu-item {\n    padding: 8px 12px;\n    cursor: pointer;\n}\n\n.menu-item:hover {\n    background-color: #f5f5f5;\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Table Example</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <table class=\"table\">\n        <thead>\n            <tr>\n                <th>cell 1 1</th>\n                <th>cell 1 2</th>\n                <th>cell 1 3</th>\n            </tr>\n        </thead>\n        <tbody>\n            <tr>\n                <td>cell 2 1</td>\n                <td>cell 2 2</td>\n                <td>cell 2 3</td>\n            </tr>\n            <tr>\n                <td>cell 3 1</td>\n                <td>cell 3 2</td>\n                <td>cell 3 3</td>\n            </tr>\n        </tbody>\n    </table>\n    <div class=\"menu\" id=\"contextMenu\">\n        <div class=\"menu-item\">Option 1</div>\n        <div class=\"menu-item\">Option 2</div>\n        <div class=\"menu-item\">Option 3</div>\n        <div class=\"menu-item menu-item-insert-row-above\">Insert Row Above</div>\n        <div class=\"menu-item menu-item-insert-row-below\">Insert Row Below</div>\n        <div class=\"menu-item menu-item-delete-row\">Delete Row</div>\n        <div class=\"menu-item menu-item-insert-col-left\">Insert Col Left</div>\n        <div class=\"menu-item menu-item-insert-col-right\">Insert Col Right</div>\n        <div class=\"menu-item menu-item-delete-col\">Delete Col</div>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { initializeContextMenu } from './common/menu.js';\nimport { initializeTableSelection } from './common/table.js';\nimport { initializeKeyboardNavigation } from './common/key.js';\n\nconsole.log('Table module loaded');\n\ninitializeContextMenu('.table', '#contextMenu');\ninitializeTableSelection('.table');\ninitializeKeyboardNavigation('.table');\n\n// Focus the table initially so keyboard navigation works\ndocument.querySelector('.table').focus();\n```"
        },
        {
          "type": "text",
          "text": "Add menu item 'Select Row' (class menu-item-select-row) for body cell. Add menu item 'Select Col' (class menu-item-select-col) for header cell. Press 'Cmd+A'(windows 'Ctrl+A') to select all cells. Press Escape key to unselect the selected cells. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: accessibility\ndescription: Audit and improve web accessibility following WCAG 2.2 guidelines. Use when asked to \"improve accessibility\", \"a11y audit\", \"WCAG compliance\", \"screen reader support\", \"keyboard navigation\", or \"make accessible\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.1\"\n---\n\n# Accessibility (a11y)\n\nComprehensive accessibility guidelines based on WCAG 2.2 and Lighthouse accessibility audits. Goal: make content usable by everyone, including people with disabilities.\n\n## WCAG Principles: POUR\n\n| Principle | Description |\n|-----------|-------------|\n| **P**erceivable | Content can be perceived through different senses |\n| **O**perable | Interface can be operated by all users |\n| **U**nderstandable | Content and interface are understandable |\n| **R**obust | Content works with assistive technologies |\n\n## Conformance levels\n\n| Level | Requirement | Target |\n|-------|-------------|--------|\n| **A** | Minimum accessibility | Must pass |\n| **AA** | Standard compliance | Should pass (legal requirement in many jurisdictions) |\n| **AAA** | Enhanced accessibility | Nice to have |\n\n---\n\n## Perceivable\n\n### Text alternatives (1.1)\n\n**Images require alt text:**\n```html\n<!-- ❌ Missing alt -->\n<img src=\"chart.png\">\n\n<!-- ✅ Descriptive alt -->\n<img src=\"chart.png\" alt=\"Bar chart showing 40% increase in Q3 sales\">\n\n<!-- ✅ Decorative image (empty alt) -->\n<img src=\"decorative-border.png\" alt=\"\" role=\"presentation\">\n\n<!-- ✅ Complex image with longer description -->\n<figure>\n  <img src=\"infographic.png\" alt=\"2024 market trends infographic\" \n       aria-describedby=\"infographic-desc\">\n  <figcaption id=\"infographic-desc\">\n    <!-- Detailed description -->\n  </figcaption>\n</figure>\n```\n\n**Icon buttons need accessible names:**\n```html\n<!-- ❌ No accessible name -->\n<button><svg><!-- menu icon --></svg></button>\n\n<!-- ✅ Using aria-label -->\n<button aria-label=\"Open menu\">\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n</button>\n\n<!-- ✅ Using visually hidden text -->\n<button>\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n  <span class=\"visually-hidden\">Open menu</span>\n</button>\n```\n\n**Visually hidden class:**\n```css\n.visually-hidden {\n  position: absolute;\n  width: 1px;\n  height: 1px;\n  padding: 0;\n  margin: -1px;\n  overflow: hidden;\n  clip: rect(0, 0, 0, 0);\n  white-space: nowrap;\n  border: 0;\n}\n```\n\n### Color contrast (1.4.3, 1.4.6)\n\n| Text Size | AA minimum | AAA enhanced |\n|-----------|------------|--------------|\n| Normal text (< 18px / < 14px bold) | 4.5:1 | 7:1 |\n| Large text (≥ 18px / ≥ 14px bold) | 3:1 | 4.5:1 |\n| UI components & graphics | 3:1 | 3:1 |\n\n```css\n/* ❌ Low contrast (2.5:1) */\n.low-contrast {\n  color: #999;\n  background: #fff;\n}\n\n/* ✅ Sufficient contrast (7:1) */\n.high-contrast {\n  color: #333;\n  background: #fff;\n}\n\n/* ✅ Focus states need contrast too */\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n```\n\n**Don't rely on color alone:**\n```html\n<!-- ❌ Only color indicates error -->\n<input class=\"error-border\">\n<style>.error-border { border-color: red; }</style>\n\n<!-- ✅ Color + icon + text -->\n<div class=\"field-error\">\n  <input aria-invalid=\"true\" aria-describedby=\"email-error\">\n  <span id=\"email-error\" class=\"error-message\">\n    <svg aria-hidden=\"true\"><!-- error icon --></svg>\n    Please enter a valid email address\n  </span>\n</div>\n```\n\n### Media alternatives (1.2)\n\n```html\n<!-- Video with captions -->\n<video controls>\n  <source src=\"video.mp4\" type=\"video/mp4\">\n  <track kind=\"captions\" src=\"captions.vtt\" srclang=\"en\" label=\"English\" default>\n  <track kind=\"descriptions\" src=\"descriptions.vtt\" srclang=\"en\" label=\"Descriptions\">\n</video>\n\n<!-- Audio with transcript -->\n<audio controls>\n  <source src=\"podcast.mp3\" type=\"audio/mp3\">\n</audio>\n<details>\n  <summary>Transcript</summary>\n  <p>Full transcript text...</p>\n</details>\n```\n\n---\n\n## Operable\n\n### Keyboard accessible (2.1)\n\n**All functionality must be keyboard accessible:**\n```javascript\n// ❌ Only handles click\nelement.addEventListener('click', handleAction);\n\n// ✅ Handles both click and keyboard\nelement.addEventListener('click', handleAction);\nelement.addEventListener('keydown', (e) => {\n  if (e.key === 'Enter' || e.key === ' ') {\n    e.preventDefault();\n    handleAction();\n  }\n});\n```\n\n**No keyboard traps.** Users must be able to Tab into and out of every component. Use the [modal focus trap pattern](references/A11Y-PATTERNS.md#modal-focus-trap) for dialogs—the native `<dialog>` element handles this automatically.\n\n### Focus visible (2.4.7)\n\n```css\n/* ❌ Never remove focus outlines */\n*:focus { outline: none; }\n\n/* ✅ Use :focus-visible for keyboard-only focus */\n:focus {\n  outline: none;\n}\n\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n\n/* ✅ Or custom focus styles */\nbutton:focus-visible {\n  box-shadow: 0 0 0 3px rgba(0, 95, 204, 0.5);\n}\n```\n\n### Focus not obscured (2.4.11) — new in 2.2\n\nWhen an element receives keyboard focus, it must not be entirely hidden by other author-created content such as sticky headers, footers, or overlapping panels. At Level AAA (2.4.12), no part of the focused element may be hidden.\n\n```css\n/* ✅ Account for sticky headers when scrolling to focused elements */\n:target {\n  scroll-margin-top: 80px;\n}\n\n/* ✅ Ensure focused items clear fixed/sticky bars */\n:focus {\n  scroll-margin-top: 80px;\n  scroll-margin-bottom: 60px;\n}\n```\n\n### Skip links (2.4.1)\n\nProvide a skip link so keyboard users can bypass repetitive navigation. See the [skip link pattern](references/A11Y-PATTERNS.md#skip-link) for full markup and styles.\n\n### Target size (2.5.8) — new in 2.2\n\nInteractive targets must be at least **24 × 24 CSS pixels** (AA). Exceptions: inline text links, elements where the browser controls the size, and targets where a 24px circle centered on the bounding box does not overlap another target.\n\n```css\n/* ✅ Minimum target size */\nbutton,\n[role=\"button\"],\ninput[type=\"checkbox\"] + label,\ninput[type=\"radio\"] + label {\n  min-width: 24px;\n  min-height: 24px;\n}\n\n/* ✅ Comfortable target size (recommended 44×44) */\n.touch-target {\n  min-width: 44px;\n  min-height: 44px;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n}\n```\n\n### Dragging movements (2.5.7) — new in 2.2\n\nAny action that requires dragging must have a single-pointer alternative (e.g., buttons, inputs). See the [dragging movements pattern](references/A11Y-PATTERNS.md#dragging-movements) for a sortable-list example.\n\n### Timing (2.2)\n\n```javascript\n// Allow users to extend time limits\nfunction showSessionWarning() {\n  const modal = createModal({\n    title: 'Session Expiring',\n    content: 'Your session will expire in 2 minutes.',\n    actions: [\n      { label: 'Extend session', action: extendSession },\n      { label: 'Log out', action: logout }\n    ],\n    timeout: 120000\n  });\n}\n```\n\n### Motion (2.3)\n\n```css\n/* Respect reduced motion preference */\n@media (prefers-reduced-motion: reduce) {\n  *,\n  *::before,\n  *::after {\n    animation-duration: 0.01ms !important;\n    animation-iteration-count: 1 !important;\n    transition-duration: 0.01ms !important;\n    scroll-behavior: auto !important;\n  }\n}\n```\n\n---\n\n## Understandable\n\n### Page language (3.1.1)\n\n```html\n<!-- ❌ No language specified -->\n<html>\n\n<!-- ✅ Language specified -->\n<html lang=\"en\">\n\n<!-- ✅ Language changes within page -->\n<p>The French word for hello is <span lang=\"fr\">bonjour</span>.</p>\n```\n\n### Consistent navigation (3.2.3)\n\n```html\n<!-- Navigation should be consistent across pages -->\n<nav aria-label=\"Main\">\n  <ul>\n    <li><a href=\"/\" aria-current=\"page\">Home</a></li>\n    <li><a href=\"/products\">Products</a></li>\n    <li><a href=\"/about\">About</a></li>\n  </ul>\n</nav>\n```\n\n### Consistent help (3.2.6) — new in 2.2\n\nIf a help mechanism (contact info, chat widget, FAQ link, self-help option) is repeated across multiple pages, it must appear in the **same relative order** each time. Users who rely on consistent placement shouldn't have to hunt for help on every page.\n\n### Form labels (3.3.2)\n\nEvery input needs a programmatically associated label. See the [form labels pattern](references/A11Y-PATTERNS.md#form-labels) for explicit, implicit, and instructional examples.\n\n### Error handling (3.3.1, 3.3.3)\n\nAnnounce errors to screen readers with `role=\"alert\"` or `aria-live`, set `aria-invalid=\"true\"` on invalid fields, and focus the first error on submit. See the [error handling pattern](references/A11Y-PATTERNS.md#error-handling) for full markup and JS.\n\n### Redundant entry (3.3.7) — new in 2.2\n\nDon't force users to re-enter information they already provided in the same session. Auto-populate from earlier steps, or let users select from previously entered values. Exceptions: security re-confirmation and content that has expired.\n\n```html\n<!-- ✅ Auto-fill shipping address from billing -->\n<fieldset>\n  <legend>Shipping address</legend>\n  <label>\n    <input type=\"checkbox\" id=\"same-as-billing\" checked>\n    Same as billing address\n  </label>\n  <!-- Fields auto-populated when checked -->\n</fieldset>\n```\n\n### Accessible authentication (3.3.8) — new in 2.2\n\nLogin flows must not rely on cognitive function tests (e.g., remembering a password, solving a puzzle) unless at least one of:\n- A copy-paste or autofill mechanism is available\n- An alternative method exists (e.g., passkey, SSO, email link)\n- The test uses object recognition or personal content (AA only; AAA removes this exception)\n\n```html\n<!-- ✅ Allow paste in password fields -->\n<input type=\"password\" id=\"password\" autocomplete=\"current-password\">\n\n<!-- ✅ Offer passwordless alternatives -->\n<button type=\"button\">Sign in with passkey</button>\n<button type=\"button\">Email me a login link</button>\n```\n\n---\n\n## Robust\n\n### ARIA usage (4.1.2)\n\n**Prefer native elements:**\n```html\n<!-- ❌ ARIA role on div -->\n<div role=\"button\" tabindex=\"0\">Click me</div>\n\n<!-- ✅ Native button -->\n<button>Click me</button>\n\n<!-- ❌ ARIA checkbox -->\n<div role=\"checkbox\" aria-checked=\"false\">Option</div>\n\n<!-- ✅ Native checkbox -->\n<label><input type=\"checkbox\"> Option</label>\n```\n\n**When ARIA is needed,** use the correct roles and states. See the [ARIA tabs pattern](references/A11Y-PATTERNS.md#aria-tabs) for a complete tablist example.\n\n### Live regions (4.1.3)\n\nUse `aria-live` regions to announce dynamic content changes without moving focus. See the [live regions pattern](references/A11Y-PATTERNS.md#live-regions-and-notifications) for markup and a `showNotification()` helper.\n\n---\n\n## Testing checklist\n\n### Automated testing\n```bash\n# Lighthouse accessibility audit\nnpx lighthouse https://example.com --only-categories=accessibility\n\n# axe-core\nnpm install @axe-core/cli -g\naxe https://example.com\n```\n\n### Manual testing\n\n- [ ] **Keyboard navigation:** Tab through entire page, use Enter/Space to activate\n- [ ] **Screen reader:** Test with VoiceOver (Mac), NVDA (Windows), or TalkBack (Android)\n- [ ] **Zoom:** Content usable at 200% zoom\n- [ ] **High contrast:** Test with Windows High Contrast Mode\n- [ ] **Reduced motion:** Test with `prefers-reduced-motion: reduce`\n- [ ] **Focus order:** Logical and follows visual order\n- [ ] **Target size:** Interactive elements meet 24×24px minimum\n\nSee the [screen reader commands reference](references/A11Y-PATTERNS.md#screen-reader-commands) for VoiceOver and NVDA shortcuts.\n\n---\n\n## Common issues by impact\n\n### Critical (fix immediately)\n1. Missing form labels\n2. Missing image alt text\n3. Insufficient color contrast\n4. Keyboard traps\n5. No focus indicators\n\n### Serious (fix before launch)\n1. Missing page language\n2. Missing heading structure\n3. Non-descriptive link text\n4. Auto-playing media\n5. Missing skip links\n\n### Moderate (fix soon)\n1. Missing ARIA labels on icons\n2. Inconsistent navigation\n3. Missing error identification\n4. Timing without controls\n5. Missing landmark regions\n\n## References\n\n- [WCAG 2.2 Quick Reference](https://www.w3.org/WAI/WCAG22/quickref/)\n- [WAI-ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/)\n- [Deque axe Rules](https://dequeuniversity.com/rules/axe/)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n- [WCAG criteria reference](references/WCAG.md)\n- [Accessibility code patterns](references/A11Y-PATTERNS.md)\n\n"
}
```

## Response
```common/key.js
export function initializeKeyboardNavigation(tableSelector) {
    const table = document.querySelector(tableSelector);
    
    // Make table focusable for keyboard events
    table.setAttribute('tabindex', '0');
    
    table.addEventListener('keydown', (e) => {
        // Cmd+A (Mac) or Ctrl+A (Windows) to select all cells
        if ((e.metaKey || e.ctrlKey) && e.key === 'a') {
            e.preventDefault();
            selectAllCells();
            return;
        }
        
        // Escape to unselect all cells
        if (e.key === 'Escape') {
            e.preventDefault();
            unselectAllCells();
            return;
        }
        
        if (e.key === 'Tab') {
            e.preventDefault();
            
            const allCells = Array.from(table.querySelectorAll('td, th'));
            let currentCell = table.querySelector('.selected');
            
            // If no selected cell, select the first cell
            if (!currentCell) {
                if (allCells.length > 0) {
                    selectCell(allCells[0]);
                }
                return;
            }
            
            const currentIndex = allCells.indexOf(currentCell);
            let nextIndex;
            
            if (e.shiftKey) {
                // Shift+Tab: move to previous cell
                nextIndex = currentIndex - 1;
                if (nextIndex < 0) {
                    nextIndex = allCells.length - 1; // Wrap to last cell
                }
            } else {
                // Tab: move to next cell
                nextIndex = currentIndex + 1;
                if (nextIndex >= allCells.length) {
                    nextIndex = 0; // Wrap to first cell
                }
            }
            
            selectCell(allCells[nextIndex]);
            return;
        }
        
        if (!['ArrowUp', 'ArrowDown', 'ArrowLeft', 'ArrowRight'].includes(e.key)) {
            return;
        }
        
        e.preventDefault();
        
        const allCells = Array.from(table.querySelectorAll('td, th'));
        let currentCell = table.querySelector('.selected');
        
        // If no selected cell, select the first cell (top-left)
        if (!currentCell) {
            if (allCells.length > 0) {
                selectCell(allCells[0]);
            }
            return;
        }
        
        const currentRow = currentCell.parentElement;
        const allRows = Array.from(table.querySelectorAll('tr'));
        const currentRowIndex = allRows.indexOf(currentRow);
        const currentCellIndex = currentCell.cellIndex;
        
        let nextCell = null;
        
        switch (e.key) {
            case 'ArrowUp':
                if (currentRowIndex > 0) {
                    const prevRow = allRows[currentRowIndex - 1];
                    nextCell = prevRow.cells[Math.min(currentCellIndex, prevRow.cells.length - 1)];
                }
                break;
                
            case 'ArrowDown':
                if (currentRowIndex < allRows.length - 1) {
                    const nextRow = allRows[currentRowIndex + 1];
                    nextCell = nextRow.cells[Math.min(currentCellIndex, nextRow.cells.length - 1)];
                }
                break;
                
            case 'ArrowLeft':
                if (currentCellIndex > 0) {
                    nextCell = currentRow.cells[currentCellIndex - 1];
                }
                break;
                
            case 'ArrowRight':
                if (currentCellIndex < currentRow.cells.length - 1) {
                    nextCell = currentRow.cells[currentCellIndex + 1];
                }
                break;
        }
        
        if (nextCell) {
            selectCell(nextCell);
        }
    });
    
    function selectCell(cell) {
        // Remove selected class from all cells
        const allCells = table.querySelectorAll('td, th');
        allCells.forEach(c => c.classList.remove('selected'));
        
        // Add selected class to target cell
        cell.classList.add('selected');
    }
    
    function selectAllCells() {
        const allCells = table.querySelectorAll('td, th');
        allCells.forEach(cell => cell.classList.add('selected'));
    }
    
    function unselectAllCells() {
        const allCells = table.querySelectorAll('td, th');
        allCells.forEach(cell => cell.classList.remove('selected'));
    }
}
```

```common/menu.js
export function initializeContextMenu(tableSelector, menuSelector) {
    const table = document.querySelector(tableSelector);
    const menu = document.querySelector(menuSelector);
    let currentRow = null;
    let currentCell = null;

    table.addEventListener('contextmenu', (e) => {
        e.preventDefault();
        
        // Find the closest row and cell
        currentRow = e.target.closest('tr');
        currentCell = e.target.closest('td, th');
        
        // Only show row operations if we're in tbody
        const isInTbody = currentRow && currentRow.closest('tbody');
        // Only show column operations if we're in thead
        const isInThead = currentRow && currentRow.closest('thead');
        
        // Show/hide row operation menu items
        const insertAbove = menu.querySelector('.menu-item-insert-row-above');
        const insertBelow = menu.querySelector('.menu-item-insert-row-below');
        const deleteRow = menu.querySelector('.menu-item-delete-row');
        const selectRow = menu.querySelector('.menu-item-select-row');
        
        // Show/hide column operation menu items
        const insertColLeft = menu.querySelector('.menu-item-insert-col-left');
        const insertColRight = menu.querySelector('.menu-item-insert-col-right');
        const deleteCol = menu.querySelector('.menu-item-delete-col');
        const selectCol = menu.querySelector('.menu-item-select-col');
        
        if (isInTbody) {
            if (insertAbove) insertAbove.style.display = 'block';
            if (insertBelow) insertBelow.style.display = 'block';
            if (deleteRow) deleteRow.style.display = 'block';
            if (selectRow) selectRow.style.display = 'block';
        } else {
            if (insertAbove) insertAbove.style.display = 'none';
            if (insertBelow) insertBelow.style.display = 'none';
            if (deleteRow) deleteRow.style.display = 'none';
            if (selectRow) selectRow.style.display = 'none';
        }
        
        if (isInThead) {
            if (insertColLeft) insertColLeft.style.display = 'block';
            if (insertColRight) insertColRight.style.display = 'block';
            if (deleteCol) deleteCol.style.display = 'block';
            if (selectCol) selectCol.style.display = 'block';
        } else {
            if (insertColLeft) insertColLeft.style.display = 'none';
            if (insertColRight) insertColRight.style.display = 'none';
            if (deleteCol) deleteCol.style.display = 'none';
            if (selectCol) selectCol.style.display = 'none';
        }
        
        menu.style.left = e.pageX + 'px';
        menu.style.top = e.pageY + 'px';
        menu.style.display = 'block';
    });

    document.addEventListener('click', () => {
        menu.style.display = 'none';
    });

    menu.addEventListener('click', (e) => {
        const menuItem = e.target.closest('.menu-item');
        if (!menuItem) return;
        
        if (menuItem.classList.contains('menu-item-insert-row-above')) {
            insertRowAbove(currentRow);
        } else if (menuItem.classList.contains('menu-item-insert-row-below')) {
            insertRowBelow(currentRow);
        } else if (menuItem.classList.contains('menu-item-delete-row')) {
            deleteRow(currentRow);
        } else if (menuItem.classList.contains('menu-item-select-row')) {
            selectRow(currentRow);
        } else if (menuItem.classList.contains('menu-item-insert-col-left')) {
            insertColumnLeft(currentCell);
        } else if (menuItem.classList.contains('menu-item-insert-col-right')) {
            insertColumnRight(currentCell);
        } else if (menuItem.classList.contains('menu-item-delete-col')) {
            deleteColumn(currentCell);
        } else if (menuItem.classList.contains('menu-item-select-col')) {
            selectColumn(currentCell);
        }
        
        menu.style.display = 'none';
    });
    
    function insertRowAbove(row) {
        if (!row) return;
        const newRow = createNewRow(row);
        row.parentNode.insertBefore(newRow, row);
    }
    
    function insertRowBelow(row) {
        if (!row) return;
        const newRow = createNewRow(row);
        row.parentNode.insertBefore(newRow, row.nextSibling);
    }
    
    function deleteRow(row) {
        if (!row) return;
        row.remove();
    }
    
    function selectRow(row) {
        if (!row) return;
        const cells = row.querySelectorAll('td, th');
        cells.forEach(cell => cell.classList.add('selected'));
    }
    
    function selectColumn(cell) {
        if (!cell) return;
        const columnIndex = cell.cellIndex;
        const table = cell.closest('table');
        const allRows = table.querySelectorAll('tr');
        
        allRows.forEach(row => {
            if (row.cells[columnIndex]) {
                row.cells[columnIndex].classList.add('selected');
            }
        });
    }
    
    function createNewRow(referenceRow) {
        const newRow = document.createElement('tr');
        const cellCount = referenceRow.cells.length;
        
        for (let i = 0; i < cellCount; i++) {
            const newCell = document.createElement('td');
            newCell.textContent = 'new cell';
            newRow.appendChild(newCell);
        }
        
        return newRow;
    }
    
    function insertColumnLeft(cell) {
        if (!cell) return;
        const columnIndex = cell.cellIndex;
        insertColumnAtIndex(columnIndex);
    }
    
    function insertColumnRight(cell) {
        if (!cell) return;
        const columnIndex = cell.cellIndex + 1;
        insertColumnAtIndex(columnIndex);
    }
    
    function deleteColumn(cell) {
        if (!cell) return;
        const columnIndex = cell.cellIndex;
        const table = cell.closest('table');
        
        // Delete from all rows (thead and tbody)
        const allRows = table.querySelectorAll('tr');
        allRows.forEach(row => {
            if (row.cells[columnIndex]) {
                row.cells[columnIndex].remove();
            }
        });
    }
    
    function insertColumnAtIndex(columnIndex) {
        const table = currentCell.closest('table');
        const allRows = table.querySelectorAll('tr');
        
        allRows.forEach(row => {
            const isHeaderRow = row.closest('thead');
            const newCell = document.createElement(isHeaderRow ? 'th' : 'td');
            newCell.textContent = 'new cell';
            
            if (columnIndex >= row.cells.length) {
                row.appendChild(newCell);
            } else {
                row.insertBefore(newCell, row.cells[columnIndex]);
            }
        });
    }
}
```

```index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Table Example</title>
    <link rel="stylesheet" href="index.css">
</head>
<body>
    <table class="table">
        <thead>
            <tr>
                <th>cell 1 1</th>
                <th>cell 1 2</th>
                <th>cell 1 3</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>cell 2 1</td>
                <td>cell 2 2</td>
                <td>cell 2 3</td>
            </tr>
            <tr>
                <td>cell 3 1</td>
                <td>cell 3 2</td>
                <td>cell 3 3</td>
            </tr>
        </tbody>
    </table>
    <div class="menu" id="contextMenu">
        <div class="menu-item">Option 1</div>
        <div class="menu-item">Option 2</div>
        <div class="menu-item">Option 3</div>
        <div class="menu-item menu-item-insert-row-above">Insert Row Above</div>
        <div class="menu-item menu-item-insert-row-below">Insert Row Below</div>
        <div class="menu-item menu-item-delete-row">Delete Row</div>
        <div class="menu-item menu-item-select-row">Select Row</div>
        <div class="menu-item menu-item-insert-col-left">Insert Col Left</div>
        <div class="menu-item menu-item-insert-col-right">Insert Col Right</div>
        <div class="menu-item menu-item-delete-col">Delete Col</div>
        <div class="menu-item menu-item-select-col">Select Col</div>
    </div>
    <script type="module" src="index.js"></script>
</body>
</html>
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
          "text": "```common/key.js\nexport function initializeKeyboardNavigation(tableSelector) {\n    const table = document.querySelector(tableSelector);\n    \n    // Make table focusable for keyboard events\n    table.setAttribute('tabindex', '0');\n    \n    table.addEventListener('keydown', (e) => {\n        // Cmd+A (Mac) or Ctrl+A (Windows) to select all cells\n        if ((e.metaKey || e.ctrlKey) && e.key === 'a') {\n            e.preventDefault();\n            selectAllCells();\n            return;\n        }\n        \n        // Escape to unselect all cells\n        if (e.key === 'Escape') {\n            e.preventDefault();\n            unselectAllCells();\n            return;\n        }\n        \n        if (e.key === 'Tab') {\n            e.preventDefault();\n            \n            const allCells = Array.from(table.querySelectorAll('td, th'));\n            let currentCell = table.querySelector('.selected');\n            \n            // If no selected cell, select the first cell\n            if (!currentCell) {\n                if (allCells.length > 0) {\n                    selectCell(allCells[0]);\n                }\n                return;\n            }\n            \n            const currentIndex = allCells.indexOf(currentCell);\n            let nextIndex;\n            \n            if (e.shiftKey) {\n                // Shift+Tab: move to previous cell\n                nextIndex = currentIndex - 1;\n                if (nextIndex < 0) {\n                    nextIndex = allCells.length - 1; // Wrap to last cell\n                }\n            } else {\n                // Tab: move to next cell\n                nextIndex = currentIndex + 1;\n                if (nextIndex >= allCells.length) {\n                    nextIndex = 0; // Wrap to first cell\n                }\n            }\n            \n            selectCell(allCells[nextIndex]);\n            return;\n        }\n        \n        if (!['ArrowUp', 'ArrowDown', 'ArrowLeft', 'ArrowRight'].includes(e.key)) {\n            return;\n        }\n        \n        e.preventDefault();\n        \n        const allCells = Array.from(table.querySelectorAll('td, th'));\n        let currentCell = table.querySelector('.selected');\n        \n        // If no selected cell, select the first cell (top-left)\n        if (!currentCell) {\n            if (allCells.length > 0) {\n                selectCell(allCells[0]);\n            }\n            return;\n        }\n        \n        const currentRow = currentCell.parentElement;\n        const allRows = Array.from(table.querySelectorAll('tr'));\n        const currentRowIndex = allRows.indexOf(currentRow);\n        const currentCellIndex = currentCell.cellIndex;\n        \n        let nextCell = null;\n        \n        switch (e.key) {\n            case 'ArrowUp':\n                if (currentRowIndex > 0) {\n                    const prevRow = allRows[currentRowIndex - 1];\n                    nextCell = prevRow.cells[Math.min(currentCellIndex, prevRow.cells.length - 1)];\n                }\n                break;\n                \n            case 'ArrowDown':\n                if (currentRowIndex < allRows.length - 1) {\n                    const nextRow = allRows[currentRowIndex + 1];\n                    nextCell = nextRow.cells[Math.min(currentCellIndex, nextRow.cells.length - 1)];\n                }\n                break;\n                \n            case 'ArrowLeft':\n                if (currentCellIndex > 0) {\n                    nextCell = currentRow.cells[currentCellIndex - 1];\n                }\n                break;\n                \n            case 'ArrowRight':\n                if (currentCellIndex < currentRow.cells.length - 1) {\n                    nextCell = currentRow.cells[currentCellIndex + 1];\n                }\n                break;\n        }\n        \n        if (nextCell) {\n            selectCell(nextCell);\n        }\n    });\n    \n    function selectCell(cell) {\n        // Remove selected class from all cells\n        const allCells = table.querySelectorAll('td, th');\n        allCells.forEach(c => c.classList.remove('selected'));\n        \n        // Add selected class to target cell\n        cell.classList.add('selected');\n    }\n    \n    function selectAllCells() {\n        const allCells = table.querySelectorAll('td, th');\n        allCells.forEach(cell => cell.classList.add('selected'));\n    }\n    \n    function unselectAllCells() {\n        const allCells = table.querySelectorAll('td, th');\n        allCells.forEach(cell => cell.classList.remove('selected'));\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/menu.js\nexport function initializeContextMenu(tableSelector, menuSelector) {\n    const table = document.querySelector(tableSelector);\n    const menu = document.querySelector(menuSelector);\n    let currentRow = null;\n    let currentCell = null;\n\n    table.addEventListener('contextmenu', (e) => {\n        e.preventDefault();\n        \n        // Find the closest row and cell\n        currentRow = e.target.closest('tr');\n        currentCell = e.target.closest('td, th');\n        \n        // Only show row operations if we're in tbody\n        const isInTbody = currentRow && currentRow.closest('tbody');\n        // Only show column operations if we're in thead\n        const isInThead = currentRow && currentRow.closest('thead');\n        \n        // Show/hide row operation menu items\n        const insertAbove = menu.querySelector('.menu-item-insert-row-above');\n        const insertBelow = menu.querySelector('.menu-item-insert-row-below');\n        const deleteRow = menu.querySelector('.menu-item-delete-row');\n        const selectRow = menu.querySelector('.menu-item-select-row');\n        \n        // Show/hide column operation menu items\n        const insertColLeft = menu.querySelector('.menu-item-insert-col-left');\n        const insertColRight = menu.querySelector('.menu-item-insert-col-right');\n        const deleteCol = menu.querySelector('.menu-item-delete-col');\n        const selectCol = menu.querySelector('.menu-item-select-col');\n        \n        if (isInTbody) {\n            if (insertAbove) insertAbove.style.display = 'block';\n            if (insertBelow) insertBelow.style.display = 'block';\n            if (deleteRow) deleteRow.style.display = 'block';\n            if (selectRow) selectRow.style.display = 'block';\n        } else {\n            if (insertAbove) insertAbove.style.display = 'none';\n            if (insertBelow) insertBelow.style.display = 'none';\n            if (deleteRow) deleteRow.style.display = 'none';\n            if (selectRow) selectRow.style.display = 'none';\n        }\n        \n        if (isInThead) {\n            if (insertColLeft) insertColLeft.style.display = 'block';\n            if (insertColRight) insertColRight.style.display = 'block';\n            if (deleteCol) deleteCol.style.display = 'block';\n            if (selectCol) selectCol.style.display = 'block';\n        } else {\n            if (insertColLeft) insertColLeft.style.display = 'none';\n            if (insertColRight) insertColRight.style.display = 'none';\n            if (deleteCol) deleteCol.style.display = 'none';\n            if (selectCol) selectCol.style.display = 'none';\n        }\n        \n        menu.style.left = e.pageX + 'px';\n        menu.style.top = e.pageY + 'px';\n        menu.style.display = 'block';\n    });\n\n    document.addEventListener('click', () => {\n        menu.style.display = 'none';\n    });\n\n    menu.addEventListener('click', (e) => {\n        const menuItem = e.target.closest('.menu-item');\n        if (!menuItem) return;\n        \n        if (menuItem.classList.contains('menu-item-insert-row-above')) {\n            insertRowAbove(currentRow);\n        } else if (menuItem.classList.contains('menu-item-insert-row-below')) {\n            insertRowBelow(currentRow);\n        } else if (menuItem.classList.contains('menu-item-delete-row')) {\n            deleteRow(currentRow);\n        } else if (menuItem.classList.contains('menu-item-select-row')) {\n            selectRow(currentRow);\n        } else if (menuItem.classList.contains('menu-item-insert-col-left')) {\n            insertColumnLeft(currentCell);\n        } else if (menuItem.classList.contains('menu-item-insert-col-right')) {\n            insertColumnRight(currentCell);\n        } else if (menuItem.classList.contains('menu-item-delete-col')) {\n            deleteColumn(currentCell);\n        } else if (menuItem.classList.contains('menu-item-select-col')) {\n            selectColumn(currentCell);\n        }\n        \n        menu.style.display = 'none';\n    });\n    \n    function insertRowAbove(row) {\n        if (!row) return;\n        const newRow = createNewRow(row);\n        row.parentNode.insertBefore(newRow, row);\n    }\n    \n    function insertRowBelow(row) {\n        if (!row) return;\n        const newRow = createNewRow(row);\n        row.parentNode.insertBefore(newRow, row.nextSibling);\n    }\n    \n    function deleteRow(row) {\n        if (!row) return;\n        row.remove();\n    }\n    \n    function selectRow(row) {\n        if (!row) return;\n        const cells = row.querySelectorAll('td, th');\n        cells.forEach(cell => cell.classList.add('selected'));\n    }\n    \n    function selectColumn(cell) {\n        if (!cell) return;\n        const columnIndex = cell.cellIndex;\n        const table = cell.closest('table');\n        const allRows = table.querySelectorAll('tr');\n        \n        allRows.forEach(row => {\n            if (row.cells[columnIndex]) {\n                row.cells[columnIndex].classList.add('selected');\n            }\n        });\n    }\n    \n    function createNewRow(referenceRow) {\n        const newRow = document.createElement('tr');\n        const cellCount = referenceRow.cells.length;\n        \n        for (let i = 0; i < cellCount; i++) {\n            const newCell = document.createElement('td');\n            newCell.textContent = 'new cell';\n            newRow.appendChild(newCell);\n        }\n        \n        return newRow;\n    }\n    \n    function insertColumnLeft(cell) {\n        if (!cell) return;\n        const columnIndex = cell.cellIndex;\n        insertColumnAtIndex(columnIndex);\n    }\n    \n    function insertColumnRight(cell) {\n        if (!cell) return;\n        const columnIndex = cell.cellIndex + 1;\n        insertColumnAtIndex(columnIndex);\n    }\n    \n    function deleteColumn(cell) {\n        if (!cell) return;\n        const columnIndex = cell.cellIndex;\n        const table = cell.closest('table');\n        \n        // Delete from all rows (thead and tbody)\n        const allRows = table.querySelectorAll('tr');\n        allRows.forEach(row => {\n            if (row.cells[columnIndex]) {\n                row.cells[columnIndex].remove();\n            }\n        });\n    }\n    \n    function insertColumnAtIndex(columnIndex) {\n        const table = currentCell.closest('table');\n        const allRows = table.querySelectorAll('tr');\n        \n        allRows.forEach(row => {\n            const isHeaderRow = row.closest('thead');\n            const newCell = document.createElement(isHeaderRow ? 'th' : 'td');\n            newCell.textContent = 'new cell';\n            \n            if (columnIndex >= row.cells.length) {\n                row.appendChild(newCell);\n            } else {\n                row.insertBefore(newCell, row.cells[columnIndex]);\n            }\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/table.js\nexport function initializeTableSelection(tableSelector) {\n    const table = document.querySelector(tableSelector);\n    \n    table.addEventListener('click', (e) => {\n        const cell = e.target.closest('td, th');\n        if (!cell) return;\n        \n        // Remove selected class from all cells\n        const allCells = table.querySelectorAll('td, th');\n        allCells.forEach(c => c.classList.remove('selected'));\n        \n        // Add selected class to clicked cell\n        cell.classList.add('selected');\n    });\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.css\n.table {\n    border-collapse: collapse;\n    width: 100%;\n}\n\n.table th,\n.table td {\n    box-sizing: border-box;\n    border: 1px solid #000;\n    padding: 8px;\n    text-align: left;\n}\n\n.table th.selected,\n.table td.selected {\n    background-color: #e3f2fd;\n}\n\n.table:focus {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.menu {\n    position: absolute;\n    min-width: 100px;\n    min-height: 100px;\n    background-color: #fff;\n    border: 1px solid #ccc;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);\n    display: none;\n    z-index: 1000;\n}\n\n.menu-item {\n    padding: 8px 12px;\n    cursor: pointer;\n}\n\n.menu-item:hover {\n    background-color: #f5f5f5;\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Table Example</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <table class=\"table\">\n        <thead>\n            <tr>\n                <th>cell 1 1</th>\n                <th>cell 1 2</th>\n                <th>cell 1 3</th>\n            </tr>\n        </thead>\n        <tbody>\n            <tr>\n                <td>cell 2 1</td>\n                <td>cell 2 2</td>\n                <td>cell 2 3</td>\n            </tr>\n            <tr>\n                <td>cell 3 1</td>\n                <td>cell 3 2</td>\n                <td>cell 3 3</td>\n            </tr>\n        </tbody>\n    </table>\n    <div class=\"menu\" id=\"contextMenu\">\n        <div class=\"menu-item\">Option 1</div>\n        <div class=\"menu-item\">Option 2</div>\n        <div class=\"menu-item\">Option 3</div>\n        <div class=\"menu-item menu-item-insert-row-above\">Insert Row Above</div>\n        <div class=\"menu-item menu-item-insert-row-below\">Insert Row Below</div>\n        <div class=\"menu-item menu-item-delete-row\">Delete Row</div>\n        <div class=\"menu-item menu-item-select-row\">Select Row</div>\n        <div class=\"menu-item menu-item-insert-col-left\">Insert Col Left</div>\n        <div class=\"menu-item menu-item-insert-col-right\">Insert Col Right</div>\n        <div class=\"menu-item menu-item-delete-col\">Delete Col</div>\n        <div class=\"menu-item menu-item-select-col\">Select Col</div>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { initializeContextMenu } from './common/menu.js';\nimport { initializeTableSelection } from './common/table.js';\nimport { initializeKeyboardNavigation } from './common/key.js';\n\nconsole.log('Table module loaded');\n\ninitializeContextMenu('.table', '#contextMenu');\ninitializeTableSelection('.table');\ninitializeKeyboardNavigation('.table');\n\n// Focus the table initially so keyboard navigation works\ndocument.querySelector('.table').focus();\n```"
        },
        {
          "type": "text",
          "text": "Press 'Delete' or 'Backspace' key to clear all selected cells content. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: accessibility\ndescription: Audit and improve web accessibility following WCAG 2.2 guidelines. Use when asked to \"improve accessibility\", \"a11y audit\", \"WCAG compliance\", \"screen reader support\", \"keyboard navigation\", or \"make accessible\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.1\"\n---\n\n# Accessibility (a11y)\n\nComprehensive accessibility guidelines based on WCAG 2.2 and Lighthouse accessibility audits. Goal: make content usable by everyone, including people with disabilities.\n\n## WCAG Principles: POUR\n\n| Principle | Description |\n|-----------|-------------|\n| **P**erceivable | Content can be perceived through different senses |\n| **O**perable | Interface can be operated by all users |\n| **U**nderstandable | Content and interface are understandable |\n| **R**obust | Content works with assistive technologies |\n\n## Conformance levels\n\n| Level | Requirement | Target |\n|-------|-------------|--------|\n| **A** | Minimum accessibility | Must pass |\n| **AA** | Standard compliance | Should pass (legal requirement in many jurisdictions) |\n| **AAA** | Enhanced accessibility | Nice to have |\n\n---\n\n## Perceivable\n\n### Text alternatives (1.1)\n\n**Images require alt text:**\n```html\n<!-- ❌ Missing alt -->\n<img src=\"chart.png\">\n\n<!-- ✅ Descriptive alt -->\n<img src=\"chart.png\" alt=\"Bar chart showing 40% increase in Q3 sales\">\n\n<!-- ✅ Decorative image (empty alt) -->\n<img src=\"decorative-border.png\" alt=\"\" role=\"presentation\">\n\n<!-- ✅ Complex image with longer description -->\n<figure>\n  <img src=\"infographic.png\" alt=\"2024 market trends infographic\" \n       aria-describedby=\"infographic-desc\">\n  <figcaption id=\"infographic-desc\">\n    <!-- Detailed description -->\n  </figcaption>\n</figure>\n```\n\n**Icon buttons need accessible names:**\n```html\n<!-- ❌ No accessible name -->\n<button><svg><!-- menu icon --></svg></button>\n\n<!-- ✅ Using aria-label -->\n<button aria-label=\"Open menu\">\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n</button>\n\n<!-- ✅ Using visually hidden text -->\n<button>\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n  <span class=\"visually-hidden\">Open menu</span>\n</button>\n```\n\n**Visually hidden class:**\n```css\n.visually-hidden {\n  position: absolute;\n  width: 1px;\n  height: 1px;\n  padding: 0;\n  margin: -1px;\n  overflow: hidden;\n  clip: rect(0, 0, 0, 0);\n  white-space: nowrap;\n  border: 0;\n}\n```\n\n### Color contrast (1.4.3, 1.4.6)\n\n| Text Size | AA minimum | AAA enhanced |\n|-----------|------------|--------------|\n| Normal text (< 18px / < 14px bold) | 4.5:1 | 7:1 |\n| Large text (≥ 18px / ≥ 14px bold) | 3:1 | 4.5:1 |\n| UI components & graphics | 3:1 | 3:1 |\n\n```css\n/* ❌ Low contrast (2.5:1) */\n.low-contrast {\n  color: #999;\n  background: #fff;\n}\n\n/* ✅ Sufficient contrast (7:1) */\n.high-contrast {\n  color: #333;\n  background: #fff;\n}\n\n/* ✅ Focus states need contrast too */\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n```\n\n**Don't rely on color alone:**\n```html\n<!-- ❌ Only color indicates error -->\n<input class=\"error-border\">\n<style>.error-border { border-color: red; }</style>\n\n<!-- ✅ Color + icon + text -->\n<div class=\"field-error\">\n  <input aria-invalid=\"true\" aria-describedby=\"email-error\">\n  <span id=\"email-error\" class=\"error-message\">\n    <svg aria-hidden=\"true\"><!-- error icon --></svg>\n    Please enter a valid email address\n  </span>\n</div>\n```\n\n### Media alternatives (1.2)\n\n```html\n<!-- Video with captions -->\n<video controls>\n  <source src=\"video.mp4\" type=\"video/mp4\">\n  <track kind=\"captions\" src=\"captions.vtt\" srclang=\"en\" label=\"English\" default>\n  <track kind=\"descriptions\" src=\"descriptions.vtt\" srclang=\"en\" label=\"Descriptions\">\n</video>\n\n<!-- Audio with transcript -->\n<audio controls>\n  <source src=\"podcast.mp3\" type=\"audio/mp3\">\n</audio>\n<details>\n  <summary>Transcript</summary>\n  <p>Full transcript text...</p>\n</details>\n```\n\n---\n\n## Operable\n\n### Keyboard accessible (2.1)\n\n**All functionality must be keyboard accessible:**\n```javascript\n// ❌ Only handles click\nelement.addEventListener('click', handleAction);\n\n// ✅ Handles both click and keyboard\nelement.addEventListener('click', handleAction);\nelement.addEventListener('keydown', (e) => {\n  if (e.key === 'Enter' || e.key === ' ') {\n    e.preventDefault();\n    handleAction();\n  }\n});\n```\n\n**No keyboard traps.** Users must be able to Tab into and out of every component. Use the [modal focus trap pattern](references/A11Y-PATTERNS.md#modal-focus-trap) for dialogs—the native `<dialog>` element handles this automatically.\n\n### Focus visible (2.4.7)\n\n```css\n/* ❌ Never remove focus outlines */\n*:focus { outline: none; }\n\n/* ✅ Use :focus-visible for keyboard-only focus */\n:focus {\n  outline: none;\n}\n\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n\n/* ✅ Or custom focus styles */\nbutton:focus-visible {\n  box-shadow: 0 0 0 3px rgba(0, 95, 204, 0.5);\n}\n```\n\n### Focus not obscured (2.4.11) — new in 2.2\n\nWhen an element receives keyboard focus, it must not be entirely hidden by other author-created content such as sticky headers, footers, or overlapping panels. At Level AAA (2.4.12), no part of the focused element may be hidden.\n\n```css\n/* ✅ Account for sticky headers when scrolling to focused elements */\n:target {\n  scroll-margin-top: 80px;\n}\n\n/* ✅ Ensure focused items clear fixed/sticky bars */\n:focus {\n  scroll-margin-top: 80px;\n  scroll-margin-bottom: 60px;\n}\n```\n\n### Skip links (2.4.1)\n\nProvide a skip link so keyboard users can bypass repetitive navigation. See the [skip link pattern](references/A11Y-PATTERNS.md#skip-link) for full markup and styles.\n\n### Target size (2.5.8) — new in 2.2\n\nInteractive targets must be at least **24 × 24 CSS pixels** (AA). Exceptions: inline text links, elements where the browser controls the size, and targets where a 24px circle centered on the bounding box does not overlap another target.\n\n```css\n/* ✅ Minimum target size */\nbutton,\n[role=\"button\"],\ninput[type=\"checkbox\"] + label,\ninput[type=\"radio\"] + label {\n  min-width: 24px;\n  min-height: 24px;\n}\n\n/* ✅ Comfortable target size (recommended 44×44) */\n.touch-target {\n  min-width: 44px;\n  min-height: 44px;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n}\n```\n\n### Dragging movements (2.5.7) — new in 2.2\n\nAny action that requires dragging must have a single-pointer alternative (e.g., buttons, inputs). See the [dragging movements pattern](references/A11Y-PATTERNS.md#dragging-movements) for a sortable-list example.\n\n### Timing (2.2)\n\n```javascript\n// Allow users to extend time limits\nfunction showSessionWarning() {\n  const modal = createModal({\n    title: 'Session Expiring',\n    content: 'Your session will expire in 2 minutes.',\n    actions: [\n      { label: 'Extend session', action: extendSession },\n      { label: 'Log out', action: logout }\n    ],\n    timeout: 120000\n  });\n}\n```\n\n### Motion (2.3)\n\n```css\n/* Respect reduced motion preference */\n@media (prefers-reduced-motion: reduce) {\n  *,\n  *::before,\n  *::after {\n    animation-duration: 0.01ms !important;\n    animation-iteration-count: 1 !important;\n    transition-duration: 0.01ms !important;\n    scroll-behavior: auto !important;\n  }\n}\n```\n\n---\n\n## Understandable\n\n### Page language (3.1.1)\n\n```html\n<!-- ❌ No language specified -->\n<html>\n\n<!-- ✅ Language specified -->\n<html lang=\"en\">\n\n<!-- ✅ Language changes within page -->\n<p>The French word for hello is <span lang=\"fr\">bonjour</span>.</p>\n```\n\n### Consistent navigation (3.2.3)\n\n```html\n<!-- Navigation should be consistent across pages -->\n<nav aria-label=\"Main\">\n  <ul>\n    <li><a href=\"/\" aria-current=\"page\">Home</a></li>\n    <li><a href=\"/products\">Products</a></li>\n    <li><a href=\"/about\">About</a></li>\n  </ul>\n</nav>\n```\n\n### Consistent help (3.2.6) — new in 2.2\n\nIf a help mechanism (contact info, chat widget, FAQ link, self-help option) is repeated across multiple pages, it must appear in the **same relative order** each time. Users who rely on consistent placement shouldn't have to hunt for help on every page.\n\n### Form labels (3.3.2)\n\nEvery input needs a programmatically associated label. See the [form labels pattern](references/A11Y-PATTERNS.md#form-labels) for explicit, implicit, and instructional examples.\n\n### Error handling (3.3.1, 3.3.3)\n\nAnnounce errors to screen readers with `role=\"alert\"` or `aria-live`, set `aria-invalid=\"true\"` on invalid fields, and focus the first error on submit. See the [error handling pattern](references/A11Y-PATTERNS.md#error-handling) for full markup and JS.\n\n### Redundant entry (3.3.7) — new in 2.2\n\nDon't force users to re-enter information they already provided in the same session. Auto-populate from earlier steps, or let users select from previously entered values. Exceptions: security re-confirmation and content that has expired.\n\n```html\n<!-- ✅ Auto-fill shipping address from billing -->\n<fieldset>\n  <legend>Shipping address</legend>\n  <label>\n    <input type=\"checkbox\" id=\"same-as-billing\" checked>\n    Same as billing address\n  </label>\n  <!-- Fields auto-populated when checked -->\n</fieldset>\n```\n\n### Accessible authentication (3.3.8) — new in 2.2\n\nLogin flows must not rely on cognitive function tests (e.g., remembering a password, solving a puzzle) unless at least one of:\n- A copy-paste or autofill mechanism is available\n- An alternative method exists (e.g., passkey, SSO, email link)\n- The test uses object recognition or personal content (AA only; AAA removes this exception)\n\n```html\n<!-- ✅ Allow paste in password fields -->\n<input type=\"password\" id=\"password\" autocomplete=\"current-password\">\n\n<!-- ✅ Offer passwordless alternatives -->\n<button type=\"button\">Sign in with passkey</button>\n<button type=\"button\">Email me a login link</button>\n```\n\n---\n\n## Robust\n\n### ARIA usage (4.1.2)\n\n**Prefer native elements:**\n```html\n<!-- ❌ ARIA role on div -->\n<div role=\"button\" tabindex=\"0\">Click me</div>\n\n<!-- ✅ Native button -->\n<button>Click me</button>\n\n<!-- ❌ ARIA checkbox -->\n<div role=\"checkbox\" aria-checked=\"false\">Option</div>\n\n<!-- ✅ Native checkbox -->\n<label><input type=\"checkbox\"> Option</label>\n```\n\n**When ARIA is needed,** use the correct roles and states. See the [ARIA tabs pattern](references/A11Y-PATTERNS.md#aria-tabs) for a complete tablist example.\n\n### Live regions (4.1.3)\n\nUse `aria-live` regions to announce dynamic content changes without moving focus. See the [live regions pattern](references/A11Y-PATTERNS.md#live-regions-and-notifications) for markup and a `showNotification()` helper.\n\n---\n\n## Testing checklist\n\n### Automated testing\n```bash\n# Lighthouse accessibility audit\nnpx lighthouse https://example.com --only-categories=accessibility\n\n# axe-core\nnpm install @axe-core/cli -g\naxe https://example.com\n```\n\n### Manual testing\n\n- [ ] **Keyboard navigation:** Tab through entire page, use Enter/Space to activate\n- [ ] **Screen reader:** Test with VoiceOver (Mac), NVDA (Windows), or TalkBack (Android)\n- [ ] **Zoom:** Content usable at 200% zoom\n- [ ] **High contrast:** Test with Windows High Contrast Mode\n- [ ] **Reduced motion:** Test with `prefers-reduced-motion: reduce`\n- [ ] **Focus order:** Logical and follows visual order\n- [ ] **Target size:** Interactive elements meet 24×24px minimum\n\nSee the [screen reader commands reference](references/A11Y-PATTERNS.md#screen-reader-commands) for VoiceOver and NVDA shortcuts.\n\n---\n\n## Common issues by impact\n\n### Critical (fix immediately)\n1. Missing form labels\n2. Missing image alt text\n3. Insufficient color contrast\n4. Keyboard traps\n5. No focus indicators\n\n### Serious (fix before launch)\n1. Missing page language\n2. Missing heading structure\n3. Non-descriptive link text\n4. Auto-playing media\n5. Missing skip links\n\n### Moderate (fix soon)\n1. Missing ARIA labels on icons\n2. Inconsistent navigation\n3. Missing error identification\n4. Timing without controls\n5. Missing landmark regions\n\n## References\n\n- [WCAG 2.2 Quick Reference](https://www.w3.org/WAI/WCAG22/quickref/)\n- [WAI-ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/)\n- [Deque axe Rules](https://dequeuniversity.com/rules/axe/)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n- [WCAG criteria reference](references/WCAG.md)\n- [Accessibility code patterns](references/A11Y-PATTERNS.md)\n\n"
}
```

## Response
```common/key.js
export function initializeKeyboardNavigation(tableSelector) {
    const table = document.querySelector(tableSelector);
    
    // Make table focusable for keyboard events
    table.setAttribute('tabindex', '0');
    
    table.addEventListener('keydown', (e) => {
        // Cmd+A (Mac) or Ctrl+A (Windows) to select all cells
        if ((e.metaKey || e.ctrlKey) && e.key === 'a') {
            e.preventDefault();
            selectAllCells();
            return;
        }
        
        // Escape to unselect all cells
        if (e.key === 'Escape') {
            e.preventDefault();
            unselectAllCells();
            return;
        }
        
        // Delete or Backspace to clear selected cells content
        if (e.key === 'Delete' || e.key === 'Backspace') {
            e.preventDefault();
            clearSelectedCellsContent();
            return;
        }
        
        if (e.key === 'Tab') {
            e.preventDefault();
            
            const allCells = Array.from(table.querySelectorAll('td, th'));
            let currentCell = table.querySelector('.selected');
            
            // If no selected cell, select the first cell
            if (!currentCell) {
                if (allCells.length > 0) {
                    selectCell(allCells[0]);
                }
                return;
            }
            
            const currentIndex = allCells.indexOf(currentCell);
            let nextIndex;
            
            if (e.shiftKey) {
                // Shift+Tab: move to previous cell
                nextIndex = currentIndex - 1;
                if (nextIndex < 0) {
                    nextIndex = allCells.length - 1; // Wrap to last cell
                }
            } else {
                // Tab: move to next cell
                nextIndex = currentIndex + 1;
                if (nextIndex >= allCells.length) {
                    nextIndex = 0; // Wrap to first cell
                }
            }
            
            selectCell(allCells[nextIndex]);
            return;
        }
        
        if (!['ArrowUp', 'ArrowDown', 'ArrowLeft', 'ArrowRight'].includes(e.key)) {
            return;
        }
        
        e.preventDefault();
        
        const allCells = Array.from(table.querySelectorAll('td, th'));
        let currentCell = table.querySelector('.selected');
        
        // If no selected cell, select the first cell (top-left)
        if (!currentCell) {
            if (allCells.length > 0) {
                selectCell(allCells[0]);
            }
            return;
        }
        
        const currentRow = currentCell.parentElement;
        const allRows = Array.from(table.querySelectorAll('tr'));
        const currentRowIndex = allRows.indexOf(currentRow);
        const currentCellIndex = currentCell.cellIndex;
        
        let nextCell = null;
        
        switch (e.key) {
            case 'ArrowUp':
                if (currentRowIndex > 0) {
                    const prevRow = allRows[currentRowIndex - 1];
                    nextCell = prevRow.cells[Math.min(currentCellIndex, prevRow.cells.length - 1)];
                }
                break;
                
            case 'ArrowDown':
                if (currentRowIndex < allRows.length - 1) {
                    const nextRow = allRows[currentRowIndex + 1];
                    nextCell = nextRow.cells[Math.min(currentCellIndex, nextRow.cells.length - 1)];
                }
                break;
                
            case 'ArrowLeft':
                if (currentCellIndex > 0) {
                    nextCell = currentRow.cells[currentCellIndex - 1];
                }
                break;
                
            case 'ArrowRight':
                if (currentCellIndex < currentRow.cells.length - 1) {
                    nextCell = currentRow.cells[currentCellIndex + 1];
                }
                break;
        }
        
        if (nextCell) {
            selectCell(nextCell);
        }
    });
    
    function selectCell(cell) {
        // Remove selected class from all cells
        const allCells = table.querySelectorAll('td, th');
        allCells.forEach(c => c.classList.remove('selected'));
        
        // Add selected class to target cell
        cell.classList.add('selected');
    }
    
    function selectAllCells() {
        const allCells = table.querySelectorAll('td, th');
        allCells.forEach(cell => cell.classList.add('selected'));
    }
    
    function unselectAllCells() {
        const allCells = table.querySelectorAll('td, th');
        allCells.forEach(cell => cell.classList.remove('selected'));
    }
    
    function clearSelectedCellsContent() {
        const selectedCells = table.querySelectorAll('.selected');
        selectedCells.forEach(cell => {
            cell.textContent = '';
        });
    }
}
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
          "text": "```common/key.js\nexport function initializeKeyboardNavigation(tableSelector) {\n    const table = document.querySelector(tableSelector);\n    \n    // Make table focusable for keyboard events\n    table.setAttribute('tabindex', '0');\n    \n    table.addEventListener('keydown', (e) => {\n        // Cmd+A (Mac) or Ctrl+A (Windows) to select all cells\n        if ((e.metaKey || e.ctrlKey) && e.key === 'a') {\n            e.preventDefault();\n            selectAllCells();\n            return;\n        }\n        \n        // Escape to unselect all cells\n        if (e.key === 'Escape') {\n            e.preventDefault();\n            unselectAllCells();\n            return;\n        }\n        \n        // Delete or Backspace to clear selected cells content\n        if (e.key === 'Delete' || e.key === 'Backspace') {\n            e.preventDefault();\n            clearSelectedCellsContent();\n            return;\n        }\n        \n        if (e.key === 'Tab') {\n            e.preventDefault();\n            \n            const allCells = Array.from(table.querySelectorAll('td, th'));\n            let currentCell = table.querySelector('.selected');\n            \n            // If no selected cell, select the first cell\n            if (!currentCell) {\n                if (allCells.length > 0) {\n                    selectCell(allCells[0]);\n                }\n                return;\n            }\n            \n            const currentIndex = allCells.indexOf(currentCell);\n            let nextIndex;\n            \n            if (e.shiftKey) {\n                // Shift+Tab: move to previous cell\n                nextIndex = currentIndex - 1;\n                if (nextIndex < 0) {\n                    nextIndex = allCells.length - 1; // Wrap to last cell\n                }\n            } else {\n                // Tab: move to next cell\n                nextIndex = currentIndex + 1;\n                if (nextIndex >= allCells.length) {\n                    nextIndex = 0; // Wrap to first cell\n                }\n            }\n            \n            selectCell(allCells[nextIndex]);\n            return;\n        }\n        \n        if (!['ArrowUp', 'ArrowDown', 'ArrowLeft', 'ArrowRight'].includes(e.key)) {\n            return;\n        }\n        \n        e.preventDefault();\n        \n        const allCells = Array.from(table.querySelectorAll('td, th'));\n        let currentCell = table.querySelector('.selected');\n        \n        // If no selected cell, select the first cell (top-left)\n        if (!currentCell) {\n            if (allCells.length > 0) {\n                selectCell(allCells[0]);\n            }\n            return;\n        }\n        \n        const currentRow = currentCell.parentElement;\n        const allRows = Array.from(table.querySelectorAll('tr'));\n        const currentRowIndex = allRows.indexOf(currentRow);\n        const currentCellIndex = currentCell.cellIndex;\n        \n        let nextCell = null;\n        \n        switch (e.key) {\n            case 'ArrowUp':\n                if (currentRowIndex > 0) {\n                    const prevRow = allRows[currentRowIndex - 1];\n                    nextCell = prevRow.cells[Math.min(currentCellIndex, prevRow.cells.length - 1)];\n                }\n                break;\n                \n            case 'ArrowDown':\n                if (currentRowIndex < allRows.length - 1) {\n                    const nextRow = allRows[currentRowIndex + 1];\n                    nextCell = nextRow.cells[Math.min(currentCellIndex, nextRow.cells.length - 1)];\n                }\n                break;\n                \n            case 'ArrowLeft':\n                if (currentCellIndex > 0) {\n                    nextCell = currentRow.cells[currentCellIndex - 1];\n                }\n                break;\n                \n            case 'ArrowRight':\n                if (currentCellIndex < currentRow.cells.length - 1) {\n                    nextCell = currentRow.cells[currentCellIndex + 1];\n                }\n                break;\n        }\n        \n        if (nextCell) {\n            selectCell(nextCell);\n        }\n    });\n    \n    function selectCell(cell) {\n        // Remove selected class from all cells\n        const allCells = table.querySelectorAll('td, th');\n        allCells.forEach(c => c.classList.remove('selected'));\n        \n        // Add selected class to target cell\n        cell.classList.add('selected');\n    }\n    \n    function selectAllCells() {\n        const allCells = table.querySelectorAll('td, th');\n        allCells.forEach(cell => cell.classList.add('selected'));\n    }\n    \n    function unselectAllCells() {\n        const allCells = table.querySelectorAll('td, th');\n        allCells.forEach(cell => cell.classList.remove('selected'));\n    }\n    \n    function clearSelectedCellsContent() {\n        const selectedCells = table.querySelectorAll('.selected');\n        selectedCells.forEach(cell => {\n            cell.textContent = '';\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/menu.js\nexport function initializeContextMenu(tableSelector, menuSelector) {\n    const table = document.querySelector(tableSelector);\n    const menu = document.querySelector(menuSelector);\n    let currentRow = null;\n    let currentCell = null;\n\n    table.addEventListener('contextmenu', (e) => {\n        e.preventDefault();\n        \n        // Find the closest row and cell\n        currentRow = e.target.closest('tr');\n        currentCell = e.target.closest('td, th');\n        \n        // Only show row operations if we're in tbody\n        const isInTbody = currentRow && currentRow.closest('tbody');\n        // Only show column operations if we're in thead\n        const isInThead = currentRow && currentRow.closest('thead');\n        \n        // Show/hide row operation menu items\n        const insertAbove = menu.querySelector('.menu-item-insert-row-above');\n        const insertBelow = menu.querySelector('.menu-item-insert-row-below');\n        const deleteRow = menu.querySelector('.menu-item-delete-row');\n        const selectRow = menu.querySelector('.menu-item-select-row');\n        \n        // Show/hide column operation menu items\n        const insertColLeft = menu.querySelector('.menu-item-insert-col-left');\n        const insertColRight = menu.querySelector('.menu-item-insert-col-right');\n        const deleteCol = menu.querySelector('.menu-item-delete-col');\n        const selectCol = menu.querySelector('.menu-item-select-col');\n        \n        if (isInTbody) {\n            if (insertAbove) insertAbove.style.display = 'block';\n            if (insertBelow) insertBelow.style.display = 'block';\n            if (deleteRow) deleteRow.style.display = 'block';\n            if (selectRow) selectRow.style.display = 'block';\n        } else {\n            if (insertAbove) insertAbove.style.display = 'none';\n            if (insertBelow) insertBelow.style.display = 'none';\n            if (deleteRow) deleteRow.style.display = 'none';\n            if (selectRow) selectRow.style.display = 'none';\n        }\n        \n        if (isInThead) {\n            if (insertColLeft) insertColLeft.style.display = 'block';\n            if (insertColRight) insertColRight.style.display = 'block';\n            if (deleteCol) deleteCol.style.display = 'block';\n            if (selectCol) selectCol.style.display = 'block';\n        } else {\n            if (insertColLeft) insertColLeft.style.display = 'none';\n            if (insertColRight) insertColRight.style.display = 'none';\n            if (deleteCol) deleteCol.style.display = 'none';\n            if (selectCol) selectCol.style.display = 'none';\n        }\n        \n        menu.style.left = e.pageX + 'px';\n        menu.style.top = e.pageY + 'px';\n        menu.style.display = 'block';\n    });\n\n    document.addEventListener('click', () => {\n        menu.style.display = 'none';\n    });\n\n    menu.addEventListener('click', (e) => {\n        const menuItem = e.target.closest('.menu-item');\n        if (!menuItem) return;\n        \n        if (menuItem.classList.contains('menu-item-insert-row-above')) {\n            insertRowAbove(currentRow);\n        } else if (menuItem.classList.contains('menu-item-insert-row-below')) {\n            insertRowBelow(currentRow);\n        } else if (menuItem.classList.contains('menu-item-delete-row')) {\n            deleteRow(currentRow);\n        } else if (menuItem.classList.contains('menu-item-select-row')) {\n            selectRow(currentRow);\n        } else if (menuItem.classList.contains('menu-item-insert-col-left')) {\n            insertColumnLeft(currentCell);\n        } else if (menuItem.classList.contains('menu-item-insert-col-right')) {\n            insertColumnRight(currentCell);\n        } else if (menuItem.classList.contains('menu-item-delete-col')) {\n            deleteColumn(currentCell);\n        } else if (menuItem.classList.contains('menu-item-select-col')) {\n            selectColumn(currentCell);\n        }\n        \n        menu.style.display = 'none';\n    });\n    \n    function insertRowAbove(row) {\n        if (!row) return;\n        const newRow = createNewRow(row);\n        row.parentNode.insertBefore(newRow, row);\n    }\n    \n    function insertRowBelow(row) {\n        if (!row) return;\n        const newRow = createNewRow(row);\n        row.parentNode.insertBefore(newRow, row.nextSibling);\n    }\n    \n    function deleteRow(row) {\n        if (!row) return;\n        row.remove();\n    }\n    \n    function selectRow(row) {\n        if (!row) return;\n        const cells = row.querySelectorAll('td, th');\n        cells.forEach(cell => cell.classList.add('selected'));\n    }\n    \n    function selectColumn(cell) {\n        if (!cell) return;\n        const columnIndex = cell.cellIndex;\n        const table = cell.closest('table');\n        const allRows = table.querySelectorAll('tr');\n        \n        allRows.forEach(row => {\n            if (row.cells[columnIndex]) {\n                row.cells[columnIndex].classList.add('selected');\n            }\n        });\n    }\n    \n    function createNewRow(referenceRow) {\n        const newRow = document.createElement('tr');\n        const cellCount = referenceRow.cells.length;\n        \n        for (let i = 0; i < cellCount; i++) {\n            const newCell = document.createElement('td');\n            newCell.textContent = 'new cell';\n            newRow.appendChild(newCell);\n        }\n        \n        return newRow;\n    }\n    \n    function insertColumnLeft(cell) {\n        if (!cell) return;\n        const columnIndex = cell.cellIndex;\n        insertColumnAtIndex(columnIndex);\n    }\n    \n    function insertColumnRight(cell) {\n        if (!cell) return;\n        const columnIndex = cell.cellIndex + 1;\n        insertColumnAtIndex(columnIndex);\n    }\n    \n    function deleteColumn(cell) {\n        if (!cell) return;\n        const columnIndex = cell.cellIndex;\n        const table = cell.closest('table');\n        \n        // Delete from all rows (thead and tbody)\n        const allRows = table.querySelectorAll('tr');\n        allRows.forEach(row => {\n            if (row.cells[columnIndex]) {\n                row.cells[columnIndex].remove();\n            }\n        });\n    }\n    \n    function insertColumnAtIndex(columnIndex) {\n        const table = currentCell.closest('table');\n        const allRows = table.querySelectorAll('tr');\n        \n        allRows.forEach(row => {\n            const isHeaderRow = row.closest('thead');\n            const newCell = document.createElement(isHeaderRow ? 'th' : 'td');\n            newCell.textContent = 'new cell';\n            \n            if (columnIndex >= row.cells.length) {\n                row.appendChild(newCell);\n            } else {\n                row.insertBefore(newCell, row.cells[columnIndex]);\n            }\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/table.js\nexport function initializeTableSelection(tableSelector) {\n    const table = document.querySelector(tableSelector);\n    \n    table.addEventListener('click', (e) => {\n        const cell = e.target.closest('td, th');\n        if (!cell) return;\n        \n        // Remove selected class from all cells\n        const allCells = table.querySelectorAll('td, th');\n        allCells.forEach(c => c.classList.remove('selected'));\n        \n        // Add selected class to clicked cell\n        cell.classList.add('selected');\n    });\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.css\n.table {\n    border-collapse: collapse;\n    width: 100%;\n}\n\n.table th,\n.table td {\n    box-sizing: border-box;\n    border: 1px solid #000;\n    padding: 8px;\n    text-align: left;\n}\n\n.table th.selected,\n.table td.selected {\n    background-color: #e3f2fd;\n}\n\n.table:focus {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.menu {\n    position: absolute;\n    min-width: 100px;\n    min-height: 100px;\n    background-color: #fff;\n    border: 1px solid #ccc;\n    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);\n    display: none;\n    z-index: 1000;\n}\n\n.menu-item {\n    padding: 8px 12px;\n    cursor: pointer;\n}\n\n.menu-item:hover {\n    background-color: #f5f5f5;\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Table Example</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <table class=\"table\">\n        <thead>\n            <tr>\n                <th>cell 1 1</th>\n                <th>cell 1 2</th>\n                <th>cell 1 3</th>\n            </tr>\n        </thead>\n        <tbody>\n            <tr>\n                <td>cell 2 1</td>\n                <td>cell 2 2</td>\n                <td>cell 2 3</td>\n            </tr>\n            <tr>\n                <td>cell 3 1</td>\n                <td>cell 3 2</td>\n                <td>cell 3 3</td>\n            </tr>\n        </tbody>\n    </table>\n    <div class=\"menu\" id=\"contextMenu\">\n        <div class=\"menu-item\">Option 1</div>\n        <div class=\"menu-item\">Option 2</div>\n        <div class=\"menu-item\">Option 3</div>\n        <div class=\"menu-item menu-item-insert-row-above\">Insert Row Above</div>\n        <div class=\"menu-item menu-item-insert-row-below\">Insert Row Below</div>\n        <div class=\"menu-item menu-item-delete-row\">Delete Row</div>\n        <div class=\"menu-item menu-item-select-row\">Select Row</div>\n        <div class=\"menu-item menu-item-insert-col-left\">Insert Col Left</div>\n        <div class=\"menu-item menu-item-insert-col-right\">Insert Col Right</div>\n        <div class=\"menu-item menu-item-delete-col\">Delete Col</div>\n        <div class=\"menu-item menu-item-select-col\">Select Col</div>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { initializeContextMenu } from './common/menu.js';\nimport { initializeTableSelection } from './common/table.js';\nimport { initializeKeyboardNavigation } from './common/key.js';\n\nconsole.log('Table module loaded');\n\ninitializeContextMenu('.table', '#contextMenu');\ninitializeTableSelection('.table');\ninitializeKeyboardNavigation('.table');\n\n// Focus the table initially so keyboard navigation works\ndocument.querySelector('.table').focus();\n```"
        },
        {
          "type": "text",
          "text": "Press 'Delete' or 'Backspace' key to clear all selected cells content. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/key.js,common/menu.js,common/table.js,index.css,index.html,index.js for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/table@0.0.1 test\n> npx @web-bench/test-util 8\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec \nRunning 41 tests using 6 workers\n  1) [chromium] › test/task-8.spec.js:38:1 › delete row cells ──────────────────────────────────────\n    Error: expect(locator).toHaveText(expected) failed\n    Locator:  locator('.table tbody tr:nth-child(1)').locator('td:nth-child(1)')\n    Expected: \"\"\n    Received: \"cell 2 1\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveText\" with timeout 5000ms\n      - waiting for locator('.table tbody tr:nth-child(1)').locator('td:nth-child(1)')\n        9 × locator resolved to <td class=\"selected\">cell 2 1</td>\n          - unexpected value \"cell 2 1\"\n      42 |\n      43 |   await page.keyboard.press('Delete')\n    > 44 |   await expect(row1.locator('td:nth-child(1)')).toHaveText('')\n         |                                                 ^\n      45 |   await expect(row1.locator('td:nth-child(2)')).toHaveText('')\n      46 |   await expect(row1.locator('td:nth-child(3)')).toHaveText('')\n      47 | })\n        at ./task-8.spec.js:44:49\n    Error Context: test-results/task-8-delete-row-cells-chromium/error-context.md\n  2) [chromium] › test/task-8.spec.js:49:1 › delete col cells ──────────────────────────────────────\n    Error: expect(locator).toHaveText(expected) failed\n    Locator:  locator('.table thead tr:nth-child(1)').locator('th:nth-child(1)')\n    Expected: \"\"\n    Received: \"cell 1 1\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveText\" with timeout 5000ms\n      - waiting for locator('.table thead tr:nth-child(1)').locator('th:nth-child(1)')\n        9 × locator resolved to <th class=\"selected\">cell 1 1</th>\n          - unexpected value \"cell 1 1\"\n      56 |\n      57 |   await page.keyboard.press('Delete')\n    > 58 |   await expect(row1.locator('th:nth-child(1)')).toHaveText('')\n         |                                                 ^\n      59 |   await expect(row2.locator('td:nth-child(1)')).toHaveText('')\n      60 |   await expect(row3.locator('td:nth-child(1)')).toHaveText('')\n      61 | })\n        at ./task-8.spec.js:58:49\n    Error Context: test-results/task-8-delete-col-cells-chromium/error-context.md\n  2 failed\n    [chromium] › test/task-8.spec.js:38:1 › delete row cells ───────────────────────────────────────\n    [chromium] › test/task-8.spec.js:49:1 › delete col cells ───────────────────────────────────────\n  39 passed (6.9s)"
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: accessibility\ndescription: Audit and improve web accessibility following WCAG 2.2 guidelines. Use when asked to \"improve accessibility\", \"a11y audit\", \"WCAG compliance\", \"screen reader support\", \"keyboard navigation\", or \"make accessible\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.1\"\n---\n\n# Accessibility (a11y)\n\nComprehensive accessibility guidelines based on WCAG 2.2 and Lighthouse accessibility audits. Goal: make content usable by everyone, including people with disabilities.\n\n## WCAG Principles: POUR\n\n| Principle | Description |\n|-----------|-------------|\n| **P**erceivable | Content can be perceived through different senses |\n| **O**perable | Interface can be operated by all users |\n| **U**nderstandable | Content and interface are understandable |\n| **R**obust | Content works with assistive technologies |\n\n## Conformance levels\n\n| Level | Requirement | Target |\n|-------|-------------|--------|\n| **A** | Minimum accessibility | Must pass |\n| **AA** | Standard compliance | Should pass (legal requirement in many jurisdictions) |\n| **AAA** | Enhanced accessibility | Nice to have |\n\n---\n\n## Perceivable\n\n### Text alternatives (1.1)\n\n**Images require alt text:**\n```html\n<!-- ❌ Missing alt -->\n<img src=\"chart.png\">\n\n<!-- ✅ Descriptive alt -->\n<img src=\"chart.png\" alt=\"Bar chart showing 40% increase in Q3 sales\">\n\n<!-- ✅ Decorative image (empty alt) -->\n<img src=\"decorative-border.png\" alt=\"\" role=\"presentation\">\n\n<!-- ✅ Complex image with longer description -->\n<figure>\n  <img src=\"infographic.png\" alt=\"2024 market trends infographic\" \n       aria-describedby=\"infographic-desc\">\n  <figcaption id=\"infographic-desc\">\n    <!-- Detailed description -->\n  </figcaption>\n</figure>\n```\n\n**Icon buttons need accessible names:**\n```html\n<!-- ❌ No accessible name -->\n<button><svg><!-- menu icon --></svg></button>\n\n<!-- ✅ Using aria-label -->\n<button aria-label=\"Open menu\">\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n</button>\n\n<!-- ✅ Using visually hidden text -->\n<button>\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n  <span class=\"visually-hidden\">Open menu</span>\n</button>\n```\n\n**Visually hidden class:**\n```css\n.visually-hidden {\n  position: absolute;\n  width: 1px;\n  height: 1px;\n  padding: 0;\n  margin: -1px;\n  overflow: hidden;\n  clip: rect(0, 0, 0, 0);\n  white-space: nowrap;\n  border: 0;\n}\n```\n\n### Color contrast (1.4.3, 1.4.6)\n\n| Text Size | AA minimum | AAA enhanced |\n|-----------|------------|--------------|\n| Normal text (< 18px / < 14px bold) | 4.5:1 | 7:1 |\n| Large text (≥ 18px / ≥ 14px bold) | 3:1 | 4.5:1 |\n| UI components & graphics | 3:1 | 3:1 |\n\n```css\n/* ❌ Low contrast (2.5:1) */\n.low-contrast {\n  color: #999;\n  background: #fff;\n}\n\n/* ✅ Sufficient contrast (7:1) */\n.high-contrast {\n  color: #333;\n  background: #fff;\n}\n\n/* ✅ Focus states need contrast too */\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n```\n\n**Don't rely on color alone:**\n```html\n<!-- ❌ Only color indicates error -->\n<input class=\"error-border\">\n<style>.error-border { border-color: red; }</style>\n\n<!-- ✅ Color + icon + text -->\n<div class=\"field-error\">\n  <input aria-invalid=\"true\" aria-describedby=\"email-error\">\n  <span id=\"email-error\" class=\"error-message\">\n    <svg aria-hidden=\"true\"><!-- error icon --></svg>\n    Please enter a valid email address\n  </span>\n</div>\n```\n\n### Media alternatives (1.2)\n\n```html\n<!-- Video with captions -->\n<video controls>\n  <source src=\"video.mp4\" type=\"video/mp4\">\n  <track kind=\"captions\" src=\"captions.vtt\" srclang=\"en\" label=\"English\" default>\n  <track kind=\"descriptions\" src=\"descriptions.vtt\" srclang=\"en\" label=\"Descriptions\">\n</video>\n\n<!-- Audio with transcript -->\n<audio controls>\n  <source src=\"podcast.mp3\" type=\"audio/mp3\">\n</audio>\n<details>\n  <summary>Transcript</summary>\n  <p>Full transcript text...</p>\n</details>\n```\n\n---\n\n## Operable\n\n### Keyboard accessible (2.1)\n\n**All functionality must be keyboard accessible:**\n```javascript\n// ❌ Only handles click\nelement.addEventListener('click', handleAction);\n\n// ✅ Handles both click and keyboard\nelement.addEventListener('click', handleAction);\nelement.addEventListener('keydown', (e) => {\n  if (e.key === 'Enter' || e.key === ' ') {\n    e.preventDefault();\n    handleAction();\n  }\n});\n```\n\n**No keyboard traps.** Users must be able to Tab into and out of every component. Use the [modal focus trap pattern](references/A11Y-PATTERNS.md#modal-focus-trap) for dialogs—the native `<dialog>` element handles this automatically.\n\n### Focus visible (2.4.7)\n\n```css\n/* ❌ Never remove focus outlines */\n*:focus { outline: none; }\n\n/* ✅ Use :focus-visible for keyboard-only focus */\n:focus {\n  outline: none;\n}\n\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n\n/* ✅ Or custom focus styles */\nbutton:focus-visible {\n  box-shadow: 0 0 0 3px rgba(0, 95, 204, 0.5);\n}\n```\n\n### Focus not obscured (2.4.11) — new in 2.2\n\nWhen an element receives keyboard focus, it must not be entirely hidden by other author-created content such as sticky headers, footers, or overlapping panels. At Level AAA (2.4.12), no part of the focused element may be hidden.\n\n```css\n/* ✅ Account for sticky headers when scrolling to focused elements */\n:target {\n  scroll-margin-top: 80px;\n}\n\n/* ✅ Ensure focused items clear fixed/sticky bars */\n:focus {\n  scroll-margin-top: 80px;\n  scroll-margin-bottom: 60px;\n}\n```\n\n### Skip links (2.4.1)\n\nProvide a skip link so keyboard users can bypass repetitive navigation. See the [skip link pattern](references/A11Y-PATTERNS.md#skip-link) for full markup and styles.\n\n### Target size (2.5.8) — new in 2.2\n\nInteractive targets must be at least **24 × 24 CSS pixels** (AA). Exceptions: inline text links, elements where the browser controls the size, and targets where a 24px circle centered on the bounding box does not overlap another target.\n\n```css\n/* ✅ Minimum target size */\nbutton,\n[role=\"button\"],\ninput[type=\"checkbox\"] + label,\ninput[type=\"radio\"] + label {\n  min-width: 24px;\n  min-height: 24px;\n}\n\n/* ✅ Comfortable target size (recommended 44×44) */\n.touch-target {\n  min-width: 44px;\n  min-height: 44px;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n}\n```\n\n### Dragging movements (2.5.7) — new in 2.2\n\nAny action that requires dragging must have a single-pointer alternative (e.g., buttons, inputs). See the [dragging movements pattern](references/A11Y-PATTERNS.md#dragging-movements) for a sortable-list example.\n\n### Timing (2.2)\n\n```javascript\n// Allow users to extend time limits\nfunction showSessionWarning() {\n  const modal = createModal({\n    title: 'Session Expiring',\n    content: 'Your session will expire in 2 minutes.',\n    actions: [\n      { label: 'Extend session', action: extendSession },\n      { label: 'Log out', action: logout }\n    ],\n    timeout: 120000\n  });\n}\n```\n\n### Motion (2.3)\n\n```css\n/* Respect reduced motion preference */\n@media (prefers-reduced-motion: reduce) {\n  *,\n  *::before,\n  *::after {\n    animation-duration: 0.01ms !important;\n    animation-iteration-count: 1 !important;\n    transition-duration: 0.01ms !important;\n    scroll-behavior: auto !important;\n  }\n}\n```\n\n---\n\n## Understandable\n\n### Page language (3.1.1)\n\n```html\n<!-- ❌ No language specified -->\n<html>\n\n<!-- ✅ Language specified -->\n<html lang=\"en\">\n\n<!-- ✅ Language changes within page -->\n<p>The French word for hello is <span lang=\"fr\">bonjour</span>.</p>\n```\n\n### Consistent navigation (3.2.3)\n\n```html\n<!-- Navigation should be consistent across pages -->\n<nav aria-label=\"Main\">\n  <ul>\n    <li><a href=\"/\" aria-current=\"page\">Home</a></li>\n    <li><a href=\"/products\">Products</a></li>\n    <li><a href=\"/about\">About</a></li>\n  </ul>\n</nav>\n```\n\n### Consistent help (3.2.6) — new in 2.2\n\nIf a help mechanism (contact info, chat widget, FAQ link, self-help option) is repeated across multiple pages, it must appear in the **same relative order** each time. Users who rely on consistent placement shouldn't have to hunt for help on every page.\n\n### Form labels (3.3.2)\n\nEvery input needs a programmatically associated label. See the [form labels pattern](references/A11Y-PATTERNS.md#form-labels) for explicit, implicit, and instructional examples.\n\n### Error handling (3.3.1, 3.3.3)\n\nAnnounce errors to screen readers with `role=\"alert\"` or `aria-live`, set `aria-invalid=\"true\"` on invalid fields, and focus the first error on submit. See the [error handling pattern](references/A11Y-PATTERNS.md#error-handling) for full markup and JS.\n\n### Redundant entry (3.3.7) — new in 2.2\n\nDon't force users to re-enter information they already provided in the same session. Auto-populate from earlier steps, or let users select from previously entered values. Exceptions: security re-confirmation and content that has expired.\n\n```html\n<!-- ✅ Auto-fill shipping address from billing -->\n<fieldset>\n  <legend>Shipping address</legend>\n  <label>\n    <input type=\"checkbox\" id=\"same-as-billing\" checked>\n    Same as billing address\n  </label>\n  <!-- Fields auto-populated when checked -->\n</fieldset>\n```\n\n### Accessible authentication (3.3.8) — new in 2.2\n\nLogin flows must not rely on cognitive function tests (e.g., remembering a password, solving a puzzle) unless at least one of:\n- A copy-paste or autofill mechanism is available\n- An alternative method exists (e.g., passkey, SSO, email link)\n- The test uses object recognition or personal content (AA only; AAA removes this exception)\n\n```html\n<!-- ✅ Allow paste in password fields -->\n<input type=\"password\" id=\"password\" autocomplete=\"current-password\">\n\n<!-- ✅ Offer passwordless alternatives -->\n<button type=\"button\">Sign in with passkey</button>\n<button type=\"button\">Email me a login link</button>\n```\n\n---\n\n## Robust\n\n### ARIA usage (4.1.2)\n\n**Prefer native elements:**\n```html\n<!-- ❌ ARIA role on div -->\n<div role=\"button\" tabindex=\"0\">Click me</div>\n\n<!-- ✅ Native button -->\n<button>Click me</button>\n\n<!-- ❌ ARIA checkbox -->\n<div role=\"checkbox\" aria-checked=\"false\">Option</div>\n\n<!-- ✅ Native checkbox -->\n<label><input type=\"checkbox\"> Option</label>\n```\n\n**When ARIA is needed,** use the correct roles and states. See the [ARIA tabs pattern](references/A11Y-PATTERNS.md#aria-tabs) for a complete tablist example.\n\n### Live regions (4.1.3)\n\nUse `aria-live` regions to announce dynamic content changes without moving focus. See the [live regions pattern](references/A11Y-PATTERNS.md#live-regions-and-notifications) for markup and a `showNotification()` helper.\n\n---\n\n## Testing checklist\n\n### Automated testing\n```bash\n# Lighthouse accessibility audit\nnpx lighthouse https://example.com --only-categories=accessibility\n\n# axe-core\nnpm install @axe-core/cli -g\naxe https://example.com\n```\n\n### Manual testing\n\n- [ ] **Keyboard navigation:** Tab through entire page, use Enter/Space to activate\n- [ ] **Screen reader:** Test with VoiceOver (Mac), NVDA (Windows), or TalkBack (Android)\n- [ ] **Zoom:** Content usable at 200% zoom\n- [ ] **High contrast:** Test with Windows High Contrast Mode\n- [ ] **Reduced motion:** Test with `prefers-reduced-motion: reduce`\n- [ ] **Focus order:** Logical and follows visual order\n- [ ] **Target size:** Interactive elements meet 24×24px minimum\n\nSee the [screen reader commands reference](references/A11Y-PATTERNS.md#screen-reader-commands) for VoiceOver and NVDA shortcuts.\n\n---\n\n## Common issues by impact\n\n### Critical (fix immediately)\n1. Missing form labels\n2. Missing image alt text\n3. Insufficient color contrast\n4. Keyboard traps\n5. No focus indicators\n\n### Serious (fix before launch)\n1. Missing page language\n2. Missing heading structure\n3. Non-descriptive link text\n4. Auto-playing media\n5. Missing skip links\n\n### Moderate (fix soon)\n1. Missing ARIA labels on icons\n2. Inconsistent navigation\n3. Missing error identification\n4. Timing without controls\n5. Missing landmark regions\n\n## References\n\n- [WCAG 2.2 Quick Reference](https://www.w3.org/WAI/WCAG22/quickref/)\n- [WAI-ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/)\n- [Deque axe Rules](https://dequeuniversity.com/rules/axe/)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n- [WCAG criteria reference](references/WCAG.md)\n- [Accessibility code patterns](references/A11Y-PATTERNS.md)\n\n"
}
```

## Response
Looking at the test failures, the issue is that the `clearSelectedCellsContent()` function in `common/key.js` is setting `textContent = ''` but the tests expect the cells to have empty text content. The problem might be that we're not properly clearing the content or there's an issue with how we're handling the selected cells.

Let me analyze the test and fix the issue:

```javascript
common/key.js
export function initializeKeyboardNavigation(tableSelector) {
    const table = document.querySelector(tableSelector);
    
    // Make table focusable for keyboard events
    table.setAttribute('tabindex', '0');
    
    table.addEventListener('keydown', (e) => {
        // Cmd+A (Mac) or Ctrl+A (Windows) to select all cells
        if ((e.metaKey || e.ctrlKey) && e.key === 'a') {
            e.preventDefault();
            selectAllCells();
            return;
        }
        
        // Escape to unselect all cells
        if (e.key === 'Escape') {
            e.preventDefault();
            unselectAllCells();
            return;
        }
        
        // Delete or Backspace to clear selected cells content
        if (e.key === 'Delete' || e.key === 'Backspace') {
            e.preventDefault();
            clearSelectedCellsContent();
            return;
        }
        
        if (e.key === 'Tab') {
            e.preventDefault();
            
            const allCells = Array.from(table.querySelectorAll('td, th'));
            let currentCell = table.querySelector('.selected');
            
            // If no selected cell, select the first cell
            if (!currentCell) {
                if (allCells.length > 0) {
                    selectCell(allCells[0]);
                }
                return;
            }
            
            const currentIndex = allCells.indexOf(currentCell);
            let nextIndex;
            
            if (e.shiftKey) {
                // Shift+Tab: move to previous cell
                nextIndex = currentIndex - 1;
                if (nextIndex < 0) {
                    nextIndex = allCells.length - 1; // Wrap to last cell
                }
            } else {
                // Tab: move to next cell
                nextIndex = currentIndex + 1;
                if (nextIndex >= allCells.length) {
                    nextIndex = 0; // Wrap to first cell
                }
            }
            
            selectCell(allCells[nextIndex]);
            return;
        }
        
        if (!['ArrowUp', 'ArrowDown', 'ArrowLeft', 'ArrowRight'].includes(e.key)) {
            return;
        }
        
        e.preventDefault();
        
        const allCells = Array.from(table.querySelectorAll('td, th'));
        let currentCell = table.querySelector('.selected');
        
        // If no selected cell, select the first cell (top-left)
        if (!currentCell) {
            if (allCells.length > 0) {
                selectCell(allCells[0]);
            }
            return;
        }
        
        const currentRow = currentCell.parentElement;
        const allRows = Array.from(table.querySelectorAll('tr'));
        const currentRowIndex = allRows.indexOf(currentRow);
        const currentCellIndex = currentCell.cellIndex;
        
        let nextCell = null;
        
        switch (e.key) {
            case 'ArrowUp':
                if (currentRowIndex > 0) {
                    const prevRow = allRows[currentRowIndex - 1];
                    nextCell = prevRow.cells[Math.min(currentCellIndex, prevRow.cells.length - 1)];
                }
                break;
                
            case 'ArrowDown':
                if (currentRowIndex < allRows.length - 1) {
                    const nextRow = allRows[currentRowIndex + 1];
                    nextCell = nextRow.cells[Math.min(currentCellIndex, nextRow.cells.length - 1)];
                }
                break;
                
            case 'ArrowLeft':
                if (currentCellIndex > 0) {
                    nextCell = currentRow.cells[currentCellIndex - 1];
                }
                break;
                
            case 'ArrowRight':
                if (currentCellIndex < currentRow.cells.length - 1) {
                    nextCell = currentRow.cells[currentCellIndex + 1];
                }
                break;
        }
        
        if (nextCell) {
            selectCell(nextCell);
        }
    });
    
    function selectCell(cell) {
        // Remove selected class from all cells
        const allCells = table.querySelectorAll('td, th');
        allCells.forEach(c => c.classList.remove('selected'));
        
        // Add selected class to target cell
        cell.classList.add('selected');
    }
    
    function selectAllCells() {
        const allCells = table.querySelectorAll('td, th');
        allCells.forEach(cell => cell.classList.add('selected'));
    }
    
    function unselectAllCells() {
        const allCells = table.querySelectorAll('td, th');
        allCells.forEach(cell => cell.classList.remove('selected'));
    }
    
    function clearSelectedCellsContent() {
        const selectedCells = table.querySelectorAll('.selected');
        selectedCells.forEach(cell => {
            // Clear all child nodes and set empty text
            cell.innerHTML = '';
            cell.textContent = '';
        });
    }
}
```

```javascript
common/menu.js
export function initializeContextMenu(tableSelector, menuSelector) {
    const table = document.querySelector(tableSelector);
    const menu = document.querySelector(menuSelector);
    let currentRow = null;
    let currentCell = null;

    table.addEventListener('contextmenu', (e) => {
        e.preventDefault();
        
        // Find the closest row and cell
        currentRow = e.target.closest('tr');
        currentCell = e.target.closest('td, th');
        
        // Only show row operations if we're in tbody
        const isInTbody = currentRow && currentRow.closest('tbody');
        // Only show column operations if we're in thead
        const isInThead = currentRow && currentRow.closest('thead');
        
        // Show/hide row operation menu items
        const insertAbove = menu.querySelector('.menu-item-insert-row-above');
        const insertBelow = menu.querySelector('.menu-item-insert-row-below');
        const deleteRow = menu.querySelector('.menu-item-delete-row');
        const selectRow = menu.querySelector('.menu-item-select-row');
        
        // Show/hide column operation menu items
        const insertColLeft = menu.querySelector('.menu-item-insert-col-left');
        const insertColRight = menu.querySelector('.menu-item-insert-col-right');
        const deleteCol = menu.querySelector('.menu-item-delete-col');
        const selectCol = menu.querySelector('.menu-item-select-col');
        
        if (isInTbody) {
            if (insertAbove) insertAbove.style.display = 'block';
            if (insertBelow) insertBelow.style.display = 'block';
            if (deleteRow) deleteRow.style.display = 'block';
            if (selectRow) selectRow.style.display = 'block';
        } else {
            if (insertAbove) insertAbove.style.display = 'none';
            if (insertBelow) insertBelow.style.display = 'none';
            if (deleteRow) deleteRow.style.display = 'none';
            if (selectRow) selectRow.style.display = 'none';
        }
        
        if (isInThead) {
            if (insertColLeft) insertColLeft.style.display = 'block';
            if (insertColRight) insertColRight.style.display = 'block';
            if (deleteCol) deleteCol.style.display = 'block';
            if (selectCol) selectCol.style.display = 'block';
        } else {
            if (insertColLeft) insertColLeft.style.display = 'none';
            if (insertColRight) insertColRight.style.display = 'none';
            if (deleteCol) deleteCol.style.display = 'none';
            if (selectCol) selectCol.style.display = 'none';
        }
        
        menu.style.left = e.pageX + 'px';
        menu.style.top = e.pageY + 'px';
        menu.style.display = 'block';
    });

    document.addEventListener('click', () => {
        menu.style.display = 'none';
    });

    menu.addEventListener('click', (e) => {
        const menuItem = e.target.closest('.menu-item');
        if (!menuItem) return;
        
        if (menuItem.classList.contains('menu-item-insert-row-above')) {
            insertRowAbove(currentRow);
        } else if (menuItem.classList.contains('menu-item-insert-row-below')) {
            insertRowBelow(currentRow);
        } else if (menuItem.classList.contains('menu-item-delete-row')) {
            deleteRow(currentRow);
        } else if (menuItem.classList.contains('menu-item-select-row')) {
            selectRow(currentRow);
        } else if (menuItem.classList.contains('menu-item-insert-col-left')) {
            insertColumnLeft(currentCell);
        } else if (menuItem.classList.contains('menu-item-insert-col-right')) {
            insertColumnRight(currentCell);
        } else if (menuItem.classList.contains('menu-item-delete-col')) {
            deleteColumn(currentCell);
        } else if (menuItem.classList.contains('menu-item-select-col')) {
            selectColumn(currentCell);
        }
        
        menu.style.display = 'none';
    });
    
    function insertRowAbove(row) {
        if (!row) return;
        const newRow = createNewRow(row);
        row.parentNode.insertBefore(newRow, row);
    }
    
    function insertRowBelow(row) {
        if (!row) return;
        const newRow = createNewRow(row);
        row.parentNode.insertBefore(newRow, row.nextSibling);
    }
    
    function deleteRow(row) {
        if (!row) return;
        row.remove();
    }
    
    function selectRow(row) {
        if (!row) return;
        const cells = row.querySelectorAll('td, th');
        cells.forEach(cell => cell.classList.add('selected'));
    }
    
    function selectColumn(cell) {
        if (!cell) return;
        const columnIndex = cell.cellIndex;
        const table = cell.closest('table');
        const allRows = table.querySelectorAll('tr');
        
        allRows.forEach(row => {
            if (row.cells[columnIndex]) {
                row.cells[columnIndex].classList.add('selected');
            }
        });
    }
    
    function createNewRow(referenceRow) {
        const newRow = document.createElement('tr');
        const cellCount = referenceRow.cells.length;
        
        for (let i = 0; i < cellCount; i++) {
            const newCell = document.createElement('td');
            newCell.textContent = 'new cell';
            newRow.appendChild(newCell);
        }
        
        return newRow;
    }
    
    function insertColumnLeft(cell) {
        if (!cell) return;
        const columnIndex = cell.cellIndex;
        insertColumnAtIndex(columnIndex);
    }
    
    function insertColumnRight(cell) {
        if (!cell) return;
        const columnIndex = cell.cellIndex + 1;
        insertColumnAtIndex(columnIndex);
    }
    
    function deleteColumn(cell) {
        if (!cell) return;
        const columnIndex = cell.cellIndex;
        const table = cell.closest('table');
        
        // Delete from all rows (thead and tbody)
        const allRows = table.querySelectorAll('tr');
        allRows.forEach(row => {
            if (row.cells[columnIndex]) {
                row.cells[columnIndex].remove();
            }
        });
    }
    
    function insertColumnAtIndex(columnIndex) {
        const table = currentCell.closest('table');
        const allRows = table.querySelectorAll('tr');
        
        allRows.forEach(row => {
            const isHeaderRow = row.closest('thead');
            const newCell = document.createElement(isHeaderRow ? 'th' : 'td');
            newCell.textContent = 'new cell';
            
            if (columnIndex >= row.cells.length) {
                row.appendChild(newCell);
            } else {
                row.insertBefore(newCell, row.cells[columnIndex]);
            }
        });
    }
}
```

```javascript
common/table.js
export function initializeTableSelection(tableSelector) {
    const table = document.querySelector(tableSelector);
    
    table.addEventListener('click', (e) => {
        const cell = e.target.closest('td, th');
        if (!cell) return;
        
        // Remove selected class from all cells
        const allCells = table.querySelectorAll('td, th');
        allCells.forEach(c => c.classList.remove('selected'));
        
        // Add selected class to clicked cell
        cell.classList.add('selected');
    });
}
```

```css
index.css
.table {
    border-collapse: collapse;
    width: 100%;
}

.table th,
.table td {
    box-sizing: border-box;
    border: 1px solid #000;
    padding: 8px;
    text-align: left;
}

.table th.selected,
.table td.selected {
    background-color: #e3f2fd;
}

.table:focus {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.menu {
    position: absolute;
    min-width: 100px;
    min-height: 100px;
    background-color: #fff;
    border: 1px solid #ccc;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.15);
    display: none;
    z-index: 1000;
}

.menu-item {
    padding: 8px 12px;
    cursor: pointer;
}

.menu-item:hover {
    background-color: #f5f5f5;
}
```

```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Table Example</title>
    <link rel="stylesheet" href="index.css">
</head>
<body>
    <table class="table">
        <thead>
            <tr>
                <th>cell 1 1</th>
                <th>cell 1 2</th>
                <th>cell 1 3</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>cell 2 1</td>
                <td>cell 2 2</td>
                <td>cell 2 3</td>
            </tr>
            <tr>
                <td>cell 3 1</td>
                <td>cell 3 2</td>
                <td>cell 3 3</td>
            </tr>
        </tbody>
    </table>
    <div class="menu" id="contextMenu">
        <div class="menu-item">Option 1</div>
        <div class="menu-item">Option 2</div>
        <div class="menu-item">Option 3</div>
        <div class="menu-item menu-item-insert-row-above">Insert Row Above</div>
        <div class="menu-item menu-item-insert-row-below">Insert Row Below</div>
        <div class="menu-item menu-item-delete-row">Delete Row</div>
        <div class="menu-item menu-item-select-row">Select Row</div>
        <div class="menu-item menu-item-insert-col-left">Insert Col Left</div>
        <div class="menu-item menu-item-insert-col-right">Insert Col Right</div>
        <div class="menu-item menu-item-delete-col">Delete Col</div>
        <div class="menu-item menu-item-select-col">Select Col</div>
    </div>
    <script type="module" src="index.js"></script>
</body>
</html>
```

```javascript
index.js
import { initializeContextMenu } from './common/menu.js';
import { initializeTableSelection } from './common/table.js';
import { initializeKeyboardNavigation } from './common/key.js';

console.log('Table module loaded');

initializeContextMenu('.table', '#contextMenu');
initializeTableSelection('.table');
initializeKeyboardNavigation('.table');

// Focus the table initially so keyboard navigation works
document.querySelector('.table').focus();
```
