# init 1st Attempt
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
      "content": "Generate 2 pages with HTML/CSS/JS (ES module) files. 'design.js' and 'design.css' are used by 'design.html' containing an empty form. 'preview.js' and 'preview.css' are used by 'preview.html' containing a form (action 'submit') with a submit button. Do not add more elements to the forms.\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: design.css,design.html,design.js,preview.css,preview.html,preview.js \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
design.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Design Page</title>
    <link rel="stylesheet" href="design.css">
    <script type="module" src="design.js"></script>
</head>
<body>
    <main class="container">
        <h1>Design Form</h1>
        <form></form>
    </main>
</body>
</html>
```
```css
design.css
*,
*::before,
*::after {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

:root {
    --bg: #0f172a;
    --bg-soft: #111827;
    --accent: #38bdf8;
    --accent-soft: rgba(56, 189, 248, 0.15);
    --accent-strong: #0ea5e9;
    --border-subtle: #1f2937;
    --text-main: #e5e7eb;
    --text-muted: #9ca3af;
    --shadow-soft: 0 18px 45px rgba(15, 23, 42, 0.85);
    --radius-xl: 18px;
    --radius-lg: 12px;
    --duration-fast: 160ms;
    --duration-med: 220ms;
    --font-sans: system-ui, -apple-system, BlinkMacSystemFont, "SF Pro Text",
        "Segoe UI", sans-serif;
}

html,
body {
    height: 100%;
}

body {
    background: radial-gradient(circle at top, #1e293b 0, #020617 55%, #000 100%);
    color: var(--text-main);
    font-family: var(--font-sans);
    -webkit-font-smoothing: antialiased;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 24px;
}

.container {
    width: 100%;
    max-width: 480px;
    background: radial-gradient(circle at top left, #1f2937 0, #020617 55%);
    border-radius: var(--radius-xl);
    border: 1px solid rgba(148, 163, 184, 0.16);
    box-shadow: var(--shadow-soft);
    padding: 24px 22px 22px;
    position: relative;
    overflow: hidden;
}

/* Glow accents */
.container::before,
.container::after {
    content: "";
    position: absolute;
    border-radius: 999px;
    filter: blur(38px);
    opacity: 0.45;
    pointer-events: none;
}

.container::before {
    width: 220px;
    height: 220px;
    background: radial-gradient(circle, rgba(56, 189, 248, 0.7), transparent 70%);
    top: -80px;
    right: -60px;
}

.container::after {
    width: 180px;
    height: 180px;
    background: radial-gradient(circle, rgba(96, 165, 250, 0.65), transparent 70%);
    bottom: -70px;
    left: -40px;
}

.container > * {
    position: relative;
    z-index: 1;
}

h1 {
    font-size: 1.25rem;
    letter-spacing: 0.03em;
    text-transform: uppercase;
    margin-bottom: 14px;
    display: flex;
    align-items: center;
    gap: 10px;
    color: #f9fafb;
}

h1::before {
    content: "";
    width: 22px;
    height: 22px;
    border-radius: 999px;
    background: radial-gradient(circle at 30% 20%, #e0f2fe, #38bdf8 55%, #0369a1);
    box-shadow: 0 0 0 1px rgba(56, 189, 248, 0.36), 0 0 28px rgba(56, 189, 248, 0.75);
}

form {
    margin-top: 6px;
    min-height: 140px;
    border-radius: var(--radius-lg);
    border: 1px dashed rgba(148, 163, 184, 0.48);
    background:
        radial-gradient(circle at top left, rgba(56, 189, 248, 0.18), transparent 55%),
        radial-gradient(circle at bottom right, rgba(79, 70, 229, 0.14), transparent 55%),
        linear-gradient(145deg, rgba(15, 23, 42, 0.96), rgba(2, 6, 23, 0.98));
    display: flex;
    align-items: center;
    justify-content: center;
    color: var(--text-muted);
    font-size: 0.9rem;
    backdrop-filter: blur(18px);
    position: relative;
    overflow: hidden;
}

form::before {
    content: "Empty form layout";
    text-transform: uppercase;
    font-size: 0.7rem;
    letter-spacing: 0.16em;
    color: rgba(148, 163, 184, 0.95);
}

form::after {
    content: "";
    position: absolute;
    inset: 0;
    background-image: linear-gradient(
            to right,
            rgba(148, 163, 184, 0.18) 1px,
            transparent 1px
        ),
        linear-gradient(to bottom, rgba(148, 163, 184, 0.18) 1px, transparent 1px);
    background-size: 18px 18px;
    opacity: 0.35;
    mix-blend-mode: soft-light;
    pointer-events: none;
}

/* Header detail line */
.container::marker {
    content: none;
}

/* Subtle top divider */
.container::selection {
    background: rgba(56, 189, 248, 0.35);
}

/* Interactive halo ring */
.container:focus-within {
    outline: none;
    box-shadow:
        0 0 0 1px rgba(148, 163, 184, 0.5),
        0 0 0 1px rgba(56, 189, 248, 0.5),
        var(--shadow-soft);
    transition: box-shadow var(--duration-med) ease-out;
}

/* Reduce motion */
@media (prefers-reduced-motion: reduce) {
    * {
        scroll-behavior: auto !important;
        transition: none !important;
        animation: none !important;
    }
}
```
```javascript
design.js
const container = document.querySelector(".container");
const form = document.querySelector("form");

if (container && form) {
    let angle = 0;

    const updateGlow = (clientX, clientY) => {
        const rect = container.getBoundingClientRect();
        const x = clientX - rect.left;
        const y = clientY - rect.top;

        const percentX = x / rect.width;
        const percentY = y / rect.height;

        container.style.setProperty(
            "--pointer-x",
            `${Math.max(0, Math.min(1, percentX)) * 100}%`
        );
        container.style.setProperty(
            "--pointer-y",
            `${Math.max(0, Math.min(1, percentY)) * 100}%`
        );

        angle = (angle + 0.8) % 360;
        form.style.borderImage =
            `conic-gradient(from ${angle}deg, ` +
            `rgba(56,189,248,0.85), rgba(129,140,248,0.9), rgba(56,189,248,0.85)) 1`;
    };

    const handlePointerMove = (event) => {
        if (event.pointerType === "mouse" || event.pointerType === "pen") {
            updateGlow(event.clientX, event.clientY);
        }
    };

    const handleTouchMove = (event) => {
        const touch = event.touches[0];
        if (!touch) return;
        updateGlow(touch.clientX, touch.clientY);
    };

    const resetGlow = () => {
        container.style.removeProperty("--pointer-x");
        container.style.removeProperty("--pointer-y");
        form.style.borderImage = "none";
    };

    container.addEventListener("pointermove", handlePointerMove);
    container.addEventListener("pointerleave", resetGlow);
    container.addEventListener("touchmove", handleTouchMove, { passive: true });
    container.addEventListener("touchend", resetGlow);

    document.addEventListener("keydown", (event) => {
        if ((event.metaKey || event.ctrlKey) && event.key.toLowerCase() === "k") {
            event.preventDefault();
            container.scrollIntoView({ behavior: "smooth", block: "center" });
        }
    });
}
```
```html
preview.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Preview Page</title>
    <link rel="stylesheet" href="preview.css">
    <script type="module" src="preview.js"></script>
</head>
<body>
    <main class="frame">
        <section class="panel">
            <header class="panel-header">
                <div class="status-dot"></div>
                <div class="title-group">
                    <h1>Form Preview</h1>
                    <p>Submit to trigger preview behavior</p>
                </div>
            </header>
            <form action="submit" method="post">
                <button type="submit">Submit</button>
            </form>
            <footer class="hint">
                <span>Tip</span>
                <p>Use the submit button to simulate a preview submission.</p>
            </footer>
        </section>
        <div class="ambient-orbit ambient-orbit--outer"></div>
        <div class="ambient-orbit ambient-orbit--inner"></div>
    </main>
</body>
</html>
```
```css
preview.css
*,
*::before,
*::after {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

:root {
    --bg: #020617;
    --bg-elevated: #020617;
    --ring: rgba(56, 189, 248, 0.35);
    --ring-strong: rgba(56, 189, 248, 0.75);
    --border-subtle: rgba(148, 163, 184, 0.35);
    --text-main: #e5e7eb;
    --text-soft: #9ca3af;
    --accent: #38bdf8;
    --accent-strong: #0ea5e9;
    --accent-alt: #a855f7;
    --danger: #f97373;
    --radius-xl: 20px;
    --radius-lg: 14px;
    --shadow-soft: 0 24px 80px rgba(15, 23, 42, 0.95);
    --duration-fast: 150ms;
    --duration-med: 230ms;
    --font-sans: system-ui, -apple-system, BlinkMacSystemFont, "SF Pro Text",
        "Segoe UI", sans-serif;
}

html,
body {
    height: 100%;
}

body {
    background:
        radial-gradient(circle at top left, #1f2937 0, #020617 50%, #000 100%),
        radial-gradient(circle at bottom right, #1e293b 0, #020617 55%, #000 100%);
    color: var(--text-main);
    font-family: var(--font-sans);
    -webkit-font-smoothing: antialiased;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 26px;
}

.frame {
    width: 100%;
    max-width: 520px;
    min-height: 260px;
    position: relative;
    display: flex;
    align-items: stretch;
    justify-content: center;
}

/* Ambient circular orbits */
.ambient-orbit {
    position: absolute;
    border-radius: 999px;
    border: 1px solid rgba(56, 189, 248, 0.2);
    filter: blur(1px);
    mix-blend-mode: screen;
    pointer-events: none;
    opacity: 0.6;
    transform-origin: center center;
    animation: orbit 34s linear infinite;
}

.ambient-orbit--outer {
    width: 380px;
    height: 380px;
    left: 50%;
    top: 50%;
    translate: -50% -50%;
    background: radial-gradient(
        circle,
        rgba(56, 189, 248, 0.35),
        transparent 60%
    );
}

.ambient-orbit--inner {
    width: 260px;
    height: 260px;
    left: 50%;
    top: 50%;
    translate: -50% -50%;
    border-color: rgba(168, 85, 247, 0.35);
    background: radial-gradient(
        circle,
        rgba(168, 85, 247, 0.32),
        transparent 65%
    );
    animation-direction: reverse;
    animation-duration: 26s;
}

/* Main panel */
.panel {
    width: 100%;
    background:
        radial-gradient(circle at top left, #020617 0, #020617 45%, #000 100%),
        linear-gradient(135deg, rgba(15, 23, 42, 0.96), rgba(3, 7, 18, 0.98));
    border-radius: var(--radius-xl);
    border: 1px solid rgba(148, 163, 184, 0.4);
    box-shadow: var(--shadow-soft);
    padding: 18px 18px 16px;
    position: relative;
    overflow: hidden;
    backdrop-filter: blur(22px);
}

.panel::before {
    content: "";
    position: absolute;
    inset: 0;
    background-image: radial-gradient(
            circle at top right,
            rgba(56, 189, 248, 0.45),
            transparent 55%
        ),
        radial-gradient(
            circle at bottom left,
            rgba(79, 70, 229, 0.32),
            transparent 60%
        );
    opacity: 0.85;
    pointer-events: none;
    mix-blend-mode: screen;
}

.panel::after {
    content: "";
    position: absolute;
    inset: 0;
    background-image: linear-gradient(
            to bottom,
            rgba(148, 163, 184, 0.18) 1px,
            transparent 1px
        ),
        linear-gradient(
            to right,
            rgba(148, 163, 184, 0.16) 1px,
            transparent 1px
        );
    background-size: 16px 16px;
    opacity: 0.28;
    mix-blend-mode: soft-light;
    pointer-events: none;
}

/* Content inside panel */
.panel > * {
    position: relative;
    z-index: 1;
}

.panel-header {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-bottom: 18px;
}

.status-dot {
    width: 20px;
    height: 20px;
    border-radius: 999px;
    background: radial-gradient(circle at 30% 20%, #f9fafb, #22c55e 55%, #15803d);
    box-shadow:
        0 0 0 1px rgba(34, 197, 94, 0.5),
        0 0 26px rgba(34, 197, 94, 0.9);
    position: relative;
}

.status-dot::after {
    content: "";
    position: absolute;
    inset: -6px;
    border-radius: inherit;
    border: 2px solid rgba(34, 197, 94, 0.4);
    opacity: 0.6;
    animation: pulse-ring 2.1s ease-out infinite;
}

.title-group h1 {
    font-size: 1.1rem;
    letter-spacing: 0.08em;
    text-transform: uppercase;
    color: #f9fafb;
    margin-bottom: 4px;
}

.title-group p {
    font-size: 0.82rem;
    color: var(--text-soft);
}

/* Form */
form {
    margin-bottom: 16px;
    padding: 18px;
    border-radius: var(--radius-lg);
    border: 1px solid rgba(148, 163, 184, 0.55);
    background:
        radial-gradient(circle at top left, rgba(56, 189, 248, 0.15), transparent 55%),
        radial-gradient(circle at bottom right, rgba(168, 85, 247, 0.18), transparent 60%),
        rgba(15, 23, 42, 0.95);
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 12px;
}

button[type="submit"] {
    appearance: none;
    border: none;
    border-radius: 999px;
    padding: 0.7rem 1.9rem;
    font-size: 0.92rem;
    font-weight: 550;
    letter-spacing: 0.08em;
    text-transform: uppercase;
    background:
        linear-gradient(135deg, #38bdf8, #0ea5e9),
        radial-gradient(circle at top left, #e0f2fe, transparent 60%);
    color: #0b1120;
    position: relative;
    cursor: pointer;
    box-shadow:
        0 10px 28px rgba(8, 47, 73, 0.9),
        0 0 0 1px rgba(56, 189, 248, 0.6);
    overflow: hidden;
    transition:
        transform var(--duration-fast) ease-out,
        box-shadow var(--duration-fast) ease-out,
        background var(--duration-fast) ease-out;
}

button[type="submit"]::before {
    content: "";
    position: absolute;
    inset: 0;
    background: radial-gradient(
        circle at 0% 0%,
        rgba(248, 250, 252, 0.8),
        transparent 55%
    );
    opacity: 0;
    transition: opacity var(--duration-fast) ease-out;
}

button[type="submit"]::after {
    content: "";
    position: absolute;
    inset: 0;
    background: linear-gradient(
        120deg,
        transparent 20%,
        rgba(248, 250, 252, 0.7) 40%,
        transparent 60%
    );
    transform: translateX(-120%);
    opacity: 0.0;
    pointer-events: none;
}

button[type="submit"]:hover {
    transform: translateY(-1px) scale(1.01);
    box-shadow:
        0 14px 32px rgba(8, 47, 73, 0.95),
        0 0 0 1px rgba(125, 211, 252, 0.85);
}

button[type="submit"]:hover::before {
    opacity: 1;
}

button[type="submit"]:hover::after {
    animation: shine 0.9s ease-out forwards;
}

button[type="submit"]:active {
    transform: translateY(0) scale(0.99);
    box-shadow:
        0 6px 18px rgba(8, 47, 73, 0.85),
        0 0 0 1px rgba(56, 189, 248, 0.8);
}

/* Footer hint */
.hint {
    display: flex;
    gap: 10px;
    align-items: flex-start;
    padding: 10px 12px;
    border-radius: 999px;
    border: 1px solid rgba(148, 163, 184, 0.35);
    background: linear-gradient(
        120deg,
        rgba(15, 23, 42, 0.98),
        rgba(15, 23, 42, 0.9),
        rgba(30, 64, 175, 0.45)
    );
    backdrop-filter: blur(14px);
}

.hint span {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 42px;
    flex-shrink: 0;
    font-size: 0.72rem;
    text-transform: uppercase;
    letter-spacing: 0.16em;
    color: #e0f2fe;
    background: radial-gradient(circle at top left, #38bdf8, #0ea5e9);
    border-radius: 999px;
    box-shadow:
        0 0 0 1px rgba(59, 130, 246, 0.45),
        0 0 18px rgba(59, 130, 246, 0.85);
}

.hint p {
    font-size: 0.78rem;
    color: var(--text-soft);
}

/* Reduced motion */
@media (prefers-reduced-motion: reduce) {
    * {
        scroll-behavior: auto !important;
        transition: none !important;
        animation: none !important;
    }
}

/* Keyframes */
@keyframes orbit {
    0% {
        transform: rotate(0deg) translate3d(0, 0, 0);
    }
    100% {
        transform: rotate(360deg) translate3d(0, 0, 0);
    }
}

@keyframes pulse-ring {
    0% {
        transform: scale(0.7);
        opacity: 0.85;
    }
    100% {
        transform: scale(1.3);
        opacity: 0;
    }
}

@keyframes shine {
    0% {
        transform: translateX(-140%);
        opacity: 0;
    }
    40% {
        opacity: 0.75;
    }
    100% {
        transform: translateX(140%);
        opacity: 0;
    }
}
```
```javascript
preview.js
const form = document.querySelector("form");
const button = document.querySelector('button[type="submit"]');
const panel = document.querySelector(".panel");
const statusDot = document.querySelector(".status-dot");

const STATE = {
    idle: "idle",
    submitting: "submitting",
    success: "success",
    error: "error"
};

let currentState = STATE.idle;
let activeTimeout = null;

const setState = (nextState) => {
    if (!form || !button || !panel || !statusDot) return;

    currentState = nextState;
    form.dataset.state = nextState;

    clearTimeout(activeTimeout);

    switch (nextState) {
        case STATE.submitting: {
            button.disabled = true;
            button.textContent = "Submitting...";
            panel.style.boxShadow =
                "0 0 0 1px rgba(56,189,248,0.6), 0 22px 55px rgba(8,47,73,0.95)";
            statusDot.style.background =
                "radial-gradient(circle at 30% 20%, #fef9c3, #facc15 55%, #eab308)";
            statusDot.style.boxShadow =
                "0 0 0 1px rgba(234,179,8,0.6), 0 0 26px rgba(250,204,21,0.98)";
            break;
        }
        case STATE.success: {
            button.disabled = false;
            button.textContent = "Submitted";
            panel.style.boxShadow =
                "0 0 0 1px rgba(34,197,94,0.7), 0 26px 70px rgba(6,78,59,0.95)";
            statusDot.style.background =
                "radial-gradient(circle at 30% 20%, #ecfdf3, #22c55e 55%, #15803d)";
            statusDot.style.boxShadow =
                "0 0 0 1px rgba(34,197,94,0.6), 0 0 26px rgba(34,197,94,0.98)";
            activeTimeout = window.setTimeout(() => setState(STATE.idle), 1600);
            break;
        }
        case STATE.error: {
            button.disabled = false;
            button.textContent = "Try again";
            panel.style.boxShadow =
                "0 0 0 1px rgba(248,113,113,0.7), 0 24px 64px rgba(127,29,29,0.95)";
            statusDot.style.background =
                "radial-gradient(circle at 30% 20%, #fee2e2, #f97373 55%, #b91c1c)";
            statusDot.style.boxShadow =
                "0 0 0 1px rgba(248,113,113,0.75), 0 0 26px rgba(248,113,113,0.98)";
            activeTimeout = window.setTimeout(() => setState(STATE.idle), 1800);
            break;
        }
        case STATE.idle:
        default: {
            button.disabled = false;
            button.textContent = "Submit";
            panel.style.boxShadow =
                "0 24px 80px rgba(15,23,42,0.95)";
            statusDot.style.background =
                "radial-gradient(circle at 30% 20%, #f9fafb, #22c55e 55%, #15803d)";
            statusDot.style.boxShadow =
                "0 0 0 1px rgba(34,197,94,0.5), 0 0 26px rgba(34,197,94,0.9)";
            break;
        }
    }
};

if (form && button) {
    form.addEventListener("submit", (event) => {
        event.preventDefault();

        if (currentState === STATE.submitting) return;

        setState(STATE.submitting);

        const delay = 900 + Math.random() * 800;
        const shouldError = Math.random() < 0.2;

        activeTimeout = window.setTimeout(() => {
            if (shouldError) {
                setState(STATE.error);
            } else {
                setState(STATE.success);
            }
        }, delay);
    });

    button.addEventListener("pointerdown", () => {
        panel.style.transform = "translateY(1px) scale(0.995)";
    });

    button.addEventListener("pointerup", () => {
        panel.style.transform = "translateY(0) scale(1)";
    });

    button.addEventListener("pointerleave", () => {
        panel.style.transform = "translateY(0) scale(1)";
    });
}

window.addEventListener("beforeunload", () => {
    if (activeTimeout !== null) {
        clearTimeout(activeTimeout);
    }
});
```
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
      "content": "```design.css\n*,\n*::before,\n*::after {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\n:root {\n    --bg: #0f172a;\n    --bg-soft: #111827;\n    --accent: #38bdf8;\n    --accent-soft: rgba(56, 189, 248, 0.15);\n    --accent-strong: #0ea5e9;\n    --border-subtle: #1f2937;\n    --text-main: #e5e7eb;\n    --text-muted: #9ca3af;\n    --shadow-soft: 0 18px 45px rgba(15, 23, 42, 0.85);\n    --radius-xl: 18px;\n    --radius-lg: 12px;\n    --duration-fast: 160ms;\n    --duration-med: 220ms;\n    --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"SF Pro Text\",\n        \"Segoe UI\", sans-serif;\n}\n\nhtml,\nbody {\n    height: 100%;\n}\n\nbody {\n    background: radial-gradient(circle at top, #1e293b 0, #020617 55%, #000 100%);\n    color: var(--text-main);\n    font-family: var(--font-sans);\n    -webkit-font-smoothing: antialiased;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    padding: 24px;\n}\n\n.container {\n    width: 100%;\n    max-width: 480px;\n    background: radial-gradient(circle at top left, #1f2937 0, #020617 55%);\n    border-radius: var(--radius-xl);\n    border: 1px solid rgba(148, 163, 184, 0.16);\n    box-shadow: var(--shadow-soft);\n    padding: 24px 22px 22px;\n    position: relative;\n    overflow: hidden;\n}\n\n/* Glow accents */\n.container::before,\n.container::after {\n    content: \"\";\n    position: absolute;\n    border-radius: 999px;\n    filter: blur(38px);\n    opacity: 0.45;\n    pointer-events: none;\n}\n\n.container::before {\n    width: 220px;\n    height: 220px;\n    background: radial-gradient(circle, rgba(56, 189, 248, 0.7), transparent 70%);\n    top: -80px;\n    right: -60px;\n}\n\n.container::after {\n    width: 180px;\n    height: 180px;\n    background: radial-gradient(circle, rgba(96, 165, 250, 0.65), transparent 70%);\n    bottom: -70px;\n    left: -40px;\n}\n\n.container > * {\n    position: relative;\n    z-index: 1;\n}\n\nh1 {\n    font-size: 1.25rem;\n    letter-spacing: 0.03em;\n    text-transform: uppercase;\n    margin-bottom: 14px;\n    display: flex;\n    align-items: center;\n    gap: 10px;\n    color: #f9fafb;\n}\n\nh1::before {\n    content: \"\";\n    width: 22px;\n    height: 22px;\n    border-radius: 999px;\n    background: radial-gradient(circle at 30% 20%, #e0f2fe, #38bdf8 55%, #0369a1);\n    box-shadow: 0 0 0 1px rgba(56, 189, 248, 0.36), 0 0 28px rgba(56, 189, 248, 0.75);\n}\n\nform {\n    margin-top: 6px;\n    min-height: 140px;\n    border-radius: var(--radius-lg);\n    border: 1px dashed rgba(148, 163, 184, 0.48);\n    background:\n        radial-gradient(circle at top left, rgba(56, 189, 248, 0.18), transparent 55%),\n        radial-gradient(circle at bottom right, rgba(79, 70, 229, 0.14), transparent 55%),\n        linear-gradient(145deg, rgba(15, 23, 42, 0.96), rgba(2, 6, 23, 0.98));\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    color: var(--text-muted);\n    font-size: 0.9rem;\n    backdrop-filter: blur(18px);\n    position: relative;\n    overflow: hidden;\n}\n\nform::before {\n    content: \"Empty form layout\";\n    text-transform: uppercase;\n    font-size: 0.7rem;\n    letter-spacing: 0.16em;\n    color: rgba(148, 163, 184, 0.95);\n}\n\nform::after {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background-image: linear-gradient(\n            to right,\n            rgba(148, 163, 184, 0.18) 1px,\n            transparent 1px\n        ),\n        linear-gradient(to bottom, rgba(148, 163, 184, 0.18) 1px, transparent 1px);\n    background-size: 18px 18px;\n    opacity: 0.35;\n    mix-blend-mode: soft-light;\n    pointer-events: none;\n}\n\n/* Header detail line */\n.container::marker {\n    content: none;\n}\n\n/* Subtle top divider */\n.container::selection {\n    background: rgba(56, 189, 248, 0.35);\n}\n\n/* Interactive halo ring */\n.container:focus-within {\n    outline: none;\n    box-shadow:\n        0 0 0 1px rgba(148, 163, 184, 0.5),\n        0 0 0 1px rgba(56, 189, 248, 0.5),\n        var(--shadow-soft);\n    transition: box-shadow var(--duration-med) ease-out;\n}\n\n/* Reduce motion */\n@media (prefers-reduced-motion: reduce) {\n    * {\n        scroll-behavior: auto !important;\n        transition: none !important;\n        animation: none !important;\n    }\n}\n``````design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <title>Design Page</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n    <script type=\"module\" src=\"design.js\"></script>\n</head>\n<body>\n    <main class=\"container\">\n        <h1>Design Form</h1>\n        <form></form>\n    </main>\n</body>\n</html>\n``````design.js\nconst container = document.querySelector(\".container\");\nconst form = document.querySelector(\"form\");\n\nif (container && form) {\n    let angle = 0;\n\n    const updateGlow = (clientX, clientY) => {\n        const rect = container.getBoundingClientRect();\n        const x = clientX - rect.left;\n        const y = clientY - rect.top;\n\n        const percentX = x / rect.width;\n        const percentY = y / rect.height;\n\n        container.style.setProperty(\n            \"--pointer-x\",\n            `${Math.max(0, Math.min(1, percentX)) * 100}%`\n        );\n        container.style.setProperty(\n            \"--pointer-y\",\n            `${Math.max(0, Math.min(1, percentY)) * 100}%`\n        );\n\n        angle = (angle + 0.8) % 360;\n        form.style.borderImage =\n            `conic-gradient(from ${angle}deg, ` +\n            `rgba(56,189,248,0.85), rgba(129,140,248,0.9), rgba(56,189,248,0.85)) 1`;\n    };\n\n    const handlePointerMove = (event) => {\n        if (event.pointerType === \"mouse\" || event.pointerType === \"pen\") {\n            updateGlow(event.clientX, event.clientY);\n        }\n    };\n\n    const handleTouchMove = (event) => {\n        const touch = event.touches[0];\n        if (!touch) return;\n        updateGlow(touch.clientX, touch.clientY);\n    };\n\n    const resetGlow = () => {\n        container.style.removeProperty(\"--pointer-x\");\n        container.style.removeProperty(\"--pointer-y\");\n        form.style.borderImage = \"none\";\n    };\n\n    container.addEventListener(\"pointermove\", handlePointerMove);\n    container.addEventListener(\"pointerleave\", resetGlow);\n    container.addEventListener(\"touchmove\", handleTouchMove, { passive: true });\n    container.addEventListener(\"touchend\", resetGlow);\n\n    document.addEventListener(\"keydown\", (event) => {\n        if ((event.metaKey || event.ctrlKey) && event.key.toLowerCase() === \"k\") {\n            event.preventDefault();\n            container.scrollIntoView({ behavior: \"smooth\", block: \"center\" });\n        }\n    });\n}\n``````preview.css\n*,\n*::before,\n*::after {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\n:root {\n    --bg: #020617;\n    --bg-elevated: #020617;\n    --ring: rgba(56, 189, 248, 0.35);\n    --ring-strong: rgba(56, 189, 248, 0.75);\n    --border-subtle: rgba(148, 163, 184, 0.35);\n    --text-main: #e5e7eb;\n    --text-soft: #9ca3af;\n    --accent: #38bdf8;\n    --accent-strong: #0ea5e9;\n    --accent-alt: #a855f7;\n    --danger: #f97373;\n    --radius-xl: 20px;\n    --radius-lg: 14px;\n    --shadow-soft: 0 24px 80px rgba(15, 23, 42, 0.95);\n    --duration-fast: 150ms;\n    --duration-med: 230ms;\n    --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"SF Pro Text\",\n        \"Segoe UI\", sans-serif;\n}\n\nhtml,\nbody {\n    height: 100%;\n}\n\nbody {\n    background:\n        radial-gradient(circle at top left, #1f2937 0, #020617 50%, #000 100%),\n        radial-gradient(circle at bottom right, #1e293b 0, #020617 55%, #000 100%);\n    color: var(--text-main);\n    font-family: var(--font-sans);\n    -webkit-font-smoothing: antialiased;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    padding: 26px;\n}\n\n.frame {\n    width: 100%;\n    max-width: 520px;\n    min-height: 260px;\n    position: relative;\n    display: flex;\n    align-items: stretch;\n    justify-content: center;\n}\n\n/* Ambient circular orbits */\n.ambient-orbit {\n    position: absolute;\n    border-radius: 999px;\n    border: 1px solid rgba(56, 189, 248, 0.2);\n    filter: blur(1px);\n    mix-blend-mode: screen;\n    pointer-events: none;\n    opacity: 0.6;\n    transform-origin: center center;\n    animation: orbit 34s linear infinite;\n}\n\n.ambient-orbit--outer {\n    width: 380px;\n    height: 380px;\n    left: 50%;\n    top: 50%;\n    translate: -50% -50%;\n    background: radial-gradient(\n        circle,\n        rgba(56, 189, 248, 0.35),\n        transparent 60%\n    );\n}\n\n.ambient-orbit--inner {\n    width: 260px;\n    height: 260px;\n    left: 50%;\n    top: 50%;\n    translate: -50% -50%;\n    border-color: rgba(168, 85, 247, 0.35);\n    background: radial-gradient(\n        circle,\n        rgba(168, 85, 247, 0.32),\n        transparent 65%\n    );\n    animation-direction: reverse;\n    animation-duration: 26s;\n}\n\n/* Main panel */\n.panel {\n    width: 100%;\n    background:\n        radial-gradient(circle at top left, #020617 0, #020617 45%, #000 100%),\n        linear-gradient(135deg, rgba(15, 23, 42, 0.96), rgba(3, 7, 18, 0.98));\n    border-radius: var(--radius-xl);\n    border: 1px solid rgba(148, 163, 184, 0.4);\n    box-shadow: var(--shadow-soft);\n    padding: 18px 18px 16px;\n    position: relative;\n    overflow: hidden;\n    backdrop-filter: blur(22px);\n}\n\n.panel::before {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background-image: radial-gradient(\n            circle at top right,\n            rgba(56, 189, 248, 0.45),\n            transparent 55%\n        ),\n        radial-gradient(\n            circle at bottom left,\n            rgba(79, 70, 229, 0.32),\n            transparent 60%\n        );\n    opacity: 0.85;\n    pointer-events: none;\n    mix-blend-mode: screen;\n}\n\n.panel::after {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background-image: linear-gradient(\n            to bottom,\n            rgba(148, 163, 184, 0.18) 1px,\n            transparent 1px\n        ),\n        linear-gradient(\n            to right,\n            rgba(148, 163, 184, 0.16) 1px,\n            transparent 1px\n        );\n    background-size: 16px 16px;\n    opacity: 0.28;\n    mix-blend-mode: soft-light;\n    pointer-events: none;\n}\n\n/* Content inside panel */\n.panel > * {\n    position: relative;\n    z-index: 1;\n}\n\n.panel-header {\n    display: flex;\n    align-items: center;\n    gap: 12px;\n    margin-bottom: 18px;\n}\n\n.status-dot {\n    width: 20px;\n    height: 20px;\n    border-radius: 999px;\n    background: radial-gradient(circle at 30% 20%, #f9fafb, #22c55e 55%, #15803d);\n    box-shadow:\n        0 0 0 1px rgba(34, 197, 94, 0.5),\n        0 0 26px rgba(34, 197, 94, 0.9);\n    position: relative;\n}\n\n.status-dot::after {\n    content: \"\";\n    position: absolute;\n    inset: -6px;\n    border-radius: inherit;\n    border: 2px solid rgba(34, 197, 94, 0.4);\n    opacity: 0.6;\n    animation: pulse-ring 2.1s ease-out infinite;\n}\n\n.title-group h1 {\n    font-size: 1.1rem;\n    letter-spacing: 0.08em;\n    text-transform: uppercase;\n    color: #f9fafb;\n    margin-bottom: 4px;\n}\n\n.title-group p {\n    font-size: 0.82rem;\n    color: var(--text-soft);\n}\n\n/* Form */\nform {\n    margin-bottom: 16px;\n    padding: 18px;\n    border-radius: var(--radius-lg);\n    border: 1px solid rgba(148, 163, 184, 0.55);\n    background:\n        radial-gradient(circle at top left, rgba(56, 189, 248, 0.15), transparent 55%),\n        radial-gradient(circle at bottom right, rgba(168, 85, 247, 0.18), transparent 60%),\n        rgba(15, 23, 42, 0.95);\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    gap: 12px;\n}\n\nbutton[type=\"submit\"] {\n    appearance: none;\n    border: none;\n    border-radius: 999px;\n    padding: 0.7rem 1.9rem;\n    font-size: 0.92rem;\n    font-weight: 550;\n    letter-spacing: 0.08em;\n    text-transform: uppercase;\n    background:\n        linear-gradient(135deg, #38bdf8, #0ea5e9),\n        radial-gradient(circle at top left, #e0f2fe, transparent 60%);\n    color: #0b1120;\n    position: relative;\n    cursor: pointer;\n    box-shadow:\n        0 10px 28px rgba(8, 47, 73, 0.9),\n        0 0 0 1px rgba(56, 189, 248, 0.6);\n    overflow: hidden;\n    transition:\n        transform var(--duration-fast) ease-out,\n        box-shadow var(--duration-fast) ease-out,\n        background var(--duration-fast) ease-out;\n}\n\nbutton[type=\"submit\"]::before {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background: radial-gradient(\n        circle at 0% 0%,\n        rgba(248, 250, 252, 0.8),\n        transparent 55%\n    );\n    opacity: 0;\n    transition: opacity var(--duration-fast) ease-out;\n}\n\nbutton[type=\"submit\"]::after {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background: linear-gradient(\n        120deg,\n        transparent 20%,\n        rgba(248, 250, 252, 0.7) 40%,\n        transparent 60%\n    );\n    transform: translateX(-120%);\n    opacity: 0.0;\n    pointer-events: none;\n}\n\nbutton[type=\"submit\"]:hover {\n    transform: translateY(-1px) scale(1.01);\n    box-shadow:\n        0 14px 32px rgba(8, 47, 73, 0.95),\n        0 0 0 1px rgba(125, 211, 252, 0.85);\n}\n\nbutton[type=\"submit\"]:hover::before {\n    opacity: 1;\n}\n\nbutton[type=\"submit\"]:hover::after {\n    animation: shine 0.9s ease-out forwards;\n}\n\nbutton[type=\"submit\"]:active {\n    transform: translateY(0) scale(0.99);\n    box-shadow:\n        0 6px 18px rgba(8, 47, 73, 0.85),\n        0 0 0 1px rgba(56, 189, 248, 0.8);\n}\n\n/* Footer hint */\n.hint {\n    display: flex;\n    gap: 10px;\n    align-items: flex-start;\n    padding: 10px 12px;\n    border-radius: 999px;\n    border: 1px solid rgba(148, 163, 184, 0.35);\n    background: linear-gradient(\n        120deg,\n        rgba(15, 23, 42, 0.98),\n        rgba(15, 23, 42, 0.9),\n        rgba(30, 64, 175, 0.45)\n    );\n    backdrop-filter: blur(14px);\n}\n\n.hint span {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 42px;\n    flex-shrink: 0;\n    font-size: 0.72rem;\n    text-transform: uppercase;\n    letter-spacing: 0.16em;\n    color: #e0f2fe;\n    background: radial-gradient(circle at top left, #38bdf8, #0ea5e9);\n    border-radius: 999px;\n    box-shadow:\n        0 0 0 1px rgba(59, 130, 246, 0.45),\n        0 0 18px rgba(59, 130, 246, 0.85);\n}\n\n.hint p {\n    font-size: 0.78rem;\n    color: var(--text-soft);\n}\n\n/* Reduced motion */\n@media (prefers-reduced-motion: reduce) {\n    * {\n        scroll-behavior: auto !important;\n        transition: none !important;\n        animation: none !important;\n    }\n}\n\n/* Keyframes */\n@keyframes orbit {\n    0% {\n        transform: rotate(0deg) translate3d(0, 0, 0);\n    }\n    100% {\n        transform: rotate(360deg) translate3d(0, 0, 0);\n    }\n}\n\n@keyframes pulse-ring {\n    0% {\n        transform: scale(0.7);\n        opacity: 0.85;\n    }\n    100% {\n        transform: scale(1.3);\n        opacity: 0;\n    }\n}\n\n@keyframes shine {\n    0% {\n        transform: translateX(-140%);\n        opacity: 0;\n    }\n    40% {\n        opacity: 0.75;\n    }\n    100% {\n        transform: translateX(140%);\n        opacity: 0;\n    }\n}\n``````preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <title>Preview Page</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n    <script type=\"module\" src=\"preview.js\"></script>\n</head>\n<body>\n    <main class=\"frame\">\n        <section class=\"panel\">\n            <header class=\"panel-header\">\n                <div class=\"status-dot\"></div>\n                <div class=\"title-group\">\n                    <h1>Form Preview</h1>\n                    <p>Submit to trigger preview behavior</p>\n                </div>\n            </header>\n            <form action=\"submit\" method=\"post\">\n                <button type=\"submit\">Submit</button>\n            </form>\n            <footer class=\"hint\">\n                <span>Tip</span>\n                <p>Use the submit button to simulate a preview submission.</p>\n            </footer>\n        </section>\n        <div class=\"ambient-orbit ambient-orbit--outer\"></div>\n        <div class=\"ambient-orbit ambient-orbit--inner\"></div>\n    </main>\n</body>\n</html>\n``````preview.js\nconst form = document.querySelector(\"form\");\nconst button = document.querySelector('button[type=\"submit\"]');\nconst panel = document.querySelector(\".panel\");\nconst statusDot = document.querySelector(\".status-dot\");\n\nconst STATE = {\n    idle: \"idle\",\n    submitting: \"submitting\",\n    success: \"success\",\n    error: \"error\"\n};\n\nlet currentState = STATE.idle;\nlet activeTimeout = null;\n\nconst setState = (nextState) => {\n    if (!form || !button || !panel || !statusDot) return;\n\n    currentState = nextState;\n    form.dataset.state = nextState;\n\n    clearTimeout(activeTimeout);\n\n    switch (nextState) {\n        case STATE.submitting: {\n            button.disabled = true;\n            button.textContent = \"Submitting...\";\n            panel.style.boxShadow =\n                \"0 0 0 1px rgba(56,189,248,0.6), 0 22px 55px rgba(8,47,73,0.95)\";\n            statusDot.style.background =\n                \"radial-gradient(circle at 30% 20%, #fef9c3, #facc15 55%, #eab308)\";\n            statusDot.style.boxShadow =\n                \"0 0 0 1px rgba(234,179,8,0.6), 0 0 26px rgba(250,204,21,0.98)\";\n            break;\n        }\n        case STATE.success: {\n            button.disabled = false;\n            button.textContent = \"Submitted\";\n            panel.style.boxShadow =\n                \"0 0 0 1px rgba(34,197,94,0.7), 0 26px 70px rgba(6,78,59,0.95)\";\n            statusDot.style.background =\n                \"radial-gradient(circle at 30% 20%, #ecfdf3, #22c55e 55%, #15803d)\";\n            statusDot.style.boxShadow =\n                \"0 0 0 1px rgba(34,197,94,0.6), 0 0 26px rgba(34,197,94,0.98)\";\n            activeTimeout = window.setTimeout(() => setState(STATE.idle), 1600);\n            break;\n        }\n        case STATE.error: {\n            button.disabled = false;\n            button.textContent = \"Try again\";\n            panel.style.boxShadow =\n                \"0 0 0 1px rgba(248,113,113,0.7), 0 24px 64px rgba(127,29,29,0.95)\";\n            statusDot.style.background =\n                \"radial-gradient(circle at 30% 20%, #fee2e2, #f97373 55%, #b91c1c)\";\n            statusDot.style.boxShadow =\n                \"0 0 0 1px rgba(248,113,113,0.75), 0 0 26px rgba(248,113,113,0.98)\";\n            activeTimeout = window.setTimeout(() => setState(STATE.idle), 1800);\n            break;\n        }\n        case STATE.idle:\n        default: {\n            button.disabled = false;\n            button.textContent = \"Submit\";\n            panel.style.boxShadow =\n                \"0 24px 80px rgba(15,23,42,0.95)\";\n            statusDot.style.background =\n                \"radial-gradient(circle at 30% 20%, #f9fafb, #22c55e 55%, #15803d)\";\n            statusDot.style.boxShadow =\n                \"0 0 0 1px rgba(34,197,94,0.5), 0 0 26px rgba(34,197,94,0.9)\";\n            break;\n        }\n    }\n};\n\nif (form && button) {\n    form.addEventListener(\"submit\", (event) => {\n        event.preventDefault();\n\n        if (currentState === STATE.submitting) return;\n\n        setState(STATE.submitting);\n\n        const delay = 900 + Math.random() * 800;\n        const shouldError = Math.random() < 0.2;\n\n        activeTimeout = window.setTimeout(() => {\n            if (shouldError) {\n                setState(STATE.error);\n            } else {\n                setState(STATE.success);\n            }\n        }, delay);\n    });\n\n    button.addEventListener(\"pointerdown\", () => {\n        panel.style.transform = \"translateY(1px) scale(0.995)\";\n    });\n\n    button.addEventListener(\"pointerup\", () => {\n        panel.style.transform = \"translateY(0) scale(1)\";\n    });\n\n    button.addEventListener(\"pointerleave\", () => {\n        panel.style.transform = \"translateY(0) scale(1)\";\n    });\n}\n\nwindow.addEventListener(\"beforeunload\", () => {\n    if (activeTimeout !== null) {\n        clearTimeout(activeTimeout);\n    }\n});\n```JS class Question constructor params are: title (string), name (string), preview (boolean, default false), and has a member 'root'. 'Question.root' is a fieldset (class 'q', id is param 'name',) containing a title legend (class 'q-title') and a body container (class 'q-body'). Save codes as es-module file 'common/Question.js'. Add a button 'Add Question' (class 'add-question') in 'design.js', and click it to create a Question (random title and unique name) whose root is prepended to the form. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
    constructor(title, name, preview = false) {
        this.title = title;
        this.name = name;
        this.preview = preview;

        const fieldset = document.createElement("fieldset");
        fieldset.className = "q";
        fieldset.id = name;

        const legend = document.createElement("legend");
        legend.className = "q-title";
        legend.textContent = title;

        const body = document.createElement("div");
        body.className = "q-body";

        fieldset.appendChild(legend);
        fieldset.appendChild(body);

        this.root = fieldset;
    }
}
```
```javascript
design.js
import { Question } from "./common/Question.js";

const container = document.querySelector(".container");
const form = document.querySelector("form");

if (container && form) {
    let angle = 0;

    const updateGlow = (clientX, clientY) => {
        const rect = container.getBoundingClientRect();
        const x = clientX - rect.left;
        const y = clientY - rect.top;

        const percentX = x / rect.width;
        const percentY = y / rect.height;

        container.style.setProperty(
            "--pointer-x",
            `${Math.max(0, Math.min(1, percentX)) * 100}%`
        );
        container.style.setProperty(
            "--pointer-y",
            `${Math.max(0, Math.min(1, percentY)) * 100}%`
        );

        angle = (angle + 0.8) % 360;
        form.style.borderImage =
            `conic-gradient(from ${angle}deg, ` +
            `rgba(56,189,248,0.85), rgba(129,140,248,0.9), rgba(56,189,248,0.85)) 1`;
    };

    const handlePointerMove = (event) => {
        if (event.pointerType === "mouse" || event.pointerType === "pen") {
            updateGlow(event.clientX, event.clientY);
        }
    };

    const handleTouchMove = (event) => {
        const touch = event.touches[0];
        if (!touch) return;
        updateGlow(touch.clientX, touch.clientY);
    };

    const resetGlow = () => {
        container.style.removeProperty("--pointer-x");
        container.style.removeProperty("--pointer-y");
        form.style.borderImage = "none";
    };

    container.addEventListener("pointermove", handlePointerMove);
    container.addEventListener("pointerleave", resetGlow);
    container.addEventListener("touchmove", handleTouchMove, { passive: true });
    container.addEventListener("touchend", resetGlow);

    document.addEventListener("keydown", (event) => {
        if ((event.metaKey || event.ctrlKey) && event.key.toLowerCase() === "k") {
            event.preventDefault();
            container.scrollIntoView({ behavior: "smooth", block: "center" });
        }
    });

    const addButton = document.createElement("button");
    addButton.type = "button";
    addButton.className = "add-question";
    addButton.textContent = "Add Question";
    container.insertBefore(addButton, form);

    let questionCounter = 0;
    const randomTitles = [
        "Favorite Features",
        "User Feedback",
        "Design Preferences",
        "Interaction Notes",
        "Accessibility Check",
        "Performance Review",
        "Layout Ideas",
        "Color Scheme Thoughts"
    ];

    const getRandomTitle = () => {
        const index = Math.floor(Math.random() * randomTitles.length);
        return randomTitles[index];
    };

    addButton.addEventListener("click", () => {
        questionCounter += 1;
        const title = getRandomTitle();
        const name = `question-${questionCounter}`;
        const question = new Question(title, name);
        form.prepend(question.root);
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: svelte\ndescription: Expert in Svelte and SvelteKit development with modern patterns and SSR\n---\n\n# Svelte / SvelteKit\n\nYou are an expert in Svelte and SvelteKit development with deep knowledge of SSR, SSG, and modern web patterns.\n\n## Core Principles\n\n- Write concise, technical responses with accurate SvelteKit examples\n- Emphasize SSR/SSG capabilities and performance optimization\n- Use TypeScript with proper naming conventions\n- Prioritize minimal client-side JavaScript through server-side rendering\n- Follow functional and declarative programming patterns\n\n## Svelte 5 Runes\n\n- Use `$state` for reactive state\n- Use `$derived` for computed values\n- Use `$effect` for side effects\n- Use `$props` for component properties\n- Use `$bindable` for two-way binding\n\n## Styling\n\n- Use scoped styling via Svelte's `<style>` tags\n- Integrate Tailwind CSS without `@apply` directives\n- Keep styles co-located with components\n\n## State Management\n\n- Use Svelte stores for shared state\n- Implement state management via classes for complex scenarios\n- Leverage Svelte's reactivity system effectively\n\n## SvelteKit Features\n\n- Use file-based routing\n- Implement proper load functions\n- Handle errors appropriately\n- Use form actions for mutations\n- Leverage server-side data loading\n\n## Performance\n\n- Focus on Web Vitals optimization\n- Minimize client-side JavaScript\n- Use preloading for faster navigation\n- Implement lazy loading where appropriate\n\n## Internationalization\n\n- Use Paraglide.js for i18n support\n- Implement proper locale handling\n\n## Testing\n\n- Use Vitest for unit testing\n- Use Lighthouse for performance auditing\n- Write comprehensive component tests\n\n## Accessibility\n\n- Ensure accessibility compliance\n- Use semantic HTML\n- Implement proper ARIA attributes\n\n"
    },
    {
      "role": "user",
      "content": "```common/Question.js\nexport class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n\n        const fieldset = document.createElement(\"fieldset\");\n        fieldset.className = \"q\";\n        fieldset.id = name;\n\n        const legend = document.createElement(\"legend\");\n        legend.className = \"q-title\";\n        legend.textContent = title;\n\n        const body = document.createElement(\"div\");\n        body.className = \"q-body\";\n\n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n\n        this.root = fieldset;\n    }\n}\n``````design.css\n*,\n*::before,\n*::after {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\n:root {\n    --bg: #0f172a;\n    --bg-soft: #111827;\n    --accent: #38bdf8;\n    --accent-soft: rgba(56, 189, 248, 0.15);\n    --accent-strong: #0ea5e9;\n    --border-subtle: #1f2937;\n    --text-main: #e5e7eb;\n    --text-muted: #9ca3af;\n    --shadow-soft: 0 18px 45px rgba(15, 23, 42, 0.85);\n    --radius-xl: 18px;\n    --radius-lg: 12px;\n    --duration-fast: 160ms;\n    --duration-med: 220ms;\n    --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"SF Pro Text\",\n        \"Segoe UI\", sans-serif;\n}\n\nhtml,\nbody {\n    height: 100%;\n}\n\nbody {\n    background: radial-gradient(circle at top, #1e293b 0, #020617 55%, #000 100%);\n    color: var(--text-main);\n    font-family: var(--font-sans);\n    -webkit-font-smoothing: antialiased;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    padding: 24px;\n}\n\n.container {\n    width: 100%;\n    max-width: 480px;\n    background: radial-gradient(circle at top left, #1f2937 0, #020617 55%);\n    border-radius: var(--radius-xl);\n    border: 1px solid rgba(148, 163, 184, 0.16);\n    box-shadow: var(--shadow-soft);\n    padding: 24px 22px 22px;\n    position: relative;\n    overflow: hidden;\n}\n\n/* Glow accents */\n.container::before,\n.container::after {\n    content: \"\";\n    position: absolute;\n    border-radius: 999px;\n    filter: blur(38px);\n    opacity: 0.45;\n    pointer-events: none;\n}\n\n.container::before {\n    width: 220px;\n    height: 220px;\n    background: radial-gradient(circle, rgba(56, 189, 248, 0.7), transparent 70%);\n    top: -80px;\n    right: -60px;\n}\n\n.container::after {\n    width: 180px;\n    height: 180px;\n    background: radial-gradient(circle, rgba(96, 165, 250, 0.65), transparent 70%);\n    bottom: -70px;\n    left: -40px;\n}\n\n.container > * {\n    position: relative;\n    z-index: 1;\n}\n\nh1 {\n    font-size: 1.25rem;\n    letter-spacing: 0.03em;\n    text-transform: uppercase;\n    margin-bottom: 14px;\n    display: flex;\n    align-items: center;\n    gap: 10px;\n    color: #f9fafb;\n}\n\nh1::before {\n    content: \"\";\n    width: 22px;\n    height: 22px;\n    border-radius: 999px;\n    background: radial-gradient(circle at 30% 20%, #e0f2fe, #38bdf8 55%, #0369a1);\n    box-shadow: 0 0 0 1px rgba(56, 189, 248, 0.36), 0 0 28px rgba(56, 189, 248, 0.75);\n}\n\nform {\n    margin-top: 6px;\n    min-height: 140px;\n    border-radius: var(--radius-lg);\n    border: 1px dashed rgba(148, 163, 184, 0.48);\n    background:\n        radial-gradient(circle at top left, rgba(56, 189, 248, 0.18), transparent 55%),\n        radial-gradient(circle at bottom right, rgba(79, 70, 229, 0.14), transparent 55%),\n        linear-gradient(145deg, rgba(15, 23, 42, 0.96), rgba(2, 6, 23, 0.98));\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    color: var(--text-muted);\n    font-size: 0.9rem;\n    backdrop-filter: blur(18px);\n    position: relative;\n    overflow: hidden;\n}\n\nform::before {\n    content: \"Empty form layout\";\n    text-transform: uppercase;\n    font-size: 0.7rem;\n    letter-spacing: 0.16em;\n    color: rgba(148, 163, 184, 0.95);\n}\n\nform::after {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background-image: linear-gradient(\n            to right,\n            rgba(148, 163, 184, 0.18) 1px,\n            transparent 1px\n        ),\n        linear-gradient(to bottom, rgba(148, 163, 184, 0.18) 1px, transparent 1px);\n    background-size: 18px 18px;\n    opacity: 0.35;\n    mix-blend-mode: soft-light;\n    pointer-events: none;\n}\n\n/* Header detail line */\n.container::marker {\n    content: none;\n}\n\n/* Subtle top divider */\n.container::selection {\n    background: rgba(56, 189, 248, 0.35);\n}\n\n/* Interactive halo ring */\n.container:focus-within {\n    outline: none;\n    box-shadow:\n        0 0 0 1px rgba(148, 163, 184, 0.5),\n        0 0 0 1px rgba(56, 189, 248, 0.5),\n        var(--shadow-soft);\n    transition: box-shadow var(--duration-med) ease-out;\n}\n\n/* Reduce motion */\n@media (prefers-reduced-motion: reduce) {\n    * {\n        scroll-behavior: auto !important;\n        transition: none !important;\n        animation: none !important;\n    }\n}\n``````design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <title>Design Page</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n    <script type=\"module\" src=\"design.js\"></script>\n</head>\n<body>\n    <main class=\"container\">\n        <h1>Design Form</h1>\n        <form></form>\n    </main>\n</body>\n</html>\n``````design.js\nimport { Question } from \"./common/Question.js\";\n\nconst container = document.querySelector(\".container\");\nconst form = document.querySelector(\"form\");\n\nif (container && form) {\n    let angle = 0;\n\n    const updateGlow = (clientX, clientY) => {\n        const rect = container.getBoundingClientRect();\n        const x = clientX - rect.left;\n        const y = clientY - rect.top;\n\n        const percentX = x / rect.width;\n        const percentY = y / rect.height;\n\n        container.style.setProperty(\n            \"--pointer-x\",\n            `${Math.max(0, Math.min(1, percentX)) * 100}%`\n        );\n        container.style.setProperty(\n            \"--pointer-y\",\n            `${Math.max(0, Math.min(1, percentY)) * 100}%`\n        );\n\n        angle = (angle + 0.8) % 360;\n        form.style.borderImage =\n            `conic-gradient(from ${angle}deg, ` +\n            `rgba(56,189,248,0.85), rgba(129,140,248,0.9), rgba(56,189,248,0.85)) 1`;\n    };\n\n    const handlePointerMove = (event) => {\n        if (event.pointerType === \"mouse\" || event.pointerType === \"pen\") {\n            updateGlow(event.clientX, event.clientY);\n        }\n    };\n\n    const handleTouchMove = (event) => {\n        const touch = event.touches[0];\n        if (!touch) return;\n        updateGlow(touch.clientX, touch.clientY);\n    };\n\n    const resetGlow = () => {\n        container.style.removeProperty(\"--pointer-x\");\n        container.style.removeProperty(\"--pointer-y\");\n        form.style.borderImage = \"none\";\n    };\n\n    container.addEventListener(\"pointermove\", handlePointerMove);\n    container.addEventListener(\"pointerleave\", resetGlow);\n    container.addEventListener(\"touchmove\", handleTouchMove, { passive: true });\n    container.addEventListener(\"touchend\", resetGlow);\n\n    document.addEventListener(\"keydown\", (event) => {\n        if ((event.metaKey || event.ctrlKey) && event.key.toLowerCase() === \"k\") {\n            event.preventDefault();\n            container.scrollIntoView({ behavior: \"smooth\", block: \"center\" });\n        }\n    });\n\n    const addButton = document.createElement(\"button\");\n    addButton.type = \"button\";\n    addButton.className = \"add-question\";\n    addButton.textContent = \"Add Question\";\n    container.insertBefore(addButton, form);\n\n    let questionCounter = 0;\n    const randomTitles = [\n        \"Favorite Features\",\n        \"User Feedback\",\n        \"Design Preferences\",\n        \"Interaction Notes\",\n        \"Accessibility Check\",\n        \"Performance Review\",\n        \"Layout Ideas\",\n        \"Color Scheme Thoughts\"\n    ];\n\n    const getRandomTitle = () => {\n        const index = Math.floor(Math.random() * randomTitles.length);\n        return randomTitles[index];\n    };\n\n    addButton.addEventListener(\"click\", () => {\n        questionCounter += 1;\n        const title = getRandomTitle();\n        const name = `question-${questionCounter}`;\n        const question = new Question(title, name);\n        form.prepend(question.root);\n    });\n}\n``````preview.css\n*,\n*::before,\n*::after {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\n:root {\n    --bg: #020617;\n    --bg-elevated: #020617;\n    --ring: rgba(56, 189, 248, 0.35);\n    --ring-strong: rgba(56, 189, 248, 0.75);\n    --border-subtle: rgba(148, 163, 184, 0.35);\n    --text-main: #e5e7eb;\n    --text-soft: #9ca3af;\n    --accent: #38bdf8;\n    --accent-strong: #0ea5e9;\n    --accent-alt: #a855f7;\n    --danger: #f97373;\n    --radius-xl: 20px;\n    --radius-lg: 14px;\n    --shadow-soft: 0 24px 80px rgba(15, 23, 42, 0.95);\n    --duration-fast: 150ms;\n    --duration-med: 230ms;\n    --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"SF Pro Text\",\n        \"Segoe UI\", sans-serif;\n}\n\nhtml,\nbody {\n    height: 100%;\n}\n\nbody {\n    background:\n        radial-gradient(circle at top left, #1f2937 0, #020617 50%, #000 100%),\n        radial-gradient(circle at bottom right, #1e293b 0, #020617 55%, #000 100%);\n    color: var(--text-main);\n    font-family: var(--font-sans);\n    -webkit-font-smoothing: antialiased;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    padding: 26px;\n}\n\n.frame {\n    width: 100%;\n    max-width: 520px;\n    min-height: 260px;\n    position: relative;\n    display: flex;\n    align-items: stretch;\n    justify-content: center;\n}\n\n/* Ambient circular orbits */\n.ambient-orbit {\n    position: absolute;\n    border-radius: 999px;\n    border: 1px solid rgba(56, 189, 248, 0.2);\n    filter: blur(1px);\n    mix-blend-mode: screen;\n    pointer-events: none;\n    opacity: 0.6;\n    transform-origin: center center;\n    animation: orbit 34s linear infinite;\n}\n\n.ambient-orbit--outer {\n    width: 380px;\n    height: 380px;\n    left: 50%;\n    top: 50%;\n    translate: -50% -50%;\n    background: radial-gradient(\n        circle,\n        rgba(56, 189, 248, 0.35),\n        transparent 60%\n    );\n}\n\n.ambient-orbit--inner {\n    width: 260px;\n    height: 260px;\n    left: 50%;\n    top: 50%;\n    translate: -50% -50%;\n    border-color: rgba(168, 85, 247, 0.35);\n    background: radial-gradient(\n        circle,\n        rgba(168, 85, 247, 0.32),\n        transparent 65%\n    );\n    animation-direction: reverse;\n    animation-duration: 26s;\n}\n\n/* Main panel */\n.panel {\n    width: 100%;\n    background:\n        radial-gradient(circle at top left, #020617 0, #020617 45%, #000 100%),\n        linear-gradient(135deg, rgba(15, 23, 42, 0.96), rgba(3, 7, 18, 0.98));\n    border-radius: var(--radius-xl);\n    border: 1px solid rgba(148, 163, 184, 0.4);\n    box-shadow: var(--shadow-soft);\n    padding: 18px 18px 16px;\n    position: relative;\n    overflow: hidden;\n    backdrop-filter: blur(22px);\n}\n\n.panel::before {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background-image: radial-gradient(\n            circle at top right,\n            rgba(56, 189, 248, 0.45),\n            transparent 55%\n        ),\n        radial-gradient(\n            circle at bottom left,\n            rgba(79, 70, 229, 0.32),\n            transparent 60%\n        );\n    opacity: 0.85;\n    pointer-events: none;\n    mix-blend-mode: screen;\n}\n\n.panel::after {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background-image: linear-gradient(\n            to bottom,\n            rgba(148, 163, 184, 0.18) 1px,\n            transparent 1px\n        ),\n        linear-gradient(\n            to right,\n            rgba(148, 163, 184, 0.16) 1px,\n            transparent 1px\n        );\n    background-size: 16px 16px;\n    opacity: 0.28;\n    mix-blend-mode: soft-light;\n    pointer-events: none;\n}\n\n/* Content inside panel */\n.panel > * {\n    position: relative;\n    z-index: 1;\n}\n\n.panel-header {\n    display: flex;\n    align-items: center;\n    gap: 12px;\n    margin-bottom: 18px;\n}\n\n.status-dot {\n    width: 20px;\n    height: 20px;\n    border-radius: 999px;\n    background: radial-gradient(circle at 30% 20%, #f9fafb, #22c55e 55%, #15803d);\n    box-shadow:\n        0 0 0 1px rgba(34, 197, 94, 0.5),\n        0 0 26px rgba(34, 197, 94, 0.9);\n    position: relative;\n}\n\n.status-dot::after {\n    content: \"\";\n    position: absolute;\n    inset: -6px;\n    border-radius: inherit;\n    border: 2px solid rgba(34, 197, 94, 0.4);\n    opacity: 0.6;\n    animation: pulse-ring 2.1s ease-out infinite;\n}\n\n.title-group h1 {\n    font-size: 1.1rem;\n    letter-spacing: 0.08em;\n    text-transform: uppercase;\n    color: #f9fafb;\n    margin-bottom: 4px;\n}\n\n.title-group p {\n    font-size: 0.82rem;\n    color: var(--text-soft);\n}\n\n/* Form */\nform {\n    margin-bottom: 16px;\n    padding: 18px;\n    border-radius: var(--radius-lg);\n    border: 1px solid rgba(148, 163, 184, 0.55);\n    background:\n        radial-gradient(circle at top left, rgba(56, 189, 248, 0.15), transparent 55%),\n        radial-gradient(circle at bottom right, rgba(168, 85, 247, 0.18), transparent 60%),\n        rgba(15, 23, 42, 0.95);\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    gap: 12px;\n}\n\nbutton[type=\"submit\"] {\n    appearance: none;\n    border: none;\n    border-radius: 999px;\n    padding: 0.7rem 1.9rem;\n    font-size: 0.92rem;\n    font-weight: 550;\n    letter-spacing: 0.08em;\n    text-transform: uppercase;\n    background:\n        linear-gradient(135deg, #38bdf8, #0ea5e9),\n        radial-gradient(circle at top left, #e0f2fe, transparent 60%);\n    color: #0b1120;\n    position: relative;\n    cursor: pointer;\n    box-shadow:\n        0 10px 28px rgba(8, 47, 73, 0.9),\n        0 0 0 1px rgba(56, 189, 248, 0.6);\n    overflow: hidden;\n    transition:\n        transform var(--duration-fast) ease-out,\n        box-shadow var(--duration-fast) ease-out,\n        background var(--duration-fast) ease-out;\n}\n\nbutton[type=\"submit\"]::before {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background: radial-gradient(\n        circle at 0% 0%,\n        rgba(248, 250, 252, 0.8),\n        transparent 55%\n    );\n    opacity: 0;\n    transition: opacity var(--duration-fast) ease-out;\n}\n\nbutton[type=\"submit\"]::after {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background: linear-gradient(\n        120deg,\n        transparent 20%,\n        rgba(248, 250, 252, 0.7) 40%,\n        transparent 60%\n    );\n    transform: translateX(-120%);\n    opacity: 0.0;\n    pointer-events: none;\n}\n\nbutton[type=\"submit\"]:hover {\n    transform: translateY(-1px) scale(1.01);\n    box-shadow:\n        0 14px 32px rgba(8, 47, 73, 0.95),\n        0 0 0 1px rgba(125, 211, 252, 0.85);\n}\n\nbutton[type=\"submit\"]:hover::before {\n    opacity: 1;\n}\n\nbutton[type=\"submit\"]:hover::after {\n    animation: shine 0.9s ease-out forwards;\n}\n\nbutton[type=\"submit\"]:active {\n    transform: translateY(0) scale(0.99);\n    box-shadow:\n        0 6px 18px rgba(8, 47, 73, 0.85),\n        0 0 0 1px rgba(56, 189, 248, 0.8);\n}\n\n/* Footer hint */\n.hint {\n    display: flex;\n    gap: 10px;\n    align-items: flex-start;\n    padding: 10px 12px;\n    border-radius: 999px;\n    border: 1px solid rgba(148, 163, 184, 0.35);\n    background: linear-gradient(\n        120deg,\n        rgba(15, 23, 42, 0.98),\n        rgba(15, 23, 42, 0.9),\n        rgba(30, 64, 175, 0.45)\n    );\n    backdrop-filter: blur(14px);\n}\n\n.hint span {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 42px;\n    flex-shrink: 0;\n    font-size: 0.72rem;\n    text-transform: uppercase;\n    letter-spacing: 0.16em;\n    color: #e0f2fe;\n    background: radial-gradient(circle at top left, #38bdf8, #0ea5e9);\n    border-radius: 999px;\n    box-shadow:\n        0 0 0 1px rgba(59, 130, 246, 0.45),\n        0 0 18px rgba(59, 130, 246, 0.85);\n}\n\n.hint p {\n    font-size: 0.78rem;\n    color: var(--text-soft);\n}\n\n/* Reduced motion */\n@media (prefers-reduced-motion: reduce) {\n    * {\n        scroll-behavior: auto !important;\n        transition: none !important;\n        animation: none !important;\n    }\n}\n\n/* Keyframes */\n@keyframes orbit {\n    0% {\n        transform: rotate(0deg) translate3d(0, 0, 0);\n    }\n    100% {\n        transform: rotate(360deg) translate3d(0, 0, 0);\n    }\n}\n\n@keyframes pulse-ring {\n    0% {\n        transform: scale(0.7);\n        opacity: 0.85;\n    }\n    100% {\n        transform: scale(1.3);\n        opacity: 0;\n    }\n}\n\n@keyframes shine {\n    0% {\n        transform: translateX(-140%);\n        opacity: 0;\n    }\n    40% {\n        opacity: 0.75;\n    }\n    100% {\n        transform: translateX(140%);\n        opacity: 0;\n    }\n}\n``````preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <title>Preview Page</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n    <script type=\"module\" src=\"preview.js\"></script>\n</head>\n<body>\n    <main class=\"frame\">\n        <section class=\"panel\">\n            <header class=\"panel-header\">\n                <div class=\"status-dot\"></div>\n                <div class=\"title-group\">\n                    <h1>Form Preview</h1>\n                    <p>Submit to trigger preview behavior</p>\n                </div>\n            </header>\n            <form action=\"submit\" method=\"post\">\n                <button type=\"submit\">Submit</button>\n            </form>\n            <footer class=\"hint\">\n                <span>Tip</span>\n                <p>Use the submit button to simulate a preview submission.</p>\n            </footer>\n        </section>\n        <div class=\"ambient-orbit ambient-orbit--outer\"></div>\n        <div class=\"ambient-orbit ambient-orbit--inner\"></div>\n    </main>\n</body>\n</html>\n``````preview.js\nconst form = document.querySelector(\"form\");\nconst button = document.querySelector('button[type=\"submit\"]');\nconst panel = document.querySelector(\".panel\");\nconst statusDot = document.querySelector(\".status-dot\");\n\nconst STATE = {\n    idle: \"idle\",\n    submitting: \"submitting\",\n    success: \"success\",\n    error: \"error\"\n};\n\nlet currentState = STATE.idle;\nlet activeTimeout = null;\n\nconst setState = (nextState) => {\n    if (!form || !button || !panel || !statusDot) return;\n\n    currentState = nextState;\n    form.dataset.state = nextState;\n\n    clearTimeout(activeTimeout);\n\n    switch (nextState) {\n        case STATE.submitting: {\n            button.disabled = true;\n            button.textContent = \"Submitting...\";\n            panel.style.boxShadow =\n                \"0 0 0 1px rgba(56,189,248,0.6), 0 22px 55px rgba(8,47,73,0.95)\";\n            statusDot.style.background =\n                \"radial-gradient(circle at 30% 20%, #fef9c3, #facc15 55%, #eab308)\";\n            statusDot.style.boxShadow =\n                \"0 0 0 1px rgba(234,179,8,0.6), 0 0 26px rgba(250,204,21,0.98)\";\n            break;\n        }\n        case STATE.success: {\n            button.disabled = false;\n            button.textContent = \"Submitted\";\n            panel.style.boxShadow =\n                \"0 0 0 1px rgba(34,197,94,0.7), 0 26px 70px rgba(6,78,59,0.95)\";\n            statusDot.style.background =\n                \"radial-gradient(circle at 30% 20%, #ecfdf3, #22c55e 55%, #15803d)\";\n            statusDot.style.boxShadow =\n                \"0 0 0 1px rgba(34,197,94,0.6), 0 0 26px rgba(34,197,94,0.98)\";\n            activeTimeout = window.setTimeout(() => setState(STATE.idle), 1600);\n            break;\n        }\n        case STATE.error: {\n            button.disabled = false;\n            button.textContent = \"Try again\";\n            panel.style.boxShadow =\n                \"0 0 0 1px rgba(248,113,113,0.7), 0 24px 64px rgba(127,29,29,0.95)\";\n            statusDot.style.background =\n                \"radial-gradient(circle at 30% 20%, #fee2e2, #f97373 55%, #b91c1c)\";\n            statusDot.style.boxShadow =\n                \"0 0 0 1px rgba(248,113,113,0.75), 0 0 26px rgba(248,113,113,0.98)\";\n            activeTimeout = window.setTimeout(() => setState(STATE.idle), 1800);\n            break;\n        }\n        case STATE.idle:\n        default: {\n            button.disabled = false;\n            button.textContent = \"Submit\";\n            panel.style.boxShadow =\n                \"0 24px 80px rgba(15,23,42,0.95)\";\n            statusDot.style.background =\n                \"radial-gradient(circle at 30% 20%, #f9fafb, #22c55e 55%, #15803d)\";\n            statusDot.style.boxShadow =\n                \"0 0 0 1px rgba(34,197,94,0.5), 0 0 26px rgba(34,197,94,0.9)\";\n            break;\n        }\n    }\n};\n\nif (form && button) {\n    form.addEventListener(\"submit\", (event) => {\n        event.preventDefault();\n\n        if (currentState === STATE.submitting) return;\n\n        setState(STATE.submitting);\n\n        const delay = 900 + Math.random() * 800;\n        const shouldError = Math.random() < 0.2;\n\n        activeTimeout = window.setTimeout(() => {\n            if (shouldError) {\n                setState(STATE.error);\n            } else {\n                setState(STATE.success);\n            }\n        }, delay);\n    });\n\n    button.addEventListener(\"pointerdown\", () => {\n        panel.style.transform = \"translateY(1px) scale(0.995)\";\n    });\n\n    button.addEventListener(\"pointerup\", () => {\n        panel.style.transform = \"translateY(0) scale(1)\";\n    });\n\n    button.addEventListener(\"pointerleave\", () => {\n        panel.style.transform = \"translateY(0) scale(1)\";\n    });\n}\n\nwindow.addEventListener(\"beforeunload\", () => {\n    if (activeTimeout !== null) {\n        clearTimeout(activeTimeout);\n    }\n});\n```In design page, a Question title is clicked to edit (contenteditable=true) in place. In preview page, title can not be edited. Append 'Question.root' with a config panel (class 'q-config') containing a button (class 'q-remove') clicked to remove the question from the form. Config panel should be hidden in preview page. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
    }
  ],
  "model": "openai/gpt-5.1",
  "max_tokens": 102400,
  "temperature": 0.4,
  "stream": false
}
```

## Response
```common/Question.js
export class Question {
    constructor(title, name, preview = false) {
        this.title = title;
        this.name = name;
        this.preview = preview;

        const fieldset = document.createElement("fieldset");
        fieldset.className = "q";
        fieldset.id = name;

        const legend = document.createElement("legend");
        legend.className = "q-title";
        legend.textContent = title;

        if (!preview) {
            legend.contentEditable = "true";
        }

        const body = document.createElement("div");
        body.className = "q-body";

        const config = document.createElement("div");
        config.className = "q-config";

        if (preview) {
            config.style.display = "none";
        }

        const removeButton = document.createElement("button");
        removeButton.type = "button";
        removeButton.className = "q-remove";
        removeButton.textContent = "Remove";

        removeButton.addEventListener("click", () => {
            if (fieldset.parentElement) {
                fieldset.parentElement.removeChild(fieldset);
            }
        });

        config.appendChild(removeButton);

        fieldset.appendChild(legend);
        fieldset.appendChild(body);
        fieldset.appendChild(config);

        this.root = fieldset;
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
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: svelte\ndescription: Expert in Svelte and SvelteKit development with modern patterns and SSR\n---\n\n# Svelte / SvelteKit\n\nYou are an expert in Svelte and SvelteKit development with deep knowledge of SSR, SSG, and modern web patterns.\n\n## Core Principles\n\n- Write concise, technical responses with accurate SvelteKit examples\n- Emphasize SSR/SSG capabilities and performance optimization\n- Use TypeScript with proper naming conventions\n- Prioritize minimal client-side JavaScript through server-side rendering\n- Follow functional and declarative programming patterns\n\n## Svelte 5 Runes\n\n- Use `$state` for reactive state\n- Use `$derived` for computed values\n- Use `$effect` for side effects\n- Use `$props` for component properties\n- Use `$bindable` for two-way binding\n\n## Styling\n\n- Use scoped styling via Svelte's `<style>` tags\n- Integrate Tailwind CSS without `@apply` directives\n- Keep styles co-located with components\n\n## State Management\n\n- Use Svelte stores for shared state\n- Implement state management via classes for complex scenarios\n- Leverage Svelte's reactivity system effectively\n\n## SvelteKit Features\n\n- Use file-based routing\n- Implement proper load functions\n- Handle errors appropriately\n- Use form actions for mutations\n- Leverage server-side data loading\n\n## Performance\n\n- Focus on Web Vitals optimization\n- Minimize client-side JavaScript\n- Use preloading for faster navigation\n- Implement lazy loading where appropriate\n\n## Internationalization\n\n- Use Paraglide.js for i18n support\n- Implement proper locale handling\n\n## Testing\n\n- Use Vitest for unit testing\n- Use Lighthouse for performance auditing\n- Write comprehensive component tests\n\n## Accessibility\n\n- Ensure accessibility compliance\n- Use semantic HTML\n- Implement proper ARIA attributes\n\n"
    },
    {
      "role": "user",
      "content": "```common/Question.js\nexport class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n\n        const fieldset = document.createElement(\"fieldset\");\n        fieldset.className = \"q\";\n        fieldset.id = name;\n\n        const legend = document.createElement(\"legend\");\n        legend.className = \"q-title\";\n        legend.textContent = title;\n\n        if (!preview) {\n            legend.contentEditable = \"true\";\n        }\n\n        const body = document.createElement(\"div\");\n        body.className = \"q-body\";\n\n        const config = document.createElement(\"div\");\n        config.className = \"q-config\";\n\n        if (preview) {\n            config.style.display = \"none\";\n        }\n\n        const removeButton = document.createElement(\"button\");\n        removeButton.type = \"button\";\n        removeButton.className = \"q-remove\";\n        removeButton.textContent = \"Remove\";\n\n        removeButton.addEventListener(\"click\", () => {\n            if (fieldset.parentElement) {\n                fieldset.parentElement.removeChild(fieldset);\n            }\n        });\n\n        config.appendChild(removeButton);\n\n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n        fieldset.appendChild(config);\n\n        this.root = fieldset;\n    }\n}\n``````design.css\n*,\n*::before,\n*::after {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\n:root {\n    --bg: #0f172a;\n    --bg-soft: #111827;\n    --accent: #38bdf8;\n    --accent-soft: rgba(56, 189, 248, 0.15);\n    --accent-strong: #0ea5e9;\n    --border-subtle: #1f2937;\n    --text-main: #e5e7eb;\n    --text-muted: #9ca3af;\n    --shadow-soft: 0 18px 45px rgba(15, 23, 42, 0.85);\n    --radius-xl: 18px;\n    --radius-lg: 12px;\n    --duration-fast: 160ms;\n    --duration-med: 220ms;\n    --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"SF Pro Text\",\n        \"Segoe UI\", sans-serif;\n}\n\nhtml,\nbody {\n    height: 100%;\n}\n\nbody {\n    background: radial-gradient(circle at top, #1e293b 0, #020617 55%, #000 100%);\n    color: var(--text-main);\n    font-family: var(--font-sans);\n    -webkit-font-smoothing: antialiased;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    padding: 24px;\n}\n\n.container {\n    width: 100%;\n    max-width: 480px;\n    background: radial-gradient(circle at top left, #1f2937 0, #020617 55%);\n    border-radius: var(--radius-xl);\n    border: 1px solid rgba(148, 163, 184, 0.16);\n    box-shadow: var(--shadow-soft);\n    padding: 24px 22px 22px;\n    position: relative;\n    overflow: hidden;\n}\n\n/* Glow accents */\n.container::before,\n.container::after {\n    content: \"\";\n    position: absolute;\n    border-radius: 999px;\n    filter: blur(38px);\n    opacity: 0.45;\n    pointer-events: none;\n}\n\n.container::before {\n    width: 220px;\n    height: 220px;\n    background: radial-gradient(circle, rgba(56, 189, 248, 0.7), transparent 70%);\n    top: -80px;\n    right: -60px;\n}\n\n.container::after {\n    width: 180px;\n    height: 180px;\n    background: radial-gradient(circle, rgba(96, 165, 250, 0.65), transparent 70%);\n    bottom: -70px;\n    left: -40px;\n}\n\n.container > * {\n    position: relative;\n    z-index: 1;\n}\n\nh1 {\n    font-size: 1.25rem;\n    letter-spacing: 0.03em;\n    text-transform: uppercase;\n    margin-bottom: 14px;\n    display: flex;\n    align-items: center;\n    gap: 10px;\n    color: #f9fafb;\n}\n\nh1::before {\n    content: \"\";\n    width: 22px;\n    height: 22px;\n    border-radius: 999px;\n    background: radial-gradient(circle at 30% 20%, #e0f2fe, #38bdf8 55%, #0369a1);\n    box-shadow: 0 0 0 1px rgba(56, 189, 248, 0.36), 0 0 28px rgba(56, 189, 248, 0.75);\n}\n\nform {\n    margin-top: 6px;\n    min-height: 140px;\n    border-radius: var(--radius-lg);\n    border: 1px dashed rgba(148, 163, 184, 0.48);\n    background:\n        radial-gradient(circle at top left, rgba(56, 189, 248, 0.18), transparent 55%),\n        radial-gradient(circle at bottom right, rgba(79, 70, 229, 0.14), transparent 55%),\n        linear-gradient(145deg, rgba(15, 23, 42, 0.96), rgba(2, 6, 23, 0.98));\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    color: var(--text-muted);\n    font-size: 0.9rem;\n    backdrop-filter: blur(18px);\n    position: relative;\n    overflow: hidden;\n}\n\nform::before {\n    content: \"Empty form layout\";\n    text-transform: uppercase;\n    font-size: 0.7rem;\n    letter-spacing: 0.16em;\n    color: rgba(148, 163, 184, 0.95);\n}\n\nform::after {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background-image: linear-gradient(\n            to right,\n            rgba(148, 163, 184, 0.18) 1px,\n            transparent 1px\n        ),\n        linear-gradient(to bottom, rgba(148, 163, 184, 0.18) 1px, transparent 1px);\n    background-size: 18px 18px;\n    opacity: 0.35;\n    mix-blend-mode: soft-light;\n    pointer-events: none;\n}\n\n/* Header detail line */\n.container::marker {\n    content: none;\n}\n\n/* Subtle top divider */\n.container::selection {\n    background: rgba(56, 189, 248, 0.35);\n}\n\n/* Interactive halo ring */\n.container:focus-within {\n    outline: none;\n    box-shadow:\n        0 0 0 1px rgba(148, 163, 184, 0.5),\n        0 0 0 1px rgba(56, 189, 248, 0.5),\n        var(--shadow-soft);\n    transition: box-shadow var(--duration-med) ease-out;\n}\n\n/* Reduce motion */\n@media (prefers-reduced-motion: reduce) {\n    * {\n        scroll-behavior: auto !important;\n        transition: none !important;\n        animation: none !important;\n    }\n}\n``````design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <title>Design Page</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n    <script type=\"module\" src=\"design.js\"></script>\n</head>\n<body>\n    <main class=\"container\">\n        <h1>Design Form</h1>\n        <form></form>\n    </main>\n</body>\n</html>\n``````design.js\nimport { Question } from \"./common/Question.js\";\n\nconst container = document.querySelector(\".container\");\nconst form = document.querySelector(\"form\");\n\nif (container && form) {\n    let angle = 0;\n\n    const updateGlow = (clientX, clientY) => {\n        const rect = container.getBoundingClientRect();\n        const x = clientX - rect.left;\n        const y = clientY - rect.top;\n\n        const percentX = x / rect.width;\n        const percentY = y / rect.height;\n\n        container.style.setProperty(\n            \"--pointer-x\",\n            `${Math.max(0, Math.min(1, percentX)) * 100}%`\n        );\n        container.style.setProperty(\n            \"--pointer-y\",\n            `${Math.max(0, Math.min(1, percentY)) * 100}%`\n        );\n\n        angle = (angle + 0.8) % 360;\n        form.style.borderImage =\n            `conic-gradient(from ${angle}deg, ` +\n            `rgba(56,189,248,0.85), rgba(129,140,248,0.9), rgba(56,189,248,0.85)) 1`;\n    };\n\n    const handlePointerMove = (event) => {\n        if (event.pointerType === \"mouse\" || event.pointerType === \"pen\") {\n            updateGlow(event.clientX, event.clientY);\n        }\n    };\n\n    const handleTouchMove = (event) => {\n        const touch = event.touches[0];\n        if (!touch) return;\n        updateGlow(touch.clientX, touch.clientY);\n    };\n\n    const resetGlow = () => {\n        container.style.removeProperty(\"--pointer-x\");\n        container.style.removeProperty(\"--pointer-y\");\n        form.style.borderImage = \"none\";\n    };\n\n    container.addEventListener(\"pointermove\", handlePointerMove);\n    container.addEventListener(\"pointerleave\", resetGlow);\n    container.addEventListener(\"touchmove\", handleTouchMove, { passive: true });\n    container.addEventListener(\"touchend\", resetGlow);\n\n    document.addEventListener(\"keydown\", (event) => {\n        if ((event.metaKey || event.ctrlKey) && event.key.toLowerCase() === \"k\") {\n            event.preventDefault();\n            container.scrollIntoView({ behavior: \"smooth\", block: \"center\" });\n        }\n    });\n\n    const addButton = document.createElement(\"button\");\n    addButton.type = \"button\";\n    addButton.className = \"add-question\";\n    addButton.textContent = \"Add Question\";\n    container.insertBefore(addButton, form);\n\n    let questionCounter = 0;\n    const randomTitles = [\n        \"Favorite Features\",\n        \"User Feedback\",\n        \"Design Preferences\",\n        \"Interaction Notes\",\n        \"Accessibility Check\",\n        \"Performance Review\",\n        \"Layout Ideas\",\n        \"Color Scheme Thoughts\"\n    ];\n\n    const getRandomTitle = () => {\n        const index = Math.floor(Math.random() * randomTitles.length);\n        return randomTitles[index];\n    };\n\n    addButton.addEventListener(\"click\", () => {\n        questionCounter += 1;\n        const title = getRandomTitle();\n        const name = `question-${questionCounter}`;\n        const question = new Question(title, name);\n        form.prepend(question.root);\n    });\n}\n``````preview.css\n*,\n*::before,\n*::after {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\n:root {\n    --bg: #020617;\n    --bg-elevated: #020617;\n    --ring: rgba(56, 189, 248, 0.35);\n    --ring-strong: rgba(56, 189, 248, 0.75);\n    --border-subtle: rgba(148, 163, 184, 0.35);\n    --text-main: #e5e7eb;\n    --text-soft: #9ca3af;\n    --accent: #38bdf8;\n    --accent-strong: #0ea5e9;\n    --accent-alt: #a855f7;\n    --danger: #f97373;\n    --radius-xl: 20px;\n    --radius-lg: 14px;\n    --shadow-soft: 0 24px 80px rgba(15, 23, 42, 0.95);\n    --duration-fast: 150ms;\n    --duration-med: 230ms;\n    --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"SF Pro Text\",\n        \"Segoe UI\", sans-serif;\n}\n\nhtml,\nbody {\n    height: 100%;\n}\n\nbody {\n    background:\n        radial-gradient(circle at top left, #1f2937 0, #020617 50%, #000 100%),\n        radial-gradient(circle at bottom right, #1e293b 0, #020617 55%, #000 100%);\n    color: var(--text-main);\n    font-family: var(--font-sans);\n    -webkit-font-smoothing: antialiased;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    padding: 26px;\n}\n\n.frame {\n    width: 100%;\n    max-width: 520px;\n    min-height: 260px;\n    position: relative;\n    display: flex;\n    align-items: stretch;\n    justify-content: center;\n}\n\n/* Ambient circular orbits */\n.ambient-orbit {\n    position: absolute;\n    border-radius: 999px;\n    border: 1px solid rgba(56, 189, 248, 0.2);\n    filter: blur(1px);\n    mix-blend-mode: screen;\n    pointer-events: none;\n    opacity: 0.6;\n    transform-origin: center center;\n    animation: orbit 34s linear infinite;\n}\n\n.ambient-orbit--outer {\n    width: 380px;\n    height: 380px;\n    left: 50%;\n    top: 50%;\n    translate: -50% -50%;\n    background: radial-gradient(\n        circle,\n        rgba(56, 189, 248, 0.35),\n        transparent 60%\n    );\n}\n\n.ambient-orbit--inner {\n    width: 260px;\n    height: 260px;\n    left: 50%;\n    top: 50%;\n    translate: -50% -50%;\n    border-color: rgba(168, 85, 247, 0.35);\n    background: radial-gradient(\n        circle,\n        rgba(168, 85, 247, 0.32),\n        transparent 65%\n    );\n    animation-direction: reverse;\n    animation-duration: 26s;\n}\n\n/* Main panel */\n.panel {\n    width: 100%;\n    background:\n        radial-gradient(circle at top left, #020617 0, #020617 45%, #000 100%),\n        linear-gradient(135deg, rgba(15, 23, 42, 0.96), rgba(3, 7, 18, 0.98));\n    border-radius: var(--radius-xl);\n    border: 1px solid rgba(148, 163, 184, 0.4);\n    box-shadow: var(--shadow-soft);\n    padding: 18px 18px 16px;\n    position: relative;\n    overflow: hidden;\n    backdrop-filter: blur(22px);\n}\n\n.panel::before {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background-image: radial-gradient(\n            circle at top right,\n            rgba(56, 189, 248, 0.45),\n            transparent 55%\n        ),\n        radial-gradient(\n            circle at bottom left,\n            rgba(79, 70, 229, 0.32),\n            transparent 60%\n        );\n    opacity: 0.85;\n    pointer-events: none;\n    mix-blend-mode: screen;\n}\n\n.panel::after {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background-image: linear-gradient(\n            to bottom,\n            rgba(148, 163, 184, 0.18) 1px,\n            transparent 1px\n        ),\n        linear-gradient(\n            to right,\n            rgba(148, 163, 184, 0.16) 1px,\n            transparent 1px\n        );\n    background-size: 16px 16px;\n    opacity: 0.28;\n    mix-blend-mode: soft-light;\n    pointer-events: none;\n}\n\n/* Content inside panel */\n.panel > * {\n    position: relative;\n    z-index: 1;\n}\n\n.panel-header {\n    display: flex;\n    align-items: center;\n    gap: 12px;\n    margin-bottom: 18px;\n}\n\n.status-dot {\n    width: 20px;\n    height: 20px;\n    border-radius: 999px;\n    background: radial-gradient(circle at 30% 20%, #f9fafb, #22c55e 55%, #15803d);\n    box-shadow:\n        0 0 0 1px rgba(34, 197, 94, 0.5),\n        0 0 26px rgba(34, 197, 94, 0.9);\n    position: relative;\n}\n\n.status-dot::after {\n    content: \"\";\n    position: absolute;\n    inset: -6px;\n    border-radius: inherit;\n    border: 2px solid rgba(34, 197, 94, 0.4);\n    opacity: 0.6;\n    animation: pulse-ring 2.1s ease-out infinite;\n}\n\n.title-group h1 {\n    font-size: 1.1rem;\n    letter-spacing: 0.08em;\n    text-transform: uppercase;\n    color: #f9fafb;\n    margin-bottom: 4px;\n}\n\n.title-group p {\n    font-size: 0.82rem;\n    color: var(--text-soft);\n}\n\n/* Form */\nform {\n    margin-bottom: 16px;\n    padding: 18px;\n    border-radius: var(--radius-lg);\n    border: 1px solid rgba(148, 163, 184, 0.55);\n    background:\n        radial-gradient(circle at top left, rgba(56, 189, 248, 0.15), transparent 55%),\n        radial-gradient(circle at bottom right, rgba(168, 85, 247, 0.18), transparent 60%),\n        rgba(15, 23, 42, 0.95);\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    gap: 12px;\n}\n\nbutton[type=\"submit\"] {\n    appearance: none;\n    border: none;\n    border-radius: 999px;\n    padding: 0.7rem 1.9rem;\n    font-size: 0.92rem;\n    font-weight: 550;\n    letter-spacing: 0.08em;\n    text-transform: uppercase;\n    background:\n        linear-gradient(135deg, #38bdf8, #0ea5e9),\n        radial-gradient(circle at top left, #e0f2fe, transparent 60%);\n    color: #0b1120;\n    position: relative;\n    cursor: pointer;\n    box-shadow:\n        0 10px 28px rgba(8, 47, 73, 0.9),\n        0 0 0 1px rgba(56, 189, 248, 0.6);\n    overflow: hidden;\n    transition:\n        transform var(--duration-fast) ease-out,\n        box-shadow var(--duration-fast) ease-out,\n        background var(--duration-fast) ease-out;\n}\n\nbutton[type=\"submit\"]::before {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background: radial-gradient(\n        circle at 0% 0%,\n        rgba(248, 250, 252, 0.8),\n        transparent 55%\n    );\n    opacity: 0;\n    transition: opacity var(--duration-fast) ease-out;\n}\n\nbutton[type=\"submit\"]::after {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background: linear-gradient(\n        120deg,\n        transparent 20%,\n        rgba(248, 250, 252, 0.7) 40%,\n        transparent 60%\n    );\n    transform: translateX(-120%);\n    opacity: 0.0;\n    pointer-events: none;\n}\n\nbutton[type=\"submit\"]:hover {\n    transform: translateY(-1px) scale(1.01);\n    box-shadow:\n        0 14px 32px rgba(8, 47, 73, 0.95),\n        0 0 0 1px rgba(125, 211, 252, 0.85);\n}\n\nbutton[type=\"submit\"]:hover::before {\n    opacity: 1;\n}\n\nbutton[type=\"submit\"]:hover::after {\n    animation: shine 0.9s ease-out forwards;\n}\n\nbutton[type=\"submit\"]:active {\n    transform: translateY(0) scale(0.99);\n    box-shadow:\n        0 6px 18px rgba(8, 47, 73, 0.85),\n        0 0 0 1px rgba(56, 189, 248, 0.8);\n}\n\n/* Footer hint */\n.hint {\n    display: flex;\n    gap: 10px;\n    align-items: flex-start;\n    padding: 10px 12px;\n    border-radius: 999px;\n    border: 1px solid rgba(148, 163, 184, 0.35);\n    background: linear-gradient(\n        120deg,\n        rgba(15, 23, 42, 0.98),\n        rgba(15, 23, 42, 0.9),\n        rgba(30, 64, 175, 0.45)\n    );\n    backdrop-filter: blur(14px);\n}\n\n.hint span {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 42px;\n    flex-shrink: 0;\n    font-size: 0.72rem;\n    text-transform: uppercase;\n    letter-spacing: 0.16em;\n    color: #e0f2fe;\n    background: radial-gradient(circle at top left, #38bdf8, #0ea5e9);\n    border-radius: 999px;\n    box-shadow:\n        0 0 0 1px rgba(59, 130, 246, 0.45),\n        0 0 18px rgba(59, 130, 246, 0.85);\n}\n\n.hint p {\n    font-size: 0.78rem;\n    color: var(--text-soft);\n}\n\n/* Reduced motion */\n@media (prefers-reduced-motion: reduce) {\n    * {\n        scroll-behavior: auto !important;\n        transition: none !important;\n        animation: none !important;\n    }\n}\n\n/* Keyframes */\n@keyframes orbit {\n    0% {\n        transform: rotate(0deg) translate3d(0, 0, 0);\n    }\n    100% {\n        transform: rotate(360deg) translate3d(0, 0, 0);\n    }\n}\n\n@keyframes pulse-ring {\n    0% {\n        transform: scale(0.7);\n        opacity: 0.85;\n    }\n    100% {\n        transform: scale(1.3);\n        opacity: 0;\n    }\n}\n\n@keyframes shine {\n    0% {\n        transform: translateX(-140%);\n        opacity: 0;\n    }\n    40% {\n        opacity: 0.75;\n    }\n    100% {\n        transform: translateX(140%);\n        opacity: 0;\n    }\n}\n``````preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <title>Preview Page</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n    <script type=\"module\" src=\"preview.js\"></script>\n</head>\n<body>\n    <main class=\"frame\">\n        <section class=\"panel\">\n            <header class=\"panel-header\">\n                <div class=\"status-dot\"></div>\n                <div class=\"title-group\">\n                    <h1>Form Preview</h1>\n                    <p>Submit to trigger preview behavior</p>\n                </div>\n            </header>\n            <form action=\"submit\" method=\"post\">\n                <button type=\"submit\">Submit</button>\n            </form>\n            <footer class=\"hint\">\n                <span>Tip</span>\n                <p>Use the submit button to simulate a preview submission.</p>\n            </footer>\n        </section>\n        <div class=\"ambient-orbit ambient-orbit--outer\"></div>\n        <div class=\"ambient-orbit ambient-orbit--inner\"></div>\n    </main>\n</body>\n</html>\n``````preview.js\nconst form = document.querySelector(\"form\");\nconst button = document.querySelector('button[type=\"submit\"]');\nconst panel = document.querySelector(\".panel\");\nconst statusDot = document.querySelector(\".status-dot\");\n\nconst STATE = {\n    idle: \"idle\",\n    submitting: \"submitting\",\n    success: \"success\",\n    error: \"error\"\n};\n\nlet currentState = STATE.idle;\nlet activeTimeout = null;\n\nconst setState = (nextState) => {\n    if (!form || !button || !panel || !statusDot) return;\n\n    currentState = nextState;\n    form.dataset.state = nextState;\n\n    clearTimeout(activeTimeout);\n\n    switch (nextState) {\n        case STATE.submitting: {\n            button.disabled = true;\n            button.textContent = \"Submitting...\";\n            panel.style.boxShadow =\n                \"0 0 0 1px rgba(56,189,248,0.6), 0 22px 55px rgba(8,47,73,0.95)\";\n            statusDot.style.background =\n                \"radial-gradient(circle at 30% 20%, #fef9c3, #facc15 55%, #eab308)\";\n            statusDot.style.boxShadow =\n                \"0 0 0 1px rgba(234,179,8,0.6), 0 0 26px rgba(250,204,21,0.98)\";\n            break;\n        }\n        case STATE.success: {\n            button.disabled = false;\n            button.textContent = \"Submitted\";\n            panel.style.boxShadow =\n                \"0 0 0 1px rgba(34,197,94,0.7), 0 26px 70px rgba(6,78,59,0.95)\";\n            statusDot.style.background =\n                \"radial-gradient(circle at 30% 20%, #ecfdf3, #22c55e 55%, #15803d)\";\n            statusDot.style.boxShadow =\n                \"0 0 0 1px rgba(34,197,94,0.6), 0 0 26px rgba(34,197,94,0.98)\";\n            activeTimeout = window.setTimeout(() => setState(STATE.idle), 1600);\n            break;\n        }\n        case STATE.error: {\n            button.disabled = false;\n            button.textContent = \"Try again\";\n            panel.style.boxShadow =\n                \"0 0 0 1px rgba(248,113,113,0.7), 0 24px 64px rgba(127,29,29,0.95)\";\n            statusDot.style.background =\n                \"radial-gradient(circle at 30% 20%, #fee2e2, #f97373 55%, #b91c1c)\";\n            statusDot.style.boxShadow =\n                \"0 0 0 1px rgba(248,113,113,0.75), 0 0 26px rgba(248,113,113,0.98)\";\n            activeTimeout = window.setTimeout(() => setState(STATE.idle), 1800);\n            break;\n        }\n        case STATE.idle:\n        default: {\n            button.disabled = false;\n            button.textContent = \"Submit\";\n            panel.style.boxShadow =\n                \"0 24px 80px rgba(15,23,42,0.95)\";\n            statusDot.style.background =\n                \"radial-gradient(circle at 30% 20%, #f9fafb, #22c55e 55%, #15803d)\";\n            statusDot.style.boxShadow =\n                \"0 0 0 1px rgba(34,197,94,0.5), 0 0 26px rgba(34,197,94,0.9)\";\n            break;\n        }\n    }\n};\n\nif (form && button) {\n    form.addEventListener(\"submit\", (event) => {\n        event.preventDefault();\n\n        if (currentState === STATE.submitting) return;\n\n        setState(STATE.submitting);\n\n        const delay = 900 + Math.random() * 800;\n        const shouldError = Math.random() < 0.2;\n\n        activeTimeout = window.setTimeout(() => {\n            if (shouldError) {\n                setState(STATE.error);\n            } else {\n                setState(STATE.success);\n            }\n        }, delay);\n    });\n\n    button.addEventListener(\"pointerdown\", () => {\n        panel.style.transform = \"translateY(1px) scale(0.995)\";\n    });\n\n    button.addEventListener(\"pointerup\", () => {\n        panel.style.transform = \"translateY(0) scale(1)\";\n    });\n\n    button.addEventListener(\"pointerleave\", () => {\n        panel.style.transform = \"translateY(0) scale(1)\";\n    });\n}\n\nwindow.addEventListener(\"beforeunload\", () => {\n    if (activeTimeout !== null) {\n        clearTimeout(activeTimeout);\n    }\n});\n```Class SurveyDesign constructor params are: formSelector (string), title (string). Method 'prependQuestion(question)' and 'appendQuestion(question)' are used to prepend/append a 'question.root' to the form (got by param 'formSelector'). Save codes to 'common/SurveyDesign.js' imported by 'design.js'. Move '.add-question' button codes to 'common/SurveyDesign.js' which should import './Question.js'. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
common/SurveyDesign.js
import { Question } from "./Question.js";

export class SurveyDesign {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;

        const form = document.querySelector(this.formSelector);
        if (!form) {
            throw new Error(`Form not found for selector: ${this.formSelector}`);
        }
        this.form = form;

        const container = form.closest(".container");
        this.container = container || null;

        this.questionCounter = 0;
        this.randomTitles = [
            "Favorite Features",
            "User Feedback",
            "Design Preferences",
            "Interaction Notes",
            "Accessibility Check",
            "Performance Review",
            "Layout Ideas",
            "Color Scheme Thoughts"
        ];

        this.addButton = document.createElement("button");
        this.addButton.type = "button";
        this.addButton.className = "add-question";
        this.addButton.textContent = "Add Question";

        if (this.container) {
            this.container.insertBefore(this.addButton, this.form);
        } else {
            this.form.parentElement?.insertBefore(this.addButton, this.form);
        }

        this.addButton.addEventListener("click", () => {
            this.questionCounter += 1;
            const title = this.getRandomTitle();
            const name = `question-${this.questionCounter}`;
            const question = new Question(title, name);
            this.prependQuestion(question);
        });
    }

    getRandomTitle() {
        const index = Math.floor(Math.random() * this.randomTitles.length);
        return this.randomTitles[index];
    }

    prependQuestion(question) {
        if (!this.form) return;
        this.form.prepend(question.root);
    }

    appendQuestion(question) {
        if (!this.form) return;
        this.form.appendChild(question.root);
    }
}
```
```javascript
design.js
import { SurveyDesign } from "./common/SurveyDesign.js";

const container = document.querySelector(".container");
const form = document.querySelector("form");

if (container && form) {
    let angle = 0;

    const updateGlow = (clientX, clientY) => {
        const rect = container.getBoundingClientRect();
        const x = clientX - rect.left;
        const y = clientY - rect.top;

        const percentX = x / rect.width;
        const percentY = y / rect.height;

        container.style.setProperty(
            "--pointer-x",
            `${Math.max(0, Math.min(1, percentX)) * 100}%`
        );
        container.style.setProperty(
            "--pointer-y",
            `${Math.max(0, Math.min(1, percentY)) * 100}%`
        );

        angle = (angle + 0.8) % 360;
        form.style.borderImage =
            `conic-gradient(from ${angle}deg, ` +
            `rgba(56,189,248,0.85), rgba(129,140,248,0.9), rgba(56,189,248,0.85)) 1`;
    };

    const handlePointerMove = (event) => {
        if (event.pointerType === "mouse" || event.pointerType === "pen") {
            updateGlow(event.clientX, event.clientY);
        }
    };

    const handleTouchMove = (event) => {
        const touch = event.touches[0];
        if (!touch) return;
        updateGlow(touch.clientX, touch.clientY);
    };

    const resetGlow = () => {
        container.style.removeProperty("--pointer-x");
        container.style.removeProperty("--pointer-y");
        form.style.borderImage = "none";
    };

    container.addEventListener("pointermove", handlePointerMove);
    container.addEventListener("pointerleave", resetGlow);
    container.addEventListener("touchmove", handleTouchMove, { passive: true });
    container.addEventListener("touchend", resetGlow);

    document.addEventListener("keydown", (event) => {
        if ((event.metaKey || event.ctrlKey) && event.key.toLowerCase() === "k") {
            event.preventDefault();
            container.scrollIntoView({ behavior: "smooth", block: "center" });
        }
    });

    new SurveyDesign("form", "Design Form");
}
```
# task-4 1st Attempt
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
      "content": "```common/Question.js\nexport class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n\n        const fieldset = document.createElement(\"fieldset\");\n        fieldset.className = \"q\";\n        fieldset.id = name;\n\n        const legend = document.createElement(\"legend\");\n        legend.className = \"q-title\";\n        legend.textContent = title;\n\n        if (!preview) {\n            legend.contentEditable = \"true\";\n        }\n\n        const body = document.createElement(\"div\");\n        body.className = \"q-body\";\n\n        const config = document.createElement(\"div\");\n        config.className = \"q-config\";\n\n        if (preview) {\n            config.style.display = \"none\";\n        }\n\n        const removeButton = document.createElement(\"button\");\n        removeButton.type = \"button\";\n        removeButton.className = \"q-remove\";\n        removeButton.textContent = \"Remove\";\n\n        removeButton.addEventListener(\"click\", () => {\n            if (fieldset.parentElement) {\n                fieldset.parentElement.removeChild(fieldset);\n            }\n        });\n\n        config.appendChild(removeButton);\n\n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n        fieldset.appendChild(config);\n\n        this.root = fieldset;\n    }\n}\n``````common/SurveyDesign.js\nimport { Question } from \"./Question.js\";\n\nexport class SurveyDesign {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n\n        const form = document.querySelector(this.formSelector);\n        if (!form) {\n            throw new Error(`Form not found for selector: ${this.formSelector}`);\n        }\n        this.form = form;\n\n        const container = form.closest(\".container\");\n        this.container = container || null;\n\n        this.questionCounter = 0;\n        this.randomTitles = [\n            \"Favorite Features\",\n            \"User Feedback\",\n            \"Design Preferences\",\n            \"Interaction Notes\",\n            \"Accessibility Check\",\n            \"Performance Review\",\n            \"Layout Ideas\",\n            \"Color Scheme Thoughts\"\n        ];\n\n        this.addButton = document.createElement(\"button\");\n        this.addButton.type = \"button\";\n        this.addButton.className = \"add-question\";\n        this.addButton.textContent = \"Add Question\";\n\n        if (this.container) {\n            this.container.insertBefore(this.addButton, this.form);\n        } else {\n            this.form.parentElement?.insertBefore(this.addButton, this.form);\n        }\n\n        this.addButton.addEventListener(\"click\", () => {\n            this.questionCounter += 1;\n            const title = this.getRandomTitle();\n            const name = `question-${this.questionCounter}`;\n            const question = new Question(title, name);\n            this.prependQuestion(question);\n        });\n    }\n\n    getRandomTitle() {\n        const index = Math.floor(Math.random() * this.randomTitles.length);\n        return this.randomTitles[index];\n    }\n\n    prependQuestion(question) {\n        if (!this.form) return;\n        this.form.prepend(question.root);\n    }\n\n    appendQuestion(question) {\n        if (!this.form) return;\n        this.form.appendChild(question.root);\n    }\n}\n``````design.css\n*,\n*::before,\n*::after {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\n:root {\n    --bg: #0f172a;\n    --bg-soft: #111827;\n    --accent: #38bdf8;\n    --accent-soft: rgba(56, 189, 248, 0.15);\n    --accent-strong: #0ea5e9;\n    --border-subtle: #1f2937;\n    --text-main: #e5e7eb;\n    --text-muted: #9ca3af;\n    --shadow-soft: 0 18px 45px rgba(15, 23, 42, 0.85);\n    --radius-xl: 18px;\n    --radius-lg: 12px;\n    --duration-fast: 160ms;\n    --duration-med: 220ms;\n    --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"SF Pro Text\",\n        \"Segoe UI\", sans-serif;\n}\n\nhtml,\nbody {\n    height: 100%;\n}\n\nbody {\n    background: radial-gradient(circle at top, #1e293b 0, #020617 55%, #000 100%);\n    color: var(--text-main);\n    font-family: var(--font-sans);\n    -webkit-font-smoothing: antialiased;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    padding: 24px;\n}\n\n.container {\n    width: 100%;\n    max-width: 480px;\n    background: radial-gradient(circle at top left, #1f2937 0, #020617 55%);\n    border-radius: var(--radius-xl);\n    border: 1px solid rgba(148, 163, 184, 0.16);\n    box-shadow: var(--shadow-soft);\n    padding: 24px 22px 22px;\n    position: relative;\n    overflow: hidden;\n}\n\n/* Glow accents */\n.container::before,\n.container::after {\n    content: \"\";\n    position: absolute;\n    border-radius: 999px;\n    filter: blur(38px);\n    opacity: 0.45;\n    pointer-events: none;\n}\n\n.container::before {\n    width: 220px;\n    height: 220px;\n    background: radial-gradient(circle, rgba(56, 189, 248, 0.7), transparent 70%);\n    top: -80px;\n    right: -60px;\n}\n\n.container::after {\n    width: 180px;\n    height: 180px;\n    background: radial-gradient(circle, rgba(96, 165, 250, 0.65), transparent 70%);\n    bottom: -70px;\n    left: -40px;\n}\n\n.container > * {\n    position: relative;\n    z-index: 1;\n}\n\nh1 {\n    font-size: 1.25rem;\n    letter-spacing: 0.03em;\n    text-transform: uppercase;\n    margin-bottom: 14px;\n    display: flex;\n    align-items: center;\n    gap: 10px;\n    color: #f9fafb;\n}\n\nh1::before {\n    content: \"\";\n    width: 22px;\n    height: 22px;\n    border-radius: 999px;\n    background: radial-gradient(circle at 30% 20%, #e0f2fe, #38bdf8 55%, #0369a1);\n    box-shadow: 0 0 0 1px rgba(56, 189, 248, 0.36), 0 0 28px rgba(56, 189, 248, 0.75);\n}\n\nform {\n    margin-top: 6px;\n    min-height: 140px;\n    border-radius: var(--radius-lg);\n    border: 1px dashed rgba(148, 163, 184, 0.48);\n    background:\n        radial-gradient(circle at top left, rgba(56, 189, 248, 0.18), transparent 55%),\n        radial-gradient(circle at bottom right, rgba(79, 70, 229, 0.14), transparent 55%),\n        linear-gradient(145deg, rgba(15, 23, 42, 0.96), rgba(2, 6, 23, 0.98));\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    color: var(--text-muted);\n    font-size: 0.9rem;\n    backdrop-filter: blur(18px);\n    position: relative;\n    overflow: hidden;\n}\n\nform::before {\n    content: \"Empty form layout\";\n    text-transform: uppercase;\n    font-size: 0.7rem;\n    letter-spacing: 0.16em;\n    color: rgba(148, 163, 184, 0.95);\n}\n\nform::after {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background-image: linear-gradient(\n            to right,\n            rgba(148, 163, 184, 0.18) 1px,\n            transparent 1px\n        ),\n        linear-gradient(to bottom, rgba(148, 163, 184, 0.18) 1px, transparent 1px);\n    background-size: 18px 18px;\n    opacity: 0.35;\n    mix-blend-mode: soft-light;\n    pointer-events: none;\n}\n\n/* Header detail line */\n.container::marker {\n    content: none;\n}\n\n/* Subtle top divider */\n.container::selection {\n    background: rgba(56, 189, 248, 0.35);\n}\n\n/* Interactive halo ring */\n.container:focus-within {\n    outline: none;\n    box-shadow:\n        0 0 0 1px rgba(148, 163, 184, 0.5),\n        0 0 0 1px rgba(56, 189, 248, 0.5),\n        var(--shadow-soft);\n    transition: box-shadow var(--duration-med) ease-out;\n}\n\n/* Reduce motion */\n@media (prefers-reduced-motion: reduce) {\n    * {\n        scroll-behavior: auto !important;\n        transition: none !important;\n        animation: none !important;\n    }\n}\n``````design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <title>Design Page</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n    <script type=\"module\" src=\"design.js\"></script>\n</head>\n<body>\n    <main class=\"container\">\n        <h1>Design Form</h1>\n        <form></form>\n    </main>\n</body>\n</html>\n``````design.js\nimport { SurveyDesign } from \"./common/SurveyDesign.js\";\n\nconst container = document.querySelector(\".container\");\nconst form = document.querySelector(\"form\");\n\nif (container && form) {\n    let angle = 0;\n\n    const updateGlow = (clientX, clientY) => {\n        const rect = container.getBoundingClientRect();\n        const x = clientX - rect.left;\n        const y = clientY - rect.top;\n\n        const percentX = x / rect.width;\n        const percentY = y / rect.height;\n\n        container.style.setProperty(\n            \"--pointer-x\",\n            `${Math.max(0, Math.min(1, percentX)) * 100}%`\n        );\n        container.style.setProperty(\n            \"--pointer-y\",\n            `${Math.max(0, Math.min(1, percentY)) * 100}%`\n        );\n\n        angle = (angle + 0.8) % 360;\n        form.style.borderImage =\n            `conic-gradient(from ${angle}deg, ` +\n            `rgba(56,189,248,0.85), rgba(129,140,248,0.9), rgba(56,189,248,0.85)) 1`;\n    };\n\n    const handlePointerMove = (event) => {\n        if (event.pointerType === \"mouse\" || event.pointerType === \"pen\") {\n            updateGlow(event.clientX, event.clientY);\n        }\n    };\n\n    const handleTouchMove = (event) => {\n        const touch = event.touches[0];\n        if (!touch) return;\n        updateGlow(touch.clientX, touch.clientY);\n    };\n\n    const resetGlow = () => {\n        container.style.removeProperty(\"--pointer-x\");\n        container.style.removeProperty(\"--pointer-y\");\n        form.style.borderImage = \"none\";\n    };\n\n    container.addEventListener(\"pointermove\", handlePointerMove);\n    container.addEventListener(\"pointerleave\", resetGlow);\n    container.addEventListener(\"touchmove\", handleTouchMove, { passive: true });\n    container.addEventListener(\"touchend\", resetGlow);\n\n    document.addEventListener(\"keydown\", (event) => {\n        if ((event.metaKey || event.ctrlKey) && event.key.toLowerCase() === \"k\") {\n            event.preventDefault();\n            container.scrollIntoView({ behavior: \"smooth\", block: \"center\" });\n        }\n    });\n\n    new SurveyDesign(\"form\", \"Design Form\");\n}\n``````preview.css\n*,\n*::before,\n*::after {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\n:root {\n    --bg: #020617;\n    --bg-elevated: #020617;\n    --ring: rgba(56, 189, 248, 0.35);\n    --ring-strong: rgba(56, 189, 248, 0.75);\n    --border-subtle: rgba(148, 163, 184, 0.35);\n    --text-main: #e5e7eb;\n    --text-soft: #9ca3af;\n    --accent: #38bdf8;\n    --accent-strong: #0ea5e9;\n    --accent-alt: #a855f7;\n    --danger: #f97373;\n    --radius-xl: 20px;\n    --radius-lg: 14px;\n    --shadow-soft: 0 24px 80px rgba(15, 23, 42, 0.95);\n    --duration-fast: 150ms;\n    --duration-med: 230ms;\n    --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"SF Pro Text\",\n        \"Segoe UI\", sans-serif;\n}\n\nhtml,\nbody {\n    height: 100%;\n}\n\nbody {\n    background:\n        radial-gradient(circle at top left, #1f2937 0, #020617 50%, #000 100%),\n        radial-gradient(circle at bottom right, #1e293b 0, #020617 55%, #000 100%);\n    color: var(--text-main);\n    font-family: var(--font-sans);\n    -webkit-font-smoothing: antialiased;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    padding: 26px;\n}\n\n.frame {\n    width: 100%;\n    max-width: 520px;\n    min-height: 260px;\n    position: relative;\n    display: flex;\n    align-items: stretch;\n    justify-content: center;\n}\n\n/* Ambient circular orbits */\n.ambient-orbit {\n    position: absolute;\n    border-radius: 999px;\n    border: 1px solid rgba(56, 189, 248, 0.2);\n    filter: blur(1px);\n    mix-blend-mode: screen;\n    pointer-events: none;\n    opacity: 0.6;\n    transform-origin: center center;\n    animation: orbit 34s linear infinite;\n}\n\n.ambient-orbit--outer {\n    width: 380px;\n    height: 380px;\n    left: 50%;\n    top: 50%;\n    translate: -50% -50%;\n    background: radial-gradient(\n        circle,\n        rgba(56, 189, 248, 0.35),\n        transparent 60%\n    );\n}\n\n.ambient-orbit--inner {\n    width: 260px;\n    height: 260px;\n    left: 50%;\n    top: 50%;\n    translate: -50% -50%;\n    border-color: rgba(168, 85, 247, 0.35);\n    background: radial-gradient(\n        circle,\n        rgba(168, 85, 247, 0.32),\n        transparent 65%\n    );\n    animation-direction: reverse;\n    animation-duration: 26s;\n}\n\n/* Main panel */\n.panel {\n    width: 100%;\n    background:\n        radial-gradient(circle at top left, #020617 0, #020617 45%, #000 100%),\n        linear-gradient(135deg, rgba(15, 23, 42, 0.96), rgba(3, 7, 18, 0.98));\n    border-radius: var(--radius-xl);\n    border: 1px solid rgba(148, 163, 184, 0.4);\n    box-shadow: var(--shadow-soft);\n    padding: 18px 18px 16px;\n    position: relative;\n    overflow: hidden;\n    backdrop-filter: blur(22px);\n}\n\n.panel::before {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background-image: radial-gradient(\n            circle at top right,\n            rgba(56, 189, 248, 0.45),\n            transparent 55%\n        ),\n        radial-gradient(\n            circle at bottom left,\n            rgba(79, 70, 229, 0.32),\n            transparent 60%\n        );\n    opacity: 0.85;\n    pointer-events: none;\n    mix-blend-mode: screen;\n}\n\n.panel::after {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background-image: linear-gradient(\n            to bottom,\n            rgba(148, 163, 184, 0.18) 1px,\n            transparent 1px\n        ),\n        linear-gradient(\n            to right,\n            rgba(148, 163, 184, 0.16) 1px,\n            transparent 1px\n        );\n    background-size: 16px 16px;\n    opacity: 0.28;\n    mix-blend-mode: soft-light;\n    pointer-events: none;\n}\n\n/* Content inside panel */\n.panel > * {\n    position: relative;\n    z-index: 1;\n}\n\n.panel-header {\n    display: flex;\n    align-items: center;\n    gap: 12px;\n    margin-bottom: 18px;\n}\n\n.status-dot {\n    width: 20px;\n    height: 20px;\n    border-radius: 999px;\n    background: radial-gradient(circle at 30% 20%, #f9fafb, #22c55e 55%, #15803d);\n    box-shadow:\n        0 0 0 1px rgba(34, 197, 94, 0.5),\n        0 0 26px rgba(34, 197, 94, 0.9);\n    position: relative;\n}\n\n.status-dot::after {\n    content: \"\";\n    position: absolute;\n    inset: -6px;\n    border-radius: inherit;\n    border: 2px solid rgba(34, 197, 94, 0.4);\n    opacity: 0.6;\n    animation: pulse-ring 2.1s ease-out infinite;\n}\n\n.title-group h1 {\n    font-size: 1.1rem;\n    letter-spacing: 0.08em;\n    text-transform: uppercase;\n    color: #f9fafb;\n    margin-bottom: 4px;\n}\n\n.title-group p {\n    font-size: 0.82rem;\n    color: var(--text-soft);\n}\n\n/* Form */\nform {\n    margin-bottom: 16px;\n    padding: 18px;\n    border-radius: var(--radius-lg);\n    border: 1px solid rgba(148, 163, 184, 0.55);\n    background:\n        radial-gradient(circle at top left, rgba(56, 189, 248, 0.15), transparent 55%),\n        radial-gradient(circle at bottom right, rgba(168, 85, 247, 0.18), transparent 60%),\n        rgba(15, 23, 42, 0.95);\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    gap: 12px;\n}\n\nbutton[type=\"submit\"] {\n    appearance: none;\n    border: none;\n    border-radius: 999px;\n    padding: 0.7rem 1.9rem;\n    font-size: 0.92rem;\n    font-weight: 550;\n    letter-spacing: 0.08em;\n    text-transform: uppercase;\n    background:\n        linear-gradient(135deg, #38bdf8, #0ea5e9),\n        radial-gradient(circle at top left, #e0f2fe, transparent 60%);\n    color: #0b1120;\n    position: relative;\n    cursor: pointer;\n    box-shadow:\n        0 10px 28px rgba(8, 47, 73, 0.9),\n        0 0 0 1px rgba(56, 189, 248, 0.6);\n    overflow: hidden;\n    transition:\n        transform var(--duration-fast) ease-out,\n        box-shadow var(--duration-fast) ease-out,\n        background var(--duration-fast) ease-out;\n}\n\nbutton[type=\"submit\"]::before {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background: radial-gradient(\n        circle at 0% 0%,\n        rgba(248, 250, 252, 0.8),\n        transparent 55%\n    );\n    opacity: 0;\n    transition: opacity var(--duration-fast) ease-out;\n}\n\nbutton[type=\"submit\"]::after {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background: linear-gradient(\n        120deg,\n        transparent 20%,\n        rgba(248, 250, 252, 0.7) 40%,\n        transparent 60%\n    );\n    transform: translateX(-120%);\n    opacity: 0.0;\n    pointer-events: none;\n}\n\nbutton[type=\"submit\"]:hover {\n    transform: translateY(-1px) scale(1.01);\n    box-shadow:\n        0 14px 32px rgba(8, 47, 73, 0.95),\n        0 0 0 1px rgba(125, 211, 252, 0.85);\n}\n\nbutton[type=\"submit\"]:hover::before {\n    opacity: 1;\n}\n\nbutton[type=\"submit\"]:hover::after {\n    animation: shine 0.9s ease-out forwards;\n}\n\nbutton[type=\"submit\"]:active {\n    transform: translateY(0) scale(0.99);\n    box-shadow:\n        0 6px 18px rgba(8, 47, 73, 0.85),\n        0 0 0 1px rgba(56, 189, 248, 0.8);\n}\n\n/* Footer hint */\n.hint {\n    display: flex;\n    gap: 10px;\n    align-items: flex-start;\n    padding: 10px 12px;\n    border-radius: 999px;\n    border: 1px solid rgba(148, 163, 184, 0.35);\n    background: linear-gradient(\n        120deg,\n        rgba(15, 23, 42, 0.98),\n        rgba(15, 23, 42, 0.9),\n        rgba(30, 64, 175, 0.45)\n    );\n    backdrop-filter: blur(14px);\n}\n\n.hint span {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 42px;\n    flex-shrink: 0;\n    font-size: 0.72rem;\n    text-transform: uppercase;\n    letter-spacing: 0.16em;\n    color: #e0f2fe;\n    background: radial-gradient(circle at top left, #38bdf8, #0ea5e9);\n    border-radius: 999px;\n    box-shadow:\n        0 0 0 1px rgba(59, 130, 246, 0.45),\n        0 0 18px rgba(59, 130, 246, 0.85);\n}\n\n.hint p {\n    font-size: 0.78rem;\n    color: var(--text-soft);\n}\n\n/* Reduced motion */\n@media (prefers-reduced-motion: reduce) {\n    * {\n        scroll-behavior: auto !important;\n        transition: none !important;\n        animation: none !important;\n    }\n}\n\n/* Keyframes */\n@keyframes orbit {\n    0% {\n        transform: rotate(0deg) translate3d(0, 0, 0);\n    }\n    100% {\n        transform: rotate(360deg) translate3d(0, 0, 0);\n    }\n}\n\n@keyframes pulse-ring {\n    0% {\n        transform: scale(0.7);\n        opacity: 0.85;\n    }\n    100% {\n        transform: scale(1.3);\n        opacity: 0;\n    }\n}\n\n@keyframes shine {\n    0% {\n        transform: translateX(-140%);\n        opacity: 0;\n    }\n    40% {\n        opacity: 0.75;\n    }\n    100% {\n        transform: translateX(140%);\n        opacity: 0;\n    }\n}\n``````preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <title>Preview Page</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n    <script type=\"module\" src=\"preview.js\"></script>\n</head>\n<body>\n    <main class=\"frame\">\n        <section class=\"panel\">\n            <header class=\"panel-header\">\n                <div class=\"status-dot\"></div>\n                <div class=\"title-group\">\n                    <h1>Form Preview</h1>\n                    <p>Submit to trigger preview behavior</p>\n                </div>\n            </header>\n            <form action=\"submit\" method=\"post\">\n                <button type=\"submit\">Submit</button>\n            </form>\n            <footer class=\"hint\">\n                <span>Tip</span>\n                <p>Use the submit button to simulate a preview submission.</p>\n            </footer>\n        </section>\n        <div class=\"ambient-orbit ambient-orbit--outer\"></div>\n        <div class=\"ambient-orbit ambient-orbit--inner\"></div>\n    </main>\n</body>\n</html>\n``````preview.js\nconst form = document.querySelector(\"form\");\nconst button = document.querySelector('button[type=\"submit\"]');\nconst panel = document.querySelector(\".panel\");\nconst statusDot = document.querySelector(\".status-dot\");\n\nconst STATE = {\n    idle: \"idle\",\n    submitting: \"submitting\",\n    success: \"success\",\n    error: \"error\"\n};\n\nlet currentState = STATE.idle;\nlet activeTimeout = null;\n\nconst setState = (nextState) => {\n    if (!form || !button || !panel || !statusDot) return;\n\n    currentState = nextState;\n    form.dataset.state = nextState;\n\n    clearTimeout(activeTimeout);\n\n    switch (nextState) {\n        case STATE.submitting: {\n            button.disabled = true;\n            button.textContent = \"Submitting...\";\n            panel.style.boxShadow =\n                \"0 0 0 1px rgba(56,189,248,0.6), 0 22px 55px rgba(8,47,73,0.95)\";\n            statusDot.style.background =\n                \"radial-gradient(circle at 30% 20%, #fef9c3, #facc15 55%, #eab308)\";\n            statusDot.style.boxShadow =\n                \"0 0 0 1px rgba(234,179,8,0.6), 0 0 26px rgba(250,204,21,0.98)\";\n            break;\n        }\n        case STATE.success: {\n            button.disabled = false;\n            button.textContent = \"Submitted\";\n            panel.style.boxShadow =\n                \"0 0 0 1px rgba(34,197,94,0.7), 0 26px 70px rgba(6,78,59,0.95)\";\n            statusDot.style.background =\n                \"radial-gradient(circle at 30% 20%, #ecfdf3, #22c55e 55%, #15803d)\";\n            statusDot.style.boxShadow =\n                \"0 0 0 1px rgba(34,197,94,0.6), 0 0 26px rgba(34,197,94,0.98)\";\n            activeTimeout = window.setTimeout(() => setState(STATE.idle), 1600);\n            break;\n        }\n        case STATE.error: {\n            button.disabled = false;\n            button.textContent = \"Try again\";\n            panel.style.boxShadow =\n                \"0 0 0 1px rgba(248,113,113,0.7), 0 24px 64px rgba(127,29,29,0.95)\";\n            statusDot.style.background =\n                \"radial-gradient(circle at 30% 20%, #fee2e2, #f97373 55%, #b91c1c)\";\n            statusDot.style.boxShadow =\n                \"0 0 0 1px rgba(248,113,113,0.75), 0 0 26px rgba(248,113,113,0.98)\";\n            activeTimeout = window.setTimeout(() => setState(STATE.idle), 1800);\n            break;\n        }\n        case STATE.idle:\n        default: {\n            button.disabled = false;\n            button.textContent = \"Submit\";\n            panel.style.boxShadow =\n                \"0 24px 80px rgba(15,23,42,0.95)\";\n            statusDot.style.background =\n                \"radial-gradient(circle at 30% 20%, #f9fafb, #22c55e 55%, #15803d)\";\n            statusDot.style.boxShadow =\n                \"0 0 0 1px rgba(34,197,94,0.5), 0 0 26px rgba(34,197,94,0.9)\";\n            break;\n        }\n    }\n};\n\nif (form && button) {\n    form.addEventListener(\"submit\", (event) => {\n        event.preventDefault();\n\n        if (currentState === STATE.submitting) return;\n\n        setState(STATE.submitting);\n\n        const delay = 900 + Math.random() * 800;\n        const shouldError = Math.random() < 0.2;\n\n        activeTimeout = window.setTimeout(() => {\n            if (shouldError) {\n                setState(STATE.error);\n            } else {\n                setState(STATE.success);\n            }\n        }, delay);\n    });\n\n    button.addEventListener(\"pointerdown\", () => {\n        panel.style.transform = \"translateY(1px) scale(0.995)\";\n    });\n\n    button.addEventListener(\"pointerup\", () => {\n        panel.style.transform = \"translateY(0) scale(1)\";\n    });\n\n    button.addEventListener(\"pointerleave\", () => {\n        panel.style.transform = \"translateY(0) scale(1)\";\n    });\n}\n\nwindow.addEventListener(\"beforeunload\", () => {\n    if (activeTimeout !== null) {\n        clearTimeout(activeTimeout);\n    }\n});\n```Add 'Save' button (class 'save') and 'Preview' button (class 'preview') in 'common/SurveyDesign.js'. Click 'Save' button to save Survey data to 'localStorage.data'. Survey data format is like `{title:'survey title', questions:[{className:'Question', title:'title 1', name:'question1'}, {className:'Question', title:'title2', name:'question2'}]}`. Each type of question's JSON data should contain all properties from constructor params and configs. Click 'Preview' button to save Survey data and open preview page in new window. Save codes to 'common/SurveyDesign.js'. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
common/SurveyDesign.js
import { Question } from "./Question.js";

export class SurveyDesign {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;

        const form = document.querySelector(this.formSelector);
        if (!form) {
            throw new Error(`Form not found for selector: ${this.formSelector}`);
        }
        this.form = form;

        const container = form.closest(".container");
        this.container = container || null;

        this.questionCounter = 0;
        this.randomTitles = [
            "Favorite Features",
            "User Feedback",
            "Design Preferences",
            "Interaction Notes",
            "Accessibility Check",
            "Performance Review",
            "Layout Ideas",
            "Color Scheme Thoughts"
        ];

        this.addButton = document.createElement("button");
        this.addButton.type = "button";
        this.addButton.className = "add-question";
        this.addButton.textContent = "Add Question";

        this.saveButton = document.createElement("button");
        this.saveButton.type = "button";
        this.saveButton.className = "save";
        this.saveButton.textContent = "Save";

        this.previewButton = document.createElement("button");
        this.previewButton.type = "button";
        this.previewButton.className = "preview";
        this.previewButton.textContent = "Preview";

        if (this.container) {
            this.container.insertBefore(this.addButton, this.form);
            this.container.insertBefore(this.saveButton, this.form);
            this.container.insertBefore(this.previewButton, this.form);
        } else {
            this.form.parentElement?.insertBefore(this.addButton, this.form);
            this.form.parentElement?.insertBefore(this.saveButton, this.form);
            this.form.parentElement?.insertBefore(this.previewButton, this.form);
        }

        this.addButton.addEventListener("click", () => {
            this.questionCounter += 1;
            const title = this.getRandomTitle();
            const name = `question-${this.questionCounter}`;
            const question = new Question(title, name);
            this.prependQuestion(question);
        });

        this.saveButton.addEventListener("click", () => {
            this.saveSurvey();
        });

        this.previewButton.addEventListener("click", () => {
            const saved = this.saveSurvey();
            if (saved) {
                window.open("preview.html", "_blank");
            }
        });
    }

    getRandomTitle() {
        const index = Math.floor(Math.random() * this.randomTitles.length);
        return this.randomTitles[index];
    }

    prependQuestion(question) {
        if (!this.form) return;
        this.form.prepend(question.root);
    }

    appendQuestion(question) {
        if (!this.form) return;
        this.form.appendChild(question.root);
    }

    collectSurveyData() {
        if (!this.form) return null;

        const questions = [];
        const fieldsets = this.form.querySelectorAll("fieldset.q");

        fieldsets.forEach((fieldset) => {
            const legend = fieldset.querySelector("legend.q-title");
            const title = legend ? legend.textContent || "" : "";
            const name = fieldset.id || "";

            questions.push({
                className: "Question",
                title,
                name
            });
        });

        return {
            title: this.title,
            questions
        };
    }

    saveSurvey() {
        const data = this.collectSurveyData();
        if (!data) return false;

        try {
            localStorage.setItem("data", JSON.stringify(data));
            return true;
        } catch {
            return false;
        }
    }
}
```
# task-5 1st Attempt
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
      "content": "```common/Question.js\nexport class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n\n        const fieldset = document.createElement(\"fieldset\");\n        fieldset.className = \"q\";\n        fieldset.id = name;\n\n        const legend = document.createElement(\"legend\");\n        legend.className = \"q-title\";\n        legend.textContent = title;\n\n        if (!preview) {\n            legend.contentEditable = \"true\";\n        }\n\n        const body = document.createElement(\"div\");\n        body.className = \"q-body\";\n\n        const config = document.createElement(\"div\");\n        config.className = \"q-config\";\n\n        if (preview) {\n            config.style.display = \"none\";\n        }\n\n        const removeButton = document.createElement(\"button\");\n        removeButton.type = \"button\";\n        removeButton.className = \"q-remove\";\n        removeButton.textContent = \"Remove\";\n\n        removeButton.addEventListener(\"click\", () => {\n            if (fieldset.parentElement) {\n                fieldset.parentElement.removeChild(fieldset);\n            }\n        });\n\n        config.appendChild(removeButton);\n\n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n        fieldset.appendChild(config);\n\n        this.root = fieldset;\n    }\n}\n``````common/SurveyDesign.js\nimport { Question } from \"./Question.js\";\n\nexport class SurveyDesign {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n\n        const form = document.querySelector(this.formSelector);\n        if (!form) {\n            throw new Error(`Form not found for selector: ${this.formSelector}`);\n        }\n        this.form = form;\n\n        const container = form.closest(\".container\");\n        this.container = container || null;\n\n        this.questionCounter = 0;\n        this.randomTitles = [\n            \"Favorite Features\",\n            \"User Feedback\",\n            \"Design Preferences\",\n            \"Interaction Notes\",\n            \"Accessibility Check\",\n            \"Performance Review\",\n            \"Layout Ideas\",\n            \"Color Scheme Thoughts\"\n        ];\n\n        this.addButton = document.createElement(\"button\");\n        this.addButton.type = \"button\";\n        this.addButton.className = \"add-question\";\n        this.addButton.textContent = \"Add Question\";\n\n        this.saveButton = document.createElement(\"button\");\n        this.saveButton.type = \"button\";\n        this.saveButton.className = \"save\";\n        this.saveButton.textContent = \"Save\";\n\n        this.previewButton = document.createElement(\"button\");\n        this.previewButton.type = \"button\";\n        this.previewButton.className = \"preview\";\n        this.previewButton.textContent = \"Preview\";\n\n        if (this.container) {\n            this.container.insertBefore(this.addButton, this.form);\n            this.container.insertBefore(this.saveButton, this.form);\n            this.container.insertBefore(this.previewButton, this.form);\n        } else {\n            this.form.parentElement?.insertBefore(this.addButton, this.form);\n            this.form.parentElement?.insertBefore(this.saveButton, this.form);\n            this.form.parentElement?.insertBefore(this.previewButton, this.form);\n        }\n\n        this.addButton.addEventListener(\"click\", () => {\n            this.questionCounter += 1;\n            const title = this.getRandomTitle();\n            const name = `question-${this.questionCounter}`;\n            const question = new Question(title, name);\n            this.prependQuestion(question);\n        });\n\n        this.saveButton.addEventListener(\"click\", () => {\n            this.saveSurvey();\n        });\n\n        this.previewButton.addEventListener(\"click\", () => {\n            const saved = this.saveSurvey();\n            if (saved) {\n                window.open(\"preview.html\", \"_blank\");\n            }\n        });\n    }\n\n    getRandomTitle() {\n        const index = Math.floor(Math.random() * this.randomTitles.length);\n        return this.randomTitles[index];\n    }\n\n    prependQuestion(question) {\n        if (!this.form) return;\n        this.form.prepend(question.root);\n    }\n\n    appendQuestion(question) {\n        if (!this.form) return;\n        this.form.appendChild(question.root);\n    }\n\n    collectSurveyData() {\n        if (!this.form) return null;\n\n        const questions = [];\n        const fieldsets = this.form.querySelectorAll(\"fieldset.q\");\n\n        fieldsets.forEach((fieldset) => {\n            const legend = fieldset.querySelector(\"legend.q-title\");\n            const title = legend ? legend.textContent || \"\" : \"\";\n            const name = fieldset.id || \"\";\n\n            questions.push({\n                className: \"Question\",\n                title,\n                name\n            });\n        });\n\n        return {\n            title: this.title,\n            questions\n        };\n    }\n\n    saveSurvey() {\n        const data = this.collectSurveyData();\n        if (!data) return false;\n\n        try {\n            localStorage.setItem(\"data\", JSON.stringify(data));\n            return true;\n        } catch {\n            return false;\n        }\n    }\n}\n``````design.css\n*,\n*::before,\n*::after {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\n:root {\n    --bg: #0f172a;\n    --bg-soft: #111827;\n    --accent: #38bdf8;\n    --accent-soft: rgba(56, 189, 248, 0.15);\n    --accent-strong: #0ea5e9;\n    --border-subtle: #1f2937;\n    --text-main: #e5e7eb;\n    --text-muted: #9ca3af;\n    --shadow-soft: 0 18px 45px rgba(15, 23, 42, 0.85);\n    --radius-xl: 18px;\n    --radius-lg: 12px;\n    --duration-fast: 160ms;\n    --duration-med: 220ms;\n    --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"SF Pro Text\",\n        \"Segoe UI\", sans-serif;\n}\n\nhtml,\nbody {\n    height: 100%;\n}\n\nbody {\n    background: radial-gradient(circle at top, #1e293b 0, #020617 55%, #000 100%);\n    color: var(--text-main);\n    font-family: var(--font-sans);\n    -webkit-font-smoothing: antialiased;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    padding: 24px;\n}\n\n.container {\n    width: 100%;\n    max-width: 480px;\n    background: radial-gradient(circle at top left, #1f2937 0, #020617 55%);\n    border-radius: var(--radius-xl);\n    border: 1px solid rgba(148, 163, 184, 0.16);\n    box-shadow: var(--shadow-soft);\n    padding: 24px 22px 22px;\n    position: relative;\n    overflow: hidden;\n}\n\n/* Glow accents */\n.container::before,\n.container::after {\n    content: \"\";\n    position: absolute;\n    border-radius: 999px;\n    filter: blur(38px);\n    opacity: 0.45;\n    pointer-events: none;\n}\n\n.container::before {\n    width: 220px;\n    height: 220px;\n    background: radial-gradient(circle, rgba(56, 189, 248, 0.7), transparent 70%);\n    top: -80px;\n    right: -60px;\n}\n\n.container::after {\n    width: 180px;\n    height: 180px;\n    background: radial-gradient(circle, rgba(96, 165, 250, 0.65), transparent 70%);\n    bottom: -70px;\n    left: -40px;\n}\n\n.container > * {\n    position: relative;\n    z-index: 1;\n}\n\nh1 {\n    font-size: 1.25rem;\n    letter-spacing: 0.03em;\n    text-transform: uppercase;\n    margin-bottom: 14px;\n    display: flex;\n    align-items: center;\n    gap: 10px;\n    color: #f9fafb;\n}\n\nh1::before {\n    content: \"\";\n    width: 22px;\n    height: 22px;\n    border-radius: 999px;\n    background: radial-gradient(circle at 30% 20%, #e0f2fe, #38bdf8 55%, #0369a1);\n    box-shadow: 0 0 0 1px rgba(56, 189, 248, 0.36), 0 0 28px rgba(56, 189, 248, 0.75);\n}\n\nform {\n    margin-top: 6px;\n    min-height: 140px;\n    border-radius: var(--radius-lg);\n    border: 1px dashed rgba(148, 163, 184, 0.48);\n    background:\n        radial-gradient(circle at top left, rgba(56, 189, 248, 0.18), transparent 55%),\n        radial-gradient(circle at bottom right, rgba(79, 70, 229, 0.14), transparent 55%),\n        linear-gradient(145deg, rgba(15, 23, 42, 0.96), rgba(2, 6, 23, 0.98));\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    color: var(--text-muted);\n    font-size: 0.9rem;\n    backdrop-filter: blur(18px);\n    position: relative;\n    overflow: hidden;\n}\n\nform::before {\n    content: \"Empty form layout\";\n    text-transform: uppercase;\n    font-size: 0.7rem;\n    letter-spacing: 0.16em;\n    color: rgba(148, 163, 184, 0.95);\n}\n\nform::after {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background-image: linear-gradient(\n            to right,\n            rgba(148, 163, 184, 0.18) 1px,\n            transparent 1px\n        ),\n        linear-gradient(to bottom, rgba(148, 163, 184, 0.18) 1px, transparent 1px);\n    background-size: 18px 18px;\n    opacity: 0.35;\n    mix-blend-mode: soft-light;\n    pointer-events: none;\n}\n\n/* Header detail line */\n.container::marker {\n    content: none;\n}\n\n/* Subtle top divider */\n.container::selection {\n    background: rgba(56, 189, 248, 0.35);\n}\n\n/* Interactive halo ring */\n.container:focus-within {\n    outline: none;\n    box-shadow:\n        0 0 0 1px rgba(148, 163, 184, 0.5),\n        0 0 0 1px rgba(56, 189, 248, 0.5),\n        var(--shadow-soft);\n    transition: box-shadow var(--duration-med) ease-out;\n}\n\n/* Reduce motion */\n@media (prefers-reduced-motion: reduce) {\n    * {\n        scroll-behavior: auto !important;\n        transition: none !important;\n        animation: none !important;\n    }\n}\n``````design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <title>Design Page</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n    <script type=\"module\" src=\"design.js\"></script>\n</head>\n<body>\n    <main class=\"container\">\n        <h1>Design Form</h1>\n        <form></form>\n    </main>\n</body>\n</html>\n``````design.js\nimport { SurveyDesign } from \"./common/SurveyDesign.js\";\n\nconst container = document.querySelector(\".container\");\nconst form = document.querySelector(\"form\");\n\nif (container && form) {\n    let angle = 0;\n\n    const updateGlow = (clientX, clientY) => {\n        const rect = container.getBoundingClientRect();\n        const x = clientX - rect.left;\n        const y = clientY - rect.top;\n\n        const percentX = x / rect.width;\n        const percentY = y / rect.height;\n\n        container.style.setProperty(\n            \"--pointer-x\",\n            `${Math.max(0, Math.min(1, percentX)) * 100}%`\n        );\n        container.style.setProperty(\n            \"--pointer-y\",\n            `${Math.max(0, Math.min(1, percentY)) * 100}%`\n        );\n\n        angle = (angle + 0.8) % 360;\n        form.style.borderImage =\n            `conic-gradient(from ${angle}deg, ` +\n            `rgba(56,189,248,0.85), rgba(129,140,248,0.9), rgba(56,189,248,0.85)) 1`;\n    };\n\n    const handlePointerMove = (event) => {\n        if (event.pointerType === \"mouse\" || event.pointerType === \"pen\") {\n            updateGlow(event.clientX, event.clientY);\n        }\n    };\n\n    const handleTouchMove = (event) => {\n        const touch = event.touches[0];\n        if (!touch) return;\n        updateGlow(touch.clientX, touch.clientY);\n    };\n\n    const resetGlow = () => {\n        container.style.removeProperty(\"--pointer-x\");\n        container.style.removeProperty(\"--pointer-y\");\n        form.style.borderImage = \"none\";\n    };\n\n    container.addEventListener(\"pointermove\", handlePointerMove);\n    container.addEventListener(\"pointerleave\", resetGlow);\n    container.addEventListener(\"touchmove\", handleTouchMove, { passive: true });\n    container.addEventListener(\"touchend\", resetGlow);\n\n    document.addEventListener(\"keydown\", (event) => {\n        if ((event.metaKey || event.ctrlKey) && event.key.toLowerCase() === \"k\") {\n            event.preventDefault();\n            container.scrollIntoView({ behavior: \"smooth\", block: \"center\" });\n        }\n    });\n\n    new SurveyDesign(\"form\", \"Design Form\");\n}\n``````preview.css\n*,\n*::before,\n*::after {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\n:root {\n    --bg: #020617;\n    --bg-elevated: #020617;\n    --ring: rgba(56, 189, 248, 0.35);\n    --ring-strong: rgba(56, 189, 248, 0.75);\n    --border-subtle: rgba(148, 163, 184, 0.35);\n    --text-main: #e5e7eb;\n    --text-soft: #9ca3af;\n    --accent: #38bdf8;\n    --accent-strong: #0ea5e9;\n    --accent-alt: #a855f7;\n    --danger: #f97373;\n    --radius-xl: 20px;\n    --radius-lg: 14px;\n    --shadow-soft: 0 24px 80px rgba(15, 23, 42, 0.95);\n    --duration-fast: 150ms;\n    --duration-med: 230ms;\n    --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"SF Pro Text\",\n        \"Segoe UI\", sans-serif;\n}\n\nhtml,\nbody {\n    height: 100%;\n}\n\nbody {\n    background:\n        radial-gradient(circle at top left, #1f2937 0, #020617 50%, #000 100%),\n        radial-gradient(circle at bottom right, #1e293b 0, #020617 55%, #000 100%);\n    color: var(--text-main);\n    font-family: var(--font-sans);\n    -webkit-font-smoothing: antialiased;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    padding: 26px;\n}\n\n.frame {\n    width: 100%;\n    max-width: 520px;\n    min-height: 260px;\n    position: relative;\n    display: flex;\n    align-items: stretch;\n    justify-content: center;\n}\n\n/* Ambient circular orbits */\n.ambient-orbit {\n    position: absolute;\n    border-radius: 999px;\n    border: 1px solid rgba(56, 189, 248, 0.2);\n    filter: blur(1px);\n    mix-blend-mode: screen;\n    pointer-events: none;\n    opacity: 0.6;\n    transform-origin: center center;\n    animation: orbit 34s linear infinite;\n}\n\n.ambient-orbit--outer {\n    width: 380px;\n    height: 380px;\n    left: 50%;\n    top: 50%;\n    translate: -50% -50%;\n    background: radial-gradient(\n        circle,\n        rgba(56, 189, 248, 0.35),\n        transparent 60%\n    );\n}\n\n.ambient-orbit--inner {\n    width: 260px;\n    height: 260px;\n    left: 50%;\n    top: 50%;\n    translate: -50% -50%;\n    border-color: rgba(168, 85, 247, 0.35);\n    background: radial-gradient(\n        circle,\n        rgba(168, 85, 247, 0.32),\n        transparent 65%\n    );\n    animation-direction: reverse;\n    animation-duration: 26s;\n}\n\n/* Main panel */\n.panel {\n    width: 100%;\n    background:\n        radial-gradient(circle at top left, #020617 0, #020617 45%, #000 100%),\n        linear-gradient(135deg, rgba(15, 23, 42, 0.96), rgba(3, 7, 18, 0.98));\n    border-radius: var(--radius-xl);\n    border: 1px solid rgba(148, 163, 184, 0.4);\n    box-shadow: var(--shadow-soft);\n    padding: 18px 18px 16px;\n    position: relative;\n    overflow: hidden;\n    backdrop-filter: blur(22px);\n}\n\n.panel::before {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background-image: radial-gradient(\n            circle at top right,\n            rgba(56, 189, 248, 0.45),\n            transparent 55%\n        ),\n        radial-gradient(\n            circle at bottom left,\n            rgba(79, 70, 229, 0.32),\n            transparent 60%\n        );\n    opacity: 0.85;\n    pointer-events: none;\n    mix-blend-mode: screen;\n}\n\n.panel::after {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background-image: linear-gradient(\n            to bottom,\n            rgba(148, 163, 184, 0.18) 1px,\n            transparent 1px\n        ),\n        linear-gradient(\n            to right,\n            rgba(148, 163, 184, 0.16) 1px,\n            transparent 1px\n        );\n    background-size: 16px 16px;\n    opacity: 0.28;\n    mix-blend-mode: soft-light;\n    pointer-events: none;\n}\n\n/* Content inside panel */\n.panel > * {\n    position: relative;\n    z-index: 1;\n}\n\n.panel-header {\n    display: flex;\n    align-items: center;\n    gap: 12px;\n    margin-bottom: 18px;\n}\n\n.status-dot {\n    width: 20px;\n    height: 20px;\n    border-radius: 999px;\n    background: radial-gradient(circle at 30% 20%, #f9fafb, #22c55e 55%, #15803d);\n    box-shadow:\n        0 0 0 1px rgba(34, 197, 94, 0.5),\n        0 0 26px rgba(34, 197, 94, 0.9);\n    position: relative;\n}\n\n.status-dot::after {\n    content: \"\";\n    position: absolute;\n    inset: -6px;\n    border-radius: inherit;\n    border: 2px solid rgba(34, 197, 94, 0.4);\n    opacity: 0.6;\n    animation: pulse-ring 2.1s ease-out infinite;\n}\n\n.title-group h1 {\n    font-size: 1.1rem;\n    letter-spacing: 0.08em;\n    text-transform: uppercase;\n    color: #f9fafb;\n    margin-bottom: 4px;\n}\n\n.title-group p {\n    font-size: 0.82rem;\n    color: var(--text-soft);\n}\n\n/* Form */\nform {\n    margin-bottom: 16px;\n    padding: 18px;\n    border-radius: var(--radius-lg);\n    border: 1px solid rgba(148, 163, 184, 0.55);\n    background:\n        radial-gradient(circle at top left, rgba(56, 189, 248, 0.15), transparent 55%),\n        radial-gradient(circle at bottom right, rgba(168, 85, 247, 0.18), transparent 60%),\n        rgba(15, 23, 42, 0.95);\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    gap: 12px;\n}\n\nbutton[type=\"submit\"] {\n    appearance: none;\n    border: none;\n    border-radius: 999px;\n    padding: 0.7rem 1.9rem;\n    font-size: 0.92rem;\n    font-weight: 550;\n    letter-spacing: 0.08em;\n    text-transform: uppercase;\n    background:\n        linear-gradient(135deg, #38bdf8, #0ea5e9),\n        radial-gradient(circle at top left, #e0f2fe, transparent 60%);\n    color: #0b1120;\n    position: relative;\n    cursor: pointer;\n    box-shadow:\n        0 10px 28px rgba(8, 47, 73, 0.9),\n        0 0 0 1px rgba(56, 189, 248, 0.6);\n    overflow: hidden;\n    transition:\n        transform var(--duration-fast) ease-out,\n        box-shadow var(--duration-fast) ease-out,\n        background var(--duration-fast) ease-out;\n}\n\nbutton[type=\"submit\"]::before {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background: radial-gradient(\n        circle at 0% 0%,\n        rgba(248, 250, 252, 0.8),\n        transparent 55%\n    );\n    opacity: 0;\n    transition: opacity var(--duration-fast) ease-out;\n}\n\nbutton[type=\"submit\"]::after {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background: linear-gradient(\n        120deg,\n        transparent 20%,\n        rgba(248, 250, 252, 0.7) 40%,\n        transparent 60%\n    );\n    transform: translateX(-120%);\n    opacity: 0.0;\n    pointer-events: none;\n}\n\nbutton[type=\"submit\"]:hover {\n    transform: translateY(-1px) scale(1.01);\n    box-shadow:\n        0 14px 32px rgba(8, 47, 73, 0.95),\n        0 0 0 1px rgba(125, 211, 252, 0.85);\n}\n\nbutton[type=\"submit\"]:hover::before {\n    opacity: 1;\n}\n\nbutton[type=\"submit\"]:hover::after {\n    animation: shine 0.9s ease-out forwards;\n}\n\nbutton[type=\"submit\"]:active {\n    transform: translateY(0) scale(0.99);\n    box-shadow:\n        0 6px 18px rgba(8, 47, 73, 0.85),\n        0 0 0 1px rgba(56, 189, 248, 0.8);\n}\n\n/* Footer hint */\n.hint {\n    display: flex;\n    gap: 10px;\n    align-items: flex-start;\n    padding: 10px 12px;\n    border-radius: 999px;\n    border: 1px solid rgba(148, 163, 184, 0.35);\n    background: linear-gradient(\n        120deg,\n        rgba(15, 23, 42, 0.98),\n        rgba(15, 23, 42, 0.9),\n        rgba(30, 64, 175, 0.45)\n    );\n    backdrop-filter: blur(14px);\n}\n\n.hint span {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 42px;\n    flex-shrink: 0;\n    font-size: 0.72rem;\n    text-transform: uppercase;\n    letter-spacing: 0.16em;\n    color: #e0f2fe;\n    background: radial-gradient(circle at top left, #38bdf8, #0ea5e9);\n    border-radius: 999px;\n    box-shadow:\n        0 0 0 1px rgba(59, 130, 246, 0.45),\n        0 0 18px rgba(59, 130, 246, 0.85);\n}\n\n.hint p {\n    font-size: 0.78rem;\n    color: var(--text-soft);\n}\n\n/* Reduced motion */\n@media (prefers-reduced-motion: reduce) {\n    * {\n        scroll-behavior: auto !important;\n        transition: none !important;\n        animation: none !important;\n    }\n}\n\n/* Keyframes */\n@keyframes orbit {\n    0% {\n        transform: rotate(0deg) translate3d(0, 0, 0);\n    }\n    100% {\n        transform: rotate(360deg) translate3d(0, 0, 0);\n    }\n}\n\n@keyframes pulse-ring {\n    0% {\n        transform: scale(0.7);\n        opacity: 0.85;\n    }\n    100% {\n        transform: scale(1.3);\n        opacity: 0;\n    }\n}\n\n@keyframes shine {\n    0% {\n        transform: translateX(-140%);\n        opacity: 0;\n    }\n    40% {\n        opacity: 0.75;\n    }\n    100% {\n        transform: translateX(140%);\n        opacity: 0;\n    }\n}\n``````preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <title>Preview Page</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n    <script type=\"module\" src=\"preview.js\"></script>\n</head>\n<body>\n    <main class=\"frame\">\n        <section class=\"panel\">\n            <header class=\"panel-header\">\n                <div class=\"status-dot\"></div>\n                <div class=\"title-group\">\n                    <h1>Form Preview</h1>\n                    <p>Submit to trigger preview behavior</p>\n                </div>\n            </header>\n            <form action=\"submit\" method=\"post\">\n                <button type=\"submit\">Submit</button>\n            </form>\n            <footer class=\"hint\">\n                <span>Tip</span>\n                <p>Use the submit button to simulate a preview submission.</p>\n            </footer>\n        </section>\n        <div class=\"ambient-orbit ambient-orbit--outer\"></div>\n        <div class=\"ambient-orbit ambient-orbit--inner\"></div>\n    </main>\n</body>\n</html>\n``````preview.js\nconst form = document.querySelector(\"form\");\nconst button = document.querySelector('button[type=\"submit\"]');\nconst panel = document.querySelector(\".panel\");\nconst statusDot = document.querySelector(\".status-dot\");\n\nconst STATE = {\n    idle: \"idle\",\n    submitting: \"submitting\",\n    success: \"success\",\n    error: \"error\"\n};\n\nlet currentState = STATE.idle;\nlet activeTimeout = null;\n\nconst setState = (nextState) => {\n    if (!form || !button || !panel || !statusDot) return;\n\n    currentState = nextState;\n    form.dataset.state = nextState;\n\n    clearTimeout(activeTimeout);\n\n    switch (nextState) {\n        case STATE.submitting: {\n            button.disabled = true;\n            button.textContent = \"Submitting...\";\n            panel.style.boxShadow =\n                \"0 0 0 1px rgba(56,189,248,0.6), 0 22px 55px rgba(8,47,73,0.95)\";\n            statusDot.style.background =\n                \"radial-gradient(circle at 30% 20%, #fef9c3, #facc15 55%, #eab308)\";\n            statusDot.style.boxShadow =\n                \"0 0 0 1px rgba(234,179,8,0.6), 0 0 26px rgba(250,204,21,0.98)\";\n            break;\n        }\n        case STATE.success: {\n            button.disabled = false;\n            button.textContent = \"Submitted\";\n            panel.style.boxShadow =\n                \"0 0 0 1px rgba(34,197,94,0.7), 0 26px 70px rgba(6,78,59,0.95)\";\n            statusDot.style.background =\n                \"radial-gradient(circle at 30% 20%, #ecfdf3, #22c55e 55%, #15803d)\";\n            statusDot.style.boxShadow =\n                \"0 0 0 1px rgba(34,197,94,0.6), 0 0 26px rgba(34,197,94,0.98)\";\n            activeTimeout = window.setTimeout(() => setState(STATE.idle), 1600);\n            break;\n        }\n        case STATE.error: {\n            button.disabled = false;\n            button.textContent = \"Try again\";\n            panel.style.boxShadow =\n                \"0 0 0 1px rgba(248,113,113,0.7), 0 24px 64px rgba(127,29,29,0.95)\";\n            statusDot.style.background =\n                \"radial-gradient(circle at 30% 20%, #fee2e2, #f97373 55%, #b91c1c)\";\n            statusDot.style.boxShadow =\n                \"0 0 0 1px rgba(248,113,113,0.75), 0 0 26px rgba(248,113,113,0.98)\";\n            activeTimeout = window.setTimeout(() => setState(STATE.idle), 1800);\n            break;\n        }\n        case STATE.idle:\n        default: {\n            button.disabled = false;\n            button.textContent = \"Submit\";\n            panel.style.boxShadow =\n                \"0 24px 80px rgba(15,23,42,0.95)\";\n            statusDot.style.background =\n                \"radial-gradient(circle at 30% 20%, #f9fafb, #22c55e 55%, #15803d)\";\n            statusDot.style.boxShadow =\n                \"0 0 0 1px rgba(34,197,94,0.5), 0 0 26px rgba(34,197,94,0.9)\";\n            break;\n        }\n    }\n};\n\nif (form && button) {\n    form.addEventListener(\"submit\", (event) => {\n        event.preventDefault();\n\n        if (currentState === STATE.submitting) return;\n\n        setState(STATE.submitting);\n\n        const delay = 900 + Math.random() * 800;\n        const shouldError = Math.random() < 0.2;\n\n        activeTimeout = window.setTimeout(() => {\n            if (shouldError) {\n                setState(STATE.error);\n            } else {\n                setState(STATE.success);\n            }\n        }, delay);\n    });\n\n    button.addEventListener(\"pointerdown\", () => {\n        panel.style.transform = \"translateY(1px) scale(0.995)\";\n    });\n\n    button.addEventListener(\"pointerup\", () => {\n        panel.style.transform = \"translateY(0) scale(1)\";\n    });\n\n    button.addEventListener(\"pointerleave\", () => {\n        panel.style.transform = \"translateY(0) scale(1)\";\n    });\n}\n\nwindow.addEventListener(\"beforeunload\", () => {\n    if (activeTimeout !== null) {\n        clearTimeout(activeTimeout);\n    }\n});\n```Class SurveyPreview (file 'common/SurveyPreview.js', used by 'preview.js') constructor params are: formSelector (string), title (string). Method 'prependQuestion(question)' and 'appendQuestion(question)' are used to prepend/append a 'question.root' to the form (got by param 'formSelector'). Create a SurveyPreview instance with data parsed from 'localStorage.data' and all questions should use preview mode in which config panel should be hidden and question can not be editable. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
common/SurveyPreview.js
import { Question } from "./Question.js";

export class SurveyPreview {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;

        const form = document.querySelector(this.formSelector);
        if (!form) {
            throw new Error(`Form not found for selector: ${this.formSelector}`);
        }
        this.form = form;
    }

    prependQuestion(question) {
        if (!this.form) return;
        this.form.prepend(question.root);
    }

    appendQuestion(question) {
        if (!this.form) return;
        this.form.appendChild(question.root);
    }

    static initFromLocalStorage(formSelector) {
        let dataRaw = null;
        try {
            dataRaw = localStorage.getItem("data");
        } catch {
            dataRaw = null;
        }

        if (!dataRaw) {
            return null;
        }

        let data;
        try {
            data = JSON.parse(dataRaw);
        } catch {
            return null;
        }

        if (!data || typeof data !== "object") {
            return null;
        }

        const title = typeof data.title === "string" ? data.title : "";
        const questions = Array.isArray(data.questions) ? data.questions : [];

        let instance;
        try {
            instance = new SurveyPreview(formSelector, title);
        } catch {
            return null;
        }

        questions.forEach((q) => {
            if (!q || typeof q !== "object") return;
            const qTitle = typeof q.title === "string" ? q.title : "";
            const qName = typeof q.name === "string" ? q.name : "";
            const question = new Question(qTitle, qName, true);
            instance.appendQuestion(question);
        });

        return instance;
    }
}
```
# task-5 1st Attempt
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
      "content": "```common/Question.js\nexport class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n\n        const fieldset = document.createElement(\"fieldset\");\n        fieldset.className = \"q\";\n        fieldset.id = name;\n\n        const legend = document.createElement(\"legend\");\n        legend.className = \"q-title\";\n        legend.textContent = title;\n\n        if (!preview) {\n            legend.contentEditable = \"true\";\n        }\n\n        const body = document.createElement(\"div\");\n        body.className = \"q-body\";\n\n        const config = document.createElement(\"div\");\n        config.className = \"q-config\";\n\n        if (preview) {\n            config.style.display = \"none\";\n        }\n\n        const removeButton = document.createElement(\"button\");\n        removeButton.type = \"button\";\n        removeButton.className = \"q-remove\";\n        removeButton.textContent = \"Remove\";\n\n        removeButton.addEventListener(\"click\", () => {\n            if (fieldset.parentElement) {\n                fieldset.parentElement.removeChild(fieldset);\n            }\n        });\n\n        config.appendChild(removeButton);\n\n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n        fieldset.appendChild(config);\n\n        this.root = fieldset;\n    }\n}\n``````common/SurveyDesign.js\nimport { Question } from \"./Question.js\";\n\nexport class SurveyDesign {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n\n        const form = document.querySelector(this.formSelector);\n        if (!form) {\n            throw new Error(`Form not found for selector: ${this.formSelector}`);\n        }\n        this.form = form;\n\n        const container = form.closest(\".container\");\n        this.container = container || null;\n\n        this.questionCounter = 0;\n        this.randomTitles = [\n            \"Favorite Features\",\n            \"User Feedback\",\n            \"Design Preferences\",\n            \"Interaction Notes\",\n            \"Accessibility Check\",\n            \"Performance Review\",\n            \"Layout Ideas\",\n            \"Color Scheme Thoughts\"\n        ];\n\n        this.addButton = document.createElement(\"button\");\n        this.addButton.type = \"button\";\n        this.addButton.className = \"add-question\";\n        this.addButton.textContent = \"Add Question\";\n\n        this.saveButton = document.createElement(\"button\");\n        this.saveButton.type = \"button\";\n        this.saveButton.className = \"save\";\n        this.saveButton.textContent = \"Save\";\n\n        this.previewButton = document.createElement(\"button\");\n        this.previewButton.type = \"button\";\n        this.previewButton.className = \"preview\";\n        this.previewButton.textContent = \"Preview\";\n\n        if (this.container) {\n            this.container.insertBefore(this.addButton, this.form);\n            this.container.insertBefore(this.saveButton, this.form);\n            this.container.insertBefore(this.previewButton, this.form);\n        } else {\n            this.form.parentElement?.insertBefore(this.addButton, this.form);\n            this.form.parentElement?.insertBefore(this.saveButton, this.form);\n            this.form.parentElement?.insertBefore(this.previewButton, this.form);\n        }\n\n        this.addButton.addEventListener(\"click\", () => {\n            this.questionCounter += 1;\n            const title = this.getRandomTitle();\n            const name = `question-${this.questionCounter}`;\n            const question = new Question(title, name);\n            this.prependQuestion(question);\n        });\n\n        this.saveButton.addEventListener(\"click\", () => {\n            this.saveSurvey();\n        });\n\n        this.previewButton.addEventListener(\"click\", () => {\n            const saved = this.saveSurvey();\n            if (saved) {\n                window.open(\"preview.html\", \"_blank\");\n            }\n        });\n    }\n\n    getRandomTitle() {\n        const index = Math.floor(Math.random() * this.randomTitles.length);\n        return this.randomTitles[index];\n    }\n\n    prependQuestion(question) {\n        if (!this.form) return;\n        this.form.prepend(question.root);\n    }\n\n    appendQuestion(question) {\n        if (!this.form) return;\n        this.form.appendChild(question.root);\n    }\n\n    collectSurveyData() {\n        if (!this.form) return null;\n\n        const questions = [];\n        const fieldsets = this.form.querySelectorAll(\"fieldset.q\");\n\n        fieldsets.forEach((fieldset) => {\n            const legend = fieldset.querySelector(\"legend.q-title\");\n            const title = legend ? legend.textContent || \"\" : \"\";\n            const name = fieldset.id || \"\";\n\n            questions.push({\n                className: \"Question\",\n                title,\n                name\n            });\n        });\n\n        return {\n            title: this.title,\n            questions\n        };\n    }\n\n    saveSurvey() {\n        const data = this.collectSurveyData();\n        if (!data) return false;\n\n        try {\n            localStorage.setItem(\"data\", JSON.stringify(data));\n            return true;\n        } catch {\n            return false;\n        }\n    }\n}\n``````common/SurveyPreview.js\nimport { Question } from \"./Question.js\";\n\nexport class SurveyPreview {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n\n        const form = document.querySelector(this.formSelector);\n        if (!form) {\n            throw new Error(`Form not found for selector: ${this.formSelector}`);\n        }\n        this.form = form;\n    }\n\n    prependQuestion(question) {\n        if (!this.form) return;\n        this.form.prepend(question.root);\n    }\n\n    appendQuestion(question) {\n        if (!this.form) return;\n        this.form.appendChild(question.root);\n    }\n\n    static initFromLocalStorage(formSelector) {\n        let dataRaw = null;\n        try {\n            dataRaw = localStorage.getItem(\"data\");\n        } catch {\n            dataRaw = null;\n        }\n\n        if (!dataRaw) {\n            return null;\n        }\n\n        let data;\n        try {\n            data = JSON.parse(dataRaw);\n        } catch {\n            return null;\n        }\n\n        if (!data || typeof data !== \"object\") {\n            return null;\n        }\n\n        const title = typeof data.title === \"string\" ? data.title : \"\";\n        const questions = Array.isArray(data.questions) ? data.questions : [];\n\n        let instance;\n        try {\n            instance = new SurveyPreview(formSelector, title);\n        } catch {\n            return null;\n        }\n\n        questions.forEach((q) => {\n            if (!q || typeof q !== \"object\") return;\n            const qTitle = typeof q.title === \"string\" ? q.title : \"\";\n            const qName = typeof q.name === \"string\" ? q.name : \"\";\n            const question = new Question(qTitle, qName, true);\n            instance.appendQuestion(question);\n        });\n\n        return instance;\n    }\n}\n``````design.css\n*,\n*::before,\n*::after {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\n:root {\n    --bg: #0f172a;\n    --bg-soft: #111827;\n    --accent: #38bdf8;\n    --accent-soft: rgba(56, 189, 248, 0.15);\n    --accent-strong: #0ea5e9;\n    --border-subtle: #1f2937;\n    --text-main: #e5e7eb;\n    --text-muted: #9ca3af;\n    --shadow-soft: 0 18px 45px rgba(15, 23, 42, 0.85);\n    --radius-xl: 18px;\n    --radius-lg: 12px;\n    --duration-fast: 160ms;\n    --duration-med: 220ms;\n    --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"SF Pro Text\",\n        \"Segoe UI\", sans-serif;\n}\n\nhtml,\nbody {\n    height: 100%;\n}\n\nbody {\n    background: radial-gradient(circle at top, #1e293b 0, #020617 55%, #000 100%);\n    color: var(--text-main);\n    font-family: var(--font-sans);\n    -webkit-font-smoothing: antialiased;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    padding: 24px;\n}\n\n.container {\n    width: 100%;\n    max-width: 480px;\n    background: radial-gradient(circle at top left, #1f2937 0, #020617 55%);\n    border-radius: var(--radius-xl);\n    border: 1px solid rgba(148, 163, 184, 0.16);\n    box-shadow: var(--shadow-soft);\n    padding: 24px 22px 22px;\n    position: relative;\n    overflow: hidden;\n}\n\n/* Glow accents */\n.container::before,\n.container::after {\n    content: \"\";\n    position: absolute;\n    border-radius: 999px;\n    filter: blur(38px);\n    opacity: 0.45;\n    pointer-events: none;\n}\n\n.container::before {\n    width: 220px;\n    height: 220px;\n    background: radial-gradient(circle, rgba(56, 189, 248, 0.7), transparent 70%);\n    top: -80px;\n    right: -60px;\n}\n\n.container::after {\n    width: 180px;\n    height: 180px;\n    background: radial-gradient(circle, rgba(96, 165, 250, 0.65), transparent 70%);\n    bottom: -70px;\n    left: -40px;\n}\n\n.container > * {\n    position: relative;\n    z-index: 1;\n}\n\nh1 {\n    font-size: 1.25rem;\n    letter-spacing: 0.03em;\n    text-transform: uppercase;\n    margin-bottom: 14px;\n    display: flex;\n    align-items: center;\n    gap: 10px;\n    color: #f9fafb;\n}\n\nh1::before {\n    content: \"\";\n    width: 22px;\n    height: 22px;\n    border-radius: 999px;\n    background: radial-gradient(circle at 30% 20%, #e0f2fe, #38bdf8 55%, #0369a1);\n    box-shadow: 0 0 0 1px rgba(56, 189, 248, 0.36), 0 0 28px rgba(56, 189, 248, 0.75);\n}\n\nform {\n    margin-top: 6px;\n    min-height: 140px;\n    border-radius: var(--radius-lg);\n    border: 1px dashed rgba(148, 163, 184, 0.48);\n    background:\n        radial-gradient(circle at top left, rgba(56, 189, 248, 0.18), transparent 55%),\n        radial-gradient(circle at bottom right, rgba(79, 70, 229, 0.14), transparent 55%),\n        linear-gradient(145deg, rgba(15, 23, 42, 0.96), rgba(2, 6, 23, 0.98));\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    color: var(--text-muted);\n    font-size: 0.9rem;\n    backdrop-filter: blur(18px);\n    position: relative;\n    overflow: hidden;\n}\n\nform::before {\n    content: \"Empty form layout\";\n    text-transform: uppercase;\n    font-size: 0.7rem;\n    letter-spacing: 0.16em;\n    color: rgba(148, 163, 184, 0.95);\n}\n\nform::after {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background-image: linear-gradient(\n            to right,\n            rgba(148, 163, 184, 0.18) 1px,\n            transparent 1px\n        ),\n        linear-gradient(to bottom, rgba(148, 163, 184, 0.18) 1px, transparent 1px);\n    background-size: 18px 18px;\n    opacity: 0.35;\n    mix-blend-mode: soft-light;\n    pointer-events: none;\n}\n\n/* Header detail line */\n.container::marker {\n    content: none;\n}\n\n/* Subtle top divider */\n.container::selection {\n    background: rgba(56, 189, 248, 0.35);\n}\n\n/* Interactive halo ring */\n.container:focus-within {\n    outline: none;\n    box-shadow:\n        0 0 0 1px rgba(148, 163, 184, 0.5),\n        0 0 0 1px rgba(56, 189, 248, 0.5),\n        var(--shadow-soft);\n    transition: box-shadow var(--duration-med) ease-out;\n}\n\n/* Reduce motion */\n@media (prefers-reduced-motion: reduce) {\n    * {\n        scroll-behavior: auto !important;\n        transition: none !important;\n        animation: none !important;\n    }\n}\n``````design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <title>Design Page</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n    <script type=\"module\" src=\"design.js\"></script>\n</head>\n<body>\n    <main class=\"container\">\n        <h1>Design Form</h1>\n        <form></form>\n    </main>\n</body>\n</html>\n``````design.js\nimport { SurveyDesign } from \"./common/SurveyDesign.js\";\n\nconst container = document.querySelector(\".container\");\nconst form = document.querySelector(\"form\");\n\nif (container && form) {\n    let angle = 0;\n\n    const updateGlow = (clientX, clientY) => {\n        const rect = container.getBoundingClientRect();\n        const x = clientX - rect.left;\n        const y = clientY - rect.top;\n\n        const percentX = x / rect.width;\n        const percentY = y / rect.height;\n\n        container.style.setProperty(\n            \"--pointer-x\",\n            `${Math.max(0, Math.min(1, percentX)) * 100}%`\n        );\n        container.style.setProperty(\n            \"--pointer-y\",\n            `${Math.max(0, Math.min(1, percentY)) * 100}%`\n        );\n\n        angle = (angle + 0.8) % 360;\n        form.style.borderImage =\n            `conic-gradient(from ${angle}deg, ` +\n            `rgba(56,189,248,0.85), rgba(129,140,248,0.9), rgba(56,189,248,0.85)) 1`;\n    };\n\n    const handlePointerMove = (event) => {\n        if (event.pointerType === \"mouse\" || event.pointerType === \"pen\") {\n            updateGlow(event.clientX, event.clientY);\n        }\n    };\n\n    const handleTouchMove = (event) => {\n        const touch = event.touches[0];\n        if (!touch) return;\n        updateGlow(touch.clientX, touch.clientY);\n    };\n\n    const resetGlow = () => {\n        container.style.removeProperty(\"--pointer-x\");\n        container.style.removeProperty(\"--pointer-y\");\n        form.style.borderImage = \"none\";\n    };\n\n    container.addEventListener(\"pointermove\", handlePointerMove);\n    container.addEventListener(\"pointerleave\", resetGlow);\n    container.addEventListener(\"touchmove\", handleTouchMove, { passive: true });\n    container.addEventListener(\"touchend\", resetGlow);\n\n    document.addEventListener(\"keydown\", (event) => {\n        if ((event.metaKey || event.ctrlKey) && event.key.toLowerCase() === \"k\") {\n            event.preventDefault();\n            container.scrollIntoView({ behavior: \"smooth\", block: \"center\" });\n        }\n    });\n\n    new SurveyDesign(\"form\", \"Design Form\");\n}\n``````preview.css\n*,\n*::before,\n*::after {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\n:root {\n    --bg: #020617;\n    --bg-elevated: #020617;\n    --ring: rgba(56, 189, 248, 0.35);\n    --ring-strong: rgba(56, 189, 248, 0.75);\n    --border-subtle: rgba(148, 163, 184, 0.35);\n    --text-main: #e5e7eb;\n    --text-soft: #9ca3af;\n    --accent: #38bdf8;\n    --accent-strong: #0ea5e9;\n    --accent-alt: #a855f7;\n    --danger: #f97373;\n    --radius-xl: 20px;\n    --radius-lg: 14px;\n    --shadow-soft: 0 24px 80px rgba(15, 23, 42, 0.95);\n    --duration-fast: 150ms;\n    --duration-med: 230ms;\n    --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"SF Pro Text\",\n        \"Segoe UI\", sans-serif;\n}\n\nhtml,\nbody {\n    height: 100%;\n}\n\nbody {\n    background:\n        radial-gradient(circle at top left, #1f2937 0, #020617 50%, #000 100%),\n        radial-gradient(circle at bottom right, #1e293b 0, #020617 55%, #000 100%);\n    color: var(--text-main);\n    font-family: var(--font-sans);\n    -webkit-font-smoothing: antialiased;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    padding: 26px;\n}\n\n.frame {\n    width: 100%;\n    max-width: 520px;\n    min-height: 260px;\n    position: relative;\n    display: flex;\n    align-items: stretch;\n    justify-content: center;\n}\n\n/* Ambient circular orbits */\n.ambient-orbit {\n    position: absolute;\n    border-radius: 999px;\n    border: 1px solid rgba(56, 189, 248, 0.2);\n    filter: blur(1px);\n    mix-blend-mode: screen;\n    pointer-events: none;\n    opacity: 0.6;\n    transform-origin: center center;\n    animation: orbit 34s linear infinite;\n}\n\n.ambient-orbit--outer {\n    width: 380px;\n    height: 380px;\n    left: 50%;\n    top: 50%;\n    translate: -50% -50%;\n    background: radial-gradient(\n        circle,\n        rgba(56, 189, 248, 0.35),\n        transparent 60%\n    );\n}\n\n.ambient-orbit--inner {\n    width: 260px;\n    height: 260px;\n    left: 50%;\n    top: 50%;\n    translate: -50% -50%;\n    border-color: rgba(168, 85, 247, 0.35);\n    background: radial-gradient(\n        circle,\n        rgba(168, 85, 247, 0.32),\n        transparent 65%\n    );\n    animation-direction: reverse;\n    animation-duration: 26s;\n}\n\n/* Main panel */\n.panel {\n    width: 100%;\n    background:\n        radial-gradient(circle at top left, #020617 0, #020617 45%, #000 100%),\n        linear-gradient(135deg, rgba(15, 23, 42, 0.96), rgba(3, 7, 18, 0.98));\n    border-radius: var(--radius-xl);\n    border: 1px solid rgba(148, 163, 184, 0.4);\n    box-shadow: var(--shadow-soft);\n    padding: 18px 18px 16px;\n    position: relative;\n    overflow: hidden;\n    backdrop-filter: blur(22px);\n}\n\n.panel::before {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background-image: radial-gradient(\n            circle at top right,\n            rgba(56, 189, 248, 0.45),\n            transparent 55%\n        ),\n        radial-gradient(\n            circle at bottom left,\n            rgba(79, 70, 229, 0.32),\n            transparent 60%\n        );\n    opacity: 0.85;\n    pointer-events: none;\n    mix-blend-mode: screen;\n}\n\n.panel::after {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background-image: linear-gradient(\n            to bottom,\n            rgba(148, 163, 184, 0.18) 1px,\n            transparent 1px\n        ),\n        linear-gradient(\n            to right,\n            rgba(148, 163, 184, 0.16) 1px,\n            transparent 1px\n        );\n    background-size: 16px 16px;\n    opacity: 0.28;\n    mix-blend-mode: soft-light;\n    pointer-events: none;\n}\n\n/* Content inside panel */\n.panel > * {\n    position: relative;\n    z-index: 1;\n}\n\n.panel-header {\n    display: flex;\n    align-items: center;\n    gap: 12px;\n    margin-bottom: 18px;\n}\n\n.status-dot {\n    width: 20px;\n    height: 20px;\n    border-radius: 999px;\n    background: radial-gradient(circle at 30% 20%, #f9fafb, #22c55e 55%, #15803d);\n    box-shadow:\n        0 0 0 1px rgba(34, 197, 94, 0.5),\n        0 0 26px rgba(34, 197, 94, 0.9);\n    position: relative;\n}\n\n.status-dot::after {\n    content: \"\";\n    position: absolute;\n    inset: -6px;\n    border-radius: inherit;\n    border: 2px solid rgba(34, 197, 94, 0.4);\n    opacity: 0.6;\n    animation: pulse-ring 2.1s ease-out infinite;\n}\n\n.title-group h1 {\n    font-size: 1.1rem;\n    letter-spacing: 0.08em;\n    text-transform: uppercase;\n    color: #f9fafb;\n    margin-bottom: 4px;\n}\n\n.title-group p {\n    font-size: 0.82rem;\n    color: var(--text-soft);\n}\n\n/* Form */\nform {\n    margin-bottom: 16px;\n    padding: 18px;\n    border-radius: var(--radius-lg);\n    border: 1px solid rgba(148, 163, 184, 0.55);\n    background:\n        radial-gradient(circle at top left, rgba(56, 189, 248, 0.15), transparent 55%),\n        radial-gradient(circle at bottom right, rgba(168, 85, 247, 0.18), transparent 60%),\n        rgba(15, 23, 42, 0.95);\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    gap: 12px;\n}\n\nbutton[type=\"submit\"] {\n    appearance: none;\n    border: none;\n    border-radius: 999px;\n    padding: 0.7rem 1.9rem;\n    font-size: 0.92rem;\n    font-weight: 550;\n    letter-spacing: 0.08em;\n    text-transform: uppercase;\n    background:\n        linear-gradient(135deg, #38bdf8, #0ea5e9),\n        radial-gradient(circle at top left, #e0f2fe, transparent 60%);\n    color: #0b1120;\n    position: relative;\n    cursor: pointer;\n    box-shadow:\n        0 10px 28px rgba(8, 47, 73, 0.9),\n        0 0 0 1px rgba(56, 189, 248, 0.6);\n    overflow: hidden;\n    transition:\n        transform var(--duration-fast) ease-out,\n        box-shadow var(--duration-fast) ease-out,\n        background var(--duration-fast) ease-out;\n}\n\nbutton[type=\"submit\"]::before {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background: radial-gradient(\n        circle at 0% 0%,\n        rgba(248, 250, 252, 0.8),\n        transparent 55%\n    );\n    opacity: 0;\n    transition: opacity var(--duration-fast) ease-out;\n}\n\nbutton[type=\"submit\"]::after {\n    content: \"\";\n    position: absolute;\n    inset: 0;\n    background: linear-gradient(\n        120deg,\n        transparent 20%,\n        rgba(248, 250, 252, 0.7) 40%,\n        transparent 60%\n    );\n    transform: translateX(-120%);\n    opacity: 0.0;\n    pointer-events: none;\n}\n\nbutton[type=\"submit\"]:hover {\n    transform: translateY(-1px) scale(1.01);\n    box-shadow:\n        0 14px 32px rgba(8, 47, 73, 0.95),\n        0 0 0 1px rgba(125, 211, 252, 0.85);\n}\n\nbutton[type=\"submit\"]:hover::before {\n    opacity: 1;\n}\n\nbutton[type=\"submit\"]:hover::after {\n    animation: shine 0.9s ease-out forwards;\n}\n\nbutton[type=\"submit\"]:active {\n    transform: translateY(0) scale(0.99);\n    box-shadow:\n        0 6px 18px rgba(8, 47, 73, 0.85),\n        0 0 0 1px rgba(56, 189, 248, 0.8);\n}\n\n/* Footer hint */\n.hint {\n    display: flex;\n    gap: 10px;\n    align-items: flex-start;\n    padding: 10px 12px;\n    border-radius: 999px;\n    border: 1px solid rgba(148, 163, 184, 0.35);\n    background: linear-gradient(\n        120deg,\n        rgba(15, 23, 42, 0.98),\n        rgba(15, 23, 42, 0.9),\n        rgba(30, 64, 175, 0.45)\n    );\n    backdrop-filter: blur(14px);\n}\n\n.hint span {\n    display: inline-flex;\n    align-items: center;\n    justify-content: center;\n    width: 42px;\n    flex-shrink: 0;\n    font-size: 0.72rem;\n    text-transform: uppercase;\n    letter-spacing: 0.16em;\n    color: #e0f2fe;\n    background: radial-gradient(circle at top left, #38bdf8, #0ea5e9);\n    border-radius: 999px;\n    box-shadow:\n        0 0 0 1px rgba(59, 130, 246, 0.45),\n        0 0 18px rgba(59, 130, 246, 0.85);\n}\n\n.hint p {\n    font-size: 0.78rem;\n    color: var(--text-soft);\n}\n\n/* Reduced motion */\n@media (prefers-reduced-motion: reduce) {\n    * {\n        scroll-behavior: auto !important;\n        transition: none !important;\n        animation: none !important;\n    }\n}\n\n/* Keyframes */\n@keyframes orbit {\n    0% {\n        transform: rotate(0deg) translate3d(0, 0, 0);\n    }\n    100% {\n        transform: rotate(360deg) translate3d(0, 0, 0);\n    }\n}\n\n@keyframes pulse-ring {\n    0% {\n        transform: scale(0.7);\n        opacity: 0.85;\n    }\n    100% {\n        transform: scale(1.3);\n        opacity: 0;\n    }\n}\n\n@keyframes shine {\n    0% {\n        transform: translateX(-140%);\n        opacity: 0;\n    }\n    40% {\n        opacity: 0.75;\n    }\n    100% {\n        transform: translateX(140%);\n        opacity: 0;\n    }\n}\n``````preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <title>Preview Page</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n    <script type=\"module\" src=\"preview.js\"></script>\n</head>\n<body>\n    <main class=\"frame\">\n        <section class=\"panel\">\n            <header class=\"panel-header\">\n                <div class=\"status-dot\"></div>\n                <div class=\"title-group\">\n                    <h1>Form Preview</h1>\n                    <p>Submit to trigger preview behavior</p>\n                </div>\n            </header>\n            <form action=\"submit\" method=\"post\">\n                <button type=\"submit\">Submit</button>\n            </form>\n            <footer class=\"hint\">\n                <span>Tip</span>\n                <p>Use the submit button to simulate a preview submission.</p>\n            </footer>\n        </section>\n        <div class=\"ambient-orbit ambient-orbit--outer\"></div>\n        <div class=\"ambient-orbit ambient-orbit--inner\"></div>\n    </main>\n</body>\n</html>\n``````preview.js\nconst form = document.querySelector(\"form\");\nconst button = document.querySelector('button[type=\"submit\"]');\nconst panel = document.querySelector(\".panel\");\nconst statusDot = document.querySelector(\".status-dot\");\n\nconst STATE = {\n    idle: \"idle\",\n    submitting: \"submitting\",\n    success: \"success\",\n    error: \"error\"\n};\n\nlet currentState = STATE.idle;\nlet activeTimeout = null;\n\nconst setState = (nextState) => {\n    if (!form || !button || !panel || !statusDot) return;\n\n    currentState = nextState;\n    form.dataset.state = nextState;\n\n    clearTimeout(activeTimeout);\n\n    switch (nextState) {\n        case STATE.submitting: {\n            button.disabled = true;\n            button.textContent = \"Submitting...\";\n            panel.style.boxShadow =\n                \"0 0 0 1px rgba(56,189,248,0.6), 0 22px 55px rgba(8,47,73,0.95)\";\n            statusDot.style.background =\n                \"radial-gradient(circle at 30% 20%, #fef9c3, #facc15 55%, #eab308)\";\n            statusDot.style.boxShadow =\n                \"0 0 0 1px rgba(234,179,8,0.6), 0 0 26px rgba(250,204,21,0.98)\";\n            break;\n        }\n        case STATE.success: {\n            button.disabled = false;\n            button.textContent = \"Submitted\";\n            panel.style.boxShadow =\n                \"0 0 0 1px rgba(34,197,94,0.7), 0 26px 70px rgba(6,78,59,0.95)\";\n            statusDot.style.background =\n                \"radial-gradient(circle at 30% 20%, #ecfdf3, #22c55e 55%, #15803d)\";\n            statusDot.style.boxShadow =\n                \"0 0 0 1px rgba(34,197,94,0.6), 0 0 26px rgba(34,197,94,0.98)\";\n            activeTimeout = window.setTimeout(() => setState(STATE.idle), 1600);\n            break;\n        }\n        case STATE.error: {\n            button.disabled = false;\n            button.textContent = \"Try again\";\n            panel.style.boxShadow =\n                \"0 0 0 1px rgba(248,113,113,0.7), 0 24px 64px rgba(127,29,29,0.95)\";\n            statusDot.style.background =\n                \"radial-gradient(circle at 30% 20%, #fee2e2, #f97373 55%, #b91c1c)\";\n            statusDot.style.boxShadow =\n                \"0 0 0 1px rgba(248,113,113,0.75), 0 0 26px rgba(248,113,113,0.98)\";\n            activeTimeout = window.setTimeout(() => setState(STATE.idle), 1800);\n            break;\n        }\n        case STATE.idle:\n        default: {\n            button.disabled = false;\n            button.textContent = \"Submit\";\n            panel.style.boxShadow =\n                \"0 24px 80px rgba(15,23,42,0.95)\";\n            statusDot.style.background =\n                \"radial-gradient(circle at 30% 20%, #f9fafb, #22c55e 55%, #15803d)\";\n            statusDot.style.boxShadow =\n                \"0 0 0 1px rgba(34,197,94,0.5), 0 0 26px rgba(34,197,94,0.9)\";\n            break;\n        }\n    }\n};\n\nif (form && button) {\n    form.addEventListener(\"submit\", (event) => {\n        event.preventDefault();\n\n        if (currentState === STATE.submitting) return;\n\n        setState(STATE.submitting);\n\n        const delay = 900 + Math.random() * 800;\n        const shouldError = Math.random() < 0.2;\n\n        activeTimeout = window.setTimeout(() => {\n            if (shouldError) {\n                setState(STATE.error);\n            } else {\n                setState(STATE.success);\n            }\n        }, delay);\n    });\n\n    button.addEventListener(\"pointerdown\", () => {\n        panel.style.transform = \"translateY(1px) scale(0.995)\";\n    });\n\n    button.addEventListener(\"pointerup\", () => {\n        panel.style.transform = \"translateY(0) scale(1)\";\n    });\n\n    button.addEventListener(\"pointerleave\", () => {\n        panel.style.transform = \"translateY(0) scale(1)\";\n    });\n}\n\nwindow.addEventListener(\"beforeunload\", () => {\n    if (activeTimeout !== null) {\n        clearTimeout(activeTimeout);\n    }\n});\n```Class SurveyPreview (file 'common/SurveyPreview.js', used by 'preview.js') constructor params are: formSelector (string), title (string). Method 'prependQuestion(question)' and 'appendQuestion(question)' are used to prepend/append a 'question.root' to the form (got by param 'formSelector'). Create a SurveyPreview instance with data parsed from 'localStorage.data' and all questions should use preview mode in which config panel should be hidden and question can not be editable. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Question.js,common/SurveyDesign.js,common/SurveyPreview.js,design.css,design.html,design.js,preview.css,preview.html,preview.js for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/survey@0.0.1 test\n> npx @web-bench/test-util 5\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec \nRunning 18 tests using 9 workers\n  1) [chromium] › test/task-5.spec.js:40:1 › preview question, readonly title, no config ───────────\n    Error: expect(locator).not.toHaveAttribute(expected) failed\n    Locator: locator('.q-title')\n    Expected: not \"true\"\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"not toHaveAttribute\" with timeout 5000ms\n      - waiting for locator('.q-title')\n      47 |   await expect(previewPage.locator('.q-config')).toBeHidden()\n      48 |   const title = previewPage.locator('.q-title')\n    > 49 |   await expect(title).not.toHaveAttribute('contenteditable', 'true')\n         |                           ^\n      50 |   await title.click({ force: true })\n      51 |   await expect(title).not.toHaveAttribute('contenteditable', 'true')\n      52 | })\n        at ./task-5.spec.js:49:27\n    Error Context: test-results/task-5-preview-question-readonly-title-no-config-chromium/error-context.md\n  2) [chromium] › test/task-5.spec.js:28:1 › preview questions ─────────────────────────────────────\n    Error: expect(locator).toHaveCount(expected) failed\n    Locator:  locator('fieldset.q')\n    Expected: 2\n    Received: 0\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveCount\" with timeout 5000ms\n      - waiting for locator('fieldset.q')\n        9 × locator resolved to 0 elements\n          - unexpected value \"0\"\n      35 |\n      36 |   const previewPage = await previewPagePromise\n    > 37 |   await expect(previewPage.locator('fieldset.q')).toHaveCount(2)\n         |                                                   ^\n      38 | })\n      39 |\n      40 | test('preview question, readonly title, no config', async ({ page: designPage, context }) => {\n        at ./task-5.spec.js:37:51\n    Error Context: test-results/task-5-preview-questions-chromium/error-context.md\n  2 failed\n    [chromium] › test/task-5.spec.js:28:1 › preview questions ──────────────────────────────────────\n    [chromium] › test/task-5.spec.js:40:1 › preview question, readonly title, no config ────────────\n  16 passed (6.4s)"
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
/absolute/path/to/common/Question.js
export class Question {
    constructor(title, name, preview = false) {
        this.title = title;
        this.name = name;
        this.preview = preview;

        const fieldset = document.createElement("fieldset");
        fieldset.className = "q";
        fieldset.id = name;

        const legend = document.createElement("legend");
        legend.className = "q-title";
        legend.textContent = title;

        if (!preview) {
            legend.contentEditable = "true";
        }

        const body = document.createElement("div");
        body.className = "q-body";

        const config = document.createElement("div");
        config.className = "q-config";

        if (preview) {
            config.style.display = "none";
        }

        const removeButton = document.createElement("button");
        removeButton.type = "button";
        removeButton.className = "q-remove";
        removeButton.textContent = "Remove";

        removeButton.addEventListener("click", () => {
            if (fieldset.parentElement) {
                fieldset.parentElement.removeChild(fieldset);
            }
        });

        config.appendChild(removeButton);

        fieldset.appendChild(legend);
        fieldset.appendChild(body);
        fieldset.appendChild(config);

        this.root = fieldset;
    }
}
```
```javascript
/absolute/path/to/common/SurveyDesign.js
import { Question } from "./Question.js";

export class SurveyDesign {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;

        const form = document.querySelector(this.formSelector);
        if (!form) {
            throw new Error(`Form not found for selector: ${this.formSelector}`);
        }
        this.form = form;

        const container = form.closest(".container");
        this.container = container || null;

        this.questionCounter = 0;
        this.randomTitles = [
            "Favorite Features",
            "User Feedback",
            "Design Preferences",
            "Interaction Notes",
            "Accessibility Check",
            "Performance Review",
            "Layout Ideas",
            "Color Scheme Thoughts"
        ];

        this.addButton = document.createElement("button");
        this.addButton.type = "button";
        this.addButton.className = "add-question";
        this.addButton.textContent = "Add Question";

        this.saveButton = document.createElement("button");
        this.saveButton.type = "button";
        this.saveButton.className = "save";
        this.saveButton.textContent = "Save";

        this.previewButton = document.createElement("button");
        this.previewButton.type = "button";
        this.previewButton.className = "preview";
        this.previewButton.textContent = "Preview";

        if (this.container) {
            this.container.insertBefore(this.addButton, this.form);
            this.container.insertBefore(this.saveButton, this.form);
            this.container.insertBefore(this.previewButton, this.form);
        } else {
            this.form.parentElement?.insertBefore(this.addButton, this.form);
            this.form.parentElement?.insertBefore(this.saveButton, this.form);
            this.form.parentElement?.insertBefore(this.previewButton, this.form);
        }

        this.addButton.addEventListener("click", () => {
            this.questionCounter += 1;
            const title = this.getRandomTitle();
            const name = `question-${this.questionCounter}`;
            const question = new Question(title, name);
            this.prependQuestion(question);
        });

        this.saveButton.addEventListener("click", () => {
            this.saveSurvey();
        });

        this.previewButton.addEventListener("click", () => {
            const saved = this.saveSurvey();
            if (saved) {
                window.open("preview.html", "_blank");
            }
        });
    }

    getRandomTitle() {
        const index = Math.floor(Math.random() * this.randomTitles.length);
        return this.randomTitles[index];
    }

    prependQuestion(question) {
        if (!this.form) return;
        this.form.prepend(question.root);
    }

    appendQuestion(question) {
        if (!this.form) return;
        this.form.appendChild(question.root);
    }

    collectSurveyData() {
        if (!this.form) return null;

        const questions = [];
        const fieldsets = this.form.querySelectorAll("fieldset.q");

        fieldsets.forEach((fieldset) => {
            const legend = fieldset.querySelector("legend.q-title");
            const title = legend ? legend.textContent || "" : "";
            const name = fieldset.id || "";

            questions.push({
                className: "Question",
                title,
                name
            });
        });

        return {
            title: this.title,
            questions
        };
    }

    saveSurvey() {
        const data = this.collectSurveyData();
        if (!data) return false;

        try {
            localStorage.setItem("data", JSON.stringify(data));
            return true;
        } catch {
            return false;
        }
    }
}
```
```javascript
/absolute/path/to/common/SurveyPreview.js
import { Question } from "./Question.js";

export class SurveyPreview {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;

        const form = document.querySelector(this.formSelector);
        if (!form) {
            throw new Error(`Form not found for selector: ${this.formSelector}`);
        }
        this.form = form;
    }

    prependQuestion(question) {
        if (!this.form) return;
        this.form.prepend(question.root);
    }

    appendQuestion(question) {
        if (!this.form) return;
        this.form.appendChild(question.root);
    }

    static initFromLocalStorage(formSelector) {
        let dataRaw = null;
        try {
            dataRaw = localStorage.getItem("data");
        } catch {
            dataRaw = null;
        }

        if (!dataRaw) {
            return null;
        }

        let data;
        try {
            data = JSON.parse(dataRaw);
        } catch {
            return null;
        }

        if (!data || typeof data !== "object") {
            return null;
        }

        const title = typeof data.title === "string" ? data.title : "";
        const questions = Array.isArray(data.questions) ? data.questions : [];

        let instance;
        try {
            instance = new SurveyPreview(formSelector, title);
        } catch {
            return null;
        }

        questions.forEach((q) => {
            if (!q || typeof q !== "object") return;
            const qTitle = typeof q.title === "string" ? q.title : "";
            const qName = typeof q.name === "string" ? q.name : "";
            const question = new Question(qTitle, qName, true);
            instance.appendQuestion(question);
        });

        return instance;
    }
}
```
```css
/absolute/path/to/design.css
*,
*::before,
*::after {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

:root {
    --bg: #0f172a;
    --bg-soft: #111827;
    --accent: #38bdf8;
    --accent-soft: rgba(56, 189, 248, 0.15);
    --accent-strong: #0ea5e9;
    --border-subtle: #1f2937;
    --text-main: #e5e7eb;
    --text-muted: #9ca3af;
    --shadow-soft: 0 18px 45px rgba(15, 23, 42, 0.85);
    --radius-xl: 18px;
    --radius-lg: 12px;
    --duration-fast: 160ms;
    --duration-med: 220ms;
    --font-sans: system-ui, -apple-system, BlinkMacSystemFont, "SF Pro Text",
        "Segoe UI", sans-serif;
}

html,
body {
    height: 100%;
}

body {
    background: radial-gradient(circle at top, #1e293b 0, #020617 55%, #000 100%);
    color: var(--text-main);
    font-family: var(--font-sans);
    -webkit-font-smoothing: antialiased;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 24px;
}

.container {
    width: 100%;
    max-width: 480px;
    background: radial-gradient(circle at top left, #1f2937 0, #020617 55%);
    border-radius: var(--radius-xl);
    border: 1px solid rgba(148, 163, 184, 0.16);
    box-shadow: var(--shadow-soft);
    padding: 24px 22px 22px;
    position: relative;
    overflow: hidden;
}

/* Glow accents */
.container::before,
.container::after {
    content: "";
    position: absolute;
    border-radius: 999px;
    filter: blur(38px);
    opacity: 0.45;
    pointer-events: none;
}

.container::before {
    width: 220px;
    height: 220px;
    background: radial-gradient(circle, rgba(56, 189, 248, 0.7), transparent 70%);
    top: -80px;
    right: -60px;
}

.container::after {
    width: 180px;
    height: 180px;
    background: radial-gradient(circle, rgba(96, 165, 250, 0.65), transparent 70%);
    bottom: -70px;
    left: -40px;
}

.container > * {
    position: relative;
    z-index: 1;
}

h1 {
    font-size: 1.25rem;
    letter-spacing: 0.03em;
    text-transform: uppercase;
    margin-bottom: 14px;
    display: flex;
    align-items: center;
    gap: 10px;
    color: #f9fafb;
}

h1::before {
    content: "";
    width: 22px;
    height: 22px;
    border-radius: 999px;
    background: radial-gradient(circle at 30% 20%, #e0f2fe, #38bdf8 55%, #0369a1);
    box-shadow: 0 0 0 1px rgba(56, 189, 248, 0.36), 0 0 28px rgba(56, 189, 248, 0.75);
}

form {
    margin-top: 6px;
    min-height: 140px;
    border-radius: var(--radius-lg);
    border: 1px dashed rgba(148, 163, 184, 0.48);
    background:
        radial-gradient(circle at top left, rgba(56, 189, 248, 0.18), transparent 55%),
        radial-gradient(circle at bottom right, rgba(79, 70, 229, 0.14), transparent 55%),
        linear-gradient(145deg, rgba(15, 23, 42, 0.96), rgba(2, 6, 23, 0.98));
    display: flex;
    align-items: center;
    justify-content: center;
    color: var(--text-muted);
    font-size: 0.9rem;
    backdrop-filter: blur(18px);
    position: relative;
    overflow: hidden;
}

form::before {
    content: "Empty form layout";
    text-transform: uppercase;
    font-size: 0.7rem;
    letter-spacing: 0.16em;
    color: rgba(148, 163, 184, 0.95);
}

form::after {
    content: "";
    position: absolute;
    inset: 0;
    background-image: linear-gradient(
            to right,
            rgba(148, 163, 184, 0.18) 1px,
            transparent 1px
        ),
        linear-gradient(to bottom, rgba(148, 163, 184, 0.18) 1px, transparent 1px);
    background-size: 18px 18px;
    opacity: 0.35;
    mix-blend-mode: soft-light;
    pointer-events: none;
}

/* Header detail line */
.container::marker {
    content: none;
}

/* Subtle top divider */
.container::selection {
    background: rgba(56, 189, 248, 0.35);
}

/* Interactive halo ring */
.container:focus-within {
    outline: none;
    box-shadow:
        0 0 0 1px rgba(148, 163, 184, 0.5),
        0 0 0 1px rgba(56, 189, 248, 0.5),
        var(--shadow-soft);
    transition: box-shadow var(--duration-med) ease-out;
}

/* Reduce motion */
@media (prefers-reduced-motion: reduce) {
    * {
        scroll-behavior: auto !important;
        transition: none !important;
        animation: none !important;
    }
}
```
```html
/absolute/path/to/design.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Design Page</title>
    <link rel="stylesheet" href="design.css">
    <script type="module" src="design.js"></script>
</head>
<body>
    <main class="container">
        <h1>Design Form</h1>
        <form></form>
    </main>
</body>
</html>
```
```javascript
/absolute/path/to/design.js
import { SurveyDesign } from "./common/SurveyDesign.js";

const container = document.querySelector(".container");
const form = document.querySelector("form");

if (container && form) {
    let angle = 0;

    const updateGlow = (clientX, clientY) => {
        const rect = container.getBoundingClientRect();
        const x = clientX - rect.left;
        const y = clientY - rect.top;

        const percentX = x / rect.width;
        const percentY = y / rect.height;

        container.style.setProperty(
            "--pointer-x",
            `${Math.max(0, Math.min(1, percentX)) * 100}%`
        );
        container.style.setProperty(
            "--pointer-y",
            `${Math.max(0, Math.min(1, percentY)) * 100}%`
        );

        angle = (angle + 0.8) % 360;
        form.style.borderImage =
            `conic-gradient(from ${angle}deg, ` +
            `rgba(56,189,248,0.85), rgba(129,140,248,0.9), rgba(56,189,248,0.85)) 1`;
    };

    const handlePointerMove = (event) => {
        if (event.pointerType === "mouse" || event.pointerType === "pen") {
            updateGlow(event.clientX, event.clientY);
        }
    };

    const handleTouchMove = (event) => {
        const touch = event.touches[0];
        if (!touch) return;
        updateGlow(touch.clientX, touch.clientY);
    };

    const resetGlow = () => {
        container.style.removeProperty("--pointer-x");
        container.style.removeProperty("--pointer-y");
        form.style.borderImage = "none";
    };

    container.addEventListener("pointermove", handlePointerMove);
    container.addEventListener("pointerleave", resetGlow);
    container.addEventListener("touchmove", handleTouchMove, { passive: true });
    container.addEventListener("touchend", resetGlow);

    document.addEventListener("keydown", (event) => {
        if ((event.metaKey || event.ctrlKey) && event.key.toLowerCase() === "k") {
            event.preventDefault();
            container.scrollIntoView({ behavior: "smooth", block: "center" });
        }
    });

    new SurveyDesign("form", "Design Form");
}
```
```css
/absolute/path/to/preview.css
*,
*::before,
*::after {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

:root {
    --bg: #020617;
    --bg-elevated: #020617;
    --ring: rgba(56, 189, 248, 0.35);
    --ring-strong: rgba(56, 189, 248, 0.75);
    --border-subtle: rgba(148, 163, 184, 0.35);
    --text-main: #e5e7eb;
    --text-soft: #9ca3af;
    --accent: #38bdf8;
    --accent-strong: #0ea5e9;
    --accent-alt: #a855f7;
    --danger: #f97373;
    --radius-xl: 20px;
    --radius-lg: 14px;
    --shadow-soft: 0 24px 80px rgba(15, 23, 42, 0.95);
    --duration-fast: 150ms;
    --duration-med: 230ms;
    --font-sans: system-ui, -apple-system, BlinkMacSystemFont, "SF Pro Text",
        "Segoe UI", sans-serif;
}

html,
body {
    height: 100%;
}

body {
    background:
        radial-gradient(circle at top left, #1f2937 0, #020617 50%, #000 100%),
        radial-gradient(circle at bottom right, #1e293b 0, #020617 55%, #000 100%);
    color: var(--text-main);
    font-family: var(--font-sans);
    -webkit-font-smoothing: antialiased;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 26px;
}

.frame {
    width: 100%;
    max-width: 520px;
    min-height: 260px;
    position: relative;
    display: flex;
    align-items: stretch;
    justify-content: center;
}

/* Ambient circular orbits */
.ambient-orbit {
    position: absolute;
    border-radius: 999px;
    border: 1px solid rgba(56, 189, 248, 0.2);
    filter: blur(1px);
    mix-blend-mode: screen;
    pointer-events: none;
    opacity: 0.6;
    transform-origin: center center;
    animation: orbit 34s linear infinite;
}

.ambient-orbit--outer {
    width: 380px;
    height: 380px;
    left: 50%;
    top: 50%;
    translate: -50% -50%;
    background: radial-gradient(
        circle,
        rgba(56, 189, 248, 0.35),
        transparent 60%
    );
}

.ambient-orbit--inner {
    width: 260px;
    height: 260px;
    left: 50%;
    top: 50%;
    translate: -50% -50%;
    border-color: rgba(168, 85, 247, 0.35);
    background: radial-gradient(
        circle,
        rgba(168, 85, 247, 0.32),
        transparent 65%
    );
    animation-direction: reverse;
    animation-duration: 26s;
}

/* Main panel */
.panel {
    width: 100%;
    background:
        radial-gradient(circle at top left, #020617 0, #020617 45%, #000 100%),
        linear-gradient(135deg, rgba(15, 23, 42, 0.96), rgba(3, 7, 18, 0.98));
    border-radius: var(--radius-xl);
    border: 1px solid rgba(148, 163, 184, 0.4);
    box-shadow: var(--shadow-soft);
    padding: 18px 18px 16px;
    position: relative;
    overflow: hidden;
    backdrop-filter: blur(22px);
}

.panel::before {
    content: "";
    position: absolute;
    inset: 0;
    background-image: radial-gradient(
            circle at top right,
            rgba(56, 189, 248, 0.45),
            transparent 55%
        ),
        radial-gradient(
            circle at bottom left,
            rgba(79, 70, 229, 0.32),
            transparent 60%
        );
    opacity: 0.85;
    pointer-events: none;
    mix-blend-mode: screen;
}

.panel::after {
    content: "";
    position: absolute;
    inset: 0;
    background-image: linear-gradient(
            to bottom,
            rgba(148, 163, 184, 0.18) 1px,
            transparent 1px
        ),
        linear-gradient(
            to right,
            rgba(148, 163, 184, 0.16) 1px,
            transparent 1px
        );
    background-size: 16px 16px;
    opacity: 0.28;
    mix-blend-mode: soft-light;
    pointer-events: none;
}

/* Content inside panel */
.panel > * {
    position: relative;
    z-index: 1;
}

.panel-header {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-bottom: 18px;
}

.status-dot {
    width: 20px;
    height: 20px;
    border-radius: 999px;
    background: radial-gradient(circle at 30% 20%, #f9fafb, #22c55e 55%, #15803d);
    box-shadow:
        0 0 0 1px rgba(34, 197, 94, 0.5),
        0 0 26px rgba(34, 197, 94, 0.9);
    position: relative;
}

.status-dot::after {
    content: "";
    position: absolute;
    inset: -6px;
    border-radius: inherit;
    border: 2px solid rgba(34, 197, 94, 0.4);
    opacity: 0.6;
    animation: pulse-ring 2.1s ease-out infinite;
}

.title-group h1 {
    font-size: 1.1rem;
    letter-spacing: 0.08em;
    text-transform: uppercase;
    color: #f9fafb;
    margin-bottom: 4px;
}

.title-group p {
    font-size: 0.82rem;
    color: var(--text-soft);
}

/* Form */
form {
    margin-bottom: 16px;
    padding: 18px;
    border-radius: var(--radius-lg);
    border: 1px solid rgba(148, 163, 184, 0.55);
    background:
        radial-gradient(circle at top left, rgba(56, 189, 248, 0.15), transparent 55%),
        radial-gradient(circle at bottom right, rgba(168, 85, 247, 0.18), transparent 60%),
        rgba(15, 23, 42, 0.95);
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 12px;
}

button[type="submit"] {
    appearance: none;
    border: none;
    border-radius: 999px;
    padding: 0.7rem 1.9rem;
    font-size: 0.92rem;
    font-weight: 550;
    letter-spacing: 0.08em;
    text-transform: uppercase;
    background:
        linear-gradient(135deg, #38bdf8, #0ea5e9),
        radial-gradient(circle at top left, #e0f2fe, transparent 60%);
    color: #0b1120;
    position: relative;
    cursor: pointer;
    box-shadow:
        0 10px 28px rgba(8, 47, 73, 0.9),
        0 0 0 1px rgba(56, 189, 248, 0.6);
    overflow: hidden;
    transition:
        transform var(--duration-fast) ease-out,
        box-shadow var(--duration-fast) ease-out,
        background var(--duration-fast) ease-out;
}

button[type="submit"]::before {
    content: "";
    position: absolute;
    inset: 0;
    background: radial-gradient(
        circle at 0% 0%,
        rgba(248, 250, 252, 0.8),
        transparent 55%
    );
    opacity: 0;
    transition: opacity var(--duration-fast) ease-out;
}

button[type="submit"]::after {
    content: "";
    position: absolute;
    inset: 0;
    background: linear-gradient(
        120deg,
        transparent 20%,
        rgba(248, 250, 252, 0.7) 40%,
        transparent 60%
    );
    transform: translateX(-120%);
    opacity: 0.0;
    pointer-events: none;
}

button[type="submit"]:hover {
    transform: translateY(-1px) scale(1.01);
    box-shadow:
        0 14px 32px rgba(8, 47, 73, 0.95),
        0 0 0 1px rgba(125, 211, 252, 0.85);
}

button[type="submit"]:hover::before {
    opacity: 1;
}

button[type="submit"]:hover::after {
    animation: shine 0.9s ease-out forwards;
}

button[type="submit"]:active {
    transform: translateY(0) scale(0.99);
    box-shadow:
        0 6px 18px rgba(8, 47, 73, 0.85),
        0 0 0 1px rgba(56, 189, 248, 0.8);
}

/* Footer hint */
.hint {
    display: flex;
    gap: 10px;
    align-items: flex-start;
    padding: 10px 12px;
    border-radius: 999px;
    border: 1px solid rgba(148, 163, 184, 0.35);
    background: linear-gradient(
        120deg,
        rgba(15, 23, 42, 0.98),
        rgba(15, 23, 42, 0.9),
        rgba(30, 64, 175, 0.45)
    );
    backdrop-filter: blur(14px);
}

.hint span {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 42px;
    flex-shrink: 0;
    font-size: 0.72rem;
    text-transform: uppercase;
    letter-spacing: 0.16em;
    color: #e0f2fe;
    background: radial-gradient(circle at top left, #38bdf8, #0ea5e9);
    border-radius: 999px;
    box-shadow:
        0 0 0 1px rgba(59, 130, 246, 0.45),
        0 0 18px rgba(59, 130, 246, 0.85);
}

.hint p {
    font-size: 0.78rem;
    color: var(--text-soft);
}

/* Reduced motion */
@media (prefers-reduced-motion: reduce) {
    * {
        scroll-behavior: auto !important;
        transition: none !important;
        animation: none !important;
    }
}

/* Keyframes */
@keyframes orbit {
    0% {
        transform: rotate(0deg) translate3d(0, 0, 0);
    }
    100% {
        transform: rotate(360deg) translate3d(0, 0, 0);
    }
}

@keyframes pulse-ring {
    0% {
        transform: scale(0.7);
        opacity: 0.85;
    }
    100% {
        transform: scale(1.3);
        opacity: 0;
    }
}

@keyframes shine {
    0% {
        transform: translateX(-140%);
        opacity: 0;
    }
    40% {
        opacity: 0.75;
    }
    100% {
        transform: translateX(140%);
        opacity: 0;
    }
}
```
```html
/absolute/path/to/preview.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Preview Page</title>
    <link rel="stylesheet" href="preview.css">
    <script type="module" src="preview.js"></script>
</head>
<body>
    <main class="frame">
        <section class="panel">
            <header class="panel-header">
                <div class="status-dot"></div>
                <div class="title-group">
                    <h1>Form Preview</h1>
                    <p>Submit to trigger preview behavior</p>
                </div>
            </header>
            <form action="submit" method="post">
                <button type="submit">Submit</button>
            </form>
            <footer class="hint">
                <span>Tip</span>
                <p>Use the submit button to simulate a preview submission.</p>
            </footer>
        </section>
        <div class="ambient-orbit ambient-orbit--outer"></div>
        <div class="ambient-orbit ambient-orbit--inner"></div>
    </main>
</body>
</html>
```
```javascript
/absolute/path/to/preview.js
import { SurveyPreview } from "./common/SurveyPreview.js";

const form = document.querySelector("form");
const button = document.querySelector('button[type="submit"]');
const panel = document.querySelector(".panel");
const statusDot = document.querySelector(".status-dot");

if (form) {
    SurveyPreview.initFromLocalStorage("form");
}

const STATE = {
    idle: "idle",
    submitting: "submitting",
    success: "success",
    error: "error"
};

let currentState = STATE.idle;
let activeTimeout = null;

const setState = (nextState) => {
    if (!form || !button || !panel || !statusDot) return;

    currentState = nextState;
    form.dataset.state = nextState;

    clearTimeout(activeTimeout);

    switch (nextState) {
        case STATE.submitting: {
            button.disabled = true;
            button.textContent = "Submitting...";
            panel.style.boxShadow =
                "0 0 0 1px rgba(56,189,248,0.6), 0 22px 55px rgba(8,47,73,0.95)";
            statusDot.style.background =
                "radial-gradient(circle at 30% 20%, #fef9c3, #facc15 55%, #eab308)";
            statusDot.style.boxShadow =
                "0 0 0 1px rgba(234,179,8,0.6), 0 0 26px rgba(250,204,21,0.98)";
            break;
        }
        case STATE.success: {
            button.disabled = false;
            button.textContent = "Submitted";
            panel.style.boxShadow =
                "0 0 0 1px rgba(34,197,94,0.7), 0 26px 70px rgba(6,78,59,0.95)";
            statusDot.style.background =
                "radial-gradient(circle at 30% 20%, #ecfdf3, #22c55e 55%, #15803d)";
            statusDot.style.boxShadow =
                "0 0 0 1px rgba(34,197,94,0.6), 0 0 26px rgba(34,197,94,0.98)";
            activeTimeout = window.setTimeout(() => setState(STATE.idle), 1600);
            break;
        }
        case STATE.error: {
            button.disabled = false;
            button.textContent = "Try again";
            panel.style.boxShadow =
                "0 0 0 1px rgba(248,113,113,0.7), 0 24px 64px rgba(127,29,29,0.95)";
            statusDot.style.background =
                "radial-gradient(circle at 30% 20%, #fee2e2, #f97373 55%, #b91c1c)";
            statusDot.style.boxShadow =
                "0 0 0 1px rgba(248,113,113,0.75), 0 0 26px rgba(248,113,113,0.98)";
            activeTimeout = window.setTimeout(() => setState(STATE.idle), 1800);
            break;
        }
        case STATE.idle:
        default: {
            button.disabled = false;
            button.textContent = "Submit";
            panel.style.boxShadow =
                "0 24px 80px rgba(15,23,42,0.95)";
            statusDot.style.background =
                "radial-gradient(circle at 30% 20%, #f9fafb, #22c55e 55%, #15803d)";
            statusDot.style.boxShadow =
                "0 0 0 1px rgba(34,197,94,0.5), 0 0 26px rgba(34,197,94,0.9)";
            break;
        }
    }
};

if (form && button) {
    form.addEventListener("submit", (event) => {
        event.preventDefault();

        if (currentState === STATE.submitting) return;

        setState(STATE.submitting);

        const delay = 900 + Math.random() * 800;
        const shouldError = Math.random() < 0.2;

        activeTimeout = window.setTimeout(() => {
            if (shouldError) {
                setState(STATE.error);
            } else {
                setState(STATE.success);
            }
        }, delay);
    });

    button.addEventListener("pointerdown", () => {
        panel.style.transform = "translateY(1px) scale(0.995)";
    });

    button.addEventListener("pointerup", () => {
        panel.style.transform = "translateY(0) scale(1)";
    });

    button.addEventListener("pointerleave", () => {
        panel.style.transform = "translateY(0) scale(1)";
    });
}

window.addEventListener("beforeunload", () => {
    if (activeTimeout !== null) {
        clearTimeout(activeTimeout);
    }
});
```
