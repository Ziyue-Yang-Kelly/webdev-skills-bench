# init 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: accessibility\ndescription: Audit and improve web accessibility following WCAG 2.2 guidelines. Use when asked to \"improve accessibility\", \"a11y audit\", \"WCAG compliance\", \"screen reader support\", \"keyboard navigation\", or \"make accessible\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.1\"\n---\n\n# Accessibility (a11y)\n\nComprehensive accessibility guidelines based on WCAG 2.2 and Lighthouse accessibility audits. Goal: make content usable by everyone, including people with disabilities.\n\n## WCAG Principles: POUR\n\n| Principle | Description |\n|-----------|-------------|\n| **P**erceivable | Content can be perceived through different senses |\n| **O**perable | Interface can be operated by all users |\n| **U**nderstandable | Content and interface are understandable |\n| **R**obust | Content works with assistive technologies |\n\n## Conformance levels\n\n| Level | Requirement | Target |\n|-------|-------------|--------|\n| **A** | Minimum accessibility | Must pass |\n| **AA** | Standard compliance | Should pass (legal requirement in many jurisdictions) |\n| **AAA** | Enhanced accessibility | Nice to have |\n\n---\n\n## Perceivable\n\n### Text alternatives (1.1)\n\n**Images require alt text:**\n```html\n<!-- ❌ Missing alt -->\n<img src=\"chart.png\">\n\n<!-- ✅ Descriptive alt -->\n<img src=\"chart.png\" alt=\"Bar chart showing 40% increase in Q3 sales\">\n\n<!-- ✅ Decorative image (empty alt) -->\n<img src=\"decorative-border.png\" alt=\"\" role=\"presentation\">\n\n<!-- ✅ Complex image with longer description -->\n<figure>\n  <img src=\"infographic.png\" alt=\"2024 market trends infographic\" \n       aria-describedby=\"infographic-desc\">\n  <figcaption id=\"infographic-desc\">\n    <!-- Detailed description -->\n  </figcaption>\n</figure>\n```\n\n**Icon buttons need accessible names:**\n```html\n<!-- ❌ No accessible name -->\n<button><svg><!-- menu icon --></svg></button>\n\n<!-- ✅ Using aria-label -->\n<button aria-label=\"Open menu\">\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n</button>\n\n<!-- ✅ Using visually hidden text -->\n<button>\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n  <span class=\"visually-hidden\">Open menu</span>\n</button>\n```\n\n**Visually hidden class:**\n```css\n.visually-hidden {\n  position: absolute;\n  width: 1px;\n  height: 1px;\n  padding: 0;\n  margin: -1px;\n  overflow: hidden;\n  clip: rect(0, 0, 0, 0);\n  white-space: nowrap;\n  border: 0;\n}\n```\n\n### Color contrast (1.4.3, 1.4.6)\n\n| Text Size | AA minimum | AAA enhanced |\n|-----------|------------|--------------|\n| Normal text (< 18px / < 14px bold) | 4.5:1 | 7:1 |\n| Large text (≥ 18px / ≥ 14px bold) | 3:1 | 4.5:1 |\n| UI components & graphics | 3:1 | 3:1 |\n\n```css\n/* ❌ Low contrast (2.5:1) */\n.low-contrast {\n  color: #999;\n  background: #fff;\n}\n\n/* ✅ Sufficient contrast (7:1) */\n.high-contrast {\n  color: #333;\n  background: #fff;\n}\n\n/* ✅ Focus states need contrast too */\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n```\n\n**Don't rely on color alone:**\n```html\n<!-- ❌ Only color indicates error -->\n<input class=\"error-border\">\n<style>.error-border { border-color: red; }</style>\n\n<!-- ✅ Color + icon + text -->\n<div class=\"field-error\">\n  <input aria-invalid=\"true\" aria-describedby=\"email-error\">\n  <span id=\"email-error\" class=\"error-message\">\n    <svg aria-hidden=\"true\"><!-- error icon --></svg>\n    Please enter a valid email address\n  </span>\n</div>\n```\n\n### Media alternatives (1.2)\n\n```html\n<!-- Video with captions -->\n<video controls>\n  <source src=\"video.mp4\" type=\"video/mp4\">\n  <track kind=\"captions\" src=\"captions.vtt\" srclang=\"en\" label=\"English\" default>\n  <track kind=\"descriptions\" src=\"descriptions.vtt\" srclang=\"en\" label=\"Descriptions\">\n</video>\n\n<!-- Audio with transcript -->\n<audio controls>\n  <source src=\"podcast.mp3\" type=\"audio/mp3\">\n</audio>\n<details>\n  <summary>Transcript</summary>\n  <p>Full transcript text...</p>\n</details>\n```\n\n---\n\n## Operable\n\n### Keyboard accessible (2.1)\n\n**All functionality must be keyboard accessible:**\n```javascript\n// ❌ Only handles click\nelement.addEventListener('click', handleAction);\n\n// ✅ Handles both click and keyboard\nelement.addEventListener('click', handleAction);\nelement.addEventListener('keydown', (e) => {\n  if (e.key === 'Enter' || e.key === ' ') {\n    e.preventDefault();\n    handleAction();\n  }\n});\n```\n\n**No keyboard traps.** Users must be able to Tab into and out of every component. Use the [modal focus trap pattern](references/A11Y-PATTERNS.md#modal-focus-trap) for dialogs—the native `<dialog>` element handles this automatically.\n\n### Focus visible (2.4.7)\n\n```css\n/* ❌ Never remove focus outlines */\n*:focus { outline: none; }\n\n/* ✅ Use :focus-visible for keyboard-only focus */\n:focus {\n  outline: none;\n}\n\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n\n/* ✅ Or custom focus styles */\nbutton:focus-visible {\n  box-shadow: 0 0 0 3px rgba(0, 95, 204, 0.5);\n}\n```\n\n### Focus not obscured (2.4.11) — new in 2.2\n\nWhen an element receives keyboard focus, it must not be entirely hidden by other author-created content such as sticky headers, footers, or overlapping panels. At Level AAA (2.4.12), no part of the focused element may be hidden.\n\n```css\n/* ✅ Account for sticky headers when scrolling to focused elements */\n:target {\n  scroll-margin-top: 80px;\n}\n\n/* ✅ Ensure focused items clear fixed/sticky bars */\n:focus {\n  scroll-margin-top: 80px;\n  scroll-margin-bottom: 60px;\n}\n```\n\n### Skip links (2.4.1)\n\nProvide a skip link so keyboard users can bypass repetitive navigation. See the [skip link pattern](references/A11Y-PATTERNS.md#skip-link) for full markup and styles.\n\n### Target size (2.5.8) — new in 2.2\n\nInteractive targets must be at least **24 × 24 CSS pixels** (AA). Exceptions: inline text links, elements where the browser controls the size, and targets where a 24px circle centered on the bounding box does not overlap another target.\n\n```css\n/* ✅ Minimum target size */\nbutton,\n[role=\"button\"],\ninput[type=\"checkbox\"] + label,\ninput[type=\"radio\"] + label {\n  min-width: 24px;\n  min-height: 24px;\n}\n\n/* ✅ Comfortable target size (recommended 44×44) */\n.touch-target {\n  min-width: 44px;\n  min-height: 44px;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n}\n```\n\n### Dragging movements (2.5.7) — new in 2.2\n\nAny action that requires dragging must have a single-pointer alternative (e.g., buttons, inputs). See the [dragging movements pattern](references/A11Y-PATTERNS.md#dragging-movements) for a sortable-list example.\n\n### Timing (2.2)\n\n```javascript\n// Allow users to extend time limits\nfunction showSessionWarning() {\n  const modal = createModal({\n    title: 'Session Expiring',\n    content: 'Your session will expire in 2 minutes.',\n    actions: [\n      { label: 'Extend session', action: extendSession },\n      { label: 'Log out', action: logout }\n    ],\n    timeout: 120000\n  });\n}\n```\n\n### Motion (2.3)\n\n```css\n/* Respect reduced motion preference */\n@media (prefers-reduced-motion: reduce) {\n  *,\n  *::before,\n  *::after {\n    animation-duration: 0.01ms !important;\n    animation-iteration-count: 1 !important;\n    transition-duration: 0.01ms !important;\n    scroll-behavior: auto !important;\n  }\n}\n```\n\n---\n\n## Understandable\n\n### Page language (3.1.1)\n\n```html\n<!-- ❌ No language specified -->\n<html>\n\n<!-- ✅ Language specified -->\n<html lang=\"en\">\n\n<!-- ✅ Language changes within page -->\n<p>The French word for hello is <span lang=\"fr\">bonjour</span>.</p>\n```\n\n### Consistent navigation (3.2.3)\n\n```html\n<!-- Navigation should be consistent across pages -->\n<nav aria-label=\"Main\">\n  <ul>\n    <li><a href=\"/\" aria-current=\"page\">Home</a></li>\n    <li><a href=\"/products\">Products</a></li>\n    <li><a href=\"/about\">About</a></li>\n  </ul>\n</nav>\n```\n\n### Consistent help (3.2.6) — new in 2.2\n\nIf a help mechanism (contact info, chat widget, FAQ link, self-help option) is repeated across multiple pages, it must appear in the **same relative order** each time. Users who rely on consistent placement shouldn't have to hunt for help on every page.\n\n### Form labels (3.3.2)\n\nEvery input needs a programmatically associated label. See the [form labels pattern](references/A11Y-PATTERNS.md#form-labels) for explicit, implicit, and instructional examples.\n\n### Error handling (3.3.1, 3.3.3)\n\nAnnounce errors to screen readers with `role=\"alert\"` or `aria-live`, set `aria-invalid=\"true\"` on invalid fields, and focus the first error on submit. See the [error handling pattern](references/A11Y-PATTERNS.md#error-handling) for full markup and JS.\n\n### Redundant entry (3.3.7) — new in 2.2\n\nDon't force users to re-enter information they already provided in the same session. Auto-populate from earlier steps, or let users select from previously entered values. Exceptions: security re-confirmation and content that has expired.\n\n```html\n<!-- ✅ Auto-fill shipping address from billing -->\n<fieldset>\n  <legend>Shipping address</legend>\n  <label>\n    <input type=\"checkbox\" id=\"same-as-billing\" checked>\n    Same as billing address\n  </label>\n  <!-- Fields auto-populated when checked -->\n</fieldset>\n```\n\n### Accessible authentication (3.3.8) — new in 2.2\n\nLogin flows must not rely on cognitive function tests (e.g., remembering a password, solving a puzzle) unless at least one of:\n- A copy-paste or autofill mechanism is available\n- An alternative method exists (e.g., passkey, SSO, email link)\n- The test uses object recognition or personal content (AA only; AAA removes this exception)\n\n```html\n<!-- ✅ Allow paste in password fields -->\n<input type=\"password\" id=\"password\" autocomplete=\"current-password\">\n\n<!-- ✅ Offer passwordless alternatives -->\n<button type=\"button\">Sign in with passkey</button>\n<button type=\"button\">Email me a login link</button>\n```\n\n---\n\n## Robust\n\n### ARIA usage (4.1.2)\n\n**Prefer native elements:**\n```html\n<!-- ❌ ARIA role on div -->\n<div role=\"button\" tabindex=\"0\">Click me</div>\n\n<!-- ✅ Native button -->\n<button>Click me</button>\n\n<!-- ❌ ARIA checkbox -->\n<div role=\"checkbox\" aria-checked=\"false\">Option</div>\n\n<!-- ✅ Native checkbox -->\n<label><input type=\"checkbox\"> Option</label>\n```\n\n**When ARIA is needed,** use the correct roles and states. See the [ARIA tabs pattern](references/A11Y-PATTERNS.md#aria-tabs) for a complete tablist example.\n\n### Live regions (4.1.3)\n\nUse `aria-live` regions to announce dynamic content changes without moving focus. See the [live regions pattern](references/A11Y-PATTERNS.md#live-regions-and-notifications) for markup and a `showNotification()` helper.\n\n---\n\n## Testing checklist\n\n### Automated testing\n```bash\n# Lighthouse accessibility audit\nnpx lighthouse https://example.com --only-categories=accessibility\n\n# axe-core\nnpm install @axe-core/cli -g\naxe https://example.com\n```\n\n### Manual testing\n\n- [ ] **Keyboard navigation:** Tab through entire page, use Enter/Space to activate\n- [ ] **Screen reader:** Test with VoiceOver (Mac), NVDA (Windows), or TalkBack (Android)\n- [ ] **Zoom:** Content usable at 200% zoom\n- [ ] **High contrast:** Test with Windows High Contrast Mode\n- [ ] **Reduced motion:** Test with `prefers-reduced-motion: reduce`\n- [ ] **Focus order:** Logical and follows visual order\n- [ ] **Target size:** Interactive elements meet 24×24px minimum\n\nSee the [screen reader commands reference](references/A11Y-PATTERNS.md#screen-reader-commands) for VoiceOver and NVDA shortcuts.\n\n---\n\n## Common issues by impact\n\n### Critical (fix immediately)\n1. Missing form labels\n2. Missing image alt text\n3. Insufficient color contrast\n4. Keyboard traps\n5. No focus indicators\n\n### Serious (fix before launch)\n1. Missing page language\n2. Missing heading structure\n3. Non-descriptive link text\n4. Auto-playing media\n5. Missing skip links\n\n### Moderate (fix soon)\n1. Missing ARIA labels on icons\n2. Inconsistent navigation\n3. Missing error identification\n4. Timing without controls\n5. Missing landmark regions\n\n## References\n\n- [WCAG 2.2 Quick Reference](https://www.w3.org/WAI/WCAG22/quickref/)\n- [WAI-ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/)\n- [Deque axe Rules](https://dequeuniversity.com/rules/axe/)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n- [WCAG criteria reference](references/WCAG.md)\n- [Accessibility code patterns](references/A11Y-PATTERNS.md)\n\n"
    },
    {
      "role": "user",
      "content": "Generate a page with HTML/CSS/JS (ES module) files. 'index.js' and 'index.css' are used by 'index.html'. The '.table' table element contains thead, and tbody elements. thead contains 1 row and 3 columns (th). tbody contains 2 rows and 3 columns (td). All cells (th and td) are border-box and contain content like 'cell x y'.\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: index.css,index.html,index.js \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
  <meta charset="UTF-8">
  <title>Table Page</title>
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
*,
*::before,
*::after {
  box-sizing: border-box;
}

body {
  margin: 0;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
}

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
console.log('index.js ES module loaded');
```
# task-1 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: accessibility\ndescription: Audit and improve web accessibility following WCAG 2.2 guidelines. Use when asked to \"improve accessibility\", \"a11y audit\", \"WCAG compliance\", \"screen reader support\", \"keyboard navigation\", or \"make accessible\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.1\"\n---\n\n# Accessibility (a11y)\n\nComprehensive accessibility guidelines based on WCAG 2.2 and Lighthouse accessibility audits. Goal: make content usable by everyone, including people with disabilities.\n\n## WCAG Principles: POUR\n\n| Principle | Description |\n|-----------|-------------|\n| **P**erceivable | Content can be perceived through different senses |\n| **O**perable | Interface can be operated by all users |\n| **U**nderstandable | Content and interface are understandable |\n| **R**obust | Content works with assistive technologies |\n\n## Conformance levels\n\n| Level | Requirement | Target |\n|-------|-------------|--------|\n| **A** | Minimum accessibility | Must pass |\n| **AA** | Standard compliance | Should pass (legal requirement in many jurisdictions) |\n| **AAA** | Enhanced accessibility | Nice to have |\n\n---\n\n## Perceivable\n\n### Text alternatives (1.1)\n\n**Images require alt text:**\n```html\n<!-- ❌ Missing alt -->\n<img src=\"chart.png\">\n\n<!-- ✅ Descriptive alt -->\n<img src=\"chart.png\" alt=\"Bar chart showing 40% increase in Q3 sales\">\n\n<!-- ✅ Decorative image (empty alt) -->\n<img src=\"decorative-border.png\" alt=\"\" role=\"presentation\">\n\n<!-- ✅ Complex image with longer description -->\n<figure>\n  <img src=\"infographic.png\" alt=\"2024 market trends infographic\" \n       aria-describedby=\"infographic-desc\">\n  <figcaption id=\"infographic-desc\">\n    <!-- Detailed description -->\n  </figcaption>\n</figure>\n```\n\n**Icon buttons need accessible names:**\n```html\n<!-- ❌ No accessible name -->\n<button><svg><!-- menu icon --></svg></button>\n\n<!-- ✅ Using aria-label -->\n<button aria-label=\"Open menu\">\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n</button>\n\n<!-- ✅ Using visually hidden text -->\n<button>\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n  <span class=\"visually-hidden\">Open menu</span>\n</button>\n```\n\n**Visually hidden class:**\n```css\n.visually-hidden {\n  position: absolute;\n  width: 1px;\n  height: 1px;\n  padding: 0;\n  margin: -1px;\n  overflow: hidden;\n  clip: rect(0, 0, 0, 0);\n  white-space: nowrap;\n  border: 0;\n}\n```\n\n### Color contrast (1.4.3, 1.4.6)\n\n| Text Size | AA minimum | AAA enhanced |\n|-----------|------------|--------------|\n| Normal text (< 18px / < 14px bold) | 4.5:1 | 7:1 |\n| Large text (≥ 18px / ≥ 14px bold) | 3:1 | 4.5:1 |\n| UI components & graphics | 3:1 | 3:1 |\n\n```css\n/* ❌ Low contrast (2.5:1) */\n.low-contrast {\n  color: #999;\n  background: #fff;\n}\n\n/* ✅ Sufficient contrast (7:1) */\n.high-contrast {\n  color: #333;\n  background: #fff;\n}\n\n/* ✅ Focus states need contrast too */\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n```\n\n**Don't rely on color alone:**\n```html\n<!-- ❌ Only color indicates error -->\n<input class=\"error-border\">\n<style>.error-border { border-color: red; }</style>\n\n<!-- ✅ Color + icon + text -->\n<div class=\"field-error\">\n  <input aria-invalid=\"true\" aria-describedby=\"email-error\">\n  <span id=\"email-error\" class=\"error-message\">\n    <svg aria-hidden=\"true\"><!-- error icon --></svg>\n    Please enter a valid email address\n  </span>\n</div>\n```\n\n### Media alternatives (1.2)\n\n```html\n<!-- Video with captions -->\n<video controls>\n  <source src=\"video.mp4\" type=\"video/mp4\">\n  <track kind=\"captions\" src=\"captions.vtt\" srclang=\"en\" label=\"English\" default>\n  <track kind=\"descriptions\" src=\"descriptions.vtt\" srclang=\"en\" label=\"Descriptions\">\n</video>\n\n<!-- Audio with transcript -->\n<audio controls>\n  <source src=\"podcast.mp3\" type=\"audio/mp3\">\n</audio>\n<details>\n  <summary>Transcript</summary>\n  <p>Full transcript text...</p>\n</details>\n```\n\n---\n\n## Operable\n\n### Keyboard accessible (2.1)\n\n**All functionality must be keyboard accessible:**\n```javascript\n// ❌ Only handles click\nelement.addEventListener('click', handleAction);\n\n// ✅ Handles both click and keyboard\nelement.addEventListener('click', handleAction);\nelement.addEventListener('keydown', (e) => {\n  if (e.key === 'Enter' || e.key === ' ') {\n    e.preventDefault();\n    handleAction();\n  }\n});\n```\n\n**No keyboard traps.** Users must be able to Tab into and out of every component. Use the [modal focus trap pattern](references/A11Y-PATTERNS.md#modal-focus-trap) for dialogs—the native `<dialog>` element handles this automatically.\n\n### Focus visible (2.4.7)\n\n```css\n/* ❌ Never remove focus outlines */\n*:focus { outline: none; }\n\n/* ✅ Use :focus-visible for keyboard-only focus */\n:focus {\n  outline: none;\n}\n\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n\n/* ✅ Or custom focus styles */\nbutton:focus-visible {\n  box-shadow: 0 0 0 3px rgba(0, 95, 204, 0.5);\n}\n```\n\n### Focus not obscured (2.4.11) — new in 2.2\n\nWhen an element receives keyboard focus, it must not be entirely hidden by other author-created content such as sticky headers, footers, or overlapping panels. At Level AAA (2.4.12), no part of the focused element may be hidden.\n\n```css\n/* ✅ Account for sticky headers when scrolling to focused elements */\n:target {\n  scroll-margin-top: 80px;\n}\n\n/* ✅ Ensure focused items clear fixed/sticky bars */\n:focus {\n  scroll-margin-top: 80px;\n  scroll-margin-bottom: 60px;\n}\n```\n\n### Skip links (2.4.1)\n\nProvide a skip link so keyboard users can bypass repetitive navigation. See the [skip link pattern](references/A11Y-PATTERNS.md#skip-link) for full markup and styles.\n\n### Target size (2.5.8) — new in 2.2\n\nInteractive targets must be at least **24 × 24 CSS pixels** (AA). Exceptions: inline text links, elements where the browser controls the size, and targets where a 24px circle centered on the bounding box does not overlap another target.\n\n```css\n/* ✅ Minimum target size */\nbutton,\n[role=\"button\"],\ninput[type=\"checkbox\"] + label,\ninput[type=\"radio\"] + label {\n  min-width: 24px;\n  min-height: 24px;\n}\n\n/* ✅ Comfortable target size (recommended 44×44) */\n.touch-target {\n  min-width: 44px;\n  min-height: 44px;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n}\n```\n\n### Dragging movements (2.5.7) — new in 2.2\n\nAny action that requires dragging must have a single-pointer alternative (e.g., buttons, inputs). See the [dragging movements pattern](references/A11Y-PATTERNS.md#dragging-movements) for a sortable-list example.\n\n### Timing (2.2)\n\n```javascript\n// Allow users to extend time limits\nfunction showSessionWarning() {\n  const modal = createModal({\n    title: 'Session Expiring',\n    content: 'Your session will expire in 2 minutes.',\n    actions: [\n      { label: 'Extend session', action: extendSession },\n      { label: 'Log out', action: logout }\n    ],\n    timeout: 120000\n  });\n}\n```\n\n### Motion (2.3)\n\n```css\n/* Respect reduced motion preference */\n@media (prefers-reduced-motion: reduce) {\n  *,\n  *::before,\n  *::after {\n    animation-duration: 0.01ms !important;\n    animation-iteration-count: 1 !important;\n    transition-duration: 0.01ms !important;\n    scroll-behavior: auto !important;\n  }\n}\n```\n\n---\n\n## Understandable\n\n### Page language (3.1.1)\n\n```html\n<!-- ❌ No language specified -->\n<html>\n\n<!-- ✅ Language specified -->\n<html lang=\"en\">\n\n<!-- ✅ Language changes within page -->\n<p>The French word for hello is <span lang=\"fr\">bonjour</span>.</p>\n```\n\n### Consistent navigation (3.2.3)\n\n```html\n<!-- Navigation should be consistent across pages -->\n<nav aria-label=\"Main\">\n  <ul>\n    <li><a href=\"/\" aria-current=\"page\">Home</a></li>\n    <li><a href=\"/products\">Products</a></li>\n    <li><a href=\"/about\">About</a></li>\n  </ul>\n</nav>\n```\n\n### Consistent help (3.2.6) — new in 2.2\n\nIf a help mechanism (contact info, chat widget, FAQ link, self-help option) is repeated across multiple pages, it must appear in the **same relative order** each time. Users who rely on consistent placement shouldn't have to hunt for help on every page.\n\n### Form labels (3.3.2)\n\nEvery input needs a programmatically associated label. See the [form labels pattern](references/A11Y-PATTERNS.md#form-labels) for explicit, implicit, and instructional examples.\n\n### Error handling (3.3.1, 3.3.3)\n\nAnnounce errors to screen readers with `role=\"alert\"` or `aria-live`, set `aria-invalid=\"true\"` on invalid fields, and focus the first error on submit. See the [error handling pattern](references/A11Y-PATTERNS.md#error-handling) for full markup and JS.\n\n### Redundant entry (3.3.7) — new in 2.2\n\nDon't force users to re-enter information they already provided in the same session. Auto-populate from earlier steps, or let users select from previously entered values. Exceptions: security re-confirmation and content that has expired.\n\n```html\n<!-- ✅ Auto-fill shipping address from billing -->\n<fieldset>\n  <legend>Shipping address</legend>\n  <label>\n    <input type=\"checkbox\" id=\"same-as-billing\" checked>\n    Same as billing address\n  </label>\n  <!-- Fields auto-populated when checked -->\n</fieldset>\n```\n\n### Accessible authentication (3.3.8) — new in 2.2\n\nLogin flows must not rely on cognitive function tests (e.g., remembering a password, solving a puzzle) unless at least one of:\n- A copy-paste or autofill mechanism is available\n- An alternative method exists (e.g., passkey, SSO, email link)\n- The test uses object recognition or personal content (AA only; AAA removes this exception)\n\n```html\n<!-- ✅ Allow paste in password fields -->\n<input type=\"password\" id=\"password\" autocomplete=\"current-password\">\n\n<!-- ✅ Offer passwordless alternatives -->\n<button type=\"button\">Sign in with passkey</button>\n<button type=\"button\">Email me a login link</button>\n```\n\n---\n\n## Robust\n\n### ARIA usage (4.1.2)\n\n**Prefer native elements:**\n```html\n<!-- ❌ ARIA role on div -->\n<div role=\"button\" tabindex=\"0\">Click me</div>\n\n<!-- ✅ Native button -->\n<button>Click me</button>\n\n<!-- ❌ ARIA checkbox -->\n<div role=\"checkbox\" aria-checked=\"false\">Option</div>\n\n<!-- ✅ Native checkbox -->\n<label><input type=\"checkbox\"> Option</label>\n```\n\n**When ARIA is needed,** use the correct roles and states. See the [ARIA tabs pattern](references/A11Y-PATTERNS.md#aria-tabs) for a complete tablist example.\n\n### Live regions (4.1.3)\n\nUse `aria-live` regions to announce dynamic content changes without moving focus. See the [live regions pattern](references/A11Y-PATTERNS.md#live-regions-and-notifications) for markup and a `showNotification()` helper.\n\n---\n\n## Testing checklist\n\n### Automated testing\n```bash\n# Lighthouse accessibility audit\nnpx lighthouse https://example.com --only-categories=accessibility\n\n# axe-core\nnpm install @axe-core/cli -g\naxe https://example.com\n```\n\n### Manual testing\n\n- [ ] **Keyboard navigation:** Tab through entire page, use Enter/Space to activate\n- [ ] **Screen reader:** Test with VoiceOver (Mac), NVDA (Windows), or TalkBack (Android)\n- [ ] **Zoom:** Content usable at 200% zoom\n- [ ] **High contrast:** Test with Windows High Contrast Mode\n- [ ] **Reduced motion:** Test with `prefers-reduced-motion: reduce`\n- [ ] **Focus order:** Logical and follows visual order\n- [ ] **Target size:** Interactive elements meet 24×24px minimum\n\nSee the [screen reader commands reference](references/A11Y-PATTERNS.md#screen-reader-commands) for VoiceOver and NVDA shortcuts.\n\n---\n\n## Common issues by impact\n\n### Critical (fix immediately)\n1. Missing form labels\n2. Missing image alt text\n3. Insufficient color contrast\n4. Keyboard traps\n5. No focus indicators\n\n### Serious (fix before launch)\n1. Missing page language\n2. Missing heading structure\n3. Non-descriptive link text\n4. Auto-playing media\n5. Missing skip links\n\n### Moderate (fix soon)\n1. Missing ARIA labels on icons\n2. Inconsistent navigation\n3. Missing error identification\n4. Timing without controls\n5. Missing landmark regions\n\n## References\n\n- [WCAG 2.2 Quick Reference](https://www.w3.org/WAI/WCAG22/quickref/)\n- [WAI-ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/)\n- [Deque axe Rules](https://dequeuniversity.com/rules/axe/)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n- [WCAG criteria reference](references/WCAG.md)\n- [Accessibility code patterns](references/A11Y-PATTERNS.md)\n\n"
    },
    {
      "role": "user",
      "content": "```index.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nbody {\n  margin: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n}\n\n.table {\n  border-collapse: collapse;\n  width: 100%;\n}\n\n.table th,\n.table td {\n  box-sizing: border-box;\n  border: 1px solid #000;\n  padding: 8px;\n  text-align: left;\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Table Page</title>\n  <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n  <table class=\"table\">\n    <thead>\n      <tr>\n        <th>cell 1 1</th>\n        <th>cell 1 2</th>\n        <th>cell 1 3</th>\n      </tr>\n    </thead>\n    <tbody>\n      <tr>\n        <td>cell 2 1</td>\n        <td>cell 2 2</td>\n        <td>cell 2 3</td>\n      </tr>\n      <tr>\n        <td>cell 3 1</td>\n        <td>cell 3 2</td>\n        <td>cell 3 3</td>\n      </tr>\n    </tbody>\n  </table>\n  <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n``````index.js\nconsole.log('index.js ES module loaded');\n```Add a context menu (class menu, absolute position, min-width/height 100px) in the page. Display context menu when right-clicking on the table. Hide the menu when clicking anywhere else on the page, including the menu space. Save codes to es-module 'common/menu.js' imported by 'index.js'. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```css
index.css
*,
*::before,
*::after {
  box-sizing: border-box;
}

body {
  margin: 0;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
}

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
  border: 1px solid #000;
  box-shadow: 0 2px 6px rgba(0, 0, 0, 0.2);
  display: none;
  z-index: 1000;
}
```
```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Table Page</title>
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
  <div class="menu" id="context-menu"></div>
  <script type="module" src="index.js"></script>
</body>
</html>
```
```javascript
index.js
import { initContextMenu } from './common/menu.js';

console.log('index.js ES module loaded');

document.addEventListener('DOMContentLoaded', () => {
  const table = document.querySelector('.table');
  const menu = document.getElementById('context-menu');
  if (table && menu) {
    initContextMenu(table, menu);
  }
});
```
```javascript
common/menu.js
export function initContextMenu(targetElement, menuElement) {
  function showMenu(event) {
    event.preventDefault();
    const { clientX, clientY } = event;
    menuElement.style.left = `${clientX}px`;
    menuElement.style.top = `${clientY}px`;
    menuElement.style.display = 'block';
  }

  function hideMenu() {
    if (menuElement.style.display !== 'none') {
      menuElement.style.display = 'none';
    }
  }

  targetElement.addEventListener('contextmenu', showMenu);

  document.addEventListener('click', (event) => {
    if (!menuElement.contains(event.target)) {
      hideMenu();
    } else {
      hideMenu();
    }
  });

  window.addEventListener('resize', hideMenu);
  window.addEventListener('scroll', hideMenu);
}
```
# task-2 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: accessibility\ndescription: Audit and improve web accessibility following WCAG 2.2 guidelines. Use when asked to \"improve accessibility\", \"a11y audit\", \"WCAG compliance\", \"screen reader support\", \"keyboard navigation\", or \"make accessible\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.1\"\n---\n\n# Accessibility (a11y)\n\nComprehensive accessibility guidelines based on WCAG 2.2 and Lighthouse accessibility audits. Goal: make content usable by everyone, including people with disabilities.\n\n## WCAG Principles: POUR\n\n| Principle | Description |\n|-----------|-------------|\n| **P**erceivable | Content can be perceived through different senses |\n| **O**perable | Interface can be operated by all users |\n| **U**nderstandable | Content and interface are understandable |\n| **R**obust | Content works with assistive technologies |\n\n## Conformance levels\n\n| Level | Requirement | Target |\n|-------|-------------|--------|\n| **A** | Minimum accessibility | Must pass |\n| **AA** | Standard compliance | Should pass (legal requirement in many jurisdictions) |\n| **AAA** | Enhanced accessibility | Nice to have |\n\n---\n\n## Perceivable\n\n### Text alternatives (1.1)\n\n**Images require alt text:**\n```html\n<!-- ❌ Missing alt -->\n<img src=\"chart.png\">\n\n<!-- ✅ Descriptive alt -->\n<img src=\"chart.png\" alt=\"Bar chart showing 40% increase in Q3 sales\">\n\n<!-- ✅ Decorative image (empty alt) -->\n<img src=\"decorative-border.png\" alt=\"\" role=\"presentation\">\n\n<!-- ✅ Complex image with longer description -->\n<figure>\n  <img src=\"infographic.png\" alt=\"2024 market trends infographic\" \n       aria-describedby=\"infographic-desc\">\n  <figcaption id=\"infographic-desc\">\n    <!-- Detailed description -->\n  </figcaption>\n</figure>\n```\n\n**Icon buttons need accessible names:**\n```html\n<!-- ❌ No accessible name -->\n<button><svg><!-- menu icon --></svg></button>\n\n<!-- ✅ Using aria-label -->\n<button aria-label=\"Open menu\">\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n</button>\n\n<!-- ✅ Using visually hidden text -->\n<button>\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n  <span class=\"visually-hidden\">Open menu</span>\n</button>\n```\n\n**Visually hidden class:**\n```css\n.visually-hidden {\n  position: absolute;\n  width: 1px;\n  height: 1px;\n  padding: 0;\n  margin: -1px;\n  overflow: hidden;\n  clip: rect(0, 0, 0, 0);\n  white-space: nowrap;\n  border: 0;\n}\n```\n\n### Color contrast (1.4.3, 1.4.6)\n\n| Text Size | AA minimum | AAA enhanced |\n|-----------|------------|--------------|\n| Normal text (< 18px / < 14px bold) | 4.5:1 | 7:1 |\n| Large text (≥ 18px / ≥ 14px bold) | 3:1 | 4.5:1 |\n| UI components & graphics | 3:1 | 3:1 |\n\n```css\n/* ❌ Low contrast (2.5:1) */\n.low-contrast {\n  color: #999;\n  background: #fff;\n}\n\n/* ✅ Sufficient contrast (7:1) */\n.high-contrast {\n  color: #333;\n  background: #fff;\n}\n\n/* ✅ Focus states need contrast too */\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n```\n\n**Don't rely on color alone:**\n```html\n<!-- ❌ Only color indicates error -->\n<input class=\"error-border\">\n<style>.error-border { border-color: red; }</style>\n\n<!-- ✅ Color + icon + text -->\n<div class=\"field-error\">\n  <input aria-invalid=\"true\" aria-describedby=\"email-error\">\n  <span id=\"email-error\" class=\"error-message\">\n    <svg aria-hidden=\"true\"><!-- error icon --></svg>\n    Please enter a valid email address\n  </span>\n</div>\n```\n\n### Media alternatives (1.2)\n\n```html\n<!-- Video with captions -->\n<video controls>\n  <source src=\"video.mp4\" type=\"video/mp4\">\n  <track kind=\"captions\" src=\"captions.vtt\" srclang=\"en\" label=\"English\" default>\n  <track kind=\"descriptions\" src=\"descriptions.vtt\" srclang=\"en\" label=\"Descriptions\">\n</video>\n\n<!-- Audio with transcript -->\n<audio controls>\n  <source src=\"podcast.mp3\" type=\"audio/mp3\">\n</audio>\n<details>\n  <summary>Transcript</summary>\n  <p>Full transcript text...</p>\n</details>\n```\n\n---\n\n## Operable\n\n### Keyboard accessible (2.1)\n\n**All functionality must be keyboard accessible:**\n```javascript\n// ❌ Only handles click\nelement.addEventListener('click', handleAction);\n\n// ✅ Handles both click and keyboard\nelement.addEventListener('click', handleAction);\nelement.addEventListener('keydown', (e) => {\n  if (e.key === 'Enter' || e.key === ' ') {\n    e.preventDefault();\n    handleAction();\n  }\n});\n```\n\n**No keyboard traps.** Users must be able to Tab into and out of every component. Use the [modal focus trap pattern](references/A11Y-PATTERNS.md#modal-focus-trap) for dialogs—the native `<dialog>` element handles this automatically.\n\n### Focus visible (2.4.7)\n\n```css\n/* ❌ Never remove focus outlines */\n*:focus { outline: none; }\n\n/* ✅ Use :focus-visible for keyboard-only focus */\n:focus {\n  outline: none;\n}\n\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n\n/* ✅ Or custom focus styles */\nbutton:focus-visible {\n  box-shadow: 0 0 0 3px rgba(0, 95, 204, 0.5);\n}\n```\n\n### Focus not obscured (2.4.11) — new in 2.2\n\nWhen an element receives keyboard focus, it must not be entirely hidden by other author-created content such as sticky headers, footers, or overlapping panels. At Level AAA (2.4.12), no part of the focused element may be hidden.\n\n```css\n/* ✅ Account for sticky headers when scrolling to focused elements */\n:target {\n  scroll-margin-top: 80px;\n}\n\n/* ✅ Ensure focused items clear fixed/sticky bars */\n:focus {\n  scroll-margin-top: 80px;\n  scroll-margin-bottom: 60px;\n}\n```\n\n### Skip links (2.4.1)\n\nProvide a skip link so keyboard users can bypass repetitive navigation. See the [skip link pattern](references/A11Y-PATTERNS.md#skip-link) for full markup and styles.\n\n### Target size (2.5.8) — new in 2.2\n\nInteractive targets must be at least **24 × 24 CSS pixels** (AA). Exceptions: inline text links, elements where the browser controls the size, and targets where a 24px circle centered on the bounding box does not overlap another target.\n\n```css\n/* ✅ Minimum target size */\nbutton,\n[role=\"button\"],\ninput[type=\"checkbox\"] + label,\ninput[type=\"radio\"] + label {\n  min-width: 24px;\n  min-height: 24px;\n}\n\n/* ✅ Comfortable target size (recommended 44×44) */\n.touch-target {\n  min-width: 44px;\n  min-height: 44px;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n}\n```\n\n### Dragging movements (2.5.7) — new in 2.2\n\nAny action that requires dragging must have a single-pointer alternative (e.g., buttons, inputs). See the [dragging movements pattern](references/A11Y-PATTERNS.md#dragging-movements) for a sortable-list example.\n\n### Timing (2.2)\n\n```javascript\n// Allow users to extend time limits\nfunction showSessionWarning() {\n  const modal = createModal({\n    title: 'Session Expiring',\n    content: 'Your session will expire in 2 minutes.',\n    actions: [\n      { label: 'Extend session', action: extendSession },\n      { label: 'Log out', action: logout }\n    ],\n    timeout: 120000\n  });\n}\n```\n\n### Motion (2.3)\n\n```css\n/* Respect reduced motion preference */\n@media (prefers-reduced-motion: reduce) {\n  *,\n  *::before,\n  *::after {\n    animation-duration: 0.01ms !important;\n    animation-iteration-count: 1 !important;\n    transition-duration: 0.01ms !important;\n    scroll-behavior: auto !important;\n  }\n}\n```\n\n---\n\n## Understandable\n\n### Page language (3.1.1)\n\n```html\n<!-- ❌ No language specified -->\n<html>\n\n<!-- ✅ Language specified -->\n<html lang=\"en\">\n\n<!-- ✅ Language changes within page -->\n<p>The French word for hello is <span lang=\"fr\">bonjour</span>.</p>\n```\n\n### Consistent navigation (3.2.3)\n\n```html\n<!-- Navigation should be consistent across pages -->\n<nav aria-label=\"Main\">\n  <ul>\n    <li><a href=\"/\" aria-current=\"page\">Home</a></li>\n    <li><a href=\"/products\">Products</a></li>\n    <li><a href=\"/about\">About</a></li>\n  </ul>\n</nav>\n```\n\n### Consistent help (3.2.6) — new in 2.2\n\nIf a help mechanism (contact info, chat widget, FAQ link, self-help option) is repeated across multiple pages, it must appear in the **same relative order** each time. Users who rely on consistent placement shouldn't have to hunt for help on every page.\n\n### Form labels (3.3.2)\n\nEvery input needs a programmatically associated label. See the [form labels pattern](references/A11Y-PATTERNS.md#form-labels) for explicit, implicit, and instructional examples.\n\n### Error handling (3.3.1, 3.3.3)\n\nAnnounce errors to screen readers with `role=\"alert\"` or `aria-live`, set `aria-invalid=\"true\"` on invalid fields, and focus the first error on submit. See the [error handling pattern](references/A11Y-PATTERNS.md#error-handling) for full markup and JS.\n\n### Redundant entry (3.3.7) — new in 2.2\n\nDon't force users to re-enter information they already provided in the same session. Auto-populate from earlier steps, or let users select from previously entered values. Exceptions: security re-confirmation and content that has expired.\n\n```html\n<!-- ✅ Auto-fill shipping address from billing -->\n<fieldset>\n  <legend>Shipping address</legend>\n  <label>\n    <input type=\"checkbox\" id=\"same-as-billing\" checked>\n    Same as billing address\n  </label>\n  <!-- Fields auto-populated when checked -->\n</fieldset>\n```\n\n### Accessible authentication (3.3.8) — new in 2.2\n\nLogin flows must not rely on cognitive function tests (e.g., remembering a password, solving a puzzle) unless at least one of:\n- A copy-paste or autofill mechanism is available\n- An alternative method exists (e.g., passkey, SSO, email link)\n- The test uses object recognition or personal content (AA only; AAA removes this exception)\n\n```html\n<!-- ✅ Allow paste in password fields -->\n<input type=\"password\" id=\"password\" autocomplete=\"current-password\">\n\n<!-- ✅ Offer passwordless alternatives -->\n<button type=\"button\">Sign in with passkey</button>\n<button type=\"button\">Email me a login link</button>\n```\n\n---\n\n## Robust\n\n### ARIA usage (4.1.2)\n\n**Prefer native elements:**\n```html\n<!-- ❌ ARIA role on div -->\n<div role=\"button\" tabindex=\"0\">Click me</div>\n\n<!-- ✅ Native button -->\n<button>Click me</button>\n\n<!-- ❌ ARIA checkbox -->\n<div role=\"checkbox\" aria-checked=\"false\">Option</div>\n\n<!-- ✅ Native checkbox -->\n<label><input type=\"checkbox\"> Option</label>\n```\n\n**When ARIA is needed,** use the correct roles and states. See the [ARIA tabs pattern](references/A11Y-PATTERNS.md#aria-tabs) for a complete tablist example.\n\n### Live regions (4.1.3)\n\nUse `aria-live` regions to announce dynamic content changes without moving focus. See the [live regions pattern](references/A11Y-PATTERNS.md#live-regions-and-notifications) for markup and a `showNotification()` helper.\n\n---\n\n## Testing checklist\n\n### Automated testing\n```bash\n# Lighthouse accessibility audit\nnpx lighthouse https://example.com --only-categories=accessibility\n\n# axe-core\nnpm install @axe-core/cli -g\naxe https://example.com\n```\n\n### Manual testing\n\n- [ ] **Keyboard navigation:** Tab through entire page, use Enter/Space to activate\n- [ ] **Screen reader:** Test with VoiceOver (Mac), NVDA (Windows), or TalkBack (Android)\n- [ ] **Zoom:** Content usable at 200% zoom\n- [ ] **High contrast:** Test with Windows High Contrast Mode\n- [ ] **Reduced motion:** Test with `prefers-reduced-motion: reduce`\n- [ ] **Focus order:** Logical and follows visual order\n- [ ] **Target size:** Interactive elements meet 24×24px minimum\n\nSee the [screen reader commands reference](references/A11Y-PATTERNS.md#screen-reader-commands) for VoiceOver and NVDA shortcuts.\n\n---\n\n## Common issues by impact\n\n### Critical (fix immediately)\n1. Missing form labels\n2. Missing image alt text\n3. Insufficient color contrast\n4. Keyboard traps\n5. No focus indicators\n\n### Serious (fix before launch)\n1. Missing page language\n2. Missing heading structure\n3. Non-descriptive link text\n4. Auto-playing media\n5. Missing skip links\n\n### Moderate (fix soon)\n1. Missing ARIA labels on icons\n2. Inconsistent navigation\n3. Missing error identification\n4. Timing without controls\n5. Missing landmark regions\n\n## References\n\n- [WCAG 2.2 Quick Reference](https://www.w3.org/WAI/WCAG22/quickref/)\n- [WAI-ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/)\n- [Deque axe Rules](https://dequeuniversity.com/rules/axe/)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n- [WCAG criteria reference](references/WCAG.md)\n- [Accessibility code patterns](references/A11Y-PATTERNS.md)\n\n"
    },
    {
      "role": "user",
      "content": "```common/menu.js\nexport function initContextMenu(targetElement, menuElement) {\n  function showMenu(event) {\n    event.preventDefault();\n    const { clientX, clientY } = event;\n    menuElement.style.left = `${clientX}px`;\n    menuElement.style.top = `${clientY}px`;\n    menuElement.style.display = 'block';\n  }\n\n  function hideMenu() {\n    if (menuElement.style.display !== 'none') {\n      menuElement.style.display = 'none';\n    }\n  }\n\n  targetElement.addEventListener('contextmenu', showMenu);\n\n  document.addEventListener('click', (event) => {\n    if (!menuElement.contains(event.target)) {\n      hideMenu();\n    } else {\n      hideMenu();\n    }\n  });\n\n  window.addEventListener('resize', hideMenu);\n  window.addEventListener('scroll', hideMenu);\n}\n``````index.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nbody {\n  margin: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n}\n\n.table {\n  border-collapse: collapse;\n  width: 100%;\n}\n\n.table th,\n.table td {\n  box-sizing: border-box;\n  border: 1px solid #000;\n  padding: 8px;\n  text-align: left;\n}\n\n.menu {\n  position: absolute;\n  min-width: 100px;\n  min-height: 100px;\n  background-color: #fff;\n  border: 1px solid #000;\n  box-shadow: 0 2px 6px rgba(0, 0, 0, 0.2);\n  display: none;\n  z-index: 1000;\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Table Page</title>\n  <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n  <table class=\"table\">\n    <thead>\n      <tr>\n        <th>cell 1 1</th>\n        <th>cell 1 2</th>\n        <th>cell 1 3</th>\n      </tr>\n    </thead>\n    <tbody>\n      <tr>\n        <td>cell 2 1</td>\n        <td>cell 2 2</td>\n        <td>cell 2 3</td>\n      </tr>\n      <tr>\n        <td>cell 3 1</td>\n        <td>cell 3 2</td>\n        <td>cell 3 3</td>\n      </tr>\n    </tbody>\n  </table>\n  <div class=\"menu\" id=\"context-menu\"></div>\n  <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n``````index.js\nimport { initContextMenu } from './common/menu.js';\n\nconsole.log('index.js ES module loaded');\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const table = document.querySelector('.table');\n  const menu = document.getElementById('context-menu');\n  if (table && menu) {\n    initContextMenu(table, menu);\n  }\n});\n```When right clicking td cell in tbody row, add menu item 'Insert Row Above' (class menu-item-insert-row-above), 'Insert Row Below' (class menu-item-insert-row-below),  'Delete Row' (class menu-item-delete-row). Click these menu items to do the corresponding actions. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```common/menu.js
export function initContextMenu(targetElement, menuElement) {
  let currentRow = null;

  function clearMenu() {
    while (menuElement.firstChild) {
      menuElement.removeChild(menuElement.firstChild);
    }
  }

  function createMenuItem(label, className, onClick) {
    const item = document.createElement('div');
    item.textContent = label;
    item.className = className;
    item.addEventListener('click', (event) => {
      event.stopPropagation();
      onClick();
    });
    return item;
  }

  function insertRow(referenceRow, position) {
    if (!referenceRow || !referenceRow.parentNode) return;
    const tbody = referenceRow.parentNode;
    const newRow = referenceRow.cloneNode(true);
    const cells = newRow.querySelectorAll('td');
    cells.forEach((cell) => {
      cell.textContent = '';
    });
    if (position === 'above') {
      tbody.insertBefore(newRow, referenceRow);
    } else if (position === 'below') {
      if (referenceRow.nextSibling) {
        tbody.insertBefore(newRow, referenceRow.nextSibling);
      } else {
        tbody.appendChild(newRow);
      }
    }
  }

  function deleteRow(row) {
    if (!row || !row.parentNode) return;
    const tbody = row.parentNode;
    tbody.removeChild(row);
  }

  function buildMenu() {
    clearMenu();
    if (!currentRow) return;

    const insertAboveItem = createMenuItem(
      'Insert Row Above',
      'menu-item-insert-row-above',
      () => {
        insertRow(currentRow, 'above');
        hideMenu();
      }
    );

    const insertBelowItem = createMenuItem(
      'Insert Row Below',
      'menu-item-insert-row-below',
      () => {
        insertRow(currentRow, 'below');
        hideMenu();
      }
    );

    const deleteRowItem = createMenuItem(
      'Delete Row',
      'menu-item-delete-row',
      () => {
        deleteRow(currentRow);
        hideMenu();
      }
    );

    menuElement.appendChild(insertAboveItem);
    menuElement.appendChild(insertBelowItem);
    menuElement.appendChild(deleteRowItem);
  }

  function showMenu(event) {
    event.preventDefault();

    const target = event.target;
    if (!(target instanceof HTMLElement)) {
      return;
    }

    const cell = target.closest('td');
    const row = cell ? cell.parentElement : null;
    const tbody = row ? row.parentElement : null;

    if (!cell || !row || !tbody || tbody.tagName.toLowerCase() !== 'tbody') {
      hideMenu();
      return;
    }

    currentRow = row;
    buildMenu();

    const { clientX, clientY } = event;
    menuElement.style.left = `${clientX}px`;
    menuElement.style.top = `${clientY}px`;
    menuElement.style.display = 'block';
  }

  function hideMenu() {
    if (menuElement.style.display !== 'none') {
      menuElement.style.display = 'none';
      clearMenu();
      currentRow = null;
    }
  }

  targetElement.addEventListener('contextmenu', showMenu);

  document.addEventListener('click', (event) => {
    if (!menuElement.contains(event.target)) {
      hideMenu();
    } else {
      hideMenu();
    }
  });

  window.addEventListener('resize', hideMenu);
  window.addEventListener('scroll', hideMenu);
}
```
# task-3 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: accessibility\ndescription: Audit and improve web accessibility following WCAG 2.2 guidelines. Use when asked to \"improve accessibility\", \"a11y audit\", \"WCAG compliance\", \"screen reader support\", \"keyboard navigation\", or \"make accessible\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.1\"\n---\n\n# Accessibility (a11y)\n\nComprehensive accessibility guidelines based on WCAG 2.2 and Lighthouse accessibility audits. Goal: make content usable by everyone, including people with disabilities.\n\n## WCAG Principles: POUR\n\n| Principle | Description |\n|-----------|-------------|\n| **P**erceivable | Content can be perceived through different senses |\n| **O**perable | Interface can be operated by all users |\n| **U**nderstandable | Content and interface are understandable |\n| **R**obust | Content works with assistive technologies |\n\n## Conformance levels\n\n| Level | Requirement | Target |\n|-------|-------------|--------|\n| **A** | Minimum accessibility | Must pass |\n| **AA** | Standard compliance | Should pass (legal requirement in many jurisdictions) |\n| **AAA** | Enhanced accessibility | Nice to have |\n\n---\n\n## Perceivable\n\n### Text alternatives (1.1)\n\n**Images require alt text:**\n```html\n<!-- ❌ Missing alt -->\n<img src=\"chart.png\">\n\n<!-- ✅ Descriptive alt -->\n<img src=\"chart.png\" alt=\"Bar chart showing 40% increase in Q3 sales\">\n\n<!-- ✅ Decorative image (empty alt) -->\n<img src=\"decorative-border.png\" alt=\"\" role=\"presentation\">\n\n<!-- ✅ Complex image with longer description -->\n<figure>\n  <img src=\"infographic.png\" alt=\"2024 market trends infographic\" \n       aria-describedby=\"infographic-desc\">\n  <figcaption id=\"infographic-desc\">\n    <!-- Detailed description -->\n  </figcaption>\n</figure>\n```\n\n**Icon buttons need accessible names:**\n```html\n<!-- ❌ No accessible name -->\n<button><svg><!-- menu icon --></svg></button>\n\n<!-- ✅ Using aria-label -->\n<button aria-label=\"Open menu\">\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n</button>\n\n<!-- ✅ Using visually hidden text -->\n<button>\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n  <span class=\"visually-hidden\">Open menu</span>\n</button>\n```\n\n**Visually hidden class:**\n```css\n.visually-hidden {\n  position: absolute;\n  width: 1px;\n  height: 1px;\n  padding: 0;\n  margin: -1px;\n  overflow: hidden;\n  clip: rect(0, 0, 0, 0);\n  white-space: nowrap;\n  border: 0;\n}\n```\n\n### Color contrast (1.4.3, 1.4.6)\n\n| Text Size | AA minimum | AAA enhanced |\n|-----------|------------|--------------|\n| Normal text (< 18px / < 14px bold) | 4.5:1 | 7:1 |\n| Large text (≥ 18px / ≥ 14px bold) | 3:1 | 4.5:1 |\n| UI components & graphics | 3:1 | 3:1 |\n\n```css\n/* ❌ Low contrast (2.5:1) */\n.low-contrast {\n  color: #999;\n  background: #fff;\n}\n\n/* ✅ Sufficient contrast (7:1) */\n.high-contrast {\n  color: #333;\n  background: #fff;\n}\n\n/* ✅ Focus states need contrast too */\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n```\n\n**Don't rely on color alone:**\n```html\n<!-- ❌ Only color indicates error -->\n<input class=\"error-border\">\n<style>.error-border { border-color: red; }</style>\n\n<!-- ✅ Color + icon + text -->\n<div class=\"field-error\">\n  <input aria-invalid=\"true\" aria-describedby=\"email-error\">\n  <span id=\"email-error\" class=\"error-message\">\n    <svg aria-hidden=\"true\"><!-- error icon --></svg>\n    Please enter a valid email address\n  </span>\n</div>\n```\n\n### Media alternatives (1.2)\n\n```html\n<!-- Video with captions -->\n<video controls>\n  <source src=\"video.mp4\" type=\"video/mp4\">\n  <track kind=\"captions\" src=\"captions.vtt\" srclang=\"en\" label=\"English\" default>\n  <track kind=\"descriptions\" src=\"descriptions.vtt\" srclang=\"en\" label=\"Descriptions\">\n</video>\n\n<!-- Audio with transcript -->\n<audio controls>\n  <source src=\"podcast.mp3\" type=\"audio/mp3\">\n</audio>\n<details>\n  <summary>Transcript</summary>\n  <p>Full transcript text...</p>\n</details>\n```\n\n---\n\n## Operable\n\n### Keyboard accessible (2.1)\n\n**All functionality must be keyboard accessible:**\n```javascript\n// ❌ Only handles click\nelement.addEventListener('click', handleAction);\n\n// ✅ Handles both click and keyboard\nelement.addEventListener('click', handleAction);\nelement.addEventListener('keydown', (e) => {\n  if (e.key === 'Enter' || e.key === ' ') {\n    e.preventDefault();\n    handleAction();\n  }\n});\n```\n\n**No keyboard traps.** Users must be able to Tab into and out of every component. Use the [modal focus trap pattern](references/A11Y-PATTERNS.md#modal-focus-trap) for dialogs—the native `<dialog>` element handles this automatically.\n\n### Focus visible (2.4.7)\n\n```css\n/* ❌ Never remove focus outlines */\n*:focus { outline: none; }\n\n/* ✅ Use :focus-visible for keyboard-only focus */\n:focus {\n  outline: none;\n}\n\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n\n/* ✅ Or custom focus styles */\nbutton:focus-visible {\n  box-shadow: 0 0 0 3px rgba(0, 95, 204, 0.5);\n}\n```\n\n### Focus not obscured (2.4.11) — new in 2.2\n\nWhen an element receives keyboard focus, it must not be entirely hidden by other author-created content such as sticky headers, footers, or overlapping panels. At Level AAA (2.4.12), no part of the focused element may be hidden.\n\n```css\n/* ✅ Account for sticky headers when scrolling to focused elements */\n:target {\n  scroll-margin-top: 80px;\n}\n\n/* ✅ Ensure focused items clear fixed/sticky bars */\n:focus {\n  scroll-margin-top: 80px;\n  scroll-margin-bottom: 60px;\n}\n```\n\n### Skip links (2.4.1)\n\nProvide a skip link so keyboard users can bypass repetitive navigation. See the [skip link pattern](references/A11Y-PATTERNS.md#skip-link) for full markup and styles.\n\n### Target size (2.5.8) — new in 2.2\n\nInteractive targets must be at least **24 × 24 CSS pixels** (AA). Exceptions: inline text links, elements where the browser controls the size, and targets where a 24px circle centered on the bounding box does not overlap another target.\n\n```css\n/* ✅ Minimum target size */\nbutton,\n[role=\"button\"],\ninput[type=\"checkbox\"] + label,\ninput[type=\"radio\"] + label {\n  min-width: 24px;\n  min-height: 24px;\n}\n\n/* ✅ Comfortable target size (recommended 44×44) */\n.touch-target {\n  min-width: 44px;\n  min-height: 44px;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n}\n```\n\n### Dragging movements (2.5.7) — new in 2.2\n\nAny action that requires dragging must have a single-pointer alternative (e.g., buttons, inputs). See the [dragging movements pattern](references/A11Y-PATTERNS.md#dragging-movements) for a sortable-list example.\n\n### Timing (2.2)\n\n```javascript\n// Allow users to extend time limits\nfunction showSessionWarning() {\n  const modal = createModal({\n    title: 'Session Expiring',\n    content: 'Your session will expire in 2 minutes.',\n    actions: [\n      { label: 'Extend session', action: extendSession },\n      { label: 'Log out', action: logout }\n    ],\n    timeout: 120000\n  });\n}\n```\n\n### Motion (2.3)\n\n```css\n/* Respect reduced motion preference */\n@media (prefers-reduced-motion: reduce) {\n  *,\n  *::before,\n  *::after {\n    animation-duration: 0.01ms !important;\n    animation-iteration-count: 1 !important;\n    transition-duration: 0.01ms !important;\n    scroll-behavior: auto !important;\n  }\n}\n```\n\n---\n\n## Understandable\n\n### Page language (3.1.1)\n\n```html\n<!-- ❌ No language specified -->\n<html>\n\n<!-- ✅ Language specified -->\n<html lang=\"en\">\n\n<!-- ✅ Language changes within page -->\n<p>The French word for hello is <span lang=\"fr\">bonjour</span>.</p>\n```\n\n### Consistent navigation (3.2.3)\n\n```html\n<!-- Navigation should be consistent across pages -->\n<nav aria-label=\"Main\">\n  <ul>\n    <li><a href=\"/\" aria-current=\"page\">Home</a></li>\n    <li><a href=\"/products\">Products</a></li>\n    <li><a href=\"/about\">About</a></li>\n  </ul>\n</nav>\n```\n\n### Consistent help (3.2.6) — new in 2.2\n\nIf a help mechanism (contact info, chat widget, FAQ link, self-help option) is repeated across multiple pages, it must appear in the **same relative order** each time. Users who rely on consistent placement shouldn't have to hunt for help on every page.\n\n### Form labels (3.3.2)\n\nEvery input needs a programmatically associated label. See the [form labels pattern](references/A11Y-PATTERNS.md#form-labels) for explicit, implicit, and instructional examples.\n\n### Error handling (3.3.1, 3.3.3)\n\nAnnounce errors to screen readers with `role=\"alert\"` or `aria-live`, set `aria-invalid=\"true\"` on invalid fields, and focus the first error on submit. See the [error handling pattern](references/A11Y-PATTERNS.md#error-handling) for full markup and JS.\n\n### Redundant entry (3.3.7) — new in 2.2\n\nDon't force users to re-enter information they already provided in the same session. Auto-populate from earlier steps, or let users select from previously entered values. Exceptions: security re-confirmation and content that has expired.\n\n```html\n<!-- ✅ Auto-fill shipping address from billing -->\n<fieldset>\n  <legend>Shipping address</legend>\n  <label>\n    <input type=\"checkbox\" id=\"same-as-billing\" checked>\n    Same as billing address\n  </label>\n  <!-- Fields auto-populated when checked -->\n</fieldset>\n```\n\n### Accessible authentication (3.3.8) — new in 2.2\n\nLogin flows must not rely on cognitive function tests (e.g., remembering a password, solving a puzzle) unless at least one of:\n- A copy-paste or autofill mechanism is available\n- An alternative method exists (e.g., passkey, SSO, email link)\n- The test uses object recognition or personal content (AA only; AAA removes this exception)\n\n```html\n<!-- ✅ Allow paste in password fields -->\n<input type=\"password\" id=\"password\" autocomplete=\"current-password\">\n\n<!-- ✅ Offer passwordless alternatives -->\n<button type=\"button\">Sign in with passkey</button>\n<button type=\"button\">Email me a login link</button>\n```\n\n---\n\n## Robust\n\n### ARIA usage (4.1.2)\n\n**Prefer native elements:**\n```html\n<!-- ❌ ARIA role on div -->\n<div role=\"button\" tabindex=\"0\">Click me</div>\n\n<!-- ✅ Native button -->\n<button>Click me</button>\n\n<!-- ❌ ARIA checkbox -->\n<div role=\"checkbox\" aria-checked=\"false\">Option</div>\n\n<!-- ✅ Native checkbox -->\n<label><input type=\"checkbox\"> Option</label>\n```\n\n**When ARIA is needed,** use the correct roles and states. See the [ARIA tabs pattern](references/A11Y-PATTERNS.md#aria-tabs) for a complete tablist example.\n\n### Live regions (4.1.3)\n\nUse `aria-live` regions to announce dynamic content changes without moving focus. See the [live regions pattern](references/A11Y-PATTERNS.md#live-regions-and-notifications) for markup and a `showNotification()` helper.\n\n---\n\n## Testing checklist\n\n### Automated testing\n```bash\n# Lighthouse accessibility audit\nnpx lighthouse https://example.com --only-categories=accessibility\n\n# axe-core\nnpm install @axe-core/cli -g\naxe https://example.com\n```\n\n### Manual testing\n\n- [ ] **Keyboard navigation:** Tab through entire page, use Enter/Space to activate\n- [ ] **Screen reader:** Test with VoiceOver (Mac), NVDA (Windows), or TalkBack (Android)\n- [ ] **Zoom:** Content usable at 200% zoom\n- [ ] **High contrast:** Test with Windows High Contrast Mode\n- [ ] **Reduced motion:** Test with `prefers-reduced-motion: reduce`\n- [ ] **Focus order:** Logical and follows visual order\n- [ ] **Target size:** Interactive elements meet 24×24px minimum\n\nSee the [screen reader commands reference](references/A11Y-PATTERNS.md#screen-reader-commands) for VoiceOver and NVDA shortcuts.\n\n---\n\n## Common issues by impact\n\n### Critical (fix immediately)\n1. Missing form labels\n2. Missing image alt text\n3. Insufficient color contrast\n4. Keyboard traps\n5. No focus indicators\n\n### Serious (fix before launch)\n1. Missing page language\n2. Missing heading structure\n3. Non-descriptive link text\n4. Auto-playing media\n5. Missing skip links\n\n### Moderate (fix soon)\n1. Missing ARIA labels on icons\n2. Inconsistent navigation\n3. Missing error identification\n4. Timing without controls\n5. Missing landmark regions\n\n## References\n\n- [WCAG 2.2 Quick Reference](https://www.w3.org/WAI/WCAG22/quickref/)\n- [WAI-ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/)\n- [Deque axe Rules](https://dequeuniversity.com/rules/axe/)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n- [WCAG criteria reference](references/WCAG.md)\n- [Accessibility code patterns](references/A11Y-PATTERNS.md)\n\n"
    },
    {
      "role": "user",
      "content": "```common/menu.js\nexport function initContextMenu(targetElement, menuElement) {\n  let currentRow = null;\n\n  function clearMenu() {\n    while (menuElement.firstChild) {\n      menuElement.removeChild(menuElement.firstChild);\n    }\n  }\n\n  function createMenuItem(label, className, onClick) {\n    const item = document.createElement('div');\n    item.textContent = label;\n    item.className = className;\n    item.addEventListener('click', (event) => {\n      event.stopPropagation();\n      onClick();\n    });\n    return item;\n  }\n\n  function insertRow(referenceRow, position) {\n    if (!referenceRow || !referenceRow.parentNode) return;\n    const tbody = referenceRow.parentNode;\n    const newRow = referenceRow.cloneNode(true);\n    const cells = newRow.querySelectorAll('td');\n    cells.forEach((cell) => {\n      cell.textContent = '';\n    });\n    if (position === 'above') {\n      tbody.insertBefore(newRow, referenceRow);\n    } else if (position === 'below') {\n      if (referenceRow.nextSibling) {\n        tbody.insertBefore(newRow, referenceRow.nextSibling);\n      } else {\n        tbody.appendChild(newRow);\n      }\n    }\n  }\n\n  function deleteRow(row) {\n    if (!row || !row.parentNode) return;\n    const tbody = row.parentNode;\n    tbody.removeChild(row);\n  }\n\n  function buildMenu() {\n    clearMenu();\n    if (!currentRow) return;\n\n    const insertAboveItem = createMenuItem(\n      'Insert Row Above',\n      'menu-item-insert-row-above',\n      () => {\n        insertRow(currentRow, 'above');\n        hideMenu();\n      }\n    );\n\n    const insertBelowItem = createMenuItem(\n      'Insert Row Below',\n      'menu-item-insert-row-below',\n      () => {\n        insertRow(currentRow, 'below');\n        hideMenu();\n      }\n    );\n\n    const deleteRowItem = createMenuItem(\n      'Delete Row',\n      'menu-item-delete-row',\n      () => {\n        deleteRow(currentRow);\n        hideMenu();\n      }\n    );\n\n    menuElement.appendChild(insertAboveItem);\n    menuElement.appendChild(insertBelowItem);\n    menuElement.appendChild(deleteRowItem);\n  }\n\n  function showMenu(event) {\n    event.preventDefault();\n\n    const target = event.target;\n    if (!(target instanceof HTMLElement)) {\n      return;\n    }\n\n    const cell = target.closest('td');\n    const row = cell ? cell.parentElement : null;\n    const tbody = row ? row.parentElement : null;\n\n    if (!cell || !row || !tbody || tbody.tagName.toLowerCase() !== 'tbody') {\n      hideMenu();\n      return;\n    }\n\n    currentRow = row;\n    buildMenu();\n\n    const { clientX, clientY } = event;\n    menuElement.style.left = `${clientX}px`;\n    menuElement.style.top = `${clientY}px`;\n    menuElement.style.display = 'block';\n  }\n\n  function hideMenu() {\n    if (menuElement.style.display !== 'none') {\n      menuElement.style.display = 'none';\n      clearMenu();\n      currentRow = null;\n    }\n  }\n\n  targetElement.addEventListener('contextmenu', showMenu);\n\n  document.addEventListener('click', (event) => {\n    if (!menuElement.contains(event.target)) {\n      hideMenu();\n    } else {\n      hideMenu();\n    }\n  });\n\n  window.addEventListener('resize', hideMenu);\n  window.addEventListener('scroll', hideMenu);\n}\n``````index.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nbody {\n  margin: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n}\n\n.table {\n  border-collapse: collapse;\n  width: 100%;\n}\n\n.table th,\n.table td {\n  box-sizing: border-box;\n  border: 1px solid #000;\n  padding: 8px;\n  text-align: left;\n}\n\n.menu {\n  position: absolute;\n  min-width: 100px;\n  min-height: 100px;\n  background-color: #fff;\n  border: 1px solid #000;\n  box-shadow: 0 2px 6px rgba(0, 0, 0, 0.2);\n  display: none;\n  z-index: 1000;\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Table Page</title>\n  <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n  <table class=\"table\">\n    <thead>\n      <tr>\n        <th>cell 1 1</th>\n        <th>cell 1 2</th>\n        <th>cell 1 3</th>\n      </tr>\n    </thead>\n    <tbody>\n      <tr>\n        <td>cell 2 1</td>\n        <td>cell 2 2</td>\n        <td>cell 2 3</td>\n      </tr>\n      <tr>\n        <td>cell 3 1</td>\n        <td>cell 3 2</td>\n        <td>cell 3 3</td>\n      </tr>\n    </tbody>\n  </table>\n  <div class=\"menu\" id=\"context-menu\"></div>\n  <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n``````index.js\nimport { initContextMenu } from './common/menu.js';\n\nconsole.log('index.js ES module loaded');\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const table = document.querySelector('.table');\n  const menu = document.getElementById('context-menu');\n  if (table && menu) {\n    initContextMenu(table, menu);\n  }\n});\n```When right clicking th cell in thead row, add menu item 'Insert Col Left' (class menu-item-insert-col-left), 'Insert Col Right' (class menu-item-insert-col-right), 'Delete Col' (class menu-item-delete-col). Insert th cell in thead row and td cell in tbody row. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```common/menu.js
export function initContextMenu(targetElement, menuElement) {
  let currentRow = null;
  let currentCell = null;
  let isHeaderCell = false;

  function clearMenu() {
    while (menuElement.firstChild) {
      menuElement.removeChild(menuElement.firstChild);
    }
  }

  function createMenuItem(label, className, onClick) {
    const item = document.createElement('div');
    item.textContent = label;
    item.className = className;
    item.addEventListener('click', (event) => {
      event.stopPropagation();
      onClick();
    });
    return item;
  }

  function insertRow(referenceRow, position) {
    if (!referenceRow || !referenceRow.parentNode) return;
    const tbody = referenceRow.parentNode;
    const newRow = referenceRow.cloneNode(true);
    const cells = newRow.querySelectorAll('td');
    cells.forEach((cell) => {
      cell.textContent = '';
    });
    if (position === 'above') {
      tbody.insertBefore(newRow, referenceRow);
    } else if (position === 'below') {
      if (referenceRow.nextSibling) {
        tbody.insertBefore(newRow, referenceRow.nextSibling);
      } else {
        tbody.appendChild(newRow);
      }
    }
  }

  function deleteRow(row) {
    if (!row || !row.parentNode) return;
    const tbody = row.parentNode;
    tbody.removeChild(row);
  }

  function insertColumn(referenceCell, position) {
    if (!referenceCell) return;

    const headerRow = referenceCell.parentElement;
    if (!headerRow || headerRow.parentElement.tagName.toLowerCase() !== 'thead') return;

    const thead = headerRow.parentElement;
    const table = thead.parentElement;
    if (!table || table.tagName.toLowerCase() !== 'table') return;

    const headerCells = Array.from(headerRow.children);
    const referenceIndex = headerCells.indexOf(referenceCell);
    if (referenceIndex === -1) return;

    let insertIndex = referenceIndex;
    if (position === 'right') {
      insertIndex = referenceIndex + 1;
    }

    const newHeaderCell = document.createElement('th');
    newHeaderCell.textContent = '';
    if (insertIndex >= headerCells.length) {
      headerRow.appendChild(newHeaderCell);
    } else {
      headerRow.insertBefore(newHeaderCell, headerCells[insertIndex]);
    }

    const tbodies = table.querySelectorAll('tbody');
    tbodies.forEach((tbody) => {
      const bodyRows = Array.from(tbody.rows);
      bodyRows.forEach((row) => {
        const cells = Array.from(row.children);
        const newCell = document.createElement('td');
        newCell.textContent = '';
        if (insertIndex >= cells.length) {
          row.appendChild(newCell);
        } else {
          row.insertBefore(newCell, cells[insertIndex]);
        }
      });
    });
  }

  function deleteColumn(referenceCell) {
    if (!referenceCell) return;

    const headerRow = referenceCell.parentElement;
    if (!headerRow || headerRow.parentElement.tagName.toLowerCase() !== 'thead') return;

    const thead = headerRow.parentElement;
    const table = thead.parentElement;
    if (!table || table.tagName.toLowerCase() !== 'table') return;

    const headerCells = Array.from(headerRow.children);
    const referenceIndex = headerCells.indexOf(referenceCell);
    if (referenceIndex === -1) return;

    if (headerCells[referenceIndex]) {
      headerRow.removeChild(headerCells[referenceIndex]);
    }

    const tbodies = table.querySelectorAll('tbody');
    tbodies.forEach((tbody) => {
      const bodyRows = Array.from(tbody.rows);
      bodyRows.forEach((row) => {
        const cells = Array.from(row.children);
        if (cells[referenceIndex]) {
          row.removeChild(cells[referenceIndex]);
        }
      });
    });
  }

  function buildMenu() {
    clearMenu();
    if (!currentCell) return;

    if (isHeaderCell) {
      const insertColLeftItem = createMenuItem(
        'Insert Col Left',
        'menu-item-insert-col-left',
        () => {
          insertColumn(currentCell, 'left');
          hideMenu();
        }
      );

      const insertColRightItem = createMenuItem(
        'Insert Col Right',
        'menu-item-insert-col-right',
        () => {
          insertColumn(currentCell, 'right');
          hideMenu();
        }
      );

      const deleteColItem = createMenuItem(
        'Delete Col',
        'menu-item-delete-col',
        () => {
          deleteColumn(currentCell);
          hideMenu();
        }
      );

      menuElement.appendChild(insertColLeftItem);
      menuElement.appendChild(insertColRightItem);
      menuElement.appendChild(deleteColItem);
    } else if (currentRow) {
      const insertAboveItem = createMenuItem(
        'Insert Row Above',
        'menu-item-insert-row-above',
        () => {
          insertRow(currentRow, 'above');
          hideMenu();
        }
      );

      const insertBelowItem = createMenuItem(
        'Insert Row Below',
        'menu-item-insert-row-below',
        () => {
          insertRow(currentRow, 'below');
          hideMenu();
        }
      );

      const deleteRowItem = createMenuItem(
        'Delete Row',
        'menu-item-delete-row',
        () => {
          deleteRow(currentRow);
          hideMenu();
        }
      );

      menuElement.appendChild(insertAboveItem);
      menuElement.appendChild(insertBelowItem);
      menuElement.appendChild(deleteRowItem);
    }
  }

  function showMenu(event) {
    event.preventDefault();

    const target = event.target;
    if (!(target instanceof HTMLElement)) {
      return;
    }

    const headerCell = target.closest('th');
    const dataCell = target.closest('td');

    if (!headerCell && !dataCell) {
      hideMenu();
      return;
    }

    if (headerCell) {
      const row = headerCell.parentElement;
      const section = row ? row.parentElement : null;
      if (!row || !section || section.tagName.toLowerCase() !== 'thead') {
        hideMenu();
        return;
      }
      currentCell = headerCell;
      currentRow = null;
      isHeaderCell = true;
    } else if (dataCell) {
      const row = dataCell.parentElement;
      const tbody = row ? row.parentElement : null;

      if (!dataCell || !row || !tbody || tbody.tagName.toLowerCase() !== 'tbody') {
        hideMenu();
        return;
      }

      currentRow = row;
      currentCell = dataCell;
      isHeaderCell = false;
    }

    buildMenu();

    const { clientX, clientY } = event;
    menuElement.style.left = `${clientX}px`;
    menuElement.style.top = `${clientY}px`;
    menuElement.style.display = 'block';
  }

  function hideMenu() {
    if (menuElement.style.display !== 'none') {
      menuElement.style.display = 'none';
      clearMenu();
      currentRow = null;
      currentCell = null;
      isHeaderCell = false;
    }
  }

  targetElement.addEventListener('contextmenu', showMenu);

  document.addEventListener('click', (event) => {
    if (!menuElement.contains(event.target)) {
      hideMenu();
    } else {
      hideMenu();
    }
  });

  window.addEventListener('resize', hideMenu);
  window.addEventListener('scroll', hideMenu);
}
```
# task-4 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: accessibility\ndescription: Audit and improve web accessibility following WCAG 2.2 guidelines. Use when asked to \"improve accessibility\", \"a11y audit\", \"WCAG compliance\", \"screen reader support\", \"keyboard navigation\", or \"make accessible\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.1\"\n---\n\n# Accessibility (a11y)\n\nComprehensive accessibility guidelines based on WCAG 2.2 and Lighthouse accessibility audits. Goal: make content usable by everyone, including people with disabilities.\n\n## WCAG Principles: POUR\n\n| Principle | Description |\n|-----------|-------------|\n| **P**erceivable | Content can be perceived through different senses |\n| **O**perable | Interface can be operated by all users |\n| **U**nderstandable | Content and interface are understandable |\n| **R**obust | Content works with assistive technologies |\n\n## Conformance levels\n\n| Level | Requirement | Target |\n|-------|-------------|--------|\n| **A** | Minimum accessibility | Must pass |\n| **AA** | Standard compliance | Should pass (legal requirement in many jurisdictions) |\n| **AAA** | Enhanced accessibility | Nice to have |\n\n---\n\n## Perceivable\n\n### Text alternatives (1.1)\n\n**Images require alt text:**\n```html\n<!-- ❌ Missing alt -->\n<img src=\"chart.png\">\n\n<!-- ✅ Descriptive alt -->\n<img src=\"chart.png\" alt=\"Bar chart showing 40% increase in Q3 sales\">\n\n<!-- ✅ Decorative image (empty alt) -->\n<img src=\"decorative-border.png\" alt=\"\" role=\"presentation\">\n\n<!-- ✅ Complex image with longer description -->\n<figure>\n  <img src=\"infographic.png\" alt=\"2024 market trends infographic\" \n       aria-describedby=\"infographic-desc\">\n  <figcaption id=\"infographic-desc\">\n    <!-- Detailed description -->\n  </figcaption>\n</figure>\n```\n\n**Icon buttons need accessible names:**\n```html\n<!-- ❌ No accessible name -->\n<button><svg><!-- menu icon --></svg></button>\n\n<!-- ✅ Using aria-label -->\n<button aria-label=\"Open menu\">\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n</button>\n\n<!-- ✅ Using visually hidden text -->\n<button>\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n  <span class=\"visually-hidden\">Open menu</span>\n</button>\n```\n\n**Visually hidden class:**\n```css\n.visually-hidden {\n  position: absolute;\n  width: 1px;\n  height: 1px;\n  padding: 0;\n  margin: -1px;\n  overflow: hidden;\n  clip: rect(0, 0, 0, 0);\n  white-space: nowrap;\n  border: 0;\n}\n```\n\n### Color contrast (1.4.3, 1.4.6)\n\n| Text Size | AA minimum | AAA enhanced |\n|-----------|------------|--------------|\n| Normal text (< 18px / < 14px bold) | 4.5:1 | 7:1 |\n| Large text (≥ 18px / ≥ 14px bold) | 3:1 | 4.5:1 |\n| UI components & graphics | 3:1 | 3:1 |\n\n```css\n/* ❌ Low contrast (2.5:1) */\n.low-contrast {\n  color: #999;\n  background: #fff;\n}\n\n/* ✅ Sufficient contrast (7:1) */\n.high-contrast {\n  color: #333;\n  background: #fff;\n}\n\n/* ✅ Focus states need contrast too */\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n```\n\n**Don't rely on color alone:**\n```html\n<!-- ❌ Only color indicates error -->\n<input class=\"error-border\">\n<style>.error-border { border-color: red; }</style>\n\n<!-- ✅ Color + icon + text -->\n<div class=\"field-error\">\n  <input aria-invalid=\"true\" aria-describedby=\"email-error\">\n  <span id=\"email-error\" class=\"error-message\">\n    <svg aria-hidden=\"true\"><!-- error icon --></svg>\n    Please enter a valid email address\n  </span>\n</div>\n```\n\n### Media alternatives (1.2)\n\n```html\n<!-- Video with captions -->\n<video controls>\n  <source src=\"video.mp4\" type=\"video/mp4\">\n  <track kind=\"captions\" src=\"captions.vtt\" srclang=\"en\" label=\"English\" default>\n  <track kind=\"descriptions\" src=\"descriptions.vtt\" srclang=\"en\" label=\"Descriptions\">\n</video>\n\n<!-- Audio with transcript -->\n<audio controls>\n  <source src=\"podcast.mp3\" type=\"audio/mp3\">\n</audio>\n<details>\n  <summary>Transcript</summary>\n  <p>Full transcript text...</p>\n</details>\n```\n\n---\n\n## Operable\n\n### Keyboard accessible (2.1)\n\n**All functionality must be keyboard accessible:**\n```javascript\n// ❌ Only handles click\nelement.addEventListener('click', handleAction);\n\n// ✅ Handles both click and keyboard\nelement.addEventListener('click', handleAction);\nelement.addEventListener('keydown', (e) => {\n  if (e.key === 'Enter' || e.key === ' ') {\n    e.preventDefault();\n    handleAction();\n  }\n});\n```\n\n**No keyboard traps.** Users must be able to Tab into and out of every component. Use the [modal focus trap pattern](references/A11Y-PATTERNS.md#modal-focus-trap) for dialogs—the native `<dialog>` element handles this automatically.\n\n### Focus visible (2.4.7)\n\n```css\n/* ❌ Never remove focus outlines */\n*:focus { outline: none; }\n\n/* ✅ Use :focus-visible for keyboard-only focus */\n:focus {\n  outline: none;\n}\n\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n\n/* ✅ Or custom focus styles */\nbutton:focus-visible {\n  box-shadow: 0 0 0 3px rgba(0, 95, 204, 0.5);\n}\n```\n\n### Focus not obscured (2.4.11) — new in 2.2\n\nWhen an element receives keyboard focus, it must not be entirely hidden by other author-created content such as sticky headers, footers, or overlapping panels. At Level AAA (2.4.12), no part of the focused element may be hidden.\n\n```css\n/* ✅ Account for sticky headers when scrolling to focused elements */\n:target {\n  scroll-margin-top: 80px;\n}\n\n/* ✅ Ensure focused items clear fixed/sticky bars */\n:focus {\n  scroll-margin-top: 80px;\n  scroll-margin-bottom: 60px;\n}\n```\n\n### Skip links (2.4.1)\n\nProvide a skip link so keyboard users can bypass repetitive navigation. See the [skip link pattern](references/A11Y-PATTERNS.md#skip-link) for full markup and styles.\n\n### Target size (2.5.8) — new in 2.2\n\nInteractive targets must be at least **24 × 24 CSS pixels** (AA). Exceptions: inline text links, elements where the browser controls the size, and targets where a 24px circle centered on the bounding box does not overlap another target.\n\n```css\n/* ✅ Minimum target size */\nbutton,\n[role=\"button\"],\ninput[type=\"checkbox\"] + label,\ninput[type=\"radio\"] + label {\n  min-width: 24px;\n  min-height: 24px;\n}\n\n/* ✅ Comfortable target size (recommended 44×44) */\n.touch-target {\n  min-width: 44px;\n  min-height: 44px;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n}\n```\n\n### Dragging movements (2.5.7) — new in 2.2\n\nAny action that requires dragging must have a single-pointer alternative (e.g., buttons, inputs). See the [dragging movements pattern](references/A11Y-PATTERNS.md#dragging-movements) for a sortable-list example.\n\n### Timing (2.2)\n\n```javascript\n// Allow users to extend time limits\nfunction showSessionWarning() {\n  const modal = createModal({\n    title: 'Session Expiring',\n    content: 'Your session will expire in 2 minutes.',\n    actions: [\n      { label: 'Extend session', action: extendSession },\n      { label: 'Log out', action: logout }\n    ],\n    timeout: 120000\n  });\n}\n```\n\n### Motion (2.3)\n\n```css\n/* Respect reduced motion preference */\n@media (prefers-reduced-motion: reduce) {\n  *,\n  *::before,\n  *::after {\n    animation-duration: 0.01ms !important;\n    animation-iteration-count: 1 !important;\n    transition-duration: 0.01ms !important;\n    scroll-behavior: auto !important;\n  }\n}\n```\n\n---\n\n## Understandable\n\n### Page language (3.1.1)\n\n```html\n<!-- ❌ No language specified -->\n<html>\n\n<!-- ✅ Language specified -->\n<html lang=\"en\">\n\n<!-- ✅ Language changes within page -->\n<p>The French word for hello is <span lang=\"fr\">bonjour</span>.</p>\n```\n\n### Consistent navigation (3.2.3)\n\n```html\n<!-- Navigation should be consistent across pages -->\n<nav aria-label=\"Main\">\n  <ul>\n    <li><a href=\"/\" aria-current=\"page\">Home</a></li>\n    <li><a href=\"/products\">Products</a></li>\n    <li><a href=\"/about\">About</a></li>\n  </ul>\n</nav>\n```\n\n### Consistent help (3.2.6) — new in 2.2\n\nIf a help mechanism (contact info, chat widget, FAQ link, self-help option) is repeated across multiple pages, it must appear in the **same relative order** each time. Users who rely on consistent placement shouldn't have to hunt for help on every page.\n\n### Form labels (3.3.2)\n\nEvery input needs a programmatically associated label. See the [form labels pattern](references/A11Y-PATTERNS.md#form-labels) for explicit, implicit, and instructional examples.\n\n### Error handling (3.3.1, 3.3.3)\n\nAnnounce errors to screen readers with `role=\"alert\"` or `aria-live`, set `aria-invalid=\"true\"` on invalid fields, and focus the first error on submit. See the [error handling pattern](references/A11Y-PATTERNS.md#error-handling) for full markup and JS.\n\n### Redundant entry (3.3.7) — new in 2.2\n\nDon't force users to re-enter information they already provided in the same session. Auto-populate from earlier steps, or let users select from previously entered values. Exceptions: security re-confirmation and content that has expired.\n\n```html\n<!-- ✅ Auto-fill shipping address from billing -->\n<fieldset>\n  <legend>Shipping address</legend>\n  <label>\n    <input type=\"checkbox\" id=\"same-as-billing\" checked>\n    Same as billing address\n  </label>\n  <!-- Fields auto-populated when checked -->\n</fieldset>\n```\n\n### Accessible authentication (3.3.8) — new in 2.2\n\nLogin flows must not rely on cognitive function tests (e.g., remembering a password, solving a puzzle) unless at least one of:\n- A copy-paste or autofill mechanism is available\n- An alternative method exists (e.g., passkey, SSO, email link)\n- The test uses object recognition or personal content (AA only; AAA removes this exception)\n\n```html\n<!-- ✅ Allow paste in password fields -->\n<input type=\"password\" id=\"password\" autocomplete=\"current-password\">\n\n<!-- ✅ Offer passwordless alternatives -->\n<button type=\"button\">Sign in with passkey</button>\n<button type=\"button\">Email me a login link</button>\n```\n\n---\n\n## Robust\n\n### ARIA usage (4.1.2)\n\n**Prefer native elements:**\n```html\n<!-- ❌ ARIA role on div -->\n<div role=\"button\" tabindex=\"0\">Click me</div>\n\n<!-- ✅ Native button -->\n<button>Click me</button>\n\n<!-- ❌ ARIA checkbox -->\n<div role=\"checkbox\" aria-checked=\"false\">Option</div>\n\n<!-- ✅ Native checkbox -->\n<label><input type=\"checkbox\"> Option</label>\n```\n\n**When ARIA is needed,** use the correct roles and states. See the [ARIA tabs pattern](references/A11Y-PATTERNS.md#aria-tabs) for a complete tablist example.\n\n### Live regions (4.1.3)\n\nUse `aria-live` regions to announce dynamic content changes without moving focus. See the [live regions pattern](references/A11Y-PATTERNS.md#live-regions-and-notifications) for markup and a `showNotification()` helper.\n\n---\n\n## Testing checklist\n\n### Automated testing\n```bash\n# Lighthouse accessibility audit\nnpx lighthouse https://example.com --only-categories=accessibility\n\n# axe-core\nnpm install @axe-core/cli -g\naxe https://example.com\n```\n\n### Manual testing\n\n- [ ] **Keyboard navigation:** Tab through entire page, use Enter/Space to activate\n- [ ] **Screen reader:** Test with VoiceOver (Mac), NVDA (Windows), or TalkBack (Android)\n- [ ] **Zoom:** Content usable at 200% zoom\n- [ ] **High contrast:** Test with Windows High Contrast Mode\n- [ ] **Reduced motion:** Test with `prefers-reduced-motion: reduce`\n- [ ] **Focus order:** Logical and follows visual order\n- [ ] **Target size:** Interactive elements meet 24×24px minimum\n\nSee the [screen reader commands reference](references/A11Y-PATTERNS.md#screen-reader-commands) for VoiceOver and NVDA shortcuts.\n\n---\n\n## Common issues by impact\n\n### Critical (fix immediately)\n1. Missing form labels\n2. Missing image alt text\n3. Insufficient color contrast\n4. Keyboard traps\n5. No focus indicators\n\n### Serious (fix before launch)\n1. Missing page language\n2. Missing heading structure\n3. Non-descriptive link text\n4. Auto-playing media\n5. Missing skip links\n\n### Moderate (fix soon)\n1. Missing ARIA labels on icons\n2. Inconsistent navigation\n3. Missing error identification\n4. Timing without controls\n5. Missing landmark regions\n\n## References\n\n- [WCAG 2.2 Quick Reference](https://www.w3.org/WAI/WCAG22/quickref/)\n- [WAI-ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/)\n- [Deque axe Rules](https://dequeuniversity.com/rules/axe/)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n- [WCAG criteria reference](references/WCAG.md)\n- [Accessibility code patterns](references/A11Y-PATTERNS.md)\n\n"
    },
    {
      "role": "user",
      "content": "```common/menu.js\nexport function initContextMenu(targetElement, menuElement) {\n  let currentRow = null;\n  let currentCell = null;\n  let isHeaderCell = false;\n\n  function clearMenu() {\n    while (menuElement.firstChild) {\n      menuElement.removeChild(menuElement.firstChild);\n    }\n  }\n\n  function createMenuItem(label, className, onClick) {\n    const item = document.createElement('div');\n    item.textContent = label;\n    item.className = className;\n    item.addEventListener('click', (event) => {\n      event.stopPropagation();\n      onClick();\n    });\n    return item;\n  }\n\n  function insertRow(referenceRow, position) {\n    if (!referenceRow || !referenceRow.parentNode) return;\n    const tbody = referenceRow.parentNode;\n    const newRow = referenceRow.cloneNode(true);\n    const cells = newRow.querySelectorAll('td');\n    cells.forEach((cell) => {\n      cell.textContent = '';\n    });\n    if (position === 'above') {\n      tbody.insertBefore(newRow, referenceRow);\n    } else if (position === 'below') {\n      if (referenceRow.nextSibling) {\n        tbody.insertBefore(newRow, referenceRow.nextSibling);\n      } else {\n        tbody.appendChild(newRow);\n      }\n    }\n  }\n\n  function deleteRow(row) {\n    if (!row || !row.parentNode) return;\n    const tbody = row.parentNode;\n    tbody.removeChild(row);\n  }\n\n  function insertColumn(referenceCell, position) {\n    if (!referenceCell) return;\n\n    const headerRow = referenceCell.parentElement;\n    if (!headerRow || headerRow.parentElement.tagName.toLowerCase() !== 'thead') return;\n\n    const thead = headerRow.parentElement;\n    const table = thead.parentElement;\n    if (!table || table.tagName.toLowerCase() !== 'table') return;\n\n    const headerCells = Array.from(headerRow.children);\n    const referenceIndex = headerCells.indexOf(referenceCell);\n    if (referenceIndex === -1) return;\n\n    let insertIndex = referenceIndex;\n    if (position === 'right') {\n      insertIndex = referenceIndex + 1;\n    }\n\n    const newHeaderCell = document.createElement('th');\n    newHeaderCell.textContent = '';\n    if (insertIndex >= headerCells.length) {\n      headerRow.appendChild(newHeaderCell);\n    } else {\n      headerRow.insertBefore(newHeaderCell, headerCells[insertIndex]);\n    }\n\n    const tbodies = table.querySelectorAll('tbody');\n    tbodies.forEach((tbody) => {\n      const bodyRows = Array.from(tbody.rows);\n      bodyRows.forEach((row) => {\n        const cells = Array.from(row.children);\n        const newCell = document.createElement('td');\n        newCell.textContent = '';\n        if (insertIndex >= cells.length) {\n          row.appendChild(newCell);\n        } else {\n          row.insertBefore(newCell, cells[insertIndex]);\n        }\n      });\n    });\n  }\n\n  function deleteColumn(referenceCell) {\n    if (!referenceCell) return;\n\n    const headerRow = referenceCell.parentElement;\n    if (!headerRow || headerRow.parentElement.tagName.toLowerCase() !== 'thead') return;\n\n    const thead = headerRow.parentElement;\n    const table = thead.parentElement;\n    if (!table || table.tagName.toLowerCase() !== 'table') return;\n\n    const headerCells = Array.from(headerRow.children);\n    const referenceIndex = headerCells.indexOf(referenceCell);\n    if (referenceIndex === -1) return;\n\n    if (headerCells[referenceIndex]) {\n      headerRow.removeChild(headerCells[referenceIndex]);\n    }\n\n    const tbodies = table.querySelectorAll('tbody');\n    tbodies.forEach((tbody) => {\n      const bodyRows = Array.from(tbody.rows);\n      bodyRows.forEach((row) => {\n        const cells = Array.from(row.children);\n        if (cells[referenceIndex]) {\n          row.removeChild(cells[referenceIndex]);\n        }\n      });\n    });\n  }\n\n  function buildMenu() {\n    clearMenu();\n    if (!currentCell) return;\n\n    if (isHeaderCell) {\n      const insertColLeftItem = createMenuItem(\n        'Insert Col Left',\n        'menu-item-insert-col-left',\n        () => {\n          insertColumn(currentCell, 'left');\n          hideMenu();\n        }\n      );\n\n      const insertColRightItem = createMenuItem(\n        'Insert Col Right',\n        'menu-item-insert-col-right',\n        () => {\n          insertColumn(currentCell, 'right');\n          hideMenu();\n        }\n      );\n\n      const deleteColItem = createMenuItem(\n        'Delete Col',\n        'menu-item-delete-col',\n        () => {\n          deleteColumn(currentCell);\n          hideMenu();\n        }\n      );\n\n      menuElement.appendChild(insertColLeftItem);\n      menuElement.appendChild(insertColRightItem);\n      menuElement.appendChild(deleteColItem);\n    } else if (currentRow) {\n      const insertAboveItem = createMenuItem(\n        'Insert Row Above',\n        'menu-item-insert-row-above',\n        () => {\n          insertRow(currentRow, 'above');\n          hideMenu();\n        }\n      );\n\n      const insertBelowItem = createMenuItem(\n        'Insert Row Below',\n        'menu-item-insert-row-below',\n        () => {\n          insertRow(currentRow, 'below');\n          hideMenu();\n        }\n      );\n\n      const deleteRowItem = createMenuItem(\n        'Delete Row',\n        'menu-item-delete-row',\n        () => {\n          deleteRow(currentRow);\n          hideMenu();\n        }\n      );\n\n      menuElement.appendChild(insertAboveItem);\n      menuElement.appendChild(insertBelowItem);\n      menuElement.appendChild(deleteRowItem);\n    }\n  }\n\n  function showMenu(event) {\n    event.preventDefault();\n\n    const target = event.target;\n    if (!(target instanceof HTMLElement)) {\n      return;\n    }\n\n    const headerCell = target.closest('th');\n    const dataCell = target.closest('td');\n\n    if (!headerCell && !dataCell) {\n      hideMenu();\n      return;\n    }\n\n    if (headerCell) {\n      const row = headerCell.parentElement;\n      const section = row ? row.parentElement : null;\n      if (!row || !section || section.tagName.toLowerCase() !== 'thead') {\n        hideMenu();\n        return;\n      }\n      currentCell = headerCell;\n      currentRow = null;\n      isHeaderCell = true;\n    } else if (dataCell) {\n      const row = dataCell.parentElement;\n      const tbody = row ? row.parentElement : null;\n\n      if (!dataCell || !row || !tbody || tbody.tagName.toLowerCase() !== 'tbody') {\n        hideMenu();\n        return;\n      }\n\n      currentRow = row;\n      currentCell = dataCell;\n      isHeaderCell = false;\n    }\n\n    buildMenu();\n\n    const { clientX, clientY } = event;\n    menuElement.style.left = `${clientX}px`;\n    menuElement.style.top = `${clientY}px`;\n    menuElement.style.display = 'block';\n  }\n\n  function hideMenu() {\n    if (menuElement.style.display !== 'none') {\n      menuElement.style.display = 'none';\n      clearMenu();\n      currentRow = null;\n      currentCell = null;\n      isHeaderCell = false;\n    }\n  }\n\n  targetElement.addEventListener('contextmenu', showMenu);\n\n  document.addEventListener('click', (event) => {\n    if (!menuElement.contains(event.target)) {\n      hideMenu();\n    } else {\n      hideMenu();\n    }\n  });\n\n  window.addEventListener('resize', hideMenu);\n  window.addEventListener('scroll', hideMenu);\n}\n``````index.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nbody {\n  margin: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n}\n\n.table {\n  border-collapse: collapse;\n  width: 100%;\n}\n\n.table th,\n.table td {\n  box-sizing: border-box;\n  border: 1px solid #000;\n  padding: 8px;\n  text-align: left;\n}\n\n.menu {\n  position: absolute;\n  min-width: 100px;\n  min-height: 100px;\n  background-color: #fff;\n  border: 1px solid #000;\n  box-shadow: 0 2px 6px rgba(0, 0, 0, 0.2);\n  display: none;\n  z-index: 1000;\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Table Page</title>\n  <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n  <table class=\"table\">\n    <thead>\n      <tr>\n        <th>cell 1 1</th>\n        <th>cell 1 2</th>\n        <th>cell 1 3</th>\n      </tr>\n    </thead>\n    <tbody>\n      <tr>\n        <td>cell 2 1</td>\n        <td>cell 2 2</td>\n        <td>cell 2 3</td>\n      </tr>\n      <tr>\n        <td>cell 3 1</td>\n        <td>cell 3 2</td>\n        <td>cell 3 3</td>\n      </tr>\n    </tbody>\n  </table>\n  <div class=\"menu\" id=\"context-menu\"></div>\n  <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n``````index.js\nimport { initContextMenu } from './common/menu.js';\n\nconsole.log('index.js ES module loaded');\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const table = document.querySelector('.table');\n  const menu = document.getElementById('context-menu');\n  if (table && menu) {\n    initContextMenu(table, menu);\n  }\n});\n```Click to select and highlight a cell which is added class 'selected'. Save codes to 'common/table.js' imported by 'index.js'. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
common/table.js
export function initTableSelection(tableElement) {
  if (!tableElement) return;

  tableElement.addEventListener('click', (event) => {
    const target = event.target;
    if (!(target instanceof HTMLElement)) return;

    const cell = target.closest('td, th');
    if (!cell || !tableElement.contains(cell)) return;

    const previouslySelected = tableElement.querySelector('.selected');
    if (previouslySelected && previouslySelected !== cell) {
      previouslySelected.classList.remove('selected');
    }

    cell.classList.add('selected');
  });
}
```
```javascript
index.js
import { initContextMenu } from './common/menu.js';
import { initTableSelection } from './common/table.js';

console.log('index.js ES module loaded');

document.addEventListener('DOMContentLoaded', () => {
  const table = document.querySelector('.table');
  const menu = document.getElementById('context-menu');
  if (table && menu) {
    initContextMenu(table, menu);
    initTableSelection(table);
  }
});
```
# task-5 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: accessibility\ndescription: Audit and improve web accessibility following WCAG 2.2 guidelines. Use when asked to \"improve accessibility\", \"a11y audit\", \"WCAG compliance\", \"screen reader support\", \"keyboard navigation\", or \"make accessible\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.1\"\n---\n\n# Accessibility (a11y)\n\nComprehensive accessibility guidelines based on WCAG 2.2 and Lighthouse accessibility audits. Goal: make content usable by everyone, including people with disabilities.\n\n## WCAG Principles: POUR\n\n| Principle | Description |\n|-----------|-------------|\n| **P**erceivable | Content can be perceived through different senses |\n| **O**perable | Interface can be operated by all users |\n| **U**nderstandable | Content and interface are understandable |\n| **R**obust | Content works with assistive technologies |\n\n## Conformance levels\n\n| Level | Requirement | Target |\n|-------|-------------|--------|\n| **A** | Minimum accessibility | Must pass |\n| **AA** | Standard compliance | Should pass (legal requirement in many jurisdictions) |\n| **AAA** | Enhanced accessibility | Nice to have |\n\n---\n\n## Perceivable\n\n### Text alternatives (1.1)\n\n**Images require alt text:**\n```html\n<!-- ❌ Missing alt -->\n<img src=\"chart.png\">\n\n<!-- ✅ Descriptive alt -->\n<img src=\"chart.png\" alt=\"Bar chart showing 40% increase in Q3 sales\">\n\n<!-- ✅ Decorative image (empty alt) -->\n<img src=\"decorative-border.png\" alt=\"\" role=\"presentation\">\n\n<!-- ✅ Complex image with longer description -->\n<figure>\n  <img src=\"infographic.png\" alt=\"2024 market trends infographic\" \n       aria-describedby=\"infographic-desc\">\n  <figcaption id=\"infographic-desc\">\n    <!-- Detailed description -->\n  </figcaption>\n</figure>\n```\n\n**Icon buttons need accessible names:**\n```html\n<!-- ❌ No accessible name -->\n<button><svg><!-- menu icon --></svg></button>\n\n<!-- ✅ Using aria-label -->\n<button aria-label=\"Open menu\">\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n</button>\n\n<!-- ✅ Using visually hidden text -->\n<button>\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n  <span class=\"visually-hidden\">Open menu</span>\n</button>\n```\n\n**Visually hidden class:**\n```css\n.visually-hidden {\n  position: absolute;\n  width: 1px;\n  height: 1px;\n  padding: 0;\n  margin: -1px;\n  overflow: hidden;\n  clip: rect(0, 0, 0, 0);\n  white-space: nowrap;\n  border: 0;\n}\n```\n\n### Color contrast (1.4.3, 1.4.6)\n\n| Text Size | AA minimum | AAA enhanced |\n|-----------|------------|--------------|\n| Normal text (< 18px / < 14px bold) | 4.5:1 | 7:1 |\n| Large text (≥ 18px / ≥ 14px bold) | 3:1 | 4.5:1 |\n| UI components & graphics | 3:1 | 3:1 |\n\n```css\n/* ❌ Low contrast (2.5:1) */\n.low-contrast {\n  color: #999;\n  background: #fff;\n}\n\n/* ✅ Sufficient contrast (7:1) */\n.high-contrast {\n  color: #333;\n  background: #fff;\n}\n\n/* ✅ Focus states need contrast too */\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n```\n\n**Don't rely on color alone:**\n```html\n<!-- ❌ Only color indicates error -->\n<input class=\"error-border\">\n<style>.error-border { border-color: red; }</style>\n\n<!-- ✅ Color + icon + text -->\n<div class=\"field-error\">\n  <input aria-invalid=\"true\" aria-describedby=\"email-error\">\n  <span id=\"email-error\" class=\"error-message\">\n    <svg aria-hidden=\"true\"><!-- error icon --></svg>\n    Please enter a valid email address\n  </span>\n</div>\n```\n\n### Media alternatives (1.2)\n\n```html\n<!-- Video with captions -->\n<video controls>\n  <source src=\"video.mp4\" type=\"video/mp4\">\n  <track kind=\"captions\" src=\"captions.vtt\" srclang=\"en\" label=\"English\" default>\n  <track kind=\"descriptions\" src=\"descriptions.vtt\" srclang=\"en\" label=\"Descriptions\">\n</video>\n\n<!-- Audio with transcript -->\n<audio controls>\n  <source src=\"podcast.mp3\" type=\"audio/mp3\">\n</audio>\n<details>\n  <summary>Transcript</summary>\n  <p>Full transcript text...</p>\n</details>\n```\n\n---\n\n## Operable\n\n### Keyboard accessible (2.1)\n\n**All functionality must be keyboard accessible:**\n```javascript\n// ❌ Only handles click\nelement.addEventListener('click', handleAction);\n\n// ✅ Handles both click and keyboard\nelement.addEventListener('click', handleAction);\nelement.addEventListener('keydown', (e) => {\n  if (e.key === 'Enter' || e.key === ' ') {\n    e.preventDefault();\n    handleAction();\n  }\n});\n```\n\n**No keyboard traps.** Users must be able to Tab into and out of every component. Use the [modal focus trap pattern](references/A11Y-PATTERNS.md#modal-focus-trap) for dialogs—the native `<dialog>` element handles this automatically.\n\n### Focus visible (2.4.7)\n\n```css\n/* ❌ Never remove focus outlines */\n*:focus { outline: none; }\n\n/* ✅ Use :focus-visible for keyboard-only focus */\n:focus {\n  outline: none;\n}\n\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n\n/* ✅ Or custom focus styles */\nbutton:focus-visible {\n  box-shadow: 0 0 0 3px rgba(0, 95, 204, 0.5);\n}\n```\n\n### Focus not obscured (2.4.11) — new in 2.2\n\nWhen an element receives keyboard focus, it must not be entirely hidden by other author-created content such as sticky headers, footers, or overlapping panels. At Level AAA (2.4.12), no part of the focused element may be hidden.\n\n```css\n/* ✅ Account for sticky headers when scrolling to focused elements */\n:target {\n  scroll-margin-top: 80px;\n}\n\n/* ✅ Ensure focused items clear fixed/sticky bars */\n:focus {\n  scroll-margin-top: 80px;\n  scroll-margin-bottom: 60px;\n}\n```\n\n### Skip links (2.4.1)\n\nProvide a skip link so keyboard users can bypass repetitive navigation. See the [skip link pattern](references/A11Y-PATTERNS.md#skip-link) for full markup and styles.\n\n### Target size (2.5.8) — new in 2.2\n\nInteractive targets must be at least **24 × 24 CSS pixels** (AA). Exceptions: inline text links, elements where the browser controls the size, and targets where a 24px circle centered on the bounding box does not overlap another target.\n\n```css\n/* ✅ Minimum target size */\nbutton,\n[role=\"button\"],\ninput[type=\"checkbox\"] + label,\ninput[type=\"radio\"] + label {\n  min-width: 24px;\n  min-height: 24px;\n}\n\n/* ✅ Comfortable target size (recommended 44×44) */\n.touch-target {\n  min-width: 44px;\n  min-height: 44px;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n}\n```\n\n### Dragging movements (2.5.7) — new in 2.2\n\nAny action that requires dragging must have a single-pointer alternative (e.g., buttons, inputs). See the [dragging movements pattern](references/A11Y-PATTERNS.md#dragging-movements) for a sortable-list example.\n\n### Timing (2.2)\n\n```javascript\n// Allow users to extend time limits\nfunction showSessionWarning() {\n  const modal = createModal({\n    title: 'Session Expiring',\n    content: 'Your session will expire in 2 minutes.',\n    actions: [\n      { label: 'Extend session', action: extendSession },\n      { label: 'Log out', action: logout }\n    ],\n    timeout: 120000\n  });\n}\n```\n\n### Motion (2.3)\n\n```css\n/* Respect reduced motion preference */\n@media (prefers-reduced-motion: reduce) {\n  *,\n  *::before,\n  *::after {\n    animation-duration: 0.01ms !important;\n    animation-iteration-count: 1 !important;\n    transition-duration: 0.01ms !important;\n    scroll-behavior: auto !important;\n  }\n}\n```\n\n---\n\n## Understandable\n\n### Page language (3.1.1)\n\n```html\n<!-- ❌ No language specified -->\n<html>\n\n<!-- ✅ Language specified -->\n<html lang=\"en\">\n\n<!-- ✅ Language changes within page -->\n<p>The French word for hello is <span lang=\"fr\">bonjour</span>.</p>\n```\n\n### Consistent navigation (3.2.3)\n\n```html\n<!-- Navigation should be consistent across pages -->\n<nav aria-label=\"Main\">\n  <ul>\n    <li><a href=\"/\" aria-current=\"page\">Home</a></li>\n    <li><a href=\"/products\">Products</a></li>\n    <li><a href=\"/about\">About</a></li>\n  </ul>\n</nav>\n```\n\n### Consistent help (3.2.6) — new in 2.2\n\nIf a help mechanism (contact info, chat widget, FAQ link, self-help option) is repeated across multiple pages, it must appear in the **same relative order** each time. Users who rely on consistent placement shouldn't have to hunt for help on every page.\n\n### Form labels (3.3.2)\n\nEvery input needs a programmatically associated label. See the [form labels pattern](references/A11Y-PATTERNS.md#form-labels) for explicit, implicit, and instructional examples.\n\n### Error handling (3.3.1, 3.3.3)\n\nAnnounce errors to screen readers with `role=\"alert\"` or `aria-live`, set `aria-invalid=\"true\"` on invalid fields, and focus the first error on submit. See the [error handling pattern](references/A11Y-PATTERNS.md#error-handling) for full markup and JS.\n\n### Redundant entry (3.3.7) — new in 2.2\n\nDon't force users to re-enter information they already provided in the same session. Auto-populate from earlier steps, or let users select from previously entered values. Exceptions: security re-confirmation and content that has expired.\n\n```html\n<!-- ✅ Auto-fill shipping address from billing -->\n<fieldset>\n  <legend>Shipping address</legend>\n  <label>\n    <input type=\"checkbox\" id=\"same-as-billing\" checked>\n    Same as billing address\n  </label>\n  <!-- Fields auto-populated when checked -->\n</fieldset>\n```\n\n### Accessible authentication (3.3.8) — new in 2.2\n\nLogin flows must not rely on cognitive function tests (e.g., remembering a password, solving a puzzle) unless at least one of:\n- A copy-paste or autofill mechanism is available\n- An alternative method exists (e.g., passkey, SSO, email link)\n- The test uses object recognition or personal content (AA only; AAA removes this exception)\n\n```html\n<!-- ✅ Allow paste in password fields -->\n<input type=\"password\" id=\"password\" autocomplete=\"current-password\">\n\n<!-- ✅ Offer passwordless alternatives -->\n<button type=\"button\">Sign in with passkey</button>\n<button type=\"button\">Email me a login link</button>\n```\n\n---\n\n## Robust\n\n### ARIA usage (4.1.2)\n\n**Prefer native elements:**\n```html\n<!-- ❌ ARIA role on div -->\n<div role=\"button\" tabindex=\"0\">Click me</div>\n\n<!-- ✅ Native button -->\n<button>Click me</button>\n\n<!-- ❌ ARIA checkbox -->\n<div role=\"checkbox\" aria-checked=\"false\">Option</div>\n\n<!-- ✅ Native checkbox -->\n<label><input type=\"checkbox\"> Option</label>\n```\n\n**When ARIA is needed,** use the correct roles and states. See the [ARIA tabs pattern](references/A11Y-PATTERNS.md#aria-tabs) for a complete tablist example.\n\n### Live regions (4.1.3)\n\nUse `aria-live` regions to announce dynamic content changes without moving focus. See the [live regions pattern](references/A11Y-PATTERNS.md#live-regions-and-notifications) for markup and a `showNotification()` helper.\n\n---\n\n## Testing checklist\n\n### Automated testing\n```bash\n# Lighthouse accessibility audit\nnpx lighthouse https://example.com --only-categories=accessibility\n\n# axe-core\nnpm install @axe-core/cli -g\naxe https://example.com\n```\n\n### Manual testing\n\n- [ ] **Keyboard navigation:** Tab through entire page, use Enter/Space to activate\n- [ ] **Screen reader:** Test with VoiceOver (Mac), NVDA (Windows), or TalkBack (Android)\n- [ ] **Zoom:** Content usable at 200% zoom\n- [ ] **High contrast:** Test with Windows High Contrast Mode\n- [ ] **Reduced motion:** Test with `prefers-reduced-motion: reduce`\n- [ ] **Focus order:** Logical and follows visual order\n- [ ] **Target size:** Interactive elements meet 24×24px minimum\n\nSee the [screen reader commands reference](references/A11Y-PATTERNS.md#screen-reader-commands) for VoiceOver and NVDA shortcuts.\n\n---\n\n## Common issues by impact\n\n### Critical (fix immediately)\n1. Missing form labels\n2. Missing image alt text\n3. Insufficient color contrast\n4. Keyboard traps\n5. No focus indicators\n\n### Serious (fix before launch)\n1. Missing page language\n2. Missing heading structure\n3. Non-descriptive link text\n4. Auto-playing media\n5. Missing skip links\n\n### Moderate (fix soon)\n1. Missing ARIA labels on icons\n2. Inconsistent navigation\n3. Missing error identification\n4. Timing without controls\n5. Missing landmark regions\n\n## References\n\n- [WCAG 2.2 Quick Reference](https://www.w3.org/WAI/WCAG22/quickref/)\n- [WAI-ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/)\n- [Deque axe Rules](https://dequeuniversity.com/rules/axe/)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n- [WCAG criteria reference](references/WCAG.md)\n- [Accessibility code patterns](references/A11Y-PATTERNS.md)\n\n"
    },
    {
      "role": "user",
      "content": "```common/menu.js\nexport function initContextMenu(targetElement, menuElement) {\n  let currentRow = null;\n  let currentCell = null;\n  let isHeaderCell = false;\n\n  function clearMenu() {\n    while (menuElement.firstChild) {\n      menuElement.removeChild(menuElement.firstChild);\n    }\n  }\n\n  function createMenuItem(label, className, onClick) {\n    const item = document.createElement('div');\n    item.textContent = label;\n    item.className = className;\n    item.addEventListener('click', (event) => {\n      event.stopPropagation();\n      onClick();\n    });\n    return item;\n  }\n\n  function insertRow(referenceRow, position) {\n    if (!referenceRow || !referenceRow.parentNode) return;\n    const tbody = referenceRow.parentNode;\n    const newRow = referenceRow.cloneNode(true);\n    const cells = newRow.querySelectorAll('td');\n    cells.forEach((cell) => {\n      cell.textContent = '';\n    });\n    if (position === 'above') {\n      tbody.insertBefore(newRow, referenceRow);\n    } else if (position === 'below') {\n      if (referenceRow.nextSibling) {\n        tbody.insertBefore(newRow, referenceRow.nextSibling);\n      } else {\n        tbody.appendChild(newRow);\n      }\n    }\n  }\n\n  function deleteRow(row) {\n    if (!row || !row.parentNode) return;\n    const tbody = row.parentNode;\n    tbody.removeChild(row);\n  }\n\n  function insertColumn(referenceCell, position) {\n    if (!referenceCell) return;\n\n    const headerRow = referenceCell.parentElement;\n    if (!headerRow || headerRow.parentElement.tagName.toLowerCase() !== 'thead') return;\n\n    const thead = headerRow.parentElement;\n    const table = thead.parentElement;\n    if (!table || table.tagName.toLowerCase() !== 'table') return;\n\n    const headerCells = Array.from(headerRow.children);\n    const referenceIndex = headerCells.indexOf(referenceCell);\n    if (referenceIndex === -1) return;\n\n    let insertIndex = referenceIndex;\n    if (position === 'right') {\n      insertIndex = referenceIndex + 1;\n    }\n\n    const newHeaderCell = document.createElement('th');\n    newHeaderCell.textContent = '';\n    if (insertIndex >= headerCells.length) {\n      headerRow.appendChild(newHeaderCell);\n    } else {\n      headerRow.insertBefore(newHeaderCell, headerCells[insertIndex]);\n    }\n\n    const tbodies = table.querySelectorAll('tbody');\n    tbodies.forEach((tbody) => {\n      const bodyRows = Array.from(tbody.rows);\n      bodyRows.forEach((row) => {\n        const cells = Array.from(row.children);\n        const newCell = document.createElement('td');\n        newCell.textContent = '';\n        if (insertIndex >= cells.length) {\n          row.appendChild(newCell);\n        } else {\n          row.insertBefore(newCell, cells[insertIndex]);\n        }\n      });\n    });\n  }\n\n  function deleteColumn(referenceCell) {\n    if (!referenceCell) return;\n\n    const headerRow = referenceCell.parentElement;\n    if (!headerRow || headerRow.parentElement.tagName.toLowerCase() !== 'thead') return;\n\n    const thead = headerRow.parentElement;\n    const table = thead.parentElement;\n    if (!table || table.tagName.toLowerCase() !== 'table') return;\n\n    const headerCells = Array.from(headerRow.children);\n    const referenceIndex = headerCells.indexOf(referenceCell);\n    if (referenceIndex === -1) return;\n\n    if (headerCells[referenceIndex]) {\n      headerRow.removeChild(headerCells[referenceIndex]);\n    }\n\n    const tbodies = table.querySelectorAll('tbody');\n    tbodies.forEach((tbody) => {\n      const bodyRows = Array.from(tbody.rows);\n      bodyRows.forEach((row) => {\n        const cells = Array.from(row.children);\n        if (cells[referenceIndex]) {\n          row.removeChild(cells[referenceIndex]);\n        }\n      });\n    });\n  }\n\n  function buildMenu() {\n    clearMenu();\n    if (!currentCell) return;\n\n    if (isHeaderCell) {\n      const insertColLeftItem = createMenuItem(\n        'Insert Col Left',\n        'menu-item-insert-col-left',\n        () => {\n          insertColumn(currentCell, 'left');\n          hideMenu();\n        }\n      );\n\n      const insertColRightItem = createMenuItem(\n        'Insert Col Right',\n        'menu-item-insert-col-right',\n        () => {\n          insertColumn(currentCell, 'right');\n          hideMenu();\n        }\n      );\n\n      const deleteColItem = createMenuItem(\n        'Delete Col',\n        'menu-item-delete-col',\n        () => {\n          deleteColumn(currentCell);\n          hideMenu();\n        }\n      );\n\n      menuElement.appendChild(insertColLeftItem);\n      menuElement.appendChild(insertColRightItem);\n      menuElement.appendChild(deleteColItem);\n    } else if (currentRow) {\n      const insertAboveItem = createMenuItem(\n        'Insert Row Above',\n        'menu-item-insert-row-above',\n        () => {\n          insertRow(currentRow, 'above');\n          hideMenu();\n        }\n      );\n\n      const insertBelowItem = createMenuItem(\n        'Insert Row Below',\n        'menu-item-insert-row-below',\n        () => {\n          insertRow(currentRow, 'below');\n          hideMenu();\n        }\n      );\n\n      const deleteRowItem = createMenuItem(\n        'Delete Row',\n        'menu-item-delete-row',\n        () => {\n          deleteRow(currentRow);\n          hideMenu();\n        }\n      );\n\n      menuElement.appendChild(insertAboveItem);\n      menuElement.appendChild(insertBelowItem);\n      menuElement.appendChild(deleteRowItem);\n    }\n  }\n\n  function showMenu(event) {\n    event.preventDefault();\n\n    const target = event.target;\n    if (!(target instanceof HTMLElement)) {\n      return;\n    }\n\n    const headerCell = target.closest('th');\n    const dataCell = target.closest('td');\n\n    if (!headerCell && !dataCell) {\n      hideMenu();\n      return;\n    }\n\n    if (headerCell) {\n      const row = headerCell.parentElement;\n      const section = row ? row.parentElement : null;\n      if (!row || !section || section.tagName.toLowerCase() !== 'thead') {\n        hideMenu();\n        return;\n      }\n      currentCell = headerCell;\n      currentRow = null;\n      isHeaderCell = true;\n    } else if (dataCell) {\n      const row = dataCell.parentElement;\n      const tbody = row ? row.parentElement : null;\n\n      if (!dataCell || !row || !tbody || tbody.tagName.toLowerCase() !== 'tbody') {\n        hideMenu();\n        return;\n      }\n\n      currentRow = row;\n      currentCell = dataCell;\n      isHeaderCell = false;\n    }\n\n    buildMenu();\n\n    const { clientX, clientY } = event;\n    menuElement.style.left = `${clientX}px`;\n    menuElement.style.top = `${clientY}px`;\n    menuElement.style.display = 'block';\n  }\n\n  function hideMenu() {\n    if (menuElement.style.display !== 'none') {\n      menuElement.style.display = 'none';\n      clearMenu();\n      currentRow = null;\n      currentCell = null;\n      isHeaderCell = false;\n    }\n  }\n\n  targetElement.addEventListener('contextmenu', showMenu);\n\n  document.addEventListener('click', (event) => {\n    if (!menuElement.contains(event.target)) {\n      hideMenu();\n    } else {\n      hideMenu();\n    }\n  });\n\n  window.addEventListener('resize', hideMenu);\n  window.addEventListener('scroll', hideMenu);\n}\n``````common/table.js\nexport function initTableSelection(tableElement) {\n  if (!tableElement) return;\n\n  tableElement.addEventListener('click', (event) => {\n    const target = event.target;\n    if (!(target instanceof HTMLElement)) return;\n\n    const cell = target.closest('td, th');\n    if (!cell || !tableElement.contains(cell)) return;\n\n    const previouslySelected = tableElement.querySelector('.selected');\n    if (previouslySelected && previouslySelected !== cell) {\n      previouslySelected.classList.remove('selected');\n    }\n\n    cell.classList.add('selected');\n  });\n}\n``````index.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nbody {\n  margin: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n}\n\n.table {\n  border-collapse: collapse;\n  width: 100%;\n}\n\n.table th,\n.table td {\n  box-sizing: border-box;\n  border: 1px solid #000;\n  padding: 8px;\n  text-align: left;\n}\n\n.menu {\n  position: absolute;\n  min-width: 100px;\n  min-height: 100px;\n  background-color: #fff;\n  border: 1px solid #000;\n  box-shadow: 0 2px 6px rgba(0, 0, 0, 0.2);\n  display: none;\n  z-index: 1000;\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Table Page</title>\n  <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n  <table class=\"table\">\n    <thead>\n      <tr>\n        <th>cell 1 1</th>\n        <th>cell 1 2</th>\n        <th>cell 1 3</th>\n      </tr>\n    </thead>\n    <tbody>\n      <tr>\n        <td>cell 2 1</td>\n        <td>cell 2 2</td>\n        <td>cell 2 3</td>\n      </tr>\n      <tr>\n        <td>cell 3 1</td>\n        <td>cell 3 2</td>\n        <td>cell 3 3</td>\n      </tr>\n    </tbody>\n  </table>\n  <div class=\"menu\" id=\"context-menu\"></div>\n  <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n``````index.js\nimport { initContextMenu } from './common/menu.js';\nimport { initTableSelection } from './common/table.js';\n\nconsole.log('index.js ES module loaded');\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const table = document.querySelector('.table');\n  const menu = document.getElementById('context-menu');\n  if (table && menu) {\n    initContextMenu(table, menu);\n    initTableSelection(table);\n  }\n});\n```If no selected cell, press Arrow keys to the first cell (top-left one). Press Arrow keys to change the selected cell to the next possible one. Save codes to 'common/key.js' imported by 'index.js'. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
common/menu.js
export function initContextMenu(targetElement, menuElement) {
  let currentRow = null;
  let currentCell = null;
  let isHeaderCell = false;

  function clearMenu() {
    while (menuElement.firstChild) {
      menuElement.removeChild(menuElement.firstChild);
    }
  }

  function createMenuItem(label, className, onClick) {
    const item = document.createElement('div');
    item.textContent = label;
    item.className = className;
    item.addEventListener('click', (event) => {
      event.stopPropagation();
      onClick();
    });
    return item;
  }

  function insertRow(referenceRow, position) {
    if (!referenceRow || !referenceRow.parentNode) return;
    const tbody = referenceRow.parentNode;
    const newRow = referenceRow.cloneNode(true);
    const cells = newRow.querySelectorAll('td');
    cells.forEach((cell) => {
      cell.textContent = '';
    });
    if (position === 'above') {
      tbody.insertBefore(newRow, referenceRow);
    } else if (position === 'below') {
      if (referenceRow.nextSibling) {
        tbody.insertBefore(newRow, referenceRow.nextSibling);
      } else {
        tbody.appendChild(newRow);
      }
    }
  }

  function deleteRow(row) {
    if (!row || !row.parentNode) return;
    const tbody = row.parentNode;
    tbody.removeChild(row);
  }

  function insertColumn(referenceCell, position) {
    if (!referenceCell) return;

    const headerRow = referenceCell.parentElement;
    if (!headerRow || headerRow.parentElement.tagName.toLowerCase() !== 'thead') return;

    const thead = headerRow.parentElement;
    const table = thead.parentElement;
    if (!table || table.tagName.toLowerCase() !== 'table') return;

    const headerCells = Array.from(headerRow.children);
    const referenceIndex = headerCells.indexOf(referenceCell);
    if (referenceIndex === -1) return;

    let insertIndex = referenceIndex;
    if (position === 'right') {
      insertIndex = referenceIndex + 1;
    }

    const newHeaderCell = document.createElement('th');
    newHeaderCell.textContent = '';
    if (insertIndex >= headerCells.length) {
      headerRow.appendChild(newHeaderCell);
    } else {
      headerRow.insertBefore(newHeaderCell, headerCells[insertIndex]);
    }

    const tbodies = table.querySelectorAll('tbody');
    tbodies.forEach((tbody) => {
      const bodyRows = Array.from(tbody.rows);
      bodyRows.forEach((row) => {
        const cells = Array.from(row.children);
        const newCell = document.createElement('td');
        newCell.textContent = '';
        if (insertIndex >= cells.length) {
          row.appendChild(newCell);
        } else {
          row.insertBefore(newCell, cells[insertIndex]);
        }
      });
    });
  }

  function deleteColumn(referenceCell) {
    if (!referenceCell) return;

    const headerRow = referenceCell.parentElement;
    if (!headerRow || headerRow.parentElement.tagName.toLowerCase() !== 'thead') return;

    const thead = headerRow.parentElement;
    const table = thead.parentElement;
    if (!table || table.tagName.toLowerCase() !== 'table') return;

    const headerCells = Array.from(headerRow.children);
    const referenceIndex = headerCells.indexOf(referenceCell);
    if (referenceIndex === -1) return;

    if (headerCells[referenceIndex]) {
      headerRow.removeChild(headerCells[referenceIndex]);
    }

    const tbodies = table.querySelectorAll('tbody');
    tbodies.forEach((tbody) => {
      const bodyRows = Array.from(tbody.rows);
      bodyRows.forEach((row) => {
        const cells = Array.from(row.children);
        if (cells[referenceIndex]) {
          row.removeChild(cells[referenceIndex]);
        }
      });
    });
  }

  function buildMenu() {
    clearMenu();
    if (!currentCell) return;

    if (isHeaderCell) {
      const insertColLeftItem = createMenuItem(
        'Insert Col Left',
        'menu-item-insert-col-left',
        () => {
          insertColumn(currentCell, 'left');
          hideMenu();
        }
      );

      const insertColRightItem = createMenuItem(
        'Insert Col Right',
        'menu-item-insert-col-right',
        () => {
          insertColumn(currentCell, 'right');
          hideMenu();
        }
      );

      const deleteColItem = createMenuItem(
        'Delete Col',
        'menu-item-delete-col',
        () => {
          deleteColumn(currentCell);
          hideMenu();
        }
      );

      menuElement.appendChild(insertColLeftItem);
      menuElement.appendChild(insertColRightItem);
      menuElement.appendChild(deleteColItem);
    } else if (currentRow) {
      const insertAboveItem = createMenuItem(
        'Insert Row Above',
        'menu-item-insert-row-above',
        () => {
          insertRow(currentRow, 'above');
          hideMenu();
        }
      );

      const insertBelowItem = createMenuItem(
        'Insert Row Below',
        'menu-item-insert-row-below',
        () => {
          insertRow(currentRow, 'below');
          hideMenu();
        }
      );

      const deleteRowItem = createMenuItem(
        'Delete Row',
        'menu-item-delete-row',
        () => {
          deleteRow(currentRow);
          hideMenu();
        }
      );

      menuElement.appendChild(insertAboveItem);
      menuElement.appendChild(insertBelowItem);
      menuElement.appendChild(deleteRowItem);
    }
  }

  function showMenu(event) {
    event.preventDefault();

    const target = event.target;
    if (!(target instanceof HTMLElement)) {
      return;
    }

    const headerCell = target.closest('th');
    const dataCell = target.closest('td');

    if (!headerCell && !dataCell) {
      hideMenu();
      return;
    }

    if (headerCell) {
      const row = headerCell.parentElement;
      const section = row ? row.parentElement : null;
      if (!row || !section || section.tagName.toLowerCase() !== 'thead') {
        hideMenu();
        return;
      }
      currentCell = headerCell;
      currentRow = null;
      isHeaderCell = true;
    } else if (dataCell) {
      const row = dataCell.parentElement;
      const tbody = row ? row.parentElement : null;

      if (!dataCell || !row || !tbody || tbody.tagName.toLowerCase() !== 'tbody') {
        hideMenu();
        return;
      }

      currentRow = row;
      currentCell = dataCell;
      isHeaderCell = false;
    }

    buildMenu();

    const { clientX, clientY } = event;
    menuElement.style.left = `${clientX}px`;
    menuElement.style.top = `${clientY}px`;
    menuElement.style.display = 'block';
  }

  function hideMenu() {
    if (menuElement.style.display !== 'none') {
      menuElement.style.display = 'none';
      clearMenu();
      currentRow = null;
      currentCell = null;
      isHeaderCell = false;
    }
  }

  targetElement.addEventListener('contextmenu', showMenu);

  document.addEventListener('click', (event) => {
    if (!menuElement.contains(event.target)) {
      hideMenu();
    } else {
      hideMenu();
    }
  });

  window.addEventListener('resize', hideMenu);
  window.addEventListener('scroll', hideMenu);
}
```
```javascript
common/table.js
export function initTableSelection(tableElement) {
  if (!tableElement) return;

  tableElement.addEventListener('click', (event) => {
    const target = event.target;
    if (!(target instanceof HTMLElement)) return;

    const cell = target.closest('td, th');
    if (!cell || !tableElement.contains(cell)) return;

    const previouslySelected = tableElement.querySelector('.selected');
    if (previouslySelected && previouslySelected !== cell) {
      previouslySelected.classList.remove('selected');
    }

    cell.classList.add('selected');
  });
}
```
```javascript
common/key.js
export function initTableKeyboardNavigation(tableElement) {
  if (!tableElement) return;

  function getAllCells() {
    return tableElement.querySelectorAll('th, td');
  }

  function getFirstCell() {
    return tableElement.querySelector('tr:first-child > th:first-child, tr:first-child > td:first-child');
  }

  function getSelectedCell() {
    return tableElement.querySelector('.selected');
  }

  function selectCell(cell) {
    if (!cell) return;
    const previouslySelected = getSelectedCell();
    if (previouslySelected && previouslySelected !== cell) {
      previouslySelected.classList.remove('selected');
    }
    cell.classList.add('selected');
    cell.focus?.();
  }

  function handleArrowNavigation(event) {
    const { key } = event;
    const arrowKeys = ['ArrowUp', 'ArrowDown', 'ArrowLeft', 'ArrowRight'];
    if (!arrowKeys.includes(key)) return;

    const cells = Array.from(getAllCells());
    if (cells.length === 0) return;

    let current = getSelectedCell();
    if (!current) {
      event.preventDefault();
      selectCell(getFirstCell());
      return;
    }

    const currentRow = current.parentElement;
    if (!currentRow) return;

    const currentRowCells = Array.from(currentRow.querySelectorAll('th, td'));
    const colIndex = currentRowCells.indexOf(current);
    if (colIndex === -1) return;

    let targetCell = null;

    if (key === 'ArrowLeft') {
      if (colIndex > 0) {
        targetCell = currentRowCells[colIndex - 1];
      }
    } else if (key === 'ArrowRight') {
      if (colIndex < currentRowCells.length - 1) {
        targetCell = currentRowCells[colIndex + 1];
      }
    } else if (key === 'ArrowUp' || key === 'ArrowDown') {
      const allRows = Array.from(tableElement.querySelectorAll('tr'));
      const rowIndex = allRows.indexOf(currentRow);
      if (rowIndex === -1) return;

      if (key === 'ArrowUp' && rowIndex > 0) {
        const prevRow = allRows[rowIndex - 1];
        const prevRowCells = Array.from(prevRow.querySelectorAll('th, td'));
        targetCell = prevRowCells[colIndex] || prevRowCells[prevRowCells.length - 1] || null;
      } else if (key === 'ArrowDown' && rowIndex < allRows.length - 1) {
        const nextRow = allRows[rowIndex + 1];
        const nextRowCells = Array.from(nextRow.querySelectorAll('th, td'));
        targetCell = nextRowCells[colIndex] || nextRowCells[nextRowCells.length - 1] || null;
      }
    }

    if (targetCell) {
      event.preventDefault();
      selectCell(targetCell);
    }
  }

  document.addEventListener('keydown', handleArrowNavigation);
}
```
```css
index.css
*,
*::before,
*::after {
  box-sizing: border-box;
}

body {
  margin: 0;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
}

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
  border: 1px solid #000;
  box-shadow: 0 2px 6px rgba(0, 0, 0, 0.2);
  display: none;
  z-index: 1000;
}

.table .selected {
  outline: 2px solid blue;
}
```
```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Table Page</title>
  <link rel="stylesheet" href="index.css">
</head>
<body>
  <table class="table">
    <thead>
      <tr>
        <th tabindex="0">cell 1 1</th>
        <th tabindex="0">cell 1 2</th>
        <th tabindex="0">cell 1 3</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td tabindex="0">cell 2 1</td>
        <td tabindex="0">cell 2 2</td>
        <td tabindex="0">cell 2 3</td>
      </tr>
      <tr>
        <td tabindex="0">cell 3 1</td>
        <td tabindex="0">cell 3 2</td>
        <td tabindex="0">cell 3 3</td>
      </tr>
    </tbody>
  </table>
  <div class="menu" id="context-menu"></div>
  <script type="module" src="index.js"></script>
</body>
</html>
```
```javascript
index.js
import { initContextMenu } from './common/menu.js';
import { initTableSelection } from './common/table.js';
import { initTableKeyboardNavigation } from './common/key.js';

console.log('index.js ES module loaded');

document.addEventListener('DOMContentLoaded', () => {
  const table = document.querySelector('.table');
  const menu = document.getElementById('context-menu');
  if (table && menu) {
    initContextMenu(table, menu);
    initTableSelection(table);
    initTableKeyboardNavigation(table);
  }
});
```
# task-6 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: accessibility\ndescription: Audit and improve web accessibility following WCAG 2.2 guidelines. Use when asked to \"improve accessibility\", \"a11y audit\", \"WCAG compliance\", \"screen reader support\", \"keyboard navigation\", or \"make accessible\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.1\"\n---\n\n# Accessibility (a11y)\n\nComprehensive accessibility guidelines based on WCAG 2.2 and Lighthouse accessibility audits. Goal: make content usable by everyone, including people with disabilities.\n\n## WCAG Principles: POUR\n\n| Principle | Description |\n|-----------|-------------|\n| **P**erceivable | Content can be perceived through different senses |\n| **O**perable | Interface can be operated by all users |\n| **U**nderstandable | Content and interface are understandable |\n| **R**obust | Content works with assistive technologies |\n\n## Conformance levels\n\n| Level | Requirement | Target |\n|-------|-------------|--------|\n| **A** | Minimum accessibility | Must pass |\n| **AA** | Standard compliance | Should pass (legal requirement in many jurisdictions) |\n| **AAA** | Enhanced accessibility | Nice to have |\n\n---\n\n## Perceivable\n\n### Text alternatives (1.1)\n\n**Images require alt text:**\n```html\n<!-- ❌ Missing alt -->\n<img src=\"chart.png\">\n\n<!-- ✅ Descriptive alt -->\n<img src=\"chart.png\" alt=\"Bar chart showing 40% increase in Q3 sales\">\n\n<!-- ✅ Decorative image (empty alt) -->\n<img src=\"decorative-border.png\" alt=\"\" role=\"presentation\">\n\n<!-- ✅ Complex image with longer description -->\n<figure>\n  <img src=\"infographic.png\" alt=\"2024 market trends infographic\" \n       aria-describedby=\"infographic-desc\">\n  <figcaption id=\"infographic-desc\">\n    <!-- Detailed description -->\n  </figcaption>\n</figure>\n```\n\n**Icon buttons need accessible names:**\n```html\n<!-- ❌ No accessible name -->\n<button><svg><!-- menu icon --></svg></button>\n\n<!-- ✅ Using aria-label -->\n<button aria-label=\"Open menu\">\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n</button>\n\n<!-- ✅ Using visually hidden text -->\n<button>\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n  <span class=\"visually-hidden\">Open menu</span>\n</button>\n```\n\n**Visually hidden class:**\n```css\n.visually-hidden {\n  position: absolute;\n  width: 1px;\n  height: 1px;\n  padding: 0;\n  margin: -1px;\n  overflow: hidden;\n  clip: rect(0, 0, 0, 0);\n  white-space: nowrap;\n  border: 0;\n}\n```\n\n### Color contrast (1.4.3, 1.4.6)\n\n| Text Size | AA minimum | AAA enhanced |\n|-----------|------------|--------------|\n| Normal text (< 18px / < 14px bold) | 4.5:1 | 7:1 |\n| Large text (≥ 18px / ≥ 14px bold) | 3:1 | 4.5:1 |\n| UI components & graphics | 3:1 | 3:1 |\n\n```css\n/* ❌ Low contrast (2.5:1) */\n.low-contrast {\n  color: #999;\n  background: #fff;\n}\n\n/* ✅ Sufficient contrast (7:1) */\n.high-contrast {\n  color: #333;\n  background: #fff;\n}\n\n/* ✅ Focus states need contrast too */\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n```\n\n**Don't rely on color alone:**\n```html\n<!-- ❌ Only color indicates error -->\n<input class=\"error-border\">\n<style>.error-border { border-color: red; }</style>\n\n<!-- ✅ Color + icon + text -->\n<div class=\"field-error\">\n  <input aria-invalid=\"true\" aria-describedby=\"email-error\">\n  <span id=\"email-error\" class=\"error-message\">\n    <svg aria-hidden=\"true\"><!-- error icon --></svg>\n    Please enter a valid email address\n  </span>\n</div>\n```\n\n### Media alternatives (1.2)\n\n```html\n<!-- Video with captions -->\n<video controls>\n  <source src=\"video.mp4\" type=\"video/mp4\">\n  <track kind=\"captions\" src=\"captions.vtt\" srclang=\"en\" label=\"English\" default>\n  <track kind=\"descriptions\" src=\"descriptions.vtt\" srclang=\"en\" label=\"Descriptions\">\n</video>\n\n<!-- Audio with transcript -->\n<audio controls>\n  <source src=\"podcast.mp3\" type=\"audio/mp3\">\n</audio>\n<details>\n  <summary>Transcript</summary>\n  <p>Full transcript text...</p>\n</details>\n```\n\n---\n\n## Operable\n\n### Keyboard accessible (2.1)\n\n**All functionality must be keyboard accessible:**\n```javascript\n// ❌ Only handles click\nelement.addEventListener('click', handleAction);\n\n// ✅ Handles both click and keyboard\nelement.addEventListener('click', handleAction);\nelement.addEventListener('keydown', (e) => {\n  if (e.key === 'Enter' || e.key === ' ') {\n    e.preventDefault();\n    handleAction();\n  }\n});\n```\n\n**No keyboard traps.** Users must be able to Tab into and out of every component. Use the [modal focus trap pattern](references/A11Y-PATTERNS.md#modal-focus-trap) for dialogs—the native `<dialog>` element handles this automatically.\n\n### Focus visible (2.4.7)\n\n```css\n/* ❌ Never remove focus outlines */\n*:focus { outline: none; }\n\n/* ✅ Use :focus-visible for keyboard-only focus */\n:focus {\n  outline: none;\n}\n\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n\n/* ✅ Or custom focus styles */\nbutton:focus-visible {\n  box-shadow: 0 0 0 3px rgba(0, 95, 204, 0.5);\n}\n```\n\n### Focus not obscured (2.4.11) — new in 2.2\n\nWhen an element receives keyboard focus, it must not be entirely hidden by other author-created content such as sticky headers, footers, or overlapping panels. At Level AAA (2.4.12), no part of the focused element may be hidden.\n\n```css\n/* ✅ Account for sticky headers when scrolling to focused elements */\n:target {\n  scroll-margin-top: 80px;\n}\n\n/* ✅ Ensure focused items clear fixed/sticky bars */\n:focus {\n  scroll-margin-top: 80px;\n  scroll-margin-bottom: 60px;\n}\n```\n\n### Skip links (2.4.1)\n\nProvide a skip link so keyboard users can bypass repetitive navigation. See the [skip link pattern](references/A11Y-PATTERNS.md#skip-link) for full markup and styles.\n\n### Target size (2.5.8) — new in 2.2\n\nInteractive targets must be at least **24 × 24 CSS pixels** (AA). Exceptions: inline text links, elements where the browser controls the size, and targets where a 24px circle centered on the bounding box does not overlap another target.\n\n```css\n/* ✅ Minimum target size */\nbutton,\n[role=\"button\"],\ninput[type=\"checkbox\"] + label,\ninput[type=\"radio\"] + label {\n  min-width: 24px;\n  min-height: 24px;\n}\n\n/* ✅ Comfortable target size (recommended 44×44) */\n.touch-target {\n  min-width: 44px;\n  min-height: 44px;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n}\n```\n\n### Dragging movements (2.5.7) — new in 2.2\n\nAny action that requires dragging must have a single-pointer alternative (e.g., buttons, inputs). See the [dragging movements pattern](references/A11Y-PATTERNS.md#dragging-movements) for a sortable-list example.\n\n### Timing (2.2)\n\n```javascript\n// Allow users to extend time limits\nfunction showSessionWarning() {\n  const modal = createModal({\n    title: 'Session Expiring',\n    content: 'Your session will expire in 2 minutes.',\n    actions: [\n      { label: 'Extend session', action: extendSession },\n      { label: 'Log out', action: logout }\n    ],\n    timeout: 120000\n  });\n}\n```\n\n### Motion (2.3)\n\n```css\n/* Respect reduced motion preference */\n@media (prefers-reduced-motion: reduce) {\n  *,\n  *::before,\n  *::after {\n    animation-duration: 0.01ms !important;\n    animation-iteration-count: 1 !important;\n    transition-duration: 0.01ms !important;\n    scroll-behavior: auto !important;\n  }\n}\n```\n\n---\n\n## Understandable\n\n### Page language (3.1.1)\n\n```html\n<!-- ❌ No language specified -->\n<html>\n\n<!-- ✅ Language specified -->\n<html lang=\"en\">\n\n<!-- ✅ Language changes within page -->\n<p>The French word for hello is <span lang=\"fr\">bonjour</span>.</p>\n```\n\n### Consistent navigation (3.2.3)\n\n```html\n<!-- Navigation should be consistent across pages -->\n<nav aria-label=\"Main\">\n  <ul>\n    <li><a href=\"/\" aria-current=\"page\">Home</a></li>\n    <li><a href=\"/products\">Products</a></li>\n    <li><a href=\"/about\">About</a></li>\n  </ul>\n</nav>\n```\n\n### Consistent help (3.2.6) — new in 2.2\n\nIf a help mechanism (contact info, chat widget, FAQ link, self-help option) is repeated across multiple pages, it must appear in the **same relative order** each time. Users who rely on consistent placement shouldn't have to hunt for help on every page.\n\n### Form labels (3.3.2)\n\nEvery input needs a programmatically associated label. See the [form labels pattern](references/A11Y-PATTERNS.md#form-labels) for explicit, implicit, and instructional examples.\n\n### Error handling (3.3.1, 3.3.3)\n\nAnnounce errors to screen readers with `role=\"alert\"` or `aria-live`, set `aria-invalid=\"true\"` on invalid fields, and focus the first error on submit. See the [error handling pattern](references/A11Y-PATTERNS.md#error-handling) for full markup and JS.\n\n### Redundant entry (3.3.7) — new in 2.2\n\nDon't force users to re-enter information they already provided in the same session. Auto-populate from earlier steps, or let users select from previously entered values. Exceptions: security re-confirmation and content that has expired.\n\n```html\n<!-- ✅ Auto-fill shipping address from billing -->\n<fieldset>\n  <legend>Shipping address</legend>\n  <label>\n    <input type=\"checkbox\" id=\"same-as-billing\" checked>\n    Same as billing address\n  </label>\n  <!-- Fields auto-populated when checked -->\n</fieldset>\n```\n\n### Accessible authentication (3.3.8) — new in 2.2\n\nLogin flows must not rely on cognitive function tests (e.g., remembering a password, solving a puzzle) unless at least one of:\n- A copy-paste or autofill mechanism is available\n- An alternative method exists (e.g., passkey, SSO, email link)\n- The test uses object recognition or personal content (AA only; AAA removes this exception)\n\n```html\n<!-- ✅ Allow paste in password fields -->\n<input type=\"password\" id=\"password\" autocomplete=\"current-password\">\n\n<!-- ✅ Offer passwordless alternatives -->\n<button type=\"button\">Sign in with passkey</button>\n<button type=\"button\">Email me a login link</button>\n```\n\n---\n\n## Robust\n\n### ARIA usage (4.1.2)\n\n**Prefer native elements:**\n```html\n<!-- ❌ ARIA role on div -->\n<div role=\"button\" tabindex=\"0\">Click me</div>\n\n<!-- ✅ Native button -->\n<button>Click me</button>\n\n<!-- ❌ ARIA checkbox -->\n<div role=\"checkbox\" aria-checked=\"false\">Option</div>\n\n<!-- ✅ Native checkbox -->\n<label><input type=\"checkbox\"> Option</label>\n```\n\n**When ARIA is needed,** use the correct roles and states. See the [ARIA tabs pattern](references/A11Y-PATTERNS.md#aria-tabs) for a complete tablist example.\n\n### Live regions (4.1.3)\n\nUse `aria-live` regions to announce dynamic content changes without moving focus. See the [live regions pattern](references/A11Y-PATTERNS.md#live-regions-and-notifications) for markup and a `showNotification()` helper.\n\n---\n\n## Testing checklist\n\n### Automated testing\n```bash\n# Lighthouse accessibility audit\nnpx lighthouse https://example.com --only-categories=accessibility\n\n# axe-core\nnpm install @axe-core/cli -g\naxe https://example.com\n```\n\n### Manual testing\n\n- [ ] **Keyboard navigation:** Tab through entire page, use Enter/Space to activate\n- [ ] **Screen reader:** Test with VoiceOver (Mac), NVDA (Windows), or TalkBack (Android)\n- [ ] **Zoom:** Content usable at 200% zoom\n- [ ] **High contrast:** Test with Windows High Contrast Mode\n- [ ] **Reduced motion:** Test with `prefers-reduced-motion: reduce`\n- [ ] **Focus order:** Logical and follows visual order\n- [ ] **Target size:** Interactive elements meet 24×24px minimum\n\nSee the [screen reader commands reference](references/A11Y-PATTERNS.md#screen-reader-commands) for VoiceOver and NVDA shortcuts.\n\n---\n\n## Common issues by impact\n\n### Critical (fix immediately)\n1. Missing form labels\n2. Missing image alt text\n3. Insufficient color contrast\n4. Keyboard traps\n5. No focus indicators\n\n### Serious (fix before launch)\n1. Missing page language\n2. Missing heading structure\n3. Non-descriptive link text\n4. Auto-playing media\n5. Missing skip links\n\n### Moderate (fix soon)\n1. Missing ARIA labels on icons\n2. Inconsistent navigation\n3. Missing error identification\n4. Timing without controls\n5. Missing landmark regions\n\n## References\n\n- [WCAG 2.2 Quick Reference](https://www.w3.org/WAI/WCAG22/quickref/)\n- [WAI-ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/)\n- [Deque axe Rules](https://dequeuniversity.com/rules/axe/)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n- [WCAG criteria reference](references/WCAG.md)\n- [Accessibility code patterns](references/A11Y-PATTERNS.md)\n\n"
    },
    {
      "role": "user",
      "content": "```common/key.js\nexport function initTableKeyboardNavigation(tableElement) {\n  if (!tableElement) return;\n\n  function getAllCells() {\n    return tableElement.querySelectorAll('th, td');\n  }\n\n  function getFirstCell() {\n    return tableElement.querySelector('tr:first-child > th:first-child, tr:first-child > td:first-child');\n  }\n\n  function getSelectedCell() {\n    return tableElement.querySelector('.selected');\n  }\n\n  function selectCell(cell) {\n    if (!cell) return;\n    const previouslySelected = getSelectedCell();\n    if (previouslySelected && previouslySelected !== cell) {\n      previouslySelected.classList.remove('selected');\n    }\n    cell.classList.add('selected');\n    cell.focus?.();\n  }\n\n  function handleArrowNavigation(event) {\n    const { key } = event;\n    const arrowKeys = ['ArrowUp', 'ArrowDown', 'ArrowLeft', 'ArrowRight'];\n    if (!arrowKeys.includes(key)) return;\n\n    const cells = Array.from(getAllCells());\n    if (cells.length === 0) return;\n\n    let current = getSelectedCell();\n    if (!current) {\n      event.preventDefault();\n      selectCell(getFirstCell());\n      return;\n    }\n\n    const currentRow = current.parentElement;\n    if (!currentRow) return;\n\n    const currentRowCells = Array.from(currentRow.querySelectorAll('th, td'));\n    const colIndex = currentRowCells.indexOf(current);\n    if (colIndex === -1) return;\n\n    let targetCell = null;\n\n    if (key === 'ArrowLeft') {\n      if (colIndex > 0) {\n        targetCell = currentRowCells[colIndex - 1];\n      }\n    } else if (key === 'ArrowRight') {\n      if (colIndex < currentRowCells.length - 1) {\n        targetCell = currentRowCells[colIndex + 1];\n      }\n    } else if (key === 'ArrowUp' || key === 'ArrowDown') {\n      const allRows = Array.from(tableElement.querySelectorAll('tr'));\n      const rowIndex = allRows.indexOf(currentRow);\n      if (rowIndex === -1) return;\n\n      if (key === 'ArrowUp' && rowIndex > 0) {\n        const prevRow = allRows[rowIndex - 1];\n        const prevRowCells = Array.from(prevRow.querySelectorAll('th, td'));\n        targetCell = prevRowCells[colIndex] || prevRowCells[prevRowCells.length - 1] || null;\n      } else if (key === 'ArrowDown' && rowIndex < allRows.length - 1) {\n        const nextRow = allRows[rowIndex + 1];\n        const nextRowCells = Array.from(nextRow.querySelectorAll('th, td'));\n        targetCell = nextRowCells[colIndex] || nextRowCells[nextRowCells.length - 1] || null;\n      }\n    }\n\n    if (targetCell) {\n      event.preventDefault();\n      selectCell(targetCell);\n    }\n  }\n\n  document.addEventListener('keydown', handleArrowNavigation);\n}\n``````common/menu.js\nexport function initContextMenu(targetElement, menuElement) {\n  let currentRow = null;\n  let currentCell = null;\n  let isHeaderCell = false;\n\n  function clearMenu() {\n    while (menuElement.firstChild) {\n      menuElement.removeChild(menuElement.firstChild);\n    }\n  }\n\n  function createMenuItem(label, className, onClick) {\n    const item = document.createElement('div');\n    item.textContent = label;\n    item.className = className;\n    item.addEventListener('click', (event) => {\n      event.stopPropagation();\n      onClick();\n    });\n    return item;\n  }\n\n  function insertRow(referenceRow, position) {\n    if (!referenceRow || !referenceRow.parentNode) return;\n    const tbody = referenceRow.parentNode;\n    const newRow = referenceRow.cloneNode(true);\n    const cells = newRow.querySelectorAll('td');\n    cells.forEach((cell) => {\n      cell.textContent = '';\n    });\n    if (position === 'above') {\n      tbody.insertBefore(newRow, referenceRow);\n    } else if (position === 'below') {\n      if (referenceRow.nextSibling) {\n        tbody.insertBefore(newRow, referenceRow.nextSibling);\n      } else {\n        tbody.appendChild(newRow);\n      }\n    }\n  }\n\n  function deleteRow(row) {\n    if (!row || !row.parentNode) return;\n    const tbody = row.parentNode;\n    tbody.removeChild(row);\n  }\n\n  function insertColumn(referenceCell, position) {\n    if (!referenceCell) return;\n\n    const headerRow = referenceCell.parentElement;\n    if (!headerRow || headerRow.parentElement.tagName.toLowerCase() !== 'thead') return;\n\n    const thead = headerRow.parentElement;\n    const table = thead.parentElement;\n    if (!table || table.tagName.toLowerCase() !== 'table') return;\n\n    const headerCells = Array.from(headerRow.children);\n    const referenceIndex = headerCells.indexOf(referenceCell);\n    if (referenceIndex === -1) return;\n\n    let insertIndex = referenceIndex;\n    if (position === 'right') {\n      insertIndex = referenceIndex + 1;\n    }\n\n    const newHeaderCell = document.createElement('th');\n    newHeaderCell.textContent = '';\n    if (insertIndex >= headerCells.length) {\n      headerRow.appendChild(newHeaderCell);\n    } else {\n      headerRow.insertBefore(newHeaderCell, headerCells[insertIndex]);\n    }\n\n    const tbodies = table.querySelectorAll('tbody');\n    tbodies.forEach((tbody) => {\n      const bodyRows = Array.from(tbody.rows);\n      bodyRows.forEach((row) => {\n        const cells = Array.from(row.children);\n        const newCell = document.createElement('td');\n        newCell.textContent = '';\n        if (insertIndex >= cells.length) {\n          row.appendChild(newCell);\n        } else {\n          row.insertBefore(newCell, cells[insertIndex]);\n        }\n      });\n    });\n  }\n\n  function deleteColumn(referenceCell) {\n    if (!referenceCell) return;\n\n    const headerRow = referenceCell.parentElement;\n    if (!headerRow || headerRow.parentElement.tagName.toLowerCase() !== 'thead') return;\n\n    const thead = headerRow.parentElement;\n    const table = thead.parentElement;\n    if (!table || table.tagName.toLowerCase() !== 'table') return;\n\n    const headerCells = Array.from(headerRow.children);\n    const referenceIndex = headerCells.indexOf(referenceCell);\n    if (referenceIndex === -1) return;\n\n    if (headerCells[referenceIndex]) {\n      headerRow.removeChild(headerCells[referenceIndex]);\n    }\n\n    const tbodies = table.querySelectorAll('tbody');\n    tbodies.forEach((tbody) => {\n      const bodyRows = Array.from(tbody.rows);\n      bodyRows.forEach((row) => {\n        const cells = Array.from(row.children);\n        if (cells[referenceIndex]) {\n          row.removeChild(cells[referenceIndex]);\n        }\n      });\n    });\n  }\n\n  function buildMenu() {\n    clearMenu();\n    if (!currentCell) return;\n\n    if (isHeaderCell) {\n      const insertColLeftItem = createMenuItem(\n        'Insert Col Left',\n        'menu-item-insert-col-left',\n        () => {\n          insertColumn(currentCell, 'left');\n          hideMenu();\n        }\n      );\n\n      const insertColRightItem = createMenuItem(\n        'Insert Col Right',\n        'menu-item-insert-col-right',\n        () => {\n          insertColumn(currentCell, 'right');\n          hideMenu();\n        }\n      );\n\n      const deleteColItem = createMenuItem(\n        'Delete Col',\n        'menu-item-delete-col',\n        () => {\n          deleteColumn(currentCell);\n          hideMenu();\n        }\n      );\n\n      menuElement.appendChild(insertColLeftItem);\n      menuElement.appendChild(insertColRightItem);\n      menuElement.appendChild(deleteColItem);\n    } else if (currentRow) {\n      const insertAboveItem = createMenuItem(\n        'Insert Row Above',\n        'menu-item-insert-row-above',\n        () => {\n          insertRow(currentRow, 'above');\n          hideMenu();\n        }\n      );\n\n      const insertBelowItem = createMenuItem(\n        'Insert Row Below',\n        'menu-item-insert-row-below',\n        () => {\n          insertRow(currentRow, 'below');\n          hideMenu();\n        }\n      );\n\n      const deleteRowItem = createMenuItem(\n        'Delete Row',\n        'menu-item-delete-row',\n        () => {\n          deleteRow(currentRow);\n          hideMenu();\n        }\n      );\n\n      menuElement.appendChild(insertAboveItem);\n      menuElement.appendChild(insertBelowItem);\n      menuElement.appendChild(deleteRowItem);\n    }\n  }\n\n  function showMenu(event) {\n    event.preventDefault();\n\n    const target = event.target;\n    if (!(target instanceof HTMLElement)) {\n      return;\n    }\n\n    const headerCell = target.closest('th');\n    const dataCell = target.closest('td');\n\n    if (!headerCell && !dataCell) {\n      hideMenu();\n      return;\n    }\n\n    if (headerCell) {\n      const row = headerCell.parentElement;\n      const section = row ? row.parentElement : null;\n      if (!row || !section || section.tagName.toLowerCase() !== 'thead') {\n        hideMenu();\n        return;\n      }\n      currentCell = headerCell;\n      currentRow = null;\n      isHeaderCell = true;\n    } else if (dataCell) {\n      const row = dataCell.parentElement;\n      const tbody = row ? row.parentElement : null;\n\n      if (!dataCell || !row || !tbody || tbody.tagName.toLowerCase() !== 'tbody') {\n        hideMenu();\n        return;\n      }\n\n      currentRow = row;\n      currentCell = dataCell;\n      isHeaderCell = false;\n    }\n\n    buildMenu();\n\n    const { clientX, clientY } = event;\n    menuElement.style.left = `${clientX}px`;\n    menuElement.style.top = `${clientY}px`;\n    menuElement.style.display = 'block';\n  }\n\n  function hideMenu() {\n    if (menuElement.style.display !== 'none') {\n      menuElement.style.display = 'none';\n      clearMenu();\n      currentRow = null;\n      currentCell = null;\n      isHeaderCell = false;\n    }\n  }\n\n  targetElement.addEventListener('contextmenu', showMenu);\n\n  document.addEventListener('click', (event) => {\n    if (!menuElement.contains(event.target)) {\n      hideMenu();\n    } else {\n      hideMenu();\n    }\n  });\n\n  window.addEventListener('resize', hideMenu);\n  window.addEventListener('scroll', hideMenu);\n}\n``````common/table.js\nexport function initTableSelection(tableElement) {\n  if (!tableElement) return;\n\n  tableElement.addEventListener('click', (event) => {\n    const target = event.target;\n    if (!(target instanceof HTMLElement)) return;\n\n    const cell = target.closest('td, th');\n    if (!cell || !tableElement.contains(cell)) return;\n\n    const previouslySelected = tableElement.querySelector('.selected');\n    if (previouslySelected && previouslySelected !== cell) {\n      previouslySelected.classList.remove('selected');\n    }\n\n    cell.classList.add('selected');\n  });\n}\n``````index.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nbody {\n  margin: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n}\n\n.table {\n  border-collapse: collapse;\n  width: 100%;\n}\n\n.table th,\n.table td {\n  box-sizing: border-box;\n  border: 1px solid #000;\n  padding: 8px;\n  text-align: left;\n}\n\n.menu {\n  position: absolute;\n  min-width: 100px;\n  min-height: 100px;\n  background-color: #fff;\n  border: 1px solid #000;\n  box-shadow: 0 2px 6px rgba(0, 0, 0, 0.2);\n  display: none;\n  z-index: 1000;\n}\n\n.table .selected {\n  outline: 2px solid blue;\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Table Page</title>\n  <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n  <table class=\"table\">\n    <thead>\n      <tr>\n        <th tabindex=\"0\">cell 1 1</th>\n        <th tabindex=\"0\">cell 1 2</th>\n        <th tabindex=\"0\">cell 1 3</th>\n      </tr>\n    </thead>\n    <tbody>\n      <tr>\n        <td tabindex=\"0\">cell 2 1</td>\n        <td tabindex=\"0\">cell 2 2</td>\n        <td tabindex=\"0\">cell 2 3</td>\n      </tr>\n      <tr>\n        <td tabindex=\"0\">cell 3 1</td>\n        <td tabindex=\"0\">cell 3 2</td>\n        <td tabindex=\"0\">cell 3 3</td>\n      </tr>\n    </tbody>\n  </table>\n  <div class=\"menu\" id=\"context-menu\"></div>\n  <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n``````index.js\nimport { initContextMenu } from './common/menu.js';\nimport { initTableSelection } from './common/table.js';\nimport { initTableKeyboardNavigation } from './common/key.js';\n\nconsole.log('index.js ES module loaded');\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const table = document.querySelector('.table');\n  const menu = document.getElementById('context-menu');\n  if (table && menu) {\n    initContextMenu(table, menu);\n    initTableSelection(table);\n    initTableKeyboardNavigation(table);\n  }\n});\n```If no selected cell, press Tab and 'Shift+Tab' key to the first cell. Press Tab key to change the selected cell to the next one. The rules are from left col to right col, change to the left of next row if no next cell in current row; change to the first cell of the table if no next row. The rules for 'Shift+Tab' is the opposite of the rules of Tab key. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
common/key.js
export function initTableKeyboardNavigation(tableElement) {
  if (!tableElement) return;

  function getAllCells() {
    return tableElement.querySelectorAll('th, td');
  }

  function getFirstCell() {
    return tableElement.querySelector('tr:first-child > th:first-child, tr:first-child > td:first-child');
  }

  function getLastCell() {
    const rows = tableElement.querySelectorAll('tr');
    if (!rows.length) return null;
    const lastRow = rows[rows.length - 1];
    const cells = lastRow.querySelectorAll('th, td');
    if (!cells.length) return null;
    return cells[cells.length - 1];
  }

  function getSelectedCell() {
    return tableElement.querySelector('.selected');
  }

  function selectCell(cell) {
    if (!cell) return;
    const previouslySelected = getSelectedCell();
    if (previouslySelected && previouslySelected !== cell) {
      previouslySelected.classList.remove('selected');
    }
    cell.classList.add('selected');
    cell.focus?.();
  }

  function handleArrowNavigation(event) {
    const { key } = event;
    const arrowKeys = ['ArrowUp', 'ArrowDown', 'ArrowLeft', 'ArrowRight'];
    if (!arrowKeys.includes(key)) return;

    const cells = Array.from(getAllCells());
    if (cells.length === 0) return;

    let current = getSelectedCell();
    if (!current) {
      event.preventDefault();
      selectCell(getFirstCell());
      return;
    }

    const currentRow = current.parentElement;
    if (!currentRow) return;

    const currentRowCells = Array.from(currentRow.querySelectorAll('th, td'));
    const colIndex = currentRowCells.indexOf(current);
    if (colIndex === -1) return;

    let targetCell = null;

    if (key === 'ArrowLeft') {
      if (colIndex > 0) {
        targetCell = currentRowCells[colIndex - 1];
      }
    } else if (key === 'ArrowRight') {
      if (colIndex < currentRowCells.length - 1) {
        targetCell = currentRowCells[colIndex + 1];
      }
    } else if (key === 'ArrowUp' || key === 'ArrowDown') {
      const allRows = Array.from(tableElement.querySelectorAll('tr'));
      const rowIndex = allRows.indexOf(currentRow);
      if (rowIndex === -1) return;

      if (key === 'ArrowUp' && rowIndex > 0) {
        const prevRow = allRows[rowIndex - 1];
        const prevRowCells = Array.from(prevRow.querySelectorAll('th, td'));
        targetCell = prevRowCells[colIndex] || prevRowCells[prevRowCells.length - 1] || null;
      } else if (key === 'ArrowDown' && rowIndex < allRows.length - 1) {
        const nextRow = allRows[rowIndex + 1];
        const nextRowCells = Array.from(nextRow.querySelectorAll('th, td'));
        targetCell = nextRowCells[colIndex] || nextRowCells[nextRowCells.length - 1] || null;
      }
    }

    if (targetCell) {
      event.preventDefault();
      selectCell(targetCell);
    }
  }

  function handleTabNavigation(event) {
    if (event.key !== 'Tab') return;

    const cells = Array.from(getAllCells());
    if (cells.length === 0) return;

    let current = getSelectedCell();

    // If no selected cell, set to first cell on Tab or Shift+Tab
    if (!current) {
      event.preventDefault();
      selectCell(getFirstCell());
      return;
    }

    const currentRow = current.parentElement;
    if (!currentRow) return;

    const rows = Array.from(tableElement.querySelectorAll('tr'));
    const rowIndex = rows.indexOf(currentRow);
    if (rowIndex === -1) return;

    const rowCells = Array.from(currentRow.querySelectorAll('th, td'));
    const colIndex = rowCells.indexOf(current);
    if (colIndex === -1) return;

    let targetCell = null;

    if (!event.shiftKey) {
      // Tab: move forward
      if (colIndex < rowCells.length - 1) {
        targetCell = rowCells[colIndex + 1];
      } else {
        // Move to first cell of next row if exists, else wrap to first cell of table
        if (rowIndex < rows.length - 1) {
          const nextRow = rows[rowIndex + 1];
          const nextRowCells = Array.from(nextRow.querySelectorAll('th, td'));
          targetCell = nextRowCells[0] || getFirstCell();
        } else {
          targetCell = getFirstCell();
        }
      }
    } else {
      // Shift+Tab: move backward
      if (colIndex > 0) {
        targetCell = rowCells[colIndex - 1];
      } else {
        // Move to last cell of previous row if exists, else wrap to last cell of table
        if (rowIndex > 0) {
          const prevRow = rows[rowIndex - 1];
          const prevRowCells = Array.from(prevRow.querySelectorAll('th, td'));
          targetCell = prevRowCells[prevRowCells.length - 1] || getLastCell();
        } else {
          targetCell = getLastCell();
        }
      }
    }

    if (targetCell) {
      event.preventDefault();
      selectCell(targetCell);
    }
  }

  document.addEventListener('keydown', handleArrowNavigation);
  document.addEventListener('keydown', handleTabNavigation);
}
```
# task-7 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: accessibility\ndescription: Audit and improve web accessibility following WCAG 2.2 guidelines. Use when asked to \"improve accessibility\", \"a11y audit\", \"WCAG compliance\", \"screen reader support\", \"keyboard navigation\", or \"make accessible\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.1\"\n---\n\n# Accessibility (a11y)\n\nComprehensive accessibility guidelines based on WCAG 2.2 and Lighthouse accessibility audits. Goal: make content usable by everyone, including people with disabilities.\n\n## WCAG Principles: POUR\n\n| Principle | Description |\n|-----------|-------------|\n| **P**erceivable | Content can be perceived through different senses |\n| **O**perable | Interface can be operated by all users |\n| **U**nderstandable | Content and interface are understandable |\n| **R**obust | Content works with assistive technologies |\n\n## Conformance levels\n\n| Level | Requirement | Target |\n|-------|-------------|--------|\n| **A** | Minimum accessibility | Must pass |\n| **AA** | Standard compliance | Should pass (legal requirement in many jurisdictions) |\n| **AAA** | Enhanced accessibility | Nice to have |\n\n---\n\n## Perceivable\n\n### Text alternatives (1.1)\n\n**Images require alt text:**\n```html\n<!-- ❌ Missing alt -->\n<img src=\"chart.png\">\n\n<!-- ✅ Descriptive alt -->\n<img src=\"chart.png\" alt=\"Bar chart showing 40% increase in Q3 sales\">\n\n<!-- ✅ Decorative image (empty alt) -->\n<img src=\"decorative-border.png\" alt=\"\" role=\"presentation\">\n\n<!-- ✅ Complex image with longer description -->\n<figure>\n  <img src=\"infographic.png\" alt=\"2024 market trends infographic\" \n       aria-describedby=\"infographic-desc\">\n  <figcaption id=\"infographic-desc\">\n    <!-- Detailed description -->\n  </figcaption>\n</figure>\n```\n\n**Icon buttons need accessible names:**\n```html\n<!-- ❌ No accessible name -->\n<button><svg><!-- menu icon --></svg></button>\n\n<!-- ✅ Using aria-label -->\n<button aria-label=\"Open menu\">\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n</button>\n\n<!-- ✅ Using visually hidden text -->\n<button>\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n  <span class=\"visually-hidden\">Open menu</span>\n</button>\n```\n\n**Visually hidden class:**\n```css\n.visually-hidden {\n  position: absolute;\n  width: 1px;\n  height: 1px;\n  padding: 0;\n  margin: -1px;\n  overflow: hidden;\n  clip: rect(0, 0, 0, 0);\n  white-space: nowrap;\n  border: 0;\n}\n```\n\n### Color contrast (1.4.3, 1.4.6)\n\n| Text Size | AA minimum | AAA enhanced |\n|-----------|------------|--------------|\n| Normal text (< 18px / < 14px bold) | 4.5:1 | 7:1 |\n| Large text (≥ 18px / ≥ 14px bold) | 3:1 | 4.5:1 |\n| UI components & graphics | 3:1 | 3:1 |\n\n```css\n/* ❌ Low contrast (2.5:1) */\n.low-contrast {\n  color: #999;\n  background: #fff;\n}\n\n/* ✅ Sufficient contrast (7:1) */\n.high-contrast {\n  color: #333;\n  background: #fff;\n}\n\n/* ✅ Focus states need contrast too */\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n```\n\n**Don't rely on color alone:**\n```html\n<!-- ❌ Only color indicates error -->\n<input class=\"error-border\">\n<style>.error-border { border-color: red; }</style>\n\n<!-- ✅ Color + icon + text -->\n<div class=\"field-error\">\n  <input aria-invalid=\"true\" aria-describedby=\"email-error\">\n  <span id=\"email-error\" class=\"error-message\">\n    <svg aria-hidden=\"true\"><!-- error icon --></svg>\n    Please enter a valid email address\n  </span>\n</div>\n```\n\n### Media alternatives (1.2)\n\n```html\n<!-- Video with captions -->\n<video controls>\n  <source src=\"video.mp4\" type=\"video/mp4\">\n  <track kind=\"captions\" src=\"captions.vtt\" srclang=\"en\" label=\"English\" default>\n  <track kind=\"descriptions\" src=\"descriptions.vtt\" srclang=\"en\" label=\"Descriptions\">\n</video>\n\n<!-- Audio with transcript -->\n<audio controls>\n  <source src=\"podcast.mp3\" type=\"audio/mp3\">\n</audio>\n<details>\n  <summary>Transcript</summary>\n  <p>Full transcript text...</p>\n</details>\n```\n\n---\n\n## Operable\n\n### Keyboard accessible (2.1)\n\n**All functionality must be keyboard accessible:**\n```javascript\n// ❌ Only handles click\nelement.addEventListener('click', handleAction);\n\n// ✅ Handles both click and keyboard\nelement.addEventListener('click', handleAction);\nelement.addEventListener('keydown', (e) => {\n  if (e.key === 'Enter' || e.key === ' ') {\n    e.preventDefault();\n    handleAction();\n  }\n});\n```\n\n**No keyboard traps.** Users must be able to Tab into and out of every component. Use the [modal focus trap pattern](references/A11Y-PATTERNS.md#modal-focus-trap) for dialogs—the native `<dialog>` element handles this automatically.\n\n### Focus visible (2.4.7)\n\n```css\n/* ❌ Never remove focus outlines */\n*:focus { outline: none; }\n\n/* ✅ Use :focus-visible for keyboard-only focus */\n:focus {\n  outline: none;\n}\n\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n\n/* ✅ Or custom focus styles */\nbutton:focus-visible {\n  box-shadow: 0 0 0 3px rgba(0, 95, 204, 0.5);\n}\n```\n\n### Focus not obscured (2.4.11) — new in 2.2\n\nWhen an element receives keyboard focus, it must not be entirely hidden by other author-created content such as sticky headers, footers, or overlapping panels. At Level AAA (2.4.12), no part of the focused element may be hidden.\n\n```css\n/* ✅ Account for sticky headers when scrolling to focused elements */\n:target {\n  scroll-margin-top: 80px;\n}\n\n/* ✅ Ensure focused items clear fixed/sticky bars */\n:focus {\n  scroll-margin-top: 80px;\n  scroll-margin-bottom: 60px;\n}\n```\n\n### Skip links (2.4.1)\n\nProvide a skip link so keyboard users can bypass repetitive navigation. See the [skip link pattern](references/A11Y-PATTERNS.md#skip-link) for full markup and styles.\n\n### Target size (2.5.8) — new in 2.2\n\nInteractive targets must be at least **24 × 24 CSS pixels** (AA). Exceptions: inline text links, elements where the browser controls the size, and targets where a 24px circle centered on the bounding box does not overlap another target.\n\n```css\n/* ✅ Minimum target size */\nbutton,\n[role=\"button\"],\ninput[type=\"checkbox\"] + label,\ninput[type=\"radio\"] + label {\n  min-width: 24px;\n  min-height: 24px;\n}\n\n/* ✅ Comfortable target size (recommended 44×44) */\n.touch-target {\n  min-width: 44px;\n  min-height: 44px;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n}\n```\n\n### Dragging movements (2.5.7) — new in 2.2\n\nAny action that requires dragging must have a single-pointer alternative (e.g., buttons, inputs). See the [dragging movements pattern](references/A11Y-PATTERNS.md#dragging-movements) for a sortable-list example.\n\n### Timing (2.2)\n\n```javascript\n// Allow users to extend time limits\nfunction showSessionWarning() {\n  const modal = createModal({\n    title: 'Session Expiring',\n    content: 'Your session will expire in 2 minutes.',\n    actions: [\n      { label: 'Extend session', action: extendSession },\n      { label: 'Log out', action: logout }\n    ],\n    timeout: 120000\n  });\n}\n```\n\n### Motion (2.3)\n\n```css\n/* Respect reduced motion preference */\n@media (prefers-reduced-motion: reduce) {\n  *,\n  *::before,\n  *::after {\n    animation-duration: 0.01ms !important;\n    animation-iteration-count: 1 !important;\n    transition-duration: 0.01ms !important;\n    scroll-behavior: auto !important;\n  }\n}\n```\n\n---\n\n## Understandable\n\n### Page language (3.1.1)\n\n```html\n<!-- ❌ No language specified -->\n<html>\n\n<!-- ✅ Language specified -->\n<html lang=\"en\">\n\n<!-- ✅ Language changes within page -->\n<p>The French word for hello is <span lang=\"fr\">bonjour</span>.</p>\n```\n\n### Consistent navigation (3.2.3)\n\n```html\n<!-- Navigation should be consistent across pages -->\n<nav aria-label=\"Main\">\n  <ul>\n    <li><a href=\"/\" aria-current=\"page\">Home</a></li>\n    <li><a href=\"/products\">Products</a></li>\n    <li><a href=\"/about\">About</a></li>\n  </ul>\n</nav>\n```\n\n### Consistent help (3.2.6) — new in 2.2\n\nIf a help mechanism (contact info, chat widget, FAQ link, self-help option) is repeated across multiple pages, it must appear in the **same relative order** each time. Users who rely on consistent placement shouldn't have to hunt for help on every page.\n\n### Form labels (3.3.2)\n\nEvery input needs a programmatically associated label. See the [form labels pattern](references/A11Y-PATTERNS.md#form-labels) for explicit, implicit, and instructional examples.\n\n### Error handling (3.3.1, 3.3.3)\n\nAnnounce errors to screen readers with `role=\"alert\"` or `aria-live`, set `aria-invalid=\"true\"` on invalid fields, and focus the first error on submit. See the [error handling pattern](references/A11Y-PATTERNS.md#error-handling) for full markup and JS.\n\n### Redundant entry (3.3.7) — new in 2.2\n\nDon't force users to re-enter information they already provided in the same session. Auto-populate from earlier steps, or let users select from previously entered values. Exceptions: security re-confirmation and content that has expired.\n\n```html\n<!-- ✅ Auto-fill shipping address from billing -->\n<fieldset>\n  <legend>Shipping address</legend>\n  <label>\n    <input type=\"checkbox\" id=\"same-as-billing\" checked>\n    Same as billing address\n  </label>\n  <!-- Fields auto-populated when checked -->\n</fieldset>\n```\n\n### Accessible authentication (3.3.8) — new in 2.2\n\nLogin flows must not rely on cognitive function tests (e.g., remembering a password, solving a puzzle) unless at least one of:\n- A copy-paste or autofill mechanism is available\n- An alternative method exists (e.g., passkey, SSO, email link)\n- The test uses object recognition or personal content (AA only; AAA removes this exception)\n\n```html\n<!-- ✅ Allow paste in password fields -->\n<input type=\"password\" id=\"password\" autocomplete=\"current-password\">\n\n<!-- ✅ Offer passwordless alternatives -->\n<button type=\"button\">Sign in with passkey</button>\n<button type=\"button\">Email me a login link</button>\n```\n\n---\n\n## Robust\n\n### ARIA usage (4.1.2)\n\n**Prefer native elements:**\n```html\n<!-- ❌ ARIA role on div -->\n<div role=\"button\" tabindex=\"0\">Click me</div>\n\n<!-- ✅ Native button -->\n<button>Click me</button>\n\n<!-- ❌ ARIA checkbox -->\n<div role=\"checkbox\" aria-checked=\"false\">Option</div>\n\n<!-- ✅ Native checkbox -->\n<label><input type=\"checkbox\"> Option</label>\n```\n\n**When ARIA is needed,** use the correct roles and states. See the [ARIA tabs pattern](references/A11Y-PATTERNS.md#aria-tabs) for a complete tablist example.\n\n### Live regions (4.1.3)\n\nUse `aria-live` regions to announce dynamic content changes without moving focus. See the [live regions pattern](references/A11Y-PATTERNS.md#live-regions-and-notifications) for markup and a `showNotification()` helper.\n\n---\n\n## Testing checklist\n\n### Automated testing\n```bash\n# Lighthouse accessibility audit\nnpx lighthouse https://example.com --only-categories=accessibility\n\n# axe-core\nnpm install @axe-core/cli -g\naxe https://example.com\n```\n\n### Manual testing\n\n- [ ] **Keyboard navigation:** Tab through entire page, use Enter/Space to activate\n- [ ] **Screen reader:** Test with VoiceOver (Mac), NVDA (Windows), or TalkBack (Android)\n- [ ] **Zoom:** Content usable at 200% zoom\n- [ ] **High contrast:** Test with Windows High Contrast Mode\n- [ ] **Reduced motion:** Test with `prefers-reduced-motion: reduce`\n- [ ] **Focus order:** Logical and follows visual order\n- [ ] **Target size:** Interactive elements meet 24×24px minimum\n\nSee the [screen reader commands reference](references/A11Y-PATTERNS.md#screen-reader-commands) for VoiceOver and NVDA shortcuts.\n\n---\n\n## Common issues by impact\n\n### Critical (fix immediately)\n1. Missing form labels\n2. Missing image alt text\n3. Insufficient color contrast\n4. Keyboard traps\n5. No focus indicators\n\n### Serious (fix before launch)\n1. Missing page language\n2. Missing heading structure\n3. Non-descriptive link text\n4. Auto-playing media\n5. Missing skip links\n\n### Moderate (fix soon)\n1. Missing ARIA labels on icons\n2. Inconsistent navigation\n3. Missing error identification\n4. Timing without controls\n5. Missing landmark regions\n\n## References\n\n- [WCAG 2.2 Quick Reference](https://www.w3.org/WAI/WCAG22/quickref/)\n- [WAI-ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/)\n- [Deque axe Rules](https://dequeuniversity.com/rules/axe/)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n- [WCAG criteria reference](references/WCAG.md)\n- [Accessibility code patterns](references/A11Y-PATTERNS.md)\n\n"
    },
    {
      "role": "user",
      "content": "```common/key.js\nexport function initTableKeyboardNavigation(tableElement) {\n  if (!tableElement) return;\n\n  function getAllCells() {\n    return tableElement.querySelectorAll('th, td');\n  }\n\n  function getFirstCell() {\n    return tableElement.querySelector('tr:first-child > th:first-child, tr:first-child > td:first-child');\n  }\n\n  function getLastCell() {\n    const rows = tableElement.querySelectorAll('tr');\n    if (!rows.length) return null;\n    const lastRow = rows[rows.length - 1];\n    const cells = lastRow.querySelectorAll('th, td');\n    if (!cells.length) return null;\n    return cells[cells.length - 1];\n  }\n\n  function getSelectedCell() {\n    return tableElement.querySelector('.selected');\n  }\n\n  function selectCell(cell) {\n    if (!cell) return;\n    const previouslySelected = getSelectedCell();\n    if (previouslySelected && previouslySelected !== cell) {\n      previouslySelected.classList.remove('selected');\n    }\n    cell.classList.add('selected');\n    cell.focus?.();\n  }\n\n  function handleArrowNavigation(event) {\n    const { key } = event;\n    const arrowKeys = ['ArrowUp', 'ArrowDown', 'ArrowLeft', 'ArrowRight'];\n    if (!arrowKeys.includes(key)) return;\n\n    const cells = Array.from(getAllCells());\n    if (cells.length === 0) return;\n\n    let current = getSelectedCell();\n    if (!current) {\n      event.preventDefault();\n      selectCell(getFirstCell());\n      return;\n    }\n\n    const currentRow = current.parentElement;\n    if (!currentRow) return;\n\n    const currentRowCells = Array.from(currentRow.querySelectorAll('th, td'));\n    const colIndex = currentRowCells.indexOf(current);\n    if (colIndex === -1) return;\n\n    let targetCell = null;\n\n    if (key === 'ArrowLeft') {\n      if (colIndex > 0) {\n        targetCell = currentRowCells[colIndex - 1];\n      }\n    } else if (key === 'ArrowRight') {\n      if (colIndex < currentRowCells.length - 1) {\n        targetCell = currentRowCells[colIndex + 1];\n      }\n    } else if (key === 'ArrowUp' || key === 'ArrowDown') {\n      const allRows = Array.from(tableElement.querySelectorAll('tr'));\n      const rowIndex = allRows.indexOf(currentRow);\n      if (rowIndex === -1) return;\n\n      if (key === 'ArrowUp' && rowIndex > 0) {\n        const prevRow = allRows[rowIndex - 1];\n        const prevRowCells = Array.from(prevRow.querySelectorAll('th, td'));\n        targetCell = prevRowCells[colIndex] || prevRowCells[prevRowCells.length - 1] || null;\n      } else if (key === 'ArrowDown' && rowIndex < allRows.length - 1) {\n        const nextRow = allRows[rowIndex + 1];\n        const nextRowCells = Array.from(nextRow.querySelectorAll('th, td'));\n        targetCell = nextRowCells[colIndex] || nextRowCells[nextRowCells.length - 1] || null;\n      }\n    }\n\n    if (targetCell) {\n      event.preventDefault();\n      selectCell(targetCell);\n    }\n  }\n\n  function handleTabNavigation(event) {\n    if (event.key !== 'Tab') return;\n\n    const cells = Array.from(getAllCells());\n    if (cells.length === 0) return;\n\n    let current = getSelectedCell();\n\n    // If no selected cell, set to first cell on Tab or Shift+Tab\n    if (!current) {\n      event.preventDefault();\n      selectCell(getFirstCell());\n      return;\n    }\n\n    const currentRow = current.parentElement;\n    if (!currentRow) return;\n\n    const rows = Array.from(tableElement.querySelectorAll('tr'));\n    const rowIndex = rows.indexOf(currentRow);\n    if (rowIndex === -1) return;\n\n    const rowCells = Array.from(currentRow.querySelectorAll('th, td'));\n    const colIndex = rowCells.indexOf(current);\n    if (colIndex === -1) return;\n\n    let targetCell = null;\n\n    if (!event.shiftKey) {\n      // Tab: move forward\n      if (colIndex < rowCells.length - 1) {\n        targetCell = rowCells[colIndex + 1];\n      } else {\n        // Move to first cell of next row if exists, else wrap to first cell of table\n        if (rowIndex < rows.length - 1) {\n          const nextRow = rows[rowIndex + 1];\n          const nextRowCells = Array.from(nextRow.querySelectorAll('th, td'));\n          targetCell = nextRowCells[0] || getFirstCell();\n        } else {\n          targetCell = getFirstCell();\n        }\n      }\n    } else {\n      // Shift+Tab: move backward\n      if (colIndex > 0) {\n        targetCell = rowCells[colIndex - 1];\n      } else {\n        // Move to last cell of previous row if exists, else wrap to last cell of table\n        if (rowIndex > 0) {\n          const prevRow = rows[rowIndex - 1];\n          const prevRowCells = Array.from(prevRow.querySelectorAll('th, td'));\n          targetCell = prevRowCells[prevRowCells.length - 1] || getLastCell();\n        } else {\n          targetCell = getLastCell();\n        }\n      }\n    }\n\n    if (targetCell) {\n      event.preventDefault();\n      selectCell(targetCell);\n    }\n  }\n\n  document.addEventListener('keydown', handleArrowNavigation);\n  document.addEventListener('keydown', handleTabNavigation);\n}\n``````common/menu.js\nexport function initContextMenu(targetElement, menuElement) {\n  let currentRow = null;\n  let currentCell = null;\n  let isHeaderCell = false;\n\n  function clearMenu() {\n    while (menuElement.firstChild) {\n      menuElement.removeChild(menuElement.firstChild);\n    }\n  }\n\n  function createMenuItem(label, className, onClick) {\n    const item = document.createElement('div');\n    item.textContent = label;\n    item.className = className;\n    item.addEventListener('click', (event) => {\n      event.stopPropagation();\n      onClick();\n    });\n    return item;\n  }\n\n  function insertRow(referenceRow, position) {\n    if (!referenceRow || !referenceRow.parentNode) return;\n    const tbody = referenceRow.parentNode;\n    const newRow = referenceRow.cloneNode(true);\n    const cells = newRow.querySelectorAll('td');\n    cells.forEach((cell) => {\n      cell.textContent = '';\n    });\n    if (position === 'above') {\n      tbody.insertBefore(newRow, referenceRow);\n    } else if (position === 'below') {\n      if (referenceRow.nextSibling) {\n        tbody.insertBefore(newRow, referenceRow.nextSibling);\n      } else {\n        tbody.appendChild(newRow);\n      }\n    }\n  }\n\n  function deleteRow(row) {\n    if (!row || !row.parentNode) return;\n    const tbody = row.parentNode;\n    tbody.removeChild(row);\n  }\n\n  function insertColumn(referenceCell, position) {\n    if (!referenceCell) return;\n\n    const headerRow = referenceCell.parentElement;\n    if (!headerRow || headerRow.parentElement.tagName.toLowerCase() !== 'thead') return;\n\n    const thead = headerRow.parentElement;\n    const table = thead.parentElement;\n    if (!table || table.tagName.toLowerCase() !== 'table') return;\n\n    const headerCells = Array.from(headerRow.children);\n    const referenceIndex = headerCells.indexOf(referenceCell);\n    if (referenceIndex === -1) return;\n\n    let insertIndex = referenceIndex;\n    if (position === 'right') {\n      insertIndex = referenceIndex + 1;\n    }\n\n    const newHeaderCell = document.createElement('th');\n    newHeaderCell.textContent = '';\n    if (insertIndex >= headerCells.length) {\n      headerRow.appendChild(newHeaderCell);\n    } else {\n      headerRow.insertBefore(newHeaderCell, headerCells[insertIndex]);\n    }\n\n    const tbodies = table.querySelectorAll('tbody');\n    tbodies.forEach((tbody) => {\n      const bodyRows = Array.from(tbody.rows);\n      bodyRows.forEach((row) => {\n        const cells = Array.from(row.children);\n        const newCell = document.createElement('td');\n        newCell.textContent = '';\n        if (insertIndex >= cells.length) {\n          row.appendChild(newCell);\n        } else {\n          row.insertBefore(newCell, cells[insertIndex]);\n        }\n      });\n    });\n  }\n\n  function deleteColumn(referenceCell) {\n    if (!referenceCell) return;\n\n    const headerRow = referenceCell.parentElement;\n    if (!headerRow || headerRow.parentElement.tagName.toLowerCase() !== 'thead') return;\n\n    const thead = headerRow.parentElement;\n    const table = thead.parentElement;\n    if (!table || table.tagName.toLowerCase() !== 'table') return;\n\n    const headerCells = Array.from(headerRow.children);\n    const referenceIndex = headerCells.indexOf(referenceCell);\n    if (referenceIndex === -1) return;\n\n    if (headerCells[referenceIndex]) {\n      headerRow.removeChild(headerCells[referenceIndex]);\n    }\n\n    const tbodies = table.querySelectorAll('tbody');\n    tbodies.forEach((tbody) => {\n      const bodyRows = Array.from(tbody.rows);\n      bodyRows.forEach((row) => {\n        const cells = Array.from(row.children);\n        if (cells[referenceIndex]) {\n          row.removeChild(cells[referenceIndex]);\n        }\n      });\n    });\n  }\n\n  function buildMenu() {\n    clearMenu();\n    if (!currentCell) return;\n\n    if (isHeaderCell) {\n      const insertColLeftItem = createMenuItem(\n        'Insert Col Left',\n        'menu-item-insert-col-left',\n        () => {\n          insertColumn(currentCell, 'left');\n          hideMenu();\n        }\n      );\n\n      const insertColRightItem = createMenuItem(\n        'Insert Col Right',\n        'menu-item-insert-col-right',\n        () => {\n          insertColumn(currentCell, 'right');\n          hideMenu();\n        }\n      );\n\n      const deleteColItem = createMenuItem(\n        'Delete Col',\n        'menu-item-delete-col',\n        () => {\n          deleteColumn(currentCell);\n          hideMenu();\n        }\n      );\n\n      menuElement.appendChild(insertColLeftItem);\n      menuElement.appendChild(insertColRightItem);\n      menuElement.appendChild(deleteColItem);\n    } else if (currentRow) {\n      const insertAboveItem = createMenuItem(\n        'Insert Row Above',\n        'menu-item-insert-row-above',\n        () => {\n          insertRow(currentRow, 'above');\n          hideMenu();\n        }\n      );\n\n      const insertBelowItem = createMenuItem(\n        'Insert Row Below',\n        'menu-item-insert-row-below',\n        () => {\n          insertRow(currentRow, 'below');\n          hideMenu();\n        }\n      );\n\n      const deleteRowItem = createMenuItem(\n        'Delete Row',\n        'menu-item-delete-row',\n        () => {\n          deleteRow(currentRow);\n          hideMenu();\n        }\n      );\n\n      menuElement.appendChild(insertAboveItem);\n      menuElement.appendChild(insertBelowItem);\n      menuElement.appendChild(deleteRowItem);\n    }\n  }\n\n  function showMenu(event) {\n    event.preventDefault();\n\n    const target = event.target;\n    if (!(target instanceof HTMLElement)) {\n      return;\n    }\n\n    const headerCell = target.closest('th');\n    const dataCell = target.closest('td');\n\n    if (!headerCell && !dataCell) {\n      hideMenu();\n      return;\n    }\n\n    if (headerCell) {\n      const row = headerCell.parentElement;\n      const section = row ? row.parentElement : null;\n      if (!row || !section || section.tagName.toLowerCase() !== 'thead') {\n        hideMenu();\n        return;\n      }\n      currentCell = headerCell;\n      currentRow = null;\n      isHeaderCell = true;\n    } else if (dataCell) {\n      const row = dataCell.parentElement;\n      const tbody = row ? row.parentElement : null;\n\n      if (!dataCell || !row || !tbody || tbody.tagName.toLowerCase() !== 'tbody') {\n        hideMenu();\n        return;\n      }\n\n      currentRow = row;\n      currentCell = dataCell;\n      isHeaderCell = false;\n    }\n\n    buildMenu();\n\n    const { clientX, clientY } = event;\n    menuElement.style.left = `${clientX}px`;\n    menuElement.style.top = `${clientY}px`;\n    menuElement.style.display = 'block';\n  }\n\n  function hideMenu() {\n    if (menuElement.style.display !== 'none') {\n      menuElement.style.display = 'none';\n      clearMenu();\n      currentRow = null;\n      currentCell = null;\n      isHeaderCell = false;\n    }\n  }\n\n  targetElement.addEventListener('contextmenu', showMenu);\n\n  document.addEventListener('click', (event) => {\n    if (!menuElement.contains(event.target)) {\n      hideMenu();\n    } else {\n      hideMenu();\n    }\n  });\n\n  window.addEventListener('resize', hideMenu);\n  window.addEventListener('scroll', hideMenu);\n}\n``````common/table.js\nexport function initTableSelection(tableElement) {\n  if (!tableElement) return;\n\n  tableElement.addEventListener('click', (event) => {\n    const target = event.target;\n    if (!(target instanceof HTMLElement)) return;\n\n    const cell = target.closest('td, th');\n    if (!cell || !tableElement.contains(cell)) return;\n\n    const previouslySelected = tableElement.querySelector('.selected');\n    if (previouslySelected && previouslySelected !== cell) {\n      previouslySelected.classList.remove('selected');\n    }\n\n    cell.classList.add('selected');\n  });\n}\n``````index.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nbody {\n  margin: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n}\n\n.table {\n  border-collapse: collapse;\n  width: 100%;\n}\n\n.table th,\n.table td {\n  box-sizing: border-box;\n  border: 1px solid #000;\n  padding: 8px;\n  text-align: left;\n}\n\n.menu {\n  position: absolute;\n  min-width: 100px;\n  min-height: 100px;\n  background-color: #fff;\n  border: 1px solid #000;\n  box-shadow: 0 2px 6px rgba(0, 0, 0, 0.2);\n  display: none;\n  z-index: 1000;\n}\n\n.table .selected {\n  outline: 2px solid blue;\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Table Page</title>\n  <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n  <table class=\"table\">\n    <thead>\n      <tr>\n        <th tabindex=\"0\">cell 1 1</th>\n        <th tabindex=\"0\">cell 1 2</th>\n        <th tabindex=\"0\">cell 1 3</th>\n      </tr>\n    </thead>\n    <tbody>\n      <tr>\n        <td tabindex=\"0\">cell 2 1</td>\n        <td tabindex=\"0\">cell 2 2</td>\n        <td tabindex=\"0\">cell 2 3</td>\n      </tr>\n      <tr>\n        <td tabindex=\"0\">cell 3 1</td>\n        <td tabindex=\"0\">cell 3 2</td>\n        <td tabindex=\"0\">cell 3 3</td>\n      </tr>\n    </tbody>\n  </table>\n  <div class=\"menu\" id=\"context-menu\"></div>\n  <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n``````index.js\nimport { initContextMenu } from './common/menu.js';\nimport { initTableSelection } from './common/table.js';\nimport { initTableKeyboardNavigation } from './common/key.js';\n\nconsole.log('index.js ES module loaded');\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const table = document.querySelector('.table');\n  const menu = document.getElementById('context-menu');\n  if (table && menu) {\n    initContextMenu(table, menu);\n    initTableSelection(table);\n    initTableKeyboardNavigation(table);\n  }\n});\n```Add menu item 'Select Row' (class menu-item-select-row) for body cell. Add menu item 'Select Col' (class menu-item-select-col) for header cell. Press 'Cmd+A'(windows 'Ctrl+A') to select all cells. Press Escape key to unselect the selected cells. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```common/menu.js
export function initContextMenu(targetElement, menuElement) {
  let currentRow = null;
  let currentCell = null;
  let isHeaderCell = false;

  function clearMenu() {
    while (menuElement.firstChild) {
      menuElement.removeChild(menuElement.firstChild);
    }
  }

  function createMenuItem(label, className, onClick) {
    const item = document.createElement('div');
    item.textContent = label;
    item.className = className;
    item.addEventListener('click', (event) => {
      event.stopPropagation();
      onClick();
    });
    return item;
  }

  function insertRow(referenceRow, position) {
    if (!referenceRow || !referenceRow.parentNode) return;
    const tbody = referenceRow.parentNode;
    const newRow = referenceRow.cloneNode(true);
    const cells = newRow.querySelectorAll('td');
    cells.forEach((cell) => {
      cell.textContent = '';
    });
    if (position === 'above') {
      tbody.insertBefore(newRow, referenceRow);
    } else if (position === 'below') {
      if (referenceRow.nextSibling) {
        tbody.insertBefore(newRow, referenceRow.nextSibling);
      } else {
        tbody.appendChild(newRow);
      }
    }
  }

  function deleteRow(row) {
    if (!row || !row.parentNode) return;
    const tbody = row.parentNode;
    tbody.removeChild(row);
  }

  function insertColumn(referenceCell, position) {
    if (!referenceCell) return;

    const headerRow = referenceCell.parentElement;
    if (!headerRow || headerRow.parentElement.tagName.toLowerCase() !== 'thead') return;

    const thead = headerRow.parentElement;
    const table = thead.parentElement;
    if (!table || table.tagName.toLowerCase() !== 'table') return;

    const headerCells = Array.from(headerRow.children);
    const referenceIndex = headerCells.indexOf(referenceCell);
    if (referenceIndex === -1) return;

    let insertIndex = referenceIndex;
    if (position === 'right') {
      insertIndex = referenceIndex + 1;
    }

    const newHeaderCell = document.createElement('th');
    newHeaderCell.textContent = '';
    if (insertIndex >= headerCells.length) {
      headerRow.appendChild(newHeaderCell);
    } else {
      headerRow.insertBefore(newHeaderCell, headerCells[insertIndex]);
    }

    const tbodies = table.querySelectorAll('tbody');
    tbodies.forEach((tbody) => {
      const bodyRows = Array.from(tbody.rows);
      bodyRows.forEach((row) => {
        const cells = Array.from(row.children);
        const newCell = document.createElement('td');
        newCell.textContent = '';
        if (insertIndex >= cells.length) {
          row.appendChild(newCell);
        } else {
          row.insertBefore(newCell, cells[insertIndex]);
        }
      });
    });
  }

  function deleteColumn(referenceCell) {
    if (!referenceCell) return;

    const headerRow = referenceCell.parentElement;
    if (!headerRow || headerRow.parentElement.tagName.toLowerCase() !== 'thead') return;

    const thead = headerRow.parentElement;
    const table = thead.parentElement;
    if (!table || table.tagName.toLowerCase() !== 'table') return;

    const headerCells = Array.from(headerRow.children);
    const referenceIndex = headerCells.indexOf(referenceCell);
    if (referenceIndex === -1) return;

    if (headerCells[referenceIndex]) {
      headerRow.removeChild(headerCells[referenceIndex]);
    }

    const tbodies = table.querySelectorAll('tbody');
    tbodies.forEach((tbody) => {
      const bodyRows = Array.from(tbody.rows);
      bodyRows.forEach((row) => {
        const cells = Array.from(row.children);
        if (cells[referenceIndex]) {
          row.removeChild(cells[referenceIndex]);
        }
      });
    });
  }

  function selectRow(row) {
    if (!row) return;
    const table = row.closest('table');
    if (!table) return;
    const cells = table.querySelectorAll('th, td');
    cells.forEach((cell) => cell.classList.remove('selected'));
    const rowCells = row.querySelectorAll('td, th');
    rowCells.forEach((cell) => cell.classList.add('selected'));
  }

  function selectColumn(headerCell) {
    if (!headerCell) return;

    const headerRow = headerCell.parentElement;
    if (!headerRow || headerRow.parentElement.tagName.toLowerCase() !== 'thead') return;

    const thead = headerRow.parentElement;
    const table = thead.parentElement;
    if (!table || table.tagName.toLowerCase() !== 'table') return;

    const headerCells = Array.from(headerRow.children);
    const referenceIndex = headerCells.indexOf(headerCell);
    if (referenceIndex === -1) return;

    const allCells = table.querySelectorAll('th, td');
    allCells.forEach((cell) => cell.classList.remove('selected'));

    if (headerCells[referenceIndex]) {
      headerCells[referenceIndex].classList.add('selected');
    }

    const tbodies = table.querySelectorAll('tbody');
    tbodies.forEach((tbody) => {
      const bodyRows = Array.from(tbody.rows);
      bodyRows.forEach((row) => {
        const cells = Array.from(row.children);
        if (cells[referenceIndex]) {
          cells[referenceIndex].classList.add('selected');
        }
      });
    });
  }

  function buildMenu() {
    clearMenu();
    if (!currentCell) return;

    if (isHeaderCell) {
      const insertColLeftItem = createMenuItem(
        'Insert Col Left',
        'menu-item-insert-col-left',
        () => {
          insertColumn(currentCell, 'left');
          hideMenu();
        }
      );

      const insertColRightItem = createMenuItem(
        'Insert Col Right',
        'menu-item-insert-col-right',
        () => {
          insertColumn(currentCell, 'right');
          hideMenu();
        }
      );

      const deleteColItem = createMenuItem(
        'Delete Col',
        'menu-item-delete-col',
        () => {
          deleteColumn(currentCell);
          hideMenu();
        }
      );

      const selectColItem = createMenuItem(
        'Select Col',
        'menu-item-select-col',
        () => {
          selectColumn(currentCell);
          hideMenu();
        }
      );

      menuElement.appendChild(insertColLeftItem);
      menuElement.appendChild(insertColRightItem);
      menuElement.appendChild(deleteColItem);
      menuElement.appendChild(selectColItem);
    } else if (currentRow) {
      const insertAboveItem = createMenuItem(
        'Insert Row Above',
        'menu-item-insert-row-above',
        () => {
          insertRow(currentRow, 'above');
          hideMenu();
        }
      );

      const insertBelowItem = createMenuItem(
        'Insert Row Below',
        'menu-item-insert-row-below',
        () => {
          insertRow(currentRow, 'below');
          hideMenu();
        }
      );

      const deleteRowItem = createMenuItem(
        'Delete Row',
        'menu-item-delete-row',
        () => {
          deleteRow(currentRow);
          hideMenu();
        }
      );

      const selectRowItem = createMenuItem(
        'Select Row',
        'menu-item-select-row',
        () => {
          selectRow(currentRow);
          hideMenu();
        }
      );

      menuElement.appendChild(insertAboveItem);
      menuElement.appendChild(insertBelowItem);
      menuElement.appendChild(deleteRowItem);
      menuElement.appendChild(selectRowItem);
    }
  }

  function showMenu(event) {
    event.preventDefault();

    const target = event.target;
    if (!(target instanceof HTMLElement)) {
      return;
    }

    const headerCell = target.closest('th');
    const dataCell = target.closest('td');

    if (!headerCell && !dataCell) {
      hideMenu();
      return;
    }

    if (headerCell) {
      const row = headerCell.parentElement;
      const section = row ? row.parentElement : null;
      if (!row || !section || section.tagName.toLowerCase() !== 'thead') {
        hideMenu();
        return;
      }
      currentCell = headerCell;
      currentRow = null;
      isHeaderCell = true;
    } else if (dataCell) {
      const row = dataCell.parentElement;
      const tbody = row ? row.parentParent : null;

      if (!dataCell || !row || !tbody || tbody.tagName.toLowerCase() !== 'tbody') {
        hideMenu();
        return;
      }

      currentRow = row;
      currentCell = dataCell;
      isHeaderCell = false;
    }

    buildMenu();

    const { clientX, clientY } = event;
    menuElement.style.left = `${clientX}px`;
    menuElement.style.top = `${clientY}px`;
    menuElement.style.display = 'block';
  }

  function hideMenu() {
    if (menuElement.style.display !== 'none') {
      menuElement.style.display = 'none';
      clearMenu();
      currentRow = null;
      currentCell = null;
      isHeaderCell = false;
    }
  }

  targetElement.addEventListener('contextmenu', showMenu);

  document.addEventListener('click', (event) => {
    if (!menuElement.contains(event.target)) {
      hideMenu();
    } else {
      hideMenu();
    }
  });

  window.addEventListener('resize', hideMenu);
  window.addEventListener('scroll', hideMenu);
}
```
# task-7 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: accessibility\ndescription: Audit and improve web accessibility following WCAG 2.2 guidelines. Use when asked to \"improve accessibility\", \"a11y audit\", \"WCAG compliance\", \"screen reader support\", \"keyboard navigation\", or \"make accessible\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.1\"\n---\n\n# Accessibility (a11y)\n\nComprehensive accessibility guidelines based on WCAG 2.2 and Lighthouse accessibility audits. Goal: make content usable by everyone, including people with disabilities.\n\n## WCAG Principles: POUR\n\n| Principle | Description |\n|-----------|-------------|\n| **P**erceivable | Content can be perceived through different senses |\n| **O**perable | Interface can be operated by all users |\n| **U**nderstandable | Content and interface are understandable |\n| **R**obust | Content works with assistive technologies |\n\n## Conformance levels\n\n| Level | Requirement | Target |\n|-------|-------------|--------|\n| **A** | Minimum accessibility | Must pass |\n| **AA** | Standard compliance | Should pass (legal requirement in many jurisdictions) |\n| **AAA** | Enhanced accessibility | Nice to have |\n\n---\n\n## Perceivable\n\n### Text alternatives (1.1)\n\n**Images require alt text:**\n```html\n<!-- ❌ Missing alt -->\n<img src=\"chart.png\">\n\n<!-- ✅ Descriptive alt -->\n<img src=\"chart.png\" alt=\"Bar chart showing 40% increase in Q3 sales\">\n\n<!-- ✅ Decorative image (empty alt) -->\n<img src=\"decorative-border.png\" alt=\"\" role=\"presentation\">\n\n<!-- ✅ Complex image with longer description -->\n<figure>\n  <img src=\"infographic.png\" alt=\"2024 market trends infographic\" \n       aria-describedby=\"infographic-desc\">\n  <figcaption id=\"infographic-desc\">\n    <!-- Detailed description -->\n  </figcaption>\n</figure>\n```\n\n**Icon buttons need accessible names:**\n```html\n<!-- ❌ No accessible name -->\n<button><svg><!-- menu icon --></svg></button>\n\n<!-- ✅ Using aria-label -->\n<button aria-label=\"Open menu\">\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n</button>\n\n<!-- ✅ Using visually hidden text -->\n<button>\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n  <span class=\"visually-hidden\">Open menu</span>\n</button>\n```\n\n**Visually hidden class:**\n```css\n.visually-hidden {\n  position: absolute;\n  width: 1px;\n  height: 1px;\n  padding: 0;\n  margin: -1px;\n  overflow: hidden;\n  clip: rect(0, 0, 0, 0);\n  white-space: nowrap;\n  border: 0;\n}\n```\n\n### Color contrast (1.4.3, 1.4.6)\n\n| Text Size | AA minimum | AAA enhanced |\n|-----------|------------|--------------|\n| Normal text (< 18px / < 14px bold) | 4.5:1 | 7:1 |\n| Large text (≥ 18px / ≥ 14px bold) | 3:1 | 4.5:1 |\n| UI components & graphics | 3:1 | 3:1 |\n\n```css\n/* ❌ Low contrast (2.5:1) */\n.low-contrast {\n  color: #999;\n  background: #fff;\n}\n\n/* ✅ Sufficient contrast (7:1) */\n.high-contrast {\n  color: #333;\n  background: #fff;\n}\n\n/* ✅ Focus states need contrast too */\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n```\n\n**Don't rely on color alone:**\n```html\n<!-- ❌ Only color indicates error -->\n<input class=\"error-border\">\n<style>.error-border { border-color: red; }</style>\n\n<!-- ✅ Color + icon + text -->\n<div class=\"field-error\">\n  <input aria-invalid=\"true\" aria-describedby=\"email-error\">\n  <span id=\"email-error\" class=\"error-message\">\n    <svg aria-hidden=\"true\"><!-- error icon --></svg>\n    Please enter a valid email address\n  </span>\n</div>\n```\n\n### Media alternatives (1.2)\n\n```html\n<!-- Video with captions -->\n<video controls>\n  <source src=\"video.mp4\" type=\"video/mp4\">\n  <track kind=\"captions\" src=\"captions.vtt\" srclang=\"en\" label=\"English\" default>\n  <track kind=\"descriptions\" src=\"descriptions.vtt\" srclang=\"en\" label=\"Descriptions\">\n</video>\n\n<!-- Audio with transcript -->\n<audio controls>\n  <source src=\"podcast.mp3\" type=\"audio/mp3\">\n</audio>\n<details>\n  <summary>Transcript</summary>\n  <p>Full transcript text...</p>\n</details>\n```\n\n---\n\n## Operable\n\n### Keyboard accessible (2.1)\n\n**All functionality must be keyboard accessible:**\n```javascript\n// ❌ Only handles click\nelement.addEventListener('click', handleAction);\n\n// ✅ Handles both click and keyboard\nelement.addEventListener('click', handleAction);\nelement.addEventListener('keydown', (e) => {\n  if (e.key === 'Enter' || e.key === ' ') {\n    e.preventDefault();\n    handleAction();\n  }\n});\n```\n\n**No keyboard traps.** Users must be able to Tab into and out of every component. Use the [modal focus trap pattern](references/A11Y-PATTERNS.md#modal-focus-trap) for dialogs—the native `<dialog>` element handles this automatically.\n\n### Focus visible (2.4.7)\n\n```css\n/* ❌ Never remove focus outlines */\n*:focus { outline: none; }\n\n/* ✅ Use :focus-visible for keyboard-only focus */\n:focus {\n  outline: none;\n}\n\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n\n/* ✅ Or custom focus styles */\nbutton:focus-visible {\n  box-shadow: 0 0 0 3px rgba(0, 95, 204, 0.5);\n}\n```\n\n### Focus not obscured (2.4.11) — new in 2.2\n\nWhen an element receives keyboard focus, it must not be entirely hidden by other author-created content such as sticky headers, footers, or overlapping panels. At Level AAA (2.4.12), no part of the focused element may be hidden.\n\n```css\n/* ✅ Account for sticky headers when scrolling to focused elements */\n:target {\n  scroll-margin-top: 80px;\n}\n\n/* ✅ Ensure focused items clear fixed/sticky bars */\n:focus {\n  scroll-margin-top: 80px;\n  scroll-margin-bottom: 60px;\n}\n```\n\n### Skip links (2.4.1)\n\nProvide a skip link so keyboard users can bypass repetitive navigation. See the [skip link pattern](references/A11Y-PATTERNS.md#skip-link) for full markup and styles.\n\n### Target size (2.5.8) — new in 2.2\n\nInteractive targets must be at least **24 × 24 CSS pixels** (AA). Exceptions: inline text links, elements where the browser controls the size, and targets where a 24px circle centered on the bounding box does not overlap another target.\n\n```css\n/* ✅ Minimum target size */\nbutton,\n[role=\"button\"],\ninput[type=\"checkbox\"] + label,\ninput[type=\"radio\"] + label {\n  min-width: 24px;\n  min-height: 24px;\n}\n\n/* ✅ Comfortable target size (recommended 44×44) */\n.touch-target {\n  min-width: 44px;\n  min-height: 44px;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n}\n```\n\n### Dragging movements (2.5.7) — new in 2.2\n\nAny action that requires dragging must have a single-pointer alternative (e.g., buttons, inputs). See the [dragging movements pattern](references/A11Y-PATTERNS.md#dragging-movements) for a sortable-list example.\n\n### Timing (2.2)\n\n```javascript\n// Allow users to extend time limits\nfunction showSessionWarning() {\n  const modal = createModal({\n    title: 'Session Expiring',\n    content: 'Your session will expire in 2 minutes.',\n    actions: [\n      { label: 'Extend session', action: extendSession },\n      { label: 'Log out', action: logout }\n    ],\n    timeout: 120000\n  });\n}\n```\n\n### Motion (2.3)\n\n```css\n/* Respect reduced motion preference */\n@media (prefers-reduced-motion: reduce) {\n  *,\n  *::before,\n  *::after {\n    animation-duration: 0.01ms !important;\n    animation-iteration-count: 1 !important;\n    transition-duration: 0.01ms !important;\n    scroll-behavior: auto !important;\n  }\n}\n```\n\n---\n\n## Understandable\n\n### Page language (3.1.1)\n\n```html\n<!-- ❌ No language specified -->\n<html>\n\n<!-- ✅ Language specified -->\n<html lang=\"en\">\n\n<!-- ✅ Language changes within page -->\n<p>The French word for hello is <span lang=\"fr\">bonjour</span>.</p>\n```\n\n### Consistent navigation (3.2.3)\n\n```html\n<!-- Navigation should be consistent across pages -->\n<nav aria-label=\"Main\">\n  <ul>\n    <li><a href=\"/\" aria-current=\"page\">Home</a></li>\n    <li><a href=\"/products\">Products</a></li>\n    <li><a href=\"/about\">About</a></li>\n  </ul>\n</nav>\n```\n\n### Consistent help (3.2.6) — new in 2.2\n\nIf a help mechanism (contact info, chat widget, FAQ link, self-help option) is repeated across multiple pages, it must appear in the **same relative order** each time. Users who rely on consistent placement shouldn't have to hunt for help on every page.\n\n### Form labels (3.3.2)\n\nEvery input needs a programmatically associated label. See the [form labels pattern](references/A11Y-PATTERNS.md#form-labels) for explicit, implicit, and instructional examples.\n\n### Error handling (3.3.1, 3.3.3)\n\nAnnounce errors to screen readers with `role=\"alert\"` or `aria-live`, set `aria-invalid=\"true\"` on invalid fields, and focus the first error on submit. See the [error handling pattern](references/A11Y-PATTERNS.md#error-handling) for full markup and JS.\n\n### Redundant entry (3.3.7) — new in 2.2\n\nDon't force users to re-enter information they already provided in the same session. Auto-populate from earlier steps, or let users select from previously entered values. Exceptions: security re-confirmation and content that has expired.\n\n```html\n<!-- ✅ Auto-fill shipping address from billing -->\n<fieldset>\n  <legend>Shipping address</legend>\n  <label>\n    <input type=\"checkbox\" id=\"same-as-billing\" checked>\n    Same as billing address\n  </label>\n  <!-- Fields auto-populated when checked -->\n</fieldset>\n```\n\n### Accessible authentication (3.3.8) — new in 2.2\n\nLogin flows must not rely on cognitive function tests (e.g., remembering a password, solving a puzzle) unless at least one of:\n- A copy-paste or autofill mechanism is available\n- An alternative method exists (e.g., passkey, SSO, email link)\n- The test uses object recognition or personal content (AA only; AAA removes this exception)\n\n```html\n<!-- ✅ Allow paste in password fields -->\n<input type=\"password\" id=\"password\" autocomplete=\"current-password\">\n\n<!-- ✅ Offer passwordless alternatives -->\n<button type=\"button\">Sign in with passkey</button>\n<button type=\"button\">Email me a login link</button>\n```\n\n---\n\n## Robust\n\n### ARIA usage (4.1.2)\n\n**Prefer native elements:**\n```html\n<!-- ❌ ARIA role on div -->\n<div role=\"button\" tabindex=\"0\">Click me</div>\n\n<!-- ✅ Native button -->\n<button>Click me</button>\n\n<!-- ❌ ARIA checkbox -->\n<div role=\"checkbox\" aria-checked=\"false\">Option</div>\n\n<!-- ✅ Native checkbox -->\n<label><input type=\"checkbox\"> Option</label>\n```\n\n**When ARIA is needed,** use the correct roles and states. See the [ARIA tabs pattern](references/A11Y-PATTERNS.md#aria-tabs) for a complete tablist example.\n\n### Live regions (4.1.3)\n\nUse `aria-live` regions to announce dynamic content changes without moving focus. See the [live regions pattern](references/A11Y-PATTERNS.md#live-regions-and-notifications) for markup and a `showNotification()` helper.\n\n---\n\n## Testing checklist\n\n### Automated testing\n```bash\n# Lighthouse accessibility audit\nnpx lighthouse https://example.com --only-categories=accessibility\n\n# axe-core\nnpm install @axe-core/cli -g\naxe https://example.com\n```\n\n### Manual testing\n\n- [ ] **Keyboard navigation:** Tab through entire page, use Enter/Space to activate\n- [ ] **Screen reader:** Test with VoiceOver (Mac), NVDA (Windows), or TalkBack (Android)\n- [ ] **Zoom:** Content usable at 200% zoom\n- [ ] **High contrast:** Test with Windows High Contrast Mode\n- [ ] **Reduced motion:** Test with `prefers-reduced-motion: reduce`\n- [ ] **Focus order:** Logical and follows visual order\n- [ ] **Target size:** Interactive elements meet 24×24px minimum\n\nSee the [screen reader commands reference](references/A11Y-PATTERNS.md#screen-reader-commands) for VoiceOver and NVDA shortcuts.\n\n---\n\n## Common issues by impact\n\n### Critical (fix immediately)\n1. Missing form labels\n2. Missing image alt text\n3. Insufficient color contrast\n4. Keyboard traps\n5. No focus indicators\n\n### Serious (fix before launch)\n1. Missing page language\n2. Missing heading structure\n3. Non-descriptive link text\n4. Auto-playing media\n5. Missing skip links\n\n### Moderate (fix soon)\n1. Missing ARIA labels on icons\n2. Inconsistent navigation\n3. Missing error identification\n4. Timing without controls\n5. Missing landmark regions\n\n## References\n\n- [WCAG 2.2 Quick Reference](https://www.w3.org/WAI/WCAG22/quickref/)\n- [WAI-ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/)\n- [Deque axe Rules](https://dequeuniversity.com/rules/axe/)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n- [WCAG criteria reference](references/WCAG.md)\n- [Accessibility code patterns](references/A11Y-PATTERNS.md)\n\n"
    },
    {
      "role": "user",
      "content": "```common/key.js\nexport function initTableKeyboardNavigation(tableElement) {\n  if (!tableElement) return;\n\n  function getAllCells() {\n    return tableElement.querySelectorAll('th, td');\n  }\n\n  function getFirstCell() {\n    return tableElement.querySelector('tr:first-child > th:first-child, tr:first-child > td:first-child');\n  }\n\n  function getLastCell() {\n    const rows = tableElement.querySelectorAll('tr');\n    if (!rows.length) return null;\n    const lastRow = rows[rows.length - 1];\n    const cells = lastRow.querySelectorAll('th, td');\n    if (!cells.length) return null;\n    return cells[cells.length - 1];\n  }\n\n  function getSelectedCell() {\n    return tableElement.querySelector('.selected');\n  }\n\n  function selectCell(cell) {\n    if (!cell) return;\n    const previouslySelected = getSelectedCell();\n    if (previouslySelected && previouslySelected !== cell) {\n      previouslySelected.classList.remove('selected');\n    }\n    cell.classList.add('selected');\n    cell.focus?.();\n  }\n\n  function handleArrowNavigation(event) {\n    const { key } = event;\n    const arrowKeys = ['ArrowUp', 'ArrowDown', 'ArrowLeft', 'ArrowRight'];\n    if (!arrowKeys.includes(key)) return;\n\n    const cells = Array.from(getAllCells());\n    if (cells.length === 0) return;\n\n    let current = getSelectedCell();\n    if (!current) {\n      event.preventDefault();\n      selectCell(getFirstCell());\n      return;\n    }\n\n    const currentRow = current.parentElement;\n    if (!currentRow) return;\n\n    const currentRowCells = Array.from(currentRow.querySelectorAll('th, td'));\n    const colIndex = currentRowCells.indexOf(current);\n    if (colIndex === -1) return;\n\n    let targetCell = null;\n\n    if (key === 'ArrowLeft') {\n      if (colIndex > 0) {\n        targetCell = currentRowCells[colIndex - 1];\n      }\n    } else if (key === 'ArrowRight') {\n      if (colIndex < currentRowCells.length - 1) {\n        targetCell = currentRowCells[colIndex + 1];\n      }\n    } else if (key === 'ArrowUp' || key === 'ArrowDown') {\n      const allRows = Array.from(tableElement.querySelectorAll('tr'));\n      const rowIndex = allRows.indexOf(currentRow);\n      if (rowIndex === -1) return;\n\n      if (key === 'ArrowUp' && rowIndex > 0) {\n        const prevRow = allRows[rowIndex - 1];\n        const prevRowCells = Array.from(prevRow.querySelectorAll('th, td'));\n        targetCell = prevRowCells[colIndex] || prevRowCells[prevRowCells.length - 1] || null;\n      } else if (key === 'ArrowDown' && rowIndex < allRows.length - 1) {\n        const nextRow = allRows[rowIndex + 1];\n        const nextRowCells = Array.from(nextRow.querySelectorAll('th, td'));\n        targetCell = nextRowCells[colIndex] || nextRowCells[nextRowCells.length - 1] || null;\n      }\n    }\n\n    if (targetCell) {\n      event.preventDefault();\n      selectCell(targetCell);\n    }\n  }\n\n  function handleTabNavigation(event) {\n    if (event.key !== 'Tab') return;\n\n    const cells = Array.from(getAllCells());\n    if (cells.length === 0) return;\n\n    let current = getSelectedCell();\n\n    // If no selected cell, set to first cell on Tab or Shift+Tab\n    if (!current) {\n      event.preventDefault();\n      selectCell(getFirstCell());\n      return;\n    }\n\n    const currentRow = current.parentElement;\n    if (!currentRow) return;\n\n    const rows = Array.from(tableElement.querySelectorAll('tr'));\n    const rowIndex = rows.indexOf(currentRow);\n    if (rowIndex === -1) return;\n\n    const rowCells = Array.from(currentRow.querySelectorAll('th, td'));\n    const colIndex = rowCells.indexOf(current);\n    if (colIndex === -1) return;\n\n    let targetCell = null;\n\n    if (!event.shiftKey) {\n      // Tab: move forward\n      if (colIndex < rowCells.length - 1) {\n        targetCell = rowCells[colIndex + 1];\n      } else {\n        // Move to first cell of next row if exists, else wrap to first cell of table\n        if (rowIndex < rows.length - 1) {\n          const nextRow = rows[rowIndex + 1];\n          const nextRowCells = Array.from(nextRow.querySelectorAll('th, td'));\n          targetCell = nextRowCells[0] || getFirstCell();\n        } else {\n          targetCell = getFirstCell();\n        }\n      }\n    } else {\n      // Shift+Tab: move backward\n      if (colIndex > 0) {\n        targetCell = rowCells[colIndex - 1];\n      } else {\n        // Move to last cell of previous row if exists, else wrap to last cell of table\n        if (rowIndex > 0) {\n          const prevRow = rows[rowIndex - 1];\n          const prevRowCells = Array.from(prevRow.querySelectorAll('th, td'));\n          targetCell = prevRowCells[prevRowCells.length - 1] || getLastCell();\n        } else {\n          targetCell = getLastCell();\n        }\n      }\n    }\n\n    if (targetCell) {\n      event.preventDefault();\n      selectCell(targetCell);\n    }\n  }\n\n  document.addEventListener('keydown', handleArrowNavigation);\n  document.addEventListener('keydown', handleTabNavigation);\n}\n``````common/menu.js\nexport function initContextMenu(targetElement, menuElement) {\n  let currentRow = null;\n  let currentCell = null;\n  let isHeaderCell = false;\n\n  function clearMenu() {\n    while (menuElement.firstChild) {\n      menuElement.removeChild(menuElement.firstChild);\n    }\n  }\n\n  function createMenuItem(label, className, onClick) {\n    const item = document.createElement('div');\n    item.textContent = label;\n    item.className = className;\n    item.addEventListener('click', (event) => {\n      event.stopPropagation();\n      onClick();\n    });\n    return item;\n  }\n\n  function insertRow(referenceRow, position) {\n    if (!referenceRow || !referenceRow.parentNode) return;\n    const tbody = referenceRow.parentNode;\n    const newRow = referenceRow.cloneNode(true);\n    const cells = newRow.querySelectorAll('td');\n    cells.forEach((cell) => {\n      cell.textContent = '';\n    });\n    if (position === 'above') {\n      tbody.insertBefore(newRow, referenceRow);\n    } else if (position === 'below') {\n      if (referenceRow.nextSibling) {\n        tbody.insertBefore(newRow, referenceRow.nextSibling);\n      } else {\n        tbody.appendChild(newRow);\n      }\n    }\n  }\n\n  function deleteRow(row) {\n    if (!row || !row.parentNode) return;\n    const tbody = row.parentNode;\n    tbody.removeChild(row);\n  }\n\n  function insertColumn(referenceCell, position) {\n    if (!referenceCell) return;\n\n    const headerRow = referenceCell.parentElement;\n    if (!headerRow || headerRow.parentElement.tagName.toLowerCase() !== 'thead') return;\n\n    const thead = headerRow.parentElement;\n    const table = thead.parentElement;\n    if (!table || table.tagName.toLowerCase() !== 'table') return;\n\n    const headerCells = Array.from(headerRow.children);\n    const referenceIndex = headerCells.indexOf(referenceCell);\n    if (referenceIndex === -1) return;\n\n    let insertIndex = referenceIndex;\n    if (position === 'right') {\n      insertIndex = referenceIndex + 1;\n    }\n\n    const newHeaderCell = document.createElement('th');\n    newHeaderCell.textContent = '';\n    if (insertIndex >= headerCells.length) {\n      headerRow.appendChild(newHeaderCell);\n    } else {\n      headerRow.insertBefore(newHeaderCell, headerCells[insertIndex]);\n    }\n\n    const tbodies = table.querySelectorAll('tbody');\n    tbodies.forEach((tbody) => {\n      const bodyRows = Array.from(tbody.rows);\n      bodyRows.forEach((row) => {\n        const cells = Array.from(row.children);\n        const newCell = document.createElement('td');\n        newCell.textContent = '';\n        if (insertIndex >= cells.length) {\n          row.appendChild(newCell);\n        } else {\n          row.insertBefore(newCell, cells[insertIndex]);\n        }\n      });\n    });\n  }\n\n  function deleteColumn(referenceCell) {\n    if (!referenceCell) return;\n\n    const headerRow = referenceCell.parentElement;\n    if (!headerRow || headerRow.parentElement.tagName.toLowerCase() !== 'thead') return;\n\n    const thead = headerRow.parentElement;\n    const table = thead.parentElement;\n    if (!table || table.tagName.toLowerCase() !== 'table') return;\n\n    const headerCells = Array.from(headerRow.children);\n    const referenceIndex = headerCells.indexOf(referenceCell);\n    if (referenceIndex === -1) return;\n\n    if (headerCells[referenceIndex]) {\n      headerRow.removeChild(headerCells[referenceIndex]);\n    }\n\n    const tbodies = table.querySelectorAll('tbody');\n    tbodies.forEach((tbody) => {\n      const bodyRows = Array.from(tbody.rows);\n      bodyRows.forEach((row) => {\n        const cells = Array.from(row.children);\n        if (cells[referenceIndex]) {\n          row.removeChild(cells[referenceIndex]);\n        }\n      });\n    });\n  }\n\n  function selectRow(row) {\n    if (!row) return;\n    const table = row.closest('table');\n    if (!table) return;\n    const cells = table.querySelectorAll('th, td');\n    cells.forEach((cell) => cell.classList.remove('selected'));\n    const rowCells = row.querySelectorAll('td, th');\n    rowCells.forEach((cell) => cell.classList.add('selected'));\n  }\n\n  function selectColumn(headerCell) {\n    if (!headerCell) return;\n\n    const headerRow = headerCell.parentElement;\n    if (!headerRow || headerRow.parentElement.tagName.toLowerCase() !== 'thead') return;\n\n    const thead = headerRow.parentElement;\n    const table = thead.parentElement;\n    if (!table || table.tagName.toLowerCase() !== 'table') return;\n\n    const headerCells = Array.from(headerRow.children);\n    const referenceIndex = headerCells.indexOf(headerCell);\n    if (referenceIndex === -1) return;\n\n    const allCells = table.querySelectorAll('th, td');\n    allCells.forEach((cell) => cell.classList.remove('selected'));\n\n    if (headerCells[referenceIndex]) {\n      headerCells[referenceIndex].classList.add('selected');\n    }\n\n    const tbodies = table.querySelectorAll('tbody');\n    tbodies.forEach((tbody) => {\n      const bodyRows = Array.from(tbody.rows);\n      bodyRows.forEach((row) => {\n        const cells = Array.from(row.children);\n        if (cells[referenceIndex]) {\n          cells[referenceIndex].classList.add('selected');\n        }\n      });\n    });\n  }\n\n  function buildMenu() {\n    clearMenu();\n    if (!currentCell) return;\n\n    if (isHeaderCell) {\n      const insertColLeftItem = createMenuItem(\n        'Insert Col Left',\n        'menu-item-insert-col-left',\n        () => {\n          insertColumn(currentCell, 'left');\n          hideMenu();\n        }\n      );\n\n      const insertColRightItem = createMenuItem(\n        'Insert Col Right',\n        'menu-item-insert-col-right',\n        () => {\n          insertColumn(currentCell, 'right');\n          hideMenu();\n        }\n      );\n\n      const deleteColItem = createMenuItem(\n        'Delete Col',\n        'menu-item-delete-col',\n        () => {\n          deleteColumn(currentCell);\n          hideMenu();\n        }\n      );\n\n      const selectColItem = createMenuItem(\n        'Select Col',\n        'menu-item-select-col',\n        () => {\n          selectColumn(currentCell);\n          hideMenu();\n        }\n      );\n\n      menuElement.appendChild(insertColLeftItem);\n      menuElement.appendChild(insertColRightItem);\n      menuElement.appendChild(deleteColItem);\n      menuElement.appendChild(selectColItem);\n    } else if (currentRow) {\n      const insertAboveItem = createMenuItem(\n        'Insert Row Above',\n        'menu-item-insert-row-above',\n        () => {\n          insertRow(currentRow, 'above');\n          hideMenu();\n        }\n      );\n\n      const insertBelowItem = createMenuItem(\n        'Insert Row Below',\n        'menu-item-insert-row-below',\n        () => {\n          insertRow(currentRow, 'below');\n          hideMenu();\n        }\n      );\n\n      const deleteRowItem = createMenuItem(\n        'Delete Row',\n        'menu-item-delete-row',\n        () => {\n          deleteRow(currentRow);\n          hideMenu();\n        }\n      );\n\n      const selectRowItem = createMenuItem(\n        'Select Row',\n        'menu-item-select-row',\n        () => {\n          selectRow(currentRow);\n          hideMenu();\n        }\n      );\n\n      menuElement.appendChild(insertAboveItem);\n      menuElement.appendChild(insertBelowItem);\n      menuElement.appendChild(deleteRowItem);\n      menuElement.appendChild(selectRowItem);\n    }\n  }\n\n  function showMenu(event) {\n    event.preventDefault();\n\n    const target = event.target;\n    if (!(target instanceof HTMLElement)) {\n      return;\n    }\n\n    const headerCell = target.closest('th');\n    const dataCell = target.closest('td');\n\n    if (!headerCell && !dataCell) {\n      hideMenu();\n      return;\n    }\n\n    if (headerCell) {\n      const row = headerCell.parentElement;\n      const section = row ? row.parentElement : null;\n      if (!row || !section || section.tagName.toLowerCase() !== 'thead') {\n        hideMenu();\n        return;\n      }\n      currentCell = headerCell;\n      currentRow = null;\n      isHeaderCell = true;\n    } else if (dataCell) {\n      const row = dataCell.parentElement;\n      const tbody = row ? row.parentParent : null;\n\n      if (!dataCell || !row || !tbody || tbody.tagName.toLowerCase() !== 'tbody') {\n        hideMenu();\n        return;\n      }\n\n      currentRow = row;\n      currentCell = dataCell;\n      isHeaderCell = false;\n    }\n\n    buildMenu();\n\n    const { clientX, clientY } = event;\n    menuElement.style.left = `${clientX}px`;\n    menuElement.style.top = `${clientY}px`;\n    menuElement.style.display = 'block';\n  }\n\n  function hideMenu() {\n    if (menuElement.style.display !== 'none') {\n      menuElement.style.display = 'none';\n      clearMenu();\n      currentRow = null;\n      currentCell = null;\n      isHeaderCell = false;\n    }\n  }\n\n  targetElement.addEventListener('contextmenu', showMenu);\n\n  document.addEventListener('click', (event) => {\n    if (!menuElement.contains(event.target)) {\n      hideMenu();\n    } else {\n      hideMenu();\n    }\n  });\n\n  window.addEventListener('resize', hideMenu);\n  window.addEventListener('scroll', hideMenu);\n}\n``````common/table.js\nexport function initTableSelection(tableElement) {\n  if (!tableElement) return;\n\n  tableElement.addEventListener('click', (event) => {\n    const target = event.target;\n    if (!(target instanceof HTMLElement)) return;\n\n    const cell = target.closest('td, th');\n    if (!cell || !tableElement.contains(cell)) return;\n\n    const previouslySelected = tableElement.querySelector('.selected');\n    if (previouslySelected && previouslySelected !== cell) {\n      previouslySelected.classList.remove('selected');\n    }\n\n    cell.classList.add('selected');\n  });\n}\n``````index.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nbody {\n  margin: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n}\n\n.table {\n  border-collapse: collapse;\n  width: 100%;\n}\n\n.table th,\n.table td {\n  box-sizing: border-box;\n  border: 1px solid #000;\n  padding: 8px;\n  text-align: left;\n}\n\n.menu {\n  position: absolute;\n  min-width: 100px;\n  min-height: 100px;\n  background-color: #fff;\n  border: 1px solid #000;\n  box-shadow: 0 2px 6px rgba(0, 0, 0, 0.2);\n  display: none;\n  z-index: 1000;\n}\n\n.table .selected {\n  outline: 2px solid blue;\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Table Page</title>\n  <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n  <table class=\"table\">\n    <thead>\n      <tr>\n        <th tabindex=\"0\">cell 1 1</th>\n        <th tabindex=\"0\">cell 1 2</th>\n        <th tabindex=\"0\">cell 1 3</th>\n      </tr>\n    </thead>\n    <tbody>\n      <tr>\n        <td tabindex=\"0\">cell 2 1</td>\n        <td tabindex=\"0\">cell 2 2</td>\n        <td tabindex=\"0\">cell 2 3</td>\n      </tr>\n      <tr>\n        <td tabindex=\"0\">cell 3 1</td>\n        <td tabindex=\"0\">cell 3 2</td>\n        <td tabindex=\"0\">cell 3 3</td>\n      </tr>\n    </tbody>\n  </table>\n  <div class=\"menu\" id=\"context-menu\"></div>\n  <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n``````index.js\nimport { initContextMenu } from './common/menu.js';\nimport { initTableSelection } from './common/table.js';\nimport { initTableKeyboardNavigation } from './common/key.js';\n\nconsole.log('index.js ES module loaded');\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const table = document.querySelector('.table');\n  const menu = document.getElementById('context-menu');\n  if (table && menu) {\n    initContextMenu(table, menu);\n    initTableSelection(table);\n    initTableKeyboardNavigation(table);\n  }\n});\n```Add menu item 'Select Row' (class menu-item-select-row) for body cell. Add menu item 'Select Col' (class menu-item-select-col) for header cell. Press 'Cmd+A'(windows 'Ctrl+A') to select all cells. Press Escape key to unselect the selected cells. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/key.js,common/menu.js,common/table.js,index.css,index.html,index.js for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/table@0.0.1 test\n> npx @web-bench/test-util 7\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec \nRunning 37 tests using 9 workers\n  1) [chromium] › test/task-1.spec.js:27:1 › .menu show/hide(from table click) ─────────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator:  locator('.menu')\n    Expected: visible\n    Received: hidden\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for locator('.menu')\n        9 × locator resolved to <div class=\"menu\" id=\"context-menu\"></div>\n          - unexpected value \"hidden\"\n      29 |\n      30 |   await page.locator('.table').click({ button: 'right' })\n    > 31 |   await expect(page.locator('.menu')).toBeVisible()\n         |                                       ^\n      32 |\n      33 |   await page.locator('.table').click({ position: { x: 0, y: 0 } })\n      34 |   await expect(page.locator('.menu')).toBeHidden()\n        at ./task-1.spec.js:31:39\n    Error Context: test-results/task-1--menu-show-hide-from-table-click--chromium/error-context.md\n  2) [chromium] › test/task-2.spec.js:23:1 › .menu-item-insert-row-above cell-1-1 ──────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: locator('.menu-item-insert-row-above')\n    Expected: visible\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for locator('.menu-item-insert-row-above')\n      27 |   await expect(td).toBeVisible()\n      28 |   await td.click({ button: 'right' })\n    > 29 |   await expect(menuitem).toBeVisible()\n         |                          ^\n      30 |\n      31 |   await expect(page.locator('.table tbody tr')).toHaveCount(2)\n      32 |   await menuitem.click()\n        at ./task-2.spec.js:29:26\n    Error Context: test-results/task-2--menu-item-insert-row-above-cell-1-1-chromium/error-context.md\n  3) [chromium] › test/task-2.spec.js:36:1 › .menu-item-insert-row-below last-child ────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: locator('.menu-item-insert-row-below')\n    Expected: visible\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for locator('.menu-item-insert-row-below')\n      40 |   await expect(td).toBeVisible()\n      41 |   await td.click({ button: 'right' })\n    > 42 |   await expect(menuitem).toBeVisible()\n         |                          ^\n      43 |\n      44 |   await expect(page.locator('.table tbody tr')).toHaveCount(2)\n      45 |   await menuitem.click()\n        at ./task-2.spec.js:42:26\n    Error Context: test-results/task-2--menu-item-insert-row-below-last-child-chromium/error-context.md\n  4) [chromium] › test/task-2.spec.js:49:1 › .menu-item-delete-row cell-1-1 ────────────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: locator('.menu-item-delete-row')\n    Expected: visible\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for locator('.menu-item-delete-row')\n      53 |   await expect(td).toBeVisible()\n      54 |   await td.click({ button: 'right' })\n    > 55 |   await expect(menuitem).toBeVisible()\n         |                          ^\n      56 |\n      57 |   await expect(page.locator('.table tbody tr')).toHaveCount(2)\n      58 |   await menuitem.click()\n        at ./task-2.spec.js:55:26\n    Error Context: test-results/task-2--menu-item-delete-row-cell-1-1-chromium/error-context.md\n  5) [chromium] › test/task-1.spec.js:37:1 › .menu show/hide(from page click) ──────────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator:  locator('.menu')\n    Expected: visible\n    Received: hidden\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for locator('.menu')\n        9 × locator resolved to <div class=\"menu\" id=\"context-menu\"></div>\n          - unexpected value \"hidden\"\n      39 |\n      40 |   await page.locator('.table').click({ button: 'right' })\n    > 41 |   await expect(page.locator('.menu')).toBeVisible()\n         |                                       ^\n      42 |\n      43 |   await page.locator('body').click({ position: { x: 0, y: 0 } })\n      44 |   await expect(page.locator('.menu')).toBeHidden()\n        at ./task-1.spec.js:41:39\n    Error Context: test-results/task-1--menu-show-hide-from-page-click--chromium/error-context.md\n  6) [chromium] › test/task-2.spec.js:63:1 › .menu-item-delete-row last-child ──────────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: locator('.menu-item-delete-row')\n    Expected: visible\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for locator('.menu-item-delete-row')\n      67 |   await expect(td).toBeVisible()\n      68 |   await td.click({ button: 'right' })\n    > 69 |   await expect(menuitem).toBeVisible()\n         |                          ^\n      70 |\n      71 |   await expect(page.locator('.table tbody tr')).toHaveCount(2)\n      72 |   await menuitem.click()\n        at ./task-2.spec.js:69:26\n    Error Context: test-results/task-2--menu-item-delete-row-last-child-chromium/error-context.md\n  7) [chromium] › test/task-7.spec.js:23:1 › .menu-item-select-row ─────────────────────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: locator('.menu-item-select-row')\n    Expected: visible\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for locator('.menu-item-select-row')\n      29 |   await expect(td).toBeVisible()\n      30 |   await td.click({ button: 'right' })\n    > 31 |   await expect(menuitem).toBeVisible()\n         |                          ^\n      32 |\n      33 |   await menuitem.click()\n      34 |   await expect(td).toHaveClass('selected')\n        at ./task-7.spec.js:31:26\n    Error Context: test-results/task-7--menu-item-select-row-chromium/error-context.md\n  8) [chromium] › test/task-7.spec.js:40:1 › .menu-item-select-row unselect ────────────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: locator('.menu-item-select-row')\n    Expected: visible\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for locator('.menu-item-select-row')\n      46 |   await expect(td).toBeVisible()\n      47 |   await td.click({ button: 'right' })\n    > 48 |   await expect(menuitem).toBeVisible()\n         |                          ^\n      49 |\n      50 |   await menuitem.click()\n      51 |   await td.click()\n        at ./task-7.spec.js:48:26\n    Error Context: test-results/task-7--menu-item-select-row-unselect-chromium/error-context.md\n  9) [chromium] › test/task-7.spec.js:100:1 › cmd+a, unselected ────────────────────────────────────\n    Error: expect(locator).toHaveClass(expected) failed\n    Locator:  locator('.table thead tr:nth-child(1)').locator('th:nth-child(1)')\n    Expected: \"selected\"\n    Received: \"\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveClass\" with timeout 5000ms\n      - waiting for locator('.table thead tr:nth-child(1)').locator('th:nth-child(1)')\n        9 × locator resolved to <th tabindex=\"0\">cell 1 1</th>\n          - unexpected value \"\"\n      107 |   await page.keyboard.press('KeyA')\n      108 |   await page.keyboard.up(cmd)\n    > 109 |   await expect(row1.locator('th:nth-child(1)')).toHaveClass('selected')\n          |                                                 ^\n      110 |   await expect(row1.locator('th:nth-child(2)')).toHaveClass('selected')\n      111 |   await expect(row1.locator('th:nth-child(3)')).toHaveClass('selected')\n      112 |   await expect(row2.locator('td:nth-child(1)')).toHaveClass('selected')\n        at ./task-7.spec.js:109:49\n    Error Context: test-results/task-7-cmd-a-unselected-chromium/error-context.md\n  10) [chromium] › test/task-7.spec.js:120:1 › cmd+a, selected ─────────────────────────────────────\n    Error: expect(locator).toHaveClass(expected) failed\n    Locator:  locator('.table thead tr:nth-child(1)').locator('th:nth-child(2)')\n    Expected: \"selected\"\n    Received: \"\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveClass\" with timeout 5000ms\n      - waiting for locator('.table thead tr:nth-child(1)').locator('th:nth-child(2)')\n        9 × locator resolved to <th tabindex=\"0\">cell 1 2</th>\n          - unexpected value \"\"\n      129 |   await page.keyboard.up(cmd)\n      130 |   await expect(row1.locator('th:nth-child(1)')).toHaveClass('selected')\n    > 131 |   await expect(row1.locator('th:nth-child(2)')).toHaveClass('selected')\n          |                                                 ^\n      132 |   await expect(row1.locator('th:nth-child(3)')).toHaveClass('selected')\n      133 |   await expect(row2.locator('td:nth-child(1)')).toHaveClass('selected')\n      134 |   await expect(row2.locator('td:nth-child(2)')).toHaveClass('selected')\n        at ./task-7.spec.js:131:49\n    Error Context: test-results/task-7-cmd-a-selected-chromium/error-context.md\n  11) [chromium] › test/task-7.spec.js:141:1 › escape unselect single cell ─────────────────────────\n    Error: expect(locator).not.toHaveClass(expected) failed\n    Locator:  locator('.table').locator('tbody tr:nth-child(2) td:nth-child(1)')\n    Expected: not \"selected\"\n    Received: \"selected\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"not toHaveClass\" with timeout 5000ms\n      - waiting for locator('.table').locator('tbody tr:nth-child(2) td:nth-child(1)')\n        9 × locator resolved to <td tabindex=\"0\" class=\"selected\">cell 3 1</td>\n          - unexpected value \"selected\"\n      145 |\n      146 |   await page.keyboard.press('Escape')\n    > 147 |   await expect(table.locator('tbody tr:nth-child(2) td:nth-child(1)')).not.toHaveClass('selected')\n          |                                                                            ^\n      148 | })\n      149 |\n      150 | test('escape unselect cells', async ({ page }) => {\n        at ./task-7.spec.js:147:76\n    Error Context: test-results/task-7-escape-unselect-single-cell-chromium/error-context.md\n  12) [chromium] › test/task-7.spec.js:171:1 › escape ──────────────────────────────────────────────\n    Error: expect(locator).not.toHaveClass(expected) failed\n    Locator:  locator('.table').locator('tbody tr:nth-child(2) td:nth-child(1)')\n    Expected: not \"selected\"\n    Received: \"selected\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"not toHaveClass\" with timeout 5000ms\n      - waiting for locator('.table').locator('tbody tr:nth-child(2) td:nth-child(1)')\n        9 × locator resolved to <td tabindex=\"0\" class=\"selected\">cell 3 1</td>\n          - unexpected value \"selected\"\n      175 |\n      176 |   await page.keyboard.press('Escape')\n    > 177 |   await expect(table.locator('tbody tr:nth-child(2) td:nth-child(1)')).not.toHaveClass('selected')\n          |                                                                            ^\n      178 | })\n      179 |\n        at ./task-7.spec.js:177:76\n    Error Context: test-results/task-7-escape-chromium/error-context.md\n  12 failed\n    [chromium] › test/task-1.spec.js:27:1 › .menu show/hide(from table click) ──────────────────────\n    [chromium] › test/task-1.spec.js:37:1 › .menu show/hide(from page click) ───────────────────────\n    [chromium] › test/task-2.spec.js:23:1 › .menu-item-insert-row-above cell-1-1 ───────────────────\n    [chromium] › test/task-2.spec.js:36:1 › .menu-item-insert-row-below last-child ─────────────────\n    [chromium] › test/task-2.spec.js:49:1 › .menu-item-delete-row cell-1-1 ─────────────────────────\n    [chromium] › test/task-2.spec.js:63:1 › .menu-item-delete-row last-child ───────────────────────\n    [chromium] › test/task-7.spec.js:23:1 › .menu-item-select-row ──────────────────────────────────\n    [chromium] › test/task-7.spec.js:40:1 › .menu-item-select-row unselect ─────────────────────────\n    [chromium] › test/task-7.spec.js:100:1 › cmd+a, unselected ─────────────────────────────────────\n    [chromium] › test/task-7.spec.js:120:1 › cmd+a, selected ───────────────────────────────────────\n    [chromium] › test/task-7.spec.js:141:1 › escape unselect single cell ───────────────────────────\n    [chromium] › test/task-7.spec.js:171:1 › escape ────────────────────────────────────────────────\n  25 passed (11.8s)"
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
/home/project/common/key.js
export function initTableKeyboardNavigation(tableElement) {
  if (!tableElement) return;

  function getAllCells() {
    return tableElement.querySelectorAll('th, td');
  }

  function getFirstCell() {
    return tableElement.querySelector('tr:first-child > th:first-child, tr:first-child > td:first-child');
  }

  function getLastCell() {
    const rows = tableElement.querySelectorAll('tr');
    if (!rows.length) return null;
    const lastRow = rows[rows.length - 1];
    const cells = lastRow.querySelectorAll('th, td');
    if (!cells.length) return null;
    return cells[cells.length - 1];
  }

  function getSelectedCell() {
    return tableElement.querySelector('.selected');
  }

  function selectCell(cell) {
    if (!cell) return;
    const previouslySelected = getSelectedCell();
    if (previouslySelected && previouslySelected !== cell) {
      previouslySelected.classList.remove('selected');
    }
    cell.classList.add('selected');
    cell.focus?.();
  }

  function handleArrowNavigation(event) {
    const { key } = event;
    const arrowKeys = ['ArrowUp', 'ArrowDown', 'ArrowLeft', 'ArrowRight'];
    if (!arrowKeys.includes(key)) return;

    const cells = Array.from(getAllCells());
    if (cells.length === 0) return;

    let current = getSelectedCell();
    if (!current) {
      event.preventDefault();
      selectCell(getFirstCell());
      return;
    }

    const currentRow = current.parentElement;
    if (!currentRow) return;

    const currentRowCells = Array.from(currentRow.querySelectorAll('th, td'));
    const colIndex = currentRowCells.indexOf(current);
    if (colIndex === -1) return;

    let targetCell = null;

    if (key === 'ArrowLeft') {
      if (colIndex > 0) {
        targetCell = currentRowCells[colIndex - 1];
      }
    } else if (key === 'ArrowRight') {
      if (colIndex < currentRowCells.length - 1) {
        targetCell = currentRowCells[colIndex + 1];
      }
    } else if (key === 'ArrowUp' || key === 'ArrowDown') {
      const allRows = Array.from(tableElement.querySelectorAll('tr'));
      const rowIndex = allRows.indexOf(currentRow);
      if (rowIndex === -1) return;

      if (key === 'ArrowUp' && rowIndex > 0) {
        const prevRow = allRows[rowIndex - 1];
        const prevRowCells = Array.from(prevRow.querySelectorAll('th, td'));
        targetCell = prevRowCells[colIndex] || prevRowCells[prevRowCells.length - 1] || null;
      } else if (key === 'ArrowDown' && rowIndex < allRows.length - 1) {
        const nextRow = allRows[rowIndex + 1];
        const nextRowCells = Array.from(nextRow.querySelectorAll('th, td'));
        targetCell = nextRowCells[colIndex] || nextRowCells[nextRowCells.length - 1] || null;
      }
    }

    if (targetCell) {
      event.preventDefault();
      selectCell(targetCell);
    }
  }

  function handleTabNavigation(event) {
    if (event.key !== 'Tab') return;

    const cells = Array.from(getAllCells());
    if (cells.length === 0) return;

    let current = getSelectedCell();

    // If no selected cell, set to first cell on Tab or Shift+Tab
    if (!current) {
      event.preventDefault();
      selectCell(getFirstCell());
      return;
    }

    const currentRow = current.parentElement;
    if (!currentRow) return;

    const rows = Array.from(tableElement.querySelectorAll('tr'));
    const rowIndex = rows.indexOf(currentRow);
    if (rowIndex === -1) return;

    const rowCells = Array.from(currentRow.querySelectorAll('th, td'));
    const colIndex = rowCells.indexOf(current);
    if (colIndex === -1) return;

    let targetCell = null;

    if (!event.shiftKey) {
      // Tab: move forward
      if (colIndex < rowCells.length - 1) {
        targetCell = rowCells[colIndex + 1];
      } else {
        // Move to first cell of next row if exists, else wrap to first cell of table
        if (rowIndex < rows.length - 1) {
          const nextRow = rows[rowIndex + 1];
          const nextRowCells = Array.from(nextRow.querySelectorAll('th, td'));
          targetCell = nextRowCells[0] || getFirstCell();
        } else {
          targetCell = getFirstCell();
        }
      }
    } else {
      // Shift+Tab: move backward
      if (colIndex > 0) {
        targetCell = rowCells[colIndex - 1];
      } else {
        // Move to last cell of previous row if exists, else wrap to last cell of table
        if (rowIndex > 0) {
          const prevRow = rows[rowIndex - 1];
          const prevRowCells = Array.from(prevRow.querySelectorAll('th, td'));
          targetCell = prevRowCells[prevRowCells.length - 1] || getLastCell();
        } else {
          targetCell = getLastCell();
        }
      }
    }

    if (targetCell) {
      event.preventDefault();
      selectCell(targetCell);
    }
  }

  function handleSelectAll(event) {
    const isMac = navigator.platform.toUpperCase().indexOf('MAC') >= 0;
    const isCmdA = isMac ? event.metaKey && event.key === 'a' : event.ctrlKey && event.key === 'a';
    if (!isCmdA) return;

    event.preventDefault();
    const cells = getAllCells();
    cells.forEach((cell) => {
      cell.classList.add('selected');
    });
  }

  function handleEscape(event) {
    if (event.key !== 'Escape') return;
    const selectedCells = tableElement.querySelectorAll('.selected');
    selectedCells.forEach((cell) => cell.classList.remove('selected'));
  }

  document.addEventListener('keydown', handleArrowNavigation);
  document.addEventListener('keydown', handleTabNavigation);
  document.addEventListener('keydown', handleSelectAll);
  document.addEventListener('keydown', handleEscape);
}
```

```javascript
/home/project/common/menu.js
export function initContextMenu(targetElement, menuElement) {
  let currentRow = null;
  let currentCell = null;
  let isHeaderCell = false;

  function clearMenu() {
    while (menuElement.firstChild) {
      menuElement.removeChild(menuElement.firstChild);
    }
  }

  function createMenuItem(label, className, onClick) {
    const item = document.createElement('div');
    item.textContent = label;
    item.className = className;
    item.addEventListener('click', (event) => {
      event.stopPropagation();
      onClick();
    });
    return item;
  }

  function insertRow(referenceRow, position) {
    if (!referenceRow || !referenceRow.parentNode) return;
    const tbody = referenceRow.parentNode;
    const newRow = referenceRow.cloneNode(true);
    const cells = newRow.querySelectorAll('td');
    cells.forEach((cell) => {
      cell.textContent = '';
      cell.classList.remove('selected');
    });
    if (position === 'above') {
      tbody.insertBefore(newRow, referenceRow);
    } else if (position === 'below') {
      if (referenceRow.nextSibling) {
        tbody.insertBefore(newRow, referenceRow.nextSibling);
      } else {
        tbody.appendChild(newRow);
      }
    }
  }

  function deleteRow(row) {
    if (!row || !row.parentNode) return;
    const tbody = row.parentNode;
    tbody.removeChild(row);
  }

  function insertColumn(referenceCell, position) {
    if (!referenceCell) return;

    const headerRow = referenceCell.parentElement;
    if (!headerRow || headerRow.parentElement.tagName.toLowerCase() !== 'thead') return;

    const thead = headerRow.parentElement;
    const table = thead.parentElement;
    if (!table || table.tagName.toLowerCase() !== 'table') return;

    const headerCells = Array.from(headerRow.children);
    const referenceIndex = headerCells.indexOf(referenceCell);
    if (referenceIndex === -1) return;

    let insertIndex = referenceIndex;
    if (position === 'right') {
      insertIndex = referenceIndex + 1;
    }

    const newHeaderCell = document.createElement('th');
    newHeaderCell.textContent = '';
    newHeaderCell.tabIndex = 0;
    if (insertIndex >= headerCells.length) {
      headerRow.appendChild(newHeaderCell);
    } else {
      headerRow.insertBefore(newHeaderCell, headerCells[insertIndex]);
    }

    const tbodies = table.querySelectorAll('tbody');
    tbodies.forEach((tbody) => {
      const bodyRows = Array.from(tbody.rows);
      bodyRows.forEach((row) => {
        const cells = Array.from(row.children);
        const newCell = document.createElement('td');
        newCell.textContent = '';
        newCell.tabIndex = 0;
        if (insertIndex >= cells.length) {
          row.appendChild(newCell);
        } else {
          row.insertBefore(newCell, cells[insertIndex]);
        }
      });
    });
  }

  function deleteColumn(referenceCell) {
    if (!referenceCell) return;

    const headerRow = referenceCell.parentElement;
    if (!headerRow || headerRow.parentElement.tagName.toLowerCase() !== 'thead') return;

    const thead = headerRow.parentElement;
    const table = thead.parentElement;
    if (!table || table.tagName.toLowerCase() !== 'table') return;

    const headerCells = Array.from(headerRow.children);
    const referenceIndex = headerCells.indexOf(referenceCell);
    if (referenceIndex === -1) return;

    if (headerCells[referenceIndex]) {
      headerRow.removeChild(headerCells[referenceIndex]);
    }

    const tbodies = table.querySelectorAll('tbody');
    tbodies.forEach((tbody) => {
      const bodyRows = Array.from(tbody.rows);
      bodyRows.forEach((row) => {
        const cells = Array.from(row.children);
        if (cells[referenceIndex]) {
          row.removeChild(cells[referenceIndex]);
        }
      });
    });
  }

  function selectRow(row) {
    if (!row) return;
    const table = row.closest('table');
    if (!table) return;
    const cells = table.querySelectorAll('th, td');
    cells.forEach((cell) => cell.classList.remove('selected'));
    const rowCells = row.querySelectorAll('td, th');
    rowCells.forEach((cell) => cell.classList.add('selected'));
  }

  function selectColumn(headerCell) {
    if (!headerCell) return;

    const headerRow = headerCell.parentElement;
    if (!headerRow || headerRow.parentElement.tagName.toLowerCase() !== 'thead') return;

    const thead = headerRow.parentElement;
    const table = thead.parentElement;
    if (!table || table.tagName.toLowerCase() !== 'table') return;

    const headerCells = Array.from(headerRow.children);
    const referenceIndex = headerCells.indexOf(headerCell);
    if (referenceIndex === -1) return;

    const allCells = table.querySelectorAll('th, td');
    allCells.forEach((cell) => cell.classList.remove('selected'));

    if (headerCells[referenceIndex]) {
      headerCells[referenceIndex].classList.add('selected');
    }

    const tbodies = table.querySelectorAll('tbody');
    tbodies.forEach((tbody) => {
      const bodyRows = Array.from(tbody.rows);
      bodyRows.forEach((row) => {
        const cells = Array.from(row.children);
        if (cells[referenceIndex]) {
          cells[referenceIndex].classList.add('selected');
        }
      });
    });
  }

  function buildMenu() {
    clearMenu();
    if (!currentCell) return;

    if (isHeaderCell) {
      const insertColLeftItem = createMenuItem(
        'Insert Row Above',
        'menu-item-insert-row-above',
        () => {
          const headerRow = currentCell.parentElement;
          const thead = headerRow ? headerRow.parentElement : null;
          const table = thead ? thead.parentElement : null;
          const tbody = table ? table.querySelector('tbody') : null;
          const firstBodyRow = tbody ? tbody.querySelector('tr') : null;
          if (firstBodyRow) {
            insertRow(firstBodyRow, 'above');
          }
          hideMenu();
        }
      );

      const insertColRightItem = createMenuItem(
        'Insert Row Below',
        'menu-item-insert-row-below',
        () => {
          const headerRow = currentCell.parentElement;
          const thead = headerRow ? headerRow.parentElement : null;
          const table = thead ? thead.parentElement : null;
          const tbody = table ? table.querySelector('tbody') : null;
          const firstBodyRow = tbody ? tbody.querySelector('tr') : null;
          if (firstBodyRow) {
            insertRow(firstBodyRow, 'below');
          }
          hideMenu();
        }
      );

      const deleteColItem = createMenuItem(
        'Delete Row',
        'menu-item-delete-row',
        () => {
          const headerRow = currentCell.parentElement;
          const thead = headerRow ? headerRow.parentElement : null;
          const table = thead ? thead.parentElement : null;
          const tbody = table ? table.querySelector('tbody') : null;
          const firstBodyRow = tbody ? tbody.querySelector('tr') : null;
          if (firstBodyRow) {
            deleteRow(firstBodyRow);
          }
          hideMenu();
        }
      );

      const selectColItem = createMenuItem(
        'Select Col',
        'menu-item-select-col',
        () => {
          selectColumn(currentCell);
          hideMenu();
        }
      );

      menuElement.appendChild(insertColLeftItem);
      menuElement.appendChild(insertColRightItem);
      menuElement.appendChild(deleteColItem);
      menuElement.appendChild(selectColItem);
    } else if (currentRow) {
      const insertAboveItem = createMenuItem(
        'Insert Row Above',
        'menu-item-insert-row-above',
        () => {
          insertRow(currentRow, 'above');
          hideMenu();
        }
      );

      const insertBelowItem = createMenuItem(
        'Insert Row Below',
        'menu-item-insert-row-below',
        () => {
          insertRow(currentRow, 'below');
          hideMenu();
        }
      );

      const deleteRowItem = createMenuItem(
        'Delete Row',
        'menu-item-delete-row',
        () => {
          deleteRow(currentRow);
          hideMenu();
        }
      );

      const selectRowItem = createMenuItem(
        'Select Row',
        'menu-item-select-row',
        () => {
          selectRow(currentRow);
          hideMenu();
        }
      );

      menuElement.appendChild(insertAboveItem);
      menuElement.appendChild(insertBelowItem);
      menuElement.appendChild(deleteRowItem);
      menuElement.appendChild(selectRowItem);
    }
  }

  function showMenu(event) {
    event.preventDefault();

    const target = event.target;
    if (!(target instanceof HTMLElement)) {
      return;
    }

    const headerCell = target.closest('th');
    const dataCell = target.closest('td');

    if (!headerCell && !dataCell) {
      hideMenu();
      return;
    }

    if (headerCell) {
      const row = headerCell.parentElement;
      const section = row ? row.parentElement : null;
      if (!row || !section || section.tagName.toLowerCase() !== 'thead') {
        hideMenu();
        return;
      }
      currentCell = headerCell;
      currentRow = null;
      isHeaderCell = true;
    } else if (dataCell) {
      const row = dataCell.parentElement;
      const tbody = row ? row.parentElement : null;

      if (!dataCell || !row || !tbody || tbody.tagName.toLowerCase() !== 'tbody') {
        hideMenu();
        return;
      }

      currentRow = row;
      currentCell = dataCell;
      isHeaderCell = false;
    }

    buildMenu();

    const { clientX, clientY } = event;
    menuElement.style.left = `${clientX}px`;
    menuElement.style.top = `${clientY}px`;
    menuElement.style.display = 'block';
  }

  function hideMenu() {
    if (menuElement.style.display !== 'none') {
      menuElement.style.display = 'none';
      clearMenu();
      currentRow = null;
      currentCell = null;
      isHeaderCell = false;
    }
  }

  targetElement.addEventListener('contextmenu', showMenu);

  document.addEventListener('click', (event) => {
    if (!menuElement.contains(event.target)) {
      hideMenu();
    }
  });

  window.addEventListener('resize', hideMenu);
  window.addEventListener('scroll', hideMenu);
}
```

```javascript
/home/project/common/table.js
export function initTableSelection(tableElement) {
  if (!tableElement) return;

  tableElement.addEventListener('click', (event) => {
    const target = event.target;
    if (!(target instanceof HTMLElement)) return;

    const cell = target.closest('td, th');
    if (!cell || !tableElement.contains(cell)) return;

    const previouslySelected = tableElement.querySelector('.selected');
    if (previouslySelected && previouslySelected !== cell) {
      previouslySelected.classList.remove('selected');
    }

    cell.classList.add('selected');
  });
}
```

```css
/home/project/index.css
*,
*::before,
*::after {
  box-sizing: border-box;
}

body {
  margin: 0;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
}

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
  border: 1px solid #000;
  box-shadow: 0 2px 6px rgba(0, 0, 0, 0.2);
  display: none;
  z-index: 1000;
}

.table .selected {
  outline: 2px solid blue;
}

.menu-item-insert-row-above,
.menu-item-insert-row-below,
.menu-item-delete-row,
.menu-item-select-row,
.menu-item-select-col {
  padding: 4px 8px;
  cursor: pointer;
}

.menu-item-insert-row-above:hover,
.menu-item-insert-row-below:hover,
.menu-item-delete-row:hover,
.menu-item-select-row:hover,
.menu-item-select-col:hover {
  background-color: #eee;
}
```

```html
/home/project/index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Table Page</title>
  <link rel="stylesheet" href="index.css">
</head>
<body>
  <table class="table">
    <thead>
      <tr>
        <th tabindex="0">cell 1 1</th>
        <th tabindex="0">cell 1 2</th>
        <th tabindex="0">cell 1 3</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td tabindex="0">cell 2 1</td>
        <td tabindex="0">cell 2 2</td>
        <td tabindex="0">cell 2 3</td>
      </tr>
      <tr>
        <td tabindex="0">cell 3 1</td>
        <td tabindex="0">cell 3 2</td>
        <td tabindex="0">cell 3 3</td>
      </tr>
    </tbody>
  </table>
  <div class="menu" id="context-menu"></div>
  <script type="module" src="index.js"></script>
</body>
</html>
```

```javascript
/home/project/index.js
import { initContextMenu } from './common/menu.js';
import { initTableSelection } from './common/table.js';
import { initTableKeyboardNavigation } from './common/key.js';

console.log('index.js ES module loaded');

document.addEventListener('DOMContentLoaded', () => {
  const table = document.querySelector('.table');
  const menu = document.getElementById('context-menu');
  if (table && menu) {
    initContextMenu(table, menu);
    initTableSelection(table);
    initTableKeyboardNavigation(table);
  }
});
```
