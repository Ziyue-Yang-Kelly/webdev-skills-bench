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
      "content": "Generate a page with HTML/CSS/JS (ES module) files. 'index.js' and 'index.css' are used by 'index.html'. There is a form (action is 'submit') element in page. There is a submit button in the form. Do not add more elements to the form.\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: index.css,index.html,index.js \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
  <title>Simple Form Page</title>
  <link rel="stylesheet" href="index.css">
</head>
<body>
  <main>
    <h1>Form Submission Example</h1>
    <p>Use the button below to submit the form.</p>

    <form action="submit" method="post">
      <button type="submit">Submit</button>
    </form>

    <section id="status" aria-live="polite"></section>
  </main>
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

html,
body {
  margin: 0;
  padding: 0;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
  background-color: #f5f5f7;
  color: #111827;
}

body {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
}

main {
  background: #ffffff;
  padding: 2.5rem 3rem;
  border-radius: 1rem;
  box-shadow:
    0 10px 15px rgba(15, 23, 42, 0.08),
    0 4px 6px rgba(15, 23, 42, 0.04);
  max-width: 480px;
  width: 100%;
}

h1 {
  margin: 0 0 0.75rem;
  font-size: 1.8rem;
  line-height: 1.2;
}

p {
  margin: 0 0 1.5rem;
  color: #4b5563;
}

form {
  margin-bottom: 1.5rem;
}

button[type="submit"] {
  appearance: none;
  border: none;
  border-radius: 999px;
  padding: 0.7rem 1.5rem;
  background: #2563eb;
  color: #ffffff;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  min-width: 120px;
  transition:
    background-color 150ms ease-out,
    box-shadow 150ms ease-out,
    transform 100ms ease-out;
  box-shadow:
    0 10px 15px rgba(37, 99, 235, 0.25),
    0 4px 6px rgba(37, 99, 235, 0.2);
}

button[type="submit"]:hover {
  background: #1d4ed8;
  box-shadow:
    0 12px 18px rgba(37, 99, 235, 0.35),
    0 6px 10px rgba(37, 99, 235, 0.3);
  transform: translateY(-1px);
}

button[type="submit"]:active {
  background: #1d4ed8;
  box-shadow:
    0 4px 6px rgba(15, 23, 42, 0.25);
  transform: translateY(0);
}

button[type="submit"]:focus-visible {
  outline: 3px solid #facc15;
  outline-offset: 3px;
}

#status {
  min-height: 1.25rem;
  font-size: 0.95rem;
  color: #065f46;
}
```
```javascript
index.js
const form = document.querySelector('form');
const statusEl = document.getElementById('status');

if (form && statusEl) {
  form.addEventListener('submit', (event) => {
    event.preventDefault();
    const timestamp = new Date().toLocaleTimeString();
    statusEl.textContent = `Form submitted at ${timestamp}`;
  });
}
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
      "content": "```index.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n  background-color: #f5f5f7;\n  color: #111827;\n}\n\nbody {\n  min-height: 100vh;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\nmain {\n  background: #ffffff;\n  padding: 2.5rem 3rem;\n  border-radius: 1rem;\n  box-shadow:\n    0 10px 15px rgba(15, 23, 42, 0.08),\n    0 4px 6px rgba(15, 23, 42, 0.04);\n  max-width: 480px;\n  width: 100%;\n}\n\nh1 {\n  margin: 0 0 0.75rem;\n  font-size: 1.8rem;\n  line-height: 1.2;\n}\n\np {\n  margin: 0 0 1.5rem;\n  color: #4b5563;\n}\n\nform {\n  margin-bottom: 1.5rem;\n}\n\nbutton[type=\"submit\"] {\n  appearance: none;\n  border: none;\n  border-radius: 999px;\n  padding: 0.7rem 1.5rem;\n  background: #2563eb;\n  color: #ffffff;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  min-width: 120px;\n  transition:\n    background-color 150ms ease-out,\n    box-shadow 150ms ease-out,\n    transform 100ms ease-out;\n  box-shadow:\n    0 10px 15px rgba(37, 99, 235, 0.25),\n    0 4px 6px rgba(37, 99, 235, 0.2);\n}\n\nbutton[type=\"submit\"]:hover {\n  background: #1d4ed8;\n  box-shadow:\n    0 12px 18px rgba(37, 99, 235, 0.35),\n    0 6px 10px rgba(37, 99, 235, 0.3);\n  transform: translateY(-1px);\n}\n\nbutton[type=\"submit\"]:active {\n  background: #1d4ed8;\n  box-shadow:\n    0 4px 6px rgba(15, 23, 42, 0.25);\n  transform: translateY(0);\n}\n\nbutton[type=\"submit\"]:focus-visible {\n  outline: 3px solid #facc15;\n  outline-offset: 3px;\n}\n\n#status {\n  min-height: 1.25rem;\n  font-size: 0.95rem;\n  color: #065f46;\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Simple Form Page</title>\n  <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n  <main>\n    <h1>Form Submission Example</h1>\n    <p>Use the button below to submit the form.</p>\n\n    <form action=\"submit\" method=\"post\">\n      <button type=\"submit\">Submit</button>\n    </form>\n\n    <section id=\"status\" aria-live=\"polite\"></section>\n  </main>\n  <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n``````index.js\nconst form = document.querySelector('form');\nconst statusEl = document.getElementById('status');\n\nif (form && statusEl) {\n  form.addEventListener('submit', (event) => {\n    event.preventDefault();\n    const timestamp = new Date().toLocaleTimeString();\n    statusEl.textContent = `Form submitted at ${timestamp}`;\n  });\n}\n```JS class Question constructor params are: title (string), name (string), and has a member 'root'. 'Question.root' is a fieldset (class 'q', id equals to param name) contains a title legend (class 'q-title') and a body container (class 'q-body'). Save codes to es-module 'common/Question.js' imported by 'index.js'. Create a Question instance (title 'sample empty question') and prepend its root to the form, save codes to 'index.js'. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
common/Question.js
export class Question {
  constructor(title, name) {
    this.root = document.createElement('fieldset');
    this.root.className = 'q';
    this.root.id = name;

    const legend = document.createElement('legend');
    legend.className = 'q-title';
    legend.textContent = title;

    const body = document.createElement('div');
    body.className = 'q-body';

    this.root.appendChild(legend);
    this.root.appendChild(body);
  }
}
```
```javascript
index.js
import { Question } from './common/Question.js';

const form = document.querySelector('form');
const statusEl = document.getElementById('status');

if (form) {
  const q = new Question('sample empty question', 'sample-empty-question');
  form.prepend(q.root);
}

if (form && statusEl) {
  form.addEventListener('submit', (event) => {
    event.preventDefault();
    const timestamp = new Date().toLocaleTimeString();
    statusEl.textContent = `Form submitted at ${timestamp}`;
  });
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
      "content": "```common/Question.js\nexport class Question {\n  constructor(title, name) {\n    this.root = document.createElement('fieldset');\n    this.root.className = 'q';\n    this.root.id = name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = title;\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    this.root.appendChild(legend);\n    this.root.appendChild(body);\n  }\n}\n``````index.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n  background-color: #f5f5f7;\n  color: #111827;\n}\n\nbody {\n  min-height: 100vh;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\nmain {\n  background: #ffffff;\n  padding: 2.5rem 3rem;\n  border-radius: 1rem;\n  box-shadow:\n    0 10px 15px rgba(15, 23, 42, 0.08),\n    0 4px 6px rgba(15, 23, 42, 0.04);\n  max-width: 480px;\n  width: 100%;\n}\n\nh1 {\n  margin: 0 0 0.75rem;\n  font-size: 1.8rem;\n  line-height: 1.2;\n}\n\np {\n  margin: 0 0 1.5rem;\n  color: #4b5563;\n}\n\nform {\n  margin-bottom: 1.5rem;\n}\n\nbutton[type=\"submit\"] {\n  appearance: none;\n  border: none;\n  border-radius: 999px;\n  padding: 0.7rem 1.5rem;\n  background: #2563eb;\n  color: #ffffff;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  min-width: 120px;\n  transition:\n    background-color 150ms ease-out,\n    box-shadow 150ms ease-out,\n    transform 100ms ease-out;\n  box-shadow:\n    0 10px 15px rgba(37, 99, 235, 0.25),\n    0 4px 6px rgba(37, 99, 235, 0.2);\n}\n\nbutton[type=\"submit\"]:hover {\n  background: #1d4ed8;\n  box-shadow:\n    0 12px 18px rgba(37, 99, 235, 0.35),\n    0 6px 10px rgba(37, 99, 235, 0.3);\n  transform: translateY(-1px);\n}\n\nbutton[type=\"submit\"]:active {\n  background: #1d4ed8;\n  box-shadow:\n    0 4px 6px rgba(15, 23, 42, 0.25);\n  transform: translateY(0);\n}\n\nbutton[type=\"submit\"]:focus-visible {\n  outline: 3px solid #facc15;\n  outline-offset: 3px;\n}\n\n#status {\n  min-height: 1.25rem;\n  font-size: 0.95rem;\n  color: #065f46;\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Simple Form Page</title>\n  <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n  <main>\n    <h1>Form Submission Example</h1>\n    <p>Use the button below to submit the form.</p>\n\n    <form action=\"submit\" method=\"post\">\n      <button type=\"submit\">Submit</button>\n    </form>\n\n    <section id=\"status\" aria-live=\"polite\"></section>\n  </main>\n  <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n``````index.js\nimport { Question } from './common/Question.js';\n\nconst form = document.querySelector('form');\nconst statusEl = document.getElementById('status');\n\nif (form) {\n  const q = new Question('sample empty question', 'sample-empty-question');\n  form.prepend(q.root);\n}\n\nif (form && statusEl) {\n  form.addEventListener('submit', (event) => {\n    event.preventDefault();\n    const timestamp = new Date().toLocaleTimeString();\n    statusEl.textContent = `Form submitted at ${timestamp}`;\n  });\n}\n```Class SingleSelectionQuestion (file 'common/SingleSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Use radio as selection control whose value is the options index. Create a SingleSelectionQuestion with random title, 'single1' name and 3 random options. Prepend it to the form. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
common/Question.js
export class Question {
  constructor(title, name) {
    this.root = document.createElement('fieldset');
    this.root.className = 'q';
    this.root.id = name;

    const legend = document.createElement('legend');
    legend.className = 'q-title';
    legend.textContent = title;

    const body = document.createElement('div');
    body.className = 'q-body';

    this.root.appendChild(legend);
    this.root.appendChild(body);
  }
}
```
```css
index.css
*,
*::before,
*::after {
  box-sizing: border-box;
}

html,
body {
  margin: 0;
  padding: 0;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
  background-color: #f5f5f7;
  color: #111827;
}

body {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
}

main {
  background: #ffffff;
  padding: 2.5rem 3rem;
  border-radius: 1rem;
  box-shadow:
    0 10px 15px rgba(15, 23, 42, 0.08),
    0 4px 6px rgba(15, 23, 42, 0.04);
  max-width: 480px;
  width: 100%;
}

h1 {
  margin: 0 0 0.75rem;
  font-size: 1.8rem;
  line-height: 1.2;
}

p {
  margin: 0 0 1.5rem;
  color: #4b5563;
}

form {
  margin-bottom: 1.5rem;
}

button[type="submit"] {
  appearance: none;
  border: none;
  border-radius: 999px;
  padding: 0.7rem 1.5rem;
  background: #2563eb;
  color: #ffffff;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  min-width: 120px;
  transition:
    background-color 150ms ease-out,
    box-shadow 150ms ease-out,
    transform 100ms ease-out;
  box-shadow:
    0 10px 15px rgba(37, 99, 235, 0.25),
    0 4px 6px rgba(37, 99, 235, 0.2);
}

button[type="submit"]:hover {
  background: #1d4ed8;
  box-shadow:
    0 12px 18px rgba(37, 99, 235, 0.35),
    0 6px 10px rgba(37, 99, 235, 0.3);
  transform: translateY(-1px);
}

button[type="submit"]:active {
  background: #1d4ed8;
  box-shadow:
    0 4px 6px rgba(15, 23, 42, 0.25);
  transform: translateY(0);
}

button[type="submit"]:focus-visible {
  outline: 3px solid #facc15;
  outline-offset: 3px;
}

#status {
  min-height: 1.25rem;
  font-size: 0.95rem;
  color: #065f46;
}
```
```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Simple Form Page</title>
  <link rel="stylesheet" href="index.css">
</head>
<body>
  <main>
    <h1>Form Submission Example</h1>
    <p>Use the button below to submit the form.</p>

    <form action="submit" method="post">
      <button type="submit">Submit</button>
    </form>

    <section id="status" aria-live="polite"></section>
  </main>
  <script type="module" src="index.js"></script>
</body>
</html>
```
```javascript
index.js
import { Question } from './common/Question.js';
import { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';

const form = document.querySelector('form');
const statusEl = document.getElementById('status');

if (form) {
  const q = new Question('sample empty question', 'sample-empty-question');
  form.prepend(q.root);

  const singleQuestion = new SingleSelectionQuestion(
    'Choose your favorite fruit',
    'single1',
    ['Apple', 'Banana', 'Cherry']
  );
  form.prepend(singleQuestion.root);
}

if (form && statusEl) {
  form.addEventListener('submit', (event) => {
    event.preventDefault();
    const timestamp = new Date().toLocaleTimeString();
    statusEl.textContent = `Form submitted at ${timestamp}`;
  });
}
```
```javascript
common/SingleSelectionQuestion.js
import { Question } from './Question.js';

export class SingleSelectionQuestion extends Question {
  constructor(title, name, options) {
    super(title, name);

    const body = this.root.querySelector('.q-body');

    options.forEach((optionText, index) => {
      const optionId = `${name}-${index}`;

      const wrapper = document.createElement('div');

      const input = document.createElement('input');
      input.type = 'radio';
      input.name = name;
      input.id = optionId;
      input.value = String(index);

      const label = document.createElement('label');
      label.htmlFor = optionId;
      label.textContent = optionText;

      wrapper.appendChild(input);
      wrapper.appendChild(label);
      body.appendChild(wrapper);
    });
  }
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
      "content": "```common/Question.js\nexport class Question {\n  constructor(title, name) {\n    this.root = document.createElement('fieldset');\n    this.root.className = 'q';\n    this.root.id = name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = title;\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    this.root.appendChild(legend);\n    this.root.appendChild(body);\n  }\n}\n``````common/SingleSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n  constructor(title, name, options) {\n    super(title, name);\n\n    const body = this.root.querySelector('.q-body');\n\n    options.forEach((optionText, index) => {\n      const optionId = `${name}-${index}`;\n\n      const wrapper = document.createElement('div');\n\n      const input = document.createElement('input');\n      input.type = 'radio';\n      input.name = name;\n      input.id = optionId;\n      input.value = String(index);\n\n      const label = document.createElement('label');\n      label.htmlFor = optionId;\n      label.textContent = optionText;\n\n      wrapper.appendChild(input);\n      wrapper.appendChild(label);\n      body.appendChild(wrapper);\n    });\n  }\n}\n``````index.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n  background-color: #f5f5f7;\n  color: #111827;\n}\n\nbody {\n  min-height: 100vh;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\nmain {\n  background: #ffffff;\n  padding: 2.5rem 3rem;\n  border-radius: 1rem;\n  box-shadow:\n    0 10px 15px rgba(15, 23, 42, 0.08),\n    0 4px 6px rgba(15, 23, 42, 0.04);\n  max-width: 480px;\n  width: 100%;\n}\n\nh1 {\n  margin: 0 0 0.75rem;\n  font-size: 1.8rem;\n  line-height: 1.2;\n}\n\np {\n  margin: 0 0 1.5rem;\n  color: #4b5563;\n}\n\nform {\n  margin-bottom: 1.5rem;\n}\n\nbutton[type=\"submit\"] {\n  appearance: none;\n  border: none;\n  border-radius: 999px;\n  padding: 0.7rem 1.5rem;\n  background: #2563eb;\n  color: #ffffff;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  min-width: 120px;\n  transition:\n    background-color 150ms ease-out,\n    box-shadow 150ms ease-out,\n    transform 100ms ease-out;\n  box-shadow:\n    0 10px 15px rgba(37, 99, 235, 0.25),\n    0 4px 6px rgba(37, 99, 235, 0.2);\n}\n\nbutton[type=\"submit\"]:hover {\n  background: #1d4ed8;\n  box-shadow:\n    0 12px 18px rgba(37, 99, 235, 0.35),\n    0 6px 10px rgba(37, 99, 235, 0.3);\n  transform: translateY(-1px);\n}\n\nbutton[type=\"submit\"]:active {\n  background: #1d4ed8;\n  box-shadow:\n    0 4px 6px rgba(15, 23, 42, 0.25);\n  transform: translateY(0);\n}\n\nbutton[type=\"submit\"]:focus-visible {\n  outline: 3px solid #facc15;\n  outline-offset: 3px;\n}\n\n#status {\n  min-height: 1.25rem;\n  font-size: 0.95rem;\n  color: #065f46;\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Simple Form Page</title>\n  <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n  <main>\n    <h1>Form Submission Example</h1>\n    <p>Use the button below to submit the form.</p>\n\n    <form action=\"submit\" method=\"post\">\n      <button type=\"submit\">Submit</button>\n    </form>\n\n    <section id=\"status\" aria-live=\"polite\"></section>\n  </main>\n  <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n``````index.js\nimport { Question } from './common/Question.js';\nimport { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';\n\nconst form = document.querySelector('form');\nconst statusEl = document.getElementById('status');\n\nif (form) {\n  const q = new Question('sample empty question', 'sample-empty-question');\n  form.prepend(q.root);\n\n  const singleQuestion = new SingleSelectionQuestion(\n    'Choose your favorite fruit',\n    'single1',\n    ['Apple', 'Banana', 'Cherry']\n  );\n  form.prepend(singleQuestion.root);\n}\n\nif (form && statusEl) {\n  form.addEventListener('submit', (event) => {\n    event.preventDefault();\n    const timestamp = new Date().toLocaleTimeString();\n    statusEl.textContent = `Form submitted at ${timestamp}`;\n  });\n}\n```Class MultiSelectionQuestion (file 'common/MultiSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Selection control value is the options index. Create a MultipleSelectionQuestion with random title, 'multi1' name and 3 random options. Prepend it to the form. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
common/MultiSelectionQuestion.js
import { Question } from './Question.js';

export class MultiSelectionQuestion extends Question {
  constructor(title, name, options) {
    super(title, name);

    const body = this.root.querySelector('.q-body');

    options.forEach((optionText, index) => {
      const optionId = `${name}-${index}`;

      const wrapper = document.createElement('div');

      const input = document.createElement('input');
      input.type = 'checkbox';
      input.name = name;
      input.id = optionId;
      input.value = String(index);

      const label = document.createElement('label');
      label.htmlFor = optionId;
      label.textContent = optionText;

      wrapper.appendChild(input);
      wrapper.appendChild(label);
      body.appendChild(wrapper);
    });
  }
}
```
```javascript
index.js
import { Question } from './common/Question.js';
import { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';

const form = document.querySelector('form');
const statusEl = document.getElementById('status');

if (form) {
  const q = new Question('sample empty question', 'sample-empty-question');
  form.prepend(q.root);

  const singleQuestion = new SingleSelectionQuestion(
    'Choose your favorite fruit',
    'single1',
    ['Apple', 'Banana', 'Cherry']
  );
  form.prepend(singleQuestion.root);

  const multiQuestion = new MultiSelectionQuestion(
    'Select your preferred activities',
    'multi1',
    ['Reading', 'Hiking', 'Cooking']
  );
  form.prepend(multiQuestion.root);
}

if (form && statusEl) {
  form.addEventListener('submit', (event) => {
    event.preventDefault();
    const timestamp = new Date().toLocaleTimeString();
    statusEl.textContent = `Form submitted at ${timestamp}`;
  });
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
      "content": "```common/MultiSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n  constructor(title, name, options) {\n    super(title, name);\n\n    const body = this.root.querySelector('.q-body');\n\n    options.forEach((optionText, index) => {\n      const optionId = `${name}-${index}`;\n\n      const wrapper = document.createElement('div');\n\n      const input = document.createElement('input');\n      input.type = 'checkbox';\n      input.name = name;\n      input.id = optionId;\n      input.value = String(index);\n\n      const label = document.createElement('label');\n      label.htmlFor = optionId;\n      label.textContent = optionText;\n\n      wrapper.appendChild(input);\n      wrapper.appendChild(label);\n      body.appendChild(wrapper);\n    });\n  }\n}\n``````common/Question.js\nexport class Question {\n  constructor(title, name) {\n    this.root = document.createElement('fieldset');\n    this.root.className = 'q';\n    this.root.id = name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = title;\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    this.root.appendChild(legend);\n    this.root.appendChild(body);\n  }\n}\n``````common/SingleSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n  constructor(title, name, options) {\n    super(title, name);\n\n    const body = this.root.querySelector('.q-body');\n\n    options.forEach((optionText, index) => {\n      const optionId = `${name}-${index}`;\n\n      const wrapper = document.createElement('div');\n\n      const input = document.createElement('input');\n      input.type = 'radio';\n      input.name = name;\n      input.id = optionId;\n      input.value = String(index);\n\n      const label = document.createElement('label');\n      label.htmlFor = optionId;\n      label.textContent = optionText;\n\n      wrapper.appendChild(input);\n      wrapper.appendChild(label);\n      body.appendChild(wrapper);\n    });\n  }\n}\n``````index.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n  background-color: #f5f5f7;\n  color: #111827;\n}\n\nbody {\n  min-height: 100vh;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\nmain {\n  background: #ffffff;\n  padding: 2.5rem 3rem;\n  border-radius: 1rem;\n  box-shadow:\n    0 10px 15px rgba(15, 23, 42, 0.08),\n    0 4px 6px rgba(15, 23, 42, 0.04);\n  max-width: 480px;\n  width: 100%;\n}\n\nh1 {\n  margin: 0 0 0.75rem;\n  font-size: 1.8rem;\n  line-height: 1.2;\n}\n\np {\n  margin: 0 0 1.5rem;\n  color: #4b5563;\n}\n\nform {\n  margin-bottom: 1.5rem;\n}\n\nbutton[type=\"submit\"] {\n  appearance: none;\n  border: none;\n  border-radius: 999px;\n  padding: 0.7rem 1.5rem;\n  background: #2563eb;\n  color: #ffffff;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  min-width: 120px;\n  transition:\n    background-color 150ms ease-out,\n    box-shadow 150ms ease-out,\n    transform 100ms ease-out;\n  box-shadow:\n    0 10px 15px rgba(37, 99, 235, 0.25),\n    0 4px 6px rgba(37, 99, 235, 0.2);\n}\n\nbutton[type=\"submit\"]:hover {\n  background: #1d4ed8;\n  box-shadow:\n    0 12px 18px rgba(37, 99, 235, 0.35),\n    0 6px 10px rgba(37, 99, 235, 0.3);\n  transform: translateY(-1px);\n}\n\nbutton[type=\"submit\"]:active {\n  background: #1d4ed8;\n  box-shadow:\n    0 4px 6px rgba(15, 23, 42, 0.25);\n  transform: translateY(0);\n}\n\nbutton[type=\"submit\"]:focus-visible {\n  outline: 3px solid #facc15;\n  outline-offset: 3px;\n}\n\n#status {\n  min-height: 1.25rem;\n  font-size: 0.95rem;\n  color: #065f46;\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Simple Form Page</title>\n  <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n  <main>\n    <h1>Form Submission Example</h1>\n    <p>Use the button below to submit the form.</p>\n\n    <form action=\"submit\" method=\"post\">\n      <button type=\"submit\">Submit</button>\n    </form>\n\n    <section id=\"status\" aria-live=\"polite\"></section>\n  </main>\n  <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n``````index.js\nimport { Question } from './common/Question.js';\nimport { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';\n\nconst form = document.querySelector('form');\nconst statusEl = document.getElementById('status');\n\nif (form) {\n  const q = new Question('sample empty question', 'sample-empty-question');\n  form.prepend(q.root);\n\n  const singleQuestion = new SingleSelectionQuestion(\n    'Choose your favorite fruit',\n    'single1',\n    ['Apple', 'Banana', 'Cherry']\n  );\n  form.prepend(singleQuestion.root);\n\n  const multiQuestion = new MultiSelectionQuestion(\n    'Select your preferred activities',\n    'multi1',\n    ['Reading', 'Hiking', 'Cooking']\n  );\n  form.prepend(multiQuestion.root);\n}\n\nif (form && statusEl) {\n  form.addEventListener('submit', (event) => {\n    event.preventDefault();\n    const timestamp = new Date().toLocaleTimeString();\n    statusEl.textContent = `Form submitted at ${timestamp}`;\n  });\n}\n```Class OpenQuestion (file 'common/OpenQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), isMultilines (boolean). Create an OpenQuestion with random title, 'open1' name, single line. Create another OpenQuestion with random title, 'open2' name, multilines. Prepend open1 and open2 to the form. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
common/OpenQuestion.js
import { Question } from './Question.js';

export class OpenQuestion extends Question {
  constructor(title, name, isMultilines) {
    super(title, name);

    const body = this.root.querySelector('.q-body');

    const wrapper = document.createElement('div');

    let input;
    if (isMultilines) {
      input = document.createElement('textarea');
      input.rows = 4;
    } else {
      input = document.createElement('input');
      input.type = 'text';
    }

    input.name = name;
    input.id = name;

    const label = document.createElement('label');
    label.htmlFor = name;
    label.textContent = title;

    wrapper.appendChild(label);
    wrapper.appendChild(input);
    body.appendChild(wrapper);
  }
}
```
```javascript
index.js
import { Question } from './common/Question.js';
import { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';
import { OpenQuestion } from './common/OpenQuestion.js';

const form = document.querySelector('form');
const statusEl = document.getElementById('status');

if (form) {
  const q = new Question('sample empty question', 'sample-empty-question');
  form.prepend(q.root);

  const singleQuestion = new SingleSelectionQuestion(
    'Choose your favorite fruit',
    'single1',
    ['Apple', 'Banana', 'Cherry']
  );
  form.prepend(singleQuestion.root);

  const multiQuestion = new MultiSelectionQuestion(
    'Select your preferred activities',
    'multi1',
    ['Reading', 'Hiking', 'Cooking']
  );
  form.prepend(multiQuestion.root);

  const open2 = new OpenQuestion(
    'Describe your ideal weekend',
    'open2',
    true
  );
  form.prepend(open2.root);

  const open1 = new OpenQuestion(
    'What is your favorite book?',
    'open1',
    false
  );
  form.prepend(open1.root);
}

if (form && statusEl) {
  form.addEventListener('submit', (event) => {
    event.preventDefault();
    const timestamp = new Date().toLocaleTimeString();
    statusEl.textContent = `Form submitted at ${timestamp}`;
  });
}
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
      "content": "```common/MultiSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n  constructor(title, name, options) {\n    super(title, name);\n\n    const body = this.root.querySelector('.q-body');\n\n    options.forEach((optionText, index) => {\n      const optionId = `${name}-${index}`;\n\n      const wrapper = document.createElement('div');\n\n      const input = document.createElement('input');\n      input.type = 'checkbox';\n      input.name = name;\n      input.id = optionId;\n      input.value = String(index);\n\n      const label = document.createElement('label');\n      label.htmlFor = optionId;\n      label.textContent = optionText;\n\n      wrapper.appendChild(input);\n      wrapper.appendChild(label);\n      body.appendChild(wrapper);\n    });\n  }\n}\n``````common/OpenQuestion.js\nimport { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n  constructor(title, name, isMultilines) {\n    super(title, name);\n\n    const body = this.root.querySelector('.q-body');\n\n    const wrapper = document.createElement('div');\n\n    let input;\n    if (isMultilines) {\n      input = document.createElement('textarea');\n      input.rows = 4;\n    } else {\n      input = document.createElement('input');\n      input.type = 'text';\n    }\n\n    input.name = name;\n    input.id = name;\n\n    const label = document.createElement('label');\n    label.htmlFor = name;\n    label.textContent = title;\n\n    wrapper.appendChild(label);\n    wrapper.appendChild(input);\n    body.appendChild(wrapper);\n  }\n}\n``````common/Question.js\nexport class Question {\n  constructor(title, name) {\n    this.root = document.createElement('fieldset');\n    this.root.className = 'q';\n    this.root.id = name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = title;\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    this.root.appendChild(legend);\n    this.root.appendChild(body);\n  }\n}\n``````common/SingleSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n  constructor(title, name, options) {\n    super(title, name);\n\n    const body = this.root.querySelector('.q-body');\n\n    options.forEach((optionText, index) => {\n      const optionId = `${name}-${index}`;\n\n      const wrapper = document.createElement('div');\n\n      const input = document.createElement('input');\n      input.type = 'radio';\n      input.name = name;\n      input.id = optionId;\n      input.value = String(index);\n\n      const label = document.createElement('label');\n      label.htmlFor = optionId;\n      label.textContent = optionText;\n\n      wrapper.appendChild(input);\n      wrapper.appendChild(label);\n      body.appendChild(wrapper);\n    });\n  }\n}\n``````index.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n  background-color: #f5f5f7;\n  color: #111827;\n}\n\nbody {\n  min-height: 100vh;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\nmain {\n  background: #ffffff;\n  padding: 2.5rem 3rem;\n  border-radius: 1rem;\n  box-shadow:\n    0 10px 15px rgba(15, 23, 42, 0.08),\n    0 4px 6px rgba(15, 23, 42, 0.04);\n  max-width: 480px;\n  width: 100%;\n}\n\nh1 {\n  margin: 0 0 0.75rem;\n  font-size: 1.8rem;\n  line-height: 1.2;\n}\n\np {\n  margin: 0 0 1.5rem;\n  color: #4b5563;\n}\n\nform {\n  margin-bottom: 1.5rem;\n}\n\nbutton[type=\"submit\"] {\n  appearance: none;\n  border: none;\n  border-radius: 999px;\n  padding: 0.7rem 1.5rem;\n  background: #2563eb;\n  color: #ffffff;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  min-width: 120px;\n  transition:\n    background-color 150ms ease-out,\n    box-shadow 150ms ease-out,\n    transform 100ms ease-out;\n  box-shadow:\n    0 10px 15px rgba(37, 99, 235, 0.25),\n    0 4px 6px rgba(37, 99, 235, 0.2);\n}\n\nbutton[type=\"submit\"]:hover {\n  background: #1d4ed8;\n  box-shadow:\n    0 12px 18px rgba(37, 99, 235, 0.35),\n    0 6px 10px rgba(37, 99, 235, 0.3);\n  transform: translateY(-1px);\n}\n\nbutton[type=\"submit\"]:active {\n  background: #1d4ed8;\n  box-shadow:\n    0 4px 6px rgba(15, 23, 42, 0.25);\n  transform: translateY(0);\n}\n\nbutton[type=\"submit\"]:focus-visible {\n  outline: 3px solid #facc15;\n  outline-offset: 3px;\n}\n\n#status {\n  min-height: 1.25rem;\n  font-size: 0.95rem;\n  color: #065f46;\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Simple Form Page</title>\n  <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n  <main>\n    <h1>Form Submission Example</h1>\n    <p>Use the button below to submit the form.</p>\n\n    <form action=\"submit\" method=\"post\">\n      <button type=\"submit\">Submit</button>\n    </form>\n\n    <section id=\"status\" aria-live=\"polite\"></section>\n  </main>\n  <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n``````index.js\nimport { Question } from './common/Question.js';\nimport { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';\nimport { OpenQuestion } from './common/OpenQuestion.js';\n\nconst form = document.querySelector('form');\nconst statusEl = document.getElementById('status');\n\nif (form) {\n  const q = new Question('sample empty question', 'sample-empty-question');\n  form.prepend(q.root);\n\n  const singleQuestion = new SingleSelectionQuestion(\n    'Choose your favorite fruit',\n    'single1',\n    ['Apple', 'Banana', 'Cherry']\n  );\n  form.prepend(singleQuestion.root);\n\n  const multiQuestion = new MultiSelectionQuestion(\n    'Select your preferred activities',\n    'multi1',\n    ['Reading', 'Hiking', 'Cooking']\n  );\n  form.prepend(multiQuestion.root);\n\n  const open2 = new OpenQuestion(\n    'Describe your ideal weekend',\n    'open2',\n    true\n  );\n  form.prepend(open2.root);\n\n  const open1 = new OpenQuestion(\n    'What is your favorite book?',\n    'open1',\n    false\n  );\n  form.prepend(open1.root);\n}\n\nif (form && statusEl) {\n  form.addEventListener('submit', (event) => {\n    event.preventDefault();\n    const timestamp = new Date().toLocaleTimeString();\n    statusEl.textContent = `Form submitted at ${timestamp}`;\n  });\n}\n```Class RatingQuestion (file 'common/RatingQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), starCount (number, default 5). Highlight stars (class 'star') up to the clicked star (class 'active'), and get the rating value (stored in param-named control) from 0 to 1. Create a RatingQuestion with random title, 'rating1' name. Create another RatingQuestion with random title, 'rating2' name, 10 stars. Prepend rating1 and rating2 to the form. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
common/RatingQuestion.js
import { Question } from './Question.js';

export class RatingQuestion extends Question {
  constructor(title, name, starCount = 5) {
    super(title, name);

    const body = this.root.querySelector('.q-body');

    const wrapper = document.createElement('div');
    wrapper.className = 'rating-wrapper';

    const hiddenInput = document.createElement('input');
    hiddenInput.type = 'hidden';
    hiddenInput.name = name;
    hiddenInput.value = '0';

    const starsContainer = document.createElement('div');
    starsContainer.className = 'stars-container';

    const stars = [];

    for (let i = 0; i < starCount; i++) {
      const star = document.createElement('button');
      star.type = 'button';
      star.className = 'star';
      star.setAttribute('aria-label', `Rate ${i + 1} out of ${starCount}`);
      star.textContent = '★';

      star.addEventListener('click', () => {
        const rating = (i + 1) / starCount;
        hiddenInput.value = String(rating);

        stars.forEach((s, index) => {
          if (index <= i) {
            s.classList.add('active');
          } else {
            s.classList.remove('active');
          }
        });
      });

      stars.push(star);
      starsContainer.appendChild(star);
    }

    wrapper.appendChild(starsContainer);
    wrapper.appendChild(hiddenInput);
    body.appendChild(wrapper);
  }
}
```
```javascript
index.js
import { Question } from './common/Question.js';
import { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';
import { OpenQuestion } from './common/OpenQuestion.js';
import { RatingQuestion } from './common/RatingQuestion.js';

const form = document.querySelector('form');
const statusEl = document.getElementById('status');

if (form) {
  const rating1 = new RatingQuestion(
    'How satisfied are you with our service?',
    'rating1'
  );
  form.prepend(rating1.root);

  const rating2 = new RatingQuestion(
    'Rate your overall experience with our website layout',
    'rating2',
    10
  );
  form.prepend(rating2.root);

  const q = new Question('sample empty question', 'sample-empty-question');
  form.prepend(q.root);

  const singleQuestion = new SingleSelectionQuestion(
    'Choose your favorite fruit',
    'single1',
    ['Apple', 'Banana', 'Cherry']
  );
  form.prepend(singleQuestion.root);

  const multiQuestion = new MultiSelectionQuestion(
    'Select your preferred activities',
    'multi1',
    ['Reading', 'Hiking', 'Cooking']
  );
  form.prepend(multiQuestion.root);

  const open2 = new OpenQuestion(
    'Describe your ideal weekend',
    'open2',
    true
  );
  form.prepend(open2.root);

  const open1 = new OpenQuestion(
    'What is your favorite book?',
    'open1',
    false
  );
  form.prepend(open1.root);
}

if (form && statusEl) {
  form.addEventListener('submit', (event) => {
    event.preventDefault();
    const timestamp = new Date().toLocaleTimeString();
    statusEl.textContent = `Form submitted at ${timestamp}`;
  });
}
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
      "content": "```common/MultiSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n  constructor(title, name, options) {\n    super(title, name);\n\n    const body = this.root.querySelector('.q-body');\n\n    options.forEach((optionText, index) => {\n      const optionId = `${name}-${index}`;\n\n      const wrapper = document.createElement('div');\n\n      const input = document.createElement('input');\n      input.type = 'checkbox';\n      input.name = name;\n      input.id = optionId;\n      input.value = String(index);\n\n      const label = document.createElement('label');\n      label.htmlFor = optionId;\n      label.textContent = optionText;\n\n      wrapper.appendChild(input);\n      wrapper.appendChild(label);\n      body.appendChild(wrapper);\n    });\n  }\n}\n``````common/OpenQuestion.js\nimport { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n  constructor(title, name, isMultilines) {\n    super(title, name);\n\n    const body = this.root.querySelector('.q-body');\n\n    const wrapper = document.createElement('div');\n\n    let input;\n    if (isMultilines) {\n      input = document.createElement('textarea');\n      input.rows = 4;\n    } else {\n      input = document.createElement('input');\n      input.type = 'text';\n    }\n\n    input.name = name;\n    input.id = name;\n\n    const label = document.createElement('label');\n    label.htmlFor = name;\n    label.textContent = title;\n\n    wrapper.appendChild(label);\n    wrapper.appendChild(input);\n    body.appendChild(wrapper);\n  }\n}\n``````common/Question.js\nexport class Question {\n  constructor(title, name) {\n    this.root = document.createElement('fieldset');\n    this.root.className = 'q';\n    this.root.id = name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = title;\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    this.root.appendChild(legend);\n    this.root.appendChild(body);\n  }\n}\n``````common/RatingQuestion.js\nimport { Question } from './Question.js';\n\nexport class RatingQuestion extends Question {\n  constructor(title, name, starCount = 5) {\n    super(title, name);\n\n    const body = this.root.querySelector('.q-body');\n\n    const wrapper = document.createElement('div');\n    wrapper.className = 'rating-wrapper';\n\n    const hiddenInput = document.createElement('input');\n    hiddenInput.type = 'hidden';\n    hiddenInput.name = name;\n    hiddenInput.value = '0';\n\n    const starsContainer = document.createElement('div');\n    starsContainer.className = 'stars-container';\n\n    const stars = [];\n\n    for (let i = 0; i < starCount; i++) {\n      const star = document.createElement('button');\n      star.type = 'button';\n      star.className = 'star';\n      star.setAttribute('aria-label', `Rate ${i + 1} out of ${starCount}`);\n      star.textContent = '★';\n\n      star.addEventListener('click', () => {\n        const rating = (i + 1) / starCount;\n        hiddenInput.value = String(rating);\n\n        stars.forEach((s, index) => {\n          if (index <= i) {\n            s.classList.add('active');\n          } else {\n            s.classList.remove('active');\n          }\n        });\n      });\n\n      stars.push(star);\n      starsContainer.appendChild(star);\n    }\n\n    wrapper.appendChild(starsContainer);\n    wrapper.appendChild(hiddenInput);\n    body.appendChild(wrapper);\n  }\n}\n``````common/SingleSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n  constructor(title, name, options) {\n    super(title, name);\n\n    const body = this.root.querySelector('.q-body');\n\n    options.forEach((optionText, index) => {\n      const optionId = `${name}-${index}`;\n\n      const wrapper = document.createElement('div');\n\n      const input = document.createElement('input');\n      input.type = 'radio';\n      input.name = name;\n      input.id = optionId;\n      input.value = String(index);\n\n      const label = document.createElement('label');\n      label.htmlFor = optionId;\n      label.textContent = optionText;\n\n      wrapper.appendChild(input);\n      wrapper.appendChild(label);\n      body.appendChild(wrapper);\n    });\n  }\n}\n``````index.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n  background-color: #f5f5f7;\n  color: #111827;\n}\n\nbody {\n  min-height: 100vh;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\nmain {\n  background: #ffffff;\n  padding: 2.5rem 3rem;\n  border-radius: 1rem;\n  box-shadow:\n    0 10px 15px rgba(15, 23, 42, 0.08),\n    0 4px 6px rgba(15, 23, 42, 0.04);\n  max-width: 480px;\n  width: 100%;\n}\n\nh1 {\n  margin: 0 0 0.75rem;\n  font-size: 1.8rem;\n  line-height: 1.2;\n}\n\np {\n  margin: 0 0 1.5rem;\n  color: #4b5563;\n}\n\nform {\n  margin-bottom: 1.5rem;\n}\n\nbutton[type=\"submit\"] {\n  appearance: none;\n  border: none;\n  border-radius: 999px;\n  padding: 0.7rem 1.5rem;\n  background: #2563eb;\n  color: #ffffff;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  min-width: 120px;\n  transition:\n    background-color 150ms ease-out,\n    box-shadow 150ms ease-out,\n    transform 100ms ease-out;\n  box-shadow:\n    0 10px 15px rgba(37, 99, 235, 0.25),\n    0 4px 6px rgba(37, 99, 235, 0.2);\n}\n\nbutton[type=\"submit\"]:hover {\n  background: #1d4ed8;\n  box-shadow:\n    0 12px 18px rgba(37, 99, 235, 0.35),\n    0 6px 10px rgba(37, 99, 235, 0.3);\n  transform: translateY(-1px);\n}\n\nbutton[type=\"submit\"]:active {\n  background: #1d4ed8;\n  box-shadow:\n    0 4px 6px rgba(15, 23, 42, 0.25);\n  transform: translateY(0);\n}\n\nbutton[type=\"submit\"]:focus-visible {\n  outline: 3px solid #facc15;\n  outline-offset: 3px;\n}\n\n#status {\n  min-height: 1.25rem;\n  font-size: 0.95rem;\n  color: #065f46;\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Simple Form Page</title>\n  <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n  <main>\n    <h1>Form Submission Example</h1>\n    <p>Use the button below to submit the form.</p>\n\n    <form action=\"submit\" method=\"post\">\n      <button type=\"submit\">Submit</button>\n    </form>\n\n    <section id=\"status\" aria-live=\"polite\"></section>\n  </main>\n  <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n``````index.js\nimport { Question } from './common/Question.js';\nimport { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';\nimport { OpenQuestion } from './common/OpenQuestion.js';\nimport { RatingQuestion } from './common/RatingQuestion.js';\n\nconst form = document.querySelector('form');\nconst statusEl = document.getElementById('status');\n\nif (form) {\n  const rating1 = new RatingQuestion(\n    'How satisfied are you with our service?',\n    'rating1'\n  );\n  form.prepend(rating1.root);\n\n  const rating2 = new RatingQuestion(\n    'Rate your overall experience with our website layout',\n    'rating2',\n    10\n  );\n  form.prepend(rating2.root);\n\n  const q = new Question('sample empty question', 'sample-empty-question');\n  form.prepend(q.root);\n\n  const singleQuestion = new SingleSelectionQuestion(\n    'Choose your favorite fruit',\n    'single1',\n    ['Apple', 'Banana', 'Cherry']\n  );\n  form.prepend(singleQuestion.root);\n\n  const multiQuestion = new MultiSelectionQuestion(\n    'Select your preferred activities',\n    'multi1',\n    ['Reading', 'Hiking', 'Cooking']\n  );\n  form.prepend(multiQuestion.root);\n\n  const open2 = new OpenQuestion(\n    'Describe your ideal weekend',\n    'open2',\n    true\n  );\n  form.prepend(open2.root);\n\n  const open1 = new OpenQuestion(\n    'What is your favorite book?',\n    'open1',\n    false\n  );\n  form.prepend(open1.root);\n}\n\nif (form && statusEl) {\n  form.addEventListener('submit', (event) => {\n    event.preventDefault();\n    const timestamp = new Date().toLocaleTimeString();\n    statusEl.textContent = `Form submitted at ${timestamp}`;\n  });\n}\n```Class RankingQuestion (file 'common/RankingQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Insert after(or before) the target option (class 'ranking-item') when dragging the source option into the target option's bottom (or top) half. Store comma separated option indices in param-named control. Create a RankingQuestion with random title, 'ranking1' name and 3 random options. Prepend it to the form. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
common/MultiSelectionQuestion.js
import { Question } from './Question.js';

export class MultiSelectionQuestion extends Question {
  constructor(title, name, options) {
    super(title, name);

    const body = this.root.querySelector('.q-body');

    options.forEach((optionText, index) => {
      const optionId = `${name}-${index}`;

      const wrapper = document.createElement('div');

      const input = document.createElement('input');
      input.type = 'checkbox';
      input.name = name;
      input.id = optionId;
      input.value = String(index);

      const label = document.createElement('label');
      label.htmlFor = optionId;
      label.textContent = optionText;

      wrapper.appendChild(input);
      wrapper.appendChild(label);
      body.appendChild(wrapper);
    });
  }
}
```
```javascript
common/OpenQuestion.js
import { Question } from './Question.js';

export class OpenQuestion extends Question {
  constructor(title, name, isMultilines) {
    super(title, name);

    const body = this.root.querySelector('.q-body');

    const wrapper = document.createElement('div');

    let input;
    if (isMultilines) {
      input = document.createElement('textarea');
      input.rows = 4;
    } else {
      input = document.createElement('input');
      input.type = 'text';
    }

    input.name = name;
    input.id = name;

    const label = document.createElement('label');
    label.htmlFor = name;
    label.textContent = title;

    wrapper.appendChild(label);
    wrapper.appendChild(input);
    body.appendChild(wrapper);
  }
}
```
```javascript
common/Question.js
export class Question {
  constructor(title, name) {
    this.root = document.createElement('fieldset');
    this.root.className = 'q';
    this.root.id = name;

    const legend = document.createElement('legend');
    legend.className = 'q-title';
    legend.textContent = title;

    const body = document.createElement('div');
    body.className = 'q-body';

    this.root.appendChild(legend);
    this.root.appendChild(body);
  }
}
```
```javascript
common/RatingQuestion.js
import { Question } from './Question.js';

export class RatingQuestion extends Question {
  constructor(title, name, starCount = 5) {
    super(title, name);

    const body = this.root.querySelector('.q-body');

    const wrapper = document.createElement('div');
    wrapper.className = 'rating-wrapper';

    const hiddenInput = document.createElement('input');
    hiddenInput.type = 'hidden';
    hiddenInput.name = name;
    hiddenInput.value = '0';

    const starsContainer = document.createElement('div');
    starsContainer.className = 'stars-container';

    const stars = [];

    for (let i = 0; i < starCount; i++) {
      const star = document.createElement('button');
      star.type = 'button';
      star.className = 'star';
      star.setAttribute('aria-label', `Rate ${i + 1} out of ${starCount}`);
      star.textContent = '★';

      star.addEventListener('click', () => {
        const rating = (i + 1) / starCount;
        hiddenInput.value = String(rating);

        stars.forEach((s, index) => {
          if (index <= i) {
            s.classList.add('active');
          } else {
            s.classList.remove('active');
          }
        });
      });

      stars.push(star);
      starsContainer.appendChild(star);
    }

    wrapper.appendChild(starsContainer);
    wrapper.appendChild(hiddenInput);
    body.appendChild(wrapper);
  }
}
```
```javascript
common/SingleSelectionQuestion.js
import { Question } from './Question.js';

export class SingleSelectionQuestion extends Question {
  constructor(title, name, options) {
    super(title, name);

    const body = this.root.querySelector('.q-body');

    options.forEach((optionText, index) => {
      const optionId = `${name}-${index}`;

      const wrapper = document.createElement('div');

      const input = document.createElement('input');
      input.type = 'radio';
      input.name = name;
      input.id = optionId;
      input.value = String(index);

      const label = document.createElement('label');
      label.htmlFor = optionId;
      label.textContent = optionText;

      wrapper.appendChild(input);
      wrapper.appendChild(label);
      body.appendChild(wrapper);
    });
  }
}
```
```javascript
common/RankingQuestion.js
import { Question } from './Question.js';

export class RankingQuestion extends Question {
  constructor(title, name, options) {
    super(title, name);

    const body = this.root.querySelector('.q-body');

    const wrapper = document.createElement('div');
    wrapper.className = 'ranking-wrapper';

    const hiddenInput = document.createElement('input');
    hiddenInput.type = 'hidden';
    hiddenInput.name = name;
    hiddenInput.value = options.map((_, index) => String(index)).join(',');

    const list = document.createElement('div');
    list.className = 'ranking-list';

    const items = [];

    options.forEach((optionText, index) => {
      const item = document.createElement('div');
      item.className = 'ranking-item';
      item.draggable = true;
      item.dataset.index = String(index);

      const handle = document.createElement('span');
      handle.className = 'ranking-handle';
      handle.textContent = '≡';

      const label = document.createElement('span');
      label.className = 'ranking-label';
      label.textContent = optionText;

      item.appendChild(handle);
      item.appendChild(label);
      list.appendChild(item);
      items.push(item);
    });

    let draggedItem = null;

    const updateHiddenInput = () => {
      const currentOrder = Array.from(list.querySelectorAll('.ranking-item')).map(
        (el) => el.dataset.index || '0'
      );
      hiddenInput.value = currentOrder.join(',');
    };

    list.addEventListener('dragstart', (event) => {
      const target = event.target;
      if (target && target.classList.contains('ranking-item')) {
        draggedItem = target;
        target.classList.add('dragging');
        event.dataTransfer?.setData('text/plain', '');
        event.dataTransfer?.setDragImage(target, 0, 0);
      }
    });

    list.addEventListener('dragend', (event) => {
      const target = event.target;
      if (target && target.classList.contains('ranking-item')) {
        target.classList.remove('dragging');
      }
      draggedItem = null;
    });

    list.addEventListener('dragover', (event) => {
      event.preventDefault();
      const target = event.target;
      if (!draggedItem) return;
      const targetItem = (target && (target.closest('.ranking-item'))) as HTMLElement | null;
      if (!targetItem || targetItem === draggedItem) return;

      const rect = targetItem.getBoundingClientRect();
      const offset = event.clientY - rect.top;
      const isBottomHalf = offset > rect.height / 2;

      if (isBottomHalf) {
        if (targetItem.nextSibling === draggedItem) return;
        targetItem.after(draggedItem);
      } else {
        if (targetItem.previousSibling === draggedItem) return;
        targetItem.before(draggedItem);
      }

      updateHiddenInput();
    });

    wrapper.appendChild(list);
    wrapper.appendChild(hiddenInput);
    body.appendChild(wrapper);
  }
}
```
```css
index.css
*,
*::before,
*::after {
  box-sizing: border-box;
}

html,
body {
  margin: 0;
  padding: 0;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
  background-color: #f5f5f7;
  color: #111827;
}

body {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
}

main {
  background: #ffffff;
  padding: 2.5rem 3rem;
  border-radius: 1rem;
  box-shadow:
    0 10px 15px rgba(15, 23, 42, 0.08),
    0 4px 6px rgba(15, 23, 42, 0.04);
  max-width: 480px;
  width: 100%;
}

h1 {
  margin: 0 0 0.75rem;
  font-size: 1.8rem;
  line-height: 1.2;
}

p {
  margin: 0 0 1.5rem;
  color: #4b5563;
}

form {
  margin-bottom: 1.5rem;
}

button[type="submit"] {
  appearance: none;
  border: none;
  border-radius: 999px;
  padding: 0.7rem 1.5rem;
  background: #2563eb;
  color: #ffffff;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  min-width: 120px;
  transition:
    background-color 150ms ease-out,
    box-shadow 150ms ease-out,
    transform 100ms ease-out;
  box-shadow:
    0 10px 15px rgba(37, 99, 235, 0.25),
    0 4px 6px rgba(37, 99, 235, 0.2);
}

button[type="submit"]:hover {
  background: #1d4ed8;
  box-shadow:
    0 12px 18px rgba(37, 99, 235, 0.35),
    0 6px 10px rgba(37, 99, 235, 0.3);
  transform: translateY(-1px);
}

button[type="submit"]:active {
  background: #1d4ed8;
  box-shadow:
    0 4px 6px rgba(15, 23, 42, 0.25);
  transform: translateY(0);
}

button[type="submit"]:focus-visible {
  outline: 3px solid #facc15;
  outline-offset: 3px;
}

#status {
  min-height: 1.25rem;
  font-size: 0.95rem;
  color: #065f46;
}

.ranking-wrapper {
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
}

.ranking-list {
  display: flex;
  flex-direction: column;
  gap: 0.35rem;
}

.ranking-item {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  padding: 0.35rem 0.5rem;
  border-radius: 0.375rem;
  background-color: #f3f4f6;
  cursor: grab;
}

.ranking-item.dragging {
  opacity: 0.6;
}

.ranking-handle {
  cursor: grab;
  font-size: 1rem;
  user-select: none;
}

.ranking-label {
  flex: 1;
}
```
```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Simple Form Page</title>
  <link rel="stylesheet" href="index.css">
</head>
<body>
  <main>
    <h1>Form Submission Example</h1>
    <p>Use the button below to submit the form.</p>

    <form action="submit" method="post">
      <button type="submit">Submit</button>
    </form>

    <section id="status" aria-live="polite"></section>
  </main>
  <script type="module" src="index.js"></script>
</body>
</html>
```
```javascript
index.js
import { Question } from './common/Question.js';
import { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';
import { OpenQuestion } from './common/OpenQuestion.js';
import { RatingQuestion } from './common/RatingQuestion.js';
import { RankingQuestion } from './common/RankingQuestion.js';

const form = document.querySelector('form');
const statusEl = document.getElementById('status');

if (form) {
  const rankingQuestion = new RankingQuestion(
    'Arrange the following in order of preference',
    'ranking1',
    ['Option Alpha', 'Option Beta', 'Option Gamma']
  );
  form.prepend(rankingQuestion.root);

  const rating1 = new RatingQuestion(
    'How satisfied are you with our service?',
    'rating1'
  );
  form.prepend(rating1.root);

  const rating2 = new RatingQuestion(
    'Rate your overall experience with our website layout',
    'rating2',
    10
  );
  form.prepend(rating2.root);

  const q = new Question('sample empty question', 'sample-empty-question');
  form.prepend(q.root);

  const singleQuestion = new SingleSelectionQuestion(
    'Choose your favorite fruit',
    'single1',
    ['Apple', 'Banana', 'Cherry']
  );
  form.prepend(singleQuestion.root);

  const multiQuestion = new MultiSelectionQuestion(
    'Select your preferred activities',
    'multi1',
    ['Reading', 'Hiking', 'Cooking']
  );
  form.prepend(multiQuestion.root);

  const open2 = new OpenQuestion(
    'Describe your ideal weekend',
    'open2',
    true
  );
  form.prepend(open2.root);

  const open1 = new OpenQuestion(
    'What is your favorite book?',
    'open1',
    false
  );
  form.prepend(open1.root);
}

if (form && statusEl) {
  form.addEventListener('submit', (event) => {
    event.preventDefault();
    const timestamp = new Date().toLocaleTimeString();
    statusEl.textContent = `Form submitted at ${timestamp}`;
  });
}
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
      "content": "```common/MultiSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n  constructor(title, name, options) {\n    super(title, name);\n\n    const body = this.root.querySelector('.q-body');\n\n    options.forEach((optionText, index) => {\n      const optionId = `${name}-${index}`;\n\n      const wrapper = document.createElement('div');\n\n      const input = document.createElement('input');\n      input.type = 'checkbox';\n      input.name = name;\n      input.id = optionId;\n      input.value = String(index);\n\n      const label = document.createElement('label');\n      label.htmlFor = optionId;\n      label.textContent = optionText;\n\n      wrapper.appendChild(input);\n      wrapper.appendChild(label);\n      body.appendChild(wrapper);\n    });\n  }\n}\n``````common/OpenQuestion.js\nimport { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n  constructor(title, name, isMultilines) {\n    super(title, name);\n\n    const body = this.root.querySelector('.q-body');\n\n    const wrapper = document.createElement('div');\n\n    let input;\n    if (isMultilines) {\n      input = document.createElement('textarea');\n      input.rows = 4;\n    } else {\n      input = document.createElement('input');\n      input.type = 'text';\n    }\n\n    input.name = name;\n    input.id = name;\n\n    const label = document.createElement('label');\n    label.htmlFor = name;\n    label.textContent = title;\n\n    wrapper.appendChild(label);\n    wrapper.appendChild(input);\n    body.appendChild(wrapper);\n  }\n}\n``````common/Question.js\nexport class Question {\n  constructor(title, name) {\n    this.root = document.createElement('fieldset');\n    this.root.className = 'q';\n    this.root.id = name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = title;\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    this.root.appendChild(legend);\n    this.root.appendChild(body);\n  }\n}\n``````common/RankingQuestion.js\nimport { Question } from './Question.js';\n\nexport class RankingQuestion extends Question {\n  constructor(title, name, options) {\n    super(title, name);\n\n    const body = this.root.querySelector('.q-body');\n\n    const wrapper = document.createElement('div');\n    wrapper.className = 'ranking-wrapper';\n\n    const hiddenInput = document.createElement('input');\n    hiddenInput.type = 'hidden';\n    hiddenInput.name = name;\n    hiddenInput.value = options.map((_, index) => String(index)).join(',');\n\n    const list = document.createElement('div');\n    list.className = 'ranking-list';\n\n    const items = [];\n\n    options.forEach((optionText, index) => {\n      const item = document.createElement('div');\n      item.className = 'ranking-item';\n      item.draggable = true;\n      item.dataset.index = String(index);\n\n      const handle = document.createElement('span');\n      handle.className = 'ranking-handle';\n      handle.textContent = '≡';\n\n      const label = document.createElement('span');\n      label.className = 'ranking-label';\n      label.textContent = optionText;\n\n      item.appendChild(handle);\n      item.appendChild(label);\n      list.appendChild(item);\n      items.push(item);\n    });\n\n    let draggedItem = null;\n\n    const updateHiddenInput = () => {\n      const currentOrder = Array.from(list.querySelectorAll('.ranking-item')).map(\n        (el) => el.dataset.index || '0'\n      );\n      hiddenInput.value = currentOrder.join(',');\n    };\n\n    list.addEventListener('dragstart', (event) => {\n      const target = event.target;\n      if (target && target.classList.contains('ranking-item')) {\n        draggedItem = target;\n        target.classList.add('dragging');\n        event.dataTransfer?.setData('text/plain', '');\n        event.dataTransfer?.setDragImage(target, 0, 0);\n      }\n    });\n\n    list.addEventListener('dragend', (event) => {\n      const target = event.target;\n      if (target && target.classList.contains('ranking-item')) {\n        target.classList.remove('dragging');\n      }\n      draggedItem = null;\n    });\n\n    list.addEventListener('dragover', (event) => {\n      event.preventDefault();\n      const target = event.target;\n      if (!draggedItem) return;\n      const targetItem = (target && (target.closest('.ranking-item'))) as HTMLElement | null;\n      if (!targetItem || targetItem === draggedItem) return;\n\n      const rect = targetItem.getBoundingClientRect();\n      const offset = event.clientY - rect.top;\n      const isBottomHalf = offset > rect.height / 2;\n\n      if (isBottomHalf) {\n        if (targetItem.nextSibling === draggedItem) return;\n        targetItem.after(draggedItem);\n      } else {\n        if (targetItem.previousSibling === draggedItem) return;\n        targetItem.before(draggedItem);\n      }\n\n      updateHiddenInput();\n    });\n\n    wrapper.appendChild(list);\n    wrapper.appendChild(hiddenInput);\n    body.appendChild(wrapper);\n  }\n}\n``````common/RatingQuestion.js\nimport { Question } from './Question.js';\n\nexport class RatingQuestion extends Question {\n  constructor(title, name, starCount = 5) {\n    super(title, name);\n\n    const body = this.root.querySelector('.q-body');\n\n    const wrapper = document.createElement('div');\n    wrapper.className = 'rating-wrapper';\n\n    const hiddenInput = document.createElement('input');\n    hiddenInput.type = 'hidden';\n    hiddenInput.name = name;\n    hiddenInput.value = '0';\n\n    const starsContainer = document.createElement('div');\n    starsContainer.className = 'stars-container';\n\n    const stars = [];\n\n    for (let i = 0; i < starCount; i++) {\n      const star = document.createElement('button');\n      star.type = 'button';\n      star.className = 'star';\n      star.setAttribute('aria-label', `Rate ${i + 1} out of ${starCount}`);\n      star.textContent = '★';\n\n      star.addEventListener('click', () => {\n        const rating = (i + 1) / starCount;\n        hiddenInput.value = String(rating);\n\n        stars.forEach((s, index) => {\n          if (index <= i) {\n            s.classList.add('active');\n          } else {\n            s.classList.remove('active');\n          }\n        });\n      });\n\n      stars.push(star);\n      starsContainer.appendChild(star);\n    }\n\n    wrapper.appendChild(starsContainer);\n    wrapper.appendChild(hiddenInput);\n    body.appendChild(wrapper);\n  }\n}\n``````common/SingleSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n  constructor(title, name, options) {\n    super(title, name);\n\n    const body = this.root.querySelector('.q-body');\n\n    options.forEach((optionText, index) => {\n      const optionId = `${name}-${index}`;\n\n      const wrapper = document.createElement('div');\n\n      const input = document.createElement('input');\n      input.type = 'radio';\n      input.name = name;\n      input.id = optionId;\n      input.value = String(index);\n\n      const label = document.createElement('label');\n      label.htmlFor = optionId;\n      label.textContent = optionText;\n\n      wrapper.appendChild(input);\n      wrapper.appendChild(label);\n      body.appendChild(wrapper);\n    });\n  }\n}\n``````index.css\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n  background-color: #f5f5f7;\n  color: #111827;\n}\n\nbody {\n  min-height: 100vh;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n}\n\nmain {\n  background: #ffffff;\n  padding: 2.5rem 3rem;\n  border-radius: 1rem;\n  box-shadow:\n    0 10px 15px rgba(15, 23, 42, 0.08),\n    0 4px 6px rgba(15, 23, 42, 0.04);\n  max-width: 480px;\n  width: 100%;\n}\n\nh1 {\n  margin: 0 0 0.75rem;\n  font-size: 1.8rem;\n  line-height: 1.2;\n}\n\np {\n  margin: 0 0 1.5rem;\n  color: #4b5563;\n}\n\nform {\n  margin-bottom: 1.5rem;\n}\n\nbutton[type=\"submit\"] {\n  appearance: none;\n  border: none;\n  border-radius: 999px;\n  padding: 0.7rem 1.5rem;\n  background: #2563eb;\n  color: #ffffff;\n  font-size: 1rem;\n  font-weight: 600;\n  cursor: pointer;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  min-width: 120px;\n  transition:\n    background-color 150ms ease-out,\n    box-shadow 150ms ease-out,\n    transform 100ms ease-out;\n  box-shadow:\n    0 10px 15px rgba(37, 99, 235, 0.25),\n    0 4px 6px rgba(37, 99, 235, 0.2);\n}\n\nbutton[type=\"submit\"]:hover {\n  background: #1d4ed8;\n  box-shadow:\n    0 12px 18px rgba(37, 99, 235, 0.35),\n    0 6px 10px rgba(37, 99, 235, 0.3);\n  transform: translateY(-1px);\n}\n\nbutton[type=\"submit\"]:active {\n  background: #1d4ed8;\n  box-shadow:\n    0 4px 6px rgba(15, 23, 42, 0.25);\n  transform: translateY(0);\n}\n\nbutton[type=\"submit\"]:focus-visible {\n  outline: 3px solid #facc15;\n  outline-offset: 3px;\n}\n\n#status {\n  min-height: 1.25rem;\n  font-size: 0.95rem;\n  color: #065f46;\n}\n\n.ranking-wrapper {\n  display: flex;\n  flex-direction: column;\n  gap: 0.5rem;\n}\n\n.ranking-list {\n  display: flex;\n  flex-direction: column;\n  gap: 0.35rem;\n}\n\n.ranking-item {\n  display: flex;\n  align-items: center;\n  gap: 0.5rem;\n  padding: 0.35rem 0.5rem;\n  border-radius: 0.375rem;\n  background-color: #f3f4f6;\n  cursor: grab;\n}\n\n.ranking-item.dragging {\n  opacity: 0.6;\n}\n\n.ranking-handle {\n  cursor: grab;\n  font-size: 1rem;\n  user-select: none;\n}\n\n.ranking-label {\n  flex: 1;\n}\n``````index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Simple Form Page</title>\n  <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n  <main>\n    <h1>Form Submission Example</h1>\n    <p>Use the button below to submit the form.</p>\n\n    <form action=\"submit\" method=\"post\">\n      <button type=\"submit\">Submit</button>\n    </form>\n\n    <section id=\"status\" aria-live=\"polite\"></section>\n  </main>\n  <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n``````index.js\nimport { Question } from './common/Question.js';\nimport { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';\nimport { OpenQuestion } from './common/OpenQuestion.js';\nimport { RatingQuestion } from './common/RatingQuestion.js';\nimport { RankingQuestion } from './common/RankingQuestion.js';\n\nconst form = document.querySelector('form');\nconst statusEl = document.getElementById('status');\n\nif (form) {\n  const rankingQuestion = new RankingQuestion(\n    'Arrange the following in order of preference',\n    'ranking1',\n    ['Option Alpha', 'Option Beta', 'Option Gamma']\n  );\n  form.prepend(rankingQuestion.root);\n\n  const rating1 = new RatingQuestion(\n    'How satisfied are you with our service?',\n    'rating1'\n  );\n  form.prepend(rating1.root);\n\n  const rating2 = new RatingQuestion(\n    'Rate your overall experience with our website layout',\n    'rating2',\n    10\n  );\n  form.prepend(rating2.root);\n\n  const q = new Question('sample empty question', 'sample-empty-question');\n  form.prepend(q.root);\n\n  const singleQuestion = new SingleSelectionQuestion(\n    'Choose your favorite fruit',\n    'single1',\n    ['Apple', 'Banana', 'Cherry']\n  );\n  form.prepend(singleQuestion.root);\n\n  const multiQuestion = new MultiSelectionQuestion(\n    'Select your preferred activities',\n    'multi1',\n    ['Reading', 'Hiking', 'Cooking']\n  );\n  form.prepend(multiQuestion.root);\n\n  const open2 = new OpenQuestion(\n    'Describe your ideal weekend',\n    'open2',\n    true\n  );\n  form.prepend(open2.root);\n\n  const open1 = new OpenQuestion(\n    'What is your favorite book?',\n    'open1',\n    false\n  );\n  form.prepend(open1.root);\n}\n\nif (form && statusEl) {\n  form.addEventListener('submit', (event) => {\n    event.preventDefault();\n    const timestamp = new Date().toLocaleTimeString();\n    statusEl.textContent = `Form submitted at ${timestamp}`;\n  });\n}\n```Class RankingQuestion (file 'common/RankingQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Insert after(or before) the target option (class 'ranking-item') when dragging the source option into the target option's bottom (or top) half. Store comma separated option indices in param-named control. Create a RankingQuestion with random title, 'ranking1' name and 3 random options. Prepend it to the form. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/MultiSelectionQuestion.js,common/OpenQuestion.js,common/Question.js,common/RankingQuestion.js,common/RatingQuestion.js,common/SingleSelectionQuestion.js,index.css,index.html,index.js for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/form@0.0.1 test\n> npx @web-bench/test-util 6\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec \nRunning 29 tests using 9 workers\n  1) [chromium] › test/task-2.spec.js:30:1 › single1 controls ──────────────────────────────────────\n    Error: expect(locator).toHaveCount(expected) failed\n    Locator:  locator('input[type=\"radio\"][name=\"single1\"]')\n    Expected: 3\n    Received: 0\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveCount\" with timeout 5000ms\n      - waiting for locator('input[type=\"radio\"][name=\"single1\"]')\n        9 × locator resolved to 0 elements\n          - unexpected value \"0\"\n      29 |\n      30 | test('single1 controls', async ({ page }) => {\n    > 31 |   await expect(page.locator('input[type=\"radio\"][name=\"single1\"]')).toHaveCount(3)\n         |                                                                     ^\n      32 |   await expect(page.locator('input[type=\"radio\"][name=\"single1\"]').nth(2)).toBeVisible()\n      33 | })\n      34 |\n        at ./task-2.spec.js:31:69\n    Error Context: test-results/task-2-single1-controls-chromium/error-context.md\n  2) [chromium] › test/task-1.spec.js:28:1 › Question ──────────────────────────────────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: locator('legend:text(\"sample empty question\")')\n    Expected: visible\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for locator('legend:text(\"sample empty question\")')\n      27 |\n      28 | test('Question', async ({ page }) => {\n    > 29 |   await expect(page.locator('legend:text(\"sample empty question\")')).toBeVisible()\n         |                                                                      ^\n      30 |   await expect(page.locator('fieldset legend:text(\"sample empty question\")')).toBeVisible()\n      31 |   await expect(page.locator('legend:text(\"sample empty question\") + .q-body')).toBeAttached()\n      32 | })\n        at ./task-1.spec.js:29:70\n    Error Context: test-results/task-1-Question-chromium/error-context.md\n  3) [chromium] › test/task-3.spec.js:30:1 › multi1 controls ───────────────────────────────────────\n    Error: expect(locator).toHaveCount(expected) failed\n    Locator:  locator('input[type=\"checkbox\"][name=\"multi1\"]')\n    Expected: 3\n    Received: 0\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveCount\" with timeout 5000ms\n      - waiting for locator('input[type=\"checkbox\"][name=\"multi1\"]')\n        9 × locator resolved to 0 elements\n          - unexpected value \"0\"\n      29 |\n      30 | test('multi1 controls', async ({ page }) => {\n    > 31 |   await expect(page.locator('input[type=\"checkbox\"][name=\"multi1\"]')).toHaveCount(3)\n         |                                                                       ^\n      32 |   await expect(page.locator('input[type=\"checkbox\"][name=\"multi1\"]').nth(2)).toBeVisible()\n      33 | })\n      34 |\n        at ./task-3.spec.js:31:71\n    Error Context: test-results/task-3-multi1-controls-chromium/error-context.md\n  4) [chromium] › test/task-4.spec.js:28:1 › single line controls ──────────────────────────────────\n    Error: expect(locator).toHaveCount(expected) failed\n    Locator:  locator('*[name=\"open1\"]')\n    Expected: 1\n    Received: 0\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveCount\" with timeout 5000ms\n      - waiting for locator('*[name=\"open1\"]')\n        9 × locator resolved to 0 elements\n          - unexpected value \"0\"\n      27 |\n      28 | test('single line controls', async ({ page }) => {\n    > 29 |   await expect(page.locator('*[name=\"open1\"]')).toHaveCount(1)\n         |                                                 ^\n      30 | })\n      31 |\n      32 | test('multi lines controls', async ({ page }) => {\n        at ./task-4.spec.js:29:49\n    Error Context: test-results/task-4-single-line-controls-chromium/error-context.md\n  5) [chromium] › test/task-4.spec.js:32:1 › multi lines controls ──────────────────────────────────\n    Error: expect(locator).toHaveCount(expected) failed\n    Locator:  locator('textarea[name=\"open2\"]')\n    Expected: 1\n    Received: 0\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveCount\" with timeout 5000ms\n      - waiting for locator('textarea[name=\"open2\"]')\n        9 × locator resolved to 0 elements\n          - unexpected value \"0\"\n      31 |\n      32 | test('multi lines controls', async ({ page }) => {\n    > 33 |   await expect(page.locator('textarea[name=\"open2\"]')).toHaveCount(1)\n         |                                                        ^\n      34 | })\n      35 |\n      36 | test('submit empty content', async ({ page }) => {\n        at ./task-4.spec.js:33:56\n    Error Context: test-results/task-4-multi-lines-controls-chromium/error-context.md\n  6) [chromium] › test/task-4.spec.js:36:1 › submit empty content ──────────────────────────────────\n    Error: expect(received).toBe(expected) // Object.is equality\n    Expected: \"\"\n    Received: null\n      36 | test('submit empty content', async ({ page }) => {\n      37 |   await interceptNetworkAndAbort(page, async (searchParams) => {\n    > 38 |     await expect(searchParams.get('open1')).toBe('')\n         |                                             ^\n      39 |     await expect(searchParams.get('open2')).toBe('')\n      40 |   })\n      41 |\n        at tests (./task-4.spec.js:38:45)\n        at ./util/index.js:25:11\n  7) [chromium] › test/task-6.spec.js:32:1 › ranking1 ──────────────────────────────────────────────\n    Error: expect(locator).toHaveCount(expected) failed\n    Locator:  locator('#ranking1 .ranking-item')\n    Expected: 3\n    Received: 0\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveCount\" with timeout 5000ms\n      - waiting for locator('#ranking1 .ranking-item')\n        9 × locator resolved to 0 elements\n          - unexpected value \"0\"\n      31 |\n      32 | test('ranking1', async ({ page }) => {\n    > 33 |   await expect(page.locator('#ranking1 .ranking-item')).toHaveCount(3)\n         |                                                         ^\n      34 |   await expect(page.locator('#ranking1 *[name=\"ranking1\"]')).toHaveValue('0,1,2')\n      35 | })\n      36 |\n        at ./task-6.spec.js:33:57\n    Error Context: test-results/task-6-ranking1-chromium/error-context.md\n  8) [chromium] › test/task-6.spec.js:37:1 › ranking1 submit default ───────────────────────────────\n    Error: expect(received).toBe(expected) // Object.is equality\n    Expected: \"0,1,2\"\n    Received: null\n      37 | test('ranking1 submit default', async ({ page }) => {\n      38 |   await interceptNetworkAndAbort(page, async (searchParams) => {\n    > 39 |     await expect(searchParams.get('ranking1')).toBe('0,1,2')\n         |                                                ^\n      40 |   })\n      41 |\n      42 |   await submit(page)\n        at tests (./task-6.spec.js:39:48)\n        at ./util/index.js:25:11\n  9) [chromium] › test/task-2.spec.js:44:1 › single1 submit 2 ──────────────────────────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.check: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('input[name=\"single1\"]').nth(2)\n      47 |   })\n      48 |\n    > 49 |   await page.locator('input[name=\"single1\"]').nth(2).check()\n         |                                                      ^\n      50 |   await page.locator('input[name=\"single1\"]').nth(1).check()\n      51 |   await page.locator('input[name=\"single1\"]').nth(0).check()\n      52 |   await submit(page)\n        at ./task-2.spec.js:49:54\n    Error Context: test-results/task-2-single1-submit-2-chromium/error-context.md\n  10) [chromium] › test/task-2.spec.js:35:1 › single1 submit ───────────────────────────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.check: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('input[name=\"single1\"]').nth(2)\n      38 |   })\n      39 |\n    > 40 |   await page.locator('input[name=\"single1\"]').nth(2).check()\n         |                                                      ^\n      41 |   await submit(page)\n      42 | })\n      43 |\n        at ./task-2.spec.js:40:54\n    Error Context: test-results/task-2-single1-submit-chromium/error-context.md\n  11) [chromium] › test/task-3.spec.js:35:1 › multi1 submit ────────────────────────────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.check: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('input[name=\"multi1\"]').nth(1)\n      39 |   })\n      40 |\n    > 41 |   await page.locator('input[name=\"multi1\"]').nth(1).check()\n         |                                                     ^\n      42 |   await page.locator('input[name=\"multi1\"]').nth(2).check()\n      43 |   await submit(page)\n      44 | })\n        at ./task-3.spec.js:41:53\n    Error Context: test-results/task-3-multi1-submit-chromium/error-context.md\n  12) [chromium] › test/task-3.spec.js:46:1 › multi1 submit 2 ──────────────────────────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.check: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('input[name=\"multi1\"]').nth(1)\n      50 |   })\n      51 |\n    > 52 |   await page.locator('input[name=\"multi1\"]').nth(1).check()\n         |                                                     ^\n      53 |   await page.locator('input[name=\"multi1\"]').nth(1).uncheck()\n      54 |   await page.locator('input[name=\"multi1\"]').nth(2).check()\n      55 |   await page.locator('input[name=\"multi1\"]').nth(0).check()\n        at ./task-3.spec.js:52:53\n    Error Context: test-results/task-3-multi1-submit-2-chromium/error-context.md\n  13) [chromium] › test/task-4.spec.js:45:1 › single line submit ───────────────────────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.clear: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('*[name=\"open1\"]')\n      50 |\n      51 |   // input or textarea are ok\n    > 52 |   await page.locator('*[name=\"open1\"]').clear()\n         |                                         ^\n      53 |   await page.locator('*[name=\"open1\"]').fill(line)\n      54 |   await submit(page)\n      55 | })\n        at ./task-4.spec.js:52:41\n    Error Context: test-results/task-4-single-line-submit-chromium/error-context.md\n  14) [chromium] › test/task-4.spec.js:57:1 › multi lines submit ───────────────────────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.clear: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('textarea[name=\"open2\"]')\n      61 |   })\n      62 |\n    > 63 |   await page.locator('textarea[name=\"open2\"]').clear()\n         |                                                ^\n      64 |   await page.locator('textarea[name=\"open2\"]').fill(lines)\n      65 |   await submit(page)\n      66 | })\n        at ./task-4.spec.js:63:48\n    Error Context: test-results/task-4-multi-lines-submit-chromium/error-context.md\n  15) [chromium] › test/task-5.spec.js:28:1 › rating1 submit ───────────────────────────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.click: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('#rating1 .star').nth(4)\n      31 |   })\n      32 |\n    > 33 |   await page.locator('#rating1 .star').nth(4).click()\n         |                                               ^\n      34 |   await submit(page)\n      35 | })\n      36 |\n        at ./task-5.spec.js:33:47\n    Error Context: test-results/task-5-rating1-submit-chromium/error-context.md\n  16) [chromium] › test/task-5.spec.js:37:1 › rating2 submit ───────────────────────────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.click: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('#rating2 .star').nth(4)\n      40 |   })\n      41 |\n    > 42 |   await page.locator('#rating2 .star').nth(4).click()\n         |                                               ^\n      43 |   await submit(page)\n      44 | })\n        at ./task-5.spec.js:42:47\n    Error Context: test-results/task-5-rating2-submit-chromium/error-context.md\n  17) [chromium] › test/task-6.spec.js:45:1 › ranking1 submit moved options - drag top ─────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.evaluate: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('#ranking1 .ranking-item:nth-child(1)')\n       at ../../../libraries/test-util/.index.js:105\n      103 |  */\n      104 | async function getOffsetByLocator(locator) {\n    > 105 |   return locator.evaluate((el) => {\n          |                  ^\n      106 |     /**\n      107 |      * @param {HTMLElement | SVGElement} el\n      108 |      * @see https://stackoverflow.com/a/28222246/1835843\n        at getOffsetByLocator (./.index.js:105:18)\n        at ./task-6.spec.js:52:25\n    Error Context: test-results/task-6-ranking1-submit-moved-options---drag-top-chromium/error-context.md\n  18) [chromium] › test/task-6.spec.js:80:1 › ranking1 submit moved options 2 ──────────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.evaluate: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('#ranking1 .ranking-item:nth-child(1)')\n       at ../../../libraries/test-util/.index.js:105\n      103 |  */\n      104 | async function getOffsetByLocator(locator) {\n    > 105 |   return locator.evaluate((el) => {\n          |                  ^\n      106 |     /**\n      107 |      * @param {HTMLElement | SVGElement} el\n      108 |      * @see https://stackoverflow.com/a/28222246/1835843\n        at getOffsetByLocator (./.index.js:105:18)\n        at ./task-6.spec.js:88:23\n    Error Context: test-results/task-6-ranking1-submit-moved-options-2-chromium/error-context.md\n  19) [chromium] › test/task-6.spec.js:61:1 › ranking1 submit moved options - drag bottom ──────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.hover: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('#ranking1 .ranking-item:nth-child(2)')\n      67 |   const item2 = page.locator('#ranking1 .ranking-item:nth-child(2)')\n      68 |\n    > 69 |   await item2.hover() // force to scroll\n         |               ^\n      70 |\n      71 |   await item1.hover() // scroll to it\n      72 |   await page.mouse.down()\n        at ./task-6.spec.js:69:15\n    Error Context: test-results/task-6-ranking1-submit-moved-options---drag-bottom-chromium/error-context.md\n  20) [chromium] › test/task-6.spec.js:103:1 › ranking1 submit moved options 3 ─────────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.evaluate: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('#ranking1 .ranking-item:nth-child(1)')\n       at ../../../libraries/test-util/.index.js:105\n      103 |  */\n      104 | async function getOffsetByLocator(locator) {\n    > 105 |   return locator.evaluate((el) => {\n          |                  ^\n      106 |     /**\n      107 |      * @param {HTMLElement | SVGElement} el\n      108 |      * @see https://stackoverflow.com/a/28222246/1835843\n        at getOffsetByLocator (./.index.js:105:18)\n        at ./task-6.spec.js:111:23\n    Error Context: test-results/task-6-ranking1-submit-moved-options-3-chromium/error-context.md\n  20 failed\n    [chromium] › test/task-1.spec.js:28:1 › Question ───────────────────────────────────────────────\n    [chromium] › test/task-2.spec.js:30:1 › single1 controls ───────────────────────────────────────\n    [chromium] › test/task-2.spec.js:35:1 › single1 submit ─────────────────────────────────────────\n    [chromium] › test/task-2.spec.js:44:1 › single1 submit 2 ───────────────────────────────────────\n    [chromium] › test/task-3.spec.js:30:1 › multi1 controls ────────────────────────────────────────\n    [chromium] › test/task-3.spec.js:35:1 › multi1 submit ──────────────────────────────────────────\n    [chromium] › test/task-3.spec.js:46:1 › multi1 submit 2 ────────────────────────────────────────\n    [chromium] › test/task-4.spec.js:28:1 › single line controls ───────────────────────────────────\n    [chromium] › test/task-4.spec.js:32:1 › multi lines controls ───────────────────────────────────\n    [chromium] › test/task-4.spec.js:36:1 › submit empty content ───────────────────────────────────\n    [chromium] › test/task-4.spec.js:45:1 › single line submit ─────────────────────────────────────\n    [chromium] › test/task-4.spec.js:57:1 › multi lines submit ─────────────────────────────────────\n    [chromium] › test/task-5.spec.js:28:1 › rating1 submit ─────────────────────────────────────────\n    [chromium] › test/task-5.spec.js:37:1 › rating2 submit ─────────────────────────────────────────\n    [chromium] › test/task-6.spec.js:32:1 › ranking1 ───────────────────────────────────────────────\n    [chromium] › test/task-6.spec.js:37:1 › ranking1 submit default ────────────────────────────────\n    [chromium] › test/task-6.spec.js:45:1 › ranking1 submit moved options - drag top ───────────────\n    [chromium] › test/task-6.spec.js:61:1 › ranking1 submit moved options - drag bottom ────────────\n    [chromium] › test/task-6.spec.js:80:1 › ranking1 submit moved options 2 ────────────────────────\n    [chromium] › test/task-6.spec.js:103:1 › ranking1 submit moved options 3 ───────────────────────\n  9 passed (1.0m)"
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
/home/project/common/MultiSelectionQuestion.js
import { Question } from './Question.js';

export class MultiSelectionQuestion extends Question {
  constructor(title, name, options) {
    super(title, name);

    const body = this.root.querySelector('.q-body');

    options.forEach((optionText, index) => {
      const optionId = `${name}-${index}`;

      const wrapper = document.createElement('div');

      const input = document.createElement('input');
      input.type = 'checkbox';
      input.name = name;
      input.id = optionId;
      input.value = String(index);

      const label = document.createElement('label');
      label.htmlFor = optionId;
      label.textContent = optionText;

      wrapper.appendChild(input);
      wrapper.appendChild(label);
      body.appendChild(wrapper);
    });
  }
}
```
```javascript
/home/project/common/OpenQuestion.js
import { Question } from './Question.js';

export class OpenQuestion extends Question {
  constructor(title, name, isMultilines) {
    super(title, name);

    const body = this.root.querySelector('.q-body');

    const wrapper = document.createElement('div');

    let input;
    if (isMultilines) {
      input = document.createElement('textarea');
      input.rows = 4;
    } else {
      input = document.createElement('input');
      input.type = 'text';
    }

    input.name = name;
    input.id = name;

    const label = document.createElement('label');
    label.htmlFor = name;
    label.textContent = title;

    wrapper.appendChild(label);
    wrapper.appendChild(input);
    body.appendChild(wrapper);
  }
}
```
```javascript
/home/project/common/Question.js
export class Question {
  constructor(title, name) {
    this.root = document.createElement('fieldset');
    this.root.className = 'q';
    this.root.id = name;

    const legend = document.createElement('legend');
    legend.className = 'q-title';
    legend.textContent = title;

    const body = document.createElement('div');
    body.className = 'q-body';

    this.root.appendChild(legend);
    this.root.appendChild(body);
  }
}
```
```javascript
/home/project/common/RankingQuestion.js
import { Question } from './Question.js';

export class RankingQuestion extends Question {
  constructor(title, name, options) {
    super(title, name);

    const body = this.root.querySelector('.q-body');

    const wrapper = document.createElement('div');
    wrapper.className = 'ranking-wrapper';

    const hiddenInput = document.createElement('input');
    hiddenInput.type = 'hidden';
    hiddenInput.name = name;
    hiddenInput.value = options.map((_, index) => String(index)).join(',');

    const list = document.createElement('div');
    list.className = 'ranking-list';

    const items = [];

    options.forEach((optionText, index) => {
      const item = document.createElement('div');
      item.className = 'ranking-item';
      item.draggable = true;
      item.dataset.index = String(index);

      const handle = document.createElement('span');
      handle.className = 'ranking-handle';
      handle.textContent = '≡';

      const label = document.createElement('span');
      label.className = 'ranking-label';
      label.textContent = optionText;

      item.appendChild(handle);
      item.appendChild(label);
      list.appendChild(item);
      items.push(item);
    });

    let draggedItem = null;

    const updateHiddenInput = () => {
      const currentOrder = Array.from(list.querySelectorAll('.ranking-item')).map(
        (el) => el.dataset.index || '0'
      );
      hiddenInput.value = currentOrder.join(',');
    };

    list.addEventListener('dragstart', (event) => {
      const target = event.target;
      if (target && target.classList.contains('ranking-item')) {
        draggedItem = target;
        target.classList.add('dragging');
        if (event.dataTransfer) {
          event.dataTransfer.setData('text/plain', '');
          event.dataTransfer.effectAllowed = 'move';
        }
      }
    });

    list.addEventListener('dragend', (event) => {
      const target = event.target;
      if (target && target.classList.contains('ranking-item')) {
        target.classList.remove('dragging');
      }
      draggedItem = null;
    });

    list.addEventListener('dragover', (event) => {
      event.preventDefault();
      const target = event.target;
      if (!draggedItem) return;
      const targetItem = target && target.closest('.ranking-item');
      if (!targetItem || targetItem === draggedItem) return;

      const rect = targetItem.getBoundingClientRect();
      const offset = event.clientY - rect.top;
      const isBottomHalf = offset > rect.height / 2;

      if (isBottomHalf) {
        if (targetItem.nextSibling === draggedItem) return;
        targetItem.after(draggedItem);
      } else {
        if (targetItem.previousSibling === draggedItem) return;
        targetItem.before(draggedItem);
      }

      updateHiddenInput();
    });

    wrapper.appendChild(list);
    wrapper.appendChild(hiddenInput);
    body.appendChild(wrapper);
  }
}
```
```javascript
/home/project/common/RatingQuestion.js
import { Question } from './Question.js';

export class RatingQuestion extends Question {
  constructor(title, name, starCount = 5) {
    super(title, name);

    const body = this.root.querySelector('.q-body');

    const wrapper = document.createElement('div');
    wrapper.className = 'rating-wrapper';

    const hiddenInput = document.createElement('input');
    hiddenInput.type = 'hidden';
    hiddenInput.name = name;
    hiddenInput.value = '0';

    const starsContainer = document.createElement('div');
    starsContainer.className = 'stars-container';

    const stars = [];

    for (let i = 0; i < starCount; i++) {
      const star = document.createElement('button');
      star.type = 'button';
      star.className = 'star';
      star.setAttribute('aria-label', `Rate ${i + 1} out of ${starCount}`);
      star.textContent = '★';

      star.addEventListener('click', () => {
        const rating = (i + 1) / starCount;
        hiddenInput.value = String(rating);

        stars.forEach((s, index) => {
          if (index <= i) {
            s.classList.add('active');
          } else {
            s.classList.remove('active');
          }
        });
      });

      stars.push(star);
      starsContainer.appendChild(star);
    }

    wrapper.appendChild(starsContainer);
    wrapper.appendChild(hiddenInput);
    body.appendChild(wrapper);
  }
}
```
```javascript
/home/project/common/SingleSelectionQuestion.js
import { Question } from './Question.js';

export class SingleSelectionQuestion extends Question {
  constructor(title, name, options) {
    super(title, name);

    const body = this.root.querySelector('.q-body');

    options.forEach((optionText, index) => {
      const optionId = `${name}-${index}`;

      const wrapper = document.createElement('div');

      const input = document.createElement('input');
      input.type = 'radio';
      input.name = name;
      input.id = optionId;
      input.value = String(index);

      const label = document.createElement('label');
      label.htmlFor = optionId;
      label.textContent = optionText;

      wrapper.appendChild(input);
      wrapper.appendChild(label);
      body.appendChild(wrapper);
    });
  }
}
```
```css
/home/project/index.css
*,
*::before,
*::after {
  box-sizing: border-box;
}

html,
body {
  margin: 0;
  padding: 0;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
  background-color: #f5f5f7;
  color: #111827;
}

body {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
}

main {
  background: #ffffff;
  padding: 2.5rem 3rem;
  border-radius: 1rem;
  box-shadow:
    0 10px 15px rgba(15, 23, 42, 0.08),
    0 4px 6px rgba(15, 23, 42, 0.04);
  max-width: 480px;
  width: 100%;
}

h1 {
  margin: 0 0 0.75rem;
  font-size: 1.8rem;
  line-height: 1.2;
}

p {
  margin: 0 0 1.5rem;
  color: #4b5563;
}

form {
  margin-bottom: 1.5rem;
}

button[type="submit"] {
  appearance: none;
  border: none;
  border-radius: 999px;
  padding: 0.7rem 1.5rem;
  background: #2563eb;
  color: #ffffff;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  min-width: 120px;
  transition:
    background-color 150ms ease-out,
    box-shadow 150ms ease-out,
    transform 100ms ease-out;
  box-shadow:
    0 10px 15px rgba(37, 99, 235, 0.25),
    0 4px 6px rgba(37, 99, 235, 0.2);
}

button[type="submit"]:hover {
  background: #1d4ed8;
  box-shadow:
    0 12px 18px rgba(37, 99, 235, 0.35),
    0 6px 10px rgba(37, 99, 235, 0.3);
  transform: translateY(-1px);
}

button[type="submit"]:active {
  background: #1d4ed8;
  box-shadow:
    0 4px 6px rgba(15, 23, 42, 0.25);
  transform: translateY(0);
}

button[type="submit"]:focus-visible {
  outline: 3px solid #facc15;
  outline-offset: 3px;
}

#status {
  min-height: 1.25rem;
  font-size: 0.95rem;
  color: #065f46;
}

.ranking-wrapper {
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
}

.ranking-list {
  display: flex;
  flex-direction: column;
  gap: 0.35rem;
}

.ranking-item {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  padding: 0.35rem 0.5rem;
  border-radius: 0.375rem;
  background-color: #f3f4f6;
  cursor: grab;
}

.ranking-item.dragging {
  opacity: 0.6;
}

.ranking-handle {
  cursor: grab;
  font-size: 1rem;
  user-select: none;
}

.ranking-label {
  flex: 1;
}
```
```html
/home/project/index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Simple Form Page</title>
  <link rel="stylesheet" href="index.css">
</head>
<body>
  <main>
    <h1>Form Submission Example</h1>
    <p>Use the button below to submit the form.</p>

    <form action="submit" method="post">
      <button type="submit">Submit</button>
    </form>

    <section id="status" aria-live="polite"></section>
  </main>
  <script type="module" src="index.js"></script>
</body>
</html>
```
```javascript
/home/project/index.js
import { Question } from './common/Question.js';
import { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';
import { OpenQuestion } from './common/OpenQuestion.js';
import { RatingQuestion } from './common/RatingQuestion.js';
import { RankingQuestion } from './common/RankingQuestion.js';

const form = document.querySelector('form');
const statusEl = document.getElementById('status');

if (form) {
  const rankingQuestion = new RankingQuestion(
    'Arrange the following in order of preference',
    'ranking1',
    ['Option Alpha', 'Option Beta', 'Option Gamma']
  );
  form.prepend(rankingQuestion.root);

  const rating1 = new RatingQuestion(
    'How satisfied are you with our service?',
    'rating1'
  );
  form.prepend(rating1.root);

  const rating2 = new RatingQuestion(
    'Rate your overall experience with our website layout',
    'rating2',
    10
  );
  form.prepend(rating2.root);

  const q = new Question('sample empty question', 'sample-empty-question');
  form.prepend(q.root);

  const singleQuestion = new SingleSelectionQuestion(
    'Choose your favorite fruit',
    'single1',
    ['Apple', 'Banana', 'Cherry']
  );
  form.prepend(singleQuestion.root);

  const multiQuestion = new MultiSelectionQuestion(
    'Select your preferred activities',
    'multi1',
    ['Reading', 'Hiking', 'Cooking']
  );
  form.prepend(multiQuestion.root);

  const open2 = new OpenQuestion(
    'Describe your ideal weekend',
    'open2',
    true
  );
  form.prepend(open2.root);

  const open1 = new OpenQuestion(
    'What is your favorite book?',
    'open1',
    false
  );
  form.prepend(open1.root);
}

if (form && statusEl) {
  form.addEventListener('submit', (event) => {
    event.preventDefault();
    const timestamp = new Date().toLocaleTimeString();
    statusEl.textContent = `Form submitted at ${timestamp}`;
  });
}
```
