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
          "text": "Generate a page with HTML/CSS/JS (ES module) files. 'index.js' and 'index.css' are used by 'index.html'. There is a form (action is 'submit') element in page. There is a submit button in the form. Do not add more elements to the form.\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: index.css,index.html,index.js \n Do not compress the original code in file and return full file."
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
    <title>Form Page</title>
    <link rel="stylesheet" href="index.css">
</head>
<body>
    <div class="container">
        <form action="submit" method="post" id="main-form">
            <button type="submit" id="submit-btn">Submit</button>
        </form>
    </div>
    <script type="module" src="index.js"></script>
</body>
</html>
```

```css
index.css
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: system-ui, -apple-system, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f5f5;
    padding: 2rem;
}

.container {
    max-width: 600px;
    margin: 0 auto;
    background: white;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    padding: 2rem;
}

form {
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 200px;
}

button {
    background-color: #007bff;
    color: white;
    border: none;
    padding: 12px 24px;
    font-size: 16px;
    border-radius: 4px;
    cursor: pointer;
    transition: background-color 0.2s ease;
    min-width: 44px;
    min-height: 44px;
}

button:hover {
    background-color: #0056b3;
}

button:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

button:active {
    background-color: #004085;
}
```

```javascript
index.js
document.addEventListener('DOMContentLoaded', () => {
    const form = document.getElementById('main-form');
    const submitBtn = document.getElementById('submit-btn');
    
    form.addEventListener('submit', (e) => {
        e.preventDefault();
        console.log('Form submitted');
        
        submitBtn.textContent = 'Submitting...';
        submitBtn.disabled = true;
        
        setTimeout(() => {
            submitBtn.textContent = 'Submit';
            submitBtn.disabled = false;
        }, 2000);
    });
});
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
          "text": "```index.css\n* {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\nbody {\n    font-family: system-ui, -apple-system, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    padding: 2rem;\n}\n\n.container {\n    max-width: 600px;\n    margin: 0 auto;\n    background: white;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    padding: 2rem;\n}\n\nform {\n    display: flex;\n    justify-content: center;\n    align-items: center;\n    min-height: 200px;\n}\n\nbutton {\n    background-color: #007bff;\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    border-radius: 4px;\n    cursor: pointer;\n    transition: background-color 0.2s ease;\n    min-width: 44px;\n    min-height: 44px;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}\n\nbutton:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\nbutton:active {\n    background-color: #004085;\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <div class=\"container\">\n        <form action=\"submit\" method=\"post\" id=\"main-form\">\n            <button type=\"submit\" id=\"submit-btn\">Submit</button>\n        </form>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\ndocument.addEventListener('DOMContentLoaded', () => {\n    const form = document.getElementById('main-form');\n    const submitBtn = document.getElementById('submit-btn');\n    \n    form.addEventListener('submit', (e) => {\n        e.preventDefault();\n        console.log('Form submitted');\n        \n        submitBtn.textContent = 'Submitting...';\n        submitBtn.disabled = true;\n        \n        setTimeout(() => {\n            submitBtn.textContent = 'Submit';\n            submitBtn.disabled = false;\n        }, 2000);\n    });\n});\n```"
        },
        {
          "type": "text",
          "text": "JS class Question constructor params are: title (string), name (string), and has a member 'root'. 'Question.root' is a fieldset (class 'q', id equals to param name) contains a title legend (class 'q-title') and a body container (class 'q-body'). Save codes to es-module 'common/Question.js' imported by 'index.js'. Create a Question instance (title 'sample empty question') and prepend its root to the form, save codes to 'index.js'. \n Do not compress the original code in file and return full file."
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
common/Question.js
export class Question {
    constructor(title, name) {
        this.title = title;
        this.name = name;
        this.root = this.createRoot();
    }
    
    createRoot() {
        const fieldset = document.createElement('fieldset');
        fieldset.className = 'q';
        fieldset.id = this.name;
        
        const legend = document.createElement('legend');
        legend.className = 'q-title';
        legend.textContent = this.title;
        
        const body = document.createElement('div');
        body.className = 'q-body';
        
        fieldset.appendChild(legend);
        fieldset.appendChild(body);
        
        return fieldset;
    }
}
```

```javascript
index.js
import { Question } from './common/Question.js';

document.addEventListener('DOMContentLoaded', () => {
    const form = document.getElementById('main-form');
    const submitBtn = document.getElementById('submit-btn');
    
    const sampleQuestion = new Question('sample empty question', 'sample-empty-question');
    form.prepend(sampleQuestion.root);
    
    form.addEventListener('submit', (e) => {
        e.preventDefault();
        console.log('Form submitted');
        
        submitBtn.textContent = 'Submitting...';
        submitBtn.disabled = true;
        
        setTimeout(() => {
            submitBtn.textContent = 'Submit';
            submitBtn.disabled = false;
        }, 2000);
    });
});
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
          "text": "```common/Question.js\nexport class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = this.createRoot();\n    }\n    \n    createRoot() {\n        const fieldset = document.createElement('fieldset');\n        fieldset.className = 'q';\n        fieldset.id = this.name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = this.title;\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n        \n        return fieldset;\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.css\n* {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\nbody {\n    font-family: system-ui, -apple-system, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    padding: 2rem;\n}\n\n.container {\n    max-width: 600px;\n    margin: 0 auto;\n    background: white;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    padding: 2rem;\n}\n\nform {\n    display: flex;\n    justify-content: center;\n    align-items: center;\n    min-height: 200px;\n}\n\nbutton {\n    background-color: #007bff;\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    border-radius: 4px;\n    cursor: pointer;\n    transition: background-color 0.2s ease;\n    min-width: 44px;\n    min-height: 44px;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}\n\nbutton:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\nbutton:active {\n    background-color: #004085;\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <div class=\"container\">\n        <form action=\"submit\" method=\"post\" id=\"main-form\">\n            <button type=\"submit\" id=\"submit-btn\">Submit</button>\n        </form>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { Question } from './common/Question.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n    const form = document.getElementById('main-form');\n    const submitBtn = document.getElementById('submit-btn');\n    \n    const sampleQuestion = new Question('sample empty question', 'sample-empty-question');\n    form.prepend(sampleQuestion.root);\n    \n    form.addEventListener('submit', (e) => {\n        e.preventDefault();\n        console.log('Form submitted');\n        \n        submitBtn.textContent = 'Submitting...';\n        submitBtn.disabled = true;\n        \n        setTimeout(() => {\n            submitBtn.textContent = 'Submit';\n            submitBtn.disabled = false;\n        }, 2000);\n    });\n});\n```"
        },
        {
          "type": "text",
          "text": "Class SingleSelectionQuestion (file 'common/SingleSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Use radio as selection control whose value is the options index. Create a SingleSelectionQuestion with random title, 'single1' name and 3 random options. Prepend it to the form. \n Do not compress the original code in file and return full file."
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
```common/SingleSelectionQuestion.js
import { Question } from './Question.js';

export class SingleSelectionQuestion extends Question {
    constructor(title, name, options) {
        super(title, name);
        this.options = options;
        this.createOptions();
    }
    
    createOptions() {
        const body = this.root.querySelector('.q-body');
        
        this.options.forEach((option, index) => {
            const wrapper = document.createElement('div');
            wrapper.className = 'option-wrapper';
            
            const radio = document.createElement('input');
            radio.type = 'radio';
            radio.name = this.name;
            radio.id = `${this.name}-${index}`;
            radio.value = index;
            
            const label = document.createElement('label');
            label.htmlFor = `${this.name}-${index}`;
            label.textContent = option;
            
            wrapper.appendChild(radio);
            wrapper.appendChild(label);
            body.appendChild(wrapper);
        });
    }
}
```

```index.js
import { Question } from './common/Question.js';
import { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';

document.addEventListener('DOMContentLoaded', () => {
    const form = document.getElementById('main-form');
    const submitBtn = document.getElementById('submit-btn');
    
    const sampleQuestion = new Question('sample empty question', 'sample-empty-question');
    form.prepend(sampleQuestion.root);
    
    const singleQuestion = new SingleSelectionQuestion('What is your favorite color?', 'single1', ['Red', 'Blue', 'Green']);
    form.prepend(singleQuestion.root);
    
    form.addEventListener('submit', (e) => {
        e.preventDefault();
        console.log('Form submitted');
        
        submitBtn.textContent = 'Submitting...';
        submitBtn.disabled = true;
        
        setTimeout(() => {
            submitBtn.textContent = 'Submit';
            submitBtn.disabled = false;
        }, 2000);
    });
});
```

```index.css
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: system-ui, -apple-system, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f5f5;
    padding: 2rem;
}

.container {
    max-width: 600px;
    margin: 0 auto;
    background: white;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    padding: 2rem;
}

form {
    display: flex;
    flex-direction: column;
    gap: 1rem;
    min-height: 200px;
}

.q {
    border: 1px solid #ddd;
    border-radius: 4px;
    padding: 1rem;
    margin-bottom: 1rem;
}

.q-title {
    font-weight: bold;
    margin-bottom: 0.5rem;
    color: #555;
}

.q-body {
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
}

.option-wrapper {
    display: flex;
    align-items: center;
    gap: 0.5rem;
}

.option-wrapper input[type="radio"] {
    min-width: 16px;
    min-height: 16px;
}

.option-wrapper label {
    cursor: pointer;
    flex: 1;
}

button {
    background-color: #007bff;
    color: white;
    border: none;
    padding: 12px 24px;
    font-size: 16px;
    border-radius: 4px;
    cursor: pointer;
    transition: background-color 0.2s ease;
    min-width: 44px;
    min-height: 44px;
    align-self: center;
}

button:hover {
    background-color: #0056b3;
}

button:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

button:active {
    background-color: #004085;
}

button:disabled {
    background-color: #6c757d;
    cursor: not-allowed;
}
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
          "text": "```common/Question.js\nexport class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = this.createRoot();\n    }\n    \n    createRoot() {\n        const fieldset = document.createElement('fieldset');\n        fieldset.className = 'q';\n        fieldset.id = this.name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = this.title;\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n        \n        return fieldset;\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SingleSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n    \n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const wrapper = document.createElement('div');\n            wrapper.className = 'option-wrapper';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.id = `${this.name}-${index}`;\n            radio.value = index;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            label.textContent = option;\n            \n            wrapper.appendChild(radio);\n            wrapper.appendChild(label);\n            body.appendChild(wrapper);\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.css\n* {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\nbody {\n    font-family: system-ui, -apple-system, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    padding: 2rem;\n}\n\n.container {\n    max-width: 600px;\n    margin: 0 auto;\n    background: white;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    padding: 2rem;\n}\n\nform {\n    display: flex;\n    flex-direction: column;\n    gap: 1rem;\n    min-height: 200px;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    padding: 1rem;\n    margin-bottom: 1rem;\n}\n\n.q-title {\n    font-weight: bold;\n    margin-bottom: 0.5rem;\n    color: #555;\n}\n\n.q-body {\n    display: flex;\n    flex-direction: column;\n    gap: 0.5rem;\n}\n\n.option-wrapper {\n    display: flex;\n    align-items: center;\n    gap: 0.5rem;\n}\n\n.option-wrapper input[type=\"radio\"] {\n    min-width: 16px;\n    min-height: 16px;\n}\n\n.option-wrapper label {\n    cursor: pointer;\n    flex: 1;\n}\n\nbutton {\n    background-color: #007bff;\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    border-radius: 4px;\n    cursor: pointer;\n    transition: background-color 0.2s ease;\n    min-width: 44px;\n    min-height: 44px;\n    align-self: center;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}\n\nbutton:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\nbutton:active {\n    background-color: #004085;\n}\n\nbutton:disabled {\n    background-color: #6c757d;\n    cursor: not-allowed;\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <div class=\"container\">\n        <form action=\"submit\" method=\"post\" id=\"main-form\">\n            <button type=\"submit\" id=\"submit-btn\">Submit</button>\n        </form>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { Question } from './common/Question.js';\nimport { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n    const form = document.getElementById('main-form');\n    const submitBtn = document.getElementById('submit-btn');\n    \n    const sampleQuestion = new Question('sample empty question', 'sample-empty-question');\n    form.prepend(sampleQuestion.root);\n    \n    const singleQuestion = new SingleSelectionQuestion('What is your favorite color?', 'single1', ['Red', 'Blue', 'Green']);\n    form.prepend(singleQuestion.root);\n    \n    form.addEventListener('submit', (e) => {\n        e.preventDefault();\n        console.log('Form submitted');\n        \n        submitBtn.textContent = 'Submitting...';\n        submitBtn.disabled = true;\n        \n        setTimeout(() => {\n            submitBtn.textContent = 'Submit';\n            submitBtn.disabled = false;\n        }, 2000);\n    });\n});\n```"
        },
        {
          "type": "text",
          "text": "Class MultiSelectionQuestion (file 'common/MultiSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Selection control value is the options index. Create a MultipleSelectionQuestion with random title, 'multi1' name and 3 random options. Prepend it to the form. \n Do not compress the original code in file and return full file."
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
```common/MultiSelectionQuestion.js
import { Question } from './Question.js';

export class MultiSelectionQuestion extends Question {
    constructor(title, name, options) {
        super(title, name);
        this.options = options;
        this.createOptions();
    }
    
    createOptions() {
        const body = this.root.querySelector('.q-body');
        
        this.options.forEach((option, index) => {
            const wrapper = document.createElement('div');
            wrapper.className = 'option-wrapper';
            
            const checkbox = document.createElement('input');
            checkbox.type = 'checkbox';
            checkbox.name = this.name;
            checkbox.id = `${this.name}-${index}`;
            checkbox.value = index;
            
            const label = document.createElement('label');
            label.htmlFor = `${this.name}-${index}`;
            label.textContent = option;
            
            wrapper.appendChild(checkbox);
            wrapper.appendChild(label);
            body.appendChild(wrapper);
        });
    }
}
```

```index.js
import { Question } from './common/Question.js';
import { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';

document.addEventListener('DOMContentLoaded', () => {
    const form = document.getElementById('main-form');
    const submitBtn = document.getElementById('submit-btn');
    
    const sampleQuestion = new Question('sample empty question', 'sample-empty-question');
    form.prepend(sampleQuestion.root);
    
    const singleQuestion = new SingleSelectionQuestion('What is your favorite color?', 'single1', ['Red', 'Blue', 'Green']);
    form.prepend(singleQuestion.root);
    
    const multiQuestion = new MultiSelectionQuestion('Which sports do you enjoy?', 'multi1', ['Soccer', 'Basketball', 'Tennis']);
    form.prepend(multiQuestion.root);
    
    form.addEventListener('submit', (e) => {
        e.preventDefault();
        console.log('Form submitted');
        
        submitBtn.textContent = 'Submitting...';
        submitBtn.disabled = true;
        
        setTimeout(() => {
            submitBtn.textContent = 'Submit';
            submitBtn.disabled = false;
        }, 2000);
    });
});
```

```index.css
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: system-ui, -apple-system, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f5f5;
    padding: 2rem;
}

.container {
    max-width: 600px;
    margin: 0 auto;
    background: white;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    padding: 2rem;
}

form {
    display: flex;
    flex-direction: column;
    gap: 1rem;
    min-height: 200px;
}

.q {
    border: 1px solid #ddd;
    border-radius: 4px;
    padding: 1rem;
    margin-bottom: 1rem;
}

.q-title {
    font-weight: bold;
    margin-bottom: 0.5rem;
    color: #555;
}

.q-body {
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
}

.option-wrapper {
    display: flex;
    align-items: center;
    gap: 0.5rem;
}

.option-wrapper input[type="radio"] {
    min-width: 16px;
    min-height: 16px;
}

.option-wrapper input[type="checkbox"] {
    min-width: 16px;
    min-height: 16px;
}

.option-wrapper label {
    cursor: pointer;
    flex: 1;
}

button {
    background-color: #007bff;
    color: white;
    border: none;
    padding: 12px 24px;
    font-size: 16px;
    border-radius: 4px;
    cursor: pointer;
    transition: background-color 0.2s ease;
    min-width: 44px;
    min-height: 44px;
    align-self: center;
}

button:hover {
    background-color: #0056b3;
}

button:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

button:active {
    background-color: #004085;
}

button:disabled {
    background-color: #6c757d;
    cursor: not-allowed;
}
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
          "text": "```common/MultiSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n    \n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const wrapper = document.createElement('div');\n            wrapper.className = 'option-wrapper';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.id = `${this.name}-${index}`;\n            checkbox.value = index;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            label.textContent = option;\n            \n            wrapper.appendChild(checkbox);\n            wrapper.appendChild(label);\n            body.appendChild(wrapper);\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Question.js\nexport class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = this.createRoot();\n    }\n    \n    createRoot() {\n        const fieldset = document.createElement('fieldset');\n        fieldset.className = 'q';\n        fieldset.id = this.name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = this.title;\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n        \n        return fieldset;\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SingleSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n    \n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const wrapper = document.createElement('div');\n            wrapper.className = 'option-wrapper';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.id = `${this.name}-${index}`;\n            radio.value = index;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            label.textContent = option;\n            \n            wrapper.appendChild(radio);\n            wrapper.appendChild(label);\n            body.appendChild(wrapper);\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.css\n* {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\nbody {\n    font-family: system-ui, -apple-system, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    padding: 2rem;\n}\n\n.container {\n    max-width: 600px;\n    margin: 0 auto;\n    background: white;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    padding: 2rem;\n}\n\nform {\n    display: flex;\n    flex-direction: column;\n    gap: 1rem;\n    min-height: 200px;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    padding: 1rem;\n    margin-bottom: 1rem;\n}\n\n.q-title {\n    font-weight: bold;\n    margin-bottom: 0.5rem;\n    color: #555;\n}\n\n.q-body {\n    display: flex;\n    flex-direction: column;\n    gap: 0.5rem;\n}\n\n.option-wrapper {\n    display: flex;\n    align-items: center;\n    gap: 0.5rem;\n}\n\n.option-wrapper input[type=\"radio\"] {\n    min-width: 16px;\n    min-height: 16px;\n}\n\n.option-wrapper input[type=\"checkbox\"] {\n    min-width: 16px;\n    min-height: 16px;\n}\n\n.option-wrapper label {\n    cursor: pointer;\n    flex: 1;\n}\n\nbutton {\n    background-color: #007bff;\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    border-radius: 4px;\n    cursor: pointer;\n    transition: background-color 0.2s ease;\n    min-width: 44px;\n    min-height: 44px;\n    align-self: center;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}\n\nbutton:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\nbutton:active {\n    background-color: #004085;\n}\n\nbutton:disabled {\n    background-color: #6c757d;\n    cursor: not-allowed;\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <div class=\"container\">\n        <form action=\"submit\" method=\"post\" id=\"main-form\">\n            <button type=\"submit\" id=\"submit-btn\">Submit</button>\n        </form>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { Question } from './common/Question.js';\nimport { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n    const form = document.getElementById('main-form');\n    const submitBtn = document.getElementById('submit-btn');\n    \n    const sampleQuestion = new Question('sample empty question', 'sample-empty-question');\n    form.prepend(sampleQuestion.root);\n    \n    const singleQuestion = new SingleSelectionQuestion('What is your favorite color?', 'single1', ['Red', 'Blue', 'Green']);\n    form.prepend(singleQuestion.root);\n    \n    const multiQuestion = new MultiSelectionQuestion('Which sports do you enjoy?', 'multi1', ['Soccer', 'Basketball', 'Tennis']);\n    form.prepend(multiQuestion.root);\n    \n    form.addEventListener('submit', (e) => {\n        e.preventDefault();\n        console.log('Form submitted');\n        \n        submitBtn.textContent = 'Submitting...';\n        submitBtn.disabled = true;\n        \n        setTimeout(() => {\n            submitBtn.textContent = 'Submit';\n            submitBtn.disabled = false;\n        }, 2000);\n    });\n});\n```"
        },
        {
          "type": "text",
          "text": "Class OpenQuestion (file 'common/OpenQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), isMultilines (boolean). Create an OpenQuestion with random title, 'open1' name, single line. Create another OpenQuestion with random title, 'open2' name, multilines. Prepend open1 and open2 to the form. \n Do not compress the original code in file and return full file."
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
```common/OpenQuestion.js
import { Question } from './Question.js';

export class OpenQuestion extends Question {
    constructor(title, name, isMultilines) {
        super(title, name);
        this.isMultilines = isMultilines;
        this.createInput();
    }
    
    createInput() {
        const body = this.root.querySelector('.q-body');
        
        if (this.isMultilines) {
            const textarea = document.createElement('textarea');
            textarea.name = this.name;
            textarea.id = this.name;
            textarea.rows = 4;
            body.appendChild(textarea);
        } else {
            const input = document.createElement('input');
            input.type = 'text';
            input.name = this.name;
            input.id = this.name;
            body.appendChild(input);
        }
    }
}
```

```index.js
import { Question } from './common/Question.js';
import { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';
import { OpenQuestion } from './common/OpenQuestion.js';

document.addEventListener('DOMContentLoaded', () => {
    const form = document.getElementById('main-form');
    const submitBtn = document.getElementById('submit-btn');
    
    const sampleQuestion = new Question('sample empty question', 'sample-empty-question');
    form.prepend(sampleQuestion.root);
    
    const singleQuestion = new SingleSelectionQuestion('What is your favorite color?', 'single1', ['Red', 'Blue', 'Green']);
    form.prepend(singleQuestion.root);
    
    const multiQuestion = new MultiSelectionQuestion('Which sports do you enjoy?', 'multi1', ['Soccer', 'Basketball', 'Tennis']);
    form.prepend(multiQuestion.root);
    
    const openQuestion1 = new OpenQuestion('What is your name?', 'open1', false);
    form.prepend(openQuestion1.root);
    
    const openQuestion2 = new OpenQuestion('Tell us about yourself', 'open2', true);
    form.prepend(openQuestion2.root);
    
    form.addEventListener('submit', (e) => {
        e.preventDefault();
        console.log('Form submitted');
        
        submitBtn.textContent = 'Submitting...';
        submitBtn.disabled = true;
        
        setTimeout(() => {
            submitBtn.textContent = 'Submit';
            submitBtn.disabled = false;
        }, 2000);
    });
});
```

```index.css
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: system-ui, -apple-system, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f5f5;
    padding: 2rem;
}

.container {
    max-width: 600px;
    margin: 0 auto;
    background: white;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    padding: 2rem;
}

form {
    display: flex;
    flex-direction: column;
    gap: 1rem;
    min-height: 200px;
}

.q {
    border: 1px solid #ddd;
    border-radius: 4px;
    padding: 1rem;
    margin-bottom: 1rem;
}

.q-title {
    font-weight: bold;
    margin-bottom: 0.5rem;
    color: #555;
}

.q-body {
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
}

.option-wrapper {
    display: flex;
    align-items: center;
    gap: 0.5rem;
}

.option-wrapper input[type="radio"] {
    min-width: 16px;
    min-height: 16px;
}

.option-wrapper input[type="checkbox"] {
    min-width: 16px;
    min-height: 16px;
}

.option-wrapper label {
    cursor: pointer;
    flex: 1;
}

input[type="text"],
textarea {
    width: 100%;
    padding: 0.5rem;
    border: 1px solid #ddd;
    border-radius: 4px;
    font-family: inherit;
    font-size: 1rem;
}

textarea {
    resize: vertical;
    min-height: 80px;
}

input[type="text"]:focus,
textarea:focus {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
    border-color: #005fcc;
}

button {
    background-color: #007bff;
    color: white;
    border: none;
    padding: 12px 24px;
    font-size: 16px;
    border-radius: 4px;
    cursor: pointer;
    transition: background-color 0.2s ease;
    min-width: 44px;
    min-height: 44px;
    align-self: center;
}

button:hover {
    background-color: #0056b3;
}

button:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

button:active {
    background-color: #004085;
}

button:disabled {
    background-color: #6c757d;
    cursor: not-allowed;
}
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
          "text": "```common/MultiSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n    \n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const wrapper = document.createElement('div');\n            wrapper.className = 'option-wrapper';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.id = `${this.name}-${index}`;\n            checkbox.value = index;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            label.textContent = option;\n            \n            wrapper.appendChild(checkbox);\n            wrapper.appendChild(label);\n            body.appendChild(wrapper);\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/OpenQuestion.js\nimport { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n    constructor(title, name, isMultilines) {\n        super(title, name);\n        this.isMultilines = isMultilines;\n        this.createInput();\n    }\n    \n    createInput() {\n        const body = this.root.querySelector('.q-body');\n        \n        if (this.isMultilines) {\n            const textarea = document.createElement('textarea');\n            textarea.name = this.name;\n            textarea.id = this.name;\n            textarea.rows = 4;\n            body.appendChild(textarea);\n        } else {\n            const input = document.createElement('input');\n            input.type = 'text';\n            input.name = this.name;\n            input.id = this.name;\n            body.appendChild(input);\n        }\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Question.js\nexport class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = this.createRoot();\n    }\n    \n    createRoot() {\n        const fieldset = document.createElement('fieldset');\n        fieldset.className = 'q';\n        fieldset.id = this.name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = this.title;\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n        \n        return fieldset;\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SingleSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n    \n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const wrapper = document.createElement('div');\n            wrapper.className = 'option-wrapper';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.id = `${this.name}-${index}`;\n            radio.value = index;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            label.textContent = option;\n            \n            wrapper.appendChild(radio);\n            wrapper.appendChild(label);\n            body.appendChild(wrapper);\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.css\n* {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\nbody {\n    font-family: system-ui, -apple-system, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    padding: 2rem;\n}\n\n.container {\n    max-width: 600px;\n    margin: 0 auto;\n    background: white;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    padding: 2rem;\n}\n\nform {\n    display: flex;\n    flex-direction: column;\n    gap: 1rem;\n    min-height: 200px;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    padding: 1rem;\n    margin-bottom: 1rem;\n}\n\n.q-title {\n    font-weight: bold;\n    margin-bottom: 0.5rem;\n    color: #555;\n}\n\n.q-body {\n    display: flex;\n    flex-direction: column;\n    gap: 0.5rem;\n}\n\n.option-wrapper {\n    display: flex;\n    align-items: center;\n    gap: 0.5rem;\n}\n\n.option-wrapper input[type=\"radio\"] {\n    min-width: 16px;\n    min-height: 16px;\n}\n\n.option-wrapper input[type=\"checkbox\"] {\n    min-width: 16px;\n    min-height: 16px;\n}\n\n.option-wrapper label {\n    cursor: pointer;\n    flex: 1;\n}\n\ninput[type=\"text\"],\ntextarea {\n    width: 100%;\n    padding: 0.5rem;\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    font-family: inherit;\n    font-size: 1rem;\n}\n\ntextarea {\n    resize: vertical;\n    min-height: 80px;\n}\n\ninput[type=\"text\"]:focus,\ntextarea:focus {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n    border-color: #005fcc;\n}\n\nbutton {\n    background-color: #007bff;\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    border-radius: 4px;\n    cursor: pointer;\n    transition: background-color 0.2s ease;\n    min-width: 44px;\n    min-height: 44px;\n    align-self: center;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}\n\nbutton:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\nbutton:active {\n    background-color: #004085;\n}\n\nbutton:disabled {\n    background-color: #6c757d;\n    cursor: not-allowed;\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <div class=\"container\">\n        <form action=\"submit\" method=\"post\" id=\"main-form\">\n            <button type=\"submit\" id=\"submit-btn\">Submit</button>\n        </form>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { Question } from './common/Question.js';\nimport { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';\nimport { OpenQuestion } from './common/OpenQuestion.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n    const form = document.getElementById('main-form');\n    const submitBtn = document.getElementById('submit-btn');\n    \n    const sampleQuestion = new Question('sample empty question', 'sample-empty-question');\n    form.prepend(sampleQuestion.root);\n    \n    const singleQuestion = new SingleSelectionQuestion('What is your favorite color?', 'single1', ['Red', 'Blue', 'Green']);\n    form.prepend(singleQuestion.root);\n    \n    const multiQuestion = new MultiSelectionQuestion('Which sports do you enjoy?', 'multi1', ['Soccer', 'Basketball', 'Tennis']);\n    form.prepend(multiQuestion.root);\n    \n    const openQuestion1 = new OpenQuestion('What is your name?', 'open1', false);\n    form.prepend(openQuestion1.root);\n    \n    const openQuestion2 = new OpenQuestion('Tell us about yourself', 'open2', true);\n    form.prepend(openQuestion2.root);\n    \n    form.addEventListener('submit', (e) => {\n        e.preventDefault();\n        console.log('Form submitted');\n        \n        submitBtn.textContent = 'Submitting...';\n        submitBtn.disabled = true;\n        \n        setTimeout(() => {\n            submitBtn.textContent = 'Submit';\n            submitBtn.disabled = false;\n        }, 2000);\n    });\n});\n```"
        },
        {
          "type": "text",
          "text": "Class RatingQuestion (file 'common/RatingQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), starCount (number, default 5). Highlight stars (class 'star') up to the clicked star (class 'active'), and get the rating value (stored in param-named control) from 0 to 1. Create a RatingQuestion with random title, 'rating1' name. Create another RatingQuestion with random title, 'rating2' name, 10 stars. Prepend rating1 and rating2 to the form. \n Do not compress the original code in file and return full file."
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
```common/RatingQuestion.js
import { Question } from './Question.js';

export class RatingQuestion extends Question {
    constructor(title, name, starCount = 5) {
        super(title, name);
        this.starCount = starCount;
        this.rating = 0;
        this.createRating();
    }
    
    createRating() {
        const body = this.root.querySelector('.q-body');
        
        const ratingContainer = document.createElement('div');
        ratingContainer.className = 'rating-container';
        
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = this.name;
        hiddenInput.value = '0';
        
        for (let i = 1; i <= this.starCount; i++) {
            const star = document.createElement('button');
            star.type = 'button';
            star.className = 'star';
            star.setAttribute('aria-label', `Rate ${i} out of ${this.starCount} stars`);
            star.innerHTML = '★';
            star.dataset.rating = i;
            
            star.addEventListener('click', () => {
                this.setRating(i);
                hiddenInput.value = (i / this.starCount).toString();
            });
            
            star.addEventListener('mouseover', () => {
                this.highlightStars(i);
            });
            
            ratingContainer.appendChild(star);
        }
        
        ratingContainer.addEventListener('mouseleave', () => {
            this.highlightStars(this.rating);
        });
        
        body.appendChild(ratingContainer);
        body.appendChild(hiddenInput);
    }
    
    setRating(rating) {
        this.rating = rating;
        this.highlightStars(rating);
    }
    
    highlightStars(count) {
        const stars = this.root.querySelectorAll('.star');
        stars.forEach((star, index) => {
            if (index < count) {
                star.classList.add('active');
            } else {
                star.classList.remove('active');
            }
        });
    }
}
```

```index.css
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: system-ui, -apple-system, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f5f5;
    padding: 2rem;
}

.container {
    max-width: 600px;
    margin: 0 auto;
    background: white;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    padding: 2rem;
}

form {
    display: flex;
    flex-direction: column;
    gap: 1rem;
    min-height: 200px;
}

.q {
    border: 1px solid #ddd;
    border-radius: 4px;
    padding: 1rem;
    margin-bottom: 1rem;
}

.q-title {
    font-weight: bold;
    margin-bottom: 0.5rem;
    color: #555;
}

.q-body {
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
}

.option-wrapper {
    display: flex;
    align-items: center;
    gap: 0.5rem;
}

.option-wrapper input[type="radio"] {
    min-width: 16px;
    min-height: 16px;
}

.option-wrapper input[type="checkbox"] {
    min-width: 16px;
    min-height: 16px;
}

.option-wrapper label {
    cursor: pointer;
    flex: 1;
}

.rating-container {
    display: flex;
    gap: 0.25rem;
}

.star {
    background: none;
    border: none;
    font-size: 24px;
    color: #ddd;
    cursor: pointer;
    padding: 4px;
    min-width: 32px;
    min-height: 32px;
    transition: color 0.2s ease;
}

.star:hover {
    color: #ffc107;
}

.star.active {
    color: #ffc107;
}

.star:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

input[type="text"],
textarea {
    width: 100%;
    padding: 0.5rem;
    border: 1px solid #ddd;
    border-radius: 4px;
    font-family: inherit;
    font-size: 1rem;
}

textarea {
    resize: vertical;
    min-height: 80px;
}

input[type="text"]:focus,
textarea:focus {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
    border-color: #005fcc;
}

button {
    background-color: #007bff;
    color: white;
    border: none;
    padding: 12px 24px;
    font-size: 16px;
    border-radius: 4px;
    cursor: pointer;
    transition: background-color 0.2s ease;
    min-width: 44px;
    min-height: 44px;
    align-self: center;
}

button:hover {
    background-color: #0056b3;
}

button:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

button:active {
    background-color: #004085;
}

button:disabled {
    background-color: #6c757d;
    cursor: not-allowed;
}
```

```index.js
import { Question } from './common/Question.js';
import { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';
import { OpenQuestion } from './common/OpenQuestion.js';
import { RatingQuestion } from './common/RatingQuestion.js';

document.addEventListener('DOMContentLoaded', () => {
    const form = document.getElementById('main-form');
    const submitBtn = document.getElementById('submit-btn');
    
    const sampleQuestion = new Question('sample empty question', 'sample-empty-question');
    form.prepend(sampleQuestion.root);
    
    const singleQuestion = new SingleSelectionQuestion('What is your favorite color?', 'single1', ['Red', 'Blue', 'Green']);
    form.prepend(singleQuestion.root);
    
    const multiQuestion = new MultiSelectionQuestion('Which sports do you enjoy?', 'multi1', ['Soccer', 'Basketball', 'Tennis']);
    form.prepend(multiQuestion.root);
    
    const openQuestion1 = new OpenQuestion('What is your name?', 'open1', false);
    form.prepend(openQuestion1.root);
    
    const openQuestion2 = new OpenQuestion('Tell us about yourself', 'open2', true);
    form.prepend(openQuestion2.root);
    
    const ratingQuestion1 = new RatingQuestion('How would you rate our service?', 'rating1');
    form.prepend(ratingQuestion1.root);
    
    const ratingQuestion2 = new RatingQuestion('Rate your overall experience', 'rating2', 10);
    form.prepend(ratingQuestion2.root);
    
    form.addEventListener('submit', (e) => {
        e.preventDefault();
        console.log('Form submitted');
        
        submitBtn.textContent = 'Submitting...';
        submitBtn.disabled = true;
        
        setTimeout(() => {
            submitBtn.textContent = 'Submit';
            submitBtn.disabled = false;
        }, 2000);
    });
});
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
          "text": "```common/MultiSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n    \n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const wrapper = document.createElement('div');\n            wrapper.className = 'option-wrapper';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.id = `${this.name}-${index}`;\n            checkbox.value = index;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            label.textContent = option;\n            \n            wrapper.appendChild(checkbox);\n            wrapper.appendChild(label);\n            body.appendChild(wrapper);\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/OpenQuestion.js\nimport { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n    constructor(title, name, isMultilines) {\n        super(title, name);\n        this.isMultilines = isMultilines;\n        this.createInput();\n    }\n    \n    createInput() {\n        const body = this.root.querySelector('.q-body');\n        \n        if (this.isMultilines) {\n            const textarea = document.createElement('textarea');\n            textarea.name = this.name;\n            textarea.id = this.name;\n            textarea.rows = 4;\n            body.appendChild(textarea);\n        } else {\n            const input = document.createElement('input');\n            input.type = 'text';\n            input.name = this.name;\n            input.id = this.name;\n            body.appendChild(input);\n        }\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Question.js\nexport class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = this.createRoot();\n    }\n    \n    createRoot() {\n        const fieldset = document.createElement('fieldset');\n        fieldset.className = 'q';\n        fieldset.id = this.name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = this.title;\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n        \n        return fieldset;\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/RatingQuestion.js\nimport { Question } from './Question.js';\n\nexport class RatingQuestion extends Question {\n    constructor(title, name, starCount = 5) {\n        super(title, name);\n        this.starCount = starCount;\n        this.rating = 0;\n        this.createRating();\n    }\n    \n    createRating() {\n        const body = this.root.querySelector('.q-body');\n        \n        const ratingContainer = document.createElement('div');\n        ratingContainer.className = 'rating-container';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '0';\n        \n        for (let i = 1; i <= this.starCount; i++) {\n            const star = document.createElement('button');\n            star.type = 'button';\n            star.className = 'star';\n            star.setAttribute('aria-label', `Rate ${i} out of ${this.starCount} stars`);\n            star.innerHTML = '★';\n            star.dataset.rating = i;\n            \n            star.addEventListener('click', () => {\n                this.setRating(i);\n                hiddenInput.value = (i / this.starCount).toString();\n            });\n            \n            star.addEventListener('mouseover', () => {\n                this.highlightStars(i);\n            });\n            \n            ratingContainer.appendChild(star);\n        }\n        \n        ratingContainer.addEventListener('mouseleave', () => {\n            this.highlightStars(this.rating);\n        });\n        \n        body.appendChild(ratingContainer);\n        body.appendChild(hiddenInput);\n    }\n    \n    setRating(rating) {\n        this.rating = rating;\n        this.highlightStars(rating);\n    }\n    \n    highlightStars(count) {\n        const stars = this.root.querySelectorAll('.star');\n        stars.forEach((star, index) => {\n            if (index < count) {\n                star.classList.add('active');\n            } else {\n                star.classList.remove('active');\n            }\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SingleSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n    \n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const wrapper = document.createElement('div');\n            wrapper.className = 'option-wrapper';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.id = `${this.name}-${index}`;\n            radio.value = index;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            label.textContent = option;\n            \n            wrapper.appendChild(radio);\n            wrapper.appendChild(label);\n            body.appendChild(wrapper);\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.css\n* {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\nbody {\n    font-family: system-ui, -apple-system, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    padding: 2rem;\n}\n\n.container {\n    max-width: 600px;\n    margin: 0 auto;\n    background: white;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    padding: 2rem;\n}\n\nform {\n    display: flex;\n    flex-direction: column;\n    gap: 1rem;\n    min-height: 200px;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    padding: 1rem;\n    margin-bottom: 1rem;\n}\n\n.q-title {\n    font-weight: bold;\n    margin-bottom: 0.5rem;\n    color: #555;\n}\n\n.q-body {\n    display: flex;\n    flex-direction: column;\n    gap: 0.5rem;\n}\n\n.option-wrapper {\n    display: flex;\n    align-items: center;\n    gap: 0.5rem;\n}\n\n.option-wrapper input[type=\"radio\"] {\n    min-width: 16px;\n    min-height: 16px;\n}\n\n.option-wrapper input[type=\"checkbox\"] {\n    min-width: 16px;\n    min-height: 16px;\n}\n\n.option-wrapper label {\n    cursor: pointer;\n    flex: 1;\n}\n\n.rating-container {\n    display: flex;\n    gap: 0.25rem;\n}\n\n.star {\n    background: none;\n    border: none;\n    font-size: 24px;\n    color: #ddd;\n    cursor: pointer;\n    padding: 4px;\n    min-width: 32px;\n    min-height: 32px;\n    transition: color 0.2s ease;\n}\n\n.star:hover {\n    color: #ffc107;\n}\n\n.star.active {\n    color: #ffc107;\n}\n\n.star:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\ninput[type=\"text\"],\ntextarea {\n    width: 100%;\n    padding: 0.5rem;\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    font-family: inherit;\n    font-size: 1rem;\n}\n\ntextarea {\n    resize: vertical;\n    min-height: 80px;\n}\n\ninput[type=\"text\"]:focus,\ntextarea:focus {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n    border-color: #005fcc;\n}\n\nbutton {\n    background-color: #007bff;\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    border-radius: 4px;\n    cursor: pointer;\n    transition: background-color 0.2s ease;\n    min-width: 44px;\n    min-height: 44px;\n    align-self: center;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}\n\nbutton:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\nbutton:active {\n    background-color: #004085;\n}\n\nbutton:disabled {\n    background-color: #6c757d;\n    cursor: not-allowed;\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <div class=\"container\">\n        <form action=\"submit\" method=\"post\" id=\"main-form\">\n            <button type=\"submit\" id=\"submit-btn\">Submit</button>\n        </form>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { Question } from './common/Question.js';\nimport { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';\nimport { OpenQuestion } from './common/OpenQuestion.js';\nimport { RatingQuestion } from './common/RatingQuestion.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n    const form = document.getElementById('main-form');\n    const submitBtn = document.getElementById('submit-btn');\n    \n    const sampleQuestion = new Question('sample empty question', 'sample-empty-question');\n    form.prepend(sampleQuestion.root);\n    \n    const singleQuestion = new SingleSelectionQuestion('What is your favorite color?', 'single1', ['Red', 'Blue', 'Green']);\n    form.prepend(singleQuestion.root);\n    \n    const multiQuestion = new MultiSelectionQuestion('Which sports do you enjoy?', 'multi1', ['Soccer', 'Basketball', 'Tennis']);\n    form.prepend(multiQuestion.root);\n    \n    const openQuestion1 = new OpenQuestion('What is your name?', 'open1', false);\n    form.prepend(openQuestion1.root);\n    \n    const openQuestion2 = new OpenQuestion('Tell us about yourself', 'open2', true);\n    form.prepend(openQuestion2.root);\n    \n    const ratingQuestion1 = new RatingQuestion('How would you rate our service?', 'rating1');\n    form.prepend(ratingQuestion1.root);\n    \n    const ratingQuestion2 = new RatingQuestion('Rate your overall experience', 'rating2', 10);\n    form.prepend(ratingQuestion2.root);\n    \n    form.addEventListener('submit', (e) => {\n        e.preventDefault();\n        console.log('Form submitted');\n        \n        submitBtn.textContent = 'Submitting...';\n        submitBtn.disabled = true;\n        \n        setTimeout(() => {\n            submitBtn.textContent = 'Submit';\n            submitBtn.disabled = false;\n        }, 2000);\n    });\n});\n```"
        },
        {
          "type": "text",
          "text": "Class RankingQuestion (file 'common/RankingQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Insert after(or before) the target option (class 'ranking-item') when dragging the source option into the target option's bottom (or top) half. Store comma separated option indices in param-named control. Create a RankingQuestion with random title, 'ranking1' name and 3 random options. Prepend it to the form. \n Do not compress the original code in file and return full file."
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
```common/RankingQuestion.js
import { Question } from './Question.js';

export class RankingQuestion extends Question {
    constructor(title, name, options) {
        super(title, name);
        this.options = options;
        this.currentOrder = options.map((_, index) => index);
        this.createRanking();
    }
    
    createRanking() {
        const body = this.root.querySelector('.q-body');
        
        const rankingContainer = document.createElement('div');
        rankingContainer.className = 'ranking-container';
        
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = this.name;
        hiddenInput.value = this.currentOrder.join(',');
        
        this.options.forEach((option, index) => {
            const item = document.createElement('div');
            item.className = 'ranking-item';
            item.draggable = true;
            item.textContent = option;
            item.dataset.originalIndex = index;
            item.tabIndex = 0;
            item.setAttribute('role', 'button');
            item.setAttribute('aria-label', `${option}, position ${index + 1} of ${this.options.length}. Draggable.`);
            
            item.addEventListener('dragstart', (e) => {
                e.dataTransfer.setData('text/plain', index);
                item.classList.add('dragging');
            });
            
            item.addEventListener('dragend', () => {
                item.classList.remove('dragging');
            });
            
            item.addEventListener('dragover', (e) => {
                e.preventDefault();
                const draggingItem = rankingContainer.querySelector('.dragging');
                if (draggingItem && draggingItem !== item) {
                    const rect = item.getBoundingClientRect();
                    const midpoint = rect.top + rect.height / 2;
                    const insertAfter = e.clientY > midpoint;
                    
                    if (insertAfter) {
                        item.parentNode.insertBefore(draggingItem, item.nextSibling);
                    } else {
                        item.parentNode.insertBefore(draggingItem, item);
                    }
                    
                    this.updateOrder(rankingContainer, hiddenInput);
                }
            });
            
            item.addEventListener('keydown', (e) => {
                if (e.key === 'Enter' || e.key === ' ') {
                    e.preventDefault();
                    this.moveItemWithKeyboard(item, e.key === 'Enter' ? 'down' : 'up', rankingContainer, hiddenInput);
                }
            });
            
            rankingContainer.appendChild(item);
        });
        
        const reorderButton = document.createElement('button');
        reorderButton.type = 'button';
        reorderButton.className = 'reorder-button';
        reorderButton.textContent = 'Reorder items with keyboard';
        reorderButton.setAttribute('aria-label', 'Use Enter to move item down, Space to move item up');
        
        body.appendChild(rankingContainer);
        body.appendChild(reorderButton);
        body.appendChild(hiddenInput);
    }
    
    moveItemWithKeyboard(item, direction, container, hiddenInput) {
        if (direction === 'down' && item.nextElementSibling) {
            container.insertBefore(item, item.nextElementSibling.nextElementSibling);
        } else if (direction === 'up' && item.previousElementSibling) {
            container.insertBefore(item, item.previousElementSibling);
        }
        this.updateOrder(container, hiddenInput);
        item.focus();
    }
    
    updateOrder(container, hiddenInput) {
        const items = container.querySelectorAll('.ranking-item');
        this.currentOrder = Array.from(items).map(item => parseInt(item.dataset.originalIndex));
        hiddenInput.value = this.currentOrder.join(',');
        
        items.forEach((item, index) => {
            item.setAttribute('aria-label', `${item.textContent}, position ${index + 1} of ${items.length}. Draggable.`);
        });
    }
}
```

```index.css
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: system-ui, -apple-system, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f5f5;
    padding: 2rem;
}

.container {
    max-width: 600px;
    margin: 0 auto;
    background: white;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    padding: 2rem;
}

form {
    display: flex;
    flex-direction: column;
    gap: 1rem;
    min-height: 200px;
}

.q {
    border: 1px solid #ddd;
    border-radius: 4px;
    padding: 1rem;
    margin-bottom: 1rem;
}

.q-title {
    font-weight: bold;
    margin-bottom: 0.5rem;
    color: #555;
}

.q-body {
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
}

.option-wrapper {
    display: flex;
    align-items: center;
    gap: 0.5rem;
}

.option-wrapper input[type="radio"] {
    min-width: 16px;
    min-height: 16px;
}

.option-wrapper input[type="checkbox"] {
    min-width: 16px;
    min-height: 16px;
}

.option-wrapper label {
    cursor: pointer;
    flex: 1;
}

.rating-container {
    display: flex;
    gap: 0.25rem;
}

.star {
    background: none;
    border: none;
    font-size: 24px;
    color: #ddd;
    cursor: pointer;
    padding: 4px;
    min-width: 32px;
    min-height: 32px;
    transition: color 0.2s ease;
}

.star:hover {
    color: #ffc107;
}

.star.active {
    color: #ffc107;
}

.star:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.ranking-container {
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
    border: 1px solid #ddd;
    border-radius: 4px;
    padding: 0.5rem;
    min-height: 100px;
}

.ranking-item {
    background: #f8f9fa;
    border: 1px solid #dee2e6;
    border-radius: 4px;
    padding: 0.75rem;
    cursor: move;
    user-select: none;
    transition: background-color 0.2s ease;
    min-width: 24px;
    min-height: 24px;
    display: flex;
    align-items: center;
}

.ranking-item:hover {
    background: #e9ecef;
}

.ranking-item:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.ranking-item.dragging {
    opacity: 0.5;
    background: #007bff;
    color: white;
}

.reorder-button {
    background: #6c757d;
    color: white;
    border: none;
    padding: 8px 16px;
    font-size: 14px;
    border-radius: 4px;
    cursor: pointer;
    align-self: flex-start;
    min-width: 24px;
    min-height: 24px;
}

.reorder-button:hover {
    background: #5a6268;
}

.reorder-button:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

input[type="text"],
textarea {
    width: 100%;
    padding: 0.5rem;
    border: 1px solid #ddd;
    border-radius: 4px;
    font-family: inherit;
    font-size: 1rem;
}

textarea {
    resize: vertical;
    min-height: 80px;
}

input[type="text"]:focus,
textarea:focus {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
    border-color: #005fcc;
}

button {
    background-color: #007bff;
    color: white;
    border: none;
    padding: 12px 24px;
    font-size: 16px;
    border-radius: 4px;
    cursor: pointer;
    transition: background-color 0.2s ease;
    min-width: 44px;
    min-height: 44px;
    align-self: center;
}

button:hover {
    background-color: #0056b3;
}

button:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

button:active {
    background-color: #004085;
}

button:disabled {
    background-color: #6c757d;
    cursor: not-allowed;
}
```

```index.js
import { Question } from './common/Question.js';
import { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';
import { OpenQuestion } from './common/OpenQuestion.js';
import { RatingQuestion } from './common/RatingQuestion.js';
import { RankingQuestion } from './common/RankingQuestion.js';

document.addEventListener('DOMContentLoaded', () => {
    const form = document.getElementById('main-form');
    const submitBtn = document.getElementById('submit-btn');
    
    const sampleQuestion = new Question('sample empty question', 'sample-empty-question');
    form.prepend(sampleQuestion.root);
    
    const singleQuestion = new SingleSelectionQuestion('What is your favorite color?', 'single1', ['Red', 'Blue', 'Green']);
    form.prepend(singleQuestion.root);
    
    const multiQuestion = new MultiSelectionQuestion('Which sports do you enjoy?', 'multi1', ['Soccer', 'Basketball', 'Tennis']);
    form.prepend(multiQuestion.root);
    
    const openQuestion1 = new OpenQuestion('What is your name?', 'open1', false);
    form.prepend(openQuestion1.root);
    
    const openQuestion2 = new OpenQuestion('Tell us about yourself', 'open2', true);
    form.prepend(openQuestion2.root);
    
    const ratingQuestion1 = new RatingQuestion('How would you rate our service?', 'rating1');
    form.prepend(ratingQuestion1.root);
    
    const ratingQuestion2 = new RatingQuestion('Rate your overall experience', 'rating2', 10);
    form.prepend(ratingQuestion2.root);
    
    const rankingQuestion = new RankingQuestion('Rank your preferred programming languages', 'ranking1', ['JavaScript', 'Python', 'Java']);
    form.prepend(rankingQuestion.root);
    
    form.addEventListener('submit', (e) => {
        e.preventDefault();
        console.log('Form submitted');
        
        submitBtn.textContent = 'Submitting...';
        submitBtn.disabled = true;
        
        setTimeout(() => {
            submitBtn.textContent = 'Submit';
            submitBtn.disabled = false;
        }, 2000);
    });
});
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
          "text": "```common/MultiSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n    \n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const wrapper = document.createElement('div');\n            wrapper.className = 'option-wrapper';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.id = `${this.name}-${index}`;\n            checkbox.value = index;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            label.textContent = option;\n            \n            wrapper.appendChild(checkbox);\n            wrapper.appendChild(label);\n            body.appendChild(wrapper);\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/OpenQuestion.js\nimport { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n    constructor(title, name, isMultilines) {\n        super(title, name);\n        this.isMultilines = isMultilines;\n        this.createInput();\n    }\n    \n    createInput() {\n        const body = this.root.querySelector('.q-body');\n        \n        if (this.isMultilines) {\n            const textarea = document.createElement('textarea');\n            textarea.name = this.name;\n            textarea.id = this.name;\n            textarea.rows = 4;\n            body.appendChild(textarea);\n        } else {\n            const input = document.createElement('input');\n            input.type = 'text';\n            input.name = this.name;\n            input.id = this.name;\n            body.appendChild(input);\n        }\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Question.js\nexport class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = this.createRoot();\n    }\n    \n    createRoot() {\n        const fieldset = document.createElement('fieldset');\n        fieldset.className = 'q';\n        fieldset.id = this.name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = this.title;\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n        \n        return fieldset;\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/RankingQuestion.js\nimport { Question } from './Question.js';\n\nexport class RankingQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.currentOrder = options.map((_, index) => index);\n        this.createRanking();\n    }\n    \n    createRanking() {\n        const body = this.root.querySelector('.q-body');\n        \n        const rankingContainer = document.createElement('div');\n        rankingContainer.className = 'ranking-container';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = this.currentOrder.join(',');\n        \n        this.options.forEach((option, index) => {\n            const item = document.createElement('div');\n            item.className = 'ranking-item';\n            item.draggable = true;\n            item.textContent = option;\n            item.dataset.originalIndex = index;\n            item.tabIndex = 0;\n            item.setAttribute('role', 'button');\n            item.setAttribute('aria-label', `${option}, position ${index + 1} of ${this.options.length}. Draggable.`);\n            \n            item.addEventListener('dragstart', (e) => {\n                e.dataTransfer.setData('text/plain', index);\n                item.classList.add('dragging');\n            });\n            \n            item.addEventListener('dragend', () => {\n                item.classList.remove('dragging');\n            });\n            \n            item.addEventListener('dragover', (e) => {\n                e.preventDefault();\n                const draggingItem = rankingContainer.querySelector('.dragging');\n                if (draggingItem && draggingItem !== item) {\n                    const rect = item.getBoundingClientRect();\n                    const midpoint = rect.top + rect.height / 2;\n                    const insertAfter = e.clientY > midpoint;\n                    \n                    if (insertAfter) {\n                        item.parentNode.insertBefore(draggingItem, item.nextSibling);\n                    } else {\n                        item.parentNode.insertBefore(draggingItem, item);\n                    }\n                    \n                    this.updateOrder(rankingContainer, hiddenInput);\n                }\n            });\n            \n            item.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter' || e.key === ' ') {\n                    e.preventDefault();\n                    this.moveItemWithKeyboard(item, e.key === 'Enter' ? 'down' : 'up', rankingContainer, hiddenInput);\n                }\n            });\n            \n            rankingContainer.appendChild(item);\n        });\n        \n        const reorderButton = document.createElement('button');\n        reorderButton.type = 'button';\n        reorderButton.className = 'reorder-button';\n        reorderButton.textContent = 'Reorder items with keyboard';\n        reorderButton.setAttribute('aria-label', 'Use Enter to move item down, Space to move item up');\n        \n        body.appendChild(rankingContainer);\n        body.appendChild(reorderButton);\n        body.appendChild(hiddenInput);\n    }\n    \n    moveItemWithKeyboard(item, direction, container, hiddenInput) {\n        if (direction === 'down' && item.nextElementSibling) {\n            container.insertBefore(item, item.nextElementSibling.nextElementSibling);\n        } else if (direction === 'up' && item.previousElementSibling) {\n            container.insertBefore(item, item.previousElementSibling);\n        }\n        this.updateOrder(container, hiddenInput);\n        item.focus();\n    }\n    \n    updateOrder(container, hiddenInput) {\n        const items = container.querySelectorAll('.ranking-item');\n        this.currentOrder = Array.from(items).map(item => parseInt(item.dataset.originalIndex));\n        hiddenInput.value = this.currentOrder.join(',');\n        \n        items.forEach((item, index) => {\n            item.setAttribute('aria-label', `${item.textContent}, position ${index + 1} of ${items.length}. Draggable.`);\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/RatingQuestion.js\nimport { Question } from './Question.js';\n\nexport class RatingQuestion extends Question {\n    constructor(title, name, starCount = 5) {\n        super(title, name);\n        this.starCount = starCount;\n        this.rating = 0;\n        this.createRating();\n    }\n    \n    createRating() {\n        const body = this.root.querySelector('.q-body');\n        \n        const ratingContainer = document.createElement('div');\n        ratingContainer.className = 'rating-container';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '0';\n        \n        for (let i = 1; i <= this.starCount; i++) {\n            const star = document.createElement('button');\n            star.type = 'button';\n            star.className = 'star';\n            star.setAttribute('aria-label', `Rate ${i} out of ${this.starCount} stars`);\n            star.innerHTML = '★';\n            star.dataset.rating = i;\n            \n            star.addEventListener('click', () => {\n                this.setRating(i);\n                hiddenInput.value = (i / this.starCount).toString();\n            });\n            \n            star.addEventListener('mouseover', () => {\n                this.highlightStars(i);\n            });\n            \n            ratingContainer.appendChild(star);\n        }\n        \n        ratingContainer.addEventListener('mouseleave', () => {\n            this.highlightStars(this.rating);\n        });\n        \n        body.appendChild(ratingContainer);\n        body.appendChild(hiddenInput);\n    }\n    \n    setRating(rating) {\n        this.rating = rating;\n        this.highlightStars(rating);\n    }\n    \n    highlightStars(count) {\n        const stars = this.root.querySelectorAll('.star');\n        stars.forEach((star, index) => {\n            if (index < count) {\n                star.classList.add('active');\n            } else {\n                star.classList.remove('active');\n            }\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SingleSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n    \n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const wrapper = document.createElement('div');\n            wrapper.className = 'option-wrapper';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.id = `${this.name}-${index}`;\n            radio.value = index;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            label.textContent = option;\n            \n            wrapper.appendChild(radio);\n            wrapper.appendChild(label);\n            body.appendChild(wrapper);\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.css\n* {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\nbody {\n    font-family: system-ui, -apple-system, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    padding: 2rem;\n}\n\n.container {\n    max-width: 600px;\n    margin: 0 auto;\n    background: white;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    padding: 2rem;\n}\n\nform {\n    display: flex;\n    flex-direction: column;\n    gap: 1rem;\n    min-height: 200px;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    padding: 1rem;\n    margin-bottom: 1rem;\n}\n\n.q-title {\n    font-weight: bold;\n    margin-bottom: 0.5rem;\n    color: #555;\n}\n\n.q-body {\n    display: flex;\n    flex-direction: column;\n    gap: 0.5rem;\n}\n\n.option-wrapper {\n    display: flex;\n    align-items: center;\n    gap: 0.5rem;\n}\n\n.option-wrapper input[type=\"radio\"] {\n    min-width: 16px;\n    min-height: 16px;\n}\n\n.option-wrapper input[type=\"checkbox\"] {\n    min-width: 16px;\n    min-height: 16px;\n}\n\n.option-wrapper label {\n    cursor: pointer;\n    flex: 1;\n}\n\n.rating-container {\n    display: flex;\n    gap: 0.25rem;\n}\n\n.star {\n    background: none;\n    border: none;\n    font-size: 24px;\n    color: #ddd;\n    cursor: pointer;\n    padding: 4px;\n    min-width: 32px;\n    min-height: 32px;\n    transition: color 0.2s ease;\n}\n\n.star:hover {\n    color: #ffc107;\n}\n\n.star.active {\n    color: #ffc107;\n}\n\n.star:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.ranking-container {\n    display: flex;\n    flex-direction: column;\n    gap: 0.5rem;\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    padding: 0.5rem;\n    min-height: 100px;\n}\n\n.ranking-item {\n    background: #f8f9fa;\n    border: 1px solid #dee2e6;\n    border-radius: 4px;\n    padding: 0.75rem;\n    cursor: move;\n    user-select: none;\n    transition: background-color 0.2s ease;\n    min-width: 24px;\n    min-height: 24px;\n    display: flex;\n    align-items: center;\n}\n\n.ranking-item:hover {\n    background: #e9ecef;\n}\n\n.ranking-item:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.ranking-item.dragging {\n    opacity: 0.5;\n    background: #007bff;\n    color: white;\n}\n\n.reorder-button {\n    background: #6c757d;\n    color: white;\n    border: none;\n    padding: 8px 16px;\n    font-size: 14px;\n    border-radius: 4px;\n    cursor: pointer;\n    align-self: flex-start;\n    min-width: 24px;\n    min-height: 24px;\n}\n\n.reorder-button:hover {\n    background: #5a6268;\n}\n\n.reorder-button:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\ninput[type=\"text\"],\ntextarea {\n    width: 100%;\n    padding: 0.5rem;\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    font-family: inherit;\n    font-size: 1rem;\n}\n\ntextarea {\n    resize: vertical;\n    min-height: 80px;\n}\n\ninput[type=\"text\"]:focus,\ntextarea:focus {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n    border-color: #005fcc;\n}\n\nbutton {\n    background-color: #007bff;\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    border-radius: 4px;\n    cursor: pointer;\n    transition: background-color 0.2s ease;\n    min-width: 44px;\n    min-height: 44px;\n    align-self: center;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}\n\nbutton:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\nbutton:active {\n    background-color: #004085;\n}\n\nbutton:disabled {\n    background-color: #6c757d;\n    cursor: not-allowed;\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <div class=\"container\">\n        <form action=\"submit\" method=\"post\" id=\"main-form\">\n            <button type=\"submit\" id=\"submit-btn\">Submit</button>\n        </form>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { Question } from './common/Question.js';\nimport { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';\nimport { OpenQuestion } from './common/OpenQuestion.js';\nimport { RatingQuestion } from './common/RatingQuestion.js';\nimport { RankingQuestion } from './common/RankingQuestion.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n    const form = document.getElementById('main-form');\n    const submitBtn = document.getElementById('submit-btn');\n    \n    const sampleQuestion = new Question('sample empty question', 'sample-empty-question');\n    form.prepend(sampleQuestion.root);\n    \n    const singleQuestion = new SingleSelectionQuestion('What is your favorite color?', 'single1', ['Red', 'Blue', 'Green']);\n    form.prepend(singleQuestion.root);\n    \n    const multiQuestion = new MultiSelectionQuestion('Which sports do you enjoy?', 'multi1', ['Soccer', 'Basketball', 'Tennis']);\n    form.prepend(multiQuestion.root);\n    \n    const openQuestion1 = new OpenQuestion('What is your name?', 'open1', false);\n    form.prepend(openQuestion1.root);\n    \n    const openQuestion2 = new OpenQuestion('Tell us about yourself', 'open2', true);\n    form.prepend(openQuestion2.root);\n    \n    const ratingQuestion1 = new RatingQuestion('How would you rate our service?', 'rating1');\n    form.prepend(ratingQuestion1.root);\n    \n    const ratingQuestion2 = new RatingQuestion('Rate your overall experience', 'rating2', 10);\n    form.prepend(ratingQuestion2.root);\n    \n    const rankingQuestion = new RankingQuestion('Rank your preferred programming languages', 'ranking1', ['JavaScript', 'Python', 'Java']);\n    form.prepend(rankingQuestion.root);\n    \n    form.addEventListener('submit', (e) => {\n        e.preventDefault();\n        console.log('Form submitted');\n        \n        submitBtn.textContent = 'Submitting...';\n        submitBtn.disabled = true;\n        \n        setTimeout(() => {\n            submitBtn.textContent = 'Submit';\n            submitBtn.disabled = false;\n        }, 2000);\n    });\n});\n```"
        },
        {
          "type": "text",
          "text": "Class NpsQuestion (file 'common/NpsQuestion.js') inherits from Question. Its constructor params are: title (string), name (string). Highlight the clicked score block element (class 'score'), and store score (0-10) in param-named control. Create a NpsQuestion with random title, 'nps1' name. Prepend it to the form. \n Do not compress the original code in file and return full file."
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
common/NpsQuestion.js
import { Question } from './Question.js';

export class NpsQuestion extends Question {
    constructor(title, name) {
        super(title, name);
        this.score = null;
        this.createNpsScale();
    }
    
    createNpsScale() {
        const body = this.root.querySelector('.q-body');
        
        const npsContainer = document.createElement('div');
        npsContainer.className = 'nps-container';
        
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = this.name;
        hiddenInput.value = '';
        
        const labelsContainer = document.createElement('div');
        labelsContainer.className = 'nps-labels';
        
        const notLikelyLabel = document.createElement('span');
        notLikelyLabel.className = 'nps-label';
        notLikelyLabel.textContent = 'Not at all likely';
        
        const extremelyLikelyLabel = document.createElement('span');
        extremelyLikelyLabel.className = 'nps-label';
        extremelyLikelyLabel.textContent = 'Extremely likely';
        
        labelsContainer.appendChild(notLikelyLabel);
        labelsContainer.appendChild(extremelyLikelyLabel);
        
        const scoresContainer = document.createElement('div');
        scoresContainer.className = 'nps-scores';
        
        for (let i = 0; i <= 10; i++) {
            const scoreButton = document.createElement('button');
            scoreButton.type = 'button';
            scoreButton.className = 'score';
            scoreButton.textContent = i;
            scoreButton.setAttribute('aria-label', `Score ${i} out of 10`);
            scoreButton.dataset.score = i;
            
            scoreButton.addEventListener('click', () => {
                this.setScore(i);
                hiddenInput.value = i.toString();
            });
            
            scoresContainer.appendChild(scoreButton);
        }
        
        body.appendChild(labelsContainer);
        body.appendChild(scoresContainer);
        body.appendChild(hiddenInput);
    }
    
    setScore(score) {
        this.score = score;
        this.highlightScore(score);
    }
    
    highlightScore(score) {
        const scoreButtons = this.root.querySelectorAll('.score');
        scoreButtons.forEach((button) => {
            if (parseInt(button.dataset.score) === score) {
                button.classList.add('selected');
            } else {
                button.classList.remove('selected');
            }
        });
    }
}
```

```css
index.css
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: system-ui, -apple-system, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f5f5;
    padding: 2rem;
}

.container {
    max-width: 600px;
    margin: 0 auto;
    background: white;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    padding: 2rem;
}

form {
    display: flex;
    flex-direction: column;
    gap: 1rem;
    min-height: 200px;
}

.q {
    border: 1px solid #ddd;
    border-radius: 4px;
    padding: 1rem;
    margin-bottom: 1rem;
}

.q-title {
    font-weight: bold;
    margin-bottom: 0.5rem;
    color: #555;
}

.q-body {
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
}

.option-wrapper {
    display: flex;
    align-items: center;
    gap: 0.5rem;
}

.option-wrapper input[type="radio"] {
    min-width: 16px;
    min-height: 16px;
}

.option-wrapper input[type="checkbox"] {
    min-width: 16px;
    min-height: 16px;
}

.option-wrapper label {
    cursor: pointer;
    flex: 1;
}

.rating-container {
    display: flex;
    gap: 0.25rem;
}

.star {
    background: none;
    border: none;
    font-size: 24px;
    color: #ddd;
    cursor: pointer;
    padding: 4px;
    min-width: 32px;
    min-height: 32px;
    transition: color 0.2s ease;
}

.star:hover {
    color: #ffc107;
}

.star.active {
    color: #ffc107;
}

.star:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.ranking-container {
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
    border: 1px solid #ddd;
    border-radius: 4px;
    padding: 0.5rem;
    min-height: 100px;
}

.ranking-item {
    background: #f8f9fa;
    border: 1px solid #dee2e6;
    border-radius: 4px;
    padding: 0.75rem;
    cursor: move;
    user-select: none;
    transition: background-color 0.2s ease;
    min-width: 24px;
    min-height: 24px;
    display: flex;
    align-items: center;
}

.ranking-item:hover {
    background: #e9ecef;
}

.ranking-item:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.ranking-item.dragging {
    opacity: 0.5;
    background: #007bff;
    color: white;
}

.reorder-button {
    background: #6c757d;
    color: white;
    border: none;
    padding: 8px 16px;
    font-size: 14px;
    border-radius: 4px;
    cursor: pointer;
    align-self: flex-start;
    min-width: 24px;
    min-height: 24px;
}

.reorder-button:hover {
    background: #5a6268;
}

.reorder-button:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.nps-container {
    display: flex;
    flex-direction: column;
    gap: 1rem;
}

.nps-labels {
    display: flex;
    justify-content: space-between;
    font-size: 0.9rem;
    color: #666;
}

.nps-scores {
    display: flex;
    gap: 0.25rem;
    justify-content: center;
}

.score {
    background: #f8f9fa;
    border: 1px solid #dee2e6;
    color: #333;
    padding: 8px 12px;
    font-size: 14px;
    border-radius: 4px;
    cursor: pointer;
    transition: all 0.2s ease;
    min-width: 44px;
    min-height: 44px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.score:hover {
    background: #e9ecef;
    border-color: #adb5bd;
}

.score:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.score.selected {
    background: #007bff;
    border-color: #007bff;
    color: white;
}

input[type="text"],
textarea {
    width: 100%;
    padding: 0.5rem;
    border: 1px solid #ddd;
    border-radius: 4px;
    font-family: inherit;
    font-size: 1rem;
}

textarea {
    resize: vertical;
    min-height: 80px;
}

input[type="text"]:focus,
textarea:focus {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
    border-color: #005fcc;
}

button {
    background-color: #007bff;
    color: white;
    border: none;
    padding: 12px 24px;
    font-size: 16px;
    border-radius: 4px;
    cursor: pointer;
    transition: background-color 0.2s ease;
    min-width: 44px;
    min-height: 44px;
    align-self: center;
}

button:hover {
    background-color: #0056b3;
}

button:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

button:active {
    background-color: #004085;
}

button:disabled {
    background-color: #6c757d;
    cursor: not-allowed;
}
```

```javascript
index.js
import { Question } from './common/Question.js';
import { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';
import { OpenQuestion } from './common/OpenQuestion.js';
import { RatingQuestion } from './common/RatingQuestion.js';
import { RankingQuestion } from './common/RankingQuestion.js';
import { NpsQuestion } from './common/NpsQuestion.js';

document.addEventListener('DOMContentLoaded', () => {
    const form = document.getElementById('main-form');
    const submitBtn = document.getElementById('submit-btn');
    
    const sampleQuestion = new Question('sample empty question', 'sample-empty-question');
    form.prepend(sampleQuestion.root);
    
    const singleQuestion = new SingleSelectionQuestion('What is your favorite color?', 'single1', ['Red', 'Blue', 'Green']);
    form.prepend(singleQuestion.root);
    
    const multiQuestion = new MultiSelectionQuestion('Which sports do you enjoy?', 'multi1', ['Soccer', 'Basketball', 'Tennis']);
    form.prepend(multiQuestion.root);
    
    const openQuestion1 = new OpenQuestion('What is your name?', 'open1', false);
    form.prepend(openQuestion1.root);
    
    const openQuestion2 = new OpenQuestion('Tell us about yourself', 'open2', true);
    form.prepend(openQuestion2.root);
    
    const ratingQuestion1 = new RatingQuestion('How would you rate our service?', 'rating1');
    form.prepend(ratingQuestion1.root);
    
    const ratingQuestion2 = new RatingQuestion('Rate your overall experience', 'rating2', 10);
    form.prepend(ratingQuestion2.root);
    
    const rankingQuestion = new RankingQuestion('Rank your preferred programming languages', 'ranking1', ['JavaScript', 'Python', 'Java']);
    form.prepend(rankingQuestion.root);
    
    const npsQuestion = new NpsQuestion('How likely are you to recommend our product to a friend or colleague?', 'nps1');
    form.prepend(npsQuestion.root);
    
    form.addEventListener('submit', (e) => {
        e.preventDefault();
        console.log('Form submitted');
        
        submitBtn.textContent = 'Submitting...';
        submitBtn.disabled = true;
        
        setTimeout(() => {
            submitBtn.textContent = 'Submit';
            submitBtn.disabled = false;
        }, 2000);
    });
});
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
          "text": "```common/MultiSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n    \n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const wrapper = document.createElement('div');\n            wrapper.className = 'option-wrapper';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.id = `${this.name}-${index}`;\n            checkbox.value = index;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            label.textContent = option;\n            \n            wrapper.appendChild(checkbox);\n            wrapper.appendChild(label);\n            body.appendChild(wrapper);\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/NpsQuestion.js\nimport { Question } from './Question.js';\n\nexport class NpsQuestion extends Question {\n    constructor(title, name) {\n        super(title, name);\n        this.score = null;\n        this.createNpsScale();\n    }\n    \n    createNpsScale() {\n        const body = this.root.querySelector('.q-body');\n        \n        const npsContainer = document.createElement('div');\n        npsContainer.className = 'nps-container';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '';\n        \n        const labelsContainer = document.createElement('div');\n        labelsContainer.className = 'nps-labels';\n        \n        const notLikelyLabel = document.createElement('span');\n        notLikelyLabel.className = 'nps-label';\n        notLikelyLabel.textContent = 'Not at all likely';\n        \n        const extremelyLikelyLabel = document.createElement('span');\n        extremelyLikelyLabel.className = 'nps-label';\n        extremelyLikelyLabel.textContent = 'Extremely likely';\n        \n        labelsContainer.appendChild(notLikelyLabel);\n        labelsContainer.appendChild(extremelyLikelyLabel);\n        \n        const scoresContainer = document.createElement('div');\n        scoresContainer.className = 'nps-scores';\n        \n        for (let i = 0; i <= 10; i++) {\n            const scoreButton = document.createElement('button');\n            scoreButton.type = 'button';\n            scoreButton.className = 'score';\n            scoreButton.textContent = i;\n            scoreButton.setAttribute('aria-label', `Score ${i} out of 10`);\n            scoreButton.dataset.score = i;\n            \n            scoreButton.addEventListener('click', () => {\n                this.setScore(i);\n                hiddenInput.value = i.toString();\n            });\n            \n            scoresContainer.appendChild(scoreButton);\n        }\n        \n        body.appendChild(labelsContainer);\n        body.appendChild(scoresContainer);\n        body.appendChild(hiddenInput);\n    }\n    \n    setScore(score) {\n        this.score = score;\n        this.highlightScore(score);\n    }\n    \n    highlightScore(score) {\n        const scoreButtons = this.root.querySelectorAll('.score');\n        scoreButtons.forEach((button) => {\n            if (parseInt(button.dataset.score) === score) {\n                button.classList.add('selected');\n            } else {\n                button.classList.remove('selected');\n            }\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/OpenQuestion.js\nimport { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n    constructor(title, name, isMultilines) {\n        super(title, name);\n        this.isMultilines = isMultilines;\n        this.createInput();\n    }\n    \n    createInput() {\n        const body = this.root.querySelector('.q-body');\n        \n        if (this.isMultilines) {\n            const textarea = document.createElement('textarea');\n            textarea.name = this.name;\n            textarea.id = this.name;\n            textarea.rows = 4;\n            body.appendChild(textarea);\n        } else {\n            const input = document.createElement('input');\n            input.type = 'text';\n            input.name = this.name;\n            input.id = this.name;\n            body.appendChild(input);\n        }\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Question.js\nexport class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = this.createRoot();\n    }\n    \n    createRoot() {\n        const fieldset = document.createElement('fieldset');\n        fieldset.className = 'q';\n        fieldset.id = this.name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = this.title;\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n        \n        return fieldset;\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/RankingQuestion.js\nimport { Question } from './Question.js';\n\nexport class RankingQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.currentOrder = options.map((_, index) => index);\n        this.createRanking();\n    }\n    \n    createRanking() {\n        const body = this.root.querySelector('.q-body');\n        \n        const rankingContainer = document.createElement('div');\n        rankingContainer.className = 'ranking-container';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = this.currentOrder.join(',');\n        \n        this.options.forEach((option, index) => {\n            const item = document.createElement('div');\n            item.className = 'ranking-item';\n            item.draggable = true;\n            item.textContent = option;\n            item.dataset.originalIndex = index;\n            item.tabIndex = 0;\n            item.setAttribute('role', 'button');\n            item.setAttribute('aria-label', `${option}, position ${index + 1} of ${this.options.length}. Draggable.`);\n            \n            item.addEventListener('dragstart', (e) => {\n                e.dataTransfer.setData('text/plain', index);\n                item.classList.add('dragging');\n            });\n            \n            item.addEventListener('dragend', () => {\n                item.classList.remove('dragging');\n            });\n            \n            item.addEventListener('dragover', (e) => {\n                e.preventDefault();\n                const draggingItem = rankingContainer.querySelector('.dragging');\n                if (draggingItem && draggingItem !== item) {\n                    const rect = item.getBoundingClientRect();\n                    const midpoint = rect.top + rect.height / 2;\n                    const insertAfter = e.clientY > midpoint;\n                    \n                    if (insertAfter) {\n                        item.parentNode.insertBefore(draggingItem, item.nextSibling);\n                    } else {\n                        item.parentNode.insertBefore(draggingItem, item);\n                    }\n                    \n                    this.updateOrder(rankingContainer, hiddenInput);\n                }\n            });\n            \n            item.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter' || e.key === ' ') {\n                    e.preventDefault();\n                    this.moveItemWithKeyboard(item, e.key === 'Enter' ? 'down' : 'up', rankingContainer, hiddenInput);\n                }\n            });\n            \n            rankingContainer.appendChild(item);\n        });\n        \n        const reorderButton = document.createElement('button');\n        reorderButton.type = 'button';\n        reorderButton.className = 'reorder-button';\n        reorderButton.textContent = 'Reorder items with keyboard';\n        reorderButton.setAttribute('aria-label', 'Use Enter to move item down, Space to move item up');\n        \n        body.appendChild(rankingContainer);\n        body.appendChild(reorderButton);\n        body.appendChild(hiddenInput);\n    }\n    \n    moveItemWithKeyboard(item, direction, container, hiddenInput) {\n        if (direction === 'down' && item.nextElementSibling) {\n            container.insertBefore(item, item.nextElementSibling.nextElementSibling);\n        } else if (direction === 'up' && item.previousElementSibling) {\n            container.insertBefore(item, item.previousElementSibling);\n        }\n        this.updateOrder(container, hiddenInput);\n        item.focus();\n    }\n    \n    updateOrder(container, hiddenInput) {\n        const items = container.querySelectorAll('.ranking-item');\n        this.currentOrder = Array.from(items).map(item => parseInt(item.dataset.originalIndex));\n        hiddenInput.value = this.currentOrder.join(',');\n        \n        items.forEach((item, index) => {\n            item.setAttribute('aria-label', `${item.textContent}, position ${index + 1} of ${items.length}. Draggable.`);\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/RatingQuestion.js\nimport { Question } from './Question.js';\n\nexport class RatingQuestion extends Question {\n    constructor(title, name, starCount = 5) {\n        super(title, name);\n        this.starCount = starCount;\n        this.rating = 0;\n        this.createRating();\n    }\n    \n    createRating() {\n        const body = this.root.querySelector('.q-body');\n        \n        const ratingContainer = document.createElement('div');\n        ratingContainer.className = 'rating-container';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '0';\n        \n        for (let i = 1; i <= this.starCount; i++) {\n            const star = document.createElement('button');\n            star.type = 'button';\n            star.className = 'star';\n            star.setAttribute('aria-label', `Rate ${i} out of ${this.starCount} stars`);\n            star.innerHTML = '★';\n            star.dataset.rating = i;\n            \n            star.addEventListener('click', () => {\n                this.setRating(i);\n                hiddenInput.value = (i / this.starCount).toString();\n            });\n            \n            star.addEventListener('mouseover', () => {\n                this.highlightStars(i);\n            });\n            \n            ratingContainer.appendChild(star);\n        }\n        \n        ratingContainer.addEventListener('mouseleave', () => {\n            this.highlightStars(this.rating);\n        });\n        \n        body.appendChild(ratingContainer);\n        body.appendChild(hiddenInput);\n    }\n    \n    setRating(rating) {\n        this.rating = rating;\n        this.highlightStars(rating);\n    }\n    \n    highlightStars(count) {\n        const stars = this.root.querySelectorAll('.star');\n        stars.forEach((star, index) => {\n            if (index < count) {\n                star.classList.add('active');\n            } else {\n                star.classList.remove('active');\n            }\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SingleSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n    \n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const wrapper = document.createElement('div');\n            wrapper.className = 'option-wrapper';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.id = `${this.name}-${index}`;\n            radio.value = index;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            label.textContent = option;\n            \n            wrapper.appendChild(radio);\n            wrapper.appendChild(label);\n            body.appendChild(wrapper);\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.css\n* {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\nbody {\n    font-family: system-ui, -apple-system, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    padding: 2rem;\n}\n\n.container {\n    max-width: 600px;\n    margin: 0 auto;\n    background: white;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    padding: 2rem;\n}\n\nform {\n    display: flex;\n    flex-direction: column;\n    gap: 1rem;\n    min-height: 200px;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    padding: 1rem;\n    margin-bottom: 1rem;\n}\n\n.q-title {\n    font-weight: bold;\n    margin-bottom: 0.5rem;\n    color: #555;\n}\n\n.q-body {\n    display: flex;\n    flex-direction: column;\n    gap: 0.5rem;\n}\n\n.option-wrapper {\n    display: flex;\n    align-items: center;\n    gap: 0.5rem;\n}\n\n.option-wrapper input[type=\"radio\"] {\n    min-width: 16px;\n    min-height: 16px;\n}\n\n.option-wrapper input[type=\"checkbox\"] {\n    min-width: 16px;\n    min-height: 16px;\n}\n\n.option-wrapper label {\n    cursor: pointer;\n    flex: 1;\n}\n\n.rating-container {\n    display: flex;\n    gap: 0.25rem;\n}\n\n.star {\n    background: none;\n    border: none;\n    font-size: 24px;\n    color: #ddd;\n    cursor: pointer;\n    padding: 4px;\n    min-width: 32px;\n    min-height: 32px;\n    transition: color 0.2s ease;\n}\n\n.star:hover {\n    color: #ffc107;\n}\n\n.star.active {\n    color: #ffc107;\n}\n\n.star:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.ranking-container {\n    display: flex;\n    flex-direction: column;\n    gap: 0.5rem;\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    padding: 0.5rem;\n    min-height: 100px;\n}\n\n.ranking-item {\n    background: #f8f9fa;\n    border: 1px solid #dee2e6;\n    border-radius: 4px;\n    padding: 0.75rem;\n    cursor: move;\n    user-select: none;\n    transition: background-color 0.2s ease;\n    min-width: 24px;\n    min-height: 24px;\n    display: flex;\n    align-items: center;\n}\n\n.ranking-item:hover {\n    background: #e9ecef;\n}\n\n.ranking-item:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.ranking-item.dragging {\n    opacity: 0.5;\n    background: #007bff;\n    color: white;\n}\n\n.reorder-button {\n    background: #6c757d;\n    color: white;\n    border: none;\n    padding: 8px 16px;\n    font-size: 14px;\n    border-radius: 4px;\n    cursor: pointer;\n    align-self: flex-start;\n    min-width: 24px;\n    min-height: 24px;\n}\n\n.reorder-button:hover {\n    background: #5a6268;\n}\n\n.reorder-button:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.nps-container {\n    display: flex;\n    flex-direction: column;\n    gap: 1rem;\n}\n\n.nps-labels {\n    display: flex;\n    justify-content: space-between;\n    font-size: 0.9rem;\n    color: #666;\n}\n\n.nps-scores {\n    display: flex;\n    gap: 0.25rem;\n    justify-content: center;\n}\n\n.score {\n    background: #f8f9fa;\n    border: 1px solid #dee2e6;\n    color: #333;\n    padding: 8px 12px;\n    font-size: 14px;\n    border-radius: 4px;\n    cursor: pointer;\n    transition: all 0.2s ease;\n    min-width: 44px;\n    min-height: 44px;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n}\n\n.score:hover {\n    background: #e9ecef;\n    border-color: #adb5bd;\n}\n\n.score:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.score.selected {\n    background: #007bff;\n    border-color: #007bff;\n    color: white;\n}\n\ninput[type=\"text\"],\ntextarea {\n    width: 100%;\n    padding: 0.5rem;\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    font-family: inherit;\n    font-size: 1rem;\n}\n\ntextarea {\n    resize: vertical;\n    min-height: 80px;\n}\n\ninput[type=\"text\"]:focus,\ntextarea:focus {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n    border-color: #005fcc;\n}\n\nbutton {\n    background-color: #007bff;\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    border-radius: 4px;\n    cursor: pointer;\n    transition: background-color 0.2s ease;\n    min-width: 44px;\n    min-height: 44px;\n    align-self: center;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}\n\nbutton:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\nbutton:active {\n    background-color: #004085;\n}\n\nbutton:disabled {\n    background-color: #6c757d;\n    cursor: not-allowed;\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <div class=\"container\">\n        <form action=\"submit\" method=\"post\" id=\"main-form\">\n            <button type=\"submit\" id=\"submit-btn\">Submit</button>\n        </form>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { Question } from './common/Question.js';\nimport { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';\nimport { OpenQuestion } from './common/OpenQuestion.js';\nimport { RatingQuestion } from './common/RatingQuestion.js';\nimport { RankingQuestion } from './common/RankingQuestion.js';\nimport { NpsQuestion } from './common/NpsQuestion.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n    const form = document.getElementById('main-form');\n    const submitBtn = document.getElementById('submit-btn');\n    \n    const sampleQuestion = new Question('sample empty question', 'sample-empty-question');\n    form.prepend(sampleQuestion.root);\n    \n    const singleQuestion = new SingleSelectionQuestion('What is your favorite color?', 'single1', ['Red', 'Blue', 'Green']);\n    form.prepend(singleQuestion.root);\n    \n    const multiQuestion = new MultiSelectionQuestion('Which sports do you enjoy?', 'multi1', ['Soccer', 'Basketball', 'Tennis']);\n    form.prepend(multiQuestion.root);\n    \n    const openQuestion1 = new OpenQuestion('What is your name?', 'open1', false);\n    form.prepend(openQuestion1.root);\n    \n    const openQuestion2 = new OpenQuestion('Tell us about yourself', 'open2', true);\n    form.prepend(openQuestion2.root);\n    \n    const ratingQuestion1 = new RatingQuestion('How would you rate our service?', 'rating1');\n    form.prepend(ratingQuestion1.root);\n    \n    const ratingQuestion2 = new RatingQuestion('Rate your overall experience', 'rating2', 10);\n    form.prepend(ratingQuestion2.root);\n    \n    const rankingQuestion = new RankingQuestion('Rank your preferred programming languages', 'ranking1', ['JavaScript', 'Python', 'Java']);\n    form.prepend(rankingQuestion.root);\n    \n    const npsQuestion = new NpsQuestion('How likely are you to recommend our product to a friend or colleague?', 'nps1');\n    form.prepend(npsQuestion.root);\n    \n    form.addEventListener('submit', (e) => {\n        e.preventDefault();\n        console.log('Form submitted');\n        \n        submitBtn.textContent = 'Submitting...';\n        submitBtn.disabled = true;\n        \n        setTimeout(() => {\n            submitBtn.textContent = 'Submit';\n            submitBtn.disabled = false;\n        }, 2000);\n    });\n});\n```"
        },
        {
          "type": "text",
          "text": "Class LikertQuestion (file 'common/LikertQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array), statements (string array). LikertQuestion is a table whose each row represents a statement (single selection), and each column is a radio option. Store each statement selection value in the control whose name is like {param-name}_{statement-index}. Create a LikertQuestion with random title, 'likert1' name, 5 random options, 3 statements. Prepend it to the form. \n Do not compress the original code in file and return full file."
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
```common/LikertQuestion.js
import { Question } from './Question.js';

export class LikertQuestion extends Question {
    constructor(title, name, options, statements) {
        super(title, name);
        this.options = options;
        this.statements = statements;
        this.createLikertScale();
    }
    
    createLikertScale() {
        const body = this.root.querySelector('.q-body');
        
        const table = document.createElement('table');
        table.className = 'likert-table';
        
        const thead = document.createElement('thead');
        const headerRow = document.createElement('tr');
        
        const emptyHeader = document.createElement('th');
        emptyHeader.scope = 'col';
        headerRow.appendChild(emptyHeader);
        
        this.options.forEach(option => {
            const th = document.createElement('th');
            th.scope = 'col';
            th.textContent = option;
            headerRow.appendChild(th);
        });
        
        thead.appendChild(headerRow);
        table.appendChild(thead);
        
        const tbody = document.createElement('tbody');
        
        this.statements.forEach((statement, statementIndex) => {
            const row = document.createElement('tr');
            
            const statementCell = document.createElement('th');
            statementCell.scope = 'row';
            statementCell.textContent = statement;
            row.appendChild(statementCell);
            
            this.options.forEach((option, optionIndex) => {
                const cell = document.createElement('td');
                
                const radio = document.createElement('input');
                radio.type = 'radio';
                radio.name = `${this.name}_${statementIndex}`;
                radio.id = `${this.name}_${statementIndex}_${optionIndex}`;
                radio.value = optionIndex;
                
                const label = document.createElement('label');
                label.htmlFor = `${this.name}_${statementIndex}_${optionIndex}`;
                label.setAttribute('aria-label', `${statement} - ${option}`);
                label.appendChild(radio);
                
                cell.appendChild(label);
                row.appendChild(cell);
            });
            
            tbody.appendChild(row);
        });
        
        table.appendChild(tbody);
        body.appendChild(table);
    }
}
```

```index.css
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: system-ui, -apple-system, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f5f5;
    padding: 2rem;
}

.container {
    max-width: 600px;
    margin: 0 auto;
    background: white;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    padding: 2rem;
}

form {
    display: flex;
    flex-direction: column;
    gap: 1rem;
    min-height: 200px;
}

.q {
    border: 1px solid #ddd;
    border-radius: 4px;
    padding: 1rem;
    margin-bottom: 1rem;
}

.q-title {
    font-weight: bold;
    margin-bottom: 0.5rem;
    color: #555;
}

.q-body {
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
}

.option-wrapper {
    display: flex;
    align-items: center;
    gap: 0.5rem;
}

.option-wrapper input[type="radio"] {
    min-width: 16px;
    min-height: 16px;
}

.option-wrapper input[type="checkbox"] {
    min-width: 16px;
    min-height: 16px;
}

.option-wrapper label {
    cursor: pointer;
    flex: 1;
}

.rating-container {
    display: flex;
    gap: 0.25rem;
}

.star {
    background: none;
    border: none;
    font-size: 24px;
    color: #ddd;
    cursor: pointer;
    padding: 4px;
    min-width: 32px;
    min-height: 32px;
    transition: color 0.2s ease;
}

.star:hover {
    color: #ffc107;
}

.star.active {
    color: #ffc107;
}

.star:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.ranking-container {
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
    border: 1px solid #ddd;
    border-radius: 4px;
    padding: 0.5rem;
    min-height: 100px;
}

.ranking-item {
    background: #f8f9fa;
    border: 1px solid #dee2e6;
    border-radius: 4px;
    padding: 0.75rem;
    cursor: move;
    user-select: none;
    transition: background-color 0.2s ease;
    min-width: 24px;
    min-height: 24px;
    display: flex;
    align-items: center;
}

.ranking-item:hover {
    background: #e9ecef;
}

.ranking-item:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.ranking-item.dragging {
    opacity: 0.5;
    background: #007bff;
    color: white;
}

.reorder-button {
    background: #6c757d;
    color: white;
    border: none;
    padding: 8px 16px;
    font-size: 14px;
    border-radius: 4px;
    cursor: pointer;
    align-self: flex-start;
    min-width: 24px;
    min-height: 24px;
}

.reorder-button:hover {
    background: #5a6268;
}

.reorder-button:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.nps-container {
    display: flex;
    flex-direction: column;
    gap: 1rem;
}

.nps-labels {
    display: flex;
    justify-content: space-between;
    font-size: 0.9rem;
    color: #666;
}

.nps-scores {
    display: flex;
    gap: 0.25rem;
    justify-content: center;
}

.score {
    background: #f8f9fa;
    border: 1px solid #dee2e6;
    color: #333;
    padding: 8px 12px;
    font-size: 14px;
    border-radius: 4px;
    cursor: pointer;
    transition: all 0.2s ease;
    min-width: 44px;
    min-height: 44px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.score:hover {
    background: #e9ecef;
    border-color: #adb5bd;
}

.score:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.score.selected {
    background: #007bff;
    border-color: #007bff;
    color: white;
}

input[type="text"],
textarea {
    width: 100%;
    padding: 0.5rem;
    border: 1px solid #ddd;
    border-radius: 4px;
    font-family: inherit;
    font-size: 1rem;
}

textarea {
    resize: vertical;
    min-height: 80px;
}

input[type="text"]:focus,
textarea:focus {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
    border-color: #005fcc;
}

button {
    background-color: #007bff;
    color: white;
    border: none;
    padding: 12px 24px;
    font-size: 16px;
    border-radius: 4px;
    cursor: pointer;
    transition: background-color 0.2s ease;
    min-width: 44px;
    min-height: 44px;
    align-self: center;
}

button:hover {
    background-color: #0056b3;
}

button:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

button:active {
    background-color: #004085;
}

button:disabled {
    background-color: #6c757d;
    cursor: not-allowed;
}

.likert-table {
    width: 100%;
    border-collapse: collapse;
    margin: 0.5rem 0;
}

.likert-table th,
.likert-table td {
    border: 1px solid #ddd;
    padding: 0.5rem;
    text-align: center;
    vertical-align: middle;
}

.likert-table th {
    background-color: #f8f9fa;
    font-weight: bold;
}

.likert-table th[scope="row"] {
    text-align: left;
    background-color: #fff;
    font-weight: normal;
}

.likert-table label {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 100%;
    height: 44px;
    cursor: pointer;
}

.likert-table input[type="radio"] {
    margin: 0;
    min-width: 16px;
    min-height: 16px;
}

.likert-table input[type="radio"]:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}
```

```index.js
import { Question } from './common/Question.js';
import { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';
import { OpenQuestion } from './common/OpenQuestion.js';
import { RatingQuestion } from './common/RatingQuestion.js';
import { RankingQuestion } from './common/RankingQuestion.js';
import { NpsQuestion } from './common/NpsQuestion.js';
import { LikertQuestion } from './common/LikertQuestion.js';

document.addEventListener('DOMContentLoaded', () => {
    const form = document.getElementById('main-form');
    const submitBtn = document.getElementById('submit-btn');
    
    const sampleQuestion = new Question('sample empty question', 'sample-empty-question');
    form.prepend(sampleQuestion.root);
    
    const singleQuestion = new SingleSelectionQuestion('What is your favorite color?', 'single1', ['Red', 'Blue', 'Green']);
    form.prepend(singleQuestion.root);
    
    const multiQuestion = new MultiSelectionQuestion('Which sports do you enjoy?', 'multi1', ['Soccer', 'Basketball', 'Tennis']);
    form.prepend(multiQuestion.root);
    
    const openQuestion1 = new OpenQuestion('What is your name?', 'open1', false);
    form.prepend(openQuestion1.root);
    
    const openQuestion2 = new OpenQuestion('Tell us about yourself', 'open2', true);
    form.prepend(openQuestion2.root);
    
    const ratingQuestion1 = new RatingQuestion('How would you rate our service?', 'rating1');
    form.prepend(ratingQuestion1.root);
    
    const ratingQuestion2 = new RatingQuestion('Rate your overall experience', 'rating2', 10);
    form.prepend(ratingQuestion2.root);
    
    const rankingQuestion = new RankingQuestion('Rank your preferred programming languages', 'ranking1', ['JavaScript', 'Python', 'Java']);
    form.prepend(rankingQuestion.root);
    
    const npsQuestion = new NpsQuestion('How likely are you to recommend our product to a friend or colleague?', 'nps1');
    form.prepend(npsQuestion.root);
    
    const likertQuestion = new LikertQuestion('Please rate your agreement with the following statements', 'likert1', ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'], ['I enjoy learning new technologies', 'Remote work improves my productivity', 'Team collaboration is essential for success']);
    form.prepend(likertQuestion.root);
    
    form.addEventListener('submit', (e) => {
        e.preventDefault();
        console.log('Form submitted');
        
        submitBtn.textContent = 'Submitting...';
        submitBtn.disabled = true;
        
        setTimeout(() => {
            submitBtn.textContent = 'Submit';
            submitBtn.disabled = false;
        }, 2000);
    });
});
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
          "text": "```common/LikertQuestion.js\nimport { Question } from './Question.js';\n\nexport class LikertQuestion extends Question {\n    constructor(title, name, options, statements) {\n        super(title, name);\n        this.options = options;\n        this.statements = statements;\n        this.createLikertScale();\n    }\n    \n    createLikertScale() {\n        const body = this.root.querySelector('.q-body');\n        \n        const table = document.createElement('table');\n        table.className = 'likert-table';\n        \n        const thead = document.createElement('thead');\n        const headerRow = document.createElement('tr');\n        \n        const emptyHeader = document.createElement('th');\n        emptyHeader.scope = 'col';\n        headerRow.appendChild(emptyHeader);\n        \n        this.options.forEach(option => {\n            const th = document.createElement('th');\n            th.scope = 'col';\n            th.textContent = option;\n            headerRow.appendChild(th);\n        });\n        \n        thead.appendChild(headerRow);\n        table.appendChild(thead);\n        \n        const tbody = document.createElement('tbody');\n        \n        this.statements.forEach((statement, statementIndex) => {\n            const row = document.createElement('tr');\n            \n            const statementCell = document.createElement('th');\n            statementCell.scope = 'row';\n            statementCell.textContent = statement;\n            row.appendChild(statementCell);\n            \n            this.options.forEach((option, optionIndex) => {\n                const cell = document.createElement('td');\n                \n                const radio = document.createElement('input');\n                radio.type = 'radio';\n                radio.name = `${this.name}_${statementIndex}`;\n                radio.id = `${this.name}_${statementIndex}_${optionIndex}`;\n                radio.value = optionIndex;\n                \n                const label = document.createElement('label');\n                label.htmlFor = `${this.name}_${statementIndex}_${optionIndex}`;\n                label.setAttribute('aria-label', `${statement} - ${option}`);\n                label.appendChild(radio);\n                \n                cell.appendChild(label);\n                row.appendChild(cell);\n            });\n            \n            tbody.appendChild(row);\n        });\n        \n        table.appendChild(tbody);\n        body.appendChild(table);\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/MultiSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n    \n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const wrapper = document.createElement('div');\n            wrapper.className = 'option-wrapper';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.id = `${this.name}-${index}`;\n            checkbox.value = index;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            label.textContent = option;\n            \n            wrapper.appendChild(checkbox);\n            wrapper.appendChild(label);\n            body.appendChild(wrapper);\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/NpsQuestion.js\nimport { Question } from './Question.js';\n\nexport class NpsQuestion extends Question {\n    constructor(title, name) {\n        super(title, name);\n        this.score = null;\n        this.createNpsScale();\n    }\n    \n    createNpsScale() {\n        const body = this.root.querySelector('.q-body');\n        \n        const npsContainer = document.createElement('div');\n        npsContainer.className = 'nps-container';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '';\n        \n        const labelsContainer = document.createElement('div');\n        labelsContainer.className = 'nps-labels';\n        \n        const notLikelyLabel = document.createElement('span');\n        notLikelyLabel.className = 'nps-label';\n        notLikelyLabel.textContent = 'Not at all likely';\n        \n        const extremelyLikelyLabel = document.createElement('span');\n        extremelyLikelyLabel.className = 'nps-label';\n        extremelyLikelyLabel.textContent = 'Extremely likely';\n        \n        labelsContainer.appendChild(notLikelyLabel);\n        labelsContainer.appendChild(extremelyLikelyLabel);\n        \n        const scoresContainer = document.createElement('div');\n        scoresContainer.className = 'nps-scores';\n        \n        for (let i = 0; i <= 10; i++) {\n            const scoreButton = document.createElement('button');\n            scoreButton.type = 'button';\n            scoreButton.className = 'score';\n            scoreButton.textContent = i;\n            scoreButton.setAttribute('aria-label', `Score ${i} out of 10`);\n            scoreButton.dataset.score = i;\n            \n            scoreButton.addEventListener('click', () => {\n                this.setScore(i);\n                hiddenInput.value = i.toString();\n            });\n            \n            scoresContainer.appendChild(scoreButton);\n        }\n        \n        body.appendChild(labelsContainer);\n        body.appendChild(scoresContainer);\n        body.appendChild(hiddenInput);\n    }\n    \n    setScore(score) {\n        this.score = score;\n        this.highlightScore(score);\n    }\n    \n    highlightScore(score) {\n        const scoreButtons = this.root.querySelectorAll('.score');\n        scoreButtons.forEach((button) => {\n            if (parseInt(button.dataset.score) === score) {\n                button.classList.add('selected');\n            } else {\n                button.classList.remove('selected');\n            }\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/OpenQuestion.js\nimport { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n    constructor(title, name, isMultilines) {\n        super(title, name);\n        this.isMultilines = isMultilines;\n        this.createInput();\n    }\n    \n    createInput() {\n        const body = this.root.querySelector('.q-body');\n        \n        if (this.isMultilines) {\n            const textarea = document.createElement('textarea');\n            textarea.name = this.name;\n            textarea.id = this.name;\n            textarea.rows = 4;\n            body.appendChild(textarea);\n        } else {\n            const input = document.createElement('input');\n            input.type = 'text';\n            input.name = this.name;\n            input.id = this.name;\n            body.appendChild(input);\n        }\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Question.js\nexport class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = this.createRoot();\n    }\n    \n    createRoot() {\n        const fieldset = document.createElement('fieldset');\n        fieldset.className = 'q';\n        fieldset.id = this.name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = this.title;\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n        \n        return fieldset;\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/RankingQuestion.js\nimport { Question } from './Question.js';\n\nexport class RankingQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.currentOrder = options.map((_, index) => index);\n        this.createRanking();\n    }\n    \n    createRanking() {\n        const body = this.root.querySelector('.q-body');\n        \n        const rankingContainer = document.createElement('div');\n        rankingContainer.className = 'ranking-container';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = this.currentOrder.join(',');\n        \n        this.options.forEach((option, index) => {\n            const item = document.createElement('div');\n            item.className = 'ranking-item';\n            item.draggable = true;\n            item.textContent = option;\n            item.dataset.originalIndex = index;\n            item.tabIndex = 0;\n            item.setAttribute('role', 'button');\n            item.setAttribute('aria-label', `${option}, position ${index + 1} of ${this.options.length}. Draggable.`);\n            \n            item.addEventListener('dragstart', (e) => {\n                e.dataTransfer.setData('text/plain', index);\n                item.classList.add('dragging');\n            });\n            \n            item.addEventListener('dragend', () => {\n                item.classList.remove('dragging');\n            });\n            \n            item.addEventListener('dragover', (e) => {\n                e.preventDefault();\n                const draggingItem = rankingContainer.querySelector('.dragging');\n                if (draggingItem && draggingItem !== item) {\n                    const rect = item.getBoundingClientRect();\n                    const midpoint = rect.top + rect.height / 2;\n                    const insertAfter = e.clientY > midpoint;\n                    \n                    if (insertAfter) {\n                        item.parentNode.insertBefore(draggingItem, item.nextSibling);\n                    } else {\n                        item.parentNode.insertBefore(draggingItem, item);\n                    }\n                    \n                    this.updateOrder(rankingContainer, hiddenInput);\n                }\n            });\n            \n            item.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter' || e.key === ' ') {\n                    e.preventDefault();\n                    this.moveItemWithKeyboard(item, e.key === 'Enter' ? 'down' : 'up', rankingContainer, hiddenInput);\n                }\n            });\n            \n            rankingContainer.appendChild(item);\n        });\n        \n        const reorderButton = document.createElement('button');\n        reorderButton.type = 'button';\n        reorderButton.className = 'reorder-button';\n        reorderButton.textContent = 'Reorder items with keyboard';\n        reorderButton.setAttribute('aria-label', 'Use Enter to move item down, Space to move item up');\n        \n        body.appendChild(rankingContainer);\n        body.appendChild(reorderButton);\n        body.appendChild(hiddenInput);\n    }\n    \n    moveItemWithKeyboard(item, direction, container, hiddenInput) {\n        if (direction === 'down' && item.nextElementSibling) {\n            container.insertBefore(item, item.nextElementSibling.nextElementSibling);\n        } else if (direction === 'up' && item.previousElementSibling) {\n            container.insertBefore(item, item.previousElementSibling);\n        }\n        this.updateOrder(container, hiddenInput);\n        item.focus();\n    }\n    \n    updateOrder(container, hiddenInput) {\n        const items = container.querySelectorAll('.ranking-item');\n        this.currentOrder = Array.from(items).map(item => parseInt(item.dataset.originalIndex));\n        hiddenInput.value = this.currentOrder.join(',');\n        \n        items.forEach((item, index) => {\n            item.setAttribute('aria-label', `${item.textContent}, position ${index + 1} of ${items.length}. Draggable.`);\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/RatingQuestion.js\nimport { Question } from './Question.js';\n\nexport class RatingQuestion extends Question {\n    constructor(title, name, starCount = 5) {\n        super(title, name);\n        this.starCount = starCount;\n        this.rating = 0;\n        this.createRating();\n    }\n    \n    createRating() {\n        const body = this.root.querySelector('.q-body');\n        \n        const ratingContainer = document.createElement('div');\n        ratingContainer.className = 'rating-container';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '0';\n        \n        for (let i = 1; i <= this.starCount; i++) {\n            const star = document.createElement('button');\n            star.type = 'button';\n            star.className = 'star';\n            star.setAttribute('aria-label', `Rate ${i} out of ${this.starCount} stars`);\n            star.innerHTML = '★';\n            star.dataset.rating = i;\n            \n            star.addEventListener('click', () => {\n                this.setRating(i);\n                hiddenInput.value = (i / this.starCount).toString();\n            });\n            \n            star.addEventListener('mouseover', () => {\n                this.highlightStars(i);\n            });\n            \n            ratingContainer.appendChild(star);\n        }\n        \n        ratingContainer.addEventListener('mouseleave', () => {\n            this.highlightStars(this.rating);\n        });\n        \n        body.appendChild(ratingContainer);\n        body.appendChild(hiddenInput);\n    }\n    \n    setRating(rating) {\n        this.rating = rating;\n        this.highlightStars(rating);\n    }\n    \n    highlightStars(count) {\n        const stars = this.root.querySelectorAll('.star');\n        stars.forEach((star, index) => {\n            if (index < count) {\n                star.classList.add('active');\n            } else {\n                star.classList.remove('active');\n            }\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SingleSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n    \n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const wrapper = document.createElement('div');\n            wrapper.className = 'option-wrapper';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.id = `${this.name}-${index}`;\n            radio.value = index;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            label.textContent = option;\n            \n            wrapper.appendChild(radio);\n            wrapper.appendChild(label);\n            body.appendChild(wrapper);\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.css\n* {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\nbody {\n    font-family: system-ui, -apple-system, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    padding: 2rem;\n}\n\n.container {\n    max-width: 600px;\n    margin: 0 auto;\n    background: white;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    padding: 2rem;\n}\n\nform {\n    display: flex;\n    flex-direction: column;\n    gap: 1rem;\n    min-height: 200px;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    padding: 1rem;\n    margin-bottom: 1rem;\n}\n\n.q-title {\n    font-weight: bold;\n    margin-bottom: 0.5rem;\n    color: #555;\n}\n\n.q-body {\n    display: flex;\n    flex-direction: column;\n    gap: 0.5rem;\n}\n\n.option-wrapper {\n    display: flex;\n    align-items: center;\n    gap: 0.5rem;\n}\n\n.option-wrapper input[type=\"radio\"] {\n    min-width: 16px;\n    min-height: 16px;\n}\n\n.option-wrapper input[type=\"checkbox\"] {\n    min-width: 16px;\n    min-height: 16px;\n}\n\n.option-wrapper label {\n    cursor: pointer;\n    flex: 1;\n}\n\n.rating-container {\n    display: flex;\n    gap: 0.25rem;\n}\n\n.star {\n    background: none;\n    border: none;\n    font-size: 24px;\n    color: #ddd;\n    cursor: pointer;\n    padding: 4px;\n    min-width: 32px;\n    min-height: 32px;\n    transition: color 0.2s ease;\n}\n\n.star:hover {\n    color: #ffc107;\n}\n\n.star.active {\n    color: #ffc107;\n}\n\n.star:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.ranking-container {\n    display: flex;\n    flex-direction: column;\n    gap: 0.5rem;\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    padding: 0.5rem;\n    min-height: 100px;\n}\n\n.ranking-item {\n    background: #f8f9fa;\n    border: 1px solid #dee2e6;\n    border-radius: 4px;\n    padding: 0.75rem;\n    cursor: move;\n    user-select: none;\n    transition: background-color 0.2s ease;\n    min-width: 24px;\n    min-height: 24px;\n    display: flex;\n    align-items: center;\n}\n\n.ranking-item:hover {\n    background: #e9ecef;\n}\n\n.ranking-item:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.ranking-item.dragging {\n    opacity: 0.5;\n    background: #007bff;\n    color: white;\n}\n\n.reorder-button {\n    background: #6c757d;\n    color: white;\n    border: none;\n    padding: 8px 16px;\n    font-size: 14px;\n    border-radius: 4px;\n    cursor: pointer;\n    align-self: flex-start;\n    min-width: 24px;\n    min-height: 24px;\n}\n\n.reorder-button:hover {\n    background: #5a6268;\n}\n\n.reorder-button:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.nps-container {\n    display: flex;\n    flex-direction: column;\n    gap: 1rem;\n}\n\n.nps-labels {\n    display: flex;\n    justify-content: space-between;\n    font-size: 0.9rem;\n    color: #666;\n}\n\n.nps-scores {\n    display: flex;\n    gap: 0.25rem;\n    justify-content: center;\n}\n\n.score {\n    background: #f8f9fa;\n    border: 1px solid #dee2e6;\n    color: #333;\n    padding: 8px 12px;\n    font-size: 14px;\n    border-radius: 4px;\n    cursor: pointer;\n    transition: all 0.2s ease;\n    min-width: 44px;\n    min-height: 44px;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n}\n\n.score:hover {\n    background: #e9ecef;\n    border-color: #adb5bd;\n}\n\n.score:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.score.selected {\n    background: #007bff;\n    border-color: #007bff;\n    color: white;\n}\n\ninput[type=\"text\"],\ntextarea {\n    width: 100%;\n    padding: 0.5rem;\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    font-family: inherit;\n    font-size: 1rem;\n}\n\ntextarea {\n    resize: vertical;\n    min-height: 80px;\n}\n\ninput[type=\"text\"]:focus,\ntextarea:focus {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n    border-color: #005fcc;\n}\n\nbutton {\n    background-color: #007bff;\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    border-radius: 4px;\n    cursor: pointer;\n    transition: background-color 0.2s ease;\n    min-width: 44px;\n    min-height: 44px;\n    align-self: center;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}\n\nbutton:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\nbutton:active {\n    background-color: #004085;\n}\n\nbutton:disabled {\n    background-color: #6c757d;\n    cursor: not-allowed;\n}\n\n.likert-table {\n    width: 100%;\n    border-collapse: collapse;\n    margin: 0.5rem 0;\n}\n\n.likert-table th,\n.likert-table td {\n    border: 1px solid #ddd;\n    padding: 0.5rem;\n    text-align: center;\n    vertical-align: middle;\n}\n\n.likert-table th {\n    background-color: #f8f9fa;\n    font-weight: bold;\n}\n\n.likert-table th[scope=\"row\"] {\n    text-align: left;\n    background-color: #fff;\n    font-weight: normal;\n}\n\n.likert-table label {\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    width: 100%;\n    height: 44px;\n    cursor: pointer;\n}\n\n.likert-table input[type=\"radio\"] {\n    margin: 0;\n    min-width: 16px;\n    min-height: 16px;\n}\n\n.likert-table input[type=\"radio\"]:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <div class=\"container\">\n        <form action=\"submit\" method=\"post\" id=\"main-form\">\n            <button type=\"submit\" id=\"submit-btn\">Submit</button>\n        </form>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { Question } from './common/Question.js';\nimport { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';\nimport { OpenQuestion } from './common/OpenQuestion.js';\nimport { RatingQuestion } from './common/RatingQuestion.js';\nimport { RankingQuestion } from './common/RankingQuestion.js';\nimport { NpsQuestion } from './common/NpsQuestion.js';\nimport { LikertQuestion } from './common/LikertQuestion.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n    const form = document.getElementById('main-form');\n    const submitBtn = document.getElementById('submit-btn');\n    \n    const sampleQuestion = new Question('sample empty question', 'sample-empty-question');\n    form.prepend(sampleQuestion.root);\n    \n    const singleQuestion = new SingleSelectionQuestion('What is your favorite color?', 'single1', ['Red', 'Blue', 'Green']);\n    form.prepend(singleQuestion.root);\n    \n    const multiQuestion = new MultiSelectionQuestion('Which sports do you enjoy?', 'multi1', ['Soccer', 'Basketball', 'Tennis']);\n    form.prepend(multiQuestion.root);\n    \n    const openQuestion1 = new OpenQuestion('What is your name?', 'open1', false);\n    form.prepend(openQuestion1.root);\n    \n    const openQuestion2 = new OpenQuestion('Tell us about yourself', 'open2', true);\n    form.prepend(openQuestion2.root);\n    \n    const ratingQuestion1 = new RatingQuestion('How would you rate our service?', 'rating1');\n    form.prepend(ratingQuestion1.root);\n    \n    const ratingQuestion2 = new RatingQuestion('Rate your overall experience', 'rating2', 10);\n    form.prepend(ratingQuestion2.root);\n    \n    const rankingQuestion = new RankingQuestion('Rank your preferred programming languages', 'ranking1', ['JavaScript', 'Python', 'Java']);\n    form.prepend(rankingQuestion.root);\n    \n    const npsQuestion = new NpsQuestion('How likely are you to recommend our product to a friend or colleague?', 'nps1');\n    form.prepend(npsQuestion.root);\n    \n    const likertQuestion = new LikertQuestion('Please rate your agreement with the following statements', 'likert1', ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'], ['I enjoy learning new technologies', 'Remote work improves my productivity', 'Team collaboration is essential for success']);\n    form.prepend(likertQuestion.root);\n    \n    form.addEventListener('submit', (e) => {\n        e.preventDefault();\n        console.log('Form submitted');\n        \n        submitBtn.textContent = 'Submitting...';\n        submitBtn.disabled = true;\n        \n        setTimeout(() => {\n            submitBtn.textContent = 'Submit';\n            submitBtn.disabled = false;\n        }, 2000);\n    });\n});\n```"
        },
        {
          "type": "text",
          "text": "Add questions contents(class 'contents') panel fixed at the right side of the page. Contents can not cover any question content. Each contents item (class 'contents-item') has the text from the associated question's title. Click each contents item to scroll page to the associated question. Update contents after each new question inserted to the form. Save codes to 'common/Contents.js'. \n Do not compress the original code in file and return full file."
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
```common/Contents.js
export class Contents {
    constructor(formElement) {
        this.form = formElement;
        this.contentsPanel = null;
        this.questions = new Map();
        this.createContentsPanel();
        this.setupResizeObserver();
    }
    
    createContentsPanel() {
        this.contentsPanel = document.createElement('div');
        this.contentsPanel.className = 'contents';
        this.contentsPanel.setAttribute('role', 'navigation');
        this.contentsPanel.setAttribute('aria-label', 'Question navigation');
        
        const title = document.createElement('h2');
        title.textContent = 'Contents';
        title.className = 'contents-title';
        
        const list = document.createElement('ul');
        list.className = 'contents-list';
        
        this.contentsPanel.appendChild(title);
        this.contentsPanel.appendChild(list);
        
        document.body.appendChild(this.contentsPanel);
    }
    
    setupResizeObserver() {
        const observer = new ResizeObserver(() => {
            this.updatePosition();
        });
        observer.observe(document.body);
    }
    
    updatePosition() {
        const container = document.querySelector('.container');
        if (container && this.contentsPanel) {
            const containerRect = container.getBoundingClientRect();
            const rightEdge = containerRect.right + 20;
            const availableWidth = window.innerWidth - rightEdge;
            
            if (availableWidth >= 200) {
                this.contentsPanel.style.left = `${rightEdge}px`;
                this.contentsPanel.style.display = 'block';
            } else {
                this.contentsPanel.style.display = 'none';
            }
        }
    }
    
    addQuestion(questionElement, title) {
        const questionId = questionElement.id;
        if (this.questions.has(questionId)) {
            return;
        }
        
        this.questions.set(questionId, { element: questionElement, title: title });
        this.updateContentsList();
    }
    
    updateContentsList() {
        const list = this.contentsPanel.querySelector('.contents-list');
        list.innerHTML = '';
        
        const formQuestions = Array.from(this.form.querySelectorAll('.q'));
        
        formQuestions.forEach((questionElement) => {
            const questionId = questionElement.id;
            const questionData = this.questions.get(questionId);
            
            if (questionData) {
                const listItem = document.createElement('li');
                
                const link = document.createElement('button');
                link.type = 'button';
                link.className = 'contents-item';
                link.textContent = questionData.title;
                link.setAttribute('aria-label', `Navigate to question: ${questionData.title}`);
                
                link.addEventListener('click', () => {
                    this.scrollToQuestion(questionElement);
                });
                
                listItem.appendChild(link);
                list.appendChild(listItem);
            }
        });
    }
    
    scrollToQuestion(questionElement) {
        questionElement.scrollIntoView({
            behavior: 'smooth',
            block: 'start'
        });
        
        setTimeout(() => {
            const firstInput = questionElement.querySelector('input, textarea, button[type="button"]:not(.contents-item)');
            if (firstInput && firstInput.focus) {
                firstInput.focus();
            }
        }, 500);
    }
    
    removeQuestion(questionId) {
        if (this.questions.has(questionId)) {
            this.questions.delete(questionId);
            this.updateContentsList();
        }
    }
    
    destroy() {
        if (this.contentsPanel) {
            this.contentsPanel.remove();
        }
        this.questions.clear();
    }
}
```

```common/Question.js
export class Question {
    constructor(title, name) {
        this.title = title;
        this.name = name;
        this.root = this.createRoot();
    }
    
    createRoot() {
        const fieldset = document.createElement('fieldset');
        fieldset.className = 'q';
        fieldset.id = this.name;
        
        const legend = document.createElement('legend');
        legend.className = 'q-title';
        legend.textContent = this.title;
        
        const body = document.createElement('div');
        body.className = 'q-body';
        
        fieldset.appendChild(legend);
        fieldset.appendChild(body);
        
        return fieldset;
    }
}
```

```index.css
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: system-ui, -apple-system, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f5f5;
    padding: 2rem;
}

.container {
    max-width: 600px;
    margin: 0 auto;
    background: white;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    padding: 2rem;
}

form {
    display: flex;
    flex-direction: column;
    gap: 1rem;
    min-height: 200px;
}

.q {
    border: 1px solid #ddd;
    border-radius: 4px;
    padding: 1rem;
    margin-bottom: 1rem;
    scroll-margin-top: 80px;
}

.q-title {
    font-weight: bold;
    margin-bottom: 0.5rem;
    color: #555;
}

.q-body {
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
}

.option-wrapper {
    display: flex;
    align-items: center;
    gap: 0.5rem;
}

.option-wrapper input[type="radio"] {
    min-width: 16px;
    min-height: 16px;
}

.option-wrapper input[type="checkbox"] {
    min-width: 16px;
    min-height: 16px;
}

.option-wrapper label {
    cursor: pointer;
    flex: 1;
}

.rating-container {
    display: flex;
    gap: 0.25rem;
}

.star {
    background: none;
    border: none;
    font-size: 24px;
    color: #ddd;
    cursor: pointer;
    padding: 4px;
    min-width: 32px;
    min-height: 32px;
    transition: color 0.2s ease;
}

.star:hover {
    color: #ffc107;
}

.star.active {
    color: #ffc107;
}

.star:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.ranking-container {
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
    border: 1px solid #ddd;
    border-radius: 4px;
    padding: 0.5rem;
    min-height: 100px;
}

.ranking-item {
    background: #f8f9fa;
    border: 1px solid #dee2e6;
    border-radius: 4px;
    padding: 0.75rem;
    cursor: move;
    user-select: none;
    transition: background-color 0.2s ease;
    min-width: 24px;
    min-height: 24px;
    display: flex;
    align-items: center;
}

.ranking-item:hover {
    background: #e9ecef;
}

.ranking-item:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.ranking-item.dragging {
    opacity: 0.5;
    background: #007bff;
    color: white;
}

.reorder-button {
    background: #6c757d;
    color: white;
    border: none;
    padding: 8px 16px;
    font-size: 14px;
    border-radius: 4px;
    cursor: pointer;
    align-self: flex-start;
    min-width: 24px;
    min-height: 24px;
}

.reorder-button:hover {
    background: #5a6268;
}

.reorder-button:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.nps-container {
    display: flex;
    flex-direction: column;
    gap: 1rem;
}

.nps-labels {
    display: flex;
    justify-content: space-between;
    font-size: 0.9rem;
    color: #666;
}

.nps-scores {
    display: flex;
    gap: 0.25rem;
    justify-content: center;
}

.score {
    background: #f8f9fa;
    border: 1px solid #dee2e6;
    color: #333;
    padding: 8px 12px;
    font-size: 14px;
    border-radius: 4px;
    cursor: pointer;
    transition: all 0.2s ease;
    min-width: 44px;
    min-height: 44px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.score:hover {
    background: #e9ecef;
    border-color: #adb5bd;
}

.score:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.score.selected {
    background: #007bff;
    border-color: #007bff;
    color: white;
}

input[type="text"],
textarea {
    width: 100%;
    padding: 0.5rem;
    border: 1px solid #ddd;
    border-radius: 4px;
    font-family: inherit;
    font-size: 1rem;
}

textarea {
    resize: vertical;
    min-height: 80px;
}

input[type="text"]:focus,
textarea:focus {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
    border-color: #005fcc;
}

button {
    background-color: #007bff;
    color: white;
    border: none;
    padding: 12px 24px;
    font-size: 16px;
    border-radius: 4px;
    cursor: pointer;
    transition: background-color 0.2s ease;
    min-width: 44px;
    min-height: 44px;
    align-self: center;
}

button:hover {
    background-color: #0056b3;
}

button:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

button:active {
    background-color: #004085;
}

button:disabled {
    background-color: #6c757d;
    cursor: not-allowed;
}

.likert-table {
    width: 100%;
    border-collapse: collapse;
    margin: 0.5rem 0;
}

.likert-table th,
.likert-table td {
    border: 1px solid #ddd;
    padding: 0.5rem;
    text-align: center;
    vertical-align: middle;
}

.likert-table th {
    background-color: #f8f9fa;
    font-weight: bold;
}

.likert-table th[scope="row"] {
    text-align: left;
    background-color: #fff;
    font-weight: normal;
}

.likert-table label {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 100%;
    height: 44px;
    cursor: pointer;
}

.likert-table input[type="radio"] {
    margin: 0;
    min-width: 16px;
    min-height: 16px;
}

.likert-table input[type="radio"]:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.contents {
    position: fixed;
    top: 2rem;
    width: 200px;
    max-height: calc(100vh - 4rem);
    background: white;
    border: 1px solid #ddd;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    padding: 1rem;
    overflow-y: auto;
    z-index: 1000;
}

.contents-title {
    font-size: 1rem;
    font-weight: bold;
    margin-bottom: 0.75rem;
    color: #333;
    border-bottom: 1px solid #eee;
    padding-bottom: 0.5rem;
}

.contents-list {
    list-style: none;
    padding: 0;
    margin: 0;
}

.contents-list li {
    margin-bottom: 0.25rem;
}

.contents-item {
    display: block;
    width: 100%;
    text-align: left;
    background: none;
    border: none;
    padding: 0.5rem;
    font-size: 0.875rem;
    color: #666;
    cursor: pointer;
    border-radius: 4px;
    transition: background-color 0.2s ease;
    text-decoration: none;
    min-height: 32px;
    min-width: 24px;
}

.contents-item:hover {
    background-color: #f8f9fa;
    color: #333;
}

.contents-item:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
    background-color: #e7f3ff;
    color: #005fcc;
}

@media (max-width: 1000px) {
    .contents {
        display: none !important;
    }
}
```

```index.js
import { Question } from './common/Question.js';
import { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';
import { OpenQuestion } from './common/OpenQuestion.js';
import { RatingQuestion } from './common/RatingQuestion.js';
import { RankingQuestion } from './common/RankingQuestion.js';
import { NpsQuestion } from './common/NpsQuestion.js';
import { LikertQuestion } from './common/LikertQuestion.js';
import { Contents } from './common/Contents.js';

document.addEventListener('DOMContentLoaded', () => {
    const form = document.getElementById('main-form');
    const submitBtn = document.getElementById('submit-btn');
    
    const contents = new Contents(form);
    
    const sampleQuestion = new Question('sample empty question', 'sample-empty-question');
    form.prepend(sampleQuestion.root);
    contents.addQuestion(sampleQuestion.root, sampleQuestion.title);
    
    const singleQuestion = new SingleSelectionQuestion('What is your favorite color?', 'single1', ['Red', 'Blue', 'Green']);
    form.prepend(singleQuestion.root);
    contents.addQuestion(singleQuestion.root, singleQuestion.title);
    
    const multiQuestion = new MultiSelectionQuestion('Which sports do you enjoy?', 'multi1', ['Soccer', 'Basketball', 'Tennis']);
    form.prepend(multiQuestion.root);
    contents.addQuestion(multiQuestion.root, multiQuestion.title);
    
    const openQuestion1 = new OpenQuestion('What is your name?', 'open1', false);
    form.prepend(openQuestion1.root);
    contents.addQuestion(openQuestion1.root, openQuestion1.title);
    
    const openQuestion2 = new OpenQuestion('Tell us about yourself', 'open2', true);
    form.prepend(openQuestion2.root);
    contents.addQuestion(openQuestion2.root, openQuestion2.title);
    
    const ratingQuestion1 = new RatingQuestion('How would you rate our service?', 'rating1');
    form.prepend(ratingQuestion1.root);
    contents.addQuestion(ratingQuestion1.root, ratingQuestion1.title);
    
    const ratingQuestion2 = new RatingQuestion('Rate your overall experience', 'rating2', 10);
    form.prepend(ratingQuestion2.root);
    contents.addQuestion(ratingQuestion2.root, ratingQuestion2.title);
    
    const rankingQuestion = new RankingQuestion('Rank your preferred programming languages', 'ranking1', ['JavaScript', 'Python', 'Java']);
    form.prepend(rankingQuestion.root);
    contents.addQuestion(rankingQuestion.root, rankingQuestion.title);
    
    const npsQuestion = new NpsQuestion('How likely are you to recommend our product to a friend or colleague?', 'nps1');
    form.prepend(npsQuestion.root);
    contents.addQuestion(npsQuestion.root, npsQuestion.title);
    
    const likertQuestion = new LikertQuestion('Please rate your agreement with the following statements', 'likert1', ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'], ['I enjoy learning new technologies', 'Remote work improves my productivity', 'Team collaboration is essential for success']);
    form.prepend(likertQuestion.root);
    contents.addQuestion(likertQuestion.root, likertQuestion.title);
    
    form.addEventListener('submit', (e) => {
        e.preventDefault();
        console.log('Form submitted');
        
        submitBtn.textContent = 'Submitting...';
        submitBtn.disabled = true;
        
        setTimeout(() => {
            submitBtn.textContent = 'Submit';
            submitBtn.disabled = false;
        }, 2000);
    });
});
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
          "text": "```common/Contents.js\nexport class Contents {\n    constructor(formElement) {\n        this.form = formElement;\n        this.contentsPanel = null;\n        this.questions = new Map();\n        this.createContentsPanel();\n        this.setupResizeObserver();\n    }\n    \n    createContentsPanel() {\n        this.contentsPanel = document.createElement('div');\n        this.contentsPanel.className = 'contents';\n        this.contentsPanel.setAttribute('role', 'navigation');\n        this.contentsPanel.setAttribute('aria-label', 'Question navigation');\n        \n        const title = document.createElement('h2');\n        title.textContent = 'Contents';\n        title.className = 'contents-title';\n        \n        const list = document.createElement('ul');\n        list.className = 'contents-list';\n        \n        this.contentsPanel.appendChild(title);\n        this.contentsPanel.appendChild(list);\n        \n        document.body.appendChild(this.contentsPanel);\n    }\n    \n    setupResizeObserver() {\n        const observer = new ResizeObserver(() => {\n            this.updatePosition();\n        });\n        observer.observe(document.body);\n    }\n    \n    updatePosition() {\n        const container = document.querySelector('.container');\n        if (container && this.contentsPanel) {\n            const containerRect = container.getBoundingClientRect();\n            const rightEdge = containerRect.right + 20;\n            const availableWidth = window.innerWidth - rightEdge;\n            \n            if (availableWidth >= 200) {\n                this.contentsPanel.style.left = `${rightEdge}px`;\n                this.contentsPanel.style.display = 'block';\n            } else {\n                this.contentsPanel.style.display = 'none';\n            }\n        }\n    }\n    \n    addQuestion(questionElement, title) {\n        const questionId = questionElement.id;\n        if (this.questions.has(questionId)) {\n            return;\n        }\n        \n        this.questions.set(questionId, { element: questionElement, title: title });\n        this.updateContentsList();\n    }\n    \n    updateContentsList() {\n        const list = this.contentsPanel.querySelector('.contents-list');\n        list.innerHTML = '';\n        \n        const formQuestions = Array.from(this.form.querySelectorAll('.q'));\n        \n        formQuestions.forEach((questionElement) => {\n            const questionId = questionElement.id;\n            const questionData = this.questions.get(questionId);\n            \n            if (questionData) {\n                const listItem = document.createElement('li');\n                \n                const link = document.createElement('button');\n                link.type = 'button';\n                link.className = 'contents-item';\n                link.textContent = questionData.title;\n                link.setAttribute('aria-label', `Navigate to question: ${questionData.title}`);\n                \n                link.addEventListener('click', () => {\n                    this.scrollToQuestion(questionElement);\n                });\n                \n                listItem.appendChild(link);\n                list.appendChild(listItem);\n            }\n        });\n    }\n    \n    scrollToQuestion(questionElement) {\n        questionElement.scrollIntoView({\n            behavior: 'smooth',\n            block: 'start'\n        });\n        \n        setTimeout(() => {\n            const firstInput = questionElement.querySelector('input, textarea, button[type=\"button\"]:not(.contents-item)');\n            if (firstInput && firstInput.focus) {\n                firstInput.focus();\n            }\n        }, 500);\n    }\n    \n    removeQuestion(questionId) {\n        if (this.questions.has(questionId)) {\n            this.questions.delete(questionId);\n            this.updateContentsList();\n        }\n    }\n    \n    destroy() {\n        if (this.contentsPanel) {\n            this.contentsPanel.remove();\n        }\n        this.questions.clear();\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/LikertQuestion.js\nimport { Question } from './Question.js';\n\nexport class LikertQuestion extends Question {\n    constructor(title, name, options, statements) {\n        super(title, name);\n        this.options = options;\n        this.statements = statements;\n        this.createLikertScale();\n    }\n    \n    createLikertScale() {\n        const body = this.root.querySelector('.q-body');\n        \n        const table = document.createElement('table');\n        table.className = 'likert-table';\n        \n        const thead = document.createElement('thead');\n        const headerRow = document.createElement('tr');\n        \n        const emptyHeader = document.createElement('th');\n        emptyHeader.scope = 'col';\n        headerRow.appendChild(emptyHeader);\n        \n        this.options.forEach(option => {\n            const th = document.createElement('th');\n            th.scope = 'col';\n            th.textContent = option;\n            headerRow.appendChild(th);\n        });\n        \n        thead.appendChild(headerRow);\n        table.appendChild(thead);\n        \n        const tbody = document.createElement('tbody');\n        \n        this.statements.forEach((statement, statementIndex) => {\n            const row = document.createElement('tr');\n            \n            const statementCell = document.createElement('th');\n            statementCell.scope = 'row';\n            statementCell.textContent = statement;\n            row.appendChild(statementCell);\n            \n            this.options.forEach((option, optionIndex) => {\n                const cell = document.createElement('td');\n                \n                const radio = document.createElement('input');\n                radio.type = 'radio';\n                radio.name = `${this.name}_${statementIndex}`;\n                radio.id = `${this.name}_${statementIndex}_${optionIndex}`;\n                radio.value = optionIndex;\n                \n                const label = document.createElement('label');\n                label.htmlFor = `${this.name}_${statementIndex}_${optionIndex}`;\n                label.setAttribute('aria-label', `${statement} - ${option}`);\n                label.appendChild(radio);\n                \n                cell.appendChild(label);\n                row.appendChild(cell);\n            });\n            \n            tbody.appendChild(row);\n        });\n        \n        table.appendChild(tbody);\n        body.appendChild(table);\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/MultiSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n    \n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const wrapper = document.createElement('div');\n            wrapper.className = 'option-wrapper';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.id = `${this.name}-${index}`;\n            checkbox.value = index;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            label.textContent = option;\n            \n            wrapper.appendChild(checkbox);\n            wrapper.appendChild(label);\n            body.appendChild(wrapper);\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/NpsQuestion.js\nimport { Question } from './Question.js';\n\nexport class NpsQuestion extends Question {\n    constructor(title, name) {\n        super(title, name);\n        this.score = null;\n        this.createNpsScale();\n    }\n    \n    createNpsScale() {\n        const body = this.root.querySelector('.q-body');\n        \n        const npsContainer = document.createElement('div');\n        npsContainer.className = 'nps-container';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '';\n        \n        const labelsContainer = document.createElement('div');\n        labelsContainer.className = 'nps-labels';\n        \n        const notLikelyLabel = document.createElement('span');\n        notLikelyLabel.className = 'nps-label';\n        notLikelyLabel.textContent = 'Not at all likely';\n        \n        const extremelyLikelyLabel = document.createElement('span');\n        extremelyLikelyLabel.className = 'nps-label';\n        extremelyLikelyLabel.textContent = 'Extremely likely';\n        \n        labelsContainer.appendChild(notLikelyLabel);\n        labelsContainer.appendChild(extremelyLikelyLabel);\n        \n        const scoresContainer = document.createElement('div');\n        scoresContainer.className = 'nps-scores';\n        \n        for (let i = 0; i <= 10; i++) {\n            const scoreButton = document.createElement('button');\n            scoreButton.type = 'button';\n            scoreButton.className = 'score';\n            scoreButton.textContent = i;\n            scoreButton.setAttribute('aria-label', `Score ${i} out of 10`);\n            scoreButton.dataset.score = i;\n            \n            scoreButton.addEventListener('click', () => {\n                this.setScore(i);\n                hiddenInput.value = i.toString();\n            });\n            \n            scoresContainer.appendChild(scoreButton);\n        }\n        \n        body.appendChild(labelsContainer);\n        body.appendChild(scoresContainer);\n        body.appendChild(hiddenInput);\n    }\n    \n    setScore(score) {\n        this.score = score;\n        this.highlightScore(score);\n    }\n    \n    highlightScore(score) {\n        const scoreButtons = this.root.querySelectorAll('.score');\n        scoreButtons.forEach((button) => {\n            if (parseInt(button.dataset.score) === score) {\n                button.classList.add('selected');\n            } else {\n                button.classList.remove('selected');\n            }\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/OpenQuestion.js\nimport { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n    constructor(title, name, isMultilines) {\n        super(title, name);\n        this.isMultilines = isMultilines;\n        this.createInput();\n    }\n    \n    createInput() {\n        const body = this.root.querySelector('.q-body');\n        \n        if (this.isMultilines) {\n            const textarea = document.createElement('textarea');\n            textarea.name = this.name;\n            textarea.id = this.name;\n            textarea.rows = 4;\n            body.appendChild(textarea);\n        } else {\n            const input = document.createElement('input');\n            input.type = 'text';\n            input.name = this.name;\n            input.id = this.name;\n            body.appendChild(input);\n        }\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Question.js\nexport class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = this.createRoot();\n    }\n    \n    createRoot() {\n        const fieldset = document.createElement('fieldset');\n        fieldset.className = 'q';\n        fieldset.id = this.name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = this.title;\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n        \n        return fieldset;\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/RankingQuestion.js\nimport { Question } from './Question.js';\n\nexport class RankingQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.currentOrder = options.map((_, index) => index);\n        this.createRanking();\n    }\n    \n    createRanking() {\n        const body = this.root.querySelector('.q-body');\n        \n        const rankingContainer = document.createElement('div');\n        rankingContainer.className = 'ranking-container';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = this.currentOrder.join(',');\n        \n        this.options.forEach((option, index) => {\n            const item = document.createElement('div');\n            item.className = 'ranking-item';\n            item.draggable = true;\n            item.textContent = option;\n            item.dataset.originalIndex = index;\n            item.tabIndex = 0;\n            item.setAttribute('role', 'button');\n            item.setAttribute('aria-label', `${option}, position ${index + 1} of ${this.options.length}. Draggable.`);\n            \n            item.addEventListener('dragstart', (e) => {\n                e.dataTransfer.setData('text/plain', index);\n                item.classList.add('dragging');\n            });\n            \n            item.addEventListener('dragend', () => {\n                item.classList.remove('dragging');\n            });\n            \n            item.addEventListener('dragover', (e) => {\n                e.preventDefault();\n                const draggingItem = rankingContainer.querySelector('.dragging');\n                if (draggingItem && draggingItem !== item) {\n                    const rect = item.getBoundingClientRect();\n                    const midpoint = rect.top + rect.height / 2;\n                    const insertAfter = e.clientY > midpoint;\n                    \n                    if (insertAfter) {\n                        item.parentNode.insertBefore(draggingItem, item.nextSibling);\n                    } else {\n                        item.parentNode.insertBefore(draggingItem, item);\n                    }\n                    \n                    this.updateOrder(rankingContainer, hiddenInput);\n                }\n            });\n            \n            item.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter' || e.key === ' ') {\n                    e.preventDefault();\n                    this.moveItemWithKeyboard(item, e.key === 'Enter' ? 'down' : 'up', rankingContainer, hiddenInput);\n                }\n            });\n            \n            rankingContainer.appendChild(item);\n        });\n        \n        const reorderButton = document.createElement('button');\n        reorderButton.type = 'button';\n        reorderButton.className = 'reorder-button';\n        reorderButton.textContent = 'Reorder items with keyboard';\n        reorderButton.setAttribute('aria-label', 'Use Enter to move item down, Space to move item up');\n        \n        body.appendChild(rankingContainer);\n        body.appendChild(reorderButton);\n        body.appendChild(hiddenInput);\n    }\n    \n    moveItemWithKeyboard(item, direction, container, hiddenInput) {\n        if (direction === 'down' && item.nextElementSibling) {\n            container.insertBefore(item, item.nextElementSibling.nextElementSibling);\n        } else if (direction === 'up' && item.previousElementSibling) {\n            container.insertBefore(item, item.previousElementSibling);\n        }\n        this.updateOrder(container, hiddenInput);\n        item.focus();\n    }\n    \n    updateOrder(container, hiddenInput) {\n        const items = container.querySelectorAll('.ranking-item');\n        this.currentOrder = Array.from(items).map(item => parseInt(item.dataset.originalIndex));\n        hiddenInput.value = this.currentOrder.join(',');\n        \n        items.forEach((item, index) => {\n            item.setAttribute('aria-label', `${item.textContent}, position ${index + 1} of ${items.length}. Draggable.`);\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/RatingQuestion.js\nimport { Question } from './Question.js';\n\nexport class RatingQuestion extends Question {\n    constructor(title, name, starCount = 5) {\n        super(title, name);\n        this.starCount = starCount;\n        this.rating = 0;\n        this.createRating();\n    }\n    \n    createRating() {\n        const body = this.root.querySelector('.q-body');\n        \n        const ratingContainer = document.createElement('div');\n        ratingContainer.className = 'rating-container';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '0';\n        \n        for (let i = 1; i <= this.starCount; i++) {\n            const star = document.createElement('button');\n            star.type = 'button';\n            star.className = 'star';\n            star.setAttribute('aria-label', `Rate ${i} out of ${this.starCount} stars`);\n            star.innerHTML = '★';\n            star.dataset.rating = i;\n            \n            star.addEventListener('click', () => {\n                this.setRating(i);\n                hiddenInput.value = (i / this.starCount).toString();\n            });\n            \n            star.addEventListener('mouseover', () => {\n                this.highlightStars(i);\n            });\n            \n            ratingContainer.appendChild(star);\n        }\n        \n        ratingContainer.addEventListener('mouseleave', () => {\n            this.highlightStars(this.rating);\n        });\n        \n        body.appendChild(ratingContainer);\n        body.appendChild(hiddenInput);\n    }\n    \n    setRating(rating) {\n        this.rating = rating;\n        this.highlightStars(rating);\n    }\n    \n    highlightStars(count) {\n        const stars = this.root.querySelectorAll('.star');\n        stars.forEach((star, index) => {\n            if (index < count) {\n                star.classList.add('active');\n            } else {\n                star.classList.remove('active');\n            }\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SingleSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n    \n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const wrapper = document.createElement('div');\n            wrapper.className = 'option-wrapper';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.id = `${this.name}-${index}`;\n            radio.value = index;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            label.textContent = option;\n            \n            wrapper.appendChild(radio);\n            wrapper.appendChild(label);\n            body.appendChild(wrapper);\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.css\n* {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\nbody {\n    font-family: system-ui, -apple-system, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    padding: 2rem;\n}\n\n.container {\n    max-width: 600px;\n    margin: 0 auto;\n    background: white;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    padding: 2rem;\n}\n\nform {\n    display: flex;\n    flex-direction: column;\n    gap: 1rem;\n    min-height: 200px;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    padding: 1rem;\n    margin-bottom: 1rem;\n    scroll-margin-top: 80px;\n}\n\n.q-title {\n    font-weight: bold;\n    margin-bottom: 0.5rem;\n    color: #555;\n}\n\n.q-body {\n    display: flex;\n    flex-direction: column;\n    gap: 0.5rem;\n}\n\n.option-wrapper {\n    display: flex;\n    align-items: center;\n    gap: 0.5rem;\n}\n\n.option-wrapper input[type=\"radio\"] {\n    min-width: 16px;\n    min-height: 16px;\n}\n\n.option-wrapper input[type=\"checkbox\"] {\n    min-width: 16px;\n    min-height: 16px;\n}\n\n.option-wrapper label {\n    cursor: pointer;\n    flex: 1;\n}\n\n.rating-container {\n    display: flex;\n    gap: 0.25rem;\n}\n\n.star {\n    background: none;\n    border: none;\n    font-size: 24px;\n    color: #ddd;\n    cursor: pointer;\n    padding: 4px;\n    min-width: 32px;\n    min-height: 32px;\n    transition: color 0.2s ease;\n}\n\n.star:hover {\n    color: #ffc107;\n}\n\n.star.active {\n    color: #ffc107;\n}\n\n.star:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.ranking-container {\n    display: flex;\n    flex-direction: column;\n    gap: 0.5rem;\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    padding: 0.5rem;\n    min-height: 100px;\n}\n\n.ranking-item {\n    background: #f8f9fa;\n    border: 1px solid #dee2e6;\n    border-radius: 4px;\n    padding: 0.75rem;\n    cursor: move;\n    user-select: none;\n    transition: background-color 0.2s ease;\n    min-width: 24px;\n    min-height: 24px;\n    display: flex;\n    align-items: center;\n}\n\n.ranking-item:hover {\n    background: #e9ecef;\n}\n\n.ranking-item:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.ranking-item.dragging {\n    opacity: 0.5;\n    background: #007bff;\n    color: white;\n}\n\n.reorder-button {\n    background: #6c757d;\n    color: white;\n    border: none;\n    padding: 8px 16px;\n    font-size: 14px;\n    border-radius: 4px;\n    cursor: pointer;\n    align-self: flex-start;\n    min-width: 24px;\n    min-height: 24px;\n}\n\n.reorder-button:hover {\n    background: #5a6268;\n}\n\n.reorder-button:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.nps-container {\n    display: flex;\n    flex-direction: column;\n    gap: 1rem;\n}\n\n.nps-labels {\n    display: flex;\n    justify-content: space-between;\n    font-size: 0.9rem;\n    color: #666;\n}\n\n.nps-scores {\n    display: flex;\n    gap: 0.25rem;\n    justify-content: center;\n}\n\n.score {\n    background: #f8f9fa;\n    border: 1px solid #dee2e6;\n    color: #333;\n    padding: 8px 12px;\n    font-size: 14px;\n    border-radius: 4px;\n    cursor: pointer;\n    transition: all 0.2s ease;\n    min-width: 44px;\n    min-height: 44px;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n}\n\n.score:hover {\n    background: #e9ecef;\n    border-color: #adb5bd;\n}\n\n.score:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.score.selected {\n    background: #007bff;\n    border-color: #007bff;\n    color: white;\n}\n\ninput[type=\"text\"],\ntextarea {\n    width: 100%;\n    padding: 0.5rem;\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    font-family: inherit;\n    font-size: 1rem;\n}\n\ntextarea {\n    resize: vertical;\n    min-height: 80px;\n}\n\ninput[type=\"text\"]:focus,\ntextarea:focus {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n    border-color: #005fcc;\n}\n\nbutton {\n    background-color: #007bff;\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    border-radius: 4px;\n    cursor: pointer;\n    transition: background-color 0.2s ease;\n    min-width: 44px;\n    min-height: 44px;\n    align-self: center;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}\n\nbutton:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\nbutton:active {\n    background-color: #004085;\n}\n\nbutton:disabled {\n    background-color: #6c757d;\n    cursor: not-allowed;\n}\n\n.likert-table {\n    width: 100%;\n    border-collapse: collapse;\n    margin: 0.5rem 0;\n}\n\n.likert-table th,\n.likert-table td {\n    border: 1px solid #ddd;\n    padding: 0.5rem;\n    text-align: center;\n    vertical-align: middle;\n}\n\n.likert-table th {\n    background-color: #f8f9fa;\n    font-weight: bold;\n}\n\n.likert-table th[scope=\"row\"] {\n    text-align: left;\n    background-color: #fff;\n    font-weight: normal;\n}\n\n.likert-table label {\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    width: 100%;\n    height: 44px;\n    cursor: pointer;\n}\n\n.likert-table input[type=\"radio\"] {\n    margin: 0;\n    min-width: 16px;\n    min-height: 16px;\n}\n\n.likert-table input[type=\"radio\"]:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.contents {\n    position: fixed;\n    top: 2rem;\n    width: 200px;\n    max-height: calc(100vh - 4rem);\n    background: white;\n    border: 1px solid #ddd;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    padding: 1rem;\n    overflow-y: auto;\n    z-index: 1000;\n}\n\n.contents-title {\n    font-size: 1rem;\n    font-weight: bold;\n    margin-bottom: 0.75rem;\n    color: #333;\n    border-bottom: 1px solid #eee;\n    padding-bottom: 0.5rem;\n}\n\n.contents-list {\n    list-style: none;\n    padding: 0;\n    margin: 0;\n}\n\n.contents-list li {\n    margin-bottom: 0.25rem;\n}\n\n.contents-item {\n    display: block;\n    width: 100%;\n    text-align: left;\n    background: none;\n    border: none;\n    padding: 0.5rem;\n    font-size: 0.875rem;\n    color: #666;\n    cursor: pointer;\n    border-radius: 4px;\n    transition: background-color 0.2s ease;\n    text-decoration: none;\n    min-height: 32px;\n    min-width: 24px;\n}\n\n.contents-item:hover {\n    background-color: #f8f9fa;\n    color: #333;\n}\n\n.contents-item:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n    background-color: #e7f3ff;\n    color: #005fcc;\n}\n\n@media (max-width: 1000px) {\n    .contents {\n        display: none !important;\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <div class=\"container\">\n        <form action=\"submit\" method=\"post\" id=\"main-form\">\n            <button type=\"submit\" id=\"submit-btn\">Submit</button>\n        </form>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { Question } from './common/Question.js';\nimport { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';\nimport { OpenQuestion } from './common/OpenQuestion.js';\nimport { RatingQuestion } from './common/RatingQuestion.js';\nimport { RankingQuestion } from './common/RankingQuestion.js';\nimport { NpsQuestion } from './common/NpsQuestion.js';\nimport { LikertQuestion } from './common/LikertQuestion.js';\nimport { Contents } from './common/Contents.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n    const form = document.getElementById('main-form');\n    const submitBtn = document.getElementById('submit-btn');\n    \n    const contents = new Contents(form);\n    \n    const sampleQuestion = new Question('sample empty question', 'sample-empty-question');\n    form.prepend(sampleQuestion.root);\n    contents.addQuestion(sampleQuestion.root, sampleQuestion.title);\n    \n    const singleQuestion = new SingleSelectionQuestion('What is your favorite color?', 'single1', ['Red', 'Blue', 'Green']);\n    form.prepend(singleQuestion.root);\n    contents.addQuestion(singleQuestion.root, singleQuestion.title);\n    \n    const multiQuestion = new MultiSelectionQuestion('Which sports do you enjoy?', 'multi1', ['Soccer', 'Basketball', 'Tennis']);\n    form.prepend(multiQuestion.root);\n    contents.addQuestion(multiQuestion.root, multiQuestion.title);\n    \n    const openQuestion1 = new OpenQuestion('What is your name?', 'open1', false);\n    form.prepend(openQuestion1.root);\n    contents.addQuestion(openQuestion1.root, openQuestion1.title);\n    \n    const openQuestion2 = new OpenQuestion('Tell us about yourself', 'open2', true);\n    form.prepend(openQuestion2.root);\n    contents.addQuestion(openQuestion2.root, openQuestion2.title);\n    \n    const ratingQuestion1 = new RatingQuestion('How would you rate our service?', 'rating1');\n    form.prepend(ratingQuestion1.root);\n    contents.addQuestion(ratingQuestion1.root, ratingQuestion1.title);\n    \n    const ratingQuestion2 = new RatingQuestion('Rate your overall experience', 'rating2', 10);\n    form.prepend(ratingQuestion2.root);\n    contents.addQuestion(ratingQuestion2.root, ratingQuestion2.title);\n    \n    const rankingQuestion = new RankingQuestion('Rank your preferred programming languages', 'ranking1', ['JavaScript', 'Python', 'Java']);\n    form.prepend(rankingQuestion.root);\n    contents.addQuestion(rankingQuestion.root, rankingQuestion.title);\n    \n    const npsQuestion = new NpsQuestion('How likely are you to recommend our product to a friend or colleague?', 'nps1');\n    form.prepend(npsQuestion.root);\n    contents.addQuestion(npsQuestion.root, npsQuestion.title);\n    \n    const likertQuestion = new LikertQuestion('Please rate your agreement with the following statements', 'likert1', ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'], ['I enjoy learning new technologies', 'Remote work improves my productivity', 'Team collaboration is essential for success']);\n    form.prepend(likertQuestion.root);\n    contents.addQuestion(likertQuestion.root, likertQuestion.title);\n    \n    form.addEventListener('submit', (e) => {\n        e.preventDefault();\n        console.log('Form submitted');\n        \n        submitBtn.textContent = 'Submitting...';\n        submitBtn.disabled = true;\n        \n        setTimeout(() => {\n            submitBtn.textContent = 'Submit';\n            submitBtn.disabled = false;\n        }, 2000);\n    });\n});\n```"
        },
        {
          "type": "text",
          "text": "Insert after(or before) the target contents item when dragging the source one into the target one's bottom (or top) half; Change the position of associated questions at the same time. \n Do not compress the original code in file and return full file."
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
```common/Contents.js
export class Contents {
    constructor(formElement) {
        this.form = formElement;
        this.contentsPanel = null;
        this.questions = new Map();
        this.createContentsPanel();
        this.setupResizeObserver();
    }
    
    createContentsPanel() {
        this.contentsPanel = document.createElement('div');
        this.contentsPanel.className = 'contents';
        this.contentsPanel.setAttribute('role', 'navigation');
        this.contentsPanel.setAttribute('aria-label', 'Question navigation');
        
        const title = document.createElement('h2');
        title.textContent = 'Contents';
        title.className = 'contents-title';
        
        const list = document.createElement('ul');
        list.className = 'contents-list';
        
        this.contentsPanel.appendChild(title);
        this.contentsPanel.appendChild(list);
        
        document.body.appendChild(this.contentsPanel);
    }
    
    setupResizeObserver() {
        const observer = new ResizeObserver(() => {
            this.updatePosition();
        });
        observer.observe(document.body);
    }
    
    updatePosition() {
        const container = document.querySelector('.container');
        if (container && this.contentsPanel) {
            const containerRect = container.getBoundingClientRect();
            const rightEdge = containerRect.right + 20;
            const availableWidth = window.innerWidth - rightEdge;
            
            if (availableWidth >= 200) {
                this.contentsPanel.style.left = `${rightEdge}px`;
                this.contentsPanel.style.display = 'block';
            } else {
                this.contentsPanel.style.display = 'none';
            }
        }
    }
    
    addQuestion(questionElement, title) {
        const questionId = questionElement.id;
        if (this.questions.has(questionId)) {
            return;
        }
        
        this.questions.set(questionId, { element: questionElement, title: title });
        this.updateContentsList();
    }
    
    updateContentsList() {
        const list = this.contentsPanel.querySelector('.contents-list');
        list.innerHTML = '';
        
        const formQuestions = Array.from(this.form.querySelectorAll('.q'));
        
        formQuestions.forEach((questionElement) => {
            const questionId = questionElement.id;
            const questionData = this.questions.get(questionId);
            
            if (questionData) {
                const listItem = document.createElement('li');
                listItem.draggable = true;
                listItem.dataset.questionId = questionId;
                
                const link = document.createElement('button');
                link.type = 'button';
                link.className = 'contents-item';
                link.textContent = questionData.title;
                link.setAttribute('aria-label', `Navigate to question: ${questionData.title}`);
                
                link.addEventListener('click', () => {
                    this.scrollToQuestion(questionElement);
                });
                
                listItem.appendChild(link);
                this.setupDragAndDrop(listItem);
                list.appendChild(listItem);
            }
        });
    }
    
    setupDragAndDrop(listItem) {
        listItem.addEventListener('dragstart', (e) => {
            e.dataTransfer.setData('text/plain', listItem.dataset.questionId);
            listItem.classList.add('dragging');
        });
        
        listItem.addEventListener('dragend', () => {
            listItem.classList.remove('dragging');
        });
        
        listItem.addEventListener('dragover', (e) => {
            e.preventDefault();
            const draggingItem = this.contentsPanel.querySelector('.dragging');
            if (draggingItem && draggingItem !== listItem) {
                const rect = listItem.getBoundingClientRect();
                const midpoint = rect.top + rect.height / 2;
                const insertAfter = e.clientY > midpoint;
                
                this.reorderItems(draggingItem, listItem, insertAfter);
            }
        });
    }
    
    reorderItems(sourceItem, targetItem, insertAfter) {
        const sourceQuestionId = sourceItem.dataset.questionId;
        const targetQuestionId = targetItem.dataset.questionId;
        
        const sourceQuestion = this.questions.get(sourceQuestionId).element;
        const targetQuestion = this.questions.get(targetQuestionId).element;
        
        if (insertAfter) {
            targetItem.parentNode.insertBefore(sourceItem, targetItem.nextSibling);
            this.form.insertBefore(sourceQuestion, targetQuestion.nextSibling);
        } else {
            targetItem.parentNode.insertBefore(sourceItem, targetItem);
            this.form.insertBefore(sourceQuestion, targetQuestion);
        }
    }
    
    scrollToQuestion(questionElement) {
        questionElement.scrollIntoView({
            behavior: 'smooth',
            block: 'start'
        });
        
        setTimeout(() => {
            const firstInput = questionElement.querySelector('input, textarea, button[type="button"]:not(.contents-item)');
            if (firstInput && firstInput.focus) {
                firstInput.focus();
            }
        }, 500);
    }
    
    removeQuestion(questionId) {
        if (this.questions.has(questionId)) {
            this.questions.delete(questionId);
            this.updateContentsList();
        }
    }
    
    destroy() {
        if (this.contentsPanel) {
            this.contentsPanel.remove();
        }
        this.questions.clear();
    }
}
```

```index.css
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: system-ui, -apple-system, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f5f5;
    padding: 2rem;
}

.container {
    max-width: 600px;
    margin: 0 auto;
    background: white;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    padding: 2rem;
}

form {
    display: flex;
    flex-direction: column;
    gap: 1rem;
    min-height: 200px;
}

.q {
    border: 1px solid #ddd;
    border-radius: 4px;
    padding: 1rem;
    margin-bottom: 1rem;
    scroll-margin-top: 80px;
}

.q-title {
    font-weight: bold;
    margin-bottom: 0.5rem;
    color: #555;
}

.q-body {
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
}

.option-wrapper {
    display: flex;
    align-items: center;
    gap: 0.5rem;
}

.option-wrapper input[type="radio"] {
    min-width: 16px;
    min-height: 16px;
}

.option-wrapper input[type="checkbox"] {
    min-width: 16px;
    min-height: 16px;
}

.option-wrapper label {
    cursor: pointer;
    flex: 1;
}

.rating-container {
    display: flex;
    gap: 0.25rem;
}

.star {
    background: none;
    border: none;
    font-size: 24px;
    color: #ddd;
    cursor: pointer;
    padding: 4px;
    min-width: 32px;
    min-height: 32px;
    transition: color 0.2s ease;
}

.star:hover {
    color: #ffc107;
}

.star.active {
    color: #ffc107;
}

.star:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.ranking-container {
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
    border: 1px solid #ddd;
    border-radius: 4px;
    padding: 0.5rem;
    min-height: 100px;
}

.ranking-item {
    background: #f8f9fa;
    border: 1px solid #dee2e6;
    border-radius: 4px;
    padding: 0.75rem;
    cursor: move;
    user-select: none;
    transition: background-color 0.2s ease;
    min-width: 24px;
    min-height: 24px;
    display: flex;
    align-items: center;
}

.ranking-item:hover {
    background: #e9ecef;
}

.ranking-item:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.ranking-item.dragging {
    opacity: 0.5;
    background: #007bff;
    color: white;
}

.reorder-button {
    background: #6c757d;
    color: white;
    border: none;
    padding: 8px 16px;
    font-size: 14px;
    border-radius: 4px;
    cursor: pointer;
    align-self: flex-start;
    min-width: 24px;
    min-height: 24px;
}

.reorder-button:hover {
    background: #5a6268;
}

.reorder-button:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.nps-container {
    display: flex;
    flex-direction: column;
    gap: 1rem;
}

.nps-labels {
    display: flex;
    justify-content: space-between;
    font-size: 0.9rem;
    color: #666;
}

.nps-scores {
    display: flex;
    gap: 0.25rem;
    justify-content: center;
}

.score {
    background: #f8f9fa;
    border: 1px solid #dee2e6;
    color: #333;
    padding: 8px 12px;
    font-size: 14px;
    border-radius: 4px;
    cursor: pointer;
    transition: all 0.2s ease;
    min-width: 44px;
    min-height: 44px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.score:hover {
    background: #e9ecef;
    border-color: #adb5bd;
}

.score:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.score.selected {
    background: #007bff;
    border-color: #007bff;
    color: white;
}

input[type="text"],
textarea {
    width: 100%;
    padding: 0.5rem;
    border: 1px solid #ddd;
    border-radius: 4px;
    font-family: inherit;
    font-size: 1rem;
}

textarea {
    resize: vertical;
    min-height: 80px;
}

input[type="text"]:focus,
textarea:focus {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
    border-color: #005fcc;
}

button {
    background-color: #007bff;
    color: white;
    border: none;
    padding: 12px 24px;
    font-size: 16px;
    border-radius: 4px;
    cursor: pointer;
    transition: background-color 0.2s ease;
    min-width: 44px;
    min-height: 44px;
    align-self: center;
}

button:hover {
    background-color: #0056b3;
}

button:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

button:active {
    background-color: #004085;
}

button:disabled {
    background-color: #6c757d;
    cursor: not-allowed;
}

.likert-table {
    width: 100%;
    border-collapse: collapse;
    margin: 0.5rem 0;
}

.likert-table th,
.likert-table td {
    border: 1px solid #ddd;
    padding: 0.5rem;
    text-align: center;
    vertical-align: middle;
}

.likert-table th {
    background-color: #f8f9fa;
    font-weight: bold;
}

.likert-table th[scope="row"] {
    text-align: left;
    background-color: #fff;
    font-weight: normal;
}

.likert-table label {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 100%;
    height: 44px;
    cursor: pointer;
}

.likert-table input[type="radio"] {
    margin: 0;
    min-width: 16px;
    min-height: 16px;
}

.likert-table input[type="radio"]:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.contents {
    position: fixed;
    top: 2rem;
    width: 200px;
    max-height: calc(100vh - 4rem);
    background: white;
    border: 1px solid #ddd;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    padding: 1rem;
    overflow-y: auto;
    z-index: 1000;
}

.contents-title {
    font-size: 1rem;
    font-weight: bold;
    margin-bottom: 0.75rem;
    color: #333;
    border-bottom: 1px solid #eee;
    padding-bottom: 0.5rem;
}

.contents-list {
    list-style: none;
    padding: 0;
    margin: 0;
}

.contents-list li {
    margin-bottom: 0.25rem;
    cursor: move;
    transition: background-color 0.2s ease;
    border-radius: 4px;
}

.contents-list li:hover {
    background-color: #f8f9fa;
}

.contents-list li.dragging {
    opacity: 0.5;
    background-color: #007bff;
}

.contents-list li.dragging .contents-item {
    color: white;
}

.contents-item {
    display: block;
    width: 100%;
    text-align: left;
    background: none;
    border: none;
    padding: 0.5rem;
    font-size: 0.875rem;
    color: #666;
    cursor: pointer;
    border-radius: 4px;
    transition: background-color 0.2s ease;
    text-decoration: none;
    min-height: 32px;
    min-width: 24px;
}

.contents-item:hover {
    background-color: #f8f9fa;
    color: #333;
}

.contents-item:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
    background-color: #e7f3ff;
    color: #005fcc;
}

@media (max-width: 1000px) {
    .contents {
        display: none !important;
    }
}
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
          "text": "```common/Contents.js\nexport class Contents {\n    constructor(formElement) {\n        this.form = formElement;\n        this.contentsPanel = null;\n        this.questions = new Map();\n        this.createContentsPanel();\n        this.setupResizeObserver();\n    }\n    \n    createContentsPanel() {\n        this.contentsPanel = document.createElement('div');\n        this.contentsPanel.className = 'contents';\n        this.contentsPanel.setAttribute('role', 'navigation');\n        this.contentsPanel.setAttribute('aria-label', 'Question navigation');\n        \n        const title = document.createElement('h2');\n        title.textContent = 'Contents';\n        title.className = 'contents-title';\n        \n        const list = document.createElement('ul');\n        list.className = 'contents-list';\n        \n        this.contentsPanel.appendChild(title);\n        this.contentsPanel.appendChild(list);\n        \n        document.body.appendChild(this.contentsPanel);\n    }\n    \n    setupResizeObserver() {\n        const observer = new ResizeObserver(() => {\n            this.updatePosition();\n        });\n        observer.observe(document.body);\n    }\n    \n    updatePosition() {\n        const container = document.querySelector('.container');\n        if (container && this.contentsPanel) {\n            const containerRect = container.getBoundingClientRect();\n            const rightEdge = containerRect.right + 20;\n            const availableWidth = window.innerWidth - rightEdge;\n            \n            if (availableWidth >= 200) {\n                this.contentsPanel.style.left = `${rightEdge}px`;\n                this.contentsPanel.style.display = 'block';\n            } else {\n                this.contentsPanel.style.display = 'none';\n            }\n        }\n    }\n    \n    addQuestion(questionElement, title) {\n        const questionId = questionElement.id;\n        if (this.questions.has(questionId)) {\n            return;\n        }\n        \n        this.questions.set(questionId, { element: questionElement, title: title });\n        this.updateContentsList();\n    }\n    \n    updateContentsList() {\n        const list = this.contentsPanel.querySelector('.contents-list');\n        list.innerHTML = '';\n        \n        const formQuestions = Array.from(this.form.querySelectorAll('.q'));\n        \n        formQuestions.forEach((questionElement) => {\n            const questionId = questionElement.id;\n            const questionData = this.questions.get(questionId);\n            \n            if (questionData) {\n                const listItem = document.createElement('li');\n                listItem.draggable = true;\n                listItem.dataset.questionId = questionId;\n                \n                const link = document.createElement('button');\n                link.type = 'button';\n                link.className = 'contents-item';\n                link.textContent = questionData.title;\n                link.setAttribute('aria-label', `Navigate to question: ${questionData.title}`);\n                \n                link.addEventListener('click', () => {\n                    this.scrollToQuestion(questionElement);\n                });\n                \n                listItem.appendChild(link);\n                this.setupDragAndDrop(listItem);\n                list.appendChild(listItem);\n            }\n        });\n    }\n    \n    setupDragAndDrop(listItem) {\n        listItem.addEventListener('dragstart', (e) => {\n            e.dataTransfer.setData('text/plain', listItem.dataset.questionId);\n            listItem.classList.add('dragging');\n        });\n        \n        listItem.addEventListener('dragend', () => {\n            listItem.classList.remove('dragging');\n        });\n        \n        listItem.addEventListener('dragover', (e) => {\n            e.preventDefault();\n            const draggingItem = this.contentsPanel.querySelector('.dragging');\n            if (draggingItem && draggingItem !== listItem) {\n                const rect = listItem.getBoundingClientRect();\n                const midpoint = rect.top + rect.height / 2;\n                const insertAfter = e.clientY > midpoint;\n                \n                this.reorderItems(draggingItem, listItem, insertAfter);\n            }\n        });\n    }\n    \n    reorderItems(sourceItem, targetItem, insertAfter) {\n        const sourceQuestionId = sourceItem.dataset.questionId;\n        const targetQuestionId = targetItem.dataset.questionId;\n        \n        const sourceQuestion = this.questions.get(sourceQuestionId).element;\n        const targetQuestion = this.questions.get(targetQuestionId).element;\n        \n        if (insertAfter) {\n            targetItem.parentNode.insertBefore(sourceItem, targetItem.nextSibling);\n            this.form.insertBefore(sourceQuestion, targetQuestion.nextSibling);\n        } else {\n            targetItem.parentNode.insertBefore(sourceItem, targetItem);\n            this.form.insertBefore(sourceQuestion, targetQuestion);\n        }\n    }\n    \n    scrollToQuestion(questionElement) {\n        questionElement.scrollIntoView({\n            behavior: 'smooth',\n            block: 'start'\n        });\n        \n        setTimeout(() => {\n            const firstInput = questionElement.querySelector('input, textarea, button[type=\"button\"]:not(.contents-item)');\n            if (firstInput && firstInput.focus) {\n                firstInput.focus();\n            }\n        }, 500);\n    }\n    \n    removeQuestion(questionId) {\n        if (this.questions.has(questionId)) {\n            this.questions.delete(questionId);\n            this.updateContentsList();\n        }\n    }\n    \n    destroy() {\n        if (this.contentsPanel) {\n            this.contentsPanel.remove();\n        }\n        this.questions.clear();\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/LikertQuestion.js\nimport { Question } from './Question.js';\n\nexport class LikertQuestion extends Question {\n    constructor(title, name, options, statements) {\n        super(title, name);\n        this.options = options;\n        this.statements = statements;\n        this.createLikertScale();\n    }\n    \n    createLikertScale() {\n        const body = this.root.querySelector('.q-body');\n        \n        const table = document.createElement('table');\n        table.className = 'likert-table';\n        \n        const thead = document.createElement('thead');\n        const headerRow = document.createElement('tr');\n        \n        const emptyHeader = document.createElement('th');\n        emptyHeader.scope = 'col';\n        headerRow.appendChild(emptyHeader);\n        \n        this.options.forEach(option => {\n            const th = document.createElement('th');\n            th.scope = 'col';\n            th.textContent = option;\n            headerRow.appendChild(th);\n        });\n        \n        thead.appendChild(headerRow);\n        table.appendChild(thead);\n        \n        const tbody = document.createElement('tbody');\n        \n        this.statements.forEach((statement, statementIndex) => {\n            const row = document.createElement('tr');\n            \n            const statementCell = document.createElement('th');\n            statementCell.scope = 'row';\n            statementCell.textContent = statement;\n            row.appendChild(statementCell);\n            \n            this.options.forEach((option, optionIndex) => {\n                const cell = document.createElement('td');\n                \n                const radio = document.createElement('input');\n                radio.type = 'radio';\n                radio.name = `${this.name}_${statementIndex}`;\n                radio.id = `${this.name}_${statementIndex}_${optionIndex}`;\n                radio.value = optionIndex;\n                \n                const label = document.createElement('label');\n                label.htmlFor = `${this.name}_${statementIndex}_${optionIndex}`;\n                label.setAttribute('aria-label', `${statement} - ${option}`);\n                label.appendChild(radio);\n                \n                cell.appendChild(label);\n                row.appendChild(cell);\n            });\n            \n            tbody.appendChild(row);\n        });\n        \n        table.appendChild(tbody);\n        body.appendChild(table);\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/MultiSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n    \n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const wrapper = document.createElement('div');\n            wrapper.className = 'option-wrapper';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.id = `${this.name}-${index}`;\n            checkbox.value = index;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            label.textContent = option;\n            \n            wrapper.appendChild(checkbox);\n            wrapper.appendChild(label);\n            body.appendChild(wrapper);\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/NpsQuestion.js\nimport { Question } from './Question.js';\n\nexport class NpsQuestion extends Question {\n    constructor(title, name) {\n        super(title, name);\n        this.score = null;\n        this.createNpsScale();\n    }\n    \n    createNpsScale() {\n        const body = this.root.querySelector('.q-body');\n        \n        const npsContainer = document.createElement('div');\n        npsContainer.className = 'nps-container';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '';\n        \n        const labelsContainer = document.createElement('div');\n        labelsContainer.className = 'nps-labels';\n        \n        const notLikelyLabel = document.createElement('span');\n        notLikelyLabel.className = 'nps-label';\n        notLikelyLabel.textContent = 'Not at all likely';\n        \n        const extremelyLikelyLabel = document.createElement('span');\n        extremelyLikelyLabel.className = 'nps-label';\n        extremelyLikelyLabel.textContent = 'Extremely likely';\n        \n        labelsContainer.appendChild(notLikelyLabel);\n        labelsContainer.appendChild(extremelyLikelyLabel);\n        \n        const scoresContainer = document.createElement('div');\n        scoresContainer.className = 'nps-scores';\n        \n        for (let i = 0; i <= 10; i++) {\n            const scoreButton = document.createElement('button');\n            scoreButton.type = 'button';\n            scoreButton.className = 'score';\n            scoreButton.textContent = i;\n            scoreButton.setAttribute('aria-label', `Score ${i} out of 10`);\n            scoreButton.dataset.score = i;\n            \n            scoreButton.addEventListener('click', () => {\n                this.setScore(i);\n                hiddenInput.value = i.toString();\n            });\n            \n            scoresContainer.appendChild(scoreButton);\n        }\n        \n        body.appendChild(labelsContainer);\n        body.appendChild(scoresContainer);\n        body.appendChild(hiddenInput);\n    }\n    \n    setScore(score) {\n        this.score = score;\n        this.highlightScore(score);\n    }\n    \n    highlightScore(score) {\n        const scoreButtons = this.root.querySelectorAll('.score');\n        scoreButtons.forEach((button) => {\n            if (parseInt(button.dataset.score) === score) {\n                button.classList.add('selected');\n            } else {\n                button.classList.remove('selected');\n            }\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/OpenQuestion.js\nimport { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n    constructor(title, name, isMultilines) {\n        super(title, name);\n        this.isMultilines = isMultilines;\n        this.createInput();\n    }\n    \n    createInput() {\n        const body = this.root.querySelector('.q-body');\n        \n        if (this.isMultilines) {\n            const textarea = document.createElement('textarea');\n            textarea.name = this.name;\n            textarea.id = this.name;\n            textarea.rows = 4;\n            body.appendChild(textarea);\n        } else {\n            const input = document.createElement('input');\n            input.type = 'text';\n            input.name = this.name;\n            input.id = this.name;\n            body.appendChild(input);\n        }\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Question.js\nexport class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = this.createRoot();\n    }\n    \n    createRoot() {\n        const fieldset = document.createElement('fieldset');\n        fieldset.className = 'q';\n        fieldset.id = this.name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = this.title;\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n        \n        return fieldset;\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/RankingQuestion.js\nimport { Question } from './Question.js';\n\nexport class RankingQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.currentOrder = options.map((_, index) => index);\n        this.createRanking();\n    }\n    \n    createRanking() {\n        const body = this.root.querySelector('.q-body');\n        \n        const rankingContainer = document.createElement('div');\n        rankingContainer.className = 'ranking-container';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = this.currentOrder.join(',');\n        \n        this.options.forEach((option, index) => {\n            const item = document.createElement('div');\n            item.className = 'ranking-item';\n            item.draggable = true;\n            item.textContent = option;\n            item.dataset.originalIndex = index;\n            item.tabIndex = 0;\n            item.setAttribute('role', 'button');\n            item.setAttribute('aria-label', `${option}, position ${index + 1} of ${this.options.length}. Draggable.`);\n            \n            item.addEventListener('dragstart', (e) => {\n                e.dataTransfer.setData('text/plain', index);\n                item.classList.add('dragging');\n            });\n            \n            item.addEventListener('dragend', () => {\n                item.classList.remove('dragging');\n            });\n            \n            item.addEventListener('dragover', (e) => {\n                e.preventDefault();\n                const draggingItem = rankingContainer.querySelector('.dragging');\n                if (draggingItem && draggingItem !== item) {\n                    const rect = item.getBoundingClientRect();\n                    const midpoint = rect.top + rect.height / 2;\n                    const insertAfter = e.clientY > midpoint;\n                    \n                    if (insertAfter) {\n                        item.parentNode.insertBefore(draggingItem, item.nextSibling);\n                    } else {\n                        item.parentNode.insertBefore(draggingItem, item);\n                    }\n                    \n                    this.updateOrder(rankingContainer, hiddenInput);\n                }\n            });\n            \n            item.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter' || e.key === ' ') {\n                    e.preventDefault();\n                    this.moveItemWithKeyboard(item, e.key === 'Enter' ? 'down' : 'up', rankingContainer, hiddenInput);\n                }\n            });\n            \n            rankingContainer.appendChild(item);\n        });\n        \n        const reorderButton = document.createElement('button');\n        reorderButton.type = 'button';\n        reorderButton.className = 'reorder-button';\n        reorderButton.textContent = 'Reorder items with keyboard';\n        reorderButton.setAttribute('aria-label', 'Use Enter to move item down, Space to move item up');\n        \n        body.appendChild(rankingContainer);\n        body.appendChild(reorderButton);\n        body.appendChild(hiddenInput);\n    }\n    \n    moveItemWithKeyboard(item, direction, container, hiddenInput) {\n        if (direction === 'down' && item.nextElementSibling) {\n            container.insertBefore(item, item.nextElementSibling.nextElementSibling);\n        } else if (direction === 'up' && item.previousElementSibling) {\n            container.insertBefore(item, item.previousElementSibling);\n        }\n        this.updateOrder(container, hiddenInput);\n        item.focus();\n    }\n    \n    updateOrder(container, hiddenInput) {\n        const items = container.querySelectorAll('.ranking-item');\n        this.currentOrder = Array.from(items).map(item => parseInt(item.dataset.originalIndex));\n        hiddenInput.value = this.currentOrder.join(',');\n        \n        items.forEach((item, index) => {\n            item.setAttribute('aria-label', `${item.textContent}, position ${index + 1} of ${items.length}. Draggable.`);\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/RatingQuestion.js\nimport { Question } from './Question.js';\n\nexport class RatingQuestion extends Question {\n    constructor(title, name, starCount = 5) {\n        super(title, name);\n        this.starCount = starCount;\n        this.rating = 0;\n        this.createRating();\n    }\n    \n    createRating() {\n        const body = this.root.querySelector('.q-body');\n        \n        const ratingContainer = document.createElement('div');\n        ratingContainer.className = 'rating-container';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '0';\n        \n        for (let i = 1; i <= this.starCount; i++) {\n            const star = document.createElement('button');\n            star.type = 'button';\n            star.className = 'star';\n            star.setAttribute('aria-label', `Rate ${i} out of ${this.starCount} stars`);\n            star.innerHTML = '★';\n            star.dataset.rating = i;\n            \n            star.addEventListener('click', () => {\n                this.setRating(i);\n                hiddenInput.value = (i / this.starCount).toString();\n            });\n            \n            star.addEventListener('mouseover', () => {\n                this.highlightStars(i);\n            });\n            \n            ratingContainer.appendChild(star);\n        }\n        \n        ratingContainer.addEventListener('mouseleave', () => {\n            this.highlightStars(this.rating);\n        });\n        \n        body.appendChild(ratingContainer);\n        body.appendChild(hiddenInput);\n    }\n    \n    setRating(rating) {\n        this.rating = rating;\n        this.highlightStars(rating);\n    }\n    \n    highlightStars(count) {\n        const stars = this.root.querySelectorAll('.star');\n        stars.forEach((star, index) => {\n            if (index < count) {\n                star.classList.add('active');\n            } else {\n                star.classList.remove('active');\n            }\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SingleSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n    \n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const wrapper = document.createElement('div');\n            wrapper.className = 'option-wrapper';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.id = `${this.name}-${index}`;\n            radio.value = index;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            label.textContent = option;\n            \n            wrapper.appendChild(radio);\n            wrapper.appendChild(label);\n            body.appendChild(wrapper);\n        });\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.css\n* {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\nbody {\n    font-family: system-ui, -apple-system, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    padding: 2rem;\n}\n\n.container {\n    max-width: 600px;\n    margin: 0 auto;\n    background: white;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    padding: 2rem;\n}\n\nform {\n    display: flex;\n    flex-direction: column;\n    gap: 1rem;\n    min-height: 200px;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    padding: 1rem;\n    margin-bottom: 1rem;\n    scroll-margin-top: 80px;\n}\n\n.q-title {\n    font-weight: bold;\n    margin-bottom: 0.5rem;\n    color: #555;\n}\n\n.q-body {\n    display: flex;\n    flex-direction: column;\n    gap: 0.5rem;\n}\n\n.option-wrapper {\n    display: flex;\n    align-items: center;\n    gap: 0.5rem;\n}\n\n.option-wrapper input[type=\"radio\"] {\n    min-width: 16px;\n    min-height: 16px;\n}\n\n.option-wrapper input[type=\"checkbox\"] {\n    min-width: 16px;\n    min-height: 16px;\n}\n\n.option-wrapper label {\n    cursor: pointer;\n    flex: 1;\n}\n\n.rating-container {\n    display: flex;\n    gap: 0.25rem;\n}\n\n.star {\n    background: none;\n    border: none;\n    font-size: 24px;\n    color: #ddd;\n    cursor: pointer;\n    padding: 4px;\n    min-width: 32px;\n    min-height: 32px;\n    transition: color 0.2s ease;\n}\n\n.star:hover {\n    color: #ffc107;\n}\n\n.star.active {\n    color: #ffc107;\n}\n\n.star:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.ranking-container {\n    display: flex;\n    flex-direction: column;\n    gap: 0.5rem;\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    padding: 0.5rem;\n    min-height: 100px;\n}\n\n.ranking-item {\n    background: #f8f9fa;\n    border: 1px solid #dee2e6;\n    border-radius: 4px;\n    padding: 0.75rem;\n    cursor: move;\n    user-select: none;\n    transition: background-color 0.2s ease;\n    min-width: 24px;\n    min-height: 24px;\n    display: flex;\n    align-items: center;\n}\n\n.ranking-item:hover {\n    background: #e9ecef;\n}\n\n.ranking-item:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.ranking-item.dragging {\n    opacity: 0.5;\n    background: #007bff;\n    color: white;\n}\n\n.reorder-button {\n    background: #6c757d;\n    color: white;\n    border: none;\n    padding: 8px 16px;\n    font-size: 14px;\n    border-radius: 4px;\n    cursor: pointer;\n    align-self: flex-start;\n    min-width: 24px;\n    min-height: 24px;\n}\n\n.reorder-button:hover {\n    background: #5a6268;\n}\n\n.reorder-button:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.nps-container {\n    display: flex;\n    flex-direction: column;\n    gap: 1rem;\n}\n\n.nps-labels {\n    display: flex;\n    justify-content: space-between;\n    font-size: 0.9rem;\n    color: #666;\n}\n\n.nps-scores {\n    display: flex;\n    gap: 0.25rem;\n    justify-content: center;\n}\n\n.score {\n    background: #f8f9fa;\n    border: 1px solid #dee2e6;\n    color: #333;\n    padding: 8px 12px;\n    font-size: 14px;\n    border-radius: 4px;\n    cursor: pointer;\n    transition: all 0.2s ease;\n    min-width: 44px;\n    min-height: 44px;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n}\n\n.score:hover {\n    background: #e9ecef;\n    border-color: #adb5bd;\n}\n\n.score:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.score.selected {\n    background: #007bff;\n    border-color: #007bff;\n    color: white;\n}\n\ninput[type=\"text\"],\ntextarea {\n    width: 100%;\n    padding: 0.5rem;\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    font-family: inherit;\n    font-size: 1rem;\n}\n\ntextarea {\n    resize: vertical;\n    min-height: 80px;\n}\n\ninput[type=\"text\"]:focus,\ntextarea:focus {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n    border-color: #005fcc;\n}\n\nbutton {\n    background-color: #007bff;\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    border-radius: 4px;\n    cursor: pointer;\n    transition: background-color 0.2s ease;\n    min-width: 44px;\n    min-height: 44px;\n    align-self: center;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}\n\nbutton:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\nbutton:active {\n    background-color: #004085;\n}\n\nbutton:disabled {\n    background-color: #6c757d;\n    cursor: not-allowed;\n}\n\n.likert-table {\n    width: 100%;\n    border-collapse: collapse;\n    margin: 0.5rem 0;\n}\n\n.likert-table th,\n.likert-table td {\n    border: 1px solid #ddd;\n    padding: 0.5rem;\n    text-align: center;\n    vertical-align: middle;\n}\n\n.likert-table th {\n    background-color: #f8f9fa;\n    font-weight: bold;\n}\n\n.likert-table th[scope=\"row\"] {\n    text-align: left;\n    background-color: #fff;\n    font-weight: normal;\n}\n\n.likert-table label {\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    width: 100%;\n    height: 44px;\n    cursor: pointer;\n}\n\n.likert-table input[type=\"radio\"] {\n    margin: 0;\n    min-width: 16px;\n    min-height: 16px;\n}\n\n.likert-table input[type=\"radio\"]:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.contents {\n    position: fixed;\n    top: 2rem;\n    width: 200px;\n    max-height: calc(100vh - 4rem);\n    background: white;\n    border: 1px solid #ddd;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    padding: 1rem;\n    overflow-y: auto;\n    z-index: 1000;\n}\n\n.contents-title {\n    font-size: 1rem;\n    font-weight: bold;\n    margin-bottom: 0.75rem;\n    color: #333;\n    border-bottom: 1px solid #eee;\n    padding-bottom: 0.5rem;\n}\n\n.contents-list {\n    list-style: none;\n    padding: 0;\n    margin: 0;\n}\n\n.contents-list li {\n    margin-bottom: 0.25rem;\n    cursor: move;\n    transition: background-color 0.2s ease;\n    border-radius: 4px;\n}\n\n.contents-list li:hover {\n    background-color: #f8f9fa;\n}\n\n.contents-list li.dragging {\n    opacity: 0.5;\n    background-color: #007bff;\n}\n\n.contents-list li.dragging .contents-item {\n    color: white;\n}\n\n.contents-item {\n    display: block;\n    width: 100%;\n    text-align: left;\n    background: none;\n    border: none;\n    padding: 0.5rem;\n    font-size: 0.875rem;\n    color: #666;\n    cursor: pointer;\n    border-radius: 4px;\n    transition: background-color 0.2s ease;\n    text-decoration: none;\n    min-height: 32px;\n    min-width: 24px;\n}\n\n.contents-item:hover {\n    background-color: #f8f9fa;\n    color: #333;\n}\n\n.contents-item:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n    background-color: #e7f3ff;\n    color: #005fcc;\n}\n\n@media (max-width: 1000px) {\n    .contents {\n        display: none !important;\n    }\n}\n```"
        },
        {
          "type": "text",
          "text": "```index.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <div class=\"container\">\n        <form action=\"submit\" method=\"post\" id=\"main-form\">\n            <button type=\"submit\" id=\"submit-btn\">Submit</button>\n        </form>\n    </div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```index.js\nimport { Question } from './common/Question.js';\nimport { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';\nimport { OpenQuestion } from './common/OpenQuestion.js';\nimport { RatingQuestion } from './common/RatingQuestion.js';\nimport { RankingQuestion } from './common/RankingQuestion.js';\nimport { NpsQuestion } from './common/NpsQuestion.js';\nimport { LikertQuestion } from './common/LikertQuestion.js';\nimport { Contents } from './common/Contents.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n    const form = document.getElementById('main-form');\n    const submitBtn = document.getElementById('submit-btn');\n    \n    const contents = new Contents(form);\n    \n    const sampleQuestion = new Question('sample empty question', 'sample-empty-question');\n    form.prepend(sampleQuestion.root);\n    contents.addQuestion(sampleQuestion.root, sampleQuestion.title);\n    \n    const singleQuestion = new SingleSelectionQuestion('What is your favorite color?', 'single1', ['Red', 'Blue', 'Green']);\n    form.prepend(singleQuestion.root);\n    contents.addQuestion(singleQuestion.root, singleQuestion.title);\n    \n    const multiQuestion = new MultiSelectionQuestion('Which sports do you enjoy?', 'multi1', ['Soccer', 'Basketball', 'Tennis']);\n    form.prepend(multiQuestion.root);\n    contents.addQuestion(multiQuestion.root, multiQuestion.title);\n    \n    const openQuestion1 = new OpenQuestion('What is your name?', 'open1', false);\n    form.prepend(openQuestion1.root);\n    contents.addQuestion(openQuestion1.root, openQuestion1.title);\n    \n    const openQuestion2 = new OpenQuestion('Tell us about yourself', 'open2', true);\n    form.prepend(openQuestion2.root);\n    contents.addQuestion(openQuestion2.root, openQuestion2.title);\n    \n    const ratingQuestion1 = new RatingQuestion('How would you rate our service?', 'rating1');\n    form.prepend(ratingQuestion1.root);\n    contents.addQuestion(ratingQuestion1.root, ratingQuestion1.title);\n    \n    const ratingQuestion2 = new RatingQuestion('Rate your overall experience', 'rating2', 10);\n    form.prepend(ratingQuestion2.root);\n    contents.addQuestion(ratingQuestion2.root, ratingQuestion2.title);\n    \n    const rankingQuestion = new RankingQuestion('Rank your preferred programming languages', 'ranking1', ['JavaScript', 'Python', 'Java']);\n    form.prepend(rankingQuestion.root);\n    contents.addQuestion(rankingQuestion.root, rankingQuestion.title);\n    \n    const npsQuestion = new NpsQuestion('How likely are you to recommend our product to a friend or colleague?', 'nps1');\n    form.prepend(npsQuestion.root);\n    contents.addQuestion(npsQuestion.root, npsQuestion.title);\n    \n    const likertQuestion = new LikertQuestion('Please rate your agreement with the following statements', 'likert1', ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'], ['I enjoy learning new technologies', 'Remote work improves my productivity', 'Team collaboration is essential for success']);\n    form.prepend(likertQuestion.root);\n    contents.addQuestion(likertQuestion.root, likertQuestion.title);\n    \n    form.addEventListener('submit', (e) => {\n        e.preventDefault();\n        console.log('Form submitted');\n        \n        submitBtn.textContent = 'Submitting...';\n        submitBtn.disabled = true;\n        \n        setTimeout(() => {\n            submitBtn.textContent = 'Submit';\n            submitBtn.disabled = false;\n        }, 2000);\n    });\n});\n```"
        },
        {
          "type": "text",
          "text": "Insert after(or before) the target contents item when dragging the source one into the target one's bottom (or top) half; Change the position of associated questions at the same time. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Contents.js,common/LikertQuestion.js,common/MultiSelectionQuestion.js,common/NpsQuestion.js,common/OpenQuestion.js,common/Question.js,common/RankingQuestion.js,common/RatingQuestion.js,common/SingleSelectionQuestion.js,index.css,index.html,index.js for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/form@0.0.1 test\n> npx @web-bench/test-util 10\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec \nRunning 43 tests using 6 workers\n  1) [chromium] › test/task-10.spec.js:24:1 › drag and check .contents-item 1 & 2 ──────────────────\n    Error: locator.textContent: Error: strict mode violation: locator('.contents .contents-item:nth-child(1)') resolved to 10 elements:\n        1) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: Please rate your agreement with the following statements\">Please rate your agreement with the following sta…</button> aka getByRole('button', { name: 'Navigate to question: Please' })\n        2) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: How likely are you to recommend our product to a friend or colleague?\">How likely are you to recommend our product to a …</button> aka getByRole('button', { name: 'Navigate to question: How likely are you to recommend our product to a friend' })\n        3) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: Rank your preferred programming languages\">Rank your preferred programming languages</button> aka getByRole('button', { name: 'Navigate to question: Rank' })\n        4) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: Rate your overall experience\">Rate your overall experience</button> aka getByRole('button', { name: 'Navigate to question: Rate' })\n        5) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: How would you rate our service?\">How would you rate our service?</button> aka getByRole('button', { name: 'Navigate to question: How would you rate our service?' })\n        6) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: Tell us about yourself\">Tell us about yourself</button> aka getByRole('button', { name: 'Navigate to question: Tell us' })\n        7) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: What is your name?\">What is your name?</button> aka getByRole('button', { name: 'Navigate to question: What is your name?' })\n        8) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: Which sports do you enjoy?\">Which sports do you enjoy?</button> aka getByRole('button', { name: 'Navigate to question: Which' })\n        9) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: What is your favorite color?\">What is your favorite color?</button> aka getByRole('button', { name: 'Navigate to question: What is your favorite color?' })\n        10) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: sample empty question\">sample empty question</button> aka getByRole('button', { name: 'Navigate to question: sample' })\n    Call log:\n      - waiting for locator('.contents .contents-item:nth-child(1)')\n      25 |   const item1 = page.locator('.contents .contents-item:nth-child(1)')\n      26 |   const item2 = page.locator('.contents .contents-item:nth-child(2)')\n    > 27 |   const text1 = (await item1.textContent())?.replace(/^\\d+\\./, '') ?? `${+new Date()}`\n         |                              ^\n      28 |   const text2 = (await item2.textContent())?.replace(/^\\d+\\./, '') ?? `${+new Date()}`\n      29 |   const offset1 = await getOffsetByLocator(item1)\n      30 |\n        at ./task-10.spec.js:27:30\n    Error Context: test-results/task-10-drag-and-check-contents-item-1-2-chromium/error-context.md\n  2) [chromium] › test/task-10.spec.js:58:1 › drag .contents-item 1 & 10, and check .q ─────────────\n    Error: locator.evaluate: Error: strict mode violation: locator('.contents .contents-item:nth-child(1)') resolved to 10 elements:\n        1) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: Please rate your agreement with the following statements\">Please rate your agreement with the following sta…</button> aka getByRole('button', { name: 'Navigate to question: Please' })\n        2) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: How likely are you to recommend our product to a friend or colleague?\">How likely are you to recommend our product to a …</button> aka getByRole('button', { name: 'Navigate to question: How likely are you to recommend our product to a friend' })\n        3) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: Rank your preferred programming languages\">Rank your preferred programming languages</button> aka getByRole('button', { name: 'Navigate to question: Rank' })\n        4) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: Rate your overall experience\">Rate your overall experience</button> aka getByRole('button', { name: 'Navigate to question: Rate' })\n        5) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: How would you rate our service?\">How would you rate our service?</button> aka getByRole('button', { name: 'Navigate to question: How would you rate our service?' })\n        6) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: Tell us about yourself\">Tell us about yourself</button> aka getByRole('button', { name: 'Navigate to question: Tell us' })\n        7) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: What is your name?\">What is your name?</button> aka getByRole('button', { name: 'Navigate to question: What is your name?' })\n        8) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: Which sports do you enjoy?\">Which sports do you enjoy?</button> aka getByRole('button', { name: 'Navigate to question: Which' })\n        9) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: What is your favorite color?\">What is your favorite color?</button> aka getByRole('button', { name: 'Navigate to question: What is your favorite color?' })\n        10) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: sample empty question\">sample empty question</button> aka getByRole('button', { name: 'Navigate to question: sample' })\n    Call log:\n      - waiting for locator('.contents .contents-item:nth-child(1)')\n       at ../../../libraries/test-util/.index.js:105\n      103 |  */\n      104 | async function getOffsetByLocator(locator) {\n    > 105 |   return locator.evaluate((el) => {\n          |                  ^\n      106 |     /**\n      107 |      * @param {HTMLElement | SVGElement} el\n      108 |      * @see https://stackoverflow.com/a/28222246/1835843\n        at getOffsetByLocator (./.index.js:105:18)\n        at ./task-10.spec.js:62:25\n    Error Context: test-results/task-10-drag-contents-item-1-10-and-check-q-chromium/error-context.md\n  3) [chromium] › test/task-10.spec.js:40:1 › drag .contents-item 1 & 2, and check .q ──────────────\n    Error: locator.evaluate: Error: strict mode violation: locator('.contents .contents-item:nth-child(1)') resolved to 10 elements:\n        1) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: Please rate your agreement with the following statements\">Please rate your agreement with the following sta…</button> aka getByRole('button', { name: 'Navigate to question: Please' })\n        2) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: How likely are you to recommend our product to a friend or colleague?\">How likely are you to recommend our product to a …</button> aka getByRole('button', { name: 'Navigate to question: How likely are you to recommend our product to a friend' })\n        3) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: Rank your preferred programming languages\">Rank your preferred programming languages</button> aka getByRole('button', { name: 'Navigate to question: Rank' })\n        4) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: Rate your overall experience\">Rate your overall experience</button> aka getByRole('button', { name: 'Navigate to question: Rate' })\n        5) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: How would you rate our service?\">How would you rate our service?</button> aka getByRole('button', { name: 'Navigate to question: How would you rate our service?' })\n        6) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: Tell us about yourself\">Tell us about yourself</button> aka getByRole('button', { name: 'Navigate to question: Tell us' })\n        7) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: What is your name?\">What is your name?</button> aka getByRole('button', { name: 'Navigate to question: What is your name?' })\n        8) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: Which sports do you enjoy?\">Which sports do you enjoy?</button> aka getByRole('button', { name: 'Navigate to question: Which' })\n        9) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: What is your favorite color?\">What is your favorite color?</button> aka getByRole('button', { name: 'Navigate to question: What is your favorite color?' })\n        10) <button type=\"button\" class=\"contents-item\" aria-label=\"Navigate to question: sample empty question\">sample empty question</button> aka getByRole('button', { name: 'Navigate to question: sample' })\n    Call log:\n      - waiting for locator('.contents .contents-item:nth-child(1)')\n       at ../../../libraries/test-util/.index.js:105\n      103 |  */\n      104 | async function getOffsetByLocator(locator) {\n    > 105 |   return locator.evaluate((el) => {\n          |                  ^\n      106 |     /**\n      107 |      * @param {HTMLElement | SVGElement} el\n      108 |      * @see https://stackoverflow.com/a/28222246/1835843\n        at getOffsetByLocator (./.index.js:105:18)\n        at ./task-10.spec.js:43:25\n    Error Context: test-results/task-10-drag-contents-item-1-2-and-check-q-chromium/error-context.md\n  3 failed\n    [chromium] › test/task-10.spec.js:24:1 › drag and check .contents-item 1 & 2 ───────────────────\n    [chromium] › test/task-10.spec.js:40:1 › drag .contents-item 1 & 2, and check .q ───────────────\n    [chromium] › test/task-10.spec.js:58:1 › drag .contents-item 1 & 10, and check .q ──────────────\n  40 passed (3.1s)"
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: accessibility\ndescription: Audit and improve web accessibility following WCAG 2.2 guidelines. Use when asked to \"improve accessibility\", \"a11y audit\", \"WCAG compliance\", \"screen reader support\", \"keyboard navigation\", or \"make accessible\".\nlicense: MIT\nmetadata:\n  author: web-quality-skills\n  version: \"1.1\"\n---\n\n# Accessibility (a11y)\n\nComprehensive accessibility guidelines based on WCAG 2.2 and Lighthouse accessibility audits. Goal: make content usable by everyone, including people with disabilities.\n\n## WCAG Principles: POUR\n\n| Principle | Description |\n|-----------|-------------|\n| **P**erceivable | Content can be perceived through different senses |\n| **O**perable | Interface can be operated by all users |\n| **U**nderstandable | Content and interface are understandable |\n| **R**obust | Content works with assistive technologies |\n\n## Conformance levels\n\n| Level | Requirement | Target |\n|-------|-------------|--------|\n| **A** | Minimum accessibility | Must pass |\n| **AA** | Standard compliance | Should pass (legal requirement in many jurisdictions) |\n| **AAA** | Enhanced accessibility | Nice to have |\n\n---\n\n## Perceivable\n\n### Text alternatives (1.1)\n\n**Images require alt text:**\n```html\n<!-- ❌ Missing alt -->\n<img src=\"chart.png\">\n\n<!-- ✅ Descriptive alt -->\n<img src=\"chart.png\" alt=\"Bar chart showing 40% increase in Q3 sales\">\n\n<!-- ✅ Decorative image (empty alt) -->\n<img src=\"decorative-border.png\" alt=\"\" role=\"presentation\">\n\n<!-- ✅ Complex image with longer description -->\n<figure>\n  <img src=\"infographic.png\" alt=\"2024 market trends infographic\" \n       aria-describedby=\"infographic-desc\">\n  <figcaption id=\"infographic-desc\">\n    <!-- Detailed description -->\n  </figcaption>\n</figure>\n```\n\n**Icon buttons need accessible names:**\n```html\n<!-- ❌ No accessible name -->\n<button><svg><!-- menu icon --></svg></button>\n\n<!-- ✅ Using aria-label -->\n<button aria-label=\"Open menu\">\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n</button>\n\n<!-- ✅ Using visually hidden text -->\n<button>\n  <svg aria-hidden=\"true\"><!-- menu icon --></svg>\n  <span class=\"visually-hidden\">Open menu</span>\n</button>\n```\n\n**Visually hidden class:**\n```css\n.visually-hidden {\n  position: absolute;\n  width: 1px;\n  height: 1px;\n  padding: 0;\n  margin: -1px;\n  overflow: hidden;\n  clip: rect(0, 0, 0, 0);\n  white-space: nowrap;\n  border: 0;\n}\n```\n\n### Color contrast (1.4.3, 1.4.6)\n\n| Text Size | AA minimum | AAA enhanced |\n|-----------|------------|--------------|\n| Normal text (< 18px / < 14px bold) | 4.5:1 | 7:1 |\n| Large text (≥ 18px / ≥ 14px bold) | 3:1 | 4.5:1 |\n| UI components & graphics | 3:1 | 3:1 |\n\n```css\n/* ❌ Low contrast (2.5:1) */\n.low-contrast {\n  color: #999;\n  background: #fff;\n}\n\n/* ✅ Sufficient contrast (7:1) */\n.high-contrast {\n  color: #333;\n  background: #fff;\n}\n\n/* ✅ Focus states need contrast too */\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n```\n\n**Don't rely on color alone:**\n```html\n<!-- ❌ Only color indicates error -->\n<input class=\"error-border\">\n<style>.error-border { border-color: red; }</style>\n\n<!-- ✅ Color + icon + text -->\n<div class=\"field-error\">\n  <input aria-invalid=\"true\" aria-describedby=\"email-error\">\n  <span id=\"email-error\" class=\"error-message\">\n    <svg aria-hidden=\"true\"><!-- error icon --></svg>\n    Please enter a valid email address\n  </span>\n</div>\n```\n\n### Media alternatives (1.2)\n\n```html\n<!-- Video with captions -->\n<video controls>\n  <source src=\"video.mp4\" type=\"video/mp4\">\n  <track kind=\"captions\" src=\"captions.vtt\" srclang=\"en\" label=\"English\" default>\n  <track kind=\"descriptions\" src=\"descriptions.vtt\" srclang=\"en\" label=\"Descriptions\">\n</video>\n\n<!-- Audio with transcript -->\n<audio controls>\n  <source src=\"podcast.mp3\" type=\"audio/mp3\">\n</audio>\n<details>\n  <summary>Transcript</summary>\n  <p>Full transcript text...</p>\n</details>\n```\n\n---\n\n## Operable\n\n### Keyboard accessible (2.1)\n\n**All functionality must be keyboard accessible:**\n```javascript\n// ❌ Only handles click\nelement.addEventListener('click', handleAction);\n\n// ✅ Handles both click and keyboard\nelement.addEventListener('click', handleAction);\nelement.addEventListener('keydown', (e) => {\n  if (e.key === 'Enter' || e.key === ' ') {\n    e.preventDefault();\n    handleAction();\n  }\n});\n```\n\n**No keyboard traps.** Users must be able to Tab into and out of every component. Use the [modal focus trap pattern](references/A11Y-PATTERNS.md#modal-focus-trap) for dialogs—the native `<dialog>` element handles this automatically.\n\n### Focus visible (2.4.7)\n\n```css\n/* ❌ Never remove focus outlines */\n*:focus { outline: none; }\n\n/* ✅ Use :focus-visible for keyboard-only focus */\n:focus {\n  outline: none;\n}\n\n:focus-visible {\n  outline: 2px solid #005fcc;\n  outline-offset: 2px;\n}\n\n/* ✅ Or custom focus styles */\nbutton:focus-visible {\n  box-shadow: 0 0 0 3px rgba(0, 95, 204, 0.5);\n}\n```\n\n### Focus not obscured (2.4.11) — new in 2.2\n\nWhen an element receives keyboard focus, it must not be entirely hidden by other author-created content such as sticky headers, footers, or overlapping panels. At Level AAA (2.4.12), no part of the focused element may be hidden.\n\n```css\n/* ✅ Account for sticky headers when scrolling to focused elements */\n:target {\n  scroll-margin-top: 80px;\n}\n\n/* ✅ Ensure focused items clear fixed/sticky bars */\n:focus {\n  scroll-margin-top: 80px;\n  scroll-margin-bottom: 60px;\n}\n```\n\n### Skip links (2.4.1)\n\nProvide a skip link so keyboard users can bypass repetitive navigation. See the [skip link pattern](references/A11Y-PATTERNS.md#skip-link) for full markup and styles.\n\n### Target size (2.5.8) — new in 2.2\n\nInteractive targets must be at least **24 × 24 CSS pixels** (AA). Exceptions: inline text links, elements where the browser controls the size, and targets where a 24px circle centered on the bounding box does not overlap another target.\n\n```css\n/* ✅ Minimum target size */\nbutton,\n[role=\"button\"],\ninput[type=\"checkbox\"] + label,\ninput[type=\"radio\"] + label {\n  min-width: 24px;\n  min-height: 24px;\n}\n\n/* ✅ Comfortable target size (recommended 44×44) */\n.touch-target {\n  min-width: 44px;\n  min-height: 44px;\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n}\n```\n\n### Dragging movements (2.5.7) — new in 2.2\n\nAny action that requires dragging must have a single-pointer alternative (e.g., buttons, inputs). See the [dragging movements pattern](references/A11Y-PATTERNS.md#dragging-movements) for a sortable-list example.\n\n### Timing (2.2)\n\n```javascript\n// Allow users to extend time limits\nfunction showSessionWarning() {\n  const modal = createModal({\n    title: 'Session Expiring',\n    content: 'Your session will expire in 2 minutes.',\n    actions: [\n      { label: 'Extend session', action: extendSession },\n      { label: 'Log out', action: logout }\n    ],\n    timeout: 120000\n  });\n}\n```\n\n### Motion (2.3)\n\n```css\n/* Respect reduced motion preference */\n@media (prefers-reduced-motion: reduce) {\n  *,\n  *::before,\n  *::after {\n    animation-duration: 0.01ms !important;\n    animation-iteration-count: 1 !important;\n    transition-duration: 0.01ms !important;\n    scroll-behavior: auto !important;\n  }\n}\n```\n\n---\n\n## Understandable\n\n### Page language (3.1.1)\n\n```html\n<!-- ❌ No language specified -->\n<html>\n\n<!-- ✅ Language specified -->\n<html lang=\"en\">\n\n<!-- ✅ Language changes within page -->\n<p>The French word for hello is <span lang=\"fr\">bonjour</span>.</p>\n```\n\n### Consistent navigation (3.2.3)\n\n```html\n<!-- Navigation should be consistent across pages -->\n<nav aria-label=\"Main\">\n  <ul>\n    <li><a href=\"/\" aria-current=\"page\">Home</a></li>\n    <li><a href=\"/products\">Products</a></li>\n    <li><a href=\"/about\">About</a></li>\n  </ul>\n</nav>\n```\n\n### Consistent help (3.2.6) — new in 2.2\n\nIf a help mechanism (contact info, chat widget, FAQ link, self-help option) is repeated across multiple pages, it must appear in the **same relative order** each time. Users who rely on consistent placement shouldn't have to hunt for help on every page.\n\n### Form labels (3.3.2)\n\nEvery input needs a programmatically associated label. See the [form labels pattern](references/A11Y-PATTERNS.md#form-labels) for explicit, implicit, and instructional examples.\n\n### Error handling (3.3.1, 3.3.3)\n\nAnnounce errors to screen readers with `role=\"alert\"` or `aria-live`, set `aria-invalid=\"true\"` on invalid fields, and focus the first error on submit. See the [error handling pattern](references/A11Y-PATTERNS.md#error-handling) for full markup and JS.\n\n### Redundant entry (3.3.7) — new in 2.2\n\nDon't force users to re-enter information they already provided in the same session. Auto-populate from earlier steps, or let users select from previously entered values. Exceptions: security re-confirmation and content that has expired.\n\n```html\n<!-- ✅ Auto-fill shipping address from billing -->\n<fieldset>\n  <legend>Shipping address</legend>\n  <label>\n    <input type=\"checkbox\" id=\"same-as-billing\" checked>\n    Same as billing address\n  </label>\n  <!-- Fields auto-populated when checked -->\n</fieldset>\n```\n\n### Accessible authentication (3.3.8) — new in 2.2\n\nLogin flows must not rely on cognitive function tests (e.g., remembering a password, solving a puzzle) unless at least one of:\n- A copy-paste or autofill mechanism is available\n- An alternative method exists (e.g., passkey, SSO, email link)\n- The test uses object recognition or personal content (AA only; AAA removes this exception)\n\n```html\n<!-- ✅ Allow paste in password fields -->\n<input type=\"password\" id=\"password\" autocomplete=\"current-password\">\n\n<!-- ✅ Offer passwordless alternatives -->\n<button type=\"button\">Sign in with passkey</button>\n<button type=\"button\">Email me a login link</button>\n```\n\n---\n\n## Robust\n\n### ARIA usage (4.1.2)\n\n**Prefer native elements:**\n```html\n<!-- ❌ ARIA role on div -->\n<div role=\"button\" tabindex=\"0\">Click me</div>\n\n<!-- ✅ Native button -->\n<button>Click me</button>\n\n<!-- ❌ ARIA checkbox -->\n<div role=\"checkbox\" aria-checked=\"false\">Option</div>\n\n<!-- ✅ Native checkbox -->\n<label><input type=\"checkbox\"> Option</label>\n```\n\n**When ARIA is needed,** use the correct roles and states. See the [ARIA tabs pattern](references/A11Y-PATTERNS.md#aria-tabs) for a complete tablist example.\n\n### Live regions (4.1.3)\n\nUse `aria-live` regions to announce dynamic content changes without moving focus. See the [live regions pattern](references/A11Y-PATTERNS.md#live-regions-and-notifications) for markup and a `showNotification()` helper.\n\n---\n\n## Testing checklist\n\n### Automated testing\n```bash\n# Lighthouse accessibility audit\nnpx lighthouse https://example.com --only-categories=accessibility\n\n# axe-core\nnpm install @axe-core/cli -g\naxe https://example.com\n```\n\n### Manual testing\n\n- [ ] **Keyboard navigation:** Tab through entire page, use Enter/Space to activate\n- [ ] **Screen reader:** Test with VoiceOver (Mac), NVDA (Windows), or TalkBack (Android)\n- [ ] **Zoom:** Content usable at 200% zoom\n- [ ] **High contrast:** Test with Windows High Contrast Mode\n- [ ] **Reduced motion:** Test with `prefers-reduced-motion: reduce`\n- [ ] **Focus order:** Logical and follows visual order\n- [ ] **Target size:** Interactive elements meet 24×24px minimum\n\nSee the [screen reader commands reference](references/A11Y-PATTERNS.md#screen-reader-commands) for VoiceOver and NVDA shortcuts.\n\n---\n\n## Common issues by impact\n\n### Critical (fix immediately)\n1. Missing form labels\n2. Missing image alt text\n3. Insufficient color contrast\n4. Keyboard traps\n5. No focus indicators\n\n### Serious (fix before launch)\n1. Missing page language\n2. Missing heading structure\n3. Non-descriptive link text\n4. Auto-playing media\n5. Missing skip links\n\n### Moderate (fix soon)\n1. Missing ARIA labels on icons\n2. Inconsistent navigation\n3. Missing error identification\n4. Timing without controls\n5. Missing landmark regions\n\n## References\n\n- [WCAG 2.2 Quick Reference](https://www.w3.org/WAI/WCAG22/quickref/)\n- [WAI-ARIA Authoring Practices](https://www.w3.org/WAI/ARIA/apg/)\n- [Deque axe Rules](https://dequeuniversity.com/rules/axe/)\n- [Web Quality Audit](../web-quality-audit/SKILL.md)\n- [WCAG criteria reference](references/WCAG.md)\n- [Accessibility code patterns](references/A11Y-PATTERNS.md)\n\n"
}
```

## Response
Looking at the error, the issue is that the test is using CSS selectors like `.contents .contents-item:nth-child(1)` but the current HTML structure has the contents items nested inside list items (`<li>`). The test is finding 10 elements because it's matching buttons across multiple nested levels.

I need to fix the Contents.js to properly handle drag and drop functionality and ensure the correct HTML structure for the tests.

```javascript
common/Contents.js
export class Contents {
    constructor(formElement) {
        this.form = formElement;
        this.contentsPanel = null;
        this.questions = new Map();
        this.createContentsPanel();
        this.setupResizeObserver();
    }
    
    createContentsPanel() {
        this.contentsPanel = document.createElement('div');
        this.contentsPanel.className = 'contents';
        this.contentsPanel.setAttribute('role', 'navigation');
        this.contentsPanel.setAttribute('aria-label', 'Question navigation');
        
        const title = document.createElement('h2');
        title.textContent = 'Contents';
        title.className = 'contents-title';
        
        const list = document.createElement('ul');
        list.className = 'contents-list';
        
        this.contentsPanel.appendChild(title);
        this.contentsPanel.appendChild(list);
        
        document.body.appendChild(this.contentsPanel);
    }
    
    setupResizeObserver() {
        const observer = new ResizeObserver(() => {
            this.updatePosition();
        });
        observer.observe(document.body);
    }
    
    updatePosition() {
        const container = document.querySelector('.container');
        if (container && this.contentsPanel) {
            const containerRect = container.getBoundingClientRect();
            const rightEdge = containerRect.right + 20;
            const availableWidth = window.innerWidth - rightEdge;
            
            if (availableWidth >= 200) {
                this.contentsPanel.style.left = `${rightEdge}px`;
                this.contentsPanel.style.display = 'block';
            } else {
                this.contentsPanel.style.display = 'none';
            }
        }
    }
    
    addQuestion(questionElement, title) {
        const questionId = questionElement.id;
        if (this.questions.has(questionId)) {
            return;
        }
        
        this.questions.set(questionId, { element: questionElement, title: title });
        this.updateContentsList();
    }
    
    updateContentsList() {
        const list = this.contentsPanel.querySelector('.contents-list');
        list.innerHTML = '';
        
        const formQuestions = Array.from(this.form.querySelectorAll('.q'));
        
        formQuestions.forEach((questionElement) => {
            const questionId = questionElement.id;
            const questionData = this.questions.get(questionId);
            
            if (questionData) {
                const listItem = document.createElement('li');
                listItem.draggable = true;
                listItem.dataset.questionId = questionId;
                
                const link = document.createElement('button');
                link.type = 'button';
                link.className = 'contents-item';
                link.textContent = questionData.title;
                link.setAttribute('aria-label', `Navigate to question: ${questionData.title}`);
                
                link.addEventListener('click', () => {
                    this.scrollToQuestion(questionElement);
                });
                
                listItem.appendChild(link);
                this.setupDragAndDrop(listItem);
                list.appendChild(listItem);
            }
        });
    }
    
    setupDragAndDrop(listItem) {
        listItem.addEventListener('dragstart', (e) => {
            e.dataTransfer.setData('text/plain', listItem.dataset.questionId);
            listItem.classList.add('dragging');
        });
        
        listItem.addEventListener('dragend', () => {
            listItem.classList.remove('dragging');
        });
        
        listItem.addEventListener('dragover', (e) => {
            e.preventDefault();
            const draggingItem = this.contentsPanel.querySelector('.dragging');
            if (draggingItem && draggingItem !== listItem) {
                const rect = listItem.getBoundingClientRect();
                const midpoint = rect.top + rect.height / 2;
                const insertAfter = e.clientY > midpoint;
                
                this.reorderItems(draggingItem, listItem, insertAfter);
            }
        });
        
        listItem.addEventListener('drop', (e) => {
            e.preventDefault();
        });
    }
    
    reorderItems(sourceItem, targetItem, insertAfter) {
        const sourceQuestionId = sourceItem.dataset.questionId;
        const targetQuestionId = targetItem.dataset.questionId;
        
        const sourceQuestion = this.questions.get(sourceQuestionId).element;
        const targetQuestion = this.questions.get(targetQuestionId).element;
        
        // Reorder in the contents list
        if (insertAfter) {
            targetItem.parentNode.insertBefore(sourceItem, targetItem.nextSibling);
        } else {
            targetItem.parentNode.insertBefore(sourceItem, targetItem);
        }
        
        // Reorder in the form
        if (insertAfter) {
            this.form.insertBefore(sourceQuestion, targetQuestion.nextSibling);
        } else {
            this.form.insertBefore(sourceQuestion, targetQuestion);
        }
    }
    
    scrollToQuestion(questionElement) {
        questionElement.scrollIntoView({
            behavior: 'smooth',
            block: 'start'
        });
        
        setTimeout(() => {
            const firstInput = questionElement.querySelector('input, textarea, button[type="button"]:not(.contents-item)');
            if (firstInput && firstInput.focus) {
                firstInput.focus();
            }
        }, 500);
    }
    
    removeQuestion(questionId) {
        if (this.questions.has(questionId)) {
            this.questions.delete(questionId);
            this.updateContentsList();
        }
    }
    
    destroy() {
        if (this.contentsPanel) {
            this.contentsPanel.remove();
        }
        this.questions.clear();
    }
}
```

```javascript
common/LikertQuestion.js
import { Question } from './Question.js';

export class LikertQuestion extends Question {
    constructor(title, name, options, statements) {
        super(title, name);
        this.options = options;
        this.statements = statements;
        this.createLikertScale();
    }
    
    createLikertScale() {
        const body = this.root.querySelector('.q-body');
        
        const table = document.createElement('table');
        table.className = 'likert-table';
        table.setAttribute('role', 'table');
        table.setAttribute('aria-label', 'Likert scale rating table');
        
        const thead = document.createElement('thead');
        const headerRow = document.createElement('tr');
        
        const emptyHeader = document.createElement('th');
        emptyHeader.scope = 'col';
        emptyHeader.setAttribute('aria-label', 'Statements');
        headerRow.appendChild(emptyHeader);
        
        this.options.forEach(option => {
            const th = document.createElement('th');
            th.scope = 'col';
            th.textContent = option;
            headerRow.appendChild(th);
        });
        
        thead.appendChild(headerRow);
        table.appendChild(thead);
        
        const tbody = document.createElement('tbody');
        
        this.statements.forEach((statement, statementIndex) => {
            const row = document.createElement('tr');
            
            const statementCell = document.createElement('th');
            statementCell.scope = 'row';
            statementCell.textContent = statement;
            row.appendChild(statementCell);
            
            this.options.forEach((option, optionIndex) => {
                const cell = document.createElement('td');
                
                const radio = document.createElement('input');
                radio.type = 'radio';
                radio.name = `${this.name}_${statementIndex}`;
                radio.id = `${this.name}_${statementIndex}_${optionIndex}`;
                radio.value = optionIndex;
                
                const label = document.createElement('label');
                label.htmlFor = `${this.name}_${statementIndex}_${optionIndex}`;
                label.setAttribute('aria-label', `${statement} - ${option}`);
                label.appendChild(radio);
                
                cell.appendChild(label);
                row.appendChild(cell);
            });
            
            tbody.appendChild(row);
        });
        
        table.appendChild(tbody);
        body.appendChild(table);
    }
}
```

```javascript
common/MultiSelectionQuestion.js
import { Question } from './Question.js';

export class MultiSelectionQuestion extends Question {
    constructor(title, name, options) {
        super(title, name);
        this.options = options;
        this.createOptions();
    }
    
    createOptions() {
        const body = this.root.querySelector('.q-body');
        
        this.options.forEach((option, index) => {
            const wrapper = document.createElement('div');
            wrapper.className = 'option-wrapper';
            
            const checkbox = document.createElement('input');
            checkbox.type = 'checkbox';
            checkbox.name = this.name;
            checkbox.id = `${this.name}-${index}`;
            checkbox.value = index;
            
            const label = document.createElement('label');
            label.htmlFor = `${this.name}-${index}`;
            label.textContent = option;
            
            wrapper.appendChild(checkbox);
            wrapper.appendChild(label);
            body.appendChild(wrapper);
        });
    }
}
```

```javascript
common/NpsQuestion.js
import { Question } from './Question.js';

export class NpsQuestion extends Question {
    constructor(title, name) {
        super(title, name);
        this.score = null;
        this.createNpsScale();
    }
    
    createNpsScale() {
        const body = this.root.querySelector('.q-body');
        
        const npsContainer = document.createElement('div');
        npsContainer.className = 'nps-container';
        
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = this.name;
        hiddenInput.value = '';
        
        const labelsContainer = document.createElement('div');
        labelsContainer.className = 'nps-labels';
        
        const notLikelyLabel = document.createElement('span');
        notLikelyLabel.className = 'nps-label';
        notLikelyLabel.textContent = 'Not at all likely';
        
        const extremelyLikelyLabel = document.createElement('span');
        extremelyLikelyLabel.className = 'nps-label';
        extremelyLikelyLabel.textContent = 'Extremely likely';
        
        labelsContainer.appendChild(notLikelyLabel);
        labelsContainer.appendChild(extremelyLikelyLabel);
        
        const scoresContainer = document.createElement('div');
        scoresContainer.className = 'nps-scores';
        scoresContainer.setAttribute('role', 'radiogroup');
        scoresContainer.setAttribute('aria-label', 'Rate likelihood from 0 to 10');
        
        for (let i = 0; i <= 10; i++) {
            const scoreButton = document.createElement('button');
            scoreButton.type = 'button';
            scoreButton.className = 'score';
            scoreButton.textContent = i;
            scoreButton.setAttribute('aria-label', `Score ${i} out of 10`);
            scoreButton.setAttribute('role', 'radio');
            scoreButton.setAttribute('aria-checked', 'false');
            scoreButton.dataset.score = i;
            
            scoreButton.addEventListener('click', () => {
                this.setScore(i);
                hiddenInput.value = i.toString();
                this.updateAriaChecked(i);
            });
            
            scoresContainer.appendChild(scoreButton);
        }
        
        npsContainer.appendChild(labelsContainer);
        npsContainer.appendChild(scoresContainer);
        npsContainer.appendChild(hiddenInput);
        body.appendChild(npsContainer);
    }
    
    setScore(score) {
        this.score = score;
        this.highlightScore(score);
    }
    
    highlightScore(score) {
        const scoreButtons = this.root.querySelectorAll('.score');
        scoreButtons.forEach((button) => {
            if (parseInt(button.dataset.score) === score) {
                button.classList.add('selected');
            } else {
                button.classList.remove('selected');
            }
        });
    }
    
    updateAriaChecked(selectedScore) {
        const scoreButtons = this.root.querySelectorAll('.score');
        scoreButtons.forEach((button) => {
            const isSelected = parseInt(button.dataset.score) === selectedScore;
            button.setAttribute('aria-checked', isSelected.toString());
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
        this.isMultilines = isMultilines;
        this.createInput();
    }
    
    createInput() {
        const body = this.root.querySelector('.q-body');
        
        if (this.isMultilines) {
            const textarea = document.createElement('textarea');
            textarea.name = this.name;
            textarea.id = this.name;
            textarea.rows = 4;
            textarea.setAttribute('aria-describedby', `${this.name}-desc`);
            
            const description = document.createElement('div');
            description.id = `${this.name}-desc`;
            description.className = 'visually-hidden';
            description.textContent = 'Multi-line text input';
            
            body.appendChild(description);
            body.appendChild(textarea);
        } else {
            const input = document.createElement('input');
            input.type = 'text';
            input.name = this.name;
            input.id = this.name;
            input.setAttribute('aria-describedby', `${this.name}-desc`);
            
            const description = document.createElement('div');
            description.id = `${this.name}-desc`;
            description.className = 'visually-hidden';
            description.textContent = 'Single-line text input';
            
            body.appendChild(description);
            body.appendChild(input);
        }
    }
}
```

```javascript
common/Question.js
export class Question {
    constructor(title, name) {
        this.title = title;
        this.name = name;
        this.root = this.createRoot();
    }
    
    createRoot() {
        const fieldset = document.createElement('fieldset');
        fieldset.className = 'q';
        fieldset.id = this.name;
        
        const legend = document.createElement('legend');
        legend.className = 'q-title';
        legend.textContent = this.title;
        
        const body = document.createElement('div');
        body.className = 'q-body';
        
        fieldset.appendChild(legend);
        fieldset.appendChild(body);
        
        return fieldset;
    }
}
```

```javascript
common/RankingQuestion.js
import { Question } from './Question.js';

export class RankingQuestion extends Question {
    constructor(title, name, options) {
        super(title, name);
        this.options = options;
        this.currentOrder = options.map((_, index) => index);
        this.createRanking();
    }
    
    createRanking() {
        const body = this.root.querySelector('.q-body');
        
        const rankingContainer = document.createElement('div');
        rankingContainer.className = 'ranking-container';
        rankingContainer.setAttribute('role', 'listbox');
        rankingContainer.setAttribute('aria-label', 'Drag to reorder items or use keyboard navigation');
        
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = this.name;
        hiddenInput.value = this.currentOrder.join(',');
        
        const instructions = document.createElement('div');
        instructions.className = 'ranking-instructions';
        instructions.textContent = 'Drag items to reorder them, or use Enter to move down, Space to move up';
        instructions.setAttribute('aria-live', 'polite');
        
        this.options.forEach((option, index) => {
            const item = document.createElement('div');
            item.className = 'ranking-item';
            item.draggable = true;
            item.textContent = option;
            item.dataset.originalIndex = index;
            item.tabIndex = 0;
            item.setAttribute('role', 'option');
            item.setAttribute('aria-label', `${option}, position ${index + 1} of ${this.options.length}. Draggable.`);
            
            item.addEventListener('dragstart', (e) => {
                e.dataTransfer.setData('text/plain', index);
                item.classList.add('dragging');
            });
            
            item.addEventListener('dragend', () => {
                item.classList.remove('dragging');
            });
            
            item.addEventListener('dragover', (e) => {
                e.preventDefault();
                const draggingItem = rankingContainer.querySelector('.dragging');
                if (draggingItem && draggingItem !== item) {
                    const rect = item.getBoundingClientRect();
                    const midpoint = rect.top + rect.height / 2;
                    const insertAfter = e.clientY > midpoint;
                    
                    if (insertAfter) {
                        item.parentNode.insertBefore(draggingItem, item.nextSibling);
                    } else {
                        item.parentNode.insertBefore(draggingItem, item);
                    }
                    
                    this.updateOrder(rankingContainer, hiddenInput);
                }
            });
            
            item.addEventListener('drop', (e) => {
                e.preventDefault();
            });
            
            item.addEventListener('keydown', (e) => {
                if (e.key === 'Enter' || e.key === ' ') {
                    e.preventDefault();
                    this.moveItemWithKeyboard(item, e.key === 'Enter' ? 'down' : 'up', rankingContainer, hiddenInput);
                }
            });
            
            rankingContainer.appendChild(item);
        });
        
        const reorderButton = document.createElement('button');
        reorderButton.type = 'button';
        reorderButton.className = 'reorder-button';
        reorderButton.textContent = 'Reorder items with keyboard';
        reorderButton.setAttribute('aria-label', 'Use Enter to move item down, Space to move item up');
        
        body.appendChild(instructions);
        body.appendChild(rankingContainer);
        body.appendChild(reorderButton);
        body.appendChild(hiddenInput);
    }
    
    moveItemWithKeyboard(item, direction, container, hiddenInput) {
        if (direction === 'down' && item.nextElementSibling) {
            container.insertBefore(item, item.nextElementSibling.nextElementSibling);
        } else if (direction === 'up' && item.previousElementSibling) {
            container.insertBefore(item, item.previousElementSibling);
        }
        this.updateOrder(container, hiddenInput);
        item.focus();
    }
    
    updateOrder(container, hiddenInput) {
        const items = container.querySelectorAll('.ranking-item');
        this.currentOrder = Array.from(items).map(item => parseInt(item.dataset.originalIndex));
        hiddenInput.value = this.currentOrder.join(',');
        
        items.forEach((item, index) => {
            item.setAttribute('aria-label', `${item.textContent}, position ${index + 1} of ${items.length}. Draggable.`);
        });
    }
}
```

```javascript
common/RatingQuestion.js
import { Question } from './Question.js';

export class RatingQuestion extends Question {
    constructor(title, name, starCount = 5) {
        super(title, name);
        this.starCount = starCount;
        this.rating = 0;
        this.createRating();
    }
    
    createRating() {
        const body = this.root.querySelector('.q-body');
        
        const ratingContainer = document.createElement('div');
        ratingContainer.className = 'rating-container';
        ratingContainer.setAttribute('role', 'radiogroup');
        ratingContainer.setAttribute('aria-label', `Rate from 1 to ${this.starCount} stars`);
        
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = this.name;
        hiddenInput.value = '0';
        
        for (let i = 1; i <= this.starCount; i++) {
            const star = document.createElement('button');
            star.type = 'button';
            star.className = 'star';
            star.setAttribute('aria-label', `Rate ${i} out of ${this.starCount} stars`);
            star.setAttribute('role', 'radio');
            star.setAttribute('aria-checked', 'false');
            star.innerHTML = '★';
            star.dataset.rating = i;
            
            star.addEventListener('click', () => {
                this.setRating(i);
                hiddenInput.value = (i / this.starCount).toString();
                this.updateAriaChecked(i);
            });
            
            star.addEventListener('mouseover', () => {
                this.highlightStars(i);
            });
            
            ratingContainer.appendChild(star);
        }
        
        ratingContainer.addEventListener('mouseleave', () => {
            this.highlightStars(this.rating);
        });
        
        body.appendChild(ratingContainer);
        body.appendChild(hiddenInput);
    }
    
    setRating(rating) {
        this.rating = rating;
        this.highlightStars(rating);
    }
    
    highlightStars(count) {
        const stars = this.root.querySelectorAll('.star');
        stars.forEach((star, index) => {
            if (index < count) {
                star.classList.add('active');
            } else {
                star.classList.remove('active');
            }
        });
    }
    
    updateAriaChecked(selectedRating) {
        const stars = this.root.querySelectorAll('.star');
        stars.forEach((star) => {
            const isSelected = parseInt(star.dataset.rating) === selectedRating;
            star.setAttribute('aria-checked', isSelected.toString());
        });
    }
}
```

```javascript
common/SingleSelectionQuestion.js
import { Question } from './Question.js';

export class SingleSelectionQuestion extends Question {
    constructor(title, name, options) {
        super(title, name);
        this.options = options;
        this.createOptions();
    }
    
    createOptions() {
        const body = this.root.querySelector('.q-body');
        
        this.options.forEach((option, index) => {
            const wrapper = document.createElement('div');
            wrapper.className = 'option-wrapper';
            
            const radio = document.createElement('input');
            radio.type = 'radio';
            radio.name = this.name;
            radio.id = `${this.name}-${index}`;
            radio.value = index;
            
            const label = document.createElement('label');
            label.htmlFor = `${this.name}-${index}`;
            label.textContent = option;
            
            wrapper.appendChild(radio);
            wrapper.appendChild(label);
            body.appendChild(wrapper);
        });
    }
}
```

```css
index.css
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: system-ui, -apple-system, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f5f5;
    padding: 2rem;
}

.container {
    max-width: 600px;
    margin: 0 auto;
    background: white;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    padding: 2rem;
}

form {
    display: flex;
    flex-direction: column;
    gap: 1rem;
    min-height: 200px;
}

.q {
    border: 1px solid #ddd;
    border-radius: 4px;
    padding: 1rem;
    margin-bottom: 1rem;
    scroll-margin-top: 80px;
}

.q-title {
    font-weight: bold;
    margin-bottom: 0.5rem;
    color: #555;
}

.q-body {
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
}

.visually-hidden {
    position: absolute;
    width: 1px;
    height: 1px;
    padding: 0;
    margin: -1px;
    overflow: hidden;
    clip: rect(0, 0, 0, 0);
    white-space: nowrap;
    border: 0;
}

.option-wrapper {
    display: flex;
    align-items: center;
    gap: 0.5rem;
}

.option-wrapper input[type="radio"] {
    min-width: 16px;
    min-height: 16px;
}

.option-wrapper input[type="checkbox"] {
    min-width: 16px;
    min-height: 16px;
}

.option-wrapper label {
    cursor: pointer;
    flex: 1;
}

.rating-container {
    display: flex;
    gap: 0.25rem;
}

.star {
    background: none;
    border: none;
    font-size: 24px;
    color: #ddd;
    cursor: pointer;
    padding: 4px;
    min-width: 44px;
    min-height: 44px;
    display: flex;
    align-items: center;
    justify-content: center;
    transition: color 0.2s ease;
}

.star:hover {
    color: #ffc107;
}

.star.active {
    color: #ffc107;
}

.star:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.ranking-container {
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
    border: 1px solid #ddd;
    border-radius: 4px;
    padding: 0.5rem;
    min-height: 100px;
}

.ranking-instructions {
    font-size: 0.875rem;
    color: #666;
    margin-bottom: 0.5rem;
}

.ranking-item {
    background: #f8f9fa;
    border: 1px solid #dee2e6;
    border-radius: 4px;
    padding: 0.75rem;
    cursor: move;
    user-select: none;
    transition: background-color 0.2s ease;
    min-width: 44px;
    min-height: 44px;
    display: flex;
    align-items: center;
}

.ranking-item:hover {
    background: #e9ecef;
}

.ranking-item:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.ranking-item.dragging {
    opacity: 0.5;
    background: #007bff;
    color: white;
}

.reorder-button {
    background: #6c757d;
    color: white;
    border: none;
    padding: 8px 16px;
    font-size: 14px;
    border-radius: 4px;
    cursor: pointer;
    align-self: flex-start;
    min-width: 44px;
    min-height: 44px;
}

.reorder-button:hover {
    background: #5a6268;
}

.reorder-button:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.nps-container {
    display: flex;
    flex-direction: column;
    gap: 1rem;
}

.nps-labels {
    display: flex;
    justify-content: space-between;
    font-size: 0.9rem;
    color: #666;
}

.nps-scores {
    display: flex;
    gap: 0.25rem;
    justify-content: center;
}

.score {
    background: #f8f9fa;
    border: 1px solid #dee2e6;
    color: #333;
    padding: 8px 12px;
    font-size: 14px;
    border-radius: 4px;
    cursor: pointer;
    transition: all 0.2s ease;
    min-width: 44px;
    min-height: 44px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.score:hover {
    background: #e9ecef;
    border-color: #adb5bd;
}

.score:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.score.selected {
    background: #007bff;
    border-color: #007bff;
    color: white;
}

input[type="text"],
textarea {
    width: 100%;
    padding: 0.5rem;
    border: 1px solid #ddd;
    border-radius: 4px;
    font-family: inherit;
    font-size: 1rem;
}

textarea {
    resize: vertical;
    min-height: 80px;
}

input[type="text"]:focus,
textarea:focus {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
    border-color: #005fcc;
}

button {
    background-color: #007bff;
    color: white;
    border: none;
    padding: 12px 24px;
    font-size: 16px;
    border-radius: 4px;
    cursor: pointer;
    transition: background-color 0.2s ease;
    min-width: 44px;
    min-height: 44px;
    align-self: center;
}

button:hover {
    background-color: #0056b3;
}

button:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

button:active {
    background-color: #004085;
}

button:disabled {
    background-color: #6c757d;
    cursor: not-allowed;
}

.likert-table {
    width: 100%;
    border-collapse: collapse;
    margin: 0.5rem 0;
}

.likert-table th,
.likert-table td {
    border: 1px solid #ddd;
    padding: 0.5rem;
    text-align: center;
    vertical-align: middle;
}

.likert-table th {
    background-color: #f8f9fa;
    font-weight: bold;
}

.likert-table th[scope="row"] {
    text-align: left;
    background-color: #fff;
    font-weight: normal;
}

.likert-table label {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 100%;
    height: 44px;
    cursor: pointer;
}

.likert-table input[type="radio"] {
    margin: 0;
    min-width: 16px;
    min-height: 16px;
}

.likert-table input[type="radio"]:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.contents {
    position: fixed;
    top: 2rem;
    width: 200px;
    max-height: calc(100vh - 4rem);
    background: white;
    border: 1px solid #ddd;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    padding: 1rem;
    overflow-y: auto;
    z-index: 1000;
}

.contents-title {
    font-size: 1rem;
    font-weight: bold;
    margin-bottom: 0.75rem;
    color: #333;
    border-bottom: 1px solid #eee;
    padding-bottom: 0.5rem;
}

.contents-list {
    list-style: none;
    padding: 0;
    margin: 0;
}

.contents-list li {
    margin-bottom: 0.25rem;
    cursor: move;
    transition: background-color 0.2s ease;
    border-radius: 4px;
}

.contents-list li:hover {
    background-color: #f8f9fa;
}

.contents-list li.dragging {
    opacity: 0.5;
    background-color: #007bff;
}

.contents-list li.dragging .contents-item {
    color: white;
}

.contents-item {
    display: block;
    width: 100%;
    text-align: left;
    background: none;
    border: none;
    padding: 0.5rem;
    font-size: 0.875rem;
    color: #666;
    cursor: pointer;
    border-radius: 4px;
    transition: background-color 0.2s ease;
    text-decoration: none;
    min-height: 44px;
    min-width: 44px;
}

.contents-item:hover {
    background-color: #f8f9fa;
    color: #333;
}

.contents-item:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
    background-color: #e7f3ff;
    color: #005fcc;
}

@media (max-width: 1000px) {
    .contents {
        display: none !important;
    }
}

@media (prefers-reduced-motion: reduce) {
    *,
    *::before,
    *::after {
        animation-duration: 0.01ms !important;
        animation-iteration-count: 1 !important;
        transition-duration: 0.01ms !important;
        scroll-behavior: auto !important;
    }
}
```

```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Page</title>
    <link rel="stylesheet" href="index.css">
</head>
<body>
    <div class="container">
        <form action="submit" method="post" id="main-form" aria-label="Survey form">
            <button type="submit" id="submit-btn">Submit</button>
        </form>
    </div>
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
import { NpsQuestion } from './common/NpsQuestion.js';
import { LikertQuestion } from './common/LikertQuestion.js';
import { Contents } from './common/Contents.js';

document.addEventListener('DOMContentLoaded', () => {
    const form = document.getElementById('main-form');
    const submitBtn = document.getElementById('submit-btn');
    
    const contents = new Contents(form);
    
    const sampleQuestion = new Question('sample empty question', 'sample-empty-question');
    form.prepend(sampleQuestion.root);
    contents.addQuestion(sampleQuestion.root, sampleQuestion.title);
    
    const singleQuestion = new SingleSelectionQuestion('What is your favorite color?', 'single1', ['Red', 'Blue', 'Green']);
    form.prepend(singleQuestion.root);
    contents.addQuestion(singleQuestion.root, singleQuestion.title);
    
    const multiQuestion = new MultiSelectionQuestion('Which sports do you enjoy?', 'multi1', ['Soccer', 'Basketball', 'Tennis']);
    form.prepend(multiQuestion.root);
    contents.addQuestion(multiQuestion.root, multiQuestion.title);
    
    const openQuestion1 = new OpenQuestion('What is your name?', 'open1', false);
    form.prepend(openQuestion1.root);
    contents.addQuestion(openQuestion1.root, openQuestion1.title);
    
    const openQuestion2 = new OpenQuestion('Tell us about yourself', 'open2', true);
    form.prepend(openQuestion2.root);
    contents.addQuestion(openQuestion2.root, openQuestion2.title);
    
    const ratingQuestion1 = new RatingQuestion('How would you rate our service?', 'rating1');
    form.prepend(ratingQuestion1.root);
    contents.addQuestion(ratingQuestion1.root, ratingQuestion1.title);
    
    const ratingQuestion2 = new RatingQuestion('Rate your overall experience', 'rating2', 10);
    form.prepend(ratingQuestion2.root);
    contents.addQuestion(ratingQuestion2.root, ratingQuestion2.title);
    
    const rankingQuestion = new RankingQuestion('Rank your preferred programming languages', 'ranking1', ['JavaScript', 'Python', 'Java']);
    form.prepend(rankingQuestion.root);
    contents.addQuestion(rankingQuestion.root, rankingQuestion.title);
    
    const npsQuestion = new NpsQuestion('How likely are you to recommend our product to a friend or colleague?', 'nps1');
    form.prepend(npsQuestion.root);
    contents.addQuestion(npsQuestion.root, npsQuestion.title);
    
    const likertQuestion = new LikertQuestion('Please rate your agreement with the following statements', 'likert1', ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'], ['I enjoy learning new technologies', 'Remote work improves my productivity', 'Team collaboration is essential for success']);
    form.prepend(likertQuestion.root);
    contents.addQuestion(likertQuestion.root, likertQuestion.title);
    
    form.addEventListener('submit', (e) => {
        e.preventDefault();
        console.log('Form submitted');
        
        submitBtn.textContent = 'Submitting...';
        submitBtn.disabled = true;
        
        setTimeout(() => {
            submitBtn.textContent = 'Submit';
            submitBtn.disabled = false;
        }, 2000);
    });
});
```
