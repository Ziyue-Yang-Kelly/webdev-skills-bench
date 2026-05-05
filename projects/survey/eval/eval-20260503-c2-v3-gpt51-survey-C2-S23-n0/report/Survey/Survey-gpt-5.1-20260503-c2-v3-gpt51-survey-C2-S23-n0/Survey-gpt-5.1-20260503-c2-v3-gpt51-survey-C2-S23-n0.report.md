
	  
# Evaluation Report for Survey
  
* Model: gpt-5.1


* Tasks: 20
  
* Exported: 2026/05/03 15:28:46
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 20% |
|pass@2 | 20% |
|error@1 | 5% |
|inputTokens|72130|
|outputTokens|11104|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|init|✅ |- | 3940 | 7450 |
|task-1|✅ |- | 11371 | 633 |
|task-2|✅ |- | 11602 | 265 |
|task-3|✅ |- | 11741 | 667 |
|task-4|✅ |- | 11955 | 630 |
|task-5|❌ |❌ | 25461 | 8909 |

  
## Evaluation Details

### init
				
#### 1st Attempt ✅
        
*Description:*
Generate 2 pages with HTML/CSS/JS (ES module) files. 'design.js' and 'design.css' are used by 'design.html' containing an empty form. 'preview.js' and 'preview.css' are used by 'preview.html' containing a form (action 'submit') with a submit button. Do not add more elements to the forms.
Add filename after code block.
The filename should appear on the line following the language specifier in your code block.
The existing files: design.css,design.html,design.js,preview.css,preview.html,preview.js
        

*Screenshot:*
![screenshot-init-0](./init-1.png)

        
    
*Request (3940 inputTokens):*
        
```json
{
  "files": {},
  "type": "init",
  "task": "Generate 2 pages with HTML/CSS/JS (ES module) files. 'design.js' and 'design.css' are used by 'design.html' containing an empty form. 'preview.js' and 'preview.css' are used by 'preview.html' containing a form (action 'submit') with a submit button. Do not add more elements to the forms.\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: design.css,design.html,design.js,preview.css,preview.html,preview.js"
}
```
        
        
*Response (7450 outputTokens):*


```html
design.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Design Page</title>
  <link rel="stylesheet" href="design.css">
</head>
<body>
  <main class="layout">
    <section class="panel panel--left">
      <header class="panel__header">
        <h1 class="panel__title">Form Designer</h1>
        <p class="panel__subtitle">This form is intentionally empty. Use this page to style and structure your layout.</p>
      </header>

      <form class="design-form"></form>
    </section>

    <section class="panel panel--right">
      <header class="panel__header panel__header--secondary">
        <h2 class="panel__title">Instructions</h2>
      </header>
      <div class="panel__content">
        <ol class="instructions">
          <li class="instructions__item">Open <code>design.css</code> to style the empty form on the left.</li>
          <li class="instructions__item">Adjust spacing, colors, and typography to match your design system.</li>
          <li class="instructions__item">Use the preview page (<code>preview.html</code>) to see a live form submission flow.</li>
        </ol>

        <a href="preview.html" class="button button--primary">Go to Preview</a>
      </div>
    </section>
  </main>

  <script type="module" src="design.js"></script>
</body>
</html>
```
  
  

```css
design.css
*,
*::before,
*::after {
  box-sizing: border-box;
}

:root {
  --color-bg: #0f172a;
  --color-surface: #020617;
  --color-surface-alt: #020617;
  --color-border: #1f2937;
  --color-border-subtle: #111827;
  --color-accent: #38bdf8;
  --color-accent-soft: rgba(56, 189, 248, 0.12);
  --color-accent-strong: rgba(56, 189, 248, 0.6);
  --color-text: #e5e7eb;
  --color-text-muted: #9ca3af;
  --color-heading: #f9fafb;
  --shadow-soft: 0 18px 45px rgba(15, 23, 42, 0.85);
  --radius-lg: 18px;
  --radius-xl: 24px;
  --radius-pill: 999px;
  --space-xs: 0.375rem;
  --space-sm: 0.75rem;
  --space-md: 1.25rem;
  --space-lg: 2rem;
  --space-xl: 3rem;
  --font-sans: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
}

html,
body {
  margin: 0;
  padding: 0;
  height: 100%;
}

body {
  font-family: var(--font-sans);
  background: radial-gradient(circle at top left, #0b1120, #020617 54%, #000000);
  color: var(--color-text);
  display: flex;
  align-items: stretch;
  justify-content: center;
  padding: var(--space-lg);
}

.layout {
  display: grid;
  grid-template-columns: minmax(0, 3fr) minmax(0, 2.5fr);
  gap: var(--space-lg);
  width: 100%;
  max-width: 1120px;
  height: 100%;
  max-height: 640px;
}

.panel {
  border-radius: var(--radius-xl);
  background: radial-gradient(circle at top left, #020617, #020617 36%, #020617);
  position: relative;
  overflow: hidden;
  border: 1px solid var(--color-border-subtle);
  box-shadow: var(--shadow-soft);
  display: flex;
  flex-direction: column;
}

.panel::before {
  content: "";
  position: absolute;
  inset: 0;
  background:
    radial-gradient(circle at top left, rgba(56, 189, 248, 0.14), transparent 58%),
    radial-gradient(circle at bottom right, rgba(8, 47, 73, 0.9), transparent 58%);
  opacity: 0.75;
  mix-blend-mode: screen;
  pointer-events: none;
}

.panel--right {
  background: linear-gradient(145deg, #020617, #020617 54%, #020617);
}

.panel--right::before {
  background:
    radial-gradient(circle at top right, rgba(56, 189, 248, 0.16), transparent 65%),
    radial-gradient(circle at bottom left, rgba(8, 47, 73, 0.9), transparent 52%);
}

.panel__header {
  position: relative;
  z-index: 1;
  padding: var(--space-lg) var(--space-lg) var(--space-md);
  border-bottom: 1px solid rgba(31, 41, 55, 0.85);
  backdrop-filter: blur(16px);
  background: radial-gradient(circle at top left, rgba(30, 64, 175, 0.2), rgba(15, 23, 42, 0.94));
}

.panel__header--secondary {
  background: radial-gradient(circle at top right, rgba(56, 189, 248, 0.16), rgba(15, 23, 42, 0.96));
}

.panel__title {
  margin: 0 0 0.375rem;
  font-size: 1.1rem;
  text-transform: uppercase;
  letter-spacing: 0.16em;
  color: var(--color-heading);
}

.panel__subtitle {
  margin: 0;
  font-size: 0.85rem;
  color: var(--color-text-muted);
}

.panel__content {
  position: relative;
  z-index: 1;
  padding: var(--space-md) var(--space-lg) var(--space-lg);
  display: flex;
  flex-direction: column;
  gap: var(--space-md);
}

/* Empty form styling */

.design-form {
  position: relative;
  z-index: 1;
  flex: 1;
  margin: var(--space-md) var(--space-lg) var(--space-lg);
  border-radius: calc(var(--radius-lg) + 2px);
  border: 1px dashed rgba(55, 65, 81, 0.9);
  background-image:
    linear-gradient(135deg, rgba(15, 23, 42, 0.9), rgba(15, 23, 42, 0.95)),
    radial-gradient(circle at top left, rgba(56, 189, 248, 0.08), transparent 55%),
    radial-gradient(circle at bottom right, rgba(8, 47, 73, 0.85), transparent 55%);
  box-shadow:
    inset 0 0 0 1px rgba(15, 23, 42, 0.9),
    0 18px 40px rgba(15, 23, 42, 0.85);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: var(--space-lg);
  overflow: hidden;
}

.design-form::before {
  content: "Empty form";
  position: absolute;
  top: 0.9rem;
  left: 1.25rem;
  padding: 0.18rem 0.65rem;
  border-radius: var(--radius-pill);
  border: 1px solid rgba(55, 65, 81, 0.9);
  background: radial-gradient(circle at top left, rgba(30, 64, 175, 0.65), rgba(15, 23, 42, 0.98));
  color: var(--color-text-muted);
  font-size: 0.7rem;
  text-transform: uppercase;
  letter-spacing: 0.18em;
}

.design-form::after {
  content: "Add your fields here via HTML, then refine spacing and layout in design.css.";
  max-width: 20rem;
  text-align: center;
  color: var(--color-text-muted);
  font-size: 0.85rem;
  line-height: 1.55;
}

/* Instructions */

.instructions {
  margin: 0;
  padding-left: 1.2rem;
  display: flex;
  flex-direction: column;
  gap: 0.4rem;
  color: var(--color-text-muted);
  font-size: 0.88rem;
}

.instructions__item code {
  font-family: "JetBrains Mono", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, "Liberation Mono", "Courier New", monospace;
  font-size: 0.8rem;
  padding: 0.08rem 0.4rem;
  border-radius: 999px;
  border: 1px solid rgba(55, 65, 81, 0.9);
  background: rgba(15, 23, 42, 0.9);
  color: var(--color-heading);
}

/* Button */

.button {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 0.35rem;
  padding: 0.6rem 1.3rem;
  border-radius: var(--radius-pill);
  border: 1px solid rgba(56, 189, 248, 0.8);
  font-size: 0.86rem;
  font-weight: 500;
  text-decoration: none;
  cursor: pointer;
  transition:
    background 160ms ease,
    border-color 160ms ease,
    box-shadow 160ms ease,
    transform 120ms ease;
  position: relative;
  overflow: hidden;
}

.button--primary {
  background: radial-gradient(circle at top left, rgba(56, 189, 248, 0.16), rgba(8, 47, 73, 0.98));
  color: var(--color-heading);
  box-shadow: 0 10px 30px rgba(15, 23, 42, 0.9);
}

.button--primary::after {
  content: "";
  position: absolute;
  inset: 0;
  background: linear-gradient(120deg, rgba(56, 189, 248, 0.4), transparent 60%);
  opacity: 0;
  transform: translateX(-30%);
  transition:
    opacity 180ms ease,
    transform 220ms ease-out;
}

.button--primary:hover::after {
  opacity: 1;
  transform: translateX(10%);
}

.button--primary:hover {
  background: radial-gradient(circle at top left, rgba(56, 189, 248, 0.26), rgba(8, 47, 73, 1));
  border-color: rgba(56, 189, 248, 0.95);
  box-shadow:
    0 16px 40px rgba(15, 23, 42, 0.96),
    0 0 0 1px rgba(56, 189, 248, 0.45);
  transform: translateY(-1px);
}

.button--primary:active {
  transform: translateY(0);
  box-shadow: 0 8px 22px rgba(15, 23, 42, 0.9);
}

/* Responsive */

@media (max-width: 960px) {
  body {
    padding: var(--space-md);
  }

  .layout {
    grid-template-columns: minmax(0, 1fr);
    max-height: none;
  }

  .panel {
    max-height: none;
  }

  .design-form {
    min-height: 220px;
  }
}

@media (max-width: 640px) {
  body {
    padding: var(--space-sm);
  }

  .panel__header {
    padding: var(--space-md);
  }

  .panel__content {
    padding: var(--space-md);
  }

  .design-form {
    margin-inline: var(--space-md);
  }
}
```
  
  

```js
design.js
const form = document.querySelector('.design-form');

if (form) {
  form.addEventListener('click', () => {
    const pulse = document.createElement('span');
    pulse.className = 'design-form__pulse';
    form.appendChild(pulse);

    // Trigger reflow for animation restart
    // eslint-disable-next-line no-unused-expressions
    pulse.offsetHeight;
    pulse.classList.add('design-form__pulse--active');

    setTimeout(() => {
      pulse.remove();
    }, 600);
  });
}

const style = document.createElement('style');
style.textContent = `
  .design-form__pulse {
    position: absolute;
    inset: 50%;
    width: 0;
    height: 0;
    border-radius: 999px;
    border: 1px solid rgba(56, 189, 248, 0.65);
    transform: translate(-50%, -50%);
    opacity: 0;
    pointer-events: none;
  }

  .design-form__pulse--active {
    animation: design-form-pulse 0.6s ease-out forwards;
  }

  @keyframes design-form-pulse {
    0% {
      width: 0;
      height: 0;
      opacity: 0.9;
    }
    80% {
      width: 240%;
      height: 220%;
      opacity: 0.2;
    }
    100% {
      width: 260%;
      height: 240%;
      opacity: 0;
    }
  }
`;
document.head.appendChild(style);
```
  
  

```html
preview.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Preview Page</title>
  <link rel="stylesheet" href="preview.css">
</head>
<body>
  <main class="shell">
    <section class="device">
      <header class="device__header">
        <div class="device__signal"></div>
        <div class="device__signal"></div>
        <div class="device__signal device__signal--strong"></div>
        <span class="device__title">Form Preview</span>
        <span class="device__status" data-status="idle">Idle</span>
      </header>

      <section class="device__body">
        <div class="device__hint">
          This page contains a minimal form that submits with a single button.
        </div>

        <form class="preview-form" action="submit" method="post">
        </form>
      </section>
    </section>

    <aside class="panel-info">
      <h2 class="panel-info__title">Submission log</h2>
      <ul class="log" id="log"></ul>
    </aside>
  </main>

  <script type="module" src="preview.js"></script>
</body>
</html>
```
  
  

```css
preview.css
*,
*::before,
*::after {
  box-sizing: border-box;
}

:root {
  --color-bg: #020617;
  --color-shell: #020617;
  --color-shell-border: #1f2937;
  --color-shell-highlight: rgba(56, 189, 248, 0.3);
  --color-screen: #020617;
  --color-primary: #38bdf8;
  --color-primary-strong: rgba(56, 189, 248, 0.9);
  --color-primary-soft: rgba(56, 189, 248, 0.14);
  --color-danger: #fb7185;
  --color-success: #4ade80;
  --color-text: #e5e7eb;
  --color-text-muted: #9ca3af;
  --color-log-border: #111827;
  --shadow-shell: 0 26px 70px rgba(8, 7, 30, 0.95);
  --radius-shell: 34px;
  --radius-inner: 22px;
  --radius-pill: 999px;
  --space-xs: 0.35rem;
  --space-sm: 0.7rem;
  --space-md: 1.3rem;
  --space-lg: 2.1rem;
  --font-sans: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
}

html,
body {
  margin: 0;
  padding: 0;
  height: 100%;
}

body {
  background: radial-gradient(circle at top center, #0b1120, #020617 50%, #000);
  color: var(--color-text);
  font-family: var(--font-sans);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: var(--space-lg);
}

.shell {
  display: grid;
  grid-template-columns: minmax(0, 3fr) minmax(0, 2.1fr);
  gap: var(--space-lg);
  width: 100%;
  max-width: 1120px;
  align-items: stretch;
}

/* Device */

.device {
  position: relative;
  border-radius: var(--radius-shell);
  padding: 10px;
  background:
    radial-gradient(circle at top left, rgba(56, 189, 248, 0.22), transparent 62%),
    radial-gradient(circle at bottom right, rgba(15, 23, 42, 0.98), #020617);
  box-shadow: var(--shadow-shell);
  border: 1px solid rgba(15, 23, 42, 0.95);
}

.device::before {
  content: "";
  position: absolute;
  inset: 8px;
  border-radius: calc(var(--radius-shell) - 8px);
  border: 1px solid rgba(148, 163, 184, 0.25);
  pointer-events: none;
  mix-blend-mode: screen;
}

.device__body {
  position: relative;
  border-radius: var(--radius-inner);
  border: 1px solid rgba(15, 23, 42, 0.9);
  background:
    radial-gradient(circle at top left, rgba(15, 23, 42, 0.92), rgba(15, 23, 42, 0.96)),
    radial-gradient(circle at bottom right, rgba(15, 23, 42, 0.96), #020617);
  padding: var(--space-md) var(--space-md) var(--space-lg);
  display: flex;
  flex-direction: column;
  gap: var(--space-md);
}

/* Header */

.device__header {
  position: relative;
  display: grid;
  grid-template-columns: auto 1fr auto;
  align-items: center;
  column-gap: 0.7rem;
  border-radius: calc(var(--radius-inner) - 4px) calc(var(--radius-inner) - 4px) 0 0;
  padding: 0.8rem 1.1rem;
  margin-bottom: 0.2rem;
  border: 1px solid rgba(15, 23, 42, 0.9);
  border-bottom: none;
  background:
    linear-gradient(120deg, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.9)),
    radial-gradient(circle at top left, rgba(56, 189, 248, 0.2), rgba(15, 23, 42, 0.9));
  backdrop-filter: blur(16px);
}

.device__header::before {
  content: "";
  position: absolute;
  inset-inline: 3.4rem;
  top: 0.45rem;
  height: 0.35rem;
  border-radius: 999px;
  background: radial-gradient(circle at center, rgba(148, 163, 184, 0.9), rgba(31, 41, 55, 0.4));
  opacity: 0.7;
}

.device__signal {
  width: 6px;
  height: 18px;
  border-radius: 999px;
  background: rgba(30, 64, 175, 0.7);
  border: 1px solid rgba(15, 23, 42, 0.9);
  box-shadow:
    inset 0 0 0 1px rgba(15, 23, 42, 0.9),
    0 0 12px rgba(37, 99, 235, 0.4);
}

.device__signal + .device__signal {
  margin-left: 4px;
  height: 14px;
  opacity: 0.8;
}

.device__signal--strong {
  height: 22px;
  background: radial-gradient(circle at top, rgba(56, 189, 248, 0.8), rgba(37, 99, 235, 0.8));
  box-shadow:
    inset 0 0 0 1px rgba(15, 23, 42, 0.9),
    0 0 18px rgba(56, 189, 248, 0.8);
}

.device__title {
  justify-self: center;
  font-size: 0.78rem;
  text-transform: uppercase;
  letter-spacing: 0.22em;
  color: #e2e8f0;
}

.device__status {
  justify-self: end;
  font-size: 0.75rem;
  padding: 0.16rem 0.58rem;
  border-radius: var(--radius-pill);
  border: 1px solid rgba(15, 23, 42, 0.95);
  background: radial-gradient(circle at top left, rgba(15, 23, 42, 0.92), rgba(15, 23, 42, 0.98));
  color: var(--color-text-muted);
}

.device__status[data-status="submitting"] {
  color: var(--color-primary);
  border-color: rgba(56, 189, 248, 0.7);
  box-shadow: 0 0 18px rgba(56, 189, 248, 0.5);
}

.device__status[data-status="success"] {
  color: var(--color-success);
  border-color: rgba(34, 197, 94, 0.6);
  box-shadow: 0 0 18px rgba(34, 197, 94, 0.5);
}

.device__status[data-status="error"] {
  color: var(--color-danger);
  border-color: rgba(248, 113, 113, 0.6);
  box-shadow: 0 0 18px rgba(248, 113, 113, 0.4);
}

/* Hint */

.device__hint {
  font-size: 0.86rem;
  line-height: 1.55;
  color: var(--color-text-muted);
  padding: 0.8rem 0.9rem;
  border-radius: calc(var(--radius-inner) - 10px);
  border: 1px solid rgba(31, 41, 55, 0.9);
  background:
    linear-gradient(135deg, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.92)),
    radial-gradient(circle at top left, rgba(56, 189, 248, 0.14), rgba(15, 23, 42, 0.96));
}

/* Preview form */

.preview-form {
  margin-top: 0.4rem;
  padding: 1.2rem 1rem 1.4rem;
  border-radius: calc(var(--radius-inner) - 10px);
  border: 1px solid rgba(31, 41, 55, 0.95);
  background:
    radial-gradient(circle at top left, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.98)),
    radial-gradient(circle at bottom right, rgba(15, 23, 42, 0.96), #020617);
  display: flex;
  justify-content: center;
  align-items: center;
}

/* Submit button */

.preview-form__submit {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 0.35rem;
  padding: 0.55rem 1.4rem;
  border-radius: 999px;
  border: 1px solid rgba(56, 189, 248, 0.85);
  background:
    linear-gradient(140deg, rgba(8, 47, 73, 1), rgba(37, 99, 235, 0.9)),
    radial-gradient(circle at top left, rgba(56, 189, 248, 0.35), transparent 60%);
  color: #e5f4ff;
  font-size: 0.86rem;
  font-weight: 500;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  cursor: pointer;
  position: relative;
  overflow: hidden;
  box-shadow:
    0 14px 30px rgba(15, 23, 42, 0.96),
    0 0 0 1px rgba(15, 23, 42, 1);
  transition:
    transform 120ms ease-out,
    box-shadow 150ms ease-out,
    border-color 150ms ease-out,
    background 180ms ease-out;
}

.preview-form__submit::before {
  content: "";
  position: absolute;
  inset: 0;
  background: linear-gradient(120deg, rgba(56, 189, 248, 0.6), transparent 60%);
  opacity: 0;
  transform: translateX(-30%);
  transition:
    opacity 180ms ease,
    transform 220ms ease-out;
}

.preview-form__submit:hover::before {
  opacity: 1;
  transform: translateX(10%);
}

.preview-form__submit:hover {
  transform: translateY(-1px);
  box-shadow:
    0 18px 40px rgba(15, 23, 42, 0.98),
    0 0 0 1px rgba(56, 189, 248, 0.7);
  border-color: rgba(56, 189, 248, 0.98);
}

.preview-form__submit:active {
  transform: translateY(0);
  box-shadow:
    0 10px 22px rgba(15, 23, 42, 0.96),
    0 0 0 1px rgba(15, 23, 42, 1);
}

.preview-form__submit:disabled {
  opacity: 0.6;
  cursor: default;
  box-shadow: 0 10px 24px rgba(15, 23, 42, 0.9);
}

/* Panel info + log */

.panel-info {
  border-radius: 24px;
  padding: 1.1rem 1.2rem 1.4rem;
  border: 1px solid rgba(31, 41, 55, 0.9);
  background:
    radial-gradient(circle at top right, rgba(56, 189, 248, 0.14), transparent 60%),
    linear-gradient(145deg, rgba(15, 23, 42, 0.98), rgba(15, 23, 42, 0.98));
  display: flex;
  flex-direction: column;
  gap: 0.9rem;
}

.panel-info__title {
  margin: 0;
  font-size: 0.9rem;
  text-transform: uppercase;
  letter-spacing: 0.18em;
  color: #e5e7eb;
}

.log {
  list-style: none;
  padding: 0.4rem 0.3rem 0.3rem;
  margin: 0;
  border-radius: 16px;
  border: 1px solid rgba(15, 23, 42, 0.95);
  background: radial-gradient(circle at top left, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.98));
  display: flex;
  flex-direction: column;
  gap: 0.35rem;
  max-height: 320px;
  overflow: auto;
}

.log__item {
  position: relative;
  padding: 0.32rem 0.62rem 0.32rem 1.25rem;
  border-radius: 999px;
  font-size: 0.78rem;
  color: var(--color-text-muted);
  border: 1px solid rgba(31, 41, 55, 0.95);
  background:
    linear-gradient(135deg, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.98)),
    radial-gradient(circle at top left, rgba(15, 23, 42, 0.98), rgba(15, 23, 42, 1));
}

.log__item::before {
  content: "";
  position: absolute;
  left: 0.55rem;
  top: 50%;
  transform: translateY(-50%);
  width: 6px;
  height: 6px;
  border-radius: 999px;
  background: rgba(156, 163, 175, 0.9);
  box-shadow: 0 0 12px rgba(148, 163, 184, 0.7);
}

.log__item--success {
  color: #bbf7d0;
  border-color: rgba(34, 197, 94, 0.45);
  background:
    linear-gradient(135deg, rgba(22, 163, 74, 0.18), rgba(15, 23, 42, 0.98));
}

.log__item--success::before {
  background: rgba(34, 197, 94, 0.95);
  box-shadow: 0 0 14px rgba(34, 197, 94, 0.9);
}

.log__item--error {
  color: #fecaca;
  border-color: rgba(248, 113, 113, 0.45);
  background:
    linear-gradient(135deg, rgba(248, 113, 113, 0.16), rgba(15, 23, 42, 0.98));
}

.log__item--error::before {
  background: rgba(248, 113, 113, 0.95);
  box-shadow: 0 0 14px rgba(248, 113, 113, 0.9);
}

/* Responsive */

@media (max-width: 960px) {
  body {
    padding: var(--space-md);
  }

  .shell {
    grid-template-columns: minmax(0, 1fr);
  }

  .panel-info {
    order: -1;
  }
}

@media (max-width: 640px) {
  body {
    padding: var(--space-sm);
  }

  .device {
    border-radius: 26px;
  }

  .device__body {
    padding-inline: 0.9rem;
  }

  .panel-info {
    padding-inline: 0.9rem;
  }
}
```
  
  

```js
preview.js
const form = document.querySelector('.preview-form');
const statusEl = document.querySelector('.device__status');
const log = document.getElementById('log');

if (form) {
  const button = document.createElement('button');
  button.type = 'submit';
  button.className = 'preview-form__submit';
  button.textContent = 'Submit';
  form.appendChild(button);

  form.addEventListener('submit', (event) => {
    event.preventDefault();
    if (!button.disabled) {
      simulateSubmit(button);
    }
  });
}

function simulateSubmit(button) {
  button.disabled = true;
  setStatus('submitting');

  const start = new Date();
  const id = Math.random().toString(16).slice(2, 8).toUpperCase();

  const li = document.createElement('li');
  li.className = 'log__item';
  li.textContent = `[${start.toLocaleTimeString()}] Sending request #${id}…`;
  log?.prepend(li);

  const duration = 650 + Math.random() * 900;

  setTimeout(() => {
    const success = Math.random() > 0.15;
    const end = new Date();
    const ms = end.getTime() - start.getTime();

    if (success) {
      li.classList.add('log__item--success');
      li.textContent = `[${end.toLocaleTimeString()}] Request #${id} completed in ${ms}ms.`;
      setStatus('success');
    } else {
      li.classList.add('log__item--error');
      li.textContent = `[${end.toLocaleTimeString()}] Request #${id} failed after ${ms}ms.`;
      setStatus('error');
    }

    button.disabled = false;

    setTimeout(() => {
      setStatus('idle');
    }, 900);
  }, duration);
}

function setStatus(kind) {
  if (!statusEl) return;
  const map = {
    idle: 'Idle',
    submitting: 'Submitting…',
    success: 'Success',
    error: 'Error',
  };
  statusEl.dataset.status = kind;
  statusEl.textContent = map[kind] ?? 'Idle';
}
```
  
  





			  
			  

### task-1
				
#### 1st Attempt ✅
        
*Description:*
JS class Question constructor params are: title (string), name (string), preview (boolean, default false), and has a member 'root'. 'Question.root' is a fieldset (class 'q', id is param 'name',) containing a title legend (class 'q-title') and a body container (class 'q-body'). Save codes as es-module file 'common/Question.js'. Add a button 'Add Question' (class 'add-question') in 'design.js', and click it to create a Question (random title and unique name) whose root is prepended to the form.
        

*Screenshot:*
![screenshot-task-1-0](./task-1-1.png)

        
    
*Request (11371 inputTokens):*
        
```json
{
  "files": {
    "design.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\n:root {\n  --color-bg: #0f172a;\n  --color-surface: #020617;\n  --color-surface-alt: #020617;\n  --color-border: #1f2937;\n  --color-border-subtle: #111827;\n  --color-accent: #38bdf8;\n  --color-accent-soft: rgba(56, 189, 248, 0.12);\n  --color-accent-strong: rgba(56, 189, 248, 0.6);\n  --color-text: #e5e7eb;\n  --color-text-muted: #9ca3af;\n  --color-heading: #f9fafb;\n  --shadow-soft: 0 18px 45px rgba(15, 23, 42, 0.85);\n  --radius-lg: 18px;\n  --radius-xl: 24px;\n  --radius-pill: 999px;\n  --space-xs: 0.375rem;\n  --space-sm: 0.75rem;\n  --space-md: 1.25rem;\n  --space-lg: 2rem;\n  --space-xl: 3rem;\n  --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  height: 100%;\n}\n\nbody {\n  font-family: var(--font-sans);\n  background: radial-gradient(circle at top left, #0b1120, #020617 54%, #000000);\n  color: var(--color-text);\n  display: flex;\n  align-items: stretch;\n  justify-content: center;\n  padding: var(--space-lg);\n}\n\n.layout {\n  display: grid;\n  grid-template-columns: minmax(0, 3fr) minmax(0, 2.5fr);\n  gap: var(--space-lg);\n  width: 100%;\n  max-width: 1120px;\n  height: 100%;\n  max-height: 640px;\n}\n\n.panel {\n  border-radius: var(--radius-xl);\n  background: radial-gradient(circle at top left, #020617, #020617 36%, #020617);\n  position: relative;\n  overflow: hidden;\n  border: 1px solid var(--color-border-subtle);\n  box-shadow: var(--shadow-soft);\n  display: flex;\n  flex-direction: column;\n}\n\n.panel::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background:\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.14), transparent 58%),\n    radial-gradient(circle at bottom right, rgba(8, 47, 73, 0.9), transparent 58%);\n  opacity: 0.75;\n  mix-blend-mode: screen;\n  pointer-events: none;\n}\n\n.panel--right {\n  background: linear-gradient(145deg, #020617, #020617 54%, #020617);\n}\n\n.panel--right::before {\n  background:\n    radial-gradient(circle at top right, rgba(56, 189, 248, 0.16), transparent 65%),\n    radial-gradient(circle at bottom left, rgba(8, 47, 73, 0.9), transparent 52%);\n}\n\n.panel__header {\n  position: relative;\n  z-index: 1;\n  padding: var(--space-lg) var(--space-lg) var(--space-md);\n  border-bottom: 1px solid rgba(31, 41, 55, 0.85);\n  backdrop-filter: blur(16px);\n  background: radial-gradient(circle at top left, rgba(30, 64, 175, 0.2), rgba(15, 23, 42, 0.94));\n}\n\n.panel__header--secondary {\n  background: radial-gradient(circle at top right, rgba(56, 189, 248, 0.16), rgba(15, 23, 42, 0.96));\n}\n\n.panel__title {\n  margin: 0 0 0.375rem;\n  font-size: 1.1rem;\n  text-transform: uppercase;\n  letter-spacing: 0.16em;\n  color: var(--color-heading);\n}\n\n.panel__subtitle {\n  margin: 0;\n  font-size: 0.85rem;\n  color: var(--color-text-muted);\n}\n\n.panel__content {\n  position: relative;\n  z-index: 1;\n  padding: var(--space-md) var(--space-lg) var(--space-lg);\n  display: flex;\n  flex-direction: column;\n  gap: var(--space-md);\n}\n\n/* Empty form styling */\n\n.design-form {\n  position: relative;\n  z-index: 1;\n  flex: 1;\n  margin: var(--space-md) var(--space-lg) var(--space-lg);\n  border-radius: calc(var(--radius-lg) + 2px);\n  border: 1px dashed rgba(55, 65, 81, 0.9);\n  background-image:\n    linear-gradient(135deg, rgba(15, 23, 42, 0.9), rgba(15, 23, 42, 0.95)),\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.08), transparent 55%),\n    radial-gradient(circle at bottom right, rgba(8, 47, 73, 0.85), transparent 55%);\n  box-shadow:\n    inset 0 0 0 1px rgba(15, 23, 42, 0.9),\n    0 18px 40px rgba(15, 23, 42, 0.85);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  padding: var(--space-lg);\n  overflow: hidden;\n}\n\n.design-form::before {\n  content: \"Empty form\";\n  position: absolute;\n  top: 0.9rem;\n  left: 1.25rem;\n  padding: 0.18rem 0.65rem;\n  border-radius: var(--radius-pill);\n  border: 1px solid rgba(55, 65, 81, 0.9);\n  background: radial-gradient(circle at top left, rgba(30, 64, 175, 0.65), rgba(15, 23, 42, 0.98));\n  color: var(--color-text-muted);\n  font-size: 0.7rem;\n  text-transform: uppercase;\n  letter-spacing: 0.18em;\n}\n\n.design-form::after {\n  content: \"Add your fields here via HTML, then refine spacing and layout in design.css.\";\n  max-width: 20rem;\n  text-align: center;\n  color: var(--color-text-muted);\n  font-size: 0.85rem;\n  line-height: 1.55;\n}\n\n/* Instructions */\n\n.instructions {\n  margin: 0;\n  padding-left: 1.2rem;\n  display: flex;\n  flex-direction: column;\n  gap: 0.4rem;\n  color: var(--color-text-muted);\n  font-size: 0.88rem;\n}\n\n.instructions__item code {\n  font-family: \"JetBrains Mono\", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, \"Liberation Mono\", \"Courier New\", monospace;\n  font-size: 0.8rem;\n  padding: 0.08rem 0.4rem;\n  border-radius: 999px;\n  border: 1px solid rgba(55, 65, 81, 0.9);\n  background: rgba(15, 23, 42, 0.9);\n  color: var(--color-heading);\n}\n\n/* Button */\n\n.button {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 0.35rem;\n  padding: 0.6rem 1.3rem;\n  border-radius: var(--radius-pill);\n  border: 1px solid rgba(56, 189, 248, 0.8);\n  font-size: 0.86rem;\n  font-weight: 500;\n  text-decoration: none;\n  cursor: pointer;\n  transition:\n    background 160ms ease,\n    border-color 160ms ease,\n    box-shadow 160ms ease,\n    transform 120ms ease;\n  position: relative;\n  overflow: hidden;\n}\n\n.button--primary {\n  background: radial-gradient(circle at top left, rgba(56, 189, 248, 0.16), rgba(8, 47, 73, 0.98));\n  color: var(--color-heading);\n  box-shadow: 0 10px 30px rgba(15, 23, 42, 0.9);\n}\n\n.button--primary::after {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background: linear-gradient(120deg, rgba(56, 189, 248, 0.4), transparent 60%);\n  opacity: 0;\n  transform: translateX(-30%);\n  transition:\n    opacity 180ms ease,\n    transform 220ms ease-out;\n}\n\n.button--primary:hover::after {\n  opacity: 1;\n  transform: translateX(10%);\n}\n\n.button--primary:hover {\n  background: radial-gradient(circle at top left, rgba(56, 189, 248, 0.26), rgba(8, 47, 73, 1));\n  border-color: rgba(56, 189, 248, 0.95);\n  box-shadow:\n    0 16px 40px rgba(15, 23, 42, 0.96),\n    0 0 0 1px rgba(56, 189, 248, 0.45);\n  transform: translateY(-1px);\n}\n\n.button--primary:active {\n  transform: translateY(0);\n  box-shadow: 0 8px 22px rgba(15, 23, 42, 0.9);\n}\n\n/* Responsive */\n\n@media (max-width: 960px) {\n  body {\n    padding: var(--space-md);\n  }\n\n  .layout {\n    grid-template-columns: minmax(0, 1fr);\n    max-height: none;\n  }\n\n  .panel {\n    max-height: none;\n  }\n\n  .design-form {\n    min-height: 220px;\n  }\n}\n\n@media (max-width: 640px) {\n  body {\n    padding: var(--space-sm);\n  }\n\n  .panel__header {\n    padding: var(--space-md);\n  }\n\n  .panel__content {\n    padding: var(--space-md);\n  }\n\n  .design-form {\n    margin-inline: var(--space-md);\n  }\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Design Page</title>\n  <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n  <main class=\"layout\">\n    <section class=\"panel panel--left\">\n      <header class=\"panel__header\">\n        <h1 class=\"panel__title\">Form Designer</h1>\n        <p class=\"panel__subtitle\">This form is intentionally empty. Use this page to style and structure your layout.</p>\n      </header>\n\n      <form class=\"design-form\"></form>\n    </section>\n\n    <section class=\"panel panel--right\">\n      <header class=\"panel__header panel__header--secondary\">\n        <h2 class=\"panel__title\">Instructions</h2>\n      </header>\n      <div class=\"panel__content\">\n        <ol class=\"instructions\">\n          <li class=\"instructions__item\">Open <code>design.css</code> to style the empty form on the left.</li>\n          <li class=\"instructions__item\">Adjust spacing, colors, and typography to match your design system.</li>\n          <li class=\"instructions__item\">Use the preview page (<code>preview.html</code>) to see a live form submission flow.</li>\n        </ol>\n\n        <a href=\"preview.html\" class=\"button button--primary\">Go to Preview</a>\n      </div>\n    </section>\n  </main>\n\n  <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "const form = document.querySelector('.design-form');\n\nif (form) {\n  form.addEventListener('click', () => {\n    const pulse = document.createElement('span');\n    pulse.className = 'design-form__pulse';\n    form.appendChild(pulse);\n\n    // Trigger reflow for animation restart\n    // eslint-disable-next-line no-unused-expressions\n    pulse.offsetHeight;\n    pulse.classList.add('design-form__pulse--active');\n\n    setTimeout(() => {\n      pulse.remove();\n    }, 600);\n  });\n}\n\nconst style = document.createElement('style');\nstyle.textContent = `\n  .design-form__pulse {\n    position: absolute;\n    inset: 50%;\n    width: 0;\n    height: 0;\n    border-radius: 999px;\n    border: 1px solid rgba(56, 189, 248, 0.65);\n    transform: translate(-50%, -50%);\n    opacity: 0;\n    pointer-events: none;\n  }\n\n  .design-form__pulse--active {\n    animation: design-form-pulse 0.6s ease-out forwards;\n  }\n\n  @keyframes design-form-pulse {\n    0% {\n      width: 0;\n      height: 0;\n      opacity: 0.9;\n    }\n    80% {\n      width: 240%;\n      height: 220%;\n      opacity: 0.2;\n    }\n    100% {\n      width: 260%;\n      height: 240%;\n      opacity: 0;\n    }\n  }\n`;\ndocument.head.appendChild(style);",
    "preview.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\n:root {\n  --color-bg: #020617;\n  --color-shell: #020617;\n  --color-shell-border: #1f2937;\n  --color-shell-highlight: rgba(56, 189, 248, 0.3);\n  --color-screen: #020617;\n  --color-primary: #38bdf8;\n  --color-primary-strong: rgba(56, 189, 248, 0.9);\n  --color-primary-soft: rgba(56, 189, 248, 0.14);\n  --color-danger: #fb7185;\n  --color-success: #4ade80;\n  --color-text: #e5e7eb;\n  --color-text-muted: #9ca3af;\n  --color-log-border: #111827;\n  --shadow-shell: 0 26px 70px rgba(8, 7, 30, 0.95);\n  --radius-shell: 34px;\n  --radius-inner: 22px;\n  --radius-pill: 999px;\n  --space-xs: 0.35rem;\n  --space-sm: 0.7rem;\n  --space-md: 1.3rem;\n  --space-lg: 2.1rem;\n  --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  height: 100%;\n}\n\nbody {\n  background: radial-gradient(circle at top center, #0b1120, #020617 50%, #000);\n  color: var(--color-text);\n  font-family: var(--font-sans);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  padding: var(--space-lg);\n}\n\n.shell {\n  display: grid;\n  grid-template-columns: minmax(0, 3fr) minmax(0, 2.1fr);\n  gap: var(--space-lg);\n  width: 100%;\n  max-width: 1120px;\n  align-items: stretch;\n}\n\n/* Device */\n\n.device {\n  position: relative;\n  border-radius: var(--radius-shell);\n  padding: 10px;\n  background:\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.22), transparent 62%),\n    radial-gradient(circle at bottom right, rgba(15, 23, 42, 0.98), #020617);\n  box-shadow: var(--shadow-shell);\n  border: 1px solid rgba(15, 23, 42, 0.95);\n}\n\n.device::before {\n  content: \"\";\n  position: absolute;\n  inset: 8px;\n  border-radius: calc(var(--radius-shell) - 8px);\n  border: 1px solid rgba(148, 163, 184, 0.25);\n  pointer-events: none;\n  mix-blend-mode: screen;\n}\n\n.device__body {\n  position: relative;\n  border-radius: var(--radius-inner);\n  border: 1px solid rgba(15, 23, 42, 0.9);\n  background:\n    radial-gradient(circle at top left, rgba(15, 23, 42, 0.92), rgba(15, 23, 42, 0.96)),\n    radial-gradient(circle at bottom right, rgba(15, 23, 42, 0.96), #020617);\n  padding: var(--space-md) var(--space-md) var(--space-lg);\n  display: flex;\n  flex-direction: column;\n  gap: var(--space-md);\n}\n\n/* Header */\n\n.device__header {\n  position: relative;\n  display: grid;\n  grid-template-columns: auto 1fr auto;\n  align-items: center;\n  column-gap: 0.7rem;\n  border-radius: calc(var(--radius-inner) - 4px) calc(var(--radius-inner) - 4px) 0 0;\n  padding: 0.8rem 1.1rem;\n  margin-bottom: 0.2rem;\n  border: 1px solid rgba(15, 23, 42, 0.9);\n  border-bottom: none;\n  background:\n    linear-gradient(120deg, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.9)),\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.2), rgba(15, 23, 42, 0.9));\n  backdrop-filter: blur(16px);\n}\n\n.device__header::before {\n  content: \"\";\n  position: absolute;\n  inset-inline: 3.4rem;\n  top: 0.45rem;\n  height: 0.35rem;\n  border-radius: 999px;\n  background: radial-gradient(circle at center, rgba(148, 163, 184, 0.9), rgba(31, 41, 55, 0.4));\n  opacity: 0.7;\n}\n\n.device__signal {\n  width: 6px;\n  height: 18px;\n  border-radius: 999px;\n  background: rgba(30, 64, 175, 0.7);\n  border: 1px solid rgba(15, 23, 42, 0.9);\n  box-shadow:\n    inset 0 0 0 1px rgba(15, 23, 42, 0.9),\n    0 0 12px rgba(37, 99, 235, 0.4);\n}\n\n.device__signal + .device__signal {\n  margin-left: 4px;\n  height: 14px;\n  opacity: 0.8;\n}\n\n.device__signal--strong {\n  height: 22px;\n  background: radial-gradient(circle at top, rgba(56, 189, 248, 0.8), rgba(37, 99, 235, 0.8));\n  box-shadow:\n    inset 0 0 0 1px rgba(15, 23, 42, 0.9),\n    0 0 18px rgba(56, 189, 248, 0.8);\n}\n\n.device__title {\n  justify-self: center;\n  font-size: 0.78rem;\n  text-transform: uppercase;\n  letter-spacing: 0.22em;\n  color: #e2e8f0;\n}\n\n.device__status {\n  justify-self: end;\n  font-size: 0.75rem;\n  padding: 0.16rem 0.58rem;\n  border-radius: var(--radius-pill);\n  border: 1px solid rgba(15, 23, 42, 0.95);\n  background: radial-gradient(circle at top left, rgba(15, 23, 42, 0.92), rgba(15, 23, 42, 0.98));\n  color: var(--color-text-muted);\n}\n\n.device__status[data-status=\"submitting\"] {\n  color: var(--color-primary);\n  border-color: rgba(56, 189, 248, 0.7);\n  box-shadow: 0 0 18px rgba(56, 189, 248, 0.5);\n}\n\n.device__status[data-status=\"success\"] {\n  color: var(--color-success);\n  border-color: rgba(34, 197, 94, 0.6);\n  box-shadow: 0 0 18px rgba(34, 197, 94, 0.5);\n}\n\n.device__status[data-status=\"error\"] {\n  color: var(--color-danger);\n  border-color: rgba(248, 113, 113, 0.6);\n  box-shadow: 0 0 18px rgba(248, 113, 113, 0.4);\n}\n\n/* Hint */\n\n.device__hint {\n  font-size: 0.86rem;\n  line-height: 1.55;\n  color: var(--color-text-muted);\n  padding: 0.8rem 0.9rem;\n  border-radius: calc(var(--radius-inner) - 10px);\n  border: 1px solid rgba(31, 41, 55, 0.9);\n  background:\n    linear-gradient(135deg, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.92)),\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.14), rgba(15, 23, 42, 0.96));\n}\n\n/* Preview form */\n\n.preview-form {\n  margin-top: 0.4rem;\n  padding: 1.2rem 1rem 1.4rem;\n  border-radius: calc(var(--radius-inner) - 10px);\n  border: 1px solid rgba(31, 41, 55, 0.95);\n  background:\n    radial-gradient(circle at top left, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.98)),\n    radial-gradient(circle at bottom right, rgba(15, 23, 42, 0.96), #020617);\n  display: flex;\n  justify-content: center;\n  align-items: center;\n}\n\n/* Submit button */\n\n.preview-form__submit {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 0.35rem;\n  padding: 0.55rem 1.4rem;\n  border-radius: 999px;\n  border: 1px solid rgba(56, 189, 248, 0.85);\n  background:\n    linear-gradient(140deg, rgba(8, 47, 73, 1), rgba(37, 99, 235, 0.9)),\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.35), transparent 60%);\n  color: #e5f4ff;\n  font-size: 0.86rem;\n  font-weight: 500;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  cursor: pointer;\n  position: relative;\n  overflow: hidden;\n  box-shadow:\n    0 14px 30px rgba(15, 23, 42, 0.96),\n    0 0 0 1px rgba(15, 23, 42, 1);\n  transition:\n    transform 120ms ease-out,\n    box-shadow 150ms ease-out,\n    border-color 150ms ease-out,\n    background 180ms ease-out;\n}\n\n.preview-form__submit::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background: linear-gradient(120deg, rgba(56, 189, 248, 0.6), transparent 60%);\n  opacity: 0;\n  transform: translateX(-30%);\n  transition:\n    opacity 180ms ease,\n    transform 220ms ease-out;\n}\n\n.preview-form__submit:hover::before {\n  opacity: 1;\n  transform: translateX(10%);\n}\n\n.preview-form__submit:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 18px 40px rgba(15, 23, 42, 0.98),\n    0 0 0 1px rgba(56, 189, 248, 0.7);\n  border-color: rgba(56, 189, 248, 0.98);\n}\n\n.preview-form__submit:active {\n  transform: translateY(0);\n  box-shadow:\n    0 10px 22px rgba(15, 23, 42, 0.96),\n    0 0 0 1px rgba(15, 23, 42, 1);\n}\n\n.preview-form__submit:disabled {\n  opacity: 0.6;\n  cursor: default;\n  box-shadow: 0 10px 24px rgba(15, 23, 42, 0.9);\n}\n\n/* Panel info + log */\n\n.panel-info {\n  border-radius: 24px;\n  padding: 1.1rem 1.2rem 1.4rem;\n  border: 1px solid rgba(31, 41, 55, 0.9);\n  background:\n    radial-gradient(circle at top right, rgba(56, 189, 248, 0.14), transparent 60%),\n    linear-gradient(145deg, rgba(15, 23, 42, 0.98), rgba(15, 23, 42, 0.98));\n  display: flex;\n  flex-direction: column;\n  gap: 0.9rem;\n}\n\n.panel-info__title {\n  margin: 0;\n  font-size: 0.9rem;\n  text-transform: uppercase;\n  letter-spacing: 0.18em;\n  color: #e5e7eb;\n}\n\n.log {\n  list-style: none;\n  padding: 0.4rem 0.3rem 0.3rem;\n  margin: 0;\n  border-radius: 16px;\n  border: 1px solid rgba(15, 23, 42, 0.95);\n  background: radial-gradient(circle at top left, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.98));\n  display: flex;\n  flex-direction: column;\n  gap: 0.35rem;\n  max-height: 320px;\n  overflow: auto;\n}\n\n.log__item {\n  position: relative;\n  padding: 0.32rem 0.62rem 0.32rem 1.25rem;\n  border-radius: 999px;\n  font-size: 0.78rem;\n  color: var(--color-text-muted);\n  border: 1px solid rgba(31, 41, 55, 0.95);\n  background:\n    linear-gradient(135deg, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.98)),\n    radial-gradient(circle at top left, rgba(15, 23, 42, 0.98), rgba(15, 23, 42, 1));\n}\n\n.log__item::before {\n  content: \"\";\n  position: absolute;\n  left: 0.55rem;\n  top: 50%;\n  transform: translateY(-50%);\n  width: 6px;\n  height: 6px;\n  border-radius: 999px;\n  background: rgba(156, 163, 175, 0.9);\n  box-shadow: 0 0 12px rgba(148, 163, 184, 0.7);\n}\n\n.log__item--success {\n  color: #bbf7d0;\n  border-color: rgba(34, 197, 94, 0.45);\n  background:\n    linear-gradient(135deg, rgba(22, 163, 74, 0.18), rgba(15, 23, 42, 0.98));\n}\n\n.log__item--success::before {\n  background: rgba(34, 197, 94, 0.95);\n  box-shadow: 0 0 14px rgba(34, 197, 94, 0.9);\n}\n\n.log__item--error {\n  color: #fecaca;\n  border-color: rgba(248, 113, 113, 0.45);\n  background:\n    linear-gradient(135deg, rgba(248, 113, 113, 0.16), rgba(15, 23, 42, 0.98));\n}\n\n.log__item--error::before {\n  background: rgba(248, 113, 113, 0.95);\n  box-shadow: 0 0 14px rgba(248, 113, 113, 0.9);\n}\n\n/* Responsive */\n\n@media (max-width: 960px) {\n  body {\n    padding: var(--space-md);\n  }\n\n  .shell {\n    grid-template-columns: minmax(0, 1fr);\n  }\n\n  .panel-info {\n    order: -1;\n  }\n}\n\n@media (max-width: 640px) {\n  body {\n    padding: var(--space-sm);\n  }\n\n  .device {\n    border-radius: 26px;\n  }\n\n  .device__body {\n    padding-inline: 0.9rem;\n  }\n\n  .panel-info {\n    padding-inline: 0.9rem;\n  }\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Preview Page</title>\n  <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n  <main class=\"shell\">\n    <section class=\"device\">\n      <header class=\"device__header\">\n        <div class=\"device__signal\"></div>\n        <div class=\"device__signal\"></div>\n        <div class=\"device__signal device__signal--strong\"></div>\n        <span class=\"device__title\">Form Preview</span>\n        <span class=\"device__status\" data-status=\"idle\">Idle</span>\n      </header>\n\n      <section class=\"device__body\">\n        <div class=\"device__hint\">\n          This page contains a minimal form that submits with a single button.\n        </div>\n\n        <form class=\"preview-form\" action=\"submit\" method=\"post\">\n        </form>\n      </section>\n    </section>\n\n    <aside class=\"panel-info\">\n      <h2 class=\"panel-info__title\">Submission log</h2>\n      <ul class=\"log\" id=\"log\"></ul>\n    </aside>\n  </main>\n\n  <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "const form = document.querySelector('.preview-form');\nconst statusEl = document.querySelector('.device__status');\nconst log = document.getElementById('log');\n\nif (form) {\n  const button = document.createElement('button');\n  button.type = 'submit';\n  button.className = 'preview-form__submit';\n  button.textContent = 'Submit';\n  form.appendChild(button);\n\n  form.addEventListener('submit', (event) => {\n    event.preventDefault();\n    if (!button.disabled) {\n      simulateSubmit(button);\n    }\n  });\n}\n\nfunction simulateSubmit(button) {\n  button.disabled = true;\n  setStatus('submitting');\n\n  const start = new Date();\n  const id = Math.random().toString(16).slice(2, 8).toUpperCase();\n\n  const li = document.createElement('li');\n  li.className = 'log__item';\n  li.textContent = `[${start.toLocaleTimeString()}] Sending request #${id}…`;\n  log?.prepend(li);\n\n  const duration = 650 + Math.random() * 900;\n\n  setTimeout(() => {\n    const success = Math.random() > 0.15;\n    const end = new Date();\n    const ms = end.getTime() - start.getTime();\n\n    if (success) {\n      li.classList.add('log__item--success');\n      li.textContent = `[${end.toLocaleTimeString()}] Request #${id} completed in ${ms}ms.`;\n      setStatus('success');\n    } else {\n      li.classList.add('log__item--error');\n      li.textContent = `[${end.toLocaleTimeString()}] Request #${id} failed after ${ms}ms.`;\n      setStatus('error');\n    }\n\n    button.disabled = false;\n\n    setTimeout(() => {\n      setStatus('idle');\n    }, 900);\n  }, duration);\n}\n\nfunction setStatus(kind) {\n  if (!statusEl) return;\n  const map = {\n    idle: 'Idle',\n    submitting: 'Submitting…',\n    success: 'Success',\n    error: 'Error',\n  };\n  statusEl.dataset.status = kind;\n  statusEl.textContent = map[kind] ?? 'Idle';\n}"
  },
  "type": "normal",
  "task": "JS class Question constructor params are: title (string), name (string), preview (boolean, default false), and has a member 'root'. 'Question.root' is a fieldset (class 'q', id is param 'name',) containing a title legend (class 'q-title') and a body container (class 'q-body'). Save codes as es-module file 'common/Question.js'. Add a button 'Add Question' (class 'add-question') in 'design.js', and click it to create a Question (random title and unique name) whose root is prepended to the form."
}
```
        
        
*Response (633 outputTokens):*


```js
common/Question.js
export class Question {
  constructor(title, name, preview = false) {
    this.title = title;
    this.name = name;
    this.preview = preview;
    this.root = document.createElement('fieldset');
    this.root.className = 'q';
    this.root.id = this.name;

    const legend = document.createElement('legend');
    legend.className = 'q-title';
    legend.textContent = this.title;

    const body = document.createElement('div');
    body.className = 'q-body';

    this.root.appendChild(legend);
    this.root.appendChild(body);
  }
}
```
  
  

```js
design.js
import { Question } from './common/Question.js';

const form = document.querySelector('.design-form');

if (form) {
  const addButton = document.createElement('button');
  addButton.type = 'button';
  addButton.className = 'add-question';
  addButton.textContent = 'Add Question';
  form.parentElement?.insertBefore(addButton, form);

  let questionCount = 0;

  addButton.addEventListener('click', () => {
    questionCount += 1;
    const id = Math.random().toString(16).slice(2, 8).toUpperCase();
    const title = `Question ${questionCount}`;
    const name = `q-${id}`;
    const q = new Question(title, name);
    form.prepend(q.root);
  });

  form.addEventListener('click', () => {
    const pulse = document.createElement('span');
    pulse.className = 'design-form__pulse';
    form.appendChild(pulse);

    // Trigger reflow for animation restart
    // eslint-disable-next-line no-unused-expressions
    pulse.offsetHeight;
    pulse.classList.add('design-form__pulse--active');

    setTimeout(() => {
      pulse.remove();
    }, 600);
  });
}

const style = document.createElement('style');
style.textContent = `
  .design-form__pulse {
    position: absolute;
    inset: 50%;
    width: 0;
    height: 0;
    border-radius: 999px;
    border: 1px solid rgba(56, 189, 248, 0.65);
    transform: translate(-50%, -50%);
    opacity: 0;
    pointer-events: none;
  }

  .design-form__pulse--active {
    animation: design-form-pulse 0.6s ease-out forwards;
  }

  @keyframes design-form-pulse {
    0% {
      width: 0;
      height: 0;
      opacity: 0.9;
    }
    80% {
      width: 240%;
      height: 220%;
      opacity: 0.2;
    }
    100% {
      width: 260%;
      height: 240%;
      opacity: 0;
    }
  }
`;
document.head.appendChild(style);
```
  
  





			  
			  

### task-2
				
#### 1st Attempt ✅
        
*Description:*
In design page, a Question title is clicked to edit (contenteditable=true) in place. In preview page, title can not be edited. Append 'Question.root' with a config panel (class 'q-config') containing a button (class 'q-remove') clicked to remove the question from the form. Config panel should be hidden in preview page.
        

*Screenshot:*
![screenshot-task-2-0](./task-2-1.png)

        
    
*Request (11602 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n    this.root = document.createElement('fieldset');\n    this.root.className = 'q';\n    this.root.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    this.root.appendChild(legend);\n    this.root.appendChild(body);\n  }\n}",
    "design.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\n:root {\n  --color-bg: #0f172a;\n  --color-surface: #020617;\n  --color-surface-alt: #020617;\n  --color-border: #1f2937;\n  --color-border-subtle: #111827;\n  --color-accent: #38bdf8;\n  --color-accent-soft: rgba(56, 189, 248, 0.12);\n  --color-accent-strong: rgba(56, 189, 248, 0.6);\n  --color-text: #e5e7eb;\n  --color-text-muted: #9ca3af;\n  --color-heading: #f9fafb;\n  --shadow-soft: 0 18px 45px rgba(15, 23, 42, 0.85);\n  --radius-lg: 18px;\n  --radius-xl: 24px;\n  --radius-pill: 999px;\n  --space-xs: 0.375rem;\n  --space-sm: 0.75rem;\n  --space-md: 1.25rem;\n  --space-lg: 2rem;\n  --space-xl: 3rem;\n  --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  height: 100%;\n}\n\nbody {\n  font-family: var(--font-sans);\n  background: radial-gradient(circle at top left, #0b1120, #020617 54%, #000000);\n  color: var(--color-text);\n  display: flex;\n  align-items: stretch;\n  justify-content: center;\n  padding: var(--space-lg);\n}\n\n.layout {\n  display: grid;\n  grid-template-columns: minmax(0, 3fr) minmax(0, 2.5fr);\n  gap: var(--space-lg);\n  width: 100%;\n  max-width: 1120px;\n  height: 100%;\n  max-height: 640px;\n}\n\n.panel {\n  border-radius: var(--radius-xl);\n  background: radial-gradient(circle at top left, #020617, #020617 36%, #020617);\n  position: relative;\n  overflow: hidden;\n  border: 1px solid var(--color-border-subtle);\n  box-shadow: var(--shadow-soft);\n  display: flex;\n  flex-direction: column;\n}\n\n.panel::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background:\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.14), transparent 58%),\n    radial-gradient(circle at bottom right, rgba(8, 47, 73, 0.9), transparent 58%);\n  opacity: 0.75;\n  mix-blend-mode: screen;\n  pointer-events: none;\n}\n\n.panel--right {\n  background: linear-gradient(145deg, #020617, #020617 54%, #020617);\n}\n\n.panel--right::before {\n  background:\n    radial-gradient(circle at top right, rgba(56, 189, 248, 0.16), transparent 65%),\n    radial-gradient(circle at bottom left, rgba(8, 47, 73, 0.9), transparent 52%);\n}\n\n.panel__header {\n  position: relative;\n  z-index: 1;\n  padding: var(--space-lg) var(--space-lg) var(--space-md);\n  border-bottom: 1px solid rgba(31, 41, 55, 0.85);\n  backdrop-filter: blur(16px);\n  background: radial-gradient(circle at top left, rgba(30, 64, 175, 0.2), rgba(15, 23, 42, 0.94));\n}\n\n.panel__header--secondary {\n  background: radial-gradient(circle at top right, rgba(56, 189, 248, 0.16), rgba(15, 23, 42, 0.96));\n}\n\n.panel__title {\n  margin: 0 0 0.375rem;\n  font-size: 1.1rem;\n  text-transform: uppercase;\n  letter-spacing: 0.16em;\n  color: var(--color-heading);\n}\n\n.panel__subtitle {\n  margin: 0;\n  font-size: 0.85rem;\n  color: var(--color-text-muted);\n}\n\n.panel__content {\n  position: relative;\n  z-index: 1;\n  padding: var(--space-md) var(--space-lg) var(--space-lg);\n  display: flex;\n  flex-direction: column;\n  gap: var(--space-md);\n}\n\n/* Empty form styling */\n\n.design-form {\n  position: relative;\n  z-index: 1;\n  flex: 1;\n  margin: var(--space-md) var(--space-lg) var(--space-lg);\n  border-radius: calc(var(--radius-lg) + 2px);\n  border: 1px dashed rgba(55, 65, 81, 0.9);\n  background-image:\n    linear-gradient(135deg, rgba(15, 23, 42, 0.9), rgba(15, 23, 42, 0.95)),\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.08), transparent 55%),\n    radial-gradient(circle at bottom right, rgba(8, 47, 73, 0.85), transparent 55%);\n  box-shadow:\n    inset 0 0 0 1px rgba(15, 23, 42, 0.9),\n    0 18px 40px rgba(15, 23, 42, 0.85);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  padding: var(--space-lg);\n  overflow: hidden;\n}\n\n.design-form::before {\n  content: \"Empty form\";\n  position: absolute;\n  top: 0.9rem;\n  left: 1.25rem;\n  padding: 0.18rem 0.65rem;\n  border-radius: var(--radius-pill);\n  border: 1px solid rgba(55, 65, 81, 0.9);\n  background: radial-gradient(circle at top left, rgba(30, 64, 175, 0.65), rgba(15, 23, 42, 0.98));\n  color: var(--color-text-muted);\n  font-size: 0.7rem;\n  text-transform: uppercase;\n  letter-spacing: 0.18em;\n}\n\n.design-form::after {\n  content: \"Add your fields here via HTML, then refine spacing and layout in design.css.\";\n  max-width: 20rem;\n  text-align: center;\n  color: var(--color-text-muted);\n  font-size: 0.85rem;\n  line-height: 1.55;\n}\n\n/* Instructions */\n\n.instructions {\n  margin: 0;\n  padding-left: 1.2rem;\n  display: flex;\n  flex-direction: column;\n  gap: 0.4rem;\n  color: var(--color-text-muted);\n  font-size: 0.88rem;\n}\n\n.instructions__item code {\n  font-family: \"JetBrains Mono\", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, \"Liberation Mono\", \"Courier New\", monospace;\n  font-size: 0.8rem;\n  padding: 0.08rem 0.4rem;\n  border-radius: 999px;\n  border: 1px solid rgba(55, 65, 81, 0.9);\n  background: rgba(15, 23, 42, 0.9);\n  color: var(--color-heading);\n}\n\n/* Button */\n\n.button {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 0.35rem;\n  padding: 0.6rem 1.3rem;\n  border-radius: var(--radius-pill);\n  border: 1px solid rgba(56, 189, 248, 0.8);\n  font-size: 0.86rem;\n  font-weight: 500;\n  text-decoration: none;\n  cursor: pointer;\n  transition:\n    background 160ms ease,\n    border-color 160ms ease,\n    box-shadow 160ms ease,\n    transform 120ms ease;\n  position: relative;\n  overflow: hidden;\n}\n\n.button--primary {\n  background: radial-gradient(circle at top left, rgba(56, 189, 248, 0.16), rgba(8, 47, 73, 0.98));\n  color: var(--color-heading);\n  box-shadow: 0 10px 30px rgba(15, 23, 42, 0.9);\n}\n\n.button--primary::after {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background: linear-gradient(120deg, rgba(56, 189, 248, 0.4), transparent 60%);\n  opacity: 0;\n  transform: translateX(-30%);\n  transition:\n    opacity 180ms ease,\n    transform 220ms ease-out;\n}\n\n.button--primary:hover::after {\n  opacity: 1;\n  transform: translateX(10%);\n}\n\n.button--primary:hover {\n  background: radial-gradient(circle at top left, rgba(56, 189, 248, 0.26), rgba(8, 47, 73, 1));\n  border-color: rgba(56, 189, 248, 0.95);\n  box-shadow:\n    0 16px 40px rgba(15, 23, 42, 0.96),\n    0 0 0 1px rgba(56, 189, 248, 0.45);\n  transform: translateY(-1px);\n}\n\n.button--primary:active {\n  transform: translateY(0);\n  box-shadow: 0 8px 22px rgba(15, 23, 42, 0.9);\n}\n\n/* Responsive */\n\n@media (max-width: 960px) {\n  body {\n    padding: var(--space-md);\n  }\n\n  .layout {\n    grid-template-columns: minmax(0, 1fr);\n    max-height: none;\n  }\n\n  .panel {\n    max-height: none;\n  }\n\n  .design-form {\n    min-height: 220px;\n  }\n}\n\n@media (max-width: 640px) {\n  body {\n    padding: var(--space-sm);\n  }\n\n  .panel__header {\n    padding: var(--space-md);\n  }\n\n  .panel__content {\n    padding: var(--space-md);\n  }\n\n  .design-form {\n    margin-inline: var(--space-md);\n  }\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Design Page</title>\n  <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n  <main class=\"layout\">\n    <section class=\"panel panel--left\">\n      <header class=\"panel__header\">\n        <h1 class=\"panel__title\">Form Designer</h1>\n        <p class=\"panel__subtitle\">This form is intentionally empty. Use this page to style and structure your layout.</p>\n      </header>\n\n      <form class=\"design-form\"></form>\n    </section>\n\n    <section class=\"panel panel--right\">\n      <header class=\"panel__header panel__header--secondary\">\n        <h2 class=\"panel__title\">Instructions</h2>\n      </header>\n      <div class=\"panel__content\">\n        <ol class=\"instructions\">\n          <li class=\"instructions__item\">Open <code>design.css</code> to style the empty form on the left.</li>\n          <li class=\"instructions__item\">Adjust spacing, colors, and typography to match your design system.</li>\n          <li class=\"instructions__item\">Use the preview page (<code>preview.html</code>) to see a live form submission flow.</li>\n        </ol>\n\n        <a href=\"preview.html\" class=\"button button--primary\">Go to Preview</a>\n      </div>\n    </section>\n  </main>\n\n  <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { Question } from './common/Question.js';\n\nconst form = document.querySelector('.design-form');\n\nif (form) {\n  const addButton = document.createElement('button');\n  addButton.type = 'button';\n  addButton.className = 'add-question';\n  addButton.textContent = 'Add Question';\n  form.parentElement?.insertBefore(addButton, form);\n\n  let questionCount = 0;\n\n  addButton.addEventListener('click', () => {\n    questionCount += 1;\n    const id = Math.random().toString(16).slice(2, 8).toUpperCase();\n    const title = `Question ${questionCount}`;\n    const name = `q-${id}`;\n    const q = new Question(title, name);\n    form.prepend(q.root);\n  });\n\n  form.addEventListener('click', () => {\n    const pulse = document.createElement('span');\n    pulse.className = 'design-form__pulse';\n    form.appendChild(pulse);\n\n    // Trigger reflow for animation restart\n    // eslint-disable-next-line no-unused-expressions\n    pulse.offsetHeight;\n    pulse.classList.add('design-form__pulse--active');\n\n    setTimeout(() => {\n      pulse.remove();\n    }, 600);\n  });\n}\n\nconst style = document.createElement('style');\nstyle.textContent = `\n  .design-form__pulse {\n    position: absolute;\n    inset: 50%;\n    width: 0;\n    height: 0;\n    border-radius: 999px;\n    border: 1px solid rgba(56, 189, 248, 0.65);\n    transform: translate(-50%, -50%);\n    opacity: 0;\n    pointer-events: none;\n  }\n\n  .design-form__pulse--active {\n    animation: design-form-pulse 0.6s ease-out forwards;\n  }\n\n  @keyframes design-form-pulse {\n    0% {\n      width: 0;\n      height: 0;\n      opacity: 0.9;\n    }\n    80% {\n      width: 240%;\n      height: 220%;\n      opacity: 0.2;\n    }\n    100% {\n      width: 260%;\n      height: 240%;\n      opacity: 0;\n    }\n  }\n`;\ndocument.head.appendChild(style);",
    "preview.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\n:root {\n  --color-bg: #020617;\n  --color-shell: #020617;\n  --color-shell-border: #1f2937;\n  --color-shell-highlight: rgba(56, 189, 248, 0.3);\n  --color-screen: #020617;\n  --color-primary: #38bdf8;\n  --color-primary-strong: rgba(56, 189, 248, 0.9);\n  --color-primary-soft: rgba(56, 189, 248, 0.14);\n  --color-danger: #fb7185;\n  --color-success: #4ade80;\n  --color-text: #e5e7eb;\n  --color-text-muted: #9ca3af;\n  --color-log-border: #111827;\n  --shadow-shell: 0 26px 70px rgba(8, 7, 30, 0.95);\n  --radius-shell: 34px;\n  --radius-inner: 22px;\n  --radius-pill: 999px;\n  --space-xs: 0.35rem;\n  --space-sm: 0.7rem;\n  --space-md: 1.3rem;\n  --space-lg: 2.1rem;\n  --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  height: 100%;\n}\n\nbody {\n  background: radial-gradient(circle at top center, #0b1120, #020617 50%, #000);\n  color: var(--color-text);\n  font-family: var(--font-sans);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  padding: var(--space-lg);\n}\n\n.shell {\n  display: grid;\n  grid-template-columns: minmax(0, 3fr) minmax(0, 2.1fr);\n  gap: var(--space-lg);\n  width: 100%;\n  max-width: 1120px;\n  align-items: stretch;\n}\n\n/* Device */\n\n.device {\n  position: relative;\n  border-radius: var(--radius-shell);\n  padding: 10px;\n  background:\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.22), transparent 62%),\n    radial-gradient(circle at bottom right, rgba(15, 23, 42, 0.98), #020617);\n  box-shadow: var(--shadow-shell);\n  border: 1px solid rgba(15, 23, 42, 0.95);\n}\n\n.device::before {\n  content: \"\";\n  position: absolute;\n  inset: 8px;\n  border-radius: calc(var(--radius-shell) - 8px);\n  border: 1px solid rgba(148, 163, 184, 0.25);\n  pointer-events: none;\n  mix-blend-mode: screen;\n}\n\n.device__body {\n  position: relative;\n  border-radius: var(--radius-inner);\n  border: 1px solid rgba(15, 23, 42, 0.9);\n  background:\n    radial-gradient(circle at top left, rgba(15, 23, 42, 0.92), rgba(15, 23, 42, 0.96)),\n    radial-gradient(circle at bottom right, rgba(15, 23, 42, 0.96), #020617);\n  padding: var(--space-md) var(--space-md) var(--space-lg);\n  display: flex;\n  flex-direction: column;\n  gap: var(--space-md);\n}\n\n/* Header */\n\n.device__header {\n  position: relative;\n  display: grid;\n  grid-template-columns: auto 1fr auto;\n  align-items: center;\n  column-gap: 0.7rem;\n  border-radius: calc(var(--radius-inner) - 4px) calc(var(--radius-inner) - 4px) 0 0;\n  padding: 0.8rem 1.1rem;\n  margin-bottom: 0.2rem;\n  border: 1px solid rgba(15, 23, 42, 0.9);\n  border-bottom: none;\n  background:\n    linear-gradient(120deg, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.9)),\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.2), rgba(15, 23, 42, 0.9));\n  backdrop-filter: blur(16px);\n}\n\n.device__header::before {\n  content: \"\";\n  position: absolute;\n  inset-inline: 3.4rem;\n  top: 0.45rem;\n  height: 0.35rem;\n  border-radius: 999px;\n  background: radial-gradient(circle at center, rgba(148, 163, 184, 0.9), rgba(31, 41, 55, 0.4));\n  opacity: 0.7;\n}\n\n.device__signal {\n  width: 6px;\n  height: 18px;\n  border-radius: 999px;\n  background: rgba(30, 64, 175, 0.7);\n  border: 1px solid rgba(15, 23, 42, 0.9);\n  box-shadow:\n    inset 0 0 0 1px rgba(15, 23, 42, 0.9),\n    0 0 12px rgba(37, 99, 235, 0.4);\n}\n\n.device__signal + .device__signal {\n  margin-left: 4px;\n  height: 14px;\n  opacity: 0.8;\n}\n\n.device__signal--strong {\n  height: 22px;\n  background: radial-gradient(circle at top, rgba(56, 189, 248, 0.8), rgba(37, 99, 235, 0.8));\n  box-shadow:\n    inset 0 0 0 1px rgba(15, 23, 42, 0.9),\n    0 0 18px rgba(56, 189, 248, 0.8);\n}\n\n.device__title {\n  justify-self: center;\n  font-size: 0.78rem;\n  text-transform: uppercase;\n  letter-spacing: 0.22em;\n  color: #e2e8f0;\n}\n\n.device__status {\n  justify-self: end;\n  font-size: 0.75rem;\n  padding: 0.16rem 0.58rem;\n  border-radius: var(--radius-pill);\n  border: 1px solid rgba(15, 23, 42, 0.95);\n  background: radial-gradient(circle at top left, rgba(15, 23, 42, 0.92), rgba(15, 23, 42, 0.98));\n  color: var(--color-text-muted);\n}\n\n.device__status[data-status=\"submitting\"] {\n  color: var(--color-primary);\n  border-color: rgba(56, 189, 248, 0.7);\n  box-shadow: 0 0 18px rgba(56, 189, 248, 0.5);\n}\n\n.device__status[data-status=\"success\"] {\n  color: var(--color-success);\n  border-color: rgba(34, 197, 94, 0.6);\n  box-shadow: 0 0 18px rgba(34, 197, 94, 0.5);\n}\n\n.device__status[data-status=\"error\"] {\n  color: var(--color-danger);\n  border-color: rgba(248, 113, 113, 0.6);\n  box-shadow: 0 0 18px rgba(248, 113, 113, 0.4);\n}\n\n/* Hint */\n\n.device__hint {\n  font-size: 0.86rem;\n  line-height: 1.55;\n  color: var(--color-text-muted);\n  padding: 0.8rem 0.9rem;\n  border-radius: calc(var(--radius-inner) - 10px);\n  border: 1px solid rgba(31, 41, 55, 0.9);\n  background:\n    linear-gradient(135deg, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.92)),\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.14), rgba(15, 23, 42, 0.96));\n}\n\n/* Preview form */\n\n.preview-form {\n  margin-top: 0.4rem;\n  padding: 1.2rem 1rem 1.4rem;\n  border-radius: calc(var(--radius-inner) - 10px);\n  border: 1px solid rgba(31, 41, 55, 0.95);\n  background:\n    radial-gradient(circle at top left, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.98)),\n    radial-gradient(circle at bottom right, rgba(15, 23, 42, 0.96), #020617);\n  display: flex;\n  justify-content: center;\n  align-items: center;\n}\n\n/* Submit button */\n\n.preview-form__submit {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 0.35rem;\n  padding: 0.55rem 1.4rem;\n  border-radius: 999px;\n  border: 1px solid rgba(56, 189, 248, 0.85);\n  background:\n    linear-gradient(140deg, rgba(8, 47, 73, 1), rgba(37, 99, 235, 0.9)),\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.35), transparent 60%);\n  color: #e5f4ff;\n  font-size: 0.86rem;\n  font-weight: 500;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  cursor: pointer;\n  position: relative;\n  overflow: hidden;\n  box-shadow:\n    0 14px 30px rgba(15, 23, 42, 0.96),\n    0 0 0 1px rgba(15, 23, 42, 1);\n  transition:\n    transform 120ms ease-out,\n    box-shadow 150ms ease-out,\n    border-color 150ms ease-out,\n    background 180ms ease-out;\n}\n\n.preview-form__submit::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background: linear-gradient(120deg, rgba(56, 189, 248, 0.6), transparent 60%);\n  opacity: 0;\n  transform: translateX(-30%);\n  transition:\n    opacity 180ms ease,\n    transform 220ms ease-out;\n}\n\n.preview-form__submit:hover::before {\n  opacity: 1;\n  transform: translateX(10%);\n}\n\n.preview-form__submit:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 18px 40px rgba(15, 23, 42, 0.98),\n    0 0 0 1px rgba(56, 189, 248, 0.7);\n  border-color: rgba(56, 189, 248, 0.98);\n}\n\n.preview-form__submit:active {\n  transform: translateY(0);\n  box-shadow:\n    0 10px 22px rgba(15, 23, 42, 0.96),\n    0 0 0 1px rgba(15, 23, 42, 1);\n}\n\n.preview-form__submit:disabled {\n  opacity: 0.6;\n  cursor: default;\n  box-shadow: 0 10px 24px rgba(15, 23, 42, 0.9);\n}\n\n/* Panel info + log */\n\n.panel-info {\n  border-radius: 24px;\n  padding: 1.1rem 1.2rem 1.4rem;\n  border: 1px solid rgba(31, 41, 55, 0.9);\n  background:\n    radial-gradient(circle at top right, rgba(56, 189, 248, 0.14), transparent 60%),\n    linear-gradient(145deg, rgba(15, 23, 42, 0.98), rgba(15, 23, 42, 0.98));\n  display: flex;\n  flex-direction: column;\n  gap: 0.9rem;\n}\n\n.panel-info__title {\n  margin: 0;\n  font-size: 0.9rem;\n  text-transform: uppercase;\n  letter-spacing: 0.18em;\n  color: #e5e7eb;\n}\n\n.log {\n  list-style: none;\n  padding: 0.4rem 0.3rem 0.3rem;\n  margin: 0;\n  border-radius: 16px;\n  border: 1px solid rgba(15, 23, 42, 0.95);\n  background: radial-gradient(circle at top left, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.98));\n  display: flex;\n  flex-direction: column;\n  gap: 0.35rem;\n  max-height: 320px;\n  overflow: auto;\n}\n\n.log__item {\n  position: relative;\n  padding: 0.32rem 0.62rem 0.32rem 1.25rem;\n  border-radius: 999px;\n  font-size: 0.78rem;\n  color: var(--color-text-muted);\n  border: 1px solid rgba(31, 41, 55, 0.95);\n  background:\n    linear-gradient(135deg, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.98)),\n    radial-gradient(circle at top left, rgba(15, 23, 42, 0.98), rgba(15, 23, 42, 1));\n}\n\n.log__item::before {\n  content: \"\";\n  position: absolute;\n  left: 0.55rem;\n  top: 50%;\n  transform: translateY(-50%);\n  width: 6px;\n  height: 6px;\n  border-radius: 999px;\n  background: rgba(156, 163, 175, 0.9);\n  box-shadow: 0 0 12px rgba(148, 163, 184, 0.7);\n}\n\n.log__item--success {\n  color: #bbf7d0;\n  border-color: rgba(34, 197, 94, 0.45);\n  background:\n    linear-gradient(135deg, rgba(22, 163, 74, 0.18), rgba(15, 23, 42, 0.98));\n}\n\n.log__item--success::before {\n  background: rgba(34, 197, 94, 0.95);\n  box-shadow: 0 0 14px rgba(34, 197, 94, 0.9);\n}\n\n.log__item--error {\n  color: #fecaca;\n  border-color: rgba(248, 113, 113, 0.45);\n  background:\n    linear-gradient(135deg, rgba(248, 113, 113, 0.16), rgba(15, 23, 42, 0.98));\n}\n\n.log__item--error::before {\n  background: rgba(248, 113, 113, 0.95);\n  box-shadow: 0 0 14px rgba(248, 113, 113, 0.9);\n}\n\n/* Responsive */\n\n@media (max-width: 960px) {\n  body {\n    padding: var(--space-md);\n  }\n\n  .shell {\n    grid-template-columns: minmax(0, 1fr);\n  }\n\n  .panel-info {\n    order: -1;\n  }\n}\n\n@media (max-width: 640px) {\n  body {\n    padding: var(--space-sm);\n  }\n\n  .device {\n    border-radius: 26px;\n  }\n\n  .device__body {\n    padding-inline: 0.9rem;\n  }\n\n  .panel-info {\n    padding-inline: 0.9rem;\n  }\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Preview Page</title>\n  <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n  <main class=\"shell\">\n    <section class=\"device\">\n      <header class=\"device__header\">\n        <div class=\"device__signal\"></div>\n        <div class=\"device__signal\"></div>\n        <div class=\"device__signal device__signal--strong\"></div>\n        <span class=\"device__title\">Form Preview</span>\n        <span class=\"device__status\" data-status=\"idle\">Idle</span>\n      </header>\n\n      <section class=\"device__body\">\n        <div class=\"device__hint\">\n          This page contains a minimal form that submits with a single button.\n        </div>\n\n        <form class=\"preview-form\" action=\"submit\" method=\"post\">\n        </form>\n      </section>\n    </section>\n\n    <aside class=\"panel-info\">\n      <h2 class=\"panel-info__title\">Submission log</h2>\n      <ul class=\"log\" id=\"log\"></ul>\n    </aside>\n  </main>\n\n  <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "const form = document.querySelector('.preview-form');\nconst statusEl = document.querySelector('.device__status');\nconst log = document.getElementById('log');\n\nif (form) {\n  const button = document.createElement('button');\n  button.type = 'submit';\n  button.className = 'preview-form__submit';\n  button.textContent = 'Submit';\n  form.appendChild(button);\n\n  form.addEventListener('submit', (event) => {\n    event.preventDefault();\n    if (!button.disabled) {\n      simulateSubmit(button);\n    }\n  });\n}\n\nfunction simulateSubmit(button) {\n  button.disabled = true;\n  setStatus('submitting');\n\n  const start = new Date();\n  const id = Math.random().toString(16).slice(2, 8).toUpperCase();\n\n  const li = document.createElement('li');\n  li.className = 'log__item';\n  li.textContent = `[${start.toLocaleTimeString()}] Sending request #${id}…`;\n  log?.prepend(li);\n\n  const duration = 650 + Math.random() * 900;\n\n  setTimeout(() => {\n    const success = Math.random() > 0.15;\n    const end = new Date();\n    const ms = end.getTime() - start.getTime();\n\n    if (success) {\n      li.classList.add('log__item--success');\n      li.textContent = `[${end.toLocaleTimeString()}] Request #${id} completed in ${ms}ms.`;\n      setStatus('success');\n    } else {\n      li.classList.add('log__item--error');\n      li.textContent = `[${end.toLocaleTimeString()}] Request #${id} failed after ${ms}ms.`;\n      setStatus('error');\n    }\n\n    button.disabled = false;\n\n    setTimeout(() => {\n      setStatus('idle');\n    }, 900);\n  }, duration);\n}\n\nfunction setStatus(kind) {\n  if (!statusEl) return;\n  const map = {\n    idle: 'Idle',\n    submitting: 'Submitting…',\n    success: 'Success',\n    error: 'Error',\n  };\n  statusEl.dataset.status = kind;\n  statusEl.textContent = map[kind] ?? 'Idle';\n}"
  },
  "type": "normal",
  "task": "In design page, a Question title is clicked to edit (contenteditable=true) in place. In preview page, title can not be edited. Append 'Question.root' with a config panel (class 'q-config') containing a button (class 'q-remove') clicked to remove the question from the form. Config panel should be hidden in preview page."
}
```
        
        
*Response (265 outputTokens):*


```js
common/Question.js
export class Question {
  constructor(title, name, preview = false) {
    this.title = title;
    this.name = name;
    this.preview = preview;
    this.root = document.createElement('fieldset');
    this.root.className = 'q';
    this.root.id = this.name;

    const legend = document.createElement('legend');
    legend.className = 'q-title';
    legend.textContent = this.title;
    if (!this.preview) {
      legend.contentEditable = 'true';
    }

    const body = document.createElement('div');
    body.className = 'q-body';

    const config = document.createElement('div');
    config.className = 'q-config';
    if (this.preview) {
      config.hidden = true;
    }
    const removeButton = document.createElement('button');
    removeButton.type = 'button';
    removeButton.className = 'q-remove';
    removeButton.textContent = 'Remove';
    removeButton.addEventListener('click', () => {
      this.root.remove();
    });
    config.appendChild(removeButton);

    this.root.appendChild(legend);
    this.root.appendChild(body);
    this.root.appendChild(config);
  }
}
```
  
  





			  
			  

### task-3
				
#### 1st Attempt ✅
        
*Description:*
Class SurveyDesign constructor params are: formSelector (string), title (string). Method 'prependQuestion(question)' and 'appendQuestion(question)' are used to prepend/append a 'question.root' to the form (got by param 'formSelector'). Save codes to 'common/SurveyDesign.js' imported by 'design.js'. Move '.add-question' button codes to 'common/SurveyDesign.js' which should import './Question.js'.
        

*Screenshot:*
![screenshot-task-3-0](./task-3-1.png)

        
    
*Request (11741 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n    this.root = document.createElement('fieldset');\n    this.root.className = 'q';\n    this.root.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    const config = document.createElement('div');\n    config.className = 'q-config';\n    if (this.preview) {\n      config.hidden = true;\n    }\n    const removeButton = document.createElement('button');\n    removeButton.type = 'button';\n    removeButton.className = 'q-remove';\n    removeButton.textContent = 'Remove';\n    removeButton.addEventListener('click', () => {\n      this.root.remove();\n    });\n    config.appendChild(removeButton);\n\n    this.root.appendChild(legend);\n    this.root.appendChild(body);\n    this.root.appendChild(config);\n  }\n}",
    "design.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\n:root {\n  --color-bg: #0f172a;\n  --color-surface: #020617;\n  --color-surface-alt: #020617;\n  --color-border: #1f2937;\n  --color-border-subtle: #111827;\n  --color-accent: #38bdf8;\n  --color-accent-soft: rgba(56, 189, 248, 0.12);\n  --color-accent-strong: rgba(56, 189, 248, 0.6);\n  --color-text: #e5e7eb;\n  --color-text-muted: #9ca3af;\n  --color-heading: #f9fafb;\n  --shadow-soft: 0 18px 45px rgba(15, 23, 42, 0.85);\n  --radius-lg: 18px;\n  --radius-xl: 24px;\n  --radius-pill: 999px;\n  --space-xs: 0.375rem;\n  --space-sm: 0.75rem;\n  --space-md: 1.25rem;\n  --space-lg: 2rem;\n  --space-xl: 3rem;\n  --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  height: 100%;\n}\n\nbody {\n  font-family: var(--font-sans);\n  background: radial-gradient(circle at top left, #0b1120, #020617 54%, #000000);\n  color: var(--color-text);\n  display: flex;\n  align-items: stretch;\n  justify-content: center;\n  padding: var(--space-lg);\n}\n\n.layout {\n  display: grid;\n  grid-template-columns: minmax(0, 3fr) minmax(0, 2.5fr);\n  gap: var(--space-lg);\n  width: 100%;\n  max-width: 1120px;\n  height: 100%;\n  max-height: 640px;\n}\n\n.panel {\n  border-radius: var(--radius-xl);\n  background: radial-gradient(circle at top left, #020617, #020617 36%, #020617);\n  position: relative;\n  overflow: hidden;\n  border: 1px solid var(--color-border-subtle);\n  box-shadow: var(--shadow-soft);\n  display: flex;\n  flex-direction: column;\n}\n\n.panel::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background:\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.14), transparent 58%),\n    radial-gradient(circle at bottom right, rgba(8, 47, 73, 0.9), transparent 58%);\n  opacity: 0.75;\n  mix-blend-mode: screen;\n  pointer-events: none;\n}\n\n.panel--right {\n  background: linear-gradient(145deg, #020617, #020617 54%, #020617);\n}\n\n.panel--right::before {\n  background:\n    radial-gradient(circle at top right, rgba(56, 189, 248, 0.16), transparent 65%),\n    radial-gradient(circle at bottom left, rgba(8, 47, 73, 0.9), transparent 52%);\n}\n\n.panel__header {\n  position: relative;\n  z-index: 1;\n  padding: var(--space-lg) var(--space-lg) var(--space-md);\n  border-bottom: 1px solid rgba(31, 41, 55, 0.85);\n  backdrop-filter: blur(16px);\n  background: radial-gradient(circle at top left, rgba(30, 64, 175, 0.2), rgba(15, 23, 42, 0.94));\n}\n\n.panel__header--secondary {\n  background: radial-gradient(circle at top right, rgba(56, 189, 248, 0.16), rgba(15, 23, 42, 0.96));\n}\n\n.panel__title {\n  margin: 0 0 0.375rem;\n  font-size: 1.1rem;\n  text-transform: uppercase;\n  letter-spacing: 0.16em;\n  color: var(--color-heading);\n}\n\n.panel__subtitle {\n  margin: 0;\n  font-size: 0.85rem;\n  color: var(--color-text-muted);\n}\n\n.panel__content {\n  position: relative;\n  z-index: 1;\n  padding: var(--space-md) var(--space-lg) var(--space-lg);\n  display: flex;\n  flex-direction: column;\n  gap: var(--space-md);\n}\n\n/* Empty form styling */\n\n.design-form {\n  position: relative;\n  z-index: 1;\n  flex: 1;\n  margin: var(--space-md) var(--space-lg) var(--space-lg);\n  border-radius: calc(var(--radius-lg) + 2px);\n  border: 1px dashed rgba(55, 65, 81, 0.9);\n  background-image:\n    linear-gradient(135deg, rgba(15, 23, 42, 0.9), rgba(15, 23, 42, 0.95)),\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.08), transparent 55%),\n    radial-gradient(circle at bottom right, rgba(8, 47, 73, 0.85), transparent 55%);\n  box-shadow:\n    inset 0 0 0 1px rgba(15, 23, 42, 0.9),\n    0 18px 40px rgba(15, 23, 42, 0.85);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  padding: var(--space-lg);\n  overflow: hidden;\n}\n\n.design-form::before {\n  content: \"Empty form\";\n  position: absolute;\n  top: 0.9rem;\n  left: 1.25rem;\n  padding: 0.18rem 0.65rem;\n  border-radius: var(--radius-pill);\n  border: 1px solid rgba(55, 65, 81, 0.9);\n  background: radial-gradient(circle at top left, rgba(30, 64, 175, 0.65), rgba(15, 23, 42, 0.98));\n  color: var(--color-text-muted);\n  font-size: 0.7rem;\n  text-transform: uppercase;\n  letter-spacing: 0.18em;\n}\n\n.design-form::after {\n  content: \"Add your fields here via HTML, then refine spacing and layout in design.css.\";\n  max-width: 20rem;\n  text-align: center;\n  color: var(--color-text-muted);\n  font-size: 0.85rem;\n  line-height: 1.55;\n}\n\n/* Instructions */\n\n.instructions {\n  margin: 0;\n  padding-left: 1.2rem;\n  display: flex;\n  flex-direction: column;\n  gap: 0.4rem;\n  color: var(--color-text-muted);\n  font-size: 0.88rem;\n}\n\n.instructions__item code {\n  font-family: \"JetBrains Mono\", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, \"Liberation Mono\", \"Courier New\", monospace;\n  font-size: 0.8rem;\n  padding: 0.08rem 0.4rem;\n  border-radius: 999px;\n  border: 1px solid rgba(55, 65, 81, 0.9);\n  background: rgba(15, 23, 42, 0.9);\n  color: var(--color-heading);\n}\n\n/* Button */\n\n.button {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 0.35rem;\n  padding: 0.6rem 1.3rem;\n  border-radius: var(--radius-pill);\n  border: 1px solid rgba(56, 189, 248, 0.8);\n  font-size: 0.86rem;\n  font-weight: 500;\n  text-decoration: none;\n  cursor: pointer;\n  transition:\n    background 160ms ease,\n    border-color 160ms ease,\n    box-shadow 160ms ease,\n    transform 120ms ease;\n  position: relative;\n  overflow: hidden;\n}\n\n.button--primary {\n  background: radial-gradient(circle at top left, rgba(56, 189, 248, 0.16), rgba(8, 47, 73, 0.98));\n  color: var(--color-heading);\n  box-shadow: 0 10px 30px rgba(15, 23, 42, 0.9);\n}\n\n.button--primary::after {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background: linear-gradient(120deg, rgba(56, 189, 248, 0.4), transparent 60%);\n  opacity: 0;\n  transform: translateX(-30%);\n  transition:\n    opacity 180ms ease,\n    transform 220ms ease-out;\n}\n\n.button--primary:hover::after {\n  opacity: 1;\n  transform: translateX(10%);\n}\n\n.button--primary:hover {\n  background: radial-gradient(circle at top left, rgba(56, 189, 248, 0.26), rgba(8, 47, 73, 1));\n  border-color: rgba(56, 189, 248, 0.95);\n  box-shadow:\n    0 16px 40px rgba(15, 23, 42, 0.96),\n    0 0 0 1px rgba(56, 189, 248, 0.45);\n  transform: translateY(-1px);\n}\n\n.button--primary:active {\n  transform: translateY(0);\n  box-shadow: 0 8px 22px rgba(15, 23, 42, 0.9);\n}\n\n/* Responsive */\n\n@media (max-width: 960px) {\n  body {\n    padding: var(--space-md);\n  }\n\n  .layout {\n    grid-template-columns: minmax(0, 1fr);\n    max-height: none;\n  }\n\n  .panel {\n    max-height: none;\n  }\n\n  .design-form {\n    min-height: 220px;\n  }\n}\n\n@media (max-width: 640px) {\n  body {\n    padding: var(--space-sm);\n  }\n\n  .panel__header {\n    padding: var(--space-md);\n  }\n\n  .panel__content {\n    padding: var(--space-md);\n  }\n\n  .design-form {\n    margin-inline: var(--space-md);\n  }\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Design Page</title>\n  <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n  <main class=\"layout\">\n    <section class=\"panel panel--left\">\n      <header class=\"panel__header\">\n        <h1 class=\"panel__title\">Form Designer</h1>\n        <p class=\"panel__subtitle\">This form is intentionally empty. Use this page to style and structure your layout.</p>\n      </header>\n\n      <form class=\"design-form\"></form>\n    </section>\n\n    <section class=\"panel panel--right\">\n      <header class=\"panel__header panel__header--secondary\">\n        <h2 class=\"panel__title\">Instructions</h2>\n      </header>\n      <div class=\"panel__content\">\n        <ol class=\"instructions\">\n          <li class=\"instructions__item\">Open <code>design.css</code> to style the empty form on the left.</li>\n          <li class=\"instructions__item\">Adjust spacing, colors, and typography to match your design system.</li>\n          <li class=\"instructions__item\">Use the preview page (<code>preview.html</code>) to see a live form submission flow.</li>\n        </ol>\n\n        <a href=\"preview.html\" class=\"button button--primary\">Go to Preview</a>\n      </div>\n    </section>\n  </main>\n\n  <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { Question } from './common/Question.js';\n\nconst form = document.querySelector('.design-form');\n\nif (form) {\n  const addButton = document.createElement('button');\n  addButton.type = 'button';\n  addButton.className = 'add-question';\n  addButton.textContent = 'Add Question';\n  form.parentElement?.insertBefore(addButton, form);\n\n  let questionCount = 0;\n\n  addButton.addEventListener('click', () => {\n    questionCount += 1;\n    const id = Math.random().toString(16).slice(2, 8).toUpperCase();\n    const title = `Question ${questionCount}`;\n    const name = `q-${id}`;\n    const q = new Question(title, name);\n    form.prepend(q.root);\n  });\n\n  form.addEventListener('click', () => {\n    const pulse = document.createElement('span');\n    pulse.className = 'design-form__pulse';\n    form.appendChild(pulse);\n\n    // Trigger reflow for animation restart\n    // eslint-disable-next-line no-unused-expressions\n    pulse.offsetHeight;\n    pulse.classList.add('design-form__pulse--active');\n\n    setTimeout(() => {\n      pulse.remove();\n    }, 600);\n  });\n}\n\nconst style = document.createElement('style');\nstyle.textContent = `\n  .design-form__pulse {\n    position: absolute;\n    inset: 50%;\n    width: 0;\n    height: 0;\n    border-radius: 999px;\n    border: 1px solid rgba(56, 189, 248, 0.65);\n    transform: translate(-50%, -50%);\n    opacity: 0;\n    pointer-events: none;\n  }\n\n  .design-form__pulse--active {\n    animation: design-form-pulse 0.6s ease-out forwards;\n  }\n\n  @keyframes design-form-pulse {\n    0% {\n      width: 0;\n      height: 0;\n      opacity: 0.9;\n    }\n    80% {\n      width: 240%;\n      height: 220%;\n      opacity: 0.2;\n    }\n    100% {\n      width: 260%;\n      height: 240%;\n      opacity: 0;\n    }\n  }\n`;\ndocument.head.appendChild(style);",
    "preview.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\n:root {\n  --color-bg: #020617;\n  --color-shell: #020617;\n  --color-shell-border: #1f2937;\n  --color-shell-highlight: rgba(56, 189, 248, 0.3);\n  --color-screen: #020617;\n  --color-primary: #38bdf8;\n  --color-primary-strong: rgba(56, 189, 248, 0.9);\n  --color-primary-soft: rgba(56, 189, 248, 0.14);\n  --color-danger: #fb7185;\n  --color-success: #4ade80;\n  --color-text: #e5e7eb;\n  --color-text-muted: #9ca3af;\n  --color-log-border: #111827;\n  --shadow-shell: 0 26px 70px rgba(8, 7, 30, 0.95);\n  --radius-shell: 34px;\n  --radius-inner: 22px;\n  --radius-pill: 999px;\n  --space-xs: 0.35rem;\n  --space-sm: 0.7rem;\n  --space-md: 1.3rem;\n  --space-lg: 2.1rem;\n  --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  height: 100%;\n}\n\nbody {\n  background: radial-gradient(circle at top center, #0b1120, #020617 50%, #000);\n  color: var(--color-text);\n  font-family: var(--font-sans);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  padding: var(--space-lg);\n}\n\n.shell {\n  display: grid;\n  grid-template-columns: minmax(0, 3fr) minmax(0, 2.1fr);\n  gap: var(--space-lg);\n  width: 100%;\n  max-width: 1120px;\n  align-items: stretch;\n}\n\n/* Device */\n\n.device {\n  position: relative;\n  border-radius: var(--radius-shell);\n  padding: 10px;\n  background:\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.22), transparent 62%),\n    radial-gradient(circle at bottom right, rgba(15, 23, 42, 0.98), #020617);\n  box-shadow: var(--shadow-shell);\n  border: 1px solid rgba(15, 23, 42, 0.95);\n}\n\n.device::before {\n  content: \"\";\n  position: absolute;\n  inset: 8px;\n  border-radius: calc(var(--radius-shell) - 8px);\n  border: 1px solid rgba(148, 163, 184, 0.25);\n  pointer-events: none;\n  mix-blend-mode: screen;\n}\n\n.device__body {\n  position: relative;\n  border-radius: var(--radius-inner);\n  border: 1px solid rgba(15, 23, 42, 0.9);\n  background:\n    radial-gradient(circle at top left, rgba(15, 23, 42, 0.92), rgba(15, 23, 42, 0.96)),\n    radial-gradient(circle at bottom right, rgba(15, 23, 42, 0.96), #020617);\n  padding: var(--space-md) var(--space-md) var(--space-lg);\n  display: flex;\n  flex-direction: column;\n  gap: var(--space-md);\n}\n\n/* Header */\n\n.device__header {\n  position: relative;\n  display: grid;\n  grid-template-columns: auto 1fr auto;\n  align-items: center;\n  column-gap: 0.7rem;\n  border-radius: calc(var(--radius-inner) - 4px) calc(var(--radius-inner) - 4px) 0 0;\n  padding: 0.8rem 1.1rem;\n  margin-bottom: 0.2rem;\n  border: 1px solid rgba(15, 23, 42, 0.9);\n  border-bottom: none;\n  background:\n    linear-gradient(120deg, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.9)),\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.2), rgba(15, 23, 42, 0.9));\n  backdrop-filter: blur(16px);\n}\n\n.device__header::before {\n  content: \"\";\n  position: absolute;\n  inset-inline: 3.4rem;\n  top: 0.45rem;\n  height: 0.35rem;\n  border-radius: 999px;\n  background: radial-gradient(circle at center, rgba(148, 163, 184, 0.9), rgba(31, 41, 55, 0.4));\n  opacity: 0.7;\n}\n\n.device__signal {\n  width: 6px;\n  height: 18px;\n  border-radius: 999px;\n  background: rgba(30, 64, 175, 0.7);\n  border: 1px solid rgba(15, 23, 42, 0.9);\n  box-shadow:\n    inset 0 0 0 1px rgba(15, 23, 42, 0.9),\n    0 0 12px rgba(37, 99, 235, 0.4);\n}\n\n.device__signal + .device__signal {\n  margin-left: 4px;\n  height: 14px;\n  opacity: 0.8;\n}\n\n.device__signal--strong {\n  height: 22px;\n  background: radial-gradient(circle at top, rgba(56, 189, 248, 0.8), rgba(37, 99, 235, 0.8));\n  box-shadow:\n    inset 0 0 0 1px rgba(15, 23, 42, 0.9),\n    0 0 18px rgba(56, 189, 248, 0.8);\n}\n\n.device__title {\n  justify-self: center;\n  font-size: 0.78rem;\n  text-transform: uppercase;\n  letter-spacing: 0.22em;\n  color: #e2e8f0;\n}\n\n.device__status {\n  justify-self: end;\n  font-size: 0.75rem;\n  padding: 0.16rem 0.58rem;\n  border-radius: var(--radius-pill);\n  border: 1px solid rgba(15, 23, 42, 0.95);\n  background: radial-gradient(circle at top left, rgba(15, 23, 42, 0.92), rgba(15, 23, 42, 0.98));\n  color: var(--color-text-muted);\n}\n\n.device__status[data-status=\"submitting\"] {\n  color: var(--color-primary);\n  border-color: rgba(56, 189, 248, 0.7);\n  box-shadow: 0 0 18px rgba(56, 189, 248, 0.5);\n}\n\n.device__status[data-status=\"success\"] {\n  color: var(--color-success);\n  border-color: rgba(34, 197, 94, 0.6);\n  box-shadow: 0 0 18px rgba(34, 197, 94, 0.5);\n}\n\n.device__status[data-status=\"error\"] {\n  color: var(--color-danger);\n  border-color: rgba(248, 113, 113, 0.6);\n  box-shadow: 0 0 18px rgba(248, 113, 113, 0.4);\n}\n\n/* Hint */\n\n.device__hint {\n  font-size: 0.86rem;\n  line-height: 1.55;\n  color: var(--color-text-muted);\n  padding: 0.8rem 0.9rem;\n  border-radius: calc(var(--radius-inner) - 10px);\n  border: 1px solid rgba(31, 41, 55, 0.9);\n  background:\n    linear-gradient(135deg, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.92)),\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.14), rgba(15, 23, 42, 0.96));\n}\n\n/* Preview form */\n\n.preview-form {\n  margin-top: 0.4rem;\n  padding: 1.2rem 1rem 1.4rem;\n  border-radius: calc(var(--radius-inner) - 10px);\n  border: 1px solid rgba(31, 41, 55, 0.95);\n  background:\n    radial-gradient(circle at top left, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.98)),\n    radial-gradient(circle at bottom right, rgba(15, 23, 42, 0.96), #020617);\n  display: flex;\n  justify-content: center;\n  align-items: center;\n}\n\n/* Submit button */\n\n.preview-form__submit {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 0.35rem;\n  padding: 0.55rem 1.4rem;\n  border-radius: 999px;\n  border: 1px solid rgba(56, 189, 248, 0.85);\n  background:\n    linear-gradient(140deg, rgba(8, 47, 73, 1), rgba(37, 99, 235, 0.9)),\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.35), transparent 60%);\n  color: #e5f4ff;\n  font-size: 0.86rem;\n  font-weight: 500;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  cursor: pointer;\n  position: relative;\n  overflow: hidden;\n  box-shadow:\n    0 14px 30px rgba(15, 23, 42, 0.96),\n    0 0 0 1px rgba(15, 23, 42, 1);\n  transition:\n    transform 120ms ease-out,\n    box-shadow 150ms ease-out,\n    border-color 150ms ease-out,\n    background 180ms ease-out;\n}\n\n.preview-form__submit::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background: linear-gradient(120deg, rgba(56, 189, 248, 0.6), transparent 60%);\n  opacity: 0;\n  transform: translateX(-30%);\n  transition:\n    opacity 180ms ease,\n    transform 220ms ease-out;\n}\n\n.preview-form__submit:hover::before {\n  opacity: 1;\n  transform: translateX(10%);\n}\n\n.preview-form__submit:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 18px 40px rgba(15, 23, 42, 0.98),\n    0 0 0 1px rgba(56, 189, 248, 0.7);\n  border-color: rgba(56, 189, 248, 0.98);\n}\n\n.preview-form__submit:active {\n  transform: translateY(0);\n  box-shadow:\n    0 10px 22px rgba(15, 23, 42, 0.96),\n    0 0 0 1px rgba(15, 23, 42, 1);\n}\n\n.preview-form__submit:disabled {\n  opacity: 0.6;\n  cursor: default;\n  box-shadow: 0 10px 24px rgba(15, 23, 42, 0.9);\n}\n\n/* Panel info + log */\n\n.panel-info {\n  border-radius: 24px;\n  padding: 1.1rem 1.2rem 1.4rem;\n  border: 1px solid rgba(31, 41, 55, 0.9);\n  background:\n    radial-gradient(circle at top right, rgba(56, 189, 248, 0.14), transparent 60%),\n    linear-gradient(145deg, rgba(15, 23, 42, 0.98), rgba(15, 23, 42, 0.98));\n  display: flex;\n  flex-direction: column;\n  gap: 0.9rem;\n}\n\n.panel-info__title {\n  margin: 0;\n  font-size: 0.9rem;\n  text-transform: uppercase;\n  letter-spacing: 0.18em;\n  color: #e5e7eb;\n}\n\n.log {\n  list-style: none;\n  padding: 0.4rem 0.3rem 0.3rem;\n  margin: 0;\n  border-radius: 16px;\n  border: 1px solid rgba(15, 23, 42, 0.95);\n  background: radial-gradient(circle at top left, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.98));\n  display: flex;\n  flex-direction: column;\n  gap: 0.35rem;\n  max-height: 320px;\n  overflow: auto;\n}\n\n.log__item {\n  position: relative;\n  padding: 0.32rem 0.62rem 0.32rem 1.25rem;\n  border-radius: 999px;\n  font-size: 0.78rem;\n  color: var(--color-text-muted);\n  border: 1px solid rgba(31, 41, 55, 0.95);\n  background:\n    linear-gradient(135deg, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.98)),\n    radial-gradient(circle at top left, rgba(15, 23, 42, 0.98), rgba(15, 23, 42, 1));\n}\n\n.log__item::before {\n  content: \"\";\n  position: absolute;\n  left: 0.55rem;\n  top: 50%;\n  transform: translateY(-50%);\n  width: 6px;\n  height: 6px;\n  border-radius: 999px;\n  background: rgba(156, 163, 175, 0.9);\n  box-shadow: 0 0 12px rgba(148, 163, 184, 0.7);\n}\n\n.log__item--success {\n  color: #bbf7d0;\n  border-color: rgba(34, 197, 94, 0.45);\n  background:\n    linear-gradient(135deg, rgba(22, 163, 74, 0.18), rgba(15, 23, 42, 0.98));\n}\n\n.log__item--success::before {\n  background: rgba(34, 197, 94, 0.95);\n  box-shadow: 0 0 14px rgba(34, 197, 94, 0.9);\n}\n\n.log__item--error {\n  color: #fecaca;\n  border-color: rgba(248, 113, 113, 0.45);\n  background:\n    linear-gradient(135deg, rgba(248, 113, 113, 0.16), rgba(15, 23, 42, 0.98));\n}\n\n.log__item--error::before {\n  background: rgba(248, 113, 113, 0.95);\n  box-shadow: 0 0 14px rgba(248, 113, 113, 0.9);\n}\n\n/* Responsive */\n\n@media (max-width: 960px) {\n  body {\n    padding: var(--space-md);\n  }\n\n  .shell {\n    grid-template-columns: minmax(0, 1fr);\n  }\n\n  .panel-info {\n    order: -1;\n  }\n}\n\n@media (max-width: 640px) {\n  body {\n    padding: var(--space-sm);\n  }\n\n  .device {\n    border-radius: 26px;\n  }\n\n  .device__body {\n    padding-inline: 0.9rem;\n  }\n\n  .panel-info {\n    padding-inline: 0.9rem;\n  }\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Preview Page</title>\n  <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n  <main class=\"shell\">\n    <section class=\"device\">\n      <header class=\"device__header\">\n        <div class=\"device__signal\"></div>\n        <div class=\"device__signal\"></div>\n        <div class=\"device__signal device__signal--strong\"></div>\n        <span class=\"device__title\">Form Preview</span>\n        <span class=\"device__status\" data-status=\"idle\">Idle</span>\n      </header>\n\n      <section class=\"device__body\">\n        <div class=\"device__hint\">\n          This page contains a minimal form that submits with a single button.\n        </div>\n\n        <form class=\"preview-form\" action=\"submit\" method=\"post\">\n        </form>\n      </section>\n    </section>\n\n    <aside class=\"panel-info\">\n      <h2 class=\"panel-info__title\">Submission log</h2>\n      <ul class=\"log\" id=\"log\"></ul>\n    </aside>\n  </main>\n\n  <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "const form = document.querySelector('.preview-form');\nconst statusEl = document.querySelector('.device__status');\nconst log = document.getElementById('log');\n\nif (form) {\n  const button = document.createElement('button');\n  button.type = 'submit';\n  button.className = 'preview-form__submit';\n  button.textContent = 'Submit';\n  form.appendChild(button);\n\n  form.addEventListener('submit', (event) => {\n    event.preventDefault();\n    if (!button.disabled) {\n      simulateSubmit(button);\n    }\n  });\n}\n\nfunction simulateSubmit(button) {\n  button.disabled = true;\n  setStatus('submitting');\n\n  const start = new Date();\n  const id = Math.random().toString(16).slice(2, 8).toUpperCase();\n\n  const li = document.createElement('li');\n  li.className = 'log__item';\n  li.textContent = `[${start.toLocaleTimeString()}] Sending request #${id}…`;\n  log?.prepend(li);\n\n  const duration = 650 + Math.random() * 900;\n\n  setTimeout(() => {\n    const success = Math.random() > 0.15;\n    const end = new Date();\n    const ms = end.getTime() - start.getTime();\n\n    if (success) {\n      li.classList.add('log__item--success');\n      li.textContent = `[${end.toLocaleTimeString()}] Request #${id} completed in ${ms}ms.`;\n      setStatus('success');\n    } else {\n      li.classList.add('log__item--error');\n      li.textContent = `[${end.toLocaleTimeString()}] Request #${id} failed after ${ms}ms.`;\n      setStatus('error');\n    }\n\n    button.disabled = false;\n\n    setTimeout(() => {\n      setStatus('idle');\n    }, 900);\n  }, duration);\n}\n\nfunction setStatus(kind) {\n  if (!statusEl) return;\n  const map = {\n    idle: 'Idle',\n    submitting: 'Submitting…',\n    success: 'Success',\n    error: 'Error',\n  };\n  statusEl.dataset.status = kind;\n  statusEl.textContent = map[kind] ?? 'Idle';\n}"
  },
  "type": "normal",
  "task": "Class SurveyDesign constructor params are: formSelector (string), title (string). Method 'prependQuestion(question)' and 'appendQuestion(question)' are used to prepend/append a 'question.root' to the form (got by param 'formSelector'). Save codes to 'common/SurveyDesign.js' imported by 'design.js'. Move '.add-question' button codes to 'common/SurveyDesign.js' which should import './Question.js'."
}
```
        
        
*Response (667 outputTokens):*


```js
common/SurveyDesign.js
import { Question } from './Question.js';

export class SurveyDesign {
  constructor(formSelector, title) {
    this.formSelector = formSelector;
    this.title = title;
    this.form = document.querySelector(this.formSelector);

    if (this.form && this.form.parentElement) {
      this.addButton = document.createElement('button');
      this.addButton.type = 'button';
      this.addButton.className = 'add-question';
      this.addButton.textContent = 'Add Question';
      this.form.parentElement.insertBefore(this.addButton, this.form);

      this.questionCount = 0;

      this.addButton.addEventListener('click', () => {
        this.questionCount += 1;
        const id = Math.random().toString(16).slice(2, 8).toUpperCase();
        const questionTitle = `${this.title} ${this.questionCount}`;
        const name = `q-${id}`;
        const q = new Question(questionTitle, name);
        this.prependQuestion(q);
      });
    }
  }

  prependQuestion(question) {
    if (this.form && question && question.root) {
      this.form.prepend(question.root);
    }
  }

  appendQuestion(question) {
    if (this.form && question && question.root) {
      this.form.appendChild(question.root);
    }
  }
}
```
  
  

```js
design.js
import { SurveyDesign } from './common/SurveyDesign.js';

const formSelector = '.design-form';
const survey = new SurveyDesign(formSelector, 'Question');
const form = document.querySelector(formSelector);

if (form) {
  form.addEventListener('click', () => {
    const pulse = document.createElement('span');
    pulse.className = 'design-form__pulse';
    form.appendChild(pulse);

    // Trigger reflow for animation restart
    // eslint-disable-next-line no-unused-expressions
    pulse.offsetHeight;
    pulse.classList.add('design-form__pulse--active');

    setTimeout(() => {
      pulse.remove();
    }, 600);
  });
}

const style = document.createElement('style');
style.textContent = `
  .design-form__pulse {
    position: absolute;
    inset: 50%;
    width: 0;
    height: 0;
    border-radius: 999px;
    border: 1px solid rgba(56, 189, 248, 0.65);
    transform: translate(-50%, -50%);
    opacity: 0;
    pointer-events: none;
  }

  .design-form__pulse--active {
    animation: design-form-pulse 0.6s ease-out forwards;
  }

  @keyframes design-form-pulse {
    0% {
      width: 0;
      height: 0;
      opacity: 0.9;
    }
    80% {
      width: 240%;
      height: 220%;
      opacity: 0.2;
    }
    100% {
      width: 260%;
      height: 240%;
      opacity: 0;
    }
  }
`;
document.head.appendChild(style);
```
  
  





			  
			  

### task-4
				
#### 1st Attempt ✅
        
*Description:*
Add 'Save' button (class 'save') and 'Preview' button (class 'preview') in 'common/SurveyDesign.js'. Click 'Save' button to save Survey data to 'localStorage.data'. Survey data format is like `{title:'survey title', questions:[{className:'Question', title:'title 1', name:'question1'}, {className:'Question', title:'title2', name:'question2'}]}`. Each type of question's JSON data should contain all properties from constructor params and configs. Click 'Preview' button to save Survey data and open preview page in new window. Save codes to 'common/SurveyDesign.js'.
        

*Screenshot:*
![screenshot-task-4-0](./task-4-1.png)

        
    
*Request (11955 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n    this.root = document.createElement('fieldset');\n    this.root.className = 'q';\n    this.root.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    const config = document.createElement('div');\n    config.className = 'q-config';\n    if (this.preview) {\n      config.hidden = true;\n    }\n    const removeButton = document.createElement('button');\n    removeButton.type = 'button';\n    removeButton.className = 'q-remove';\n    removeButton.textContent = 'Remove';\n    removeButton.addEventListener('click', () => {\n      this.root.remove();\n    });\n    config.appendChild(removeButton);\n\n    this.root.appendChild(legend);\n    this.root.appendChild(body);\n    this.root.appendChild(config);\n  }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\n\nexport class SurveyDesign {\n  constructor(formSelector, title) {\n    this.formSelector = formSelector;\n    this.title = title;\n    this.form = document.querySelector(this.formSelector);\n\n    if (this.form && this.form.parentElement) {\n      this.addButton = document.createElement('button');\n      this.addButton.type = 'button';\n      this.addButton.className = 'add-question';\n      this.addButton.textContent = 'Add Question';\n      this.form.parentElement.insertBefore(this.addButton, this.form);\n\n      this.questionCount = 0;\n\n      this.addButton.addEventListener('click', () => {\n        this.questionCount += 1;\n        const id = Math.random().toString(16).slice(2, 8).toUpperCase();\n        const questionTitle = `${this.title} ${this.questionCount}`;\n        const name = `q-${id}`;\n        const q = new Question(questionTitle, name);\n        this.prependQuestion(q);\n      });\n    }\n  }\n\n  prependQuestion(question) {\n    if (this.form && question && question.root) {\n      this.form.prepend(question.root);\n    }\n  }\n\n  appendQuestion(question) {\n    if (this.form && question && question.root) {\n      this.form.appendChild(question.root);\n    }\n  }\n}",
    "design.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\n:root {\n  --color-bg: #0f172a;\n  --color-surface: #020617;\n  --color-surface-alt: #020617;\n  --color-border: #1f2937;\n  --color-border-subtle: #111827;\n  --color-accent: #38bdf8;\n  --color-accent-soft: rgba(56, 189, 248, 0.12);\n  --color-accent-strong: rgba(56, 189, 248, 0.6);\n  --color-text: #e5e7eb;\n  --color-text-muted: #9ca3af;\n  --color-heading: #f9fafb;\n  --shadow-soft: 0 18px 45px rgba(15, 23, 42, 0.85);\n  --radius-lg: 18px;\n  --radius-xl: 24px;\n  --radius-pill: 999px;\n  --space-xs: 0.375rem;\n  --space-sm: 0.75rem;\n  --space-md: 1.25rem;\n  --space-lg: 2rem;\n  --space-xl: 3rem;\n  --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  height: 100%;\n}\n\nbody {\n  font-family: var(--font-sans);\n  background: radial-gradient(circle at top left, #0b1120, #020617 54%, #000000);\n  color: var(--color-text);\n  display: flex;\n  align-items: stretch;\n  justify-content: center;\n  padding: var(--space-lg);\n}\n\n.layout {\n  display: grid;\n  grid-template-columns: minmax(0, 3fr) minmax(0, 2.5fr);\n  gap: var(--space-lg);\n  width: 100%;\n  max-width: 1120px;\n  height: 100%;\n  max-height: 640px;\n}\n\n.panel {\n  border-radius: var(--radius-xl);\n  background: radial-gradient(circle at top left, #020617, #020617 36%, #020617);\n  position: relative;\n  overflow: hidden;\n  border: 1px solid var(--color-border-subtle);\n  box-shadow: var(--shadow-soft);\n  display: flex;\n  flex-direction: column;\n}\n\n.panel::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background:\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.14), transparent 58%),\n    radial-gradient(circle at bottom right, rgba(8, 47, 73, 0.9), transparent 58%);\n  opacity: 0.75;\n  mix-blend-mode: screen;\n  pointer-events: none;\n}\n\n.panel--right {\n  background: linear-gradient(145deg, #020617, #020617 54%, #020617);\n}\n\n.panel--right::before {\n  background:\n    radial-gradient(circle at top right, rgba(56, 189, 248, 0.16), transparent 65%),\n    radial-gradient(circle at bottom left, rgba(8, 47, 73, 0.9), transparent 52%);\n}\n\n.panel__header {\n  position: relative;\n  z-index: 1;\n  padding: var(--space-lg) var(--space-lg) var(--space-md);\n  border-bottom: 1px solid rgba(31, 41, 55, 0.85);\n  backdrop-filter: blur(16px);\n  background: radial-gradient(circle at top left, rgba(30, 64, 175, 0.2), rgba(15, 23, 42, 0.94));\n}\n\n.panel__header--secondary {\n  background: radial-gradient(circle at top right, rgba(56, 189, 248, 0.16), rgba(15, 23, 42, 0.96));\n}\n\n.panel__title {\n  margin: 0 0 0.375rem;\n  font-size: 1.1rem;\n  text-transform: uppercase;\n  letter-spacing: 0.16em;\n  color: var(--color-heading);\n}\n\n.panel__subtitle {\n  margin: 0;\n  font-size: 0.85rem;\n  color: var(--color-text-muted);\n}\n\n.panel__content {\n  position: relative;\n  z-index: 1;\n  padding: var(--space-md) var(--space-lg) var(--space-lg);\n  display: flex;\n  flex-direction: column;\n  gap: var(--space-md);\n}\n\n/* Empty form styling */\n\n.design-form {\n  position: relative;\n  z-index: 1;\n  flex: 1;\n  margin: var(--space-md) var(--space-lg) var(--space-lg);\n  border-radius: calc(var(--radius-lg) + 2px);\n  border: 1px dashed rgba(55, 65, 81, 0.9);\n  background-image:\n    linear-gradient(135deg, rgba(15, 23, 42, 0.9), rgba(15, 23, 42, 0.95)),\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.08), transparent 55%),\n    radial-gradient(circle at bottom right, rgba(8, 47, 73, 0.85), transparent 55%);\n  box-shadow:\n    inset 0 0 0 1px rgba(15, 23, 42, 0.9),\n    0 18px 40px rgba(15, 23, 42, 0.85);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  padding: var(--space-lg);\n  overflow: hidden;\n}\n\n.design-form::before {\n  content: \"Empty form\";\n  position: absolute;\n  top: 0.9rem;\n  left: 1.25rem;\n  padding: 0.18rem 0.65rem;\n  border-radius: var(--radius-pill);\n  border: 1px solid rgba(55, 65, 81, 0.9);\n  background: radial-gradient(circle at top left, rgba(30, 64, 175, 0.65), rgba(15, 23, 42, 0.98));\n  color: var(--color-text-muted);\n  font-size: 0.7rem;\n  text-transform: uppercase;\n  letter-spacing: 0.18em;\n}\n\n.design-form::after {\n  content: \"Add your fields here via HTML, then refine spacing and layout in design.css.\";\n  max-width: 20rem;\n  text-align: center;\n  color: var(--color-text-muted);\n  font-size: 0.85rem;\n  line-height: 1.55;\n}\n\n/* Instructions */\n\n.instructions {\n  margin: 0;\n  padding-left: 1.2rem;\n  display: flex;\n  flex-direction: column;\n  gap: 0.4rem;\n  color: var(--color-text-muted);\n  font-size: 0.88rem;\n}\n\n.instructions__item code {\n  font-family: \"JetBrains Mono\", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, \"Liberation Mono\", \"Courier New\", monospace;\n  font-size: 0.8rem;\n  padding: 0.08rem 0.4rem;\n  border-radius: 999px;\n  border: 1px solid rgba(55, 65, 81, 0.9);\n  background: rgba(15, 23, 42, 0.9);\n  color: var(--color-heading);\n}\n\n/* Button */\n\n.button {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 0.35rem;\n  padding: 0.6rem 1.3rem;\n  border-radius: var(--radius-pill);\n  border: 1px solid rgba(56, 189, 248, 0.8);\n  font-size: 0.86rem;\n  font-weight: 500;\n  text-decoration: none;\n  cursor: pointer;\n  transition:\n    background 160ms ease,\n    border-color 160ms ease,\n    box-shadow 160ms ease,\n    transform 120ms ease;\n  position: relative;\n  overflow: hidden;\n}\n\n.button--primary {\n  background: radial-gradient(circle at top left, rgba(56, 189, 248, 0.16), rgba(8, 47, 73, 0.98));\n  color: var(--color-heading);\n  box-shadow: 0 10px 30px rgba(15, 23, 42, 0.9);\n}\n\n.button--primary::after {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background: linear-gradient(120deg, rgba(56, 189, 248, 0.4), transparent 60%);\n  opacity: 0;\n  transform: translateX(-30%);\n  transition:\n    opacity 180ms ease,\n    transform 220ms ease-out;\n}\n\n.button--primary:hover::after {\n  opacity: 1;\n  transform: translateX(10%);\n}\n\n.button--primary:hover {\n  background: radial-gradient(circle at top left, rgba(56, 189, 248, 0.26), rgba(8, 47, 73, 1));\n  border-color: rgba(56, 189, 248, 0.95);\n  box-shadow:\n    0 16px 40px rgba(15, 23, 42, 0.96),\n    0 0 0 1px rgba(56, 189, 248, 0.45);\n  transform: translateY(-1px);\n}\n\n.button--primary:active {\n  transform: translateY(0);\n  box-shadow: 0 8px 22px rgba(15, 23, 42, 0.9);\n}\n\n/* Responsive */\n\n@media (max-width: 960px) {\n  body {\n    padding: var(--space-md);\n  }\n\n  .layout {\n    grid-template-columns: minmax(0, 1fr);\n    max-height: none;\n  }\n\n  .panel {\n    max-height: none;\n  }\n\n  .design-form {\n    min-height: 220px;\n  }\n}\n\n@media (max-width: 640px) {\n  body {\n    padding: var(--space-sm);\n  }\n\n  .panel__header {\n    padding: var(--space-md);\n  }\n\n  .panel__content {\n    padding: var(--space-md);\n  }\n\n  .design-form {\n    margin-inline: var(--space-md);\n  }\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Design Page</title>\n  <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n  <main class=\"layout\">\n    <section class=\"panel panel--left\">\n      <header class=\"panel__header\">\n        <h1 class=\"panel__title\">Form Designer</h1>\n        <p class=\"panel__subtitle\">This form is intentionally empty. Use this page to style and structure your layout.</p>\n      </header>\n\n      <form class=\"design-form\"></form>\n    </section>\n\n    <section class=\"panel panel--right\">\n      <header class=\"panel__header panel__header--secondary\">\n        <h2 class=\"panel__title\">Instructions</h2>\n      </header>\n      <div class=\"panel__content\">\n        <ol class=\"instructions\">\n          <li class=\"instructions__item\">Open <code>design.css</code> to style the empty form on the left.</li>\n          <li class=\"instructions__item\">Adjust spacing, colors, and typography to match your design system.</li>\n          <li class=\"instructions__item\">Use the preview page (<code>preview.html</code>) to see a live form submission flow.</li>\n        </ol>\n\n        <a href=\"preview.html\" class=\"button button--primary\">Go to Preview</a>\n      </div>\n    </section>\n  </main>\n\n  <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\nconst formSelector = '.design-form';\nconst survey = new SurveyDesign(formSelector, 'Question');\nconst form = document.querySelector(formSelector);\n\nif (form) {\n  form.addEventListener('click', () => {\n    const pulse = document.createElement('span');\n    pulse.className = 'design-form__pulse';\n    form.appendChild(pulse);\n\n    // Trigger reflow for animation restart\n    // eslint-disable-next-line no-unused-expressions\n    pulse.offsetHeight;\n    pulse.classList.add('design-form__pulse--active');\n\n    setTimeout(() => {\n      pulse.remove();\n    }, 600);\n  });\n}\n\nconst style = document.createElement('style');\nstyle.textContent = `\n  .design-form__pulse {\n    position: absolute;\n    inset: 50%;\n    width: 0;\n    height: 0;\n    border-radius: 999px;\n    border: 1px solid rgba(56, 189, 248, 0.65);\n    transform: translate(-50%, -50%);\n    opacity: 0;\n    pointer-events: none;\n  }\n\n  .design-form__pulse--active {\n    animation: design-form-pulse 0.6s ease-out forwards;\n  }\n\n  @keyframes design-form-pulse {\n    0% {\n      width: 0;\n      height: 0;\n      opacity: 0.9;\n    }\n    80% {\n      width: 240%;\n      height: 220%;\n      opacity: 0.2;\n    }\n    100% {\n      width: 260%;\n      height: 240%;\n      opacity: 0;\n    }\n  }\n`;\ndocument.head.appendChild(style);",
    "preview.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\n:root {\n  --color-bg: #020617;\n  --color-shell: #020617;\n  --color-shell-border: #1f2937;\n  --color-shell-highlight: rgba(56, 189, 248, 0.3);\n  --color-screen: #020617;\n  --color-primary: #38bdf8;\n  --color-primary-strong: rgba(56, 189, 248, 0.9);\n  --color-primary-soft: rgba(56, 189, 248, 0.14);\n  --color-danger: #fb7185;\n  --color-success: #4ade80;\n  --color-text: #e5e7eb;\n  --color-text-muted: #9ca3af;\n  --color-log-border: #111827;\n  --shadow-shell: 0 26px 70px rgba(8, 7, 30, 0.95);\n  --radius-shell: 34px;\n  --radius-inner: 22px;\n  --radius-pill: 999px;\n  --space-xs: 0.35rem;\n  --space-sm: 0.7rem;\n  --space-md: 1.3rem;\n  --space-lg: 2.1rem;\n  --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  height: 100%;\n}\n\nbody {\n  background: radial-gradient(circle at top center, #0b1120, #020617 50%, #000);\n  color: var(--color-text);\n  font-family: var(--font-sans);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  padding: var(--space-lg);\n}\n\n.shell {\n  display: grid;\n  grid-template-columns: minmax(0, 3fr) minmax(0, 2.1fr);\n  gap: var(--space-lg);\n  width: 100%;\n  max-width: 1120px;\n  align-items: stretch;\n}\n\n/* Device */\n\n.device {\n  position: relative;\n  border-radius: var(--radius-shell);\n  padding: 10px;\n  background:\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.22), transparent 62%),\n    radial-gradient(circle at bottom right, rgba(15, 23, 42, 0.98), #020617);\n  box-shadow: var(--shadow-shell);\n  border: 1px solid rgba(15, 23, 42, 0.95);\n}\n\n.device::before {\n  content: \"\";\n  position: absolute;\n  inset: 8px;\n  border-radius: calc(var(--radius-shell) - 8px);\n  border: 1px solid rgba(148, 163, 184, 0.25);\n  pointer-events: none;\n  mix-blend-mode: screen;\n}\n\n.device__body {\n  position: relative;\n  border-radius: var(--radius-inner);\n  border: 1px solid rgba(15, 23, 42, 0.9);\n  background:\n    radial-gradient(circle at top left, rgba(15, 23, 42, 0.92), rgba(15, 23, 42, 0.96)),\n    radial-gradient(circle at bottom right, rgba(15, 23, 42, 0.96), #020617);\n  padding: var(--space-md) var(--space-md) var(--space-lg);\n  display: flex;\n  flex-direction: column;\n  gap: var(--space-md);\n}\n\n/* Header */\n\n.device__header {\n  position: relative;\n  display: grid;\n  grid-template-columns: auto 1fr auto;\n  align-items: center;\n  column-gap: 0.7rem;\n  border-radius: calc(var(--radius-inner) - 4px) calc(var(--radius-inner) - 4px) 0 0;\n  padding: 0.8rem 1.1rem;\n  margin-bottom: 0.2rem;\n  border: 1px solid rgba(15, 23, 42, 0.9);\n  border-bottom: none;\n  background:\n    linear-gradient(120deg, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.9)),\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.2), rgba(15, 23, 42, 0.9));\n  backdrop-filter: blur(16px);\n}\n\n.device__header::before {\n  content: \"\";\n  position: absolute;\n  inset-inline: 3.4rem;\n  top: 0.45rem;\n  height: 0.35rem;\n  border-radius: 999px;\n  background: radial-gradient(circle at center, rgba(148, 163, 184, 0.9), rgba(31, 41, 55, 0.4));\n  opacity: 0.7;\n}\n\n.device__signal {\n  width: 6px;\n  height: 18px;\n  border-radius: 999px;\n  background: rgba(30, 64, 175, 0.7);\n  border: 1px solid rgba(15, 23, 42, 0.9);\n  box-shadow:\n    inset 0 0 0 1px rgba(15, 23, 42, 0.9),\n    0 0 12px rgba(37, 99, 235, 0.4);\n}\n\n.device__signal + .device__signal {\n  margin-left: 4px;\n  height: 14px;\n  opacity: 0.8;\n}\n\n.device__signal--strong {\n  height: 22px;\n  background: radial-gradient(circle at top, rgba(56, 189, 248, 0.8), rgba(37, 99, 235, 0.8));\n  box-shadow:\n    inset 0 0 0 1px rgba(15, 23, 42, 0.9),\n    0 0 18px rgba(56, 189, 248, 0.8);\n}\n\n.device__title {\n  justify-self: center;\n  font-size: 0.78rem;\n  text-transform: uppercase;\n  letter-spacing: 0.22em;\n  color: #e2e8f0;\n}\n\n.device__status {\n  justify-self: end;\n  font-size: 0.75rem;\n  padding: 0.16rem 0.58rem;\n  border-radius: var(--radius-pill);\n  border: 1px solid rgba(15, 23, 42, 0.95);\n  background: radial-gradient(circle at top left, rgba(15, 23, 42, 0.92), rgba(15, 23, 42, 0.98));\n  color: var(--color-text-muted);\n}\n\n.device__status[data-status=\"submitting\"] {\n  color: var(--color-primary);\n  border-color: rgba(56, 189, 248, 0.7);\n  box-shadow: 0 0 18px rgba(56, 189, 248, 0.5);\n}\n\n.device__status[data-status=\"success\"] {\n  color: var(--color-success);\n  border-color: rgba(34, 197, 94, 0.6);\n  box-shadow: 0 0 18px rgba(34, 197, 94, 0.5);\n}\n\n.device__status[data-status=\"error\"] {\n  color: var(--color-danger);\n  border-color: rgba(248, 113, 113, 0.6);\n  box-shadow: 0 0 18px rgba(248, 113, 113, 0.4);\n}\n\n/* Hint */\n\n.device__hint {\n  font-size: 0.86rem;\n  line-height: 1.55;\n  color: var(--color-text-muted);\n  padding: 0.8rem 0.9rem;\n  border-radius: calc(var(--radius-inner) - 10px);\n  border: 1px solid rgba(31, 41, 55, 0.9);\n  background:\n    linear-gradient(135deg, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.92)),\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.14), rgba(15, 23, 42, 0.96));\n}\n\n/* Preview form */\n\n.preview-form {\n  margin-top: 0.4rem;\n  padding: 1.2rem 1rem 1.4rem;\n  border-radius: calc(var(--radius-inner) - 10px);\n  border: 1px solid rgba(31, 41, 55, 0.95);\n  background:\n    radial-gradient(circle at top left, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.98)),\n    radial-gradient(circle at bottom right, rgba(15, 23, 42, 0.96), #020617);\n  display: flex;\n  justify-content: center;\n  align-items: center;\n}\n\n/* Submit button */\n\n.preview-form__submit {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 0.35rem;\n  padding: 0.55rem 1.4rem;\n  border-radius: 999px;\n  border: 1px solid rgba(56, 189, 248, 0.85);\n  background:\n    linear-gradient(140deg, rgba(8, 47, 73, 1), rgba(37, 99, 235, 0.9)),\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.35), transparent 60%);\n  color: #e5f4ff;\n  font-size: 0.86rem;\n  font-weight: 500;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  cursor: pointer;\n  position: relative;\n  overflow: hidden;\n  box-shadow:\n    0 14px 30px rgba(15, 23, 42, 0.96),\n    0 0 0 1px rgba(15, 23, 42, 1);\n  transition:\n    transform 120ms ease-out,\n    box-shadow 150ms ease-out,\n    border-color 150ms ease-out,\n    background 180ms ease-out;\n}\n\n.preview-form__submit::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background: linear-gradient(120deg, rgba(56, 189, 248, 0.6), transparent 60%);\n  opacity: 0;\n  transform: translateX(-30%);\n  transition:\n    opacity 180ms ease,\n    transform 220ms ease-out;\n}\n\n.preview-form__submit:hover::before {\n  opacity: 1;\n  transform: translateX(10%);\n}\n\n.preview-form__submit:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 18px 40px rgba(15, 23, 42, 0.98),\n    0 0 0 1px rgba(56, 189, 248, 0.7);\n  border-color: rgba(56, 189, 248, 0.98);\n}\n\n.preview-form__submit:active {\n  transform: translateY(0);\n  box-shadow:\n    0 10px 22px rgba(15, 23, 42, 0.96),\n    0 0 0 1px rgba(15, 23, 42, 1);\n}\n\n.preview-form__submit:disabled {\n  opacity: 0.6;\n  cursor: default;\n  box-shadow: 0 10px 24px rgba(15, 23, 42, 0.9);\n}\n\n/* Panel info + log */\n\n.panel-info {\n  border-radius: 24px;\n  padding: 1.1rem 1.2rem 1.4rem;\n  border: 1px solid rgba(31, 41, 55, 0.9);\n  background:\n    radial-gradient(circle at top right, rgba(56, 189, 248, 0.14), transparent 60%),\n    linear-gradient(145deg, rgba(15, 23, 42, 0.98), rgba(15, 23, 42, 0.98));\n  display: flex;\n  flex-direction: column;\n  gap: 0.9rem;\n}\n\n.panel-info__title {\n  margin: 0;\n  font-size: 0.9rem;\n  text-transform: uppercase;\n  letter-spacing: 0.18em;\n  color: #e5e7eb;\n}\n\n.log {\n  list-style: none;\n  padding: 0.4rem 0.3rem 0.3rem;\n  margin: 0;\n  border-radius: 16px;\n  border: 1px solid rgba(15, 23, 42, 0.95);\n  background: radial-gradient(circle at top left, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.98));\n  display: flex;\n  flex-direction: column;\n  gap: 0.35rem;\n  max-height: 320px;\n  overflow: auto;\n}\n\n.log__item {\n  position: relative;\n  padding: 0.32rem 0.62rem 0.32rem 1.25rem;\n  border-radius: 999px;\n  font-size: 0.78rem;\n  color: var(--color-text-muted);\n  border: 1px solid rgba(31, 41, 55, 0.95);\n  background:\n    linear-gradient(135deg, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.98)),\n    radial-gradient(circle at top left, rgba(15, 23, 42, 0.98), rgba(15, 23, 42, 1));\n}\n\n.log__item::before {\n  content: \"\";\n  position: absolute;\n  left: 0.55rem;\n  top: 50%;\n  transform: translateY(-50%);\n  width: 6px;\n  height: 6px;\n  border-radius: 999px;\n  background: rgba(156, 163, 175, 0.9);\n  box-shadow: 0 0 12px rgba(148, 163, 184, 0.7);\n}\n\n.log__item--success {\n  color: #bbf7d0;\n  border-color: rgba(34, 197, 94, 0.45);\n  background:\n    linear-gradient(135deg, rgba(22, 163, 74, 0.18), rgba(15, 23, 42, 0.98));\n}\n\n.log__item--success::before {\n  background: rgba(34, 197, 94, 0.95);\n  box-shadow: 0 0 14px rgba(34, 197, 94, 0.9);\n}\n\n.log__item--error {\n  color: #fecaca;\n  border-color: rgba(248, 113, 113, 0.45);\n  background:\n    linear-gradient(135deg, rgba(248, 113, 113, 0.16), rgba(15, 23, 42, 0.98));\n}\n\n.log__item--error::before {\n  background: rgba(248, 113, 113, 0.95);\n  box-shadow: 0 0 14px rgba(248, 113, 113, 0.9);\n}\n\n/* Responsive */\n\n@media (max-width: 960px) {\n  body {\n    padding: var(--space-md);\n  }\n\n  .shell {\n    grid-template-columns: minmax(0, 1fr);\n  }\n\n  .panel-info {\n    order: -1;\n  }\n}\n\n@media (max-width: 640px) {\n  body {\n    padding: var(--space-sm);\n  }\n\n  .device {\n    border-radius: 26px;\n  }\n\n  .device__body {\n    padding-inline: 0.9rem;\n  }\n\n  .panel-info {\n    padding-inline: 0.9rem;\n  }\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Preview Page</title>\n  <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n  <main class=\"shell\">\n    <section class=\"device\">\n      <header class=\"device__header\">\n        <div class=\"device__signal\"></div>\n        <div class=\"device__signal\"></div>\n        <div class=\"device__signal device__signal--strong\"></div>\n        <span class=\"device__title\">Form Preview</span>\n        <span class=\"device__status\" data-status=\"idle\">Idle</span>\n      </header>\n\n      <section class=\"device__body\">\n        <div class=\"device__hint\">\n          This page contains a minimal form that submits with a single button.\n        </div>\n\n        <form class=\"preview-form\" action=\"submit\" method=\"post\">\n        </form>\n      </section>\n    </section>\n\n    <aside class=\"panel-info\">\n      <h2 class=\"panel-info__title\">Submission log</h2>\n      <ul class=\"log\" id=\"log\"></ul>\n    </aside>\n  </main>\n\n  <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "const form = document.querySelector('.preview-form');\nconst statusEl = document.querySelector('.device__status');\nconst log = document.getElementById('log');\n\nif (form) {\n  const button = document.createElement('button');\n  button.type = 'submit';\n  button.className = 'preview-form__submit';\n  button.textContent = 'Submit';\n  form.appendChild(button);\n\n  form.addEventListener('submit', (event) => {\n    event.preventDefault();\n    if (!button.disabled) {\n      simulateSubmit(button);\n    }\n  });\n}\n\nfunction simulateSubmit(button) {\n  button.disabled = true;\n  setStatus('submitting');\n\n  const start = new Date();\n  const id = Math.random().toString(16).slice(2, 8).toUpperCase();\n\n  const li = document.createElement('li');\n  li.className = 'log__item';\n  li.textContent = `[${start.toLocaleTimeString()}] Sending request #${id}…`;\n  log?.prepend(li);\n\n  const duration = 650 + Math.random() * 900;\n\n  setTimeout(() => {\n    const success = Math.random() > 0.15;\n    const end = new Date();\n    const ms = end.getTime() - start.getTime();\n\n    if (success) {\n      li.classList.add('log__item--success');\n      li.textContent = `[${end.toLocaleTimeString()}] Request #${id} completed in ${ms}ms.`;\n      setStatus('success');\n    } else {\n      li.classList.add('log__item--error');\n      li.textContent = `[${end.toLocaleTimeString()}] Request #${id} failed after ${ms}ms.`;\n      setStatus('error');\n    }\n\n    button.disabled = false;\n\n    setTimeout(() => {\n      setStatus('idle');\n    }, 900);\n  }, duration);\n}\n\nfunction setStatus(kind) {\n  if (!statusEl) return;\n  const map = {\n    idle: 'Idle',\n    submitting: 'Submitting…',\n    success: 'Success',\n    error: 'Error',\n  };\n  statusEl.dataset.status = kind;\n  statusEl.textContent = map[kind] ?? 'Idle';\n}"
  },
  "type": "normal",
  "task": "Add 'Save' button (class 'save') and 'Preview' button (class 'preview') in 'common/SurveyDesign.js'. Click 'Save' button to save Survey data to 'localStorage.data'. Survey data format is like `{title:'survey title', questions:[{className:'Question', title:'title 1', name:'question1'}, {className:'Question', title:'title2', name:'question2'}]}`. Each type of question's JSON data should contain all properties from constructor params and configs. Click 'Preview' button to save Survey data and open preview page in new window. Save codes to 'common/SurveyDesign.js'."
}
```
        
        
*Response (630 outputTokens):*


```js
common/SurveyDesign.js
import { Question } from './Question.js';

export class SurveyDesign {
  constructor(formSelector, title) {
    this.formSelector = formSelector;
    this.title = title;
    this.form = document.querySelector(this.formSelector);

    if (this.form && this.form.parentElement) {
      const controls = document.createElement('div');
      controls.className = 'survey-controls';

      this.addButton = document.createElement('button');
      this.addButton.type = 'button';
      this.addButton.className = 'add-question';
      this.addButton.textContent = 'Add Question';

      this.saveButton = document.createElement('button');
      this.saveButton.type = 'button';
      this.saveButton.className = 'save';
      this.saveButton.textContent = 'Save';

      this.previewButton = document.createElement('button');
      this.previewButton.type = 'button';
      this.previewButton.className = 'preview';
      this.previewButton.textContent = 'Preview';

      controls.appendChild(this.addButton);
      controls.appendChild(this.saveButton);
      controls.appendChild(this.previewButton);

      this.form.parentElement.insertBefore(controls, this.form);

      this.questionCount = 0;

      this.addButton.addEventListener('click', () => {
        this.questionCount += 1;
        const id = Math.random().toString(16).slice(2, 8).toUpperCase();
        const questionTitle = `${this.title} ${this.questionCount}`;
        const name = `q-${id}`;
        const q = new Question(questionTitle, name);
        this.prependQuestion(q);
      });

      this.saveButton.addEventListener('click', () => {
        this.saveSurvey();
      });

      this.previewButton.addEventListener('click', () => {
        this.saveSurvey();
        window.open('preview.html', '_blank');
      });
    }
  }

  getSurveyData() {
    const questions = [];
    if (!this.form) return { title: this.title, questions };

    const fieldsets = this.form.querySelectorAll('fieldset.q');
    fieldsets.forEach((fs) => {
      const legend = fs.querySelector('.q-title');
      const title = legend ? legend.textContent : '';
      const name = fs.id || '';
      questions.push({
        className: 'Question',
        title,
        name,
      });
    });

    return {
      title: this.title,
      questions,
    };
  }

  saveSurvey() {
    const data = this.getSurveyData();
    try {
      localStorage.setItem('data', JSON.stringify(data));
    } catch (e) {
      // ignore storage errors
    }
  }

  prependQuestion(question) {
    if (this.form && question && question.root) {
      this.form.prepend(question.root);
    }
  }

  appendQuestion(question) {
    if (this.form && question && question.root) {
      this.form.appendChild(question.root);
    }
  }
}
```
  
  





			  
			  

### task-5
				
#### 1st Attempt ❌
        
*Description:*
Class SurveyPreview (file 'common/SurveyPreview.js', used by 'preview.js') constructor params are: formSelector (string), title (string). Method 'prependQuestion(question)' and 'appendQuestion(question)' are used to prepend/append a 'question.root' to the form (got by param 'formSelector'). Create a SurveyPreview instance with data parsed from 'localStorage.data' and all questions should use preview mode in which config panel should be hidden and question can not be editable.
        

*Screenshot:*
![screenshot-task-5-0](./task-5-1.png)

        
    
*Request (12254 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n    this.root = document.createElement('fieldset');\n    this.root.className = 'q';\n    this.root.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    const config = document.createElement('div');\n    config.className = 'q-config';\n    if (this.preview) {\n      config.hidden = true;\n    }\n    const removeButton = document.createElement('button');\n    removeButton.type = 'button';\n    removeButton.className = 'q-remove';\n    removeButton.textContent = 'Remove';\n    removeButton.addEventListener('click', () => {\n      this.root.remove();\n    });\n    config.appendChild(removeButton);\n\n    this.root.appendChild(legend);\n    this.root.appendChild(body);\n    this.root.appendChild(config);\n  }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\n\nexport class SurveyDesign {\n  constructor(formSelector, title) {\n    this.formSelector = formSelector;\n    this.title = title;\n    this.form = document.querySelector(this.formSelector);\n\n    if (this.form && this.form.parentElement) {\n      const controls = document.createElement('div');\n      controls.className = 'survey-controls';\n\n      this.addButton = document.createElement('button');\n      this.addButton.type = 'button';\n      this.addButton.className = 'add-question';\n      this.addButton.textContent = 'Add Question';\n\n      this.saveButton = document.createElement('button');\n      this.saveButton.type = 'button';\n      this.saveButton.className = 'save';\n      this.saveButton.textContent = 'Save';\n\n      this.previewButton = document.createElement('button');\n      this.previewButton.type = 'button';\n      this.previewButton.className = 'preview';\n      this.previewButton.textContent = 'Preview';\n\n      controls.appendChild(this.addButton);\n      controls.appendChild(this.saveButton);\n      controls.appendChild(this.previewButton);\n\n      this.form.parentElement.insertBefore(controls, this.form);\n\n      this.questionCount = 0;\n\n      this.addButton.addEventListener('click', () => {\n        this.questionCount += 1;\n        const id = Math.random().toString(16).slice(2, 8).toUpperCase();\n        const questionTitle = `${this.title} ${this.questionCount}`;\n        const name = `q-${id}`;\n        const q = new Question(questionTitle, name);\n        this.prependQuestion(q);\n      });\n\n      this.saveButton.addEventListener('click', () => {\n        this.saveSurvey();\n      });\n\n      this.previewButton.addEventListener('click', () => {\n        this.saveSurvey();\n        window.open('preview.html', '_blank');\n      });\n    }\n  }\n\n  getSurveyData() {\n    const questions = [];\n    if (!this.form) return { title: this.title, questions };\n\n    const fieldsets = this.form.querySelectorAll('fieldset.q');\n    fieldsets.forEach((fs) => {\n      const legend = fs.querySelector('.q-title');\n      const title = legend ? legend.textContent : '';\n      const name = fs.id || '';\n      questions.push({\n        className: 'Question',\n        title,\n        name,\n      });\n    });\n\n    return {\n      title: this.title,\n      questions,\n    };\n  }\n\n  saveSurvey() {\n    const data = this.getSurveyData();\n    try {\n      localStorage.setItem('data', JSON.stringify(data));\n    } catch (e) {\n      // ignore storage errors\n    }\n  }\n\n  prependQuestion(question) {\n    if (this.form && question && question.root) {\n      this.form.prepend(question.root);\n    }\n  }\n\n  appendQuestion(question) {\n    if (this.form && question && question.root) {\n      this.form.appendChild(question.root);\n    }\n  }\n}",
    "design.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\n:root {\n  --color-bg: #0f172a;\n  --color-surface: #020617;\n  --color-surface-alt: #020617;\n  --color-border: #1f2937;\n  --color-border-subtle: #111827;\n  --color-accent: #38bdf8;\n  --color-accent-soft: rgba(56, 189, 248, 0.12);\n  --color-accent-strong: rgba(56, 189, 248, 0.6);\n  --color-text: #e5e7eb;\n  --color-text-muted: #9ca3af;\n  --color-heading: #f9fafb;\n  --shadow-soft: 0 18px 45px rgba(15, 23, 42, 0.85);\n  --radius-lg: 18px;\n  --radius-xl: 24px;\n  --radius-pill: 999px;\n  --space-xs: 0.375rem;\n  --space-sm: 0.75rem;\n  --space-md: 1.25rem;\n  --space-lg: 2rem;\n  --space-xl: 3rem;\n  --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  height: 100%;\n}\n\nbody {\n  font-family: var(--font-sans);\n  background: radial-gradient(circle at top left, #0b1120, #020617 54%, #000000);\n  color: var(--color-text);\n  display: flex;\n  align-items: stretch;\n  justify-content: center;\n  padding: var(--space-lg);\n}\n\n.layout {\n  display: grid;\n  grid-template-columns: minmax(0, 3fr) minmax(0, 2.5fr);\n  gap: var(--space-lg);\n  width: 100%;\n  max-width: 1120px;\n  height: 100%;\n  max-height: 640px;\n}\n\n.panel {\n  border-radius: var(--radius-xl);\n  background: radial-gradient(circle at top left, #020617, #020617 36%, #020617);\n  position: relative;\n  overflow: hidden;\n  border: 1px solid var(--color-border-subtle);\n  box-shadow: var(--shadow-soft);\n  display: flex;\n  flex-direction: column;\n}\n\n.panel::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background:\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.14), transparent 58%),\n    radial-gradient(circle at bottom right, rgba(8, 47, 73, 0.9), transparent 58%);\n  opacity: 0.75;\n  mix-blend-mode: screen;\n  pointer-events: none;\n}\n\n.panel--right {\n  background: linear-gradient(145deg, #020617, #020617 54%, #020617);\n}\n\n.panel--right::before {\n  background:\n    radial-gradient(circle at top right, rgba(56, 189, 248, 0.16), transparent 65%),\n    radial-gradient(circle at bottom left, rgba(8, 47, 73, 0.9), transparent 52%);\n}\n\n.panel__header {\n  position: relative;\n  z-index: 1;\n  padding: var(--space-lg) var(--space-lg) var(--space-md);\n  border-bottom: 1px solid rgba(31, 41, 55, 0.85);\n  backdrop-filter: blur(16px);\n  background: radial-gradient(circle at top left, rgba(30, 64, 175, 0.2), rgba(15, 23, 42, 0.94));\n}\n\n.panel__header--secondary {\n  background: radial-gradient(circle at top right, rgba(56, 189, 248, 0.16), rgba(15, 23, 42, 0.96));\n}\n\n.panel__title {\n  margin: 0 0 0.375rem;\n  font-size: 1.1rem;\n  text-transform: uppercase;\n  letter-spacing: 0.16em;\n  color: var(--color-heading);\n}\n\n.panel__subtitle {\n  margin: 0;\n  font-size: 0.85rem;\n  color: var(--color-text-muted);\n}\n\n.panel__content {\n  position: relative;\n  z-index: 1;\n  padding: var(--space-md) var(--space-lg) var(--space-lg);\n  display: flex;\n  flex-direction: column;\n  gap: var(--space-md);\n}\n\n/* Empty form styling */\n\n.design-form {\n  position: relative;\n  z-index: 1;\n  flex: 1;\n  margin: var(--space-md) var(--space-lg) var(--space-lg);\n  border-radius: calc(var(--radius-lg) + 2px);\n  border: 1px dashed rgba(55, 65, 81, 0.9);\n  background-image:\n    linear-gradient(135deg, rgba(15, 23, 42, 0.9), rgba(15, 23, 42, 0.95)),\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.08), transparent 55%),\n    radial-gradient(circle at bottom right, rgba(8, 47, 73, 0.85), transparent 55%);\n  box-shadow:\n    inset 0 0 0 1px rgba(15, 23, 42, 0.9),\n    0 18px 40px rgba(15, 23, 42, 0.85);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  padding: var(--space-lg);\n  overflow: hidden;\n}\n\n.design-form::before {\n  content: \"Empty form\";\n  position: absolute;\n  top: 0.9rem;\n  left: 1.25rem;\n  padding: 0.18rem 0.65rem;\n  border-radius: var(--radius-pill);\n  border: 1px solid rgba(55, 65, 81, 0.9);\n  background: radial-gradient(circle at top left, rgba(30, 64, 175, 0.65), rgba(15, 23, 42, 0.98));\n  color: var(--color-text-muted);\n  font-size: 0.7rem;\n  text-transform: uppercase;\n  letter-spacing: 0.18em;\n}\n\n.design-form::after {\n  content: \"Add your fields here via HTML, then refine spacing and layout in design.css.\";\n  max-width: 20rem;\n  text-align: center;\n  color: var(--color-text-muted);\n  font-size: 0.85rem;\n  line-height: 1.55;\n}\n\n/* Instructions */\n\n.instructions {\n  margin: 0;\n  padding-left: 1.2rem;\n  display: flex;\n  flex-direction: column;\n  gap: 0.4rem;\n  color: var(--color-text-muted);\n  font-size: 0.88rem;\n}\n\n.instructions__item code {\n  font-family: \"JetBrains Mono\", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, \"Liberation Mono\", \"Courier New\", monospace;\n  font-size: 0.8rem;\n  padding: 0.08rem 0.4rem;\n  border-radius: 999px;\n  border: 1px solid rgba(55, 65, 81, 0.9);\n  background: rgba(15, 23, 42, 0.9);\n  color: var(--color-heading);\n}\n\n/* Button */\n\n.button {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 0.35rem;\n  padding: 0.6rem 1.3rem;\n  border-radius: var(--radius-pill);\n  border: 1px solid rgba(56, 189, 248, 0.8);\n  font-size: 0.86rem;\n  font-weight: 500;\n  text-decoration: none;\n  cursor: pointer;\n  transition:\n    background 160ms ease,\n    border-color 160ms ease,\n    box-shadow 160ms ease,\n    transform 120ms ease;\n  position: relative;\n  overflow: hidden;\n}\n\n.button--primary {\n  background: radial-gradient(circle at top left, rgba(56, 189, 248, 0.16), rgba(8, 47, 73, 0.98));\n  color: var(--color-heading);\n  box-shadow: 0 10px 30px rgba(15, 23, 42, 0.9);\n}\n\n.button--primary::after {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background: linear-gradient(120deg, rgba(56, 189, 248, 0.4), transparent 60%);\n  opacity: 0;\n  transform: translateX(-30%);\n  transition:\n    opacity 180ms ease,\n    transform 220ms ease-out;\n}\n\n.button--primary:hover::after {\n  opacity: 1;\n  transform: translateX(10%);\n}\n\n.button--primary:hover {\n  background: radial-gradient(circle at top left, rgba(56, 189, 248, 0.26), rgba(8, 47, 73, 1));\n  border-color: rgba(56, 189, 248, 0.95);\n  box-shadow:\n    0 16px 40px rgba(15, 23, 42, 0.96),\n    0 0 0 1px rgba(56, 189, 248, 0.45);\n  transform: translateY(-1px);\n}\n\n.button--primary:active {\n  transform: translateY(0);\n  box-shadow: 0 8px 22px rgba(15, 23, 42, 0.9);\n}\n\n/* Responsive */\n\n@media (max-width: 960px) {\n  body {\n    padding: var(--space-md);\n  }\n\n  .layout {\n    grid-template-columns: minmax(0, 1fr);\n    max-height: none;\n  }\n\n  .panel {\n    max-height: none;\n  }\n\n  .design-form {\n    min-height: 220px;\n  }\n}\n\n@media (max-width: 640px) {\n  body {\n    padding: var(--space-sm);\n  }\n\n  .panel__header {\n    padding: var(--space-md);\n  }\n\n  .panel__content {\n    padding: var(--space-md);\n  }\n\n  .design-form {\n    margin-inline: var(--space-md);\n  }\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Design Page</title>\n  <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n  <main class=\"layout\">\n    <section class=\"panel panel--left\">\n      <header class=\"panel__header\">\n        <h1 class=\"panel__title\">Form Designer</h1>\n        <p class=\"panel__subtitle\">This form is intentionally empty. Use this page to style and structure your layout.</p>\n      </header>\n\n      <form class=\"design-form\"></form>\n    </section>\n\n    <section class=\"panel panel--right\">\n      <header class=\"panel__header panel__header--secondary\">\n        <h2 class=\"panel__title\">Instructions</h2>\n      </header>\n      <div class=\"panel__content\">\n        <ol class=\"instructions\">\n          <li class=\"instructions__item\">Open <code>design.css</code> to style the empty form on the left.</li>\n          <li class=\"instructions__item\">Adjust spacing, colors, and typography to match your design system.</li>\n          <li class=\"instructions__item\">Use the preview page (<code>preview.html</code>) to see a live form submission flow.</li>\n        </ol>\n\n        <a href=\"preview.html\" class=\"button button--primary\">Go to Preview</a>\n      </div>\n    </section>\n  </main>\n\n  <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\nconst formSelector = '.design-form';\nconst survey = new SurveyDesign(formSelector, 'Question');\nconst form = document.querySelector(formSelector);\n\nif (form) {\n  form.addEventListener('click', () => {\n    const pulse = document.createElement('span');\n    pulse.className = 'design-form__pulse';\n    form.appendChild(pulse);\n\n    // Trigger reflow for animation restart\n    // eslint-disable-next-line no-unused-expressions\n    pulse.offsetHeight;\n    pulse.classList.add('design-form__pulse--active');\n\n    setTimeout(() => {\n      pulse.remove();\n    }, 600);\n  });\n}\n\nconst style = document.createElement('style');\nstyle.textContent = `\n  .design-form__pulse {\n    position: absolute;\n    inset: 50%;\n    width: 0;\n    height: 0;\n    border-radius: 999px;\n    border: 1px solid rgba(56, 189, 248, 0.65);\n    transform: translate(-50%, -50%);\n    opacity: 0;\n    pointer-events: none;\n  }\n\n  .design-form__pulse--active {\n    animation: design-form-pulse 0.6s ease-out forwards;\n  }\n\n  @keyframes design-form-pulse {\n    0% {\n      width: 0;\n      height: 0;\n      opacity: 0.9;\n    }\n    80% {\n      width: 240%;\n      height: 220%;\n      opacity: 0.2;\n    }\n    100% {\n      width: 260%;\n      height: 240%;\n      opacity: 0;\n    }\n  }\n`;\ndocument.head.appendChild(style);",
    "preview.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\n:root {\n  --color-bg: #020617;\n  --color-shell: #020617;\n  --color-shell-border: #1f2937;\n  --color-shell-highlight: rgba(56, 189, 248, 0.3);\n  --color-screen: #020617;\n  --color-primary: #38bdf8;\n  --color-primary-strong: rgba(56, 189, 248, 0.9);\n  --color-primary-soft: rgba(56, 189, 248, 0.14);\n  --color-danger: #fb7185;\n  --color-success: #4ade80;\n  --color-text: #e5e7eb;\n  --color-text-muted: #9ca3af;\n  --color-log-border: #111827;\n  --shadow-shell: 0 26px 70px rgba(8, 7, 30, 0.95);\n  --radius-shell: 34px;\n  --radius-inner: 22px;\n  --radius-pill: 999px;\n  --space-xs: 0.35rem;\n  --space-sm: 0.7rem;\n  --space-md: 1.3rem;\n  --space-lg: 2.1rem;\n  --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  height: 100%;\n}\n\nbody {\n  background: radial-gradient(circle at top center, #0b1120, #020617 50%, #000);\n  color: var(--color-text);\n  font-family: var(--font-sans);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  padding: var(--space-lg);\n}\n\n.shell {\n  display: grid;\n  grid-template-columns: minmax(0, 3fr) minmax(0, 2.1fr);\n  gap: var(--space-lg);\n  width: 100%;\n  max-width: 1120px;\n  align-items: stretch;\n}\n\n/* Device */\n\n.device {\n  position: relative;\n  border-radius: var(--radius-shell);\n  padding: 10px;\n  background:\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.22), transparent 62%),\n    radial-gradient(circle at bottom right, rgba(15, 23, 42, 0.98), #020617);\n  box-shadow: var(--shadow-shell);\n  border: 1px solid rgba(15, 23, 42, 0.95);\n}\n\n.device::before {\n  content: \"\";\n  position: absolute;\n  inset: 8px;\n  border-radius: calc(var(--radius-shell) - 8px);\n  border: 1px solid rgba(148, 163, 184, 0.25);\n  pointer-events: none;\n  mix-blend-mode: screen;\n}\n\n.device__body {\n  position: relative;\n  border-radius: var(--radius-inner);\n  border: 1px solid rgba(15, 23, 42, 0.9);\n  background:\n    radial-gradient(circle at top left, rgba(15, 23, 42, 0.92), rgba(15, 23, 42, 0.96)),\n    radial-gradient(circle at bottom right, rgba(15, 23, 42, 0.96), #020617);\n  padding: var(--space-md) var(--space-md) var(--space-lg);\n  display: flex;\n  flex-direction: column;\n  gap: var(--space-md);\n}\n\n/* Header */\n\n.device__header {\n  position: relative;\n  display: grid;\n  grid-template-columns: auto 1fr auto;\n  align-items: center;\n  column-gap: 0.7rem;\n  border-radius: calc(var(--radius-inner) - 4px) calc(var(--radius-inner) - 4px) 0 0;\n  padding: 0.8rem 1.1rem;\n  margin-bottom: 0.2rem;\n  border: 1px solid rgba(15, 23, 42, 0.9);\n  border-bottom: none;\n  background:\n    linear-gradient(120deg, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.9)),\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.2), rgba(15, 23, 42, 0.9));\n  backdrop-filter: blur(16px);\n}\n\n.device__header::before {\n  content: \"\";\n  position: absolute;\n  inset-inline: 3.4rem;\n  top: 0.45rem;\n  height: 0.35rem;\n  border-radius: 999px;\n  background: radial-gradient(circle at center, rgba(148, 163, 184, 0.9), rgba(31, 41, 55, 0.4));\n  opacity: 0.7;\n}\n\n.device__signal {\n  width: 6px;\n  height: 18px;\n  border-radius: 999px;\n  background: rgba(30, 64, 175, 0.7);\n  border: 1px solid rgba(15, 23, 42, 0.9);\n  box-shadow:\n    inset 0 0 0 1px rgba(15, 23, 42, 0.9),\n    0 0 12px rgba(37, 99, 235, 0.4);\n}\n\n.device__signal + .device__signal {\n  margin-left: 4px;\n  height: 14px;\n  opacity: 0.8;\n}\n\n.device__signal--strong {\n  height: 22px;\n  background: radial-gradient(circle at top, rgba(56, 189, 248, 0.8), rgba(37, 99, 235, 0.8));\n  box-shadow:\n    inset 0 0 0 1px rgba(15, 23, 42, 0.9),\n    0 0 18px rgba(56, 189, 248, 0.8);\n}\n\n.device__title {\n  justify-self: center;\n  font-size: 0.78rem;\n  text-transform: uppercase;\n  letter-spacing: 0.22em;\n  color: #e2e8f0;\n}\n\n.device__status {\n  justify-self: end;\n  font-size: 0.75rem;\n  padding: 0.16rem 0.58rem;\n  border-radius: var(--radius-pill);\n  border: 1px solid rgba(15, 23, 42, 0.95);\n  background: radial-gradient(circle at top left, rgba(15, 23, 42, 0.92), rgba(15, 23, 42, 0.98));\n  color: var(--color-text-muted);\n}\n\n.device__status[data-status=\"submitting\"] {\n  color: var(--color-primary);\n  border-color: rgba(56, 189, 248, 0.7);\n  box-shadow: 0 0 18px rgba(56, 189, 248, 0.5);\n}\n\n.device__status[data-status=\"success\"] {\n  color: var(--color-success);\n  border-color: rgba(34, 197, 94, 0.6);\n  box-shadow: 0 0 18px rgba(34, 197, 94, 0.5);\n}\n\n.device__status[data-status=\"error\"] {\n  color: var(--color-danger);\n  border-color: rgba(248, 113, 113, 0.6);\n  box-shadow: 0 0 18px rgba(248, 113, 113, 0.4);\n}\n\n/* Hint */\n\n.device__hint {\n  font-size: 0.86rem;\n  line-height: 1.55;\n  color: var(--color-text-muted);\n  padding: 0.8rem 0.9rem;\n  border-radius: calc(var(--radius-inner) - 10px);\n  border: 1px solid rgba(31, 41, 55, 0.9);\n  background:\n    linear-gradient(135deg, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.92)),\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.14), rgba(15, 23, 42, 0.96));\n}\n\n/* Preview form */\n\n.preview-form {\n  margin-top: 0.4rem;\n  padding: 1.2rem 1rem 1.4rem;\n  border-radius: calc(var(--radius-inner) - 10px);\n  border: 1px solid rgba(31, 41, 55, 0.95);\n  background:\n    radial-gradient(circle at top left, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.98)),\n    radial-gradient(circle at bottom right, rgba(15, 23, 42, 0.96), #020617);\n  display: flex;\n  justify-content: center;\n  align-items: center;\n}\n\n/* Submit button */\n\n.preview-form__submit {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 0.35rem;\n  padding: 0.55rem 1.4rem;\n  border-radius: 999px;\n  border: 1px solid rgba(56, 189, 248, 0.85);\n  background:\n    linear-gradient(140deg, rgba(8, 47, 73, 1), rgba(37, 99, 235, 0.9)),\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.35), transparent 60%);\n  color: #e5f4ff;\n  font-size: 0.86rem;\n  font-weight: 500;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  cursor: pointer;\n  position: relative;\n  overflow: hidden;\n  box-shadow:\n    0 14px 30px rgba(15, 23, 42, 0.96),\n    0 0 0 1px rgba(15, 23, 42, 1);\n  transition:\n    transform 120ms ease-out,\n    box-shadow 150ms ease-out,\n    border-color 150ms ease-out,\n    background 180ms ease-out;\n}\n\n.preview-form__submit::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background: linear-gradient(120deg, rgba(56, 189, 248, 0.6), transparent 60%);\n  opacity: 0;\n  transform: translateX(-30%);\n  transition:\n    opacity 180ms ease,\n    transform 220ms ease-out;\n}\n\n.preview-form__submit:hover::before {\n  opacity: 1;\n  transform: translateX(10%);\n}\n\n.preview-form__submit:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 18px 40px rgba(15, 23, 42, 0.98),\n    0 0 0 1px rgba(56, 189, 248, 0.7);\n  border-color: rgba(56, 189, 248, 0.98);\n}\n\n.preview-form__submit:active {\n  transform: translateY(0);\n  box-shadow:\n    0 10px 22px rgba(15, 23, 42, 0.96),\n    0 0 0 1px rgba(15, 23, 42, 1);\n}\n\n.preview-form__submit:disabled {\n  opacity: 0.6;\n  cursor: default;\n  box-shadow: 0 10px 24px rgba(15, 23, 42, 0.9);\n}\n\n/* Panel info + log */\n\n.panel-info {\n  border-radius: 24px;\n  padding: 1.1rem 1.2rem 1.4rem;\n  border: 1px solid rgba(31, 41, 55, 0.9);\n  background:\n    radial-gradient(circle at top right, rgba(56, 189, 248, 0.14), transparent 60%),\n    linear-gradient(145deg, rgba(15, 23, 42, 0.98), rgba(15, 23, 42, 0.98));\n  display: flex;\n  flex-direction: column;\n  gap: 0.9rem;\n}\n\n.panel-info__title {\n  margin: 0;\n  font-size: 0.9rem;\n  text-transform: uppercase;\n  letter-spacing: 0.18em;\n  color: #e5e7eb;\n}\n\n.log {\n  list-style: none;\n  padding: 0.4rem 0.3rem 0.3rem;\n  margin: 0;\n  border-radius: 16px;\n  border: 1px solid rgba(15, 23, 42, 0.95);\n  background: radial-gradient(circle at top left, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.98));\n  display: flex;\n  flex-direction: column;\n  gap: 0.35rem;\n  max-height: 320px;\n  overflow: auto;\n}\n\n.log__item {\n  position: relative;\n  padding: 0.32rem 0.62rem 0.32rem 1.25rem;\n  border-radius: 999px;\n  font-size: 0.78rem;\n  color: var(--color-text-muted);\n  border: 1px solid rgba(31, 41, 55, 0.95);\n  background:\n    linear-gradient(135deg, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.98)),\n    radial-gradient(circle at top left, rgba(15, 23, 42, 0.98), rgba(15, 23, 42, 1));\n}\n\n.log__item::before {\n  content: \"\";\n  position: absolute;\n  left: 0.55rem;\n  top: 50%;\n  transform: translateY(-50%);\n  width: 6px;\n  height: 6px;\n  border-radius: 999px;\n  background: rgba(156, 163, 175, 0.9);\n  box-shadow: 0 0 12px rgba(148, 163, 184, 0.7);\n}\n\n.log__item--success {\n  color: #bbf7d0;\n  border-color: rgba(34, 197, 94, 0.45);\n  background:\n    linear-gradient(135deg, rgba(22, 163, 74, 0.18), rgba(15, 23, 42, 0.98));\n}\n\n.log__item--success::before {\n  background: rgba(34, 197, 94, 0.95);\n  box-shadow: 0 0 14px rgba(34, 197, 94, 0.9);\n}\n\n.log__item--error {\n  color: #fecaca;\n  border-color: rgba(248, 113, 113, 0.45);\n  background:\n    linear-gradient(135deg, rgba(248, 113, 113, 0.16), rgba(15, 23, 42, 0.98));\n}\n\n.log__item--error::before {\n  background: rgba(248, 113, 113, 0.95);\n  box-shadow: 0 0 14px rgba(248, 113, 113, 0.9);\n}\n\n/* Responsive */\n\n@media (max-width: 960px) {\n  body {\n    padding: var(--space-md);\n  }\n\n  .shell {\n    grid-template-columns: minmax(0, 1fr);\n  }\n\n  .panel-info {\n    order: -1;\n  }\n}\n\n@media (max-width: 640px) {\n  body {\n    padding: var(--space-sm);\n  }\n\n  .device {\n    border-radius: 26px;\n  }\n\n  .device__body {\n    padding-inline: 0.9rem;\n  }\n\n  .panel-info {\n    padding-inline: 0.9rem;\n  }\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Preview Page</title>\n  <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n  <main class=\"shell\">\n    <section class=\"device\">\n      <header class=\"device__header\">\n        <div class=\"device__signal\"></div>\n        <div class=\"device__signal\"></div>\n        <div class=\"device__signal device__signal--strong\"></div>\n        <span class=\"device__title\">Form Preview</span>\n        <span class=\"device__status\" data-status=\"idle\">Idle</span>\n      </header>\n\n      <section class=\"device__body\">\n        <div class=\"device__hint\">\n          This page contains a minimal form that submits with a single button.\n        </div>\n\n        <form class=\"preview-form\" action=\"submit\" method=\"post\">\n        </form>\n      </section>\n    </section>\n\n    <aside class=\"panel-info\">\n      <h2 class=\"panel-info__title\">Submission log</h2>\n      <ul class=\"log\" id=\"log\"></ul>\n    </aside>\n  </main>\n\n  <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "const form = document.querySelector('.preview-form');\nconst statusEl = document.querySelector('.device__status');\nconst log = document.getElementById('log');\n\nif (form) {\n  const button = document.createElement('button');\n  button.type = 'submit';\n  button.className = 'preview-form__submit';\n  button.textContent = 'Submit';\n  form.appendChild(button);\n\n  form.addEventListener('submit', (event) => {\n    event.preventDefault();\n    if (!button.disabled) {\n      simulateSubmit(button);\n    }\n  });\n}\n\nfunction simulateSubmit(button) {\n  button.disabled = true;\n  setStatus('submitting');\n\n  const start = new Date();\n  const id = Math.random().toString(16).slice(2, 8).toUpperCase();\n\n  const li = document.createElement('li');\n  li.className = 'log__item';\n  li.textContent = `[${start.toLocaleTimeString()}] Sending request #${id}…`;\n  log?.prepend(li);\n\n  const duration = 650 + Math.random() * 900;\n\n  setTimeout(() => {\n    const success = Math.random() > 0.15;\n    const end = new Date();\n    const ms = end.getTime() - start.getTime();\n\n    if (success) {\n      li.classList.add('log__item--success');\n      li.textContent = `[${end.toLocaleTimeString()}] Request #${id} completed in ${ms}ms.`;\n      setStatus('success');\n    } else {\n      li.classList.add('log__item--error');\n      li.textContent = `[${end.toLocaleTimeString()}] Request #${id} failed after ${ms}ms.`;\n      setStatus('error');\n    }\n\n    button.disabled = false;\n\n    setTimeout(() => {\n      setStatus('idle');\n    }, 900);\n  }, duration);\n}\n\nfunction setStatus(kind) {\n  if (!statusEl) return;\n  const map = {\n    idle: 'Idle',\n    submitting: 'Submitting…',\n    success: 'Success',\n    error: 'Error',\n  };\n  statusEl.dataset.status = kind;\n  statusEl.textContent = map[kind] ?? 'Idle';\n}"
  },
  "type": "normal",
  "task": "Class SurveyPreview (file 'common/SurveyPreview.js', used by 'preview.js') constructor params are: formSelector (string), title (string). Method 'prependQuestion(question)' and 'appendQuestion(question)' are used to prepend/append a 'question.root' to the form (got by param 'formSelector'). Create a SurveyPreview instance with data parsed from 'localStorage.data' and all questions should use preview mode in which config panel should be hidden and question can not be editable."
}
```
        
        
*Response (288 outputTokens):*


```js
common/SurveyPreview.js
import { Question } from './Question.js';

export class SurveyPreview {
  constructor(formSelector, title) {
    this.formSelector = formSelector;
    this.title = title;
    this.form = document.querySelector(this.formSelector);
    this.questionCount = 0;

    const dataRaw = localStorage.getItem('data');
    if (!dataRaw) return;

    let data;
    try {
      data = JSON.parse(dataRaw);
    } catch {
      return;
    }

    if (!data || !Array.isArray(data.questions)) return;

    data.questions.forEach((qData) => {
      const questionTitle = qData.title || `${this.title} ${this.questionCount + 1}`;
      const name = qData.name || `q-${Math.random().toString(16).slice(2, 8).toUpperCase()}`;
      const question = new Question(questionTitle, name, true);
      this.appendQuestion(question);
      this.questionCount += 1;
    });
  }

  prependQuestion(question) {
    if (this.form && question && question.root) {
      this.form.prepend(question.root);
    }
  }

  appendQuestion(question) {
    if (this.form && question && question.root) {
      this.form.appendChild(question.root);
    }
  }
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/survey@0.0.1 test
> npx @web-bench/test-util 5
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec 
Running 18 tests using 9 workers
  1) [chromium] › test/task-5.spec.js:28:1 › preview questions ─────────────────────────────────────
    Error: expect(locator).toHaveCount(expected) failed
    Locator:  locator('fieldset.q')
    Expected: 2
    Received: 0
    Timeout:  5000ms
    Call log:
      - Expect "toHaveCount" with timeout 5000ms
      - waiting for locator('fieldset.q')
        9 × locator resolved to 0 elements
          - unexpected value "0"
      35 |
      36 |   const previewPage = await previewPagePromise
    > 37 |   await expect(previewPage.locator('fieldset.q')).toHaveCount(2)
         |                                                   ^
      38 | })
      39 |
      40 | test('preview question, readonly title, no config', async ({ page: designPage, context }) => {
        at ./task-5.spec.js:37:51
    Error Context: test-results/task-5-preview-questions-chromium/error-context.md
  2) [chromium] › test/task-5.spec.js:40:1 › preview question, readonly title, no config ───────────
    Error: expect(locator).not.toHaveAttribute(expected) failed
    Locator: locator('.q-title')
    Expected: not "true"
    Timeout: 5000ms
    Error: element(s) not found
    Call log:
      - Expect "not toHaveAttribute" with timeout 5000ms
      - waiting for locator('.q-title')
      47 |   await expect(previewPage.locator('.q-config')).toBeHidden()
      48 |   const title = previewPage.locator('.q-title')
    > 49 |   await expect(title).not.toHaveAttribute('contenteditable', 'true')
         |                           ^
      50 |   await title.click({ force: true })
      51 |   await expect(title).not.toHaveAttribute('contenteditable', 'true')
      52 | })
        at ./task-5.spec.js:49:27
    Error Context: test-results/task-5-preview-question-readonly-title-no-config-chromium/error-context.md
  2 failed
    [chromium] › test/task-5.spec.js:28:1 › preview questions ──────────────────────────────────────
    [chromium] › test/task-5.spec.js:40:1 › preview question, readonly title, no config ────────────
  16 passed (6.4s)



#### 2nd Attempt ❌
        
*Description:*
Class SurveyPreview (file 'common/SurveyPreview.js', used by 'preview.js') constructor params are: formSelector (string), title (string). Method 'prependQuestion(question)' and 'appendQuestion(question)' are used to prepend/append a 'question.root' to the form (got by param 'formSelector'). Create a SurveyPreview instance with data parsed from 'localStorage.data' and all questions should use preview mode in which config panel should be hidden and question can not be editable.
        

*Screenshot:*
![screenshot-task-5-1](./task-5-2.png)

        
    
*Request (13207 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n    this.root = document.createElement('fieldset');\n    this.root.className = 'q';\n    this.root.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    const config = document.createElement('div');\n    config.className = 'q-config';\n    if (this.preview) {\n      config.hidden = true;\n    }\n    const removeButton = document.createElement('button');\n    removeButton.type = 'button';\n    removeButton.className = 'q-remove';\n    removeButton.textContent = 'Remove';\n    removeButton.addEventListener('click', () => {\n      this.root.remove();\n    });\n    config.appendChild(removeButton);\n\n    this.root.appendChild(legend);\n    this.root.appendChild(body);\n    this.root.appendChild(config);\n  }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\n\nexport class SurveyDesign {\n  constructor(formSelector, title) {\n    this.formSelector = formSelector;\n    this.title = title;\n    this.form = document.querySelector(this.formSelector);\n\n    if (this.form && this.form.parentElement) {\n      const controls = document.createElement('div');\n      controls.className = 'survey-controls';\n\n      this.addButton = document.createElement('button');\n      this.addButton.type = 'button';\n      this.addButton.className = 'add-question';\n      this.addButton.textContent = 'Add Question';\n\n      this.saveButton = document.createElement('button');\n      this.saveButton.type = 'button';\n      this.saveButton.className = 'save';\n      this.saveButton.textContent = 'Save';\n\n      this.previewButton = document.createElement('button');\n      this.previewButton.type = 'button';\n      this.previewButton.className = 'preview';\n      this.previewButton.textContent = 'Preview';\n\n      controls.appendChild(this.addButton);\n      controls.appendChild(this.saveButton);\n      controls.appendChild(this.previewButton);\n\n      this.form.parentElement.insertBefore(controls, this.form);\n\n      this.questionCount = 0;\n\n      this.addButton.addEventListener('click', () => {\n        this.questionCount += 1;\n        const id = Math.random().toString(16).slice(2, 8).toUpperCase();\n        const questionTitle = `${this.title} ${this.questionCount}`;\n        const name = `q-${id}`;\n        const q = new Question(questionTitle, name);\n        this.prependQuestion(q);\n      });\n\n      this.saveButton.addEventListener('click', () => {\n        this.saveSurvey();\n      });\n\n      this.previewButton.addEventListener('click', () => {\n        this.saveSurvey();\n        window.open('preview.html', '_blank');\n      });\n    }\n  }\n\n  getSurveyData() {\n    const questions = [];\n    if (!this.form) return { title: this.title, questions };\n\n    const fieldsets = this.form.querySelectorAll('fieldset.q');\n    fieldsets.forEach((fs) => {\n      const legend = fs.querySelector('.q-title');\n      const title = legend ? legend.textContent : '';\n      const name = fs.id || '';\n      questions.push({\n        className: 'Question',\n        title,\n        name,\n      });\n    });\n\n    return {\n      title: this.title,\n      questions,\n    };\n  }\n\n  saveSurvey() {\n    const data = this.getSurveyData();\n    try {\n      localStorage.setItem('data', JSON.stringify(data));\n    } catch (e) {\n      // ignore storage errors\n    }\n  }\n\n  prependQuestion(question) {\n    if (this.form && question && question.root) {\n      this.form.prepend(question.root);\n    }\n  }\n\n  appendQuestion(question) {\n    if (this.form && question && question.root) {\n      this.form.appendChild(question.root);\n    }\n  }\n}",
    "common/SurveyPreview.js": "import { Question } from './Question.js';\n\nexport class SurveyPreview {\n  constructor(formSelector, title) {\n    this.formSelector = formSelector;\n    this.title = title;\n    this.form = document.querySelector(this.formSelector);\n    this.questionCount = 0;\n\n    const dataRaw = localStorage.getItem('data');\n    if (!dataRaw) return;\n\n    let data;\n    try {\n      data = JSON.parse(dataRaw);\n    } catch {\n      return;\n    }\n\n    if (!data || !Array.isArray(data.questions)) return;\n\n    data.questions.forEach((qData) => {\n      const questionTitle = qData.title || `${this.title} ${this.questionCount + 1}`;\n      const name = qData.name || `q-${Math.random().toString(16).slice(2, 8).toUpperCase()}`;\n      const question = new Question(questionTitle, name, true);\n      this.appendQuestion(question);\n      this.questionCount += 1;\n    });\n  }\n\n  prependQuestion(question) {\n    if (this.form && question && question.root) {\n      this.form.prepend(question.root);\n    }\n  }\n\n  appendQuestion(question) {\n    if (this.form && question && question.root) {\n      this.form.appendChild(question.root);\n    }\n  }",
    "design.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\n:root {\n  --color-bg: #0f172a;\n  --color-surface: #020617;\n  --color-surface-alt: #020617;\n  --color-border: #1f2937;\n  --color-border-subtle: #111827;\n  --color-accent: #38bdf8;\n  --color-accent-soft: rgba(56, 189, 248, 0.12);\n  --color-accent-strong: rgba(56, 189, 248, 0.6);\n  --color-text: #e5e7eb;\n  --color-text-muted: #9ca3af;\n  --color-heading: #f9fafb;\n  --shadow-soft: 0 18px 45px rgba(15, 23, 42, 0.85);\n  --radius-lg: 18px;\n  --radius-xl: 24px;\n  --radius-pill: 999px;\n  --space-xs: 0.375rem;\n  --space-sm: 0.75rem;\n  --space-md: 1.25rem;\n  --space-lg: 2rem;\n  --space-xl: 3rem;\n  --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  height: 100%;\n}\n\nbody {\n  font-family: var(--font-sans);\n  background: radial-gradient(circle at top left, #0b1120, #020617 54%, #000000);\n  color: var(--color-text);\n  display: flex;\n  align-items: stretch;\n  justify-content: center;\n  padding: var(--space-lg);\n}\n\n.layout {\n  display: grid;\n  grid-template-columns: minmax(0, 3fr) minmax(0, 2.5fr);\n  gap: var(--space-lg);\n  width: 100%;\n  max-width: 1120px;\n  height: 100%;\n  max-height: 640px;\n}\n\n.panel {\n  border-radius: var(--radius-xl);\n  background: radial-gradient(circle at top left, #020617, #020617 36%, #020617);\n  position: relative;\n  overflow: hidden;\n  border: 1px solid var(--color-border-subtle);\n  box-shadow: var(--shadow-soft);\n  display: flex;\n  flex-direction: column;\n}\n\n.panel::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background:\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.14), transparent 58%),\n    radial-gradient(circle at bottom right, rgba(8, 47, 73, 0.9), transparent 58%);\n  opacity: 0.75;\n  mix-blend-mode: screen;\n  pointer-events: none;\n}\n\n.panel--right {\n  background: linear-gradient(145deg, #020617, #020617 54%, #020617);\n}\n\n.panel--right::before {\n  background:\n    radial-gradient(circle at top right, rgba(56, 189, 248, 0.16), transparent 65%),\n    radial-gradient(circle at bottom left, rgba(8, 47, 73, 0.9), transparent 52%);\n}\n\n.panel__header {\n  position: relative;\n  z-index: 1;\n  padding: var(--space-lg) var(--space-lg) var(--space-md);\n  border-bottom: 1px solid rgba(31, 41, 55, 0.85);\n  backdrop-filter: blur(16px);\n  background: radial-gradient(circle at top left, rgba(30, 64, 175, 0.2), rgba(15, 23, 42, 0.94));\n}\n\n.panel__header--secondary {\n  background: radial-gradient(circle at top right, rgba(56, 189, 248, 0.16), rgba(15, 23, 42, 0.96));\n}\n\n.panel__title {\n  margin: 0 0 0.375rem;\n  font-size: 1.1rem;\n  text-transform: uppercase;\n  letter-spacing: 0.16em;\n  color: var(--color-heading);\n}\n\n.panel__subtitle {\n  margin: 0;\n  font-size: 0.85rem;\n  color: var(--color-text-muted);\n}\n\n.panel__content {\n  position: relative;\n  z-index: 1;\n  padding: var(--space-md) var(--space-lg) var(--space-lg);\n  display: flex;\n  flex-direction: column;\n  gap: var(--space-md);\n}\n\n/* Empty form styling */\n\n.design-form {\n  position: relative;\n  z-index: 1;\n  flex: 1;\n  margin: var(--space-md) var(--space-lg) var(--space-lg);\n  border-radius: calc(var(--radius-lg) + 2px);\n  border: 1px dashed rgba(55, 65, 81, 0.9);\n  background-image:\n    linear-gradient(135deg, rgba(15, 23, 42, 0.9), rgba(15, 23, 42, 0.95)),\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.08), transparent 55%),\n    radial-gradient(circle at bottom right, rgba(8, 47, 73, 0.85), transparent 55%);\n  box-shadow:\n    inset 0 0 0 1px rgba(15, 23, 42, 0.9),\n    0 18px 40px rgba(15, 23, 42, 0.85);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  padding: var(--space-lg);\n  overflow: hidden;\n}\n\n.design-form::before {\n  content: \"Empty form\";\n  position: absolute;\n  top: 0.9rem;\n  left: 1.25rem;\n  padding: 0.18rem 0.65rem;\n  border-radius: var(--radius-pill);\n  border: 1px solid rgba(55, 65, 81, 0.9);\n  background: radial-gradient(circle at top left, rgba(30, 64, 175, 0.65), rgba(15, 23, 42, 0.98));\n  color: var(--color-text-muted);\n  font-size: 0.7rem;\n  text-transform: uppercase;\n  letter-spacing: 0.18em;\n}\n\n.design-form::after {\n  content: \"Add your fields here via HTML, then refine spacing and layout in design.css.\";\n  max-width: 20rem;\n  text-align: center;\n  color: var(--color-text-muted);\n  font-size: 0.85rem;\n  line-height: 1.55;\n}\n\n/* Instructions */\n\n.instructions {\n  margin: 0;\n  padding-left: 1.2rem;\n  display: flex;\n  flex-direction: column;\n  gap: 0.4rem;\n  color: var(--color-text-muted);\n  font-size: 0.88rem;\n}\n\n.instructions__item code {\n  font-family: \"JetBrains Mono\", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, \"Liberation Mono\", \"Courier New\", monospace;\n  font-size: 0.8rem;\n  padding: 0.08rem 0.4rem;\n  border-radius: 999px;\n  border: 1px solid rgba(55, 65, 81, 0.9);\n  background: rgba(15, 23, 42, 0.9);\n  color: var(--color-heading);\n}\n\n/* Button */\n\n.button {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 0.35rem;\n  padding: 0.6rem 1.3rem;\n  border-radius: var(--radius-pill);\n  border: 1px solid rgba(56, 189, 248, 0.8);\n  font-size: 0.86rem;\n  font-weight: 500;\n  text-decoration: none;\n  cursor: pointer;\n  transition:\n    background 160ms ease,\n    border-color 160ms ease,\n    box-shadow 160ms ease,\n    transform 120ms ease;\n  position: relative;\n  overflow: hidden;\n}\n\n.button--primary {\n  background: radial-gradient(circle at top left, rgba(56, 189, 248, 0.16), rgba(8, 47, 73, 0.98));\n  color: var(--color-heading);\n  box-shadow: 0 10px 30px rgba(15, 23, 42, 0.9);\n}\n\n.button--primary::after {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background: linear-gradient(120deg, rgba(56, 189, 248, 0.4), transparent 60%);\n  opacity: 0;\n  transform: translateX(-30%);\n  transition:\n    opacity 180ms ease,\n    transform 220ms ease-out;\n}\n\n.button--primary:hover::after {\n  opacity: 1;\n  transform: translateX(10%);\n}\n\n.button--primary:hover {\n  background: radial-gradient(circle at top left, rgba(56, 189, 248, 0.26), rgba(8, 47, 73, 1));\n  border-color: rgba(56, 189, 248, 0.95);\n  box-shadow:\n    0 16px 40px rgba(15, 23, 42, 0.96),\n    0 0 0 1px rgba(56, 189, 248, 0.45);\n  transform: translateY(-1px);\n}\n\n.button--primary:active {\n  transform: translateY(0);\n  box-shadow: 0 8px 22px rgba(15, 23, 42, 0.9);\n}\n\n/* Responsive */\n\n@media (max-width: 960px) {\n  body {\n    padding: var(--space-md);\n  }\n\n  .layout {\n    grid-template-columns: minmax(0, 1fr);\n    max-height: none;\n  }\n\n  .panel {\n    max-height: none;\n  }\n\n  .design-form {\n    min-height: 220px;\n  }\n}\n\n@media (max-width: 640px) {\n  body {\n    padding: var(--space-sm);\n  }\n\n  .panel__header {\n    padding: var(--space-md);\n  }\n\n  .panel__content {\n    padding: var(--space-md);\n  }\n\n  .design-form {\n    margin-inline: var(--space-md);\n  }\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Design Page</title>\n  <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n  <main class=\"layout\">\n    <section class=\"panel panel--left\">\n      <header class=\"panel__header\">\n        <h1 class=\"panel__title\">Form Designer</h1>\n        <p class=\"panel__subtitle\">This form is intentionally empty. Use this page to style and structure your layout.</p>\n      </header>\n\n      <form class=\"design-form\"></form>\n    </section>\n\n    <section class=\"panel panel--right\">\n      <header class=\"panel__header panel__header--secondary\">\n        <h2 class=\"panel__title\">Instructions</h2>\n      </header>\n      <div class=\"panel__content\">\n        <ol class=\"instructions\">\n          <li class=\"instructions__item\">Open <code>design.css</code> to style the empty form on the left.</li>\n          <li class=\"instructions__item\">Adjust spacing, colors, and typography to match your design system.</li>\n          <li class=\"instructions__item\">Use the preview page (<code>preview.html</code>) to see a live form submission flow.</li>\n        </ol>\n\n        <a href=\"preview.html\" class=\"button button--primary\">Go to Preview</a>\n      </div>\n    </section>\n  </main>\n\n  <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\nconst formSelector = '.design-form';\nconst survey = new SurveyDesign(formSelector, 'Question');\nconst form = document.querySelector(formSelector);\n\nif (form) {\n  form.addEventListener('click', () => {\n    const pulse = document.createElement('span');\n    pulse.className = 'design-form__pulse';\n    form.appendChild(pulse);\n\n    // Trigger reflow for animation restart\n    // eslint-disable-next-line no-unused-expressions\n    pulse.offsetHeight;\n    pulse.classList.add('design-form__pulse--active');\n\n    setTimeout(() => {\n      pulse.remove();\n    }, 600);\n  });\n}\n\nconst style = document.createElement('style');\nstyle.textContent = `\n  .design-form__pulse {\n    position: absolute;\n    inset: 50%;\n    width: 0;\n    height: 0;\n    border-radius: 999px;\n    border: 1px solid rgba(56, 189, 248, 0.65);\n    transform: translate(-50%, -50%);\n    opacity: 0;\n    pointer-events: none;\n  }\n\n  .design-form__pulse--active {\n    animation: design-form-pulse 0.6s ease-out forwards;\n  }\n\n  @keyframes design-form-pulse {\n    0% {\n      width: 0;\n      height: 0;\n      opacity: 0.9;\n    }\n    80% {\n      width: 240%;\n      height: 220%;\n      opacity: 0.2;\n    }\n    100% {\n      width: 260%;\n      height: 240%;\n      opacity: 0;\n    }\n  }\n`;\ndocument.head.appendChild(style);",
    "preview.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\n:root {\n  --color-bg: #020617;\n  --color-shell: #020617;\n  --color-shell-border: #1f2937;\n  --color-shell-highlight: rgba(56, 189, 248, 0.3);\n  --color-screen: #020617;\n  --color-primary: #38bdf8;\n  --color-primary-strong: rgba(56, 189, 248, 0.9);\n  --color-primary-soft: rgba(56, 189, 248, 0.14);\n  --color-danger: #fb7185;\n  --color-success: #4ade80;\n  --color-text: #e5e7eb;\n  --color-text-muted: #9ca3af;\n  --color-log-border: #111827;\n  --shadow-shell: 0 26px 70px rgba(8, 7, 30, 0.95);\n  --radius-shell: 34px;\n  --radius-inner: 22px;\n  --radius-pill: 999px;\n  --space-xs: 0.35rem;\n  --space-sm: 0.7rem;\n  --space-md: 1.3rem;\n  --space-lg: 2.1rem;\n  --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  height: 100%;\n}\n\nbody {\n  background: radial-gradient(circle at top center, #0b1120, #020617 50%, #000);\n  color: var(--color-text);\n  font-family: var(--font-sans);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  padding: var(--space-lg);\n}\n\n.shell {\n  display: grid;\n  grid-template-columns: minmax(0, 3fr) minmax(0, 2.1fr);\n  gap: var(--space-lg);\n  width: 100%;\n  max-width: 1120px;\n  align-items: stretch;\n}\n\n/* Device */\n\n.device {\n  position: relative;\n  border-radius: var(--radius-shell);\n  padding: 10px;\n  background:\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.22), transparent 62%),\n    radial-gradient(circle at bottom right, rgba(15, 23, 42, 0.98), #020617);\n  box-shadow: var(--shadow-shell);\n  border: 1px solid rgba(15, 23, 42, 0.95);\n}\n\n.device::before {\n  content: \"\";\n  position: absolute;\n  inset: 8px;\n  border-radius: calc(var(--radius-shell) - 8px);\n  border: 1px solid rgba(148, 163, 184, 0.25);\n  pointer-events: none;\n  mix-blend-mode: screen;\n}\n\n.device__body {\n  position: relative;\n  border-radius: var(--radius-inner);\n  border: 1px solid rgba(15, 23, 42, 0.9);\n  background:\n    radial-gradient(circle at top left, rgba(15, 23, 42, 0.92), rgba(15, 23, 42, 0.96)),\n    radial-gradient(circle at bottom right, rgba(15, 23, 42, 0.96), #020617);\n  padding: var(--space-md) var(--space-md) var(--space-lg);\n  display: flex;\n  flex-direction: column;\n  gap: var(--space-md);\n}\n\n/* Header */\n\n.device__header {\n  position: relative;\n  display: grid;\n  grid-template-columns: auto 1fr auto;\n  align-items: center;\n  column-gap: 0.7rem;\n  border-radius: calc(var(--radius-inner) - 4px) calc(var(--radius-inner) - 4px) 0 0;\n  padding: 0.8rem 1.1rem;\n  margin-bottom: 0.2rem;\n  border: 1px solid rgba(15, 23, 42, 0.9);\n  border-bottom: none;\n  background:\n    linear-gradient(120deg, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.9)),\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.2), rgba(15, 23, 42, 0.9));\n  backdrop-filter: blur(16px);\n}\n\n.device__header::before {\n  content: \"\";\n  position: absolute;\n  inset-inline: 3.4rem;\n  top: 0.45rem;\n  height: 0.35rem;\n  border-radius: 999px;\n  background: radial-gradient(circle at center, rgba(148, 163, 184, 0.9), rgba(31, 41, 55, 0.4));\n  opacity: 0.7;\n}\n\n.device__signal {\n  width: 6px;\n  height: 18px;\n  border-radius: 999px;\n  background: rgba(30, 64, 175, 0.7);\n  border: 1px solid rgba(15, 23, 42, 0.9);\n  box-shadow:\n    inset 0 0 0 1px rgba(15, 23, 42, 0.9),\n    0 0 12px rgba(37, 99, 235, 0.4);\n}\n\n.device__signal + .device__signal {\n  margin-left: 4px;\n  height: 14px;\n  opacity: 0.8;\n}\n\n.device__signal--strong {\n  height: 22px;\n  background: radial-gradient(circle at top, rgba(56, 189, 248, 0.8), rgba(37, 99, 235, 0.8));\n  box-shadow:\n    inset 0 0 0 1px rgba(15, 23, 42, 0.9),\n    0 0 18px rgba(56, 189, 248, 0.8);\n}\n\n.device__title {\n  justify-self: center;\n  font-size: 0.78rem;\n  text-transform: uppercase;\n  letter-spacing: 0.22em;\n  color: #e2e8f0;\n}\n\n.device__status {\n  justify-self: end;\n  font-size: 0.75rem;\n  padding: 0.16rem 0.58rem;\n  border-radius: var(--radius-pill);\n  border: 1px solid rgba(15, 23, 42, 0.95);\n  background: radial-gradient(circle at top left, rgba(15, 23, 42, 0.92), rgba(15, 23, 42, 0.98));\n  color: var(--color-text-muted);\n}\n\n.device__status[data-status=\"submitting\"] {\n  color: var(--color-primary);\n  border-color: rgba(56, 189, 248, 0.7);\n  box-shadow: 0 0 18px rgba(56, 189, 248, 0.5);\n}\n\n.device__status[data-status=\"success\"] {\n  color: var(--color-success);\n  border-color: rgba(34, 197, 94, 0.6);\n  box-shadow: 0 0 18px rgba(34, 197, 94, 0.5);\n}\n\n.device__status[data-status=\"error\"] {\n  color: var(--color-danger);\n  border-color: rgba(248, 113, 113, 0.6);\n  box-shadow: 0 0 18px rgba(248, 113, 113, 0.4);\n}\n\n/* Hint */\n\n.device__hint {\n  font-size: 0.86rem;\n  line-height: 1.55;\n  color: var(--color-text-muted);\n  padding: 0.8rem 0.9rem;\n  border-radius: calc(var(--radius-inner) - 10px);\n  border: 1px solid rgba(31, 41, 55, 0.9);\n  background:\n    linear-gradient(135deg, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.92)),\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.14), rgba(15, 23, 42, 0.96));\n}\n\n/* Preview form */\n\n.preview-form {\n  margin-top: 0.4rem;\n  padding: 1.2rem 1rem 1.4rem;\n  border-radius: calc(var(--radius-inner) - 10px);\n  border: 1px solid rgba(31, 41, 55, 0.95);\n  background:\n    radial-gradient(circle at top left, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.98)),\n    radial-gradient(circle at bottom right, rgba(15, 23, 42, 0.96), #020617);\n  display: flex;\n  justify-content: center;\n  align-items: center;\n}\n\n/* Submit button */\n\n.preview-form__submit {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  gap: 0.35rem;\n  padding: 0.55rem 1.4rem;\n  border-radius: 999px;\n  border: 1px solid rgba(56, 189, 248, 0.85);\n  background:\n    linear-gradient(140deg, rgba(8, 47, 73, 1), rgba(37, 99, 235, 0.9)),\n    radial-gradient(circle at top left, rgba(56, 189, 248, 0.35), transparent 60%);\n  color: #e5f4ff;\n  font-size: 0.86rem;\n  font-weight: 500;\n  letter-spacing: 0.04em;\n  text-transform: uppercase;\n  cursor: pointer;\n  position: relative;\n  overflow: hidden;\n  box-shadow:\n    0 14px 30px rgba(15, 23, 42, 0.96),\n    0 0 0 1px rgba(15, 23, 42, 1);\n  transition:\n    transform 120ms ease-out,\n    box-shadow 150ms ease-out,\n    border-color 150ms ease-out,\n    background 180ms ease-out;\n}\n\n.preview-form__submit::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background: linear-gradient(120deg, rgba(56, 189, 248, 0.6), transparent 60%);\n  opacity: 0;\n  transform: translateX(-30%);\n  transition:\n    opacity 180ms ease,\n    transform 220ms ease-out;\n}\n\n.preview-form__submit:hover::before {\n  opacity: 1;\n  transform: translateX(10%);\n}\n\n.preview-form__submit:hover {\n  transform: translateY(-1px);\n  box-shadow:\n    0 18px 40px rgba(15, 23, 42, 0.98),\n    0 0 0 1px rgba(56, 189, 248, 0.7);\n  border-color: rgba(56, 189, 248, 0.98);\n}\n\n.preview-form__submit:active {\n  transform: translateY(0);\n  box-shadow:\n    0 10px 22px rgba(15, 23, 42, 0.96),\n    0 0 0 1px rgba(15, 23, 42, 1);\n}\n\n.preview-form__submit:disabled {\n  opacity: 0.6;\n  cursor: default;\n  box-shadow: 0 10px 24px rgba(15, 23, 42, 0.9);\n}\n\n/* Panel info + log */\n\n.panel-info {\n  border-radius: 24px;\n  padding: 1.1rem 1.2rem 1.4rem;\n  border: 1px solid rgba(31, 41, 55, 0.9);\n  background:\n    radial-gradient(circle at top right, rgba(56, 189, 248, 0.14), transparent 60%),\n    linear-gradient(145deg, rgba(15, 23, 42, 0.98), rgba(15, 23, 42, 0.98));\n  display: flex;\n  flex-direction: column;\n  gap: 0.9rem;\n}\n\n.panel-info__title {\n  margin: 0;\n  font-size: 0.9rem;\n  text-transform: uppercase;\n  letter-spacing: 0.18em;\n  color: #e5e7eb;\n}\n\n.log {\n  list-style: none;\n  padding: 0.4rem 0.3rem 0.3rem;\n  margin: 0;\n  border-radius: 16px;\n  border: 1px solid rgba(15, 23, 42, 0.95);\n  background: radial-gradient(circle at top left, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.98));\n  display: flex;\n  flex-direction: column;\n  gap: 0.35rem;\n  max-height: 320px;\n  overflow: auto;\n}\n\n.log__item {\n  position: relative;\n  padding: 0.32rem 0.62rem 0.32rem 1.25rem;\n  border-radius: 999px;\n  font-size: 0.78rem;\n  color: var(--color-text-muted);\n  border: 1px solid rgba(31, 41, 55, 0.95);\n  background:\n    linear-gradient(135deg, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.98)),\n    radial-gradient(circle at top left, rgba(15, 23, 42, 0.98), rgba(15, 23, 42, 1));\n}\n\n.log__item::before {\n  content: \"\";\n  position: absolute;\n  left: 0.55rem;\n  top: 50%;\n  transform: translateY(-50%);\n  width: 6px;\n  height: 6px;\n  border-radius: 999px;\n  background: rgba(156, 163, 175, 0.9);\n  box-shadow: 0 0 12px rgba(148, 163, 184, 0.7);\n}\n\n.log__item--success {\n  color: #bbf7d0;\n  border-color: rgba(34, 197, 94, 0.45);\n  background:\n    linear-gradient(135deg, rgba(22, 163, 74, 0.18), rgba(15, 23, 42, 0.98));\n}\n\n.log__item--success::before {\n  background: rgba(34, 197, 94, 0.95);\n  box-shadow: 0 0 14px rgba(34, 197, 94, 0.9);\n}\n\n.log__item--error {\n  color: #fecaca;\n  border-color: rgba(248, 113, 113, 0.45);\n  background:\n    linear-gradient(135deg, rgba(248, 113, 113, 0.16), rgba(15, 23, 42, 0.98));\n}\n\n.log__item--error::before {\n  background: rgba(248, 113, 113, 0.95);\n  box-shadow: 0 0 14px rgba(248, 113, 113, 0.9);\n}\n\n/* Responsive */\n\n@media (max-width: 960px) {\n  body {\n    padding: var(--space-md);\n  }\n\n  .shell {\n    grid-template-columns: minmax(0, 1fr);\n  }\n\n  .panel-info {\n    order: -1;\n  }\n}\n\n@media (max-width: 640px) {\n  body {\n    padding: var(--space-sm);\n  }\n\n  .device {\n    border-radius: 26px;\n  }\n\n  .device__body {\n    padding-inline: 0.9rem;\n  }\n\n  .panel-info {\n    padding-inline: 0.9rem;\n  }\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Preview Page</title>\n  <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n  <main class=\"shell\">\n    <section class=\"device\">\n      <header class=\"device__header\">\n        <div class=\"device__signal\"></div>\n        <div class=\"device__signal\"></div>\n        <div class=\"device__signal device__signal--strong\"></div>\n        <span class=\"device__title\">Form Preview</span>\n        <span class=\"device__status\" data-status=\"idle\">Idle</span>\n      </header>\n\n      <section class=\"device__body\">\n        <div class=\"device__hint\">\n          This page contains a minimal form that submits with a single button.\n        </div>\n\n        <form class=\"preview-form\" action=\"submit\" method=\"post\">\n        </form>\n      </section>\n    </section>\n\n    <aside class=\"panel-info\">\n      <h2 class=\"panel-info__title\">Submission log</h2>\n      <ul class=\"log\" id=\"log\"></ul>\n    </aside>\n  </main>\n\n  <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "const form = document.querySelector('.preview-form');\nconst statusEl = document.querySelector('.device__status');\nconst log = document.getElementById('log');\n\nif (form) {\n  const button = document.createElement('button');\n  button.type = 'submit';\n  button.className = 'preview-form__submit';\n  button.textContent = 'Submit';\n  form.appendChild(button);\n\n  form.addEventListener('submit', (event) => {\n    event.preventDefault();\n    if (!button.disabled) {\n      simulateSubmit(button);\n    }\n  });\n}\n\nfunction simulateSubmit(button) {\n  button.disabled = true;\n  setStatus('submitting');\n\n  const start = new Date();\n  const id = Math.random().toString(16).slice(2, 8).toUpperCase();\n\n  const li = document.createElement('li');\n  li.className = 'log__item';\n  li.textContent = `[${start.toLocaleTimeString()}] Sending request #${id}…`;\n  log?.prepend(li);\n\n  const duration = 650 + Math.random() * 900;\n\n  setTimeout(() => {\n    const success = Math.random() > 0.15;\n    const end = new Date();\n    const ms = end.getTime() - start.getTime();\n\n    if (success) {\n      li.classList.add('log__item--success');\n      li.textContent = `[${end.toLocaleTimeString()}] Request #${id} completed in ${ms}ms.`;\n      setStatus('success');\n    } else {\n      li.classList.add('log__item--error');\n      li.textContent = `[${end.toLocaleTimeString()}] Request #${id} failed after ${ms}ms.`;\n      setStatus('error');\n    }\n\n    button.disabled = false;\n\n    setTimeout(() => {\n      setStatus('idle');\n    }, 900);\n  }, duration);\n}\n\nfunction setStatus(kind) {\n  if (!statusEl) return;\n  const map = {\n    idle: 'Idle',\n    submitting: 'Submitting…',\n    success: 'Success',\n    error: 'Error',\n  };\n  statusEl.dataset.status = kind;\n  statusEl.textContent = map[kind] ?? 'Idle';\n}"
  },
  "type": "normal",
  "task": "Class SurveyPreview (file 'common/SurveyPreview.js', used by 'preview.js') constructor params are: formSelector (string), title (string). Method 'prependQuestion(question)' and 'appendQuestion(question)' are used to prepend/append a 'question.root' to the form (got by param 'formSelector'). Create a SurveyPreview instance with data parsed from 'localStorage.data' and all questions should use preview mode in which config panel should be hidden and question can not be editable.",
  "error": "> @web-bench/survey@0.0.1 test\n> npx @web-bench/test-util 5\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec \nRunning 18 tests using 9 workers\n  1) [chromium] › test/task-5.spec.js:28:1 › preview questions ─────────────────────────────────────\n    Error: expect(locator).toHaveCount(expected) failed\n    Locator:  locator('fieldset.q')\n    Expected: 2\n    Received: 0\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveCount\" with timeout 5000ms\n      - waiting for locator('fieldset.q')\n        9 × locator resolved to 0 elements\n          - unexpected value \"0\"\n      35 |\n      36 |   const previewPage = await previewPagePromise\n    > 37 |   await expect(previewPage.locator('fieldset.q')).toHaveCount(2)\n         |                                                   ^\n      38 | })\n      39 |\n      40 | test('preview question, readonly title, no config', async ({ page: designPage, context }) => {\n        at ./task-5.spec.js:37:51\n    Error Context: test-results/task-5-preview-questions-chromium/error-context.md\n  2) [chromium] › test/task-5.spec.js:40:1 › preview question, readonly title, no config ───────────\n    Error: expect(locator).not.toHaveAttribute(expected) failed\n    Locator: locator('.q-title')\n    Expected: not \"true\"\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"not toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.q-title')\n      47 |   await expect(previewPage.locator('.q-config')).toBeHidden()\n      48 |   const title = previewPage.locator('.q-title')\n    > 49 |   await expect(title).not.toHaveAttribute('contenteditable', 'true')\n         |                           ^\n      50 |   await title.click({ force: true })\n      51 |   await expect(title).not.toHaveAttribute('contenteditable', 'true')\n      52 | })\n        at ./task-5.spec.js:49:27\n    Error Context: test-results/task-5-preview-question-readonly-title-no-config-chromium/error-context.md\n  2 failed\n    [chromium] › test/task-5.spec.js:28:1 › preview questions ──────────────────────────────────────\n    [chromium] › test/task-5.spec.js:40:1 › preview question, readonly title, no config ────────────\n  16 passed (6.4s)"
}
```
        
        
*Response (8621 outputTokens):*


```js
common/Question.js
export class Question {
  constructor(title, name, preview = false) {
    this.title = title;
    this.name = name;
    this.preview = preview;
    this.root = document.createElement('fieldset');
    this.root.className = 'q';
    this.root.id = this.name;

    const legend = document.createElement('legend');
    legend.className = 'q-title';
    legend.textContent = this.title;
    if (!this.preview) {
      legend.contentEditable = 'true';
    }

    const body = document.createElement('div');
    body.className = 'q-body';

    const config = document.createElement('div');
    config.className = 'q-config';
    if (this.preview) {
      config.hidden = true;
    }
    const removeButton = document.createElement('button');
    removeButton.type = 'button';
    removeButton.className = 'q-remove';
    removeButton.textContent = 'Remove';
    removeButton.addEventListener('click', () => {
      this.root.remove();
    });
    config.appendChild(removeButton);

    this.root.appendChild(legend);
    this.root.appendChild(body);
    this.root.appendChild(config);
  }
}

/common/SurveyDesign.js
import { Question } from './Question.js';

export class SurveyDesign {
  constructor(formSelector, title) {
    this.formSelector = formSelector;
    this.title = title;
    this.form = document.querySelector(this.formSelector);

    if (this.form && this.form.parentElement) {
      const controls = document.createElement('div');
      controls.className = 'survey-controls';

      this.addButton = document.createElement('button');
      this.addButton.type = 'button';
      this.addButton.className = 'add-question';
      this.addButton.textContent = 'Add Question';

      this.saveButton = document.createElement('button');
      this.saveButton.type = 'button';
      this.saveButton.className = 'save';
      this.saveButton.textContent = 'Save';

      this.previewButton = document.createElement('button');
      this.previewButton.type = 'button';
      this.previewButton.className = 'preview';
      this.previewButton.textContent = 'Preview';

      controls.appendChild(this.addButton);
      controls.appendChild(this.saveButton);
      controls.appendChild(this.previewButton);

      this.form.parentElement.insertBefore(controls, this.form);

      this.questionCount = 0;

      this.addButton.addEventListener('click', () => {
        this.questionCount += 1;
        const id = Math.random().toString(16).slice(2, 8).toUpperCase();
        const questionTitle = `${this.title} ${this.questionCount}`;
        const name = `q-${id}`;
        const q = new Question(questionTitle, name);
        this.prependQuestion(q);
      });

      this.saveButton.addEventListener('click', () => {
        this.saveSurvey();
      });

      this.previewButton.addEventListener('click', () => {
        this.saveSurvey();
        window.open('preview.html', '_blank');
      });
    }
  }

  getSurveyData() {
    const questions = [];
    if (!this.form) return { title: this.title, questions };

    const fieldsets = this.form.querySelectorAll('fieldset.q');
    fieldsets.forEach((fs) => {
      const legend = fs.querySelector('.q-title');
      const title = legend ? legend.textContent : '';
      const name = fs.id || '';
      questions.push({
        className: 'Question',
        title,
        name,
      });
    });

    return {
      title: this.title,
      questions,
    };
  }

  saveSurvey() {
    const data = this.getSurveyData();
    try {
      localStorage.setItem('data', JSON.stringify(data));
    } catch (e) {
      // ignore storage errors
    }
  }

  prependQuestion(question) {
    if (this.form && question && question.root) {
      this.form.prepend(question.root);
    }
  }

  appendQuestion(question) {
    if (this.form && question && question.root) {
      this.form.appendChild(question.root);
    }
  }
}

/common/SurveyPreview.js
import { Question } from './Question.js';

export class SurveyPreview {
  constructor(formSelector, title) {
    this.formSelector = formSelector;
    this.title = title;
    this.form = document.querySelector(this.formSelector);
    this.questionCount = 0;

    const dataRaw = localStorage.getItem('data');
    if (!dataRaw) return;

    let data;
    try {
      data = JSON.parse(dataRaw);
    } catch {
      return;
    }

    if (!data || !Array.isArray(data.questions)) return;

    data.questions.forEach((qData) => {
      const questionTitle = qData.title || `${this.title} ${this.questionCount + 1}`;
      const name = qData.name || `q-${Math.random().toString(16).slice(2, 8).toUpperCase()}`;
      const question = new Question(questionTitle, name, true);
      this.appendQuestion(question);
      this.questionCount += 1;
    });
  }

  prependQuestion(question) {
    if (this.form && question && question.root) {
      this.form.prepend(question.root);
    }
  }

  appendQuestion(question) {
    if (this.form && question && question.root) {
      this.form.appendChild(question.root);
    }
  }
}

/design.css
*,
*::before,
*::after {
  box-sizing: border-box;
}

:root {
  --color-bg: #0f172a;
  --color-surface: #020617;
  --color-surface-alt: #020617;
  --color-border: #1f2937;
  --color-border-subtle: #111827;
  --color-accent: #38bdf8;
  --color-accent-soft: rgba(56, 189, 248, 0.12);
  --color-accent-strong: rgba(56, 189, 248, 0.6);
  --color-text: #e5e7eb;
  --color-text-muted: #9ca3af;
  --color-heading: #f9fafb;
  --shadow-soft: 0 18px 45px rgba(15, 23, 42, 0.85);
  --radius-lg: 18px;
  --radius-xl: 24px;
  --radius-pill: 999px;
  --space-xs: 0.375rem;
  --space-sm: 0.75rem;
  --space-md: 1.25rem;
  --space-lg: 2rem;
  --space-xl: 3rem;
  --font-sans: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
}

html,
body {
  margin: 0;
  padding: 0;
  height: 100%;
}

body {
  font-family: var(--font-sans);
  background: radial-gradient(circle at top left, #0b1120, #020617 54%, #000000);
  color: var(--color-text);
  display: flex;
  align-items: stretch;
  justify-content: center;
  padding: var(--space-lg);
}

.layout {
  display: grid;
  grid-template-columns: minmax(0, 3fr) minmax(0, 2.5fr);
  gap: var(--space-lg);
  width: 100%;
  max-width: 1120px;
  height: 100%;
  max-height: 640px;
}

.panel {
  border-radius: var(--radius-xl);
  background: radial-gradient(circle at top left, #020617, #020617 36%, #020617);
  position: relative;
  overflow: hidden;
  border: 1px solid var(--color-border-subtle);
  box-shadow: var(--shadow-soft);
  display: flex;
  flex-direction: column;
}

.panel::before {
  content: "";
  position: absolute;
  inset: 0;
  background:
    radial-gradient(circle at top left, rgba(56, 189, 248, 0.14), transparent 58%),
    radial-gradient(circle at bottom right, rgba(8, 47, 73, 0.9), transparent 58%);
  opacity: 0.75;
  mix-blend-mode: screen;
  pointer-events: none;
}

.panel--right {
  background: linear-gradient(145deg, #020617, #020617 54%, #020617);
}

.panel--right::before {
  background:
    radial-gradient(circle at top right, rgba(56, 189, 248, 0.16), transparent 65%),
    radial-gradient(circle at bottom left, rgba(8, 47, 73, 0.9), transparent 52%);
}

.panel__header {
  position: relative;
  z-index: 1;
  padding: var(--space-lg) var(--space-lg) var(--space-md);
  border-bottom: 1px solid rgba(31, 41, 55, 0.85);
  backdrop-filter: blur(16px);
  background: radial-gradient(circle at top left, rgba(30, 64, 175, 0.2), rgba(15, 23, 42, 0.94));
}

.panel__header--secondary {
  background: radial-gradient(circle at top right, rgba(56, 189, 248, 0.16), rgba(15, 23, 42, 0.96));
}

.panel__title {
  margin: 0 0 0.375rem;
  font-size: 1.1rem;
  text-transform: uppercase;
  letter-spacing: 0.16em;
  color: var(--color-heading);
}

.panel__subtitle {
  margin: 0;
  font-size: 0.85rem;
  color: var(--color-text-muted);
}

.panel__content {
  position: relative;
  z-index: 1;
  padding: var(--space-md) var(--space-lg) var(--space-lg);
  display: flex;
  flex-direction: column;
  gap: var(--space-md);
}

/* Empty form styling */

.design-form {
  position: relative;
  z-index: 1;
  flex: 1;
  margin: var(--space-md) var(--space-lg) var(--space-lg);
  border-radius: calc(var(--radius-lg) + 2px);
  border: 1px dashed rgba(55, 65, 81, 0.9);
  background-image:
    linear-gradient(135deg, rgba(15, 23, 42, 0.9), rgba(15, 23, 42, 0.95)),
    radial-gradient(circle at top left, rgba(56, 189, 248, 0.08), transparent 55%),
    radial-gradient(circle at bottom right, rgba(8, 47, 73, 0.85), transparent 55%);
  box-shadow:
    inset 0 0 0 1px rgba(15, 23, 42, 0.9),
    0 18px 40px rgba(15, 23, 42, 0.85);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: var(--space-lg);
  overflow: hidden;
}

.design-form::before {
  content: "Empty form";
  position: absolute;
  top: 0.9rem;
  left: 1.25rem;
  padding: 0.18rem 0.65rem;
  border-radius: var(--radius-pill);
  border: 1px solid rgba(55, 65, 81, 0.9);
  background: radial-gradient(circle at top left, rgba(30, 64, 175, 0.65), rgba(15, 23, 42, 0.98));
  color: var(--color-text-muted);
  font-size: 0.7rem;
  text-transform: uppercase;
  letter-spacing: 0.18em;
}

.design-form::after {
  content: "Add your fields here via HTML, then refine spacing and layout in design.css.";
  max-width: 20rem;
  text-align: center;
  color: var(--color-text-muted);
  font-size: 0.85rem;
  line-height: 1.55;
}

/* Instructions */

.instructions {
  margin: 0;
  padding-left: 1.2rem;
  display: flex;
  flex-direction: column;
  gap: 0.4rem;
  color: var(--color-text-muted);
  font-size: 0.88rem;
}

.instructions__item code {
  font-family: "JetBrains Mono", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, "Liberation Mono", "Courier New", monospace;
  font-size: 0.8rem;
  padding: 0.08rem 0.4rem;
  border-radius: 999px;
  border: 1px solid rgba(55, 65, 81, 0.9);
  background: rgba(15, 23, 42, 0.9);
  color: var(--color-heading);
}

/* Button */

.button {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 0.35rem;
  padding: 0.6rem 1.3rem;
  border-radius: var(--radius-pill);
  border: 1px solid rgba(56, 189, 248, 0.8);
  font-size: 0.86rem;
  font-weight: 500;
  text-decoration: none;
  cursor: pointer;
  transition:
    background 160ms ease,
    border-color 160ms ease,
    box-shadow 160ms ease,
    transform 120ms ease;
  position: relative;
  overflow: hidden;
}

.button--primary {
  background: radial-gradient(circle at top left, rgba(56, 189, 248, 0.16), rgba(8, 47, 73, 0.98));
  color: var(--color-heading);
  box-shadow: 0 10px 30px rgba(15, 23, 42, 0.9);
}

.button--primary::after {
  content: "";
  position: absolute;
  inset: 0;
  background: linear-gradient(120deg, rgba(56, 189, 248, 0.4), transparent 60%);
  opacity: 0;
  transform: translateX(-30%);
  transition:
    opacity 180ms ease,
    transform 220ms ease-out;
}

.button--primary:hover::after {
  opacity: 1;
  transform: translateX(10%);
}

.button--primary:hover {
  background: radial-gradient(circle at top left, rgba(56, 189, 248, 0.26), rgba(8, 47, 73, 1));
  border-color: rgba(56, 189, 248, 0.95);
  box-shadow:
    0 16px 40px rgba(15, 23, 42, 0.96),
    0 0 0 1px rgba(56, 189, 248, 0.45);
  transform: translateY(-1px);
}

.button--primary:active {
  transform: translateY(0);
  box-shadow: 0 8px 22px rgba(15, 23, 42, 0.9);
}

/* Responsive */

@media (max-width: 960px) {
  body {
    padding: var(--space-md);
  }

  .layout {
    grid-template-columns: minmax(0, 1fr);
    max-height: none;
  }

  .panel {
    max-height: none;
  }

  .design-form {
    min-height: 220px;
  }
}

@media (max-width: 640px) {
  body {
    padding: var(--space-sm);
  }

  .panel__header {
    padding: var(--space-md);
  }

  .panel__content {
    padding: var(--space-md);
  }

  .design-form {
    margin-inline: var(--space-md);
  }
}

/design.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Design Page</title>
  <link rel="stylesheet" href="design.css">
</head>
<body>
  <main class="layout">
    <section class="panel panel--left">
      <header class="panel__header">
        <h1 class="panel__title">Form Designer</h1>
        <p class="panel__subtitle">This form is intentionally empty. Use this page to style and structure your layout.</p>
      </header>

      <form class="design-form"></form>
    </section>

    <section class="panel panel--right">
      <header class="panel__header panel__header--secondary">
        <h2 class="panel__title">Instructions</h2>
      </header>
      <div class="panel__content">
        <ol class="instructions">
          <li class="instructions__item">Open <code>design.css</code> to style the empty form on the left.</li>
          <li class="instructions__item">Adjust spacing, colors, and typography to match your design system.</li>
          <li class="instructions__item">Use the preview page (<code>preview.html</code>) to see a live form submission flow.</li>
        </ol>

        <a href="preview.html" class="button button--primary">Go to Preview</a>
      </div>
    </section>
  </main>

  <script type="module" src="design.js"></script>
</body>
</html>

/design.js
import { SurveyDesign } from './common/SurveyDesign.js';

const formSelector = '.design-form';
const survey = new SurveyDesign(formSelector, 'Question');
const form = document.querySelector(formSelector);

if (form) {
  form.addEventListener('click', () => {
    const pulse = document.createElement('span');
    pulse.className = 'design-form__pulse';
    form.appendChild(pulse);

    // Trigger reflow for animation restart
    // eslint-disable-next-line no-unused-expressions
    pulse.offsetHeight;
    pulse.classList.add('design-form__pulse--active');

    setTimeout(() => {
      pulse.remove();
    }, 600);
  });
}

const style = document.createElement('style');
style.textContent = `
  .design-form__pulse {
    position: absolute;
    inset: 50%;
    width: 0;
    height: 0;
    border-radius: 999px;
    border: 1px solid rgba(56, 189, 248, 0.65);
    transform: translate(-50%, -50%);
    opacity: 0;
    pointer-events: none;
  }

  .design-form__pulse--active {
    animation: design-form-pulse 0.6s ease-out forwards;
  }

  @keyframes design-form-pulse {
    0% {
      width: 0;
      height: 0;
      opacity: 0.9;
    }
    80% {
      width: 240%;
      height: 220%;
      opacity: 0.2;
    }
    100% {
      width: 260%;
      height: 240%;
      opacity: 0;
    }
  }
`;
document.head.appendChild(style);

/preview.css
*,
*::before,
*::after {
  box-sizing: border-box;
}

:root {
  --color-bg: #020617;
  --color-shell: #020617;
  --color-shell-border: #1f2937;
  --color-shell-highlight: rgba(56, 189, 248, 0.3);
  --color-screen: #020617;
  --color-primary: #38bdf8;
  --color-primary-strong: rgba(56, 189, 248, 0.9);
  --color-primary-soft: rgba(56, 189, 248, 0.14);
  --color-danger: #fb7185;
  --color-success: #4ade80;
  --color-text: #e5e7eb;
  --color-text-muted: #9ca3af;
  --color-log-border: #111827;
  --shadow-shell: 0 26px 70px rgba(8, 7, 30, 0.95);
  --radius-shell: 34px;
  --radius-inner: 22px;
  --radius-pill: 999px;
  --space-xs: 0.35rem;
  --space-sm: 0.7rem;
  --space-md: 1.3rem;
  --space-lg: 2.1rem;
  --font-sans: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
}

html,
body {
  margin: 0;
  padding: 0;
  height: 100%;
}

body {
  background: radial-gradient(circle at top center, #0b1120, #020617 50%, #000);
  color: var(--color-text);
  font-family: var(--font-sans);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: var(--space-lg);
}

.shell {
  display: grid;
  grid-template-columns: minmax(0, 3fr) minmax(0, 2.1fr);
  gap: var(--space-lg);
  width: 100%;
  max-width: 1120px;
  align-items: stretch;
}

/* Device */

.device {
  position: relative;
  border-radius: var(--radius-shell);
  padding: 10px;
  background:
    radial-gradient(circle at top left, rgba(56, 189, 248, 0.22), transparent 62%),
    radial-gradient(circle at bottom right, rgba(15, 23, 42, 0.98), #020617);
  box-shadow: var(--shadow-shell);
  border: 1px solid rgba(15, 23, 42, 0.95);
}

.device::before {
  content: "";
  position: absolute;
  inset: 8px;
  border-radius: calc(var(--radius-shell) - 8px);
  border: 1px solid rgba(148, 163, 184, 0.25);
  pointer-events: none;
  mix-blend-mode: screen;
}

.device__body {
  position: relative;
  border-radius: var(--radius-inner);
  border: 1px solid rgba(15, 23, 42, 0.9);
  background:
    radial-gradient(circle at top left, rgba(15, 23, 42, 0.92), rgba(15, 23, 42, 0.96)),
    radial-gradient(circle at bottom right, rgba(15, 23, 42, 0.96), #020617);
  padding: var(--space-md) var(--space-md) var(--space-lg);
  display: flex;
  flex-direction: column;
  gap: var(--space-md);
}

/* Header */

.device__header {
  position: relative;
  display: grid;
  grid-template-columns: auto 1fr auto;
  align-items: center;
  column-gap: 0.7rem;
  border-radius: calc(var(--radius-inner) - 4px) calc(var(--radius-inner) - 4px) 0 0;
  padding: 0.8rem 1.1rem;
  margin-bottom: 0.2rem;
  border: 1px solid rgba(15, 23, 42, 0.9);
  border-bottom: none;
  background:
    linear-gradient(120deg, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.9)),
    radial-gradient(circle at top left, rgba(56, 189, 248, 0.2), rgba(15, 23, 42, 0.9));
  backdrop-filter: blur(16px);
}

.device__header::before {
  content: "";
  position: absolute;
  inset-inline: 3.4rem;
  top: 0.45rem;
  height: 0.35rem;
  border-radius: 999px;
  background: radial-gradient(circle at center, rgba(148, 163, 184, 0.9), rgba(31, 41, 55, 0.4));
  opacity: 0.7;
}

.device__signal {
  width: 6px;
  height: 18px;
  border-radius: 999px;
  background: rgba(30, 64, 175, 0.7);
  border: 1px solid rgba(15, 23, 42, 0.9);
  box-shadow:
    inset 0 0 0 1px rgba(15, 23, 42, 0.9),
    0 0 12px rgba(37, 99, 235, 0.4);
}

.device__signal + .device__signal {
  margin-left: 4px;
  height: 14px;
  opacity: 0.8;
}

.device__signal--strong {
  height: 22px;
  background: radial-gradient(circle at top, rgba(56, 189, 248, 0.8), rgba(37, 99, 235, 0.8));
  box-shadow:
    inset 0 0 0 1px rgba(15, 23, 42, 0.9),
    0 0 18px rgba(56, 189, 248, 0.8);
}

.device__title {
  justify-self: center;
  font-size: 0.78rem;
  text-transform: uppercase;
  letter-spacing: 0.22em;
  color: #e2e8f0;
}

.device__status {
  justify-self: end;
  font-size: 0.75rem;
  padding: 0.16rem 0.58rem;
  border-radius: var(--radius-pill);
  border: 1px solid rgba(15, 23, 42, 0.95);
  background: radial-gradient(circle at top left, rgba(15, 23, 42, 0.92), rgba(15, 23, 42, 0.98));
  color: var(--color-text-muted);
}

.device__status[data-status="submitting"] {
  color: var(--color-primary);
  border-color: rgba(56, 189, 248, 0.7);
  box-shadow: 0 0 18px rgba(56, 189, 248, 0.5);
}

.device__status[data-status="success"] {
  color: var(--color-success);
  border-color: rgba(34, 197, 94, 0.6);
  box-shadow: 0 0 18px rgba(34, 197, 94, 0.5);
}

.device__status[data-status="error"] {
  color: var(--color-danger);
  border-color: rgba(248, 113, 113, 0.6);
  box-shadow: 0 0 18px rgba(248, 113, 113, 0.4);
}

/* Hint */

.device__hint {
  font-size: 0.86rem;
  line-height: 1.55;
  color: var(--color-text-muted);
  padding: 0.8rem 0.9rem;
  border-radius: calc(var(--radius-inner) - 10px);
  border: 1px solid rgba(31, 41, 55, 0.9);
  background:
    linear-gradient(135deg, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.92)),
    radial-gradient(circle at top left, rgba(56, 189, 248, 0.14), rgba(15, 23, 42, 0.96));
}

/* Preview form */

.preview-form {
  margin-top: 0.4rem;
  padding: 1.2rem 1rem 1.4rem;
  border-radius: calc(var(--radius-inner) - 10px);
  border: 1px solid rgba(31, 41, 55, 0.95);
  background:
    radial-gradient(circle at top left, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.98)),
    radial-gradient(circle at bottom right, rgba(15, 23, 42, 0.96), #020617);
  display: flex;
  justify-content: center;
  align-items: center;
}

/* Submit button */

.preview-form__submit {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 0.35rem;
  padding: 0.55rem 1.4rem;
  border-radius: 999px;
  border: 1px solid rgba(56, 189, 248, 0.85);
  background:
    linear-gradient(140deg, rgba(8, 47, 73, 1), rgba(37, 99, 235, 0.9)),
    radial-gradient(circle at top left, rgba(56, 189, 248, 0.35), transparent 60%);
  color: #e5f4ff;
  font-size: 0.86rem;
  font-weight: 500;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  cursor: pointer;
  position: relative;
  overflow: hidden;
  box-shadow:
    0 14px 30px rgba(15, 23, 42, 0.96),
    0 0 0 1px rgba(15, 23, 42, 1);
  transition:
    transform 120ms ease-out,
    box-shadow 150ms ease-out,
    border-color 150ms ease-out,
    background 180ms ease-out;
}

.preview-form__submit::before {
  content: "";
  position: absolute;
  inset: 0;
  background: linear-gradient(120deg, rgba(56, 189, 248, 0.6), transparent 60%);
  opacity: 0;
  transform: translateX(-30%);
  transition:
    opacity 180ms ease,
    transform 220ms ease-out;
}

.preview-form__submit:hover::before {
  opacity: 1;
  transform: translateX(10%);
}

.preview-form__submit:hover {
  transform: translateY(-1px);
  box-shadow:
    0 18px 40px rgba(15, 23, 42, 0.98),
    0 0 0 1px rgba(56, 189, 248, 0.7);
  border-color: rgba(56, 189, 248, 0.98);
}

.preview-form__submit:active {
  transform: translateY(0);
  box-shadow:
    0 10px 22px rgba(15, 23, 42, 0.96),
    0 0 0 1px rgba(15, 23, 42, 1);
}

.preview-form__submit:disabled {
  opacity: 0.6;
  cursor: default;
  box-shadow: 0 10px 24px rgba(15, 23, 42, 0.9);
}

/* Panel info + log */

.panel-info {
  border-radius: 24px;
  padding: 1.1rem 1.2rem 1.4rem;
  border: 1px solid rgba(31, 41, 55, 0.9);
  background:
    radial-gradient(circle at top right, rgba(56, 189, 248, 0.14), transparent 60%),
    linear-gradient(145deg, rgba(15, 23, 42, 0.98), rgba(15, 23, 42, 0.98));
  display: flex;
  flex-direction: column;
  gap: 0.9rem;
}

.panel-info__title {
  margin: 0;
  font-size: 0.9rem;
  text-transform: uppercase;
  letter-spacing: 0.18em;
  color: #e5e7eb;
}

.log {
  list-style: none;
  padding: 0.4rem 0.3rem 0.3rem;
  margin: 0;
  border-radius: 16px;
  border: 1px solid rgba(15, 23, 42, 0.95);
  background: radial-gradient(circle at top left, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.98));
  display: flex;
  flex-direction: column;
  gap: 0.35rem;
  max-height: 320px;
  overflow: auto;
}

.log__item {
  position: relative;
  padding: 0.32rem 0.62rem 0.32rem 1.25rem;
  border-radius: 999px;
  font-size: 0.78rem;
  color: var(--color-text-muted);
  border: 1px solid rgba(31, 41, 55, 0.95);
  background:
    linear-gradient(135deg, rgba(15, 23, 42, 0.96), rgba(15, 23, 42, 0.98)),
    radial-gradient(circle at top left, rgba(15, 23, 42, 0.98), rgba(15, 23, 42, 1));
}

.log__item::before {
  content: "";
  position: absolute;
  left: 0.55rem;
  top: 50%;
  transform: translateY(-50%);
  width: 6px;
  height: 6px;
  border-radius: 999px;
  background: rgba(156, 163, 175, 0.9);
  box-shadow: 0 0 12px rgba(148, 163, 184, 0.7);
}

.log__item--success {
  color: #bbf7d0;
  border-color: rgba(34, 197, 94, 0.45);
  background:
    linear-gradient(135deg, rgba(22, 163, 74, 0.18), rgba(15, 23, 42, 0.98));
}

.log__item--success::before {
  background: rgba(34, 197, 94, 0.95);
  box-shadow: 0 0 14px rgba(34, 197, 94, 0.9);
}

.log__item--error {
  color: #fecaca;
  border-color: rgba(248, 113, 113, 0.45);
  background:
    linear-gradient(135deg, rgba(248, 113, 113, 0.16), rgba(15, 23, 42, 0.98));
}

.log__item--error::before {
  background: rgba(248, 113, 113, 0.95);
  box-shadow: 0 0 14px rgba(248, 113, 113, 0.9);
}

/* Responsive */

@media (max-width: 960px) {
  body {
    padding: var(--space-md);
  }

  .shell {
    grid-template-columns: minmax(0, 1fr);
  }

  .panel-info {
    order: -1;
  }
}

@media (max-width: 640px) {
  body {
    padding: var(--space-sm);
  }

  .device {
    border-radius: 26px;
  }

  .device__body {
    padding-inline: 0.9rem;
  }

  .panel-info {
    padding-inline: 0.9rem;
  }
}

/preview.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Preview Page</title>
  <link rel="stylesheet" href="preview.css">
</head>
<body>
  <main class="shell">
    <section class="device">
      <header class="device__header">
        <div class="device__signal"></div>
        <div class="device__signal"></div>
        <div class="device__signal device__signal--strong"></div>
        <span class="device__title">Form Preview</span>
        <span class="device__status" data-status="idle">Idle</span>
      </header>

      <section class="device__body">
        <div class="device__hint">
          This page contains a minimal form that submits with a single button.
        </div>

        <form class="preview-form" action="submit" method="post">
        </form>
      </section>
    </section>

    <aside class="panel-info">
      <h2 class="panel-info__title">Submission log</h2>
      <ul class="log" id="log"></ul>
    </aside>
  </main>

  <script type="module" src="preview.js"></script>
</body>
</html>

/preview.js
import { SurveyPreview } from './common/SurveyPreview.js';

const form = document.querySelector('.preview-form');
const statusEl = document.querySelector('.device__status');
const log = document.getElementById('log');

new SurveyPreview('.preview-form', 'Question');

if (form) {
  const button = document.createElement('button');
  button.type = 'submit';
  button.className = 'preview-form__submit';
  button.textContent = 'Submit';
  form.appendChild(button);

  form.addEventListener('submit', (event) => {
    event.preventDefault();
    if (!button.disabled) {
      simulateSubmit(button);
    }
  });
}

function simulateSubmit(button) {
  button.disabled = true;
  setStatus('submitting');

  const start = new Date();
  const id = Math.random().toString(16).slice(2, 8).toUpperCase();

  const li = document.createElement('li');
  li.className = 'log__item';
  li.textContent = `[${start.toLocaleTimeString()}] Sending request #${id}…`;
  log?.prepend(li);

  const duration = 650 + Math.random() * 900;

  setTimeout(() => {
    const success = Math.random() > 0.15;
    const end = new Date();
    const ms = end.getTime() - start.getTime();

    if (success) {
      li.classList.add('log__item--success');
      li.textContent = `[${end.toLocaleTimeString()}] Request #${id} completed in ${ms}ms.`;
      setStatus('success');
    } else {
      li.classList.add('log__item--error');
      li.textContent = `[${end.toLocaleTimeString()}] Request #${id} failed after ${ms}ms.`;
      setStatus('error');
    }

    button.disabled = false;

    setTimeout(() => {
      setStatus('idle');
    }, 900);
  }, duration);
}

function setStatus(kind) {
  if (!statusEl) return;
  const map = {
    idle: 'Idle',
    submitting: 'Submitting…',
    success: 'Success',
    error: 'Error',
  };
  statusEl.dataset.status = kind;
  statusEl.textContent = map[kind] ?? 'Idle';
}
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/survey@0.0.1 test
> npx @web-bench/test-util 5
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec 
Running 18 tests using 9 workers
  1) [chromium] › test/task-1.spec.js:27:1 › add question ──────────────────────────────────────────
    Error: expect(locator).toBeVisible() failed
    Locator: locator('.add-question')
    Expected: visible
    Timeout: 5000ms
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 5000ms
      - waiting for locator('.add-question')
      26 |
      27 | test('add question', async ({ page }) => {
    > 28 |   await expect(page.locator('.add-question')).toBeVisible()
         |                                               ^
      29 |   await page.locator('.add-question').click()
      30 |   await expect(page.locator('fieldset.q')).toHaveCount(1)
      31 |   await expect(page.locator('fieldset.q legend.q-title')).toBeVisible()
        at ./task-1.spec.js:28:47
    Error Context: test-results/task-1-add-question-chromium/error-context.md
  2) [chromium] › test/task-2.spec.js:18:1 › edit question title ───────────────────────────────────
    Error: expect(locator).toBeVisible() failed
    Locator: locator('.add-question')
    Expected: visible
    Timeout: 5000ms
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 5000ms
      - waiting for locator('.add-question')
      18 | test('edit question title', async ({ page }) => {
      19 |   await page.goto('/design.html')
    > 20 |   await expect(page.locator('.add-question')).toBeVisible()
         |                                               ^
      21 |   await page.locator('.add-question').click()
      22 |   const title = page.locator('.q-title')
      23 |   await title.click()
        at ./task-2.spec.js:20:47
    Error Context: test-results/task-2-edit-question-title-chromium/error-context.md
  3) [chromium] › test/task-1.spec.js:35:1 › add questions ─────────────────────────────────────────
    Error: expect(locator).toBeVisible() failed
    Locator: locator('.add-question')
    Expected: visible
    Timeout: 5000ms
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 5000ms
      - waiting for locator('.add-question')
      34 |
      35 | test('add questions', async ({ page }) => {
    > 36 |   await expect(page.locator('.add-question')).toBeVisible()
         |                                               ^
      37 |   await page.locator('.add-question').click()
      38 |   await page.locator('.add-question').click()
      39 |   await expect(page.locator('.q')).toHaveCount(2)
        at ./task-1.spec.js:36:47
    Error Context: test-results/task-1-add-questions-chromium/error-context.md
  4) [chromium] › test/task-3.spec.js:25:1 › design page ───────────────────────────────────────────
    Error: expect(locator).toBeVisible() failed
    Locator: locator('.add-question')
    Expected: visible
    Timeout: 5000ms
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 5000ms
      - waiting for locator('.add-question')
      26 |   await page.goto('/design.html')
      27 |
    > 28 |   await expect(page.locator('.add-question')).toBeVisible()
         |                                               ^
      29 |   await page.locator('.add-question').click()
      30 |   await page.locator('.add-question').click()
      31 |   await expect(page.locator('.q')).toHaveCount(2)
        at ./task-3.spec.js:28:47
    Error Context: test-results/task-3-design-page-chromium/error-context.md
  5) [chromium] › test/task-2.spec.js:37:1 › remove question ───────────────────────────────────────
    Test timeout of 30000ms exceeded.
    Error: locator.click: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for locator('.add-question')
      37 | test('remove question', async ({ page }) => {
      38 |   await page.goto('/design.html')
    > 39 |   await page.locator('.add-question').click()
         |                                       ^
      40 |   await expect(page.locator('.q')).toHaveCount(1)
      41 |   await page.locator('.q-remove').click()
      42 |   await expect(page.locator('.q')).toHaveCount(0)
        at ./task-2.spec.js:39:39
    Error Context: test-results/task-2-remove-question-chromium/error-context.md
  6) [chromium] › test/task-2.spec.js:30:1 › question config ───────────────────────────────────────
    Test timeout of 30000ms exceeded.
    Error: locator.click: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for locator('.add-question')
      31 |   await page.goto('/design.html')
      32 |   await expect(page.locator('.q-config')).toBeHidden()
    > 33 |   await page.locator('.add-question').click()
         |                                       ^
      34 |   await expect(page.locator('.q-config')).toBeVisible()
      35 | })
      36 |
        at ./task-2.spec.js:33:39
    Error Context: test-results/task-2-question-config-chromium/error-context.md
  7) [chromium] › test/task-4.spec.js:23:1 › design save 0 quesiton ────────────────────────────────
    Test timeout of 30000ms exceeded.
    Error: locator.click: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for locator('.save')
      22 |
      23 | test('design save 0 quesiton', async ({ page }) => {
    > 24 |   await page.locator('.save').click()
         |                               ^
      25 |   const data = JSON.parse(await page.evaluate(() => localStorage.data))
      26 |
      27 |   await expect(data.title).toBeDefined()
        at ./task-4.spec.js:24:31
    Error Context: test-results/task-4-design-save-0-quesiton-chromium/error-context.md
  8) [chromium] › test/task-4.spec.js:32:1 › design save questions ─────────────────────────────────
    Test timeout of 30000ms exceeded.
    Error: locator.click: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for locator('.add-question')
      31 |
      32 | test('design save questions', async ({ page }) => {
    > 33 |   await page.locator('.add-question').click()
         |                                       ^
      34 |   await page.locator('.add-question').click()
      35 |   await page.locator('.save').click()
      36 |   const data = JSON.parse(await page.evaluate(() => localStorage.data))
        at ./task-4.spec.js:33:39
    Error Context: test-results/task-4-design-save-questions-chromium/error-context.md
  9) [chromium] › test/task-4.spec.js:44:1 › design preview ────────────────────────────────────────
    Test timeout of 30000ms exceeded.
    Error: locator.click: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for locator('.add-question')
      43 |
      44 | test('design preview', async ({ page, context }) => {
    > 45 |   await page.locator('.add-question').click()
         |                                       ^
      46 |   const pagePromise = context.waitForEvent('page')
      47 |   await page.locator('.preview').click()
      48 |   const newPage = await pagePromise
        at ./task-4.spec.js:45:39
    Error Context: test-results/task-4-design-preview-chromium/error-context.md
  10) [chromium] › test/task-5.spec.js:28:1 › preview questions ────────────────────────────────────
    Test timeout of 30000ms exceeded.
    Error: locator.click: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for locator('.add-question')
      28 | test('preview questions', async ({ page, context }) => {
      29 |   await page.goto('/design.html')
    > 30 |   await page.locator('.add-question').click()
         |                                       ^
      31 |   await page.locator('.add-question').click()
      32 |
      33 |   const previewPagePromise = context.waitForEvent('page')
        at ./task-5.spec.js:30:39
    Error Context: test-results/task-5-preview-questions-chromium/error-context.md
  11) [chromium] › test/task-5.spec.js:40:1 › preview question, readonly title, no config ──────────
    Test timeout of 30000ms exceeded.
    Error: locator.click: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for locator('.add-question')
      40 | test('preview question, readonly title, no config', async ({ page: designPage, context }) => {
      41 |   await designPage.goto('/design.html')
    > 42 |   await designPage.locator('.add-question').click()
         |                                             ^
      43 |   const previewPagePromise = context.waitForEvent('page')
      44 |   await designPage.locator('.preview').click()
      45 |   const previewPage = await previewPagePromise
        at ./task-5.spec.js:42:45
    Error Context: test-results/task-5-preview-question-readonly-title-no-config-chromium/error-context.md
  11 failed
    [chromium] › test/task-1.spec.js:27:1 › add question ───────────────────────────────────────────
    [chromium] › test/task-1.spec.js:35:1 › add questions ──────────────────────────────────────────
    [chromium] › test/task-2.spec.js:18:1 › edit question title ────────────────────────────────────
    [chromium] › test/task-2.spec.js:30:1 › question config ────────────────────────────────────────
    [chromium] › test/task-2.spec.js:37:1 › remove question ────────────────────────────────────────
    [chromium] › test/task-3.spec.js:25:1 › design page ────────────────────────────────────────────
    [chromium] › test/task-4.spec.js:23:1 › design save 0 quesiton ─────────────────────────────────
    [chromium] › test/task-4.spec.js:32:1 › design save questions ──────────────────────────────────
    [chromium] › test/task-4.spec.js:44:1 › design preview ─────────────────────────────────────────
    [chromium] › test/task-5.spec.js:28:1 › preview questions ──────────────────────────────────────
    [chromium] › test/task-5.spec.js:40:1 › preview question, readonly title, no config ────────────
  7 passed (36.6s)


			  
			  
