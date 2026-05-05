# init 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: frontend-design\ndescription: Create distinctive, production-grade frontend interfaces with high design quality. Use this skill when the user asks to build web components, pages, artifacts, posters, or applications (examples include websites, landing pages, dashboards, React components, HTML/CSS layouts, or when styling/beautifying any web UI). Generates creative, polished code and UI design that avoids generic AI aesthetics.\nlicense: Complete terms in LICENSE.txt\n---\n\nThis skill guides creation of distinctive, production-grade frontend interfaces that avoid generic \"AI slop\" aesthetics. Implement real working code with exceptional attention to aesthetic details and creative choices.\n\nThe user provides frontend requirements: a component, page, application, or interface to build. They may include context about the purpose, audience, or technical constraints.\n\n## Design Thinking\n\nBefore coding, understand the context and commit to a BOLD aesthetic direction:\n- **Purpose**: What problem does this interface solve? Who uses it?\n- **Tone**: Pick an extreme: brutally minimal, maximalist chaos, retro-futuristic, organic/natural, luxury/refined, playful/toy-like, editorial/magazine, brutalist/raw, art deco/geometric, soft/pastel, industrial/utilitarian, etc. There are so many flavors to choose from. Use these for inspiration but design one that is true to the aesthetic direction.\n- **Constraints**: Technical requirements (framework, performance, accessibility).\n- **Differentiation**: What makes this UNFORGETTABLE? What's the one thing someone will remember?\n\n**CRITICAL**: Choose a clear conceptual direction and execute it with precision. Bold maximalism and refined minimalism both work - the key is intentionality, not intensity.\n\nThen implement working code (HTML/CSS/JS, React, Vue, etc.) that is:\n- Production-grade and functional\n- Visually striking and memorable\n- Cohesive with a clear aesthetic point-of-view\n- Meticulously refined in every detail\n\n## Frontend Aesthetics Guidelines\n\nFocus on:\n- **Typography**: Choose fonts that are beautiful, unique, and interesting. Avoid generic fonts like Arial and Inter; opt instead for distinctive choices that elevate the frontend's aesthetics; unexpected, characterful font choices. Pair a distinctive display font with a refined body font.\n- **Color & Theme**: Commit to a cohesive aesthetic. Use CSS variables for consistency. Dominant colors with sharp accents outperform timid, evenly-distributed palettes.\n- **Motion**: Use animations for effects and micro-interactions. Prioritize CSS-only solutions for HTML. Use Motion library for React when available. Focus on high-impact moments: one well-orchestrated page load with staggered reveals (animation-delay) creates more delight than scattered micro-interactions. Use scroll-triggering and hover states that surprise.\n- **Spatial Composition**: Unexpected layouts. Asymmetry. Overlap. Diagonal flow. Grid-breaking elements. Generous negative space OR controlled density.\n- **Backgrounds & Visual Details**: Create atmosphere and depth rather than defaulting to solid colors. Add contextual effects and textures that match the overall aesthetic. Apply creative forms like gradient meshes, noise textures, geometric patterns, layered transparencies, dramatic shadows, decorative borders, custom cursors, and grain overlays.\n\nNEVER use generic AI-generated aesthetics like overused font families (Inter, Roboto, Arial, system fonts), cliched color schemes (particularly purple gradients on white backgrounds), predictable layouts and component patterns, and cookie-cutter design that lacks context-specific character.\n\nInterpret creatively and make unexpected choices that feel genuinely designed for the context. No design should be the same. Vary between light and dark themes, different fonts, different aesthetics. NEVER converge on common choices (Space Grotesk, for example) across generations.\n\n**IMPORTANT**: Match implementation complexity to the aesthetic vision. Maximalist designs need elaborate code with extensive animations and effects. Minimalist or refined designs need restraint, precision, and careful attention to spacing, typography, and subtle details. Elegance comes from executing the vision well.\n\nRemember: Claude is capable of extraordinary creative work. Don't hold back, show what can truly be created when thinking outside the box and committing fully to a distinctive vision.\n\n"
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
  <title>Design Lab</title>
  <link rel="stylesheet" href="design.css">
  <script type="module" src="design.js"></script>
</head>
<body>
  <div class="page-shell">
    <aside class="side-rail">
      <div class="brand-mark">
        <span class="brand-badge">DL-07</span>
        <span class="brand-title">Design Lab</span>
      </div>
      <div class="rail-section">
        <h2 class="rail-label">Mode</h2>
        <button class="rail-chip rail-chip--active" data-theme="noir">Noir</button>
        <button class="rail-chip" data-theme="sand">Sand</button>
        <button class="rail-chip" data-theme="neon">Neon</button>
      </div>
      <div class="rail-section">
        <h2 class="rail-label">Grid</h2>
        <button class="rail-toggle" data-grid-toggle>
          <span class="rail-toggle__dot"></span>
          <span class="rail-toggle__label">Show layout grid</span>
        </button>
      </div>
      <div class="rail-footer">
        <span class="rail-hint">Press <kbd>G</kbd> to toggle grid</span>
      </div>
    </aside>

    <main class="canvas-shell">
      <header class="canvas-header">
        <div class="header-meta">
          <span class="meta-pill">Form blueprint</span>
          <span class="meta-coord" data-cursor-readout>–, –</span>
        </div>
        <div class="header-actions">
          <button class="ghost-button" data-randomize>
            Shuffle layout
          </button>
          <button class="primary-button" data-open-preview>
            Open Preview →
          </button>
        </div>
      </header>

      <section class="canvas-stage">
        <div class="grid-overlay" data-grid></div>

        <div class="card-stack">
          <article class="canvas-card canvas-card--primary" data-draggable>
            <div class="card-chrome">
              <div class="chrome-dots">
                <span></span><span></span><span></span>
              </div>
              <span class="chrome-label">/design.html</span>
            </div>
            <div class="card-body">
              <h1 class="page-title">Form shell</h1>
              <p class="page-subtitle">
                This is the structural sandbox. The form below is intentionally empty;
                your fields live in another universe.
              </p>

              <div class="form-shell" data-shell>
                <div class="shell-caption">
                  <span class="caption-label">FORM</span>
                  <span class="caption-meta">static | accepts styling only</span>
                </div>
                <form class="design-form">
                </form>
              </div>

              <p class="microcopy">
                Configure visuals, rhythm, and atmosphere here. Content will be injected
                when you switch to preview mode.
              </p>
            </div>
          </article>

          <article class="canvas-card canvas-card--accent" data-draggable>
            <div class="card-chrome card-chrome--soft">
              <span class="chrome-label">Live theming</span>
            </div>
            <div class="card-body card-body--compact">
              <ul class="theme-list">
                <li>
                  <span class="theme-dot theme-dot--noir"></span>
                  <span class="theme-name">Noir blueprint</span>
                  <span class="theme-meta">High contrast · Grid lines</span>
                </li>
                <li>
                  <span class="theme-dot theme-dot--sand"></span>
                  <span class="theme-name">Desert proof</span>
                  <span class="theme-meta">Soft ink · Paper grain</span>
                </li>
                <li>
                  <span class="theme-dot theme-dot--neon"></span>
                  <span class="theme-name">Signal noise</span>
                  <span class="theme-meta">Glare · Chromatic edges</span>
                </li>
              </ul>
            </div>
          </article>
        </div>
      </section>
    </main>
  </div>
</body>
</html>
```

```css
design.css
:root {
  --bg: #050508;
  --bg-elevated: #101018;
  --bg-soft: #131320;
  --fg: #f5f5fb;
  --fg-muted: #9a9ab8;
  --accent: #ffcc57;
  --accent-soft: rgba(255, 204, 87, 0.14);
  --accent-strong: #ffd978;
  --border-subtle: rgba(255, 255, 255, 0.06);
  --border-strong: rgba(255, 255, 255, 0.18);
  --shadow-soft: 0 28px 80px rgba(0, 0, 0, 0.8);
  --radius-lg: 22px;
  --radius-md: 999px;
  --grid-color: rgba(255, 255, 255, 0.03);
  --noise-opacity: 0.12;
  --transition-fast: 160ms cubic-bezier(0.33, 1, 0.68, 1);
  --transition-med: 260ms cubic-bezier(0.22, 0.61, 0.36, 1);
  --font-display: "DM Serif Display", "Bodoni MT", "Times New Roman", serif;
  --font-sans: "IBM Plex Sans", system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
}

*,
*::before,
*::after {
  box-sizing: border-box;
}

html,
body {
  margin: 0;
  padding: 0;
  height: 100%;
}

body {
  font-family: var(--font-sans);
  color: var(--fg);
  background:
    radial-gradient(circle at 0% 0%, #15152a 0, transparent 46%),
    radial-gradient(circle at 100% 100%, #3b1e40 0, transparent 50%),
    radial-gradient(circle at 50% 120%, #313154 0, transparent 60%),
    #050508;
  background-attachment: fixed;
  -webkit-font-smoothing: antialiased;
  display: flex;
}

/* Layout shell */

.page-shell {
  display: grid;
  grid-template-columns: minmax(220px, 280px) minmax(0, 1fr);
  width: 100%;
  height: 100vh;
  color: var(--fg);
}

/* Side rail */

.side-rail {
  border-right: 1px solid var(--border-subtle);
  padding: 20px 18px 18px;
  display: flex;
  flex-direction: column;
  gap: 28px;
  position: relative;
  backdrop-filter: blur(18px);
  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.03), transparent 55%);
}

.side-rail::before {
  content: "";
  position: absolute;
  inset: 0;
  background-image: linear-gradient(
      135deg,
      rgba(255, 255, 255, 0.08),
      transparent 18%,
      transparent 82%,
      rgba(255, 255, 255, 0.14)
    );
  opacity: 0.09;
  mix-blend-mode: screen;
  pointer-events: none;
}

.brand-mark {
  display: flex;
  flex-direction: column;
  gap: 8px;
  margin-bottom: 8px;
  position: relative;
  z-index: 1;
}

.brand-badge {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  font-size: 11px;
  letter-spacing: 0.26em;
  text-transform: uppercase;
  border-radius: 999px;
  padding: 5px 12px;
  border: 1px solid rgba(255, 255, 255, 0.18);
  background: radial-gradient(circle at 0 0, rgba(255, 231, 173, 0.32), transparent 60%);
  box-shadow:
    inset 0 0 0 1px rgba(5, 5, 8, 0.8),
    0 8px 20px rgba(0, 0, 0, 0.8);
}

.brand-title {
  font-family: var(--font-display);
  font-size: 26px;
  letter-spacing: 0.12em;
  text-transform: uppercase;
  color: var(--accent-strong);
}

.rail-section {
  position: relative;
  z-index: 1;
  padding: 8px 0 6px;
  border-top: 1px solid rgba(255, 255, 255, 0.04);
}

.rail-label {
  font-size: 11px;
  text-transform: uppercase;
  letter-spacing: 0.22em;
  color: var(--fg-muted);
  margin: 0 0 10px;
}

.rail-chip {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  border-radius: 999px;
  border: 1px solid var(--border-subtle);
  padding: 6px 12px;
  font-size: 11px;
  text-transform: uppercase;
  letter-spacing: 0.16em;
  color: var(--fg-muted);
  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.04), transparent 60%);
  cursor: pointer;
  transition:
    border-color var(--transition-fast),
    color var(--transition-fast),
    background var(--transition-fast),
    transform var(--transition-fast);
}

.rail-chip:hover {
  border-color: rgba(255, 255, 255, 0.22);
  color: var(--fg);
  transform: translateY(-1px);
}

.rail-chip--active {
  border-color: rgba(255, 204, 87, 0.9);
  background: linear-gradient(135deg, rgba(255, 204, 87, 0.2), rgba(108, 81, 23, 0.25));
  color: var(--accent-strong);
}

.rail-toggle {
  display: inline-flex;
  align-items: center;
  gap: 10px;
  border-radius: 999px;
  padding: 5px 10px;
  border: 1px dashed rgba(255, 255, 255, 0.26);
  background: rgba(5, 5, 8, 0.7);
  color: var(--fg-muted);
  font-size: 11px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  cursor: pointer;
  transition:
    border-color var(--transition-fast),
    background var(--transition-fast),
    color var(--transition-fast);
}

.rail-toggle__dot {
  width: 13px;
  height: 13px;
  border-radius: 999px;
  border: 1px solid rgba(255, 255, 255, 0.4);
  box-shadow: 0 0 0 1px rgba(5, 5, 8, 0.8), 0 0 16px rgba(255, 255, 255, 0.2) inset;
  background: radial-gradient(circle at 30% 30%, #fff7d5, #c6a33c);
}

.rail-toggle__label {
  white-space: nowrap;
}

.rail-toggle[data-active="true"] {
  border-style: solid;
  color: var(--accent-strong);
  background: rgba(255, 204, 87, 0.06);
}

.rail-footer {
  margin-top: auto;
  padding-top: 18px;
  border-top: 1px solid rgba(255, 255, 255, 0.05);
  font-size: 11px;
  color: var(--fg-muted);
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 8px;
  position: relative;
  z-index: 1;
}

.rail-hint kbd {
  display: inline-flex;
  border-radius: 4px;
  padding: 2px 5px;
  border: 1px solid rgba(255, 255, 255, 0.26);
  font-size: 10px;
  font-family: inherit;
}

/* Main canvas */

.canvas-shell {
  position: relative;
  overflow: hidden;
  padding: 18px 20px 20px;
}

.canvas-shell::before {
  content: "";
  position: absolute;
  inset: 0;
  opacity: var(--noise-opacity);
  pointer-events: none;
  background-image: url("data:image/svg+xml,%3Csvg viewBox='0 0 160 160' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.8' numOctaves='3' stitchTiles='noStitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)' opacity='0.45'/%3E%3C/svg%3E");
  mix-blend-mode: soft-light;
}

.canvas-header {
  position: relative;
  z-index: 1;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 18px;
  margin-bottom: 18px;
}

.header-meta {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.meta-pill {
  display: inline-flex;
  align-items: center;
  padding: 3px 10px;
  border-radius: 999px;
  border: 1px solid var(--border-subtle);
  font-size: 11px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  color: var(--fg-muted);
  background: rgba(5, 5, 8, 0.75);
}

.meta-coord {
  font-size: 11px;
  letter-spacing: 0.08em;
  text-transform: uppercase;
  color: rgba(154, 154, 184, 0.85);
}

.header-actions {
  display: flex;
  align-items: center;
  gap: 10px;
}

.ghost-button,
.primary-button {
  border-radius: 999px;
  border: 1px solid var(--border-subtle);
  background: rgba(5, 5, 8, 0.82);
  color: var(--fg);
  padding: 8px 14px;
  font-size: 12px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  display: inline-flex;
  align-items: center;
  gap: 8px;
  cursor: pointer;
  transition:
    background var(--transition-fast),
    border-color var(--transition-fast),
    transform var(--transition-fast),
    box-shadow var(--transition-fast);
}

.ghost-button:hover {
  border-color: rgba(255, 255, 255, 0.28);
  background: rgba(12, 12, 22, 0.96);
  transform: translateY(-1px);
  box-shadow: 0 12px 30px rgba(0, 0, 0, 0.65);
}

.primary-button {
  border-color: rgba(255, 204, 87, 0.8);
  background: radial-gradient(circle at 0 0, rgba(255, 204, 87, 0.4), rgba(110, 80, 9, 0.8));
  box-shadow:
    0 14px 40px rgba(0, 0, 0, 0.9),
    0 0 0 1px rgba(5, 5, 8, 0.6) inset;
}

.primary-button:hover {
  transform: translateY(-1px);
  border-color: #ffe39d;
  box-shadow:
    0 20px 60px rgba(0, 0, 0, 0.95),
    0 0 18px rgba(255, 213, 132, 0.5);
}

/* Stage */

.canvas-stage {
  position: relative;
  height: calc(100% - 60px);
  border-radius: 26px;
  border: 1px solid rgba(255, 255, 255, 0.06);
  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.03), transparent 60%),
    radial-gradient(circle at 100% 100%, rgba(255, 204, 87, 0.06), transparent 60%),
    rgba(5, 5, 8, 0.84);
  box-shadow: var(--shadow-soft);
  padding: 18px;
  overflow: hidden;
}

.grid-overlay {
  position: absolute;
  inset: 0;
  opacity: 0;
  pointer-events: none;
  transition: opacity var(--transition-med);
  background-image:
    linear-gradient(to right, var(--grid-color) 1px, transparent 1px),
    linear-gradient(to bottom, var(--grid-color) 1px, transparent 1px);
  background-size: 30px 30px;
}

.grid-overlay[data-visible="true"] {
  opacity: 1;
}

/* Card stack */

.card-stack {
  position: relative;
  width: 100%;
  height: 100%;
}

.canvas-card {
  position: absolute;
  inset: 24px;
  border-radius: var(--radius-lg);
  border: 1px solid var(--border-subtle);
  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.05), transparent 65%),
    rgba(9, 9, 17, 0.95);
  box-shadow: 0 26px 70px rgba(0, 0, 0, 0.9);
  display: flex;
  flex-direction: column;
  overflow: hidden;
  cursor: grab;
  transform-origin: 50% 50%;
  transition:
    transform var(--transition-med),
    box-shadow var(--transition-med),
    border-color var(--transition-med),
    background var(--transition-med);
}

.canvas-card--primary {
  transform: translate(-12px, 4px) rotate(-0.6deg);
  z-index: 2;
}

.canvas-card--accent {
  transform: translate(40%, -14px) rotate(4deg) scale(0.78);
  max-width: 280px;
  right: 32px;
  inset-inline-start: auto;
  border-style: dashed;
  background: radial-gradient(circle at 110% 0, rgba(255, 204, 87, 0.18), transparent 60%),
    rgba(20, 13, 9, 0.96);
}

.canvas-card:active {
  cursor: grabbing;
}

.card-chrome {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 9px 12px;
  border-bottom: 1px solid rgba(255, 255, 255, 0.06);
  background: linear-gradient(to bottom, rgba(255, 255, 255, 0.08), transparent);
}

.card-chrome--soft {
  background: linear-gradient(to bottom, rgba(255, 215, 140, 0.22), transparent);
}

.chrome-dots {
  display: inline-flex;
  gap: 6px;
}

.chrome-dots span {
  width: 8px;
  height: 8px;
  border-radius: 999px;
  background: radial-gradient(circle at 30% 30%, #fff7d0, #e29a5a);
  box-shadow: 0 0 0 1px rgba(5, 5, 8, 0.9);
}

.chrome-label {
  font-size: 11px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  color: rgba(204, 200, 184, 0.9);
}

.card-body {
  padding: 18px 20px 20px;
  display: flex;
  flex-direction: column;
  gap: 14px;
}

.card-body--compact {
  gap: 8px;
}

.page-title {
  font-family: var(--font-display);
  font-size: 30px;
  letter-spacing: 0.19em;
  text-transform: uppercase;
  margin: 0;
}

.page-subtitle {
  margin: 0;
  max-width: 420px;
  font-size: 13px;
  line-height: 1.6;
  color: var(--fg-muted);
}

/* Form shell */

.form-shell {
  position: relative;
  margin-top: 2px;
  border-radius: 18px;
  border: 1px dashed rgba(255, 255, 255, 0.18);
  padding: 14px 14px 18px;
  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.06), transparent 65%),
    rgba(9, 9, 17, 0.9);
  box-shadow: inset 0 0 0 1px rgba(5, 5, 8, 0.9);
}

.shell-caption {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 10px;
  margin-bottom: 8px;
}

.caption-label {
  font-size: 10px;
  letter-spacing: 0.22em;
  text-transform: uppercase;
  color: rgba(213, 210, 196, 0.9);
}

.caption-meta {
  font-size: 10px;
  letter-spacing: 0.16em;
  text-transform: uppercase;
  color: rgba(154, 154, 184, 0.8);
}

.design-form {
  min-height: 110px;
  border-radius: 14px;
  border: 1px dashed rgba(255, 255, 255, 0.2);
  background-image: repeating-linear-gradient(
      135deg,
      rgba(255, 255, 255, 0.04),
      rgba(255, 255, 255, 0.04) 1px,
      transparent 1px,
      transparent 6px
    );
  background-color: rgba(5, 5, 8, 0.85);
}

/* Microcopy */

.microcopy {
  margin-top: 2px;
  font-size: 11px;
  letter-spacing: 0.08em;
  text-transform: uppercase;
  color: rgba(154, 154, 184, 0.85);
}

/* Theme reference */

.theme-list {
  list-style: none;
  padding: 0;
  margin: 0;
  display: grid;
  gap: 10px;
}

.theme-list li {
  display: grid;
  grid-template-columns: auto 1fr;
  grid-template-rows: auto auto;
  column-gap: 8px;
  row-gap: 0;
  align-items: center;
  padding: 6px 8px;
  border-radius: 12px;
  border: 1px solid rgba(255, 255, 255, 0.08);
  background: rgba(12, 10, 6, 0.9);
}

.theme-dot {
  grid-row: span 2;
  width: 16px;
  height: 16px;
  border-radius: 999px;
  box-shadow:
    0 0 0 1px rgba(5, 5, 8, 0.9),
    0 0 12px rgba(0, 0, 0, 0.7);
}

.theme-dot--noir {
  background: conic-gradient(from 210deg, #ffffff, #9fa3d9, #454567, #010108, #ffffff);
}

.theme-dot--sand {
  background: conic-gradient(from 90deg, #f5e2c0, #c69b63, #8b5a2b, #f5e2c0);
}

.theme-dot--neon {
  background: conic-gradient(from 180deg, #ffed75, #ff7fd1, #58f0ff, #ffed75);
}

.theme-name {
  font-size: 12px;
  letter-spacing: 0.14em;
  text-transform: uppercase;
}

.theme-meta {
  font-size: 10px;
  color: rgba(206, 198, 182, 0.85);
  letter-spacing: 0.08em;
  text-transform: uppercase;
}

/* Theme variants */

[data-theme="sand"] body {
  --bg: #14100c;
  --bg-elevated: #211910;
  --bg-soft: #231b12;
  --fg: #f8f0e6;
  --fg-muted: #9e8870;
  --accent: #e9b86d;
  --accent-soft: rgba(233, 184, 109, 0.2);
  --accent-strong: #ffd38b;
  --border-subtle: rgba(248, 240, 230, 0.12);
  --border-strong: rgba(248, 240, 230, 0.28);
  --grid-color: rgba(233, 184, 109, 0.12);
}

[data-theme="neon"] body {
  --bg: #020010;
  --bg-elevated: #05001c;
  --bg-soft: #050024;
  --fg: #f6f9ff;
  --fg-muted: #8790c0;
  --accent: #60f6ff;
  --accent-soft: rgba(96, 246, 255, 0.18);
  --accent-strong: #b9f9ff;
  --border-subtle: rgba(152, 208, 255, 0.22);
  --border-strong: rgba(188, 239, 255, 0.6);
  --grid-color: rgba(96, 246, 255, 0.2);
}

/* Drag interaction elevation */

.canvas-card[data-elevated="true"] {
  transform: translate(-16px, 0) rotate(-1.2deg) scale(1.01);
  border-color: rgba(255, 255, 255, 0.2);
  box-shadow: 0 32px 90px rgba(0, 0, 0, 0.95);
}

/* Responsive */

@media (max-width: 960px) {
  .page-shell {
    grid-template-columns: minmax(0, 1fr);
  }

  .side-rail {
    display: none;
  }

  .canvas-shell {
    padding: 14px;
  }

  .canvas-stage {
    padding: 12px;
  }

  .canvas-card--accent {
    display: none;
  }

  .canvas-card--primary {
    inset: 16px;
    transform: none;
  }
}

@media (max-width: 640px) {
  .canvas-card {
    border-radius: 20px;
  }

  .page-title {
    font-size: 22px;
  }

  .page-subtitle {
    font-size: 12px;
  }

  .canvas-header {
    flex-direction: column-reverse;
    align-items: flex-start;
  }

  .header-actions {
    width: 100%;
  }

  .header-actions button {
    flex: 1;
    justify-content: center;
  }
}
```

```javascript
design.js
const root = document.documentElement;
const body = document.body;
const grid = document.querySelector("[data-grid]");
const gridToggle = document.querySelector("[data-grid-toggle]");
const themeButtons = document.querySelectorAll(".rail-chip");
const cursorReadout = document.querySelector("[data-cursor-readout]");
const openPreviewBtn = document.querySelector("[data-open-preview]");
const randomizeBtn = document.querySelector("[data-randomize]");
const draggableCards = document.querySelectorAll("[data-draggable]");

// Theme switching using data-theme on html element
const applyTheme = themeName => {
  document.documentElement.setAttribute("data-theme", themeName);
};

themeButtons.forEach(button => {
  button.addEventListener("click", () => {
    const themeName = button.getAttribute("data-theme") || "noir";

    themeButtons.forEach(b => b.classList.remove("rail-chip--active"));
    button.classList.add("rail-chip--active");

    applyTheme(themeName);
  });
});

// Grid toggle via button + keyboard
const setGridVisible = visible => {
  if (!grid) return;
  if (visible) {
    grid.setAttribute("data-visible", "true");
    gridToggle?.setAttribute("data-active", "true");
  } else {
    grid.removeAttribute("data-visible");
    gridToggle?.setAttribute("data-active", "false");
  }
};

gridToggle?.addEventListener("click", () => {
  const isActive = gridToggle.getAttribute("data-active") === "true";
  setGridVisible(!isActive);
});

window.addEventListener("keydown", event => {
  if (event.key.toLowerCase() === "g") {
    const isVisible = grid?.getAttribute("data-visible") === "true";
    setGridVisible(!isVisible);
  }
});

// Cursor readout inside canvas
const canvasStage = document.querySelector(".canvas-stage");
if (canvasStage && cursorReadout) {
  const rectCache = { left: 0, top: 0 };

  const updateRect = () => {
    const r = canvasStage.getBoundingClientRect();
    rectCache.left = r.left;
    rectCache.top = r.top;
  };

  updateRect();
  window.addEventListener("resize", updateRect);

  canvasStage.addEventListener("mousemove", event => {
    const x = Math.max(0, event.clientX - rectCache.left);
    const y = Math.max(0, event.clientY - rectCache.top);
    const snap = value => Math.round(value / 10) * 10;
    cursorReadout.textContent = `${snap(x)}px, ${snap(y)}px`;
  });

  canvasStage.addEventListener("mouseleave", () => {
    cursorReadout.textContent = "–, –";
  });
}

// Open preview in new tab
openPreviewBtn?.addEventListener("click", () => {
  window.open("preview.html", "_blank", "noopener,noreferrer");
});

// Simple pseudo-random layout jitter for cards
const jitters = [
  { x: -14, y: 4, r: -0.6 },
  { x: -8, y: 10, r: 0.3 },
  { x: -20, y: -4, r: -1.3 },
  { x: -4, y: 2, r: 0.9 }
];

randomizeBtn?.addEventListener("click", () => {
  const primaryCard = document.querySelector(".canvas-card--primary");
  const accentCard = document.querySelector(".canvas-card--accent");
  if (!primaryCard) return;

  const pick = jitters[Math.floor(Math.random() * jitters.length)];
  primaryCard.style.transform = `translate(${pick.x}px, ${pick.y}px) rotate(${pick.r}deg)`;

  if (accentCard) {
    const sign = Math.random() > 0.5 ? 1 : -1;
    const scale = 0.72 + Math.random() * 0.12;
    accentCard.style.transform = `translate(${40 * sign}%, -14px) rotate(${4 * sign}deg) scale(${scale})`;
  }
});

// Draggable cards within stage
draggableCards.forEach(card => {
  let startX = 0;
  let startY = 0;
  let offsetX = 0;
  let offsetY = 0;
  let isDragging = false;

  const onPointerDown = event => {
    isDragging = true;
    card.setPointerCapture(event.pointerId);
    const rect = card.getBoundingClientRect();
    startX = event.clientX - rect.left;
    startY = event.clientY - rect.top;
    const current = new DOMMatrixReadOnly(getComputedStyle(card).transform);
    offsetX = current.m41;
    offsetY = current.m42;
    card.setAttribute("data-elevated", "true");
  };

  const onPointerMove = event => {
    if (!isDragging) return;
    const parentRect = canvasStage?.getBoundingClientRect();
    if (!parentRect) return;

    const nextX = event.clientX - parentRect.left - startX;
    const nextY = event.clientY - parentRect.top - startY;

    card.style.transform = `translate(${offsetX + nextX}px, ${offsetY + nextY}px)`;
  };

  const onPointerUp = event => {
    if (!isDragging) return;
    isDragging = false;
    card.releasePointerCapture(event.pointerId);
    card.removeAttribute("data-elevated");
  };

  card.addEventListener("pointerdown", onPointerDown);
  card.addEventListener("pointermove", onPointerMove);
  card.addEventListener("pointerup", onPointerUp);
  card.addEventListener("pointercancel", onPointerUp);
});
```

```html
preview.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Form Preview</title>
  <link rel="stylesheet" href="preview.css">
  <script type="module" src="preview.js"></script>
</head>
<body>
  <main class="viewport">
    <section class="preview-frame">
      <header class="preview-header">
        <div class="preview-badge">Preview channel</div>
        <h1 class="preview-title">Submit capsule</h1>
        <p class="preview-subtitle">
          The form below is wired to a mock <code>/submit</code> endpoint.
          Hit “Submit” to watch the transport animation.
        </p>
      </header>

      <div class="preview-body">
        <div class="aside-copy">
          <p class="aside-label">Transmission log</p>
          <div class="log-window" data-log>
            <div class="log-line log-line--muted">Awaiting payload…</div>
          </div>
        </div>

        <div class="form-viewport" data-state="idle">
          <div class="form-shell">
            <div class="shell-header">
              <span class="shell-label">/submit</span>
              <span class="shell-meta" data-status-pill>idle</span>
            </div>
            <form class="preview-form" action="submit" method="post">
              <button class="submit-button" type="submit">Submit</button>
            </form>
          </div>

          <div class="status-lights">
            <span class="light light--idle"></span>
            <span class="light light--sending"></span>
            <span class="light light--success"></span>
            <span class="light light--error"></span>
          </div>
        </div>
      </div>
    </section>
  </main>
</body>
</html>
```

```css
preview.css
:root {
  --bg: #04070c;
  --bg-panel: #050c15;
  --bg-panel-soft: #07121f;
  --fg: #f9fcff;
  --fg-muted: #9aafc9;
  --accent: #4ee6b7;
  --accent-soft: rgba(78, 230, 183, 0.14);
  --accent-strong: #9effd7;
  --danger: #ff667c;
  --danger-soft: rgba(255, 102, 124, 0.15);
  --border-subtle: rgba(255, 255, 255, 0.08);
  --border-strong: rgba(158, 214, 255, 0.6);
  --shadow-soft: 0 30px 90px rgba(0, 0, 0, 0.9);
  --font-display: "Fraunces", "Times New Roman", serif;
  --font-sans: "Suisse Intl", system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
  --radius-lg: 26px;
  --radius-md: 999px;
  --transition-fast: 140ms cubic-bezier(0.33, 1, 0.68, 1);
  --transition-med: 260ms cubic-bezier(0.22, 0.61, 0.36, 1);
}

*,
*::before,
*::after {
  box-sizing: border-box;
}

html,
body {
  margin: 0;
  padding: 0;
  height: 100%;
}

body {
  font-family: var(--font-sans);
  color: var(--fg);
  background:
    radial-gradient(circle at 0 0, #1c234b 0, transparent 55%),
    radial-gradient(circle at 100% 120%, #11413a 0, transparent 55%),
    #020309;
  background-attachment: fixed;
  -webkit-font-smoothing: antialiased;
}

.viewport {
  height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 20px;
}

.preview-frame {
  width: 100%;
  max-width: 920px;
  border-radius: var(--radius-lg);
  border: 1px solid var(--border-subtle);
  background:
    radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.14), transparent 60%),
    radial-gradient(circle at 100% 100%, rgba(78, 230, 183, 0.16), transparent 50%),
    rgba(5, 10, 18, 0.98);
  box-shadow: var(--shadow-soft);
  padding: 22px 24px 24px;
  position: relative;
  overflow: hidden;
}

.preview-frame::before {
  content: "";
  position: absolute;
  inset: 0;
  pointer-events: none;
  opacity: 0.18;
  mix-blend-mode: soft-light;
  background-image: url("data:image/svg+xml,%3Csvg viewBox='0 0 160 160' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.9' numOctaves='2' stitchTiles='noStitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)' opacity='0.6'/%3E%3C/svg%3E");
}

.preview-header {
  position: relative;
  z-index: 1;
  margin-bottom: 18px;
}

.preview-badge {
  display: inline-flex;
  align-items: center;
  padding: 4px 12px;
  border-radius: 999px;
  border: 1px solid rgba(158, 214, 255, 0.6);
  background: radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.28), transparent 60%);
  font-size: 10px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  color: #cfe8ff;
}

.preview-title {
  margin: 10px 0 4px;
  font-family: var(--font-display);
  font-size: 32px;
  letter-spacing: 0.19em;
  text-transform: uppercase;
}

.preview-subtitle {
  margin: 0;
  max-width: 520px;
  font-size: 13px;
  line-height: 1.6;
  color: var(--fg-muted);
}

.preview-subtitle code {
  font-family: "JetBrains Mono", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, "Liberation Mono",
    "Courier New", monospace;
  font-size: 11px;
  padding: 2px 4px;
  border-radius: 4px;
  background: rgba(5, 10, 18, 0.9);
  border: 1px solid rgba(158, 214, 255, 0.4);
}

/* Body layout */

.preview-body {
  position: relative;
  z-index: 1;
  display: grid;
  grid-template-columns: 1.1fr minmax(280px, 1.1fr);
  gap: 18px;
  margin-top: 8px;
}

/* Log */

.aside-copy {
  border-radius: 20px;
  padding: 12px 14px 12px;
  background: linear-gradient(135deg, rgba(7, 19, 32, 0.9), rgba(6, 13, 24, 0.96));
  border: 1px solid rgba(158, 214, 255, 0.16);
  box-shadow: inset 0 0 0 1px rgba(1, 3, 8, 0.8);
}

.aside-label {
  margin: 0 0 6px;
  font-size: 11px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  color: rgba(158, 214, 255, 0.9);
}

.log-window {
  border-radius: 14px;
  border: 1px solid rgba(33, 65, 106, 0.9);
  background: radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.15), transparent 60%),
    rgba(1, 7, 18, 0.96);
  padding: 8px 10px;
  font-family: "JetBrains Mono", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, "Liberation Mono",
    "Courier New", monospace;
  font-size: 11px;
  height: 150px;
  overflow: hidden;
  position: relative;
}

.log-window::before {
  content: "";
  position: absolute;
  inset: 0;
  background-image: linear-gradient(
      to bottom,
      rgba(5, 10, 18, 0.7),
      transparent 24%,
      transparent 76%,
      rgba(5, 10, 18, 0.9)
    );
  pointer-events: none;
}

.log-line {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
  padding: 1px 0;
}

.log-line--muted {
  color: rgba(154, 175, 201, 0.85);
}

/* Form viewport */

.form-viewport {
  border-radius: 22px;
  border: 1px solid rgba(158, 214, 255, 0.22);
  background:
    radial-gradient(circle at 110% 0, rgba(78, 230, 183, 0.2), transparent 50%),
    radial-gradient(circle at 0 100%, rgba(158, 214, 255, 0.15), transparent 50%),
    rgba(5, 8, 18, 0.96);
  box-shadow: 0 20px 60px rgba(0, 0, 0, 0.85);
  padding: 14px 14px 12px;
  display: flex;
  flex-direction: column;
  gap: 10px;
  position: relative;
  overflow: hidden;
  transition:
    border-color var(--transition-med),
    box-shadow var(--transition-med),
    transform var(--transition-med),
    background var(--transition-med);
}

.form-shell {
  border-radius: 18px;
  padding: 10px 10px 12px;
  border: 1px solid rgba(158, 214, 255, 0.3);
  background: linear-gradient(135deg, rgba(5, 10, 18, 0.9), rgba(5, 16, 27, 0.96));
  box-shadow: inset 0 0 0 1px rgba(1, 3, 8, 0.8);
  position: relative;
}

.shell-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  margin-bottom: 8px;
}

.shell-label {
  font-family: "JetBrains Mono", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, "Liberation Mono",
    "Courier New", monospace;
  font-size: 11px;
  color: rgba(158, 214, 255, 0.95);
}

.shell-meta {
  font-size: 10px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  border-radius: 999px;
  padding: 3px 10px;
  border: 1px solid rgba(158, 214, 255, 0.5);
  background: radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.18), transparent 60%);
  color: rgba(191, 237, 255, 0.9);
}

/* Preview form */

.preview-form {
  margin: 0;
  border-radius: 14px;
  border: 1px dashed rgba(158, 214, 255, 0.55);
  padding: 18px;
  display: flex;
  align-items: center;
  justify-content: center;
  min-height: 88px;
  background-image: linear-gradient(
      120deg,
      rgba(158, 214, 255, 0.08),
      transparent 36%,
      transparent 64%,
      rgba(78, 230, 183, 0.08)
    ),
    repeating-linear-gradient(135deg, rgba(12, 24, 40, 0.9), rgba(12, 24, 40, 0.9) 1px, transparent 1px, transparent 6px);
  background-color: rgba(1, 7, 18, 0.96);
}

/* Submit button */

.submit-button {
  border-radius: 999px;
  border: 1px solid rgba(78, 230, 183, 0.9);
  padding: 10px 28px;
  font-size: 13px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  font-weight: 500;
  background: radial-gradient(circle at 0 0, rgba(78, 230, 183, 0.5), rgba(5, 10, 18, 0.9));
  color: #051510;
  box-shadow:
    0 18px 40px rgba(0, 0, 0, 0.95),
    0 0 0 1px rgba(1, 3, 8, 0.8) inset;
  cursor: pointer;
  display: inline-flex;
  align-items: center;
  gap: 10px;
  position: relative;
  overflow: hidden;
  transition:
    transform var(--transition-fast),
    box-shadow var(--transition-fast),
    background var(--transition-fast),
    border-color var(--transition-fast),
    color var(--transition-fast);
}

.submit-button::before {
  content: "";
  position: absolute;
  inset: 0;
  background: linear-gradient(120deg, rgba(255, 255, 255, 0), rgba(255, 255, 255, 0.5), rgba(255, 255, 255, 0));
  transform: translateX(-120%);
  opacity: 0.0;
  pointer-events: none;
}

.submit-button:hover {
  transform: translateY(-1px) translateZ(0);
  box-shadow:
    0 26px 70px rgba(0, 0, 0, 0.95),
    0 0 22px rgba(78, 230, 183, 0.65);
  border-color: var(--accent-strong);
  color: #020a05;
}

.submit-button:active {
  transform: translateY(0) scale(0.99);
  box-shadow: 0 18px 40px rgba(0, 0, 0, 0.95);
}

/* Status lights */

.status-lights {
  display: flex;
  align-items: center;
  justify-content: flex-end;
  gap: 6px;
}

.light {
  width: 14px;
  height: 14px;
  border-radius: 999px;
  border: 1px solid rgba(255, 255, 255, 0.2);
  background: radial-gradient(circle at 30% 30%, #1b2438, #050a15);
  box-shadow: 0 0 0 1px rgba(1, 3, 8, 0.8);
  opacity: 0.35;
  transform: scale(0.95);
  transition:
    opacity var(--transition-fast),
    transform var(--transition-fast),
    box-shadow var(--transition-fast),
    border-color var(--transition-fast),
    background var(--transition-fast);
}

.light--idle[data-active="true"] {
  opacity: 0.85;
  border-color: rgba(158, 214, 255, 0.9);
  background: radial-gradient(circle at 30% 30%, #aed8ff, #1b3558);
  box-shadow: 0 0 18px rgba(158, 214, 255, 0.9);
  transform: scale(1);
}

.light--sending[data-active="true"] {
  opacity: 1;
  border-color: rgba(255, 217, 111, 0.9);
  background: radial-gradient(circle at 30% 30%, #ffeaa0, #9a6c1a);
  box-shadow: 0 0 18px rgba(255, 217, 111, 0.9);
  transform: scale(1.05);
}

.light--success[data-active="true"] {
  opacity: 1;
  border-color: rgba(78, 230, 183, 0.9);
  background: radial-gradient(circle at 30% 30%, #b0ffe0, #14724b);
  box-shadow: 0 0 18px rgba(78, 230, 183, 0.9);
  transform: scale(1.05);
}

.light--error[data-active="true"] {
  opacity: 1;
  border-color: rgba(255, 102, 124, 0.9);
  background: radial-gradient(circle at 30% 30%, #ffc0cc, #872334);
  box-shadow: 0 0 18px rgba(255, 102, 124, 0.9);
  transform: scale(1.05);
}

/* Form viewport state visuals */

.form-viewport[data-state="sending"] {
  border-color: rgba(255, 217, 111, 0.8);
  box-shadow:
    0 26px 80px rgba(0, 0, 0, 0.9),
    0 0 32px rgba(255, 217, 111, 0.4);
}

.form-viewport[data-state="success"] {
  border-color: rgba(78, 230, 183, 0.8);
  box-shadow:
    0 26px 80px rgba(0, 0, 0, 0.9),
    0 0 32px rgba(78, 230, 183, 0.4);
}

.form-viewport[data-state="error"] {
  border-color: rgba(255, 102, 124, 0.7);
  box-shadow:
    0 26px 80px rgba(0, 0, 0, 0.9),
    0 0 32px rgba(255, 102, 124, 0.35);
}

/* Responsive */

@media (max-width: 840px) {
  .preview-frame {
    padding: 18px 16px 18px;
  }

  .preview-title {
    font-size: 26px;
  }

  .preview-body {
    grid-template-columns: minmax(0, 1fr);
  }
}

@media (max-width: 640px) {
  .viewport {
    padding: 10px;
  }

  .preview-frame {
    border-radius: 20px;
  }

  .preview-body {
    margin-top: 6px;
  }

  .preview-form {
    padding: 14px;
  }

  .submit-button {
    width: 100%;
    justify-content: center;
  }
}
```

```javascript
preview.js
const form = document.querySelector(".preview-form");
const viewport = document.querySelector(".form-viewport");
const statusPill = document.querySelector("[data-status-pill]");
const logWindow = document.querySelector("[data-log]");
const lights = {
  idle: document.querySelector(".light--idle"),
  sending: document.querySelector(".light--sending"),
  success: document.querySelector(".light--success"),
  error: document.querySelector(".light--error")
};

const setLightState = state => {
  Object.entries(lights).forEach(([key, el]) => {
    if (!el) return;
    if (key === state) {
      el.setAttribute("data-active", "true");
    } else {
      el.removeAttribute("data-active");
    }
  });
};

const pushLog = message => {
  if (!logWindow) return;
  const line = document.createElement("div");
  line.className = "log-line";
  const time = new Date().toISOString().split("T")[1].replace("Z", "");
  line.textContent = `[${time}] ${message}`;
  logWindow.appendChild(line);
  logWindow.scrollTop = logWindow.scrollHeight;
};

const setState = state => {
  if (!viewport || !statusPill) return;
  viewport.setAttribute("data-state", state);
  statusPill.textContent = state;
  switch (state) {
    case "idle":
      statusPill.style.borderColor = "rgba(158,214,255,0.5)";
      setLightState("idle");
      break;
    case "sending":
      statusPill.style.borderColor = "rgba(255,217,111,0.8)";
      setLightState("sending");
      break;
    case "success":
      statusPill.style.borderColor = "rgba(78,230,183,0.8)";
      setLightState("success");
      break;
    case "error":
      statusPill.style.borderColor = "rgba(255,102,124,0.85)";
      setLightState("error");
      break;
  }
};

if (form) {
  form.addEventListener("submit", event => {
    event.preventDefault();
    setState("sending");
    pushLog("Dispatching payload to /submit …");

    const shimmer = form.querySelector(".submit-button");
    if (shimmer) {
      shimmer.style.setProperty("--running", "true");
      shimmer.style.animation = "none";
      // Trigger reflow
      void shimmer.offsetWidth;
      shimmer.style.animation = "buttonSweep 900ms cubic-bezier(0.33, 1, 0.68, 1)";
    }

    setTimeout(() => {
      const succeed = Math.random() > 0.18;
      if (succeed) {
        setState("success");
        pushLog("Payload accepted (200 OK). Channel stable.");
      } else {
        setState("error");
        pushLog("Transmission failed (503). Please retry.");
      }
      setTimeout(() => {
        setState("idle");
      }, 2000);
    }, 900);
  });
}

// Inject sweep animation if button exists
const style = document.createElement("style");
style.textContent = `
@keyframes buttonSweep {
  0% {
    transform: translateY(-1px);
    box-shadow:
      0 26px 70px rgba(0, 0, 0, 0.95),
      0 0 22px rgba(78, 230, 183, 0.65);
  }
  10% {
    transform: translateY(-1px);
  }
  40% {
    transform: translateY(-1px);
  }
  100% {
    transform: translateY(-1px);
  }
}
.submit-button::before {
  animation: sweep 900ms cubic-bezier(0.33, 1, 0.68, 1);
}
@keyframes sweep {
  0% {
    transform: translateX(-120%);
    opacity: 0.0;
  }
  10% {
    opacity: 0.75;
  }
  80% {
    transform: translateX(120%);
    opacity: 0.0;
  }
  100% {
    transform: translateX(120%);
    opacity: 0.0;
  }
}
`;
document.head.appendChild(style);
```
# task-1 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: frontend-design\ndescription: Create distinctive, production-grade frontend interfaces with high design quality. Use this skill when the user asks to build web components, pages, artifacts, posters, or applications (examples include websites, landing pages, dashboards, React components, HTML/CSS layouts, or when styling/beautifying any web UI). Generates creative, polished code and UI design that avoids generic AI aesthetics.\nlicense: Complete terms in LICENSE.txt\n---\n\nThis skill guides creation of distinctive, production-grade frontend interfaces that avoid generic \"AI slop\" aesthetics. Implement real working code with exceptional attention to aesthetic details and creative choices.\n\nThe user provides frontend requirements: a component, page, application, or interface to build. They may include context about the purpose, audience, or technical constraints.\n\n## Design Thinking\n\nBefore coding, understand the context and commit to a BOLD aesthetic direction:\n- **Purpose**: What problem does this interface solve? Who uses it?\n- **Tone**: Pick an extreme: brutally minimal, maximalist chaos, retro-futuristic, organic/natural, luxury/refined, playful/toy-like, editorial/magazine, brutalist/raw, art deco/geometric, soft/pastel, industrial/utilitarian, etc. There are so many flavors to choose from. Use these for inspiration but design one that is true to the aesthetic direction.\n- **Constraints**: Technical requirements (framework, performance, accessibility).\n- **Differentiation**: What makes this UNFORGETTABLE? What's the one thing someone will remember?\n\n**CRITICAL**: Choose a clear conceptual direction and execute it with precision. Bold maximalism and refined minimalism both work - the key is intentionality, not intensity.\n\nThen implement working code (HTML/CSS/JS, React, Vue, etc.) that is:\n- Production-grade and functional\n- Visually striking and memorable\n- Cohesive with a clear aesthetic point-of-view\n- Meticulously refined in every detail\n\n## Frontend Aesthetics Guidelines\n\nFocus on:\n- **Typography**: Choose fonts that are beautiful, unique, and interesting. Avoid generic fonts like Arial and Inter; opt instead for distinctive choices that elevate the frontend's aesthetics; unexpected, characterful font choices. Pair a distinctive display font with a refined body font.\n- **Color & Theme**: Commit to a cohesive aesthetic. Use CSS variables for consistency. Dominant colors with sharp accents outperform timid, evenly-distributed palettes.\n- **Motion**: Use animations for effects and micro-interactions. Prioritize CSS-only solutions for HTML. Use Motion library for React when available. Focus on high-impact moments: one well-orchestrated page load with staggered reveals (animation-delay) creates more delight than scattered micro-interactions. Use scroll-triggering and hover states that surprise.\n- **Spatial Composition**: Unexpected layouts. Asymmetry. Overlap. Diagonal flow. Grid-breaking elements. Generous negative space OR controlled density.\n- **Backgrounds & Visual Details**: Create atmosphere and depth rather than defaulting to solid colors. Add contextual effects and textures that match the overall aesthetic. Apply creative forms like gradient meshes, noise textures, geometric patterns, layered transparencies, dramatic shadows, decorative borders, custom cursors, and grain overlays.\n\nNEVER use generic AI-generated aesthetics like overused font families (Inter, Roboto, Arial, system fonts), cliched color schemes (particularly purple gradients on white backgrounds), predictable layouts and component patterns, and cookie-cutter design that lacks context-specific character.\n\nInterpret creatively and make unexpected choices that feel genuinely designed for the context. No design should be the same. Vary between light and dark themes, different fonts, different aesthetics. NEVER converge on common choices (Space Grotesk, for example) across generations.\n\n**IMPORTANT**: Match implementation complexity to the aesthetic vision. Maximalist designs need elaborate code with extensive animations and effects. Minimalist or refined designs need restraint, precision, and careful attention to spacing, typography, and subtle details. Elegance comes from executing the vision well.\n\nRemember: Claude is capable of extraordinary creative work. Don't hold back, show what can truly be created when thinking outside the box and committing fully to a distinctive vision.\n\n"
    },
    {
      "role": "user",
      "content": "```design.css\n:root {\n  --bg: #050508;\n  --bg-elevated: #101018;\n  --bg-soft: #131320;\n  --fg: #f5f5fb;\n  --fg-muted: #9a9ab8;\n  --accent: #ffcc57;\n  --accent-soft: rgba(255, 204, 87, 0.14);\n  --accent-strong: #ffd978;\n  --border-subtle: rgba(255, 255, 255, 0.06);\n  --border-strong: rgba(255, 255, 255, 0.18);\n  --shadow-soft: 0 28px 80px rgba(0, 0, 0, 0.8);\n  --radius-lg: 22px;\n  --radius-md: 999px;\n  --grid-color: rgba(255, 255, 255, 0.03);\n  --noise-opacity: 0.12;\n  --transition-fast: 160ms cubic-bezier(0.33, 1, 0.68, 1);\n  --transition-med: 260ms cubic-bezier(0.22, 0.61, 0.36, 1);\n  --font-display: \"DM Serif Display\", \"Bodoni MT\", \"Times New Roman\", serif;\n  --font-sans: \"IBM Plex Sans\", system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n}\n\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  height: 100%;\n}\n\nbody {\n  font-family: var(--font-sans);\n  color: var(--fg);\n  background:\n    radial-gradient(circle at 0% 0%, #15152a 0, transparent 46%),\n    radial-gradient(circle at 100% 100%, #3b1e40 0, transparent 50%),\n    radial-gradient(circle at 50% 120%, #313154 0, transparent 60%),\n    #050508;\n  background-attachment: fixed;\n  -webkit-font-smoothing: antialiased;\n  display: flex;\n}\n\n/* Layout shell */\n\n.page-shell {\n  display: grid;\n  grid-template-columns: minmax(220px, 280px) minmax(0, 1fr);\n  width: 100%;\n  height: 100vh;\n  color: var(--fg);\n}\n\n/* Side rail */\n\n.side-rail {\n  border-right: 1px solid var(--border-subtle);\n  padding: 20px 18px 18px;\n  display: flex;\n  flex-direction: column;\n  gap: 28px;\n  position: relative;\n  backdrop-filter: blur(18px);\n  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.03), transparent 55%);\n}\n\n.side-rail::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background-image: linear-gradient(\n      135deg,\n      rgba(255, 255, 255, 0.08),\n      transparent 18%,\n      transparent 82%,\n      rgba(255, 255, 255, 0.14)\n    );\n  opacity: 0.09;\n  mix-blend-mode: screen;\n  pointer-events: none;\n}\n\n.brand-mark {\n  display: flex;\n  flex-direction: column;\n  gap: 8px;\n  margin-bottom: 8px;\n  position: relative;\n  z-index: 1;\n}\n\n.brand-badge {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  font-size: 11px;\n  letter-spacing: 0.26em;\n  text-transform: uppercase;\n  border-radius: 999px;\n  padding: 5px 12px;\n  border: 1px solid rgba(255, 255, 255, 0.18);\n  background: radial-gradient(circle at 0 0, rgba(255, 231, 173, 0.32), transparent 60%);\n  box-shadow:\n    inset 0 0 0 1px rgba(5, 5, 8, 0.8),\n    0 8px 20px rgba(0, 0, 0, 0.8);\n}\n\n.brand-title {\n  font-family: var(--font-display);\n  font-size: 26px;\n  letter-spacing: 0.12em;\n  text-transform: uppercase;\n  color: var(--accent-strong);\n}\n\n.rail-section {\n  position: relative;\n  z-index: 1;\n  padding: 8px 0 6px;\n  border-top: 1px solid rgba(255, 255, 255, 0.04);\n}\n\n.rail-label {\n  font-size: 11px;\n  text-transform: uppercase;\n  letter-spacing: 0.22em;\n  color: var(--fg-muted);\n  margin: 0 0 10px;\n}\n\n.rail-chip {\n  display: inline-flex;\n  align-items: center;\n  gap: 8px;\n  border-radius: 999px;\n  border: 1px solid var(--border-subtle);\n  padding: 6px 12px;\n  font-size: 11px;\n  text-transform: uppercase;\n  letter-spacing: 0.16em;\n  color: var(--fg-muted);\n  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.04), transparent 60%);\n  cursor: pointer;\n  transition:\n    border-color var(--transition-fast),\n    color var(--transition-fast),\n    background var(--transition-fast),\n    transform var(--transition-fast);\n}\n\n.rail-chip:hover {\n  border-color: rgba(255, 255, 255, 0.22);\n  color: var(--fg);\n  transform: translateY(-1px);\n}\n\n.rail-chip--active {\n  border-color: rgba(255, 204, 87, 0.9);\n  background: linear-gradient(135deg, rgba(255, 204, 87, 0.2), rgba(108, 81, 23, 0.25));\n  color: var(--accent-strong);\n}\n\n.rail-toggle {\n  display: inline-flex;\n  align-items: center;\n  gap: 10px;\n  border-radius: 999px;\n  padding: 5px 10px;\n  border: 1px dashed rgba(255, 255, 255, 0.26);\n  background: rgba(5, 5, 8, 0.7);\n  color: var(--fg-muted);\n  font-size: 11px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  cursor: pointer;\n  transition:\n    border-color var(--transition-fast),\n    background var(--transition-fast),\n    color var(--transition-fast);\n}\n\n.rail-toggle__dot {\n  width: 13px;\n  height: 13px;\n  border-radius: 999px;\n  border: 1px solid rgba(255, 255, 255, 0.4);\n  box-shadow: 0 0 0 1px rgba(5, 5, 8, 0.8), 0 0 16px rgba(255, 255, 255, 0.2) inset;\n  background: radial-gradient(circle at 30% 30%, #fff7d5, #c6a33c);\n}\n\n.rail-toggle__label {\n  white-space: nowrap;\n}\n\n.rail-toggle[data-active=\"true\"] {\n  border-style: solid;\n  color: var(--accent-strong);\n  background: rgba(255, 204, 87, 0.06);\n}\n\n.rail-footer {\n  margin-top: auto;\n  padding-top: 18px;\n  border-top: 1px solid rgba(255, 255, 255, 0.05);\n  font-size: 11px;\n  color: var(--fg-muted);\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  gap: 8px;\n  position: relative;\n  z-index: 1;\n}\n\n.rail-hint kbd {\n  display: inline-flex;\n  border-radius: 4px;\n  padding: 2px 5px;\n  border: 1px solid rgba(255, 255, 255, 0.26);\n  font-size: 10px;\n  font-family: inherit;\n}\n\n/* Main canvas */\n\n.canvas-shell {\n  position: relative;\n  overflow: hidden;\n  padding: 18px 20px 20px;\n}\n\n.canvas-shell::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  opacity: var(--noise-opacity);\n  pointer-events: none;\n  background-image: url(\"data:image/svg+xml,%3Csvg viewBox='0 0 160 160' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.8' numOctaves='3' stitchTiles='noStitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)' opacity='0.45'/%3E%3C/svg%3E\");\n  mix-blend-mode: soft-light;\n}\n\n.canvas-header {\n  position: relative;\n  z-index: 1;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  gap: 18px;\n  margin-bottom: 18px;\n}\n\n.header-meta {\n  display: flex;\n  flex-direction: column;\n  gap: 6px;\n}\n\n.meta-pill {\n  display: inline-flex;\n  align-items: center;\n  padding: 3px 10px;\n  border-radius: 999px;\n  border: 1px solid var(--border-subtle);\n  font-size: 11px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  color: var(--fg-muted);\n  background: rgba(5, 5, 8, 0.75);\n}\n\n.meta-coord {\n  font-size: 11px;\n  letter-spacing: 0.08em;\n  text-transform: uppercase;\n  color: rgba(154, 154, 184, 0.85);\n}\n\n.header-actions {\n  display: flex;\n  align-items: center;\n  gap: 10px;\n}\n\n.ghost-button,\n.primary-button {\n  border-radius: 999px;\n  border: 1px solid var(--border-subtle);\n  background: rgba(5, 5, 8, 0.82);\n  color: var(--fg);\n  padding: 8px 14px;\n  font-size: 12px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  display: inline-flex;\n  align-items: center;\n  gap: 8px;\n  cursor: pointer;\n  transition:\n    background var(--transition-fast),\n    border-color var(--transition-fast),\n    transform var(--transition-fast),\n    box-shadow var(--transition-fast);\n}\n\n.ghost-button:hover {\n  border-color: rgba(255, 255, 255, 0.28);\n  background: rgba(12, 12, 22, 0.96);\n  transform: translateY(-1px);\n  box-shadow: 0 12px 30px rgba(0, 0, 0, 0.65);\n}\n\n.primary-button {\n  border-color: rgba(255, 204, 87, 0.8);\n  background: radial-gradient(circle at 0 0, rgba(255, 204, 87, 0.4), rgba(110, 80, 9, 0.8));\n  box-shadow:\n    0 14px 40px rgba(0, 0, 0, 0.9),\n    0 0 0 1px rgba(5, 5, 8, 0.6) inset;\n}\n\n.primary-button:hover {\n  transform: translateY(-1px);\n  border-color: #ffe39d;\n  box-shadow:\n    0 20px 60px rgba(0, 0, 0, 0.95),\n    0 0 18px rgba(255, 213, 132, 0.5);\n}\n\n/* Stage */\n\n.canvas-stage {\n  position: relative;\n  height: calc(100% - 60px);\n  border-radius: 26px;\n  border: 1px solid rgba(255, 255, 255, 0.06);\n  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.03), transparent 60%),\n    radial-gradient(circle at 100% 100%, rgba(255, 204, 87, 0.06), transparent 60%),\n    rgba(5, 5, 8, 0.84);\n  box-shadow: var(--shadow-soft);\n  padding: 18px;\n  overflow: hidden;\n}\n\n.grid-overlay {\n  position: absolute;\n  inset: 0;\n  opacity: 0;\n  pointer-events: none;\n  transition: opacity var(--transition-med);\n  background-image:\n    linear-gradient(to right, var(--grid-color) 1px, transparent 1px),\n    linear-gradient(to bottom, var(--grid-color) 1px, transparent 1px);\n  background-size: 30px 30px;\n}\n\n.grid-overlay[data-visible=\"true\"] {\n  opacity: 1;\n}\n\n/* Card stack */\n\n.card-stack {\n  position: relative;\n  width: 100%;\n  height: 100%;\n}\n\n.canvas-card {\n  position: absolute;\n  inset: 24px;\n  border-radius: var(--radius-lg);\n  border: 1px solid var(--border-subtle);\n  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.05), transparent 65%),\n    rgba(9, 9, 17, 0.95);\n  box-shadow: 0 26px 70px rgba(0, 0, 0, 0.9);\n  display: flex;\n  flex-direction: column;\n  overflow: hidden;\n  cursor: grab;\n  transform-origin: 50% 50%;\n  transition:\n    transform var(--transition-med),\n    box-shadow var(--transition-med),\n    border-color var(--transition-med),\n    background var(--transition-med);\n}\n\n.canvas-card--primary {\n  transform: translate(-12px, 4px) rotate(-0.6deg);\n  z-index: 2;\n}\n\n.canvas-card--accent {\n  transform: translate(40%, -14px) rotate(4deg) scale(0.78);\n  max-width: 280px;\n  right: 32px;\n  inset-inline-start: auto;\n  border-style: dashed;\n  background: radial-gradient(circle at 110% 0, rgba(255, 204, 87, 0.18), transparent 60%),\n    rgba(20, 13, 9, 0.96);\n}\n\n.canvas-card:active {\n  cursor: grabbing;\n}\n\n.card-chrome {\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  padding: 9px 12px;\n  border-bottom: 1px solid rgba(255, 255, 255, 0.06);\n  background: linear-gradient(to bottom, rgba(255, 255, 255, 0.08), transparent);\n}\n\n.card-chrome--soft {\n  background: linear-gradient(to bottom, rgba(255, 215, 140, 0.22), transparent);\n}\n\n.chrome-dots {\n  display: inline-flex;\n  gap: 6px;\n}\n\n.chrome-dots span {\n  width: 8px;\n  height: 8px;\n  border-radius: 999px;\n  background: radial-gradient(circle at 30% 30%, #fff7d0, #e29a5a);\n  box-shadow: 0 0 0 1px rgba(5, 5, 8, 0.9);\n}\n\n.chrome-label {\n  font-size: 11px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  color: rgba(204, 200, 184, 0.9);\n}\n\n.card-body {\n  padding: 18px 20px 20px;\n  display: flex;\n  flex-direction: column;\n  gap: 14px;\n}\n\n.card-body--compact {\n  gap: 8px;\n}\n\n.page-title {\n  font-family: var(--font-display);\n  font-size: 30px;\n  letter-spacing: 0.19em;\n  text-transform: uppercase;\n  margin: 0;\n}\n\n.page-subtitle {\n  margin: 0;\n  max-width: 420px;\n  font-size: 13px;\n  line-height: 1.6;\n  color: var(--fg-muted);\n}\n\n/* Form shell */\n\n.form-shell {\n  position: relative;\n  margin-top: 2px;\n  border-radius: 18px;\n  border: 1px dashed rgba(255, 255, 255, 0.18);\n  padding: 14px 14px 18px;\n  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.06), transparent 65%),\n    rgba(9, 9, 17, 0.9);\n  box-shadow: inset 0 0 0 1px rgba(5, 5, 8, 0.9);\n}\n\n.shell-caption {\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  gap: 10px;\n  margin-bottom: 8px;\n}\n\n.caption-label {\n  font-size: 10px;\n  letter-spacing: 0.22em;\n  text-transform: uppercase;\n  color: rgba(213, 210, 196, 0.9);\n}\n\n.caption-meta {\n  font-size: 10px;\n  letter-spacing: 0.16em;\n  text-transform: uppercase;\n  color: rgba(154, 154, 184, 0.8);\n}\n\n.design-form {\n  min-height: 110px;\n  border-radius: 14px;\n  border: 1px dashed rgba(255, 255, 255, 0.2);\n  background-image: repeating-linear-gradient(\n      135deg,\n      rgba(255, 255, 255, 0.04),\n      rgba(255, 255, 255, 0.04) 1px,\n      transparent 1px,\n      transparent 6px\n    );\n  background-color: rgba(5, 5, 8, 0.85);\n}\n\n/* Microcopy */\n\n.microcopy {\n  margin-top: 2px;\n  font-size: 11px;\n  letter-spacing: 0.08em;\n  text-transform: uppercase;\n  color: rgba(154, 154, 184, 0.85);\n}\n\n/* Theme reference */\n\n.theme-list {\n  list-style: none;\n  padding: 0;\n  margin: 0;\n  display: grid;\n  gap: 10px;\n}\n\n.theme-list li {\n  display: grid;\n  grid-template-columns: auto 1fr;\n  grid-template-rows: auto auto;\n  column-gap: 8px;\n  row-gap: 0;\n  align-items: center;\n  padding: 6px 8px;\n  border-radius: 12px;\n  border: 1px solid rgba(255, 255, 255, 0.08);\n  background: rgba(12, 10, 6, 0.9);\n}\n\n.theme-dot {\n  grid-row: span 2;\n  width: 16px;\n  height: 16px;\n  border-radius: 999px;\n  box-shadow:\n    0 0 0 1px rgba(5, 5, 8, 0.9),\n    0 0 12px rgba(0, 0, 0, 0.7);\n}\n\n.theme-dot--noir {\n  background: conic-gradient(from 210deg, #ffffff, #9fa3d9, #454567, #010108, #ffffff);\n}\n\n.theme-dot--sand {\n  background: conic-gradient(from 90deg, #f5e2c0, #c69b63, #8b5a2b, #f5e2c0);\n}\n\n.theme-dot--neon {\n  background: conic-gradient(from 180deg, #ffed75, #ff7fd1, #58f0ff, #ffed75);\n}\n\n.theme-name {\n  font-size: 12px;\n  letter-spacing: 0.14em;\n  text-transform: uppercase;\n}\n\n.theme-meta {\n  font-size: 10px;\n  color: rgba(206, 198, 182, 0.85);\n  letter-spacing: 0.08em;\n  text-transform: uppercase;\n}\n\n/* Theme variants */\n\n[data-theme=\"sand\"] body {\n  --bg: #14100c;\n  --bg-elevated: #211910;\n  --bg-soft: #231b12;\n  --fg: #f8f0e6;\n  --fg-muted: #9e8870;\n  --accent: #e9b86d;\n  --accent-soft: rgba(233, 184, 109, 0.2);\n  --accent-strong: #ffd38b;\n  --border-subtle: rgba(248, 240, 230, 0.12);\n  --border-strong: rgba(248, 240, 230, 0.28);\n  --grid-color: rgba(233, 184, 109, 0.12);\n}\n\n[data-theme=\"neon\"] body {\n  --bg: #020010;\n  --bg-elevated: #05001c;\n  --bg-soft: #050024;\n  --fg: #f6f9ff;\n  --fg-muted: #8790c0;\n  --accent: #60f6ff;\n  --accent-soft: rgba(96, 246, 255, 0.18);\n  --accent-strong: #b9f9ff;\n  --border-subtle: rgba(152, 208, 255, 0.22);\n  --border-strong: rgba(188, 239, 255, 0.6);\n  --grid-color: rgba(96, 246, 255, 0.2);\n}\n\n/* Drag interaction elevation */\n\n.canvas-card[data-elevated=\"true\"] {\n  transform: translate(-16px, 0) rotate(-1.2deg) scale(1.01);\n  border-color: rgba(255, 255, 255, 0.2);\n  box-shadow: 0 32px 90px rgba(0, 0, 0, 0.95);\n}\n\n/* Responsive */\n\n@media (max-width: 960px) {\n  .page-shell {\n    grid-template-columns: minmax(0, 1fr);\n  }\n\n  .side-rail {\n    display: none;\n  }\n\n  .canvas-shell {\n    padding: 14px;\n  }\n\n  .canvas-stage {\n    padding: 12px;\n  }\n\n  .canvas-card--accent {\n    display: none;\n  }\n\n  .canvas-card--primary {\n    inset: 16px;\n    transform: none;\n  }\n}\n\n@media (max-width: 640px) {\n  .canvas-card {\n    border-radius: 20px;\n  }\n\n  .page-title {\n    font-size: 22px;\n  }\n\n  .page-subtitle {\n    font-size: 12px;\n  }\n\n  .canvas-header {\n    flex-direction: column-reverse;\n    align-items: flex-start;\n  }\n\n  .header-actions {\n    width: 100%;\n  }\n\n  .header-actions button {\n    flex: 1;\n    justify-content: center;\n  }\n}\n``````design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Design Lab</title>\n  <link rel=\"stylesheet\" href=\"design.css\">\n  <script type=\"module\" src=\"design.js\"></script>\n</head>\n<body>\n  <div class=\"page-shell\">\n    <aside class=\"side-rail\">\n      <div class=\"brand-mark\">\n        <span class=\"brand-badge\">DL-07</span>\n        <span class=\"brand-title\">Design Lab</span>\n      </div>\n      <div class=\"rail-section\">\n        <h2 class=\"rail-label\">Mode</h2>\n        <button class=\"rail-chip rail-chip--active\" data-theme=\"noir\">Noir</button>\n        <button class=\"rail-chip\" data-theme=\"sand\">Sand</button>\n        <button class=\"rail-chip\" data-theme=\"neon\">Neon</button>\n      </div>\n      <div class=\"rail-section\">\n        <h2 class=\"rail-label\">Grid</h2>\n        <button class=\"rail-toggle\" data-grid-toggle>\n          <span class=\"rail-toggle__dot\"></span>\n          <span class=\"rail-toggle__label\">Show layout grid</span>\n        </button>\n      </div>\n      <div class=\"rail-footer\">\n        <span class=\"rail-hint\">Press <kbd>G</kbd> to toggle grid</span>\n      </div>\n    </aside>\n\n    <main class=\"canvas-shell\">\n      <header class=\"canvas-header\">\n        <div class=\"header-meta\">\n          <span class=\"meta-pill\">Form blueprint</span>\n          <span class=\"meta-coord\" data-cursor-readout>–, –</span>\n        </div>\n        <div class=\"header-actions\">\n          <button class=\"ghost-button\" data-randomize>\n            Shuffle layout\n          </button>\n          <button class=\"primary-button\" data-open-preview>\n            Open Preview →\n          </button>\n        </div>\n      </header>\n\n      <section class=\"canvas-stage\">\n        <div class=\"grid-overlay\" data-grid></div>\n\n        <div class=\"card-stack\">\n          <article class=\"canvas-card canvas-card--primary\" data-draggable>\n            <div class=\"card-chrome\">\n              <div class=\"chrome-dots\">\n                <span></span><span></span><span></span>\n              </div>\n              <span class=\"chrome-label\">/design.html</span>\n            </div>\n            <div class=\"card-body\">\n              <h1 class=\"page-title\">Form shell</h1>\n              <p class=\"page-subtitle\">\n                This is the structural sandbox. The form below is intentionally empty;\n                your fields live in another universe.\n              </p>\n\n              <div class=\"form-shell\" data-shell>\n                <div class=\"shell-caption\">\n                  <span class=\"caption-label\">FORM</span>\n                  <span class=\"caption-meta\">static | accepts styling only</span>\n                </div>\n                <form class=\"design-form\">\n                </form>\n              </div>\n\n              <p class=\"microcopy\">\n                Configure visuals, rhythm, and atmosphere here. Content will be injected\n                when you switch to preview mode.\n              </p>\n            </div>\n          </article>\n\n          <article class=\"canvas-card canvas-card--accent\" data-draggable>\n            <div class=\"card-chrome card-chrome--soft\">\n              <span class=\"chrome-label\">Live theming</span>\n            </div>\n            <div class=\"card-body card-body--compact\">\n              <ul class=\"theme-list\">\n                <li>\n                  <span class=\"theme-dot theme-dot--noir\"></span>\n                  <span class=\"theme-name\">Noir blueprint</span>\n                  <span class=\"theme-meta\">High contrast · Grid lines</span>\n                </li>\n                <li>\n                  <span class=\"theme-dot theme-dot--sand\"></span>\n                  <span class=\"theme-name\">Desert proof</span>\n                  <span class=\"theme-meta\">Soft ink · Paper grain</span>\n                </li>\n                <li>\n                  <span class=\"theme-dot theme-dot--neon\"></span>\n                  <span class=\"theme-name\">Signal noise</span>\n                  <span class=\"theme-meta\">Glare · Chromatic edges</span>\n                </li>\n              </ul>\n            </div>\n          </article>\n        </div>\n      </section>\n    </main>\n  </div>\n</body>\n</html>\n``````design.js\nconst root = document.documentElement;\nconst body = document.body;\nconst grid = document.querySelector(\"[data-grid]\");\nconst gridToggle = document.querySelector(\"[data-grid-toggle]\");\nconst themeButtons = document.querySelectorAll(\".rail-chip\");\nconst cursorReadout = document.querySelector(\"[data-cursor-readout]\");\nconst openPreviewBtn = document.querySelector(\"[data-open-preview]\");\nconst randomizeBtn = document.querySelector(\"[data-randomize]\");\nconst draggableCards = document.querySelectorAll(\"[data-draggable]\");\n\n// Theme switching using data-theme on html element\nconst applyTheme = themeName => {\n  document.documentElement.setAttribute(\"data-theme\", themeName);\n};\n\nthemeButtons.forEach(button => {\n  button.addEventListener(\"click\", () => {\n    const themeName = button.getAttribute(\"data-theme\") || \"noir\";\n\n    themeButtons.forEach(b => b.classList.remove(\"rail-chip--active\"));\n    button.classList.add(\"rail-chip--active\");\n\n    applyTheme(themeName);\n  });\n});\n\n// Grid toggle via button + keyboard\nconst setGridVisible = visible => {\n  if (!grid) return;\n  if (visible) {\n    grid.setAttribute(\"data-visible\", \"true\");\n    gridToggle?.setAttribute(\"data-active\", \"true\");\n  } else {\n    grid.removeAttribute(\"data-visible\");\n    gridToggle?.setAttribute(\"data-active\", \"false\");\n  }\n};\n\ngridToggle?.addEventListener(\"click\", () => {\n  const isActive = gridToggle.getAttribute(\"data-active\") === \"true\";\n  setGridVisible(!isActive);\n});\n\nwindow.addEventListener(\"keydown\", event => {\n  if (event.key.toLowerCase() === \"g\") {\n    const isVisible = grid?.getAttribute(\"data-visible\") === \"true\";\n    setGridVisible(!isVisible);\n  }\n});\n\n// Cursor readout inside canvas\nconst canvasStage = document.querySelector(\".canvas-stage\");\nif (canvasStage && cursorReadout) {\n  const rectCache = { left: 0, top: 0 };\n\n  const updateRect = () => {\n    const r = canvasStage.getBoundingClientRect();\n    rectCache.left = r.left;\n    rectCache.top = r.top;\n  };\n\n  updateRect();\n  window.addEventListener(\"resize\", updateRect);\n\n  canvasStage.addEventListener(\"mousemove\", event => {\n    const x = Math.max(0, event.clientX - rectCache.left);\n    const y = Math.max(0, event.clientY - rectCache.top);\n    const snap = value => Math.round(value / 10) * 10;\n    cursorReadout.textContent = `${snap(x)}px, ${snap(y)}px`;\n  });\n\n  canvasStage.addEventListener(\"mouseleave\", () => {\n    cursorReadout.textContent = \"–, –\";\n  });\n}\n\n// Open preview in new tab\nopenPreviewBtn?.addEventListener(\"click\", () => {\n  window.open(\"preview.html\", \"_blank\", \"noopener,noreferrer\");\n});\n\n// Simple pseudo-random layout jitter for cards\nconst jitters = [\n  { x: -14, y: 4, r: -0.6 },\n  { x: -8, y: 10, r: 0.3 },\n  { x: -20, y: -4, r: -1.3 },\n  { x: -4, y: 2, r: 0.9 }\n];\n\nrandomizeBtn?.addEventListener(\"click\", () => {\n  const primaryCard = document.querySelector(\".canvas-card--primary\");\n  const accentCard = document.querySelector(\".canvas-card--accent\");\n  if (!primaryCard) return;\n\n  const pick = jitters[Math.floor(Math.random() * jitters.length)];\n  primaryCard.style.transform = `translate(${pick.x}px, ${pick.y}px) rotate(${pick.r}deg)`;\n\n  if (accentCard) {\n    const sign = Math.random() > 0.5 ? 1 : -1;\n    const scale = 0.72 + Math.random() * 0.12;\n    accentCard.style.transform = `translate(${40 * sign}%, -14px) rotate(${4 * sign}deg) scale(${scale})`;\n  }\n});\n\n// Draggable cards within stage\ndraggableCards.forEach(card => {\n  let startX = 0;\n  let startY = 0;\n  let offsetX = 0;\n  let offsetY = 0;\n  let isDragging = false;\n\n  const onPointerDown = event => {\n    isDragging = true;\n    card.setPointerCapture(event.pointerId);\n    const rect = card.getBoundingClientRect();\n    startX = event.clientX - rect.left;\n    startY = event.clientY - rect.top;\n    const current = new DOMMatrixReadOnly(getComputedStyle(card).transform);\n    offsetX = current.m41;\n    offsetY = current.m42;\n    card.setAttribute(\"data-elevated\", \"true\");\n  };\n\n  const onPointerMove = event => {\n    if (!isDragging) return;\n    const parentRect = canvasStage?.getBoundingClientRect();\n    if (!parentRect) return;\n\n    const nextX = event.clientX - parentRect.left - startX;\n    const nextY = event.clientY - parentRect.top - startY;\n\n    card.style.transform = `translate(${offsetX + nextX}px, ${offsetY + nextY}px)`;\n  };\n\n  const onPointerUp = event => {\n    if (!isDragging) return;\n    isDragging = false;\n    card.releasePointerCapture(event.pointerId);\n    card.removeAttribute(\"data-elevated\");\n  };\n\n  card.addEventListener(\"pointerdown\", onPointerDown);\n  card.addEventListener(\"pointermove\", onPointerMove);\n  card.addEventListener(\"pointerup\", onPointerUp);\n  card.addEventListener(\"pointercancel\", onPointerUp);\n});\n``````preview.css\n:root {\n  --bg: #04070c;\n  --bg-panel: #050c15;\n  --bg-panel-soft: #07121f;\n  --fg: #f9fcff;\n  --fg-muted: #9aafc9;\n  --accent: #4ee6b7;\n  --accent-soft: rgba(78, 230, 183, 0.14);\n  --accent-strong: #9effd7;\n  --danger: #ff667c;\n  --danger-soft: rgba(255, 102, 124, 0.15);\n  --border-subtle: rgba(255, 255, 255, 0.08);\n  --border-strong: rgba(158, 214, 255, 0.6);\n  --shadow-soft: 0 30px 90px rgba(0, 0, 0, 0.9);\n  --font-display: \"Fraunces\", \"Times New Roman\", serif;\n  --font-sans: \"Suisse Intl\", system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n  --radius-lg: 26px;\n  --radius-md: 999px;\n  --transition-fast: 140ms cubic-bezier(0.33, 1, 0.68, 1);\n  --transition-med: 260ms cubic-bezier(0.22, 0.61, 0.36, 1);\n}\n\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  height: 100%;\n}\n\nbody {\n  font-family: var(--font-sans);\n  color: var(--fg);\n  background:\n    radial-gradient(circle at 0 0, #1c234b 0, transparent 55%),\n    radial-gradient(circle at 100% 120%, #11413a 0, transparent 55%),\n    #020309;\n  background-attachment: fixed;\n  -webkit-font-smoothing: antialiased;\n}\n\n.viewport {\n  height: 100vh;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  padding: 20px;\n}\n\n.preview-frame {\n  width: 100%;\n  max-width: 920px;\n  border-radius: var(--radius-lg);\n  border: 1px solid var(--border-subtle);\n  background:\n    radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.14), transparent 60%),\n    radial-gradient(circle at 100% 100%, rgba(78, 230, 183, 0.16), transparent 50%),\n    rgba(5, 10, 18, 0.98);\n  box-shadow: var(--shadow-soft);\n  padding: 22px 24px 24px;\n  position: relative;\n  overflow: hidden;\n}\n\n.preview-frame::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  pointer-events: none;\n  opacity: 0.18;\n  mix-blend-mode: soft-light;\n  background-image: url(\"data:image/svg+xml,%3Csvg viewBox='0 0 160 160' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.9' numOctaves='2' stitchTiles='noStitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)' opacity='0.6'/%3E%3C/svg%3E\");\n}\n\n.preview-header {\n  position: relative;\n  z-index: 1;\n  margin-bottom: 18px;\n}\n\n.preview-badge {\n  display: inline-flex;\n  align-items: center;\n  padding: 4px 12px;\n  border-radius: 999px;\n  border: 1px solid rgba(158, 214, 255, 0.6);\n  background: radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.28), transparent 60%);\n  font-size: 10px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  color: #cfe8ff;\n}\n\n.preview-title {\n  margin: 10px 0 4px;\n  font-family: var(--font-display);\n  font-size: 32px;\n  letter-spacing: 0.19em;\n  text-transform: uppercase;\n}\n\n.preview-subtitle {\n  margin: 0;\n  max-width: 520px;\n  font-size: 13px;\n  line-height: 1.6;\n  color: var(--fg-muted);\n}\n\n.preview-subtitle code {\n  font-family: \"JetBrains Mono\", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, \"Liberation Mono\",\n    \"Courier New\", monospace;\n  font-size: 11px;\n  padding: 2px 4px;\n  border-radius: 4px;\n  background: rgba(5, 10, 18, 0.9);\n  border: 1px solid rgba(158, 214, 255, 0.4);\n}\n\n/* Body layout */\n\n.preview-body {\n  position: relative;\n  z-index: 1;\n  display: grid;\n  grid-template-columns: 1.1fr minmax(280px, 1.1fr);\n  gap: 18px;\n  margin-top: 8px;\n}\n\n/* Log */\n\n.aside-copy {\n  border-radius: 20px;\n  padding: 12px 14px 12px;\n  background: linear-gradient(135deg, rgba(7, 19, 32, 0.9), rgba(6, 13, 24, 0.96));\n  border: 1px solid rgba(158, 214, 255, 0.16);\n  box-shadow: inset 0 0 0 1px rgba(1, 3, 8, 0.8);\n}\n\n.aside-label {\n  margin: 0 0 6px;\n  font-size: 11px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  color: rgba(158, 214, 255, 0.9);\n}\n\n.log-window {\n  border-radius: 14px;\n  border: 1px solid rgba(33, 65, 106, 0.9);\n  background: radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.15), transparent 60%),\n    rgba(1, 7, 18, 0.96);\n  padding: 8px 10px;\n  font-family: \"JetBrains Mono\", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, \"Liberation Mono\",\n    \"Courier New\", monospace;\n  font-size: 11px;\n  height: 150px;\n  overflow: hidden;\n  position: relative;\n}\n\n.log-window::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background-image: linear-gradient(\n      to bottom,\n      rgba(5, 10, 18, 0.7),\n      transparent 24%,\n      transparent 76%,\n      rgba(5, 10, 18, 0.9)\n    );\n  pointer-events: none;\n}\n\n.log-line {\n  white-space: nowrap;\n  overflow: hidden;\n  text-overflow: ellipsis;\n  padding: 1px 0;\n}\n\n.log-line--muted {\n  color: rgba(154, 175, 201, 0.85);\n}\n\n/* Form viewport */\n\n.form-viewport {\n  border-radius: 22px;\n  border: 1px solid rgba(158, 214, 255, 0.22);\n  background:\n    radial-gradient(circle at 110% 0, rgba(78, 230, 183, 0.2), transparent 50%),\n    radial-gradient(circle at 0 100%, rgba(158, 214, 255, 0.15), transparent 50%),\n    rgba(5, 8, 18, 0.96);\n  box-shadow: 0 20px 60px rgba(0, 0, 0, 0.85);\n  padding: 14px 14px 12px;\n  display: flex;\n  flex-direction: column;\n  gap: 10px;\n  position: relative;\n  overflow: hidden;\n  transition:\n    border-color var(--transition-med),\n    box-shadow var(--transition-med),\n    transform var(--transition-med),\n    background var(--transition-med);\n}\n\n.form-shell {\n  border-radius: 18px;\n  padding: 10px 10px 12px;\n  border: 1px solid rgba(158, 214, 255, 0.3);\n  background: linear-gradient(135deg, rgba(5, 10, 18, 0.9), rgba(5, 16, 27, 0.96));\n  box-shadow: inset 0 0 0 1px rgba(1, 3, 8, 0.8);\n  position: relative;\n}\n\n.shell-header {\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  gap: 12px;\n  margin-bottom: 8px;\n}\n\n.shell-label {\n  font-family: \"JetBrains Mono\", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, \"Liberation Mono\",\n    \"Courier New\", monospace;\n  font-size: 11px;\n  color: rgba(158, 214, 255, 0.95);\n}\n\n.shell-meta {\n  font-size: 10px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  border-radius: 999px;\n  padding: 3px 10px;\n  border: 1px solid rgba(158, 214, 255, 0.5);\n  background: radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.18), transparent 60%);\n  color: rgba(191, 237, 255, 0.9);\n}\n\n/* Preview form */\n\n.preview-form {\n  margin: 0;\n  border-radius: 14px;\n  border: 1px dashed rgba(158, 214, 255, 0.55);\n  padding: 18px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  min-height: 88px;\n  background-image: linear-gradient(\n      120deg,\n      rgba(158, 214, 255, 0.08),\n      transparent 36%,\n      transparent 64%,\n      rgba(78, 230, 183, 0.08)\n    ),\n    repeating-linear-gradient(135deg, rgba(12, 24, 40, 0.9), rgba(12, 24, 40, 0.9) 1px, transparent 1px, transparent 6px);\n  background-color: rgba(1, 7, 18, 0.96);\n}\n\n/* Submit button */\n\n.submit-button {\n  border-radius: 999px;\n  border: 1px solid rgba(78, 230, 183, 0.9);\n  padding: 10px 28px;\n  font-size: 13px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  font-weight: 500;\n  background: radial-gradient(circle at 0 0, rgba(78, 230, 183, 0.5), rgba(5, 10, 18, 0.9));\n  color: #051510;\n  box-shadow:\n    0 18px 40px rgba(0, 0, 0, 0.95),\n    0 0 0 1px rgba(1, 3, 8, 0.8) inset;\n  cursor: pointer;\n  display: inline-flex;\n  align-items: center;\n  gap: 10px;\n  position: relative;\n  overflow: hidden;\n  transition:\n    transform var(--transition-fast),\n    box-shadow var(--transition-fast),\n    background var(--transition-fast),\n    border-color var(--transition-fast),\n    color var(--transition-fast);\n}\n\n.submit-button::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background: linear-gradient(120deg, rgba(255, 255, 255, 0), rgba(255, 255, 255, 0.5), rgba(255, 255, 255, 0));\n  transform: translateX(-120%);\n  opacity: 0.0;\n  pointer-events: none;\n}\n\n.submit-button:hover {\n  transform: translateY(-1px) translateZ(0);\n  box-shadow:\n    0 26px 70px rgba(0, 0, 0, 0.95),\n    0 0 22px rgba(78, 230, 183, 0.65);\n  border-color: var(--accent-strong);\n  color: #020a05;\n}\n\n.submit-button:active {\n  transform: translateY(0) scale(0.99);\n  box-shadow: 0 18px 40px rgba(0, 0, 0, 0.95);\n}\n\n/* Status lights */\n\n.status-lights {\n  display: flex;\n  align-items: center;\n  justify-content: flex-end;\n  gap: 6px;\n}\n\n.light {\n  width: 14px;\n  height: 14px;\n  border-radius: 999px;\n  border: 1px solid rgba(255, 255, 255, 0.2);\n  background: radial-gradient(circle at 30% 30%, #1b2438, #050a15);\n  box-shadow: 0 0 0 1px rgba(1, 3, 8, 0.8);\n  opacity: 0.35;\n  transform: scale(0.95);\n  transition:\n    opacity var(--transition-fast),\n    transform var(--transition-fast),\n    box-shadow var(--transition-fast),\n    border-color var(--transition-fast),\n    background var(--transition-fast);\n}\n\n.light--idle[data-active=\"true\"] {\n  opacity: 0.85;\n  border-color: rgba(158, 214, 255, 0.9);\n  background: radial-gradient(circle at 30% 30%, #aed8ff, #1b3558);\n  box-shadow: 0 0 18px rgba(158, 214, 255, 0.9);\n  transform: scale(1);\n}\n\n.light--sending[data-active=\"true\"] {\n  opacity: 1;\n  border-color: rgba(255, 217, 111, 0.9);\n  background: radial-gradient(circle at 30% 30%, #ffeaa0, #9a6c1a);\n  box-shadow: 0 0 18px rgba(255, 217, 111, 0.9);\n  transform: scale(1.05);\n}\n\n.light--success[data-active=\"true\"] {\n  opacity: 1;\n  border-color: rgba(78, 230, 183, 0.9);\n  background: radial-gradient(circle at 30% 30%, #b0ffe0, #14724b);\n  box-shadow: 0 0 18px rgba(78, 230, 183, 0.9);\n  transform: scale(1.05);\n}\n\n.light--error[data-active=\"true\"] {\n  opacity: 1;\n  border-color: rgba(255, 102, 124, 0.9);\n  background: radial-gradient(circle at 30% 30%, #ffc0cc, #872334);\n  box-shadow: 0 0 18px rgba(255, 102, 124, 0.9);\n  transform: scale(1.05);\n}\n\n/* Form viewport state visuals */\n\n.form-viewport[data-state=\"sending\"] {\n  border-color: rgba(255, 217, 111, 0.8);\n  box-shadow:\n    0 26px 80px rgba(0, 0, 0, 0.9),\n    0 0 32px rgba(255, 217, 111, 0.4);\n}\n\n.form-viewport[data-state=\"success\"] {\n  border-color: rgba(78, 230, 183, 0.8);\n  box-shadow:\n    0 26px 80px rgba(0, 0, 0, 0.9),\n    0 0 32px rgba(78, 230, 183, 0.4);\n}\n\n.form-viewport[data-state=\"error\"] {\n  border-color: rgba(255, 102, 124, 0.7);\n  box-shadow:\n    0 26px 80px rgba(0, 0, 0, 0.9),\n    0 0 32px rgba(255, 102, 124, 0.35);\n}\n\n/* Responsive */\n\n@media (max-width: 840px) {\n  .preview-frame {\n    padding: 18px 16px 18px;\n  }\n\n  .preview-title {\n    font-size: 26px;\n  }\n\n  .preview-body {\n    grid-template-columns: minmax(0, 1fr);\n  }\n}\n\n@media (max-width: 640px) {\n  .viewport {\n    padding: 10px;\n  }\n\n  .preview-frame {\n    border-radius: 20px;\n  }\n\n  .preview-body {\n    margin-top: 6px;\n  }\n\n  .preview-form {\n    padding: 14px;\n  }\n\n  .submit-button {\n    width: 100%;\n    justify-content: center;\n  }\n}\n``````preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Form Preview</title>\n  <link rel=\"stylesheet\" href=\"preview.css\">\n  <script type=\"module\" src=\"preview.js\"></script>\n</head>\n<body>\n  <main class=\"viewport\">\n    <section class=\"preview-frame\">\n      <header class=\"preview-header\">\n        <div class=\"preview-badge\">Preview channel</div>\n        <h1 class=\"preview-title\">Submit capsule</h1>\n        <p class=\"preview-subtitle\">\n          The form below is wired to a mock <code>/submit</code> endpoint.\n          Hit “Submit” to watch the transport animation.\n        </p>\n      </header>\n\n      <div class=\"preview-body\">\n        <div class=\"aside-copy\">\n          <p class=\"aside-label\">Transmission log</p>\n          <div class=\"log-window\" data-log>\n            <div class=\"log-line log-line--muted\">Awaiting payload…</div>\n          </div>\n        </div>\n\n        <div class=\"form-viewport\" data-state=\"idle\">\n          <div class=\"form-shell\">\n            <div class=\"shell-header\">\n              <span class=\"shell-label\">/submit</span>\n              <span class=\"shell-meta\" data-status-pill>idle</span>\n            </div>\n            <form class=\"preview-form\" action=\"submit\" method=\"post\">\n              <button class=\"submit-button\" type=\"submit\">Submit</button>\n            </form>\n          </div>\n\n          <div class=\"status-lights\">\n            <span class=\"light light--idle\"></span>\n            <span class=\"light light--sending\"></span>\n            <span class=\"light light--success\"></span>\n            <span class=\"light light--error\"></span>\n          </div>\n        </div>\n      </div>\n    </section>\n  </main>\n</body>\n</html>\n``````preview.js\nconst form = document.querySelector(\".preview-form\");\nconst viewport = document.querySelector(\".form-viewport\");\nconst statusPill = document.querySelector(\"[data-status-pill]\");\nconst logWindow = document.querySelector(\"[data-log]\");\nconst lights = {\n  idle: document.querySelector(\".light--idle\"),\n  sending: document.querySelector(\".light--sending\"),\n  success: document.querySelector(\".light--success\"),\n  error: document.querySelector(\".light--error\")\n};\n\nconst setLightState = state => {\n  Object.entries(lights).forEach(([key, el]) => {\n    if (!el) return;\n    if (key === state) {\n      el.setAttribute(\"data-active\", \"true\");\n    } else {\n      el.removeAttribute(\"data-active\");\n    }\n  });\n};\n\nconst pushLog = message => {\n  if (!logWindow) return;\n  const line = document.createElement(\"div\");\n  line.className = \"log-line\";\n  const time = new Date().toISOString().split(\"T\")[1].replace(\"Z\", \"\");\n  line.textContent = `[${time}] ${message}`;\n  logWindow.appendChild(line);\n  logWindow.scrollTop = logWindow.scrollHeight;\n};\n\nconst setState = state => {\n  if (!viewport || !statusPill) return;\n  viewport.setAttribute(\"data-state\", state);\n  statusPill.textContent = state;\n  switch (state) {\n    case \"idle\":\n      statusPill.style.borderColor = \"rgba(158,214,255,0.5)\";\n      setLightState(\"idle\");\n      break;\n    case \"sending\":\n      statusPill.style.borderColor = \"rgba(255,217,111,0.8)\";\n      setLightState(\"sending\");\n      break;\n    case \"success\":\n      statusPill.style.borderColor = \"rgba(78,230,183,0.8)\";\n      setLightState(\"success\");\n      break;\n    case \"error\":\n      statusPill.style.borderColor = \"rgba(255,102,124,0.85)\";\n      setLightState(\"error\");\n      break;\n  }\n};\n\nif (form) {\n  form.addEventListener(\"submit\", event => {\n    event.preventDefault();\n    setState(\"sending\");\n    pushLog(\"Dispatching payload to /submit …\");\n\n    const shimmer = form.querySelector(\".submit-button\");\n    if (shimmer) {\n      shimmer.style.setProperty(\"--running\", \"true\");\n      shimmer.style.animation = \"none\";\n      // Trigger reflow\n      void shimmer.offsetWidth;\n      shimmer.style.animation = \"buttonSweep 900ms cubic-bezier(0.33, 1, 0.68, 1)\";\n    }\n\n    setTimeout(() => {\n      const succeed = Math.random() > 0.18;\n      if (succeed) {\n        setState(\"success\");\n        pushLog(\"Payload accepted (200 OK). Channel stable.\");\n      } else {\n        setState(\"error\");\n        pushLog(\"Transmission failed (503). Please retry.\");\n      }\n      setTimeout(() => {\n        setState(\"idle\");\n      }, 2000);\n    }, 900);\n  });\n}\n\n// Inject sweep animation if button exists\nconst style = document.createElement(\"style\");\nstyle.textContent = `\n@keyframes buttonSweep {\n  0% {\n    transform: translateY(-1px);\n    box-shadow:\n      0 26px 70px rgba(0, 0, 0, 0.95),\n      0 0 22px rgba(78, 230, 183, 0.65);\n  }\n  10% {\n    transform: translateY(-1px);\n  }\n  40% {\n    transform: translateY(-1px);\n  }\n  100% {\n    transform: translateY(-1px);\n  }\n}\n.submit-button::before {\n  animation: sweep 900ms cubic-bezier(0.33, 1, 0.68, 1);\n}\n@keyframes sweep {\n  0% {\n    transform: translateX(-120%);\n    opacity: 0.0;\n  }\n  10% {\n    opacity: 0.75;\n  }\n  80% {\n    transform: translateX(120%);\n    opacity: 0.0;\n  }\n  100% {\n    transform: translateX(120%);\n    opacity: 0.0;\n  }\n}\n`;\ndocument.head.appendChild(style);\n```JS class Question constructor params are: title (string), name (string), preview (boolean, default false), and has a member 'root'. 'Question.root' is a fieldset (class 'q', id is param 'name',) containing a title legend (class 'q-title') and a body container (class 'q-body'). Save codes as es-module file 'common/Question.js'. Add a button 'Add Question' (class 'add-question') in 'design.js', and click it to create a Question (random title and unique name) whose root is prepended to the form. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
    this.root = this.#createRoot();
  }

  #createRoot() {
    const fieldset = document.createElement("fieldset");
    fieldset.className = "q";
    fieldset.id = this.name;

    const legend = document.createElement("legend");
    legend.className = "q-title";
    legend.textContent = this.title;

    const body = document.createElement("div");
    body.className = "q-body";

    fieldset.appendChild(legend);
    fieldset.appendChild(body);

    return fieldset;
  }
}
```
# task-1 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: frontend-design\ndescription: Create distinctive, production-grade frontend interfaces with high design quality. Use this skill when the user asks to build web components, pages, artifacts, posters, or applications (examples include websites, landing pages, dashboards, React components, HTML/CSS layouts, or when styling/beautifying any web UI). Generates creative, polished code and UI design that avoids generic AI aesthetics.\nlicense: Complete terms in LICENSE.txt\n---\n\nThis skill guides creation of distinctive, production-grade frontend interfaces that avoid generic \"AI slop\" aesthetics. Implement real working code with exceptional attention to aesthetic details and creative choices.\n\nThe user provides frontend requirements: a component, page, application, or interface to build. They may include context about the purpose, audience, or technical constraints.\n\n## Design Thinking\n\nBefore coding, understand the context and commit to a BOLD aesthetic direction:\n- **Purpose**: What problem does this interface solve? Who uses it?\n- **Tone**: Pick an extreme: brutally minimal, maximalist chaos, retro-futuristic, organic/natural, luxury/refined, playful/toy-like, editorial/magazine, brutalist/raw, art deco/geometric, soft/pastel, industrial/utilitarian, etc. There are so many flavors to choose from. Use these for inspiration but design one that is true to the aesthetic direction.\n- **Constraints**: Technical requirements (framework, performance, accessibility).\n- **Differentiation**: What makes this UNFORGETTABLE? What's the one thing someone will remember?\n\n**CRITICAL**: Choose a clear conceptual direction and execute it with precision. Bold maximalism and refined minimalism both work - the key is intentionality, not intensity.\n\nThen implement working code (HTML/CSS/JS, React, Vue, etc.) that is:\n- Production-grade and functional\n- Visually striking and memorable\n- Cohesive with a clear aesthetic point-of-view\n- Meticulously refined in every detail\n\n## Frontend Aesthetics Guidelines\n\nFocus on:\n- **Typography**: Choose fonts that are beautiful, unique, and interesting. Avoid generic fonts like Arial and Inter; opt instead for distinctive choices that elevate the frontend's aesthetics; unexpected, characterful font choices. Pair a distinctive display font with a refined body font.\n- **Color & Theme**: Commit to a cohesive aesthetic. Use CSS variables for consistency. Dominant colors with sharp accents outperform timid, evenly-distributed palettes.\n- **Motion**: Use animations for effects and micro-interactions. Prioritize CSS-only solutions for HTML. Use Motion library for React when available. Focus on high-impact moments: one well-orchestrated page load with staggered reveals (animation-delay) creates more delight than scattered micro-interactions. Use scroll-triggering and hover states that surprise.\n- **Spatial Composition**: Unexpected layouts. Asymmetry. Overlap. Diagonal flow. Grid-breaking elements. Generous negative space OR controlled density.\n- **Backgrounds & Visual Details**: Create atmosphere and depth rather than defaulting to solid colors. Add contextual effects and textures that match the overall aesthetic. Apply creative forms like gradient meshes, noise textures, geometric patterns, layered transparencies, dramatic shadows, decorative borders, custom cursors, and grain overlays.\n\nNEVER use generic AI-generated aesthetics like overused font families (Inter, Roboto, Arial, system fonts), cliched color schemes (particularly purple gradients on white backgrounds), predictable layouts and component patterns, and cookie-cutter design that lacks context-specific character.\n\nInterpret creatively and make unexpected choices that feel genuinely designed for the context. No design should be the same. Vary between light and dark themes, different fonts, different aesthetics. NEVER converge on common choices (Space Grotesk, for example) across generations.\n\n**IMPORTANT**: Match implementation complexity to the aesthetic vision. Maximalist designs need elaborate code with extensive animations and effects. Minimalist or refined designs need restraint, precision, and careful attention to spacing, typography, and subtle details. Elegance comes from executing the vision well.\n\nRemember: Claude is capable of extraordinary creative work. Don't hold back, show what can truly be created when thinking outside the box and committing fully to a distinctive vision.\n\n"
    },
    {
      "role": "user",
      "content": "```common/Question.js\nexport class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n    this.root = this.#createRoot();\n  }\n\n  #createRoot() {\n    const fieldset = document.createElement(\"fieldset\");\n    fieldset.className = \"q\";\n    fieldset.id = this.name;\n\n    const legend = document.createElement(\"legend\");\n    legend.className = \"q-title\";\n    legend.textContent = this.title;\n\n    const body = document.createElement(\"div\");\n    body.className = \"q-body\";\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n\n    return fieldset;\n  }\n}\n``````design.css\n:root {\n  --bg: #050508;\n  --bg-elevated: #101018;\n  --bg-soft: #131320;\n  --fg: #f5f5fb;\n  --fg-muted: #9a9ab8;\n  --accent: #ffcc57;\n  --accent-soft: rgba(255, 204, 87, 0.14);\n  --accent-strong: #ffd978;\n  --border-subtle: rgba(255, 255, 255, 0.06);\n  --border-strong: rgba(255, 255, 255, 0.18);\n  --shadow-soft: 0 28px 80px rgba(0, 0, 0, 0.8);\n  --radius-lg: 22px;\n  --radius-md: 999px;\n  --grid-color: rgba(255, 255, 255, 0.03);\n  --noise-opacity: 0.12;\n  --transition-fast: 160ms cubic-bezier(0.33, 1, 0.68, 1);\n  --transition-med: 260ms cubic-bezier(0.22, 0.61, 0.36, 1);\n  --font-display: \"DM Serif Display\", \"Bodoni MT\", \"Times New Roman\", serif;\n  --font-sans: \"IBM Plex Sans\", system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n}\n\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  height: 100%;\n}\n\nbody {\n  font-family: var(--font-sans);\n  color: var(--fg);\n  background:\n    radial-gradient(circle at 0% 0%, #15152a 0, transparent 46%),\n    radial-gradient(circle at 100% 100%, #3b1e40 0, transparent 50%),\n    radial-gradient(circle at 50% 120%, #313154 0, transparent 60%),\n    #050508;\n  background-attachment: fixed;\n  -webkit-font-smoothing: antialiased;\n  display: flex;\n}\n\n/* Layout shell */\n\n.page-shell {\n  display: grid;\n  grid-template-columns: minmax(220px, 280px) minmax(0, 1fr);\n  width: 100%;\n  height: 100vh;\n  color: var(--fg);\n}\n\n/* Side rail */\n\n.side-rail {\n  border-right: 1px solid var(--border-subtle);\n  padding: 20px 18px 18px;\n  display: flex;\n  flex-direction: column;\n  gap: 28px;\n  position: relative;\n  backdrop-filter: blur(18px);\n  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.03), transparent 55%);\n}\n\n.side-rail::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background-image: linear-gradient(\n      135deg,\n      rgba(255, 255, 255, 0.08),\n      transparent 18%,\n      transparent 82%,\n      rgba(255, 255, 255, 0.14)\n    );\n  opacity: 0.09;\n  mix-blend-mode: screen;\n  pointer-events: none;\n}\n\n.brand-mark {\n  display: flex;\n  flex-direction: column;\n  gap: 8px;\n  margin-bottom: 8px;\n  position: relative;\n  z-index: 1;\n}\n\n.brand-badge {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  font-size: 11px;\n  letter-spacing: 0.26em;\n  text-transform: uppercase;\n  border-radius: 999px;\n  padding: 5px 12px;\n  border: 1px solid rgba(255, 255, 255, 0.18);\n  background: radial-gradient(circle at 0 0, rgba(255, 231, 173, 0.32), transparent 60%);\n  box-shadow:\n    inset 0 0 0 1px rgba(5, 5, 8, 0.8),\n    0 8px 20px rgba(0, 0, 0, 0.8);\n}\n\n.brand-title {\n  font-family: var(--font-display);\n  font-size: 26px;\n  letter-spacing: 0.12em;\n  text-transform: uppercase;\n  color: var(--accent-strong);\n}\n\n.rail-section {\n  position: relative;\n  z-index: 1;\n  padding: 8px 0 6px;\n  border-top: 1px solid rgba(255, 255, 255, 0.04);\n}\n\n.rail-label {\n  font-size: 11px;\n  text-transform: uppercase;\n  letter-spacing: 0.22em;\n  color: var(--fg-muted);\n  margin: 0 0 10px;\n}\n\n.rail-chip {\n  display: inline-flex;\n  align-items: center;\n  gap: 8px;\n  border-radius: 999px;\n  border: 1px solid var(--border-subtle);\n  padding: 6px 12px;\n  font-size: 11px;\n  text-transform: uppercase;\n  letter-spacing: 0.16em;\n  color: var(--fg-muted);\n  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.04), transparent 60%);\n  cursor: pointer;\n  transition:\n    border-color var(--transition-fast),\n    color var(--transition-fast),\n    background var(--transition-fast),\n    transform var(--transition-fast);\n}\n\n.rail-chip:hover {\n  border-color: rgba(255, 255, 255, 0.22);\n  color: var(--fg);\n  transform: translateY(-1px);\n}\n\n.rail-chip--active {\n  border-color: rgba(255, 204, 87, 0.9);\n  background: linear-gradient(135deg, rgba(255, 204, 87, 0.2), rgba(108, 81, 23, 0.25));\n  color: var(--accent-strong);\n}\n\n.rail-toggle {\n  display: inline-flex;\n  align-items: center;\n  gap: 10px;\n  border-radius: 999px;\n  padding: 5px 10px;\n  border: 1px dashed rgba(255, 255, 255, 0.26);\n  background: rgba(5, 5, 8, 0.7);\n  color: var(--fg-muted);\n  font-size: 11px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  cursor: pointer;\n  transition:\n    border-color var(--transition-fast),\n    background var(--transition-fast),\n    color var(--transition-fast);\n}\n\n.rail-toggle__dot {\n  width: 13px;\n  height: 13px;\n  border-radius: 999px;\n  border: 1px solid rgba(255, 255, 255, 0.4);\n  box-shadow: 0 0 0 1px rgba(5, 5, 8, 0.8), 0 0 16px rgba(255, 255, 255, 0.2) inset;\n  background: radial-gradient(circle at 30% 30%, #fff7d5, #c6a33c);\n}\n\n.rail-toggle__label {\n  white-space: nowrap;\n}\n\n.rail-toggle[data-active=\"true\"] {\n  border-style: solid;\n  color: var(--accent-strong);\n  background: rgba(255, 204, 87, 0.06);\n}\n\n.rail-footer {\n  margin-top: auto;\n  padding-top: 18px;\n  border-top: 1px solid rgba(255, 255, 255, 0.05);\n  font-size: 11px;\n  color: var(--fg-muted);\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  gap: 8px;\n  position: relative;\n  z-index: 1;\n}\n\n.rail-hint kbd {\n  display: inline-flex;\n  border-radius: 4px;\n  padding: 2px 5px;\n  border: 1px solid rgba(255, 255, 255, 0.26);\n  font-size: 10px;\n  font-family: inherit;\n}\n\n/* Main canvas */\n\n.canvas-shell {\n  position: relative;\n  overflow: hidden;\n  padding: 18px 20px 20px;\n}\n\n.canvas-shell::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  opacity: var(--noise-opacity);\n  pointer-events: none;\n  background-image: url(\"data:image/svg+xml,%3Csvg viewBox='0 0 160 160' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.8' numOctaves='3' stitchTiles='noStitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)' opacity='0.45'/%3E%3C/svg%3E\");\n  mix-blend-mode: soft-light;\n}\n\n.canvas-header {\n  position: relative;\n  z-index: 1;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  gap: 18px;\n  margin-bottom: 18px;\n}\n\n.header-meta {\n  display: flex;\n  flex-direction: column;\n  gap: 6px;\n}\n\n.meta-pill {\n  display: inline-flex;\n  align-items: center;\n  padding: 3px 10px;\n  border-radius: 999px;\n  border: 1px solid var(--border-subtle);\n  font-size: 11px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  color: var(--fg-muted);\n  background: rgba(5, 5, 8, 0.75);\n}\n\n.meta-coord {\n  font-size: 11px;\n  letter-spacing: 0.08em;\n  text-transform: uppercase;\n  color: rgba(154, 154, 184, 0.85);\n}\n\n.header-actions {\n  display: flex;\n  align-items: center;\n  gap: 10px;\n}\n\n.ghost-button,\n.primary-button {\n  border-radius: 999px;\n  border: 1px solid var(--border-subtle);\n  background: rgba(5, 5, 8, 0.82);\n  color: var(--fg);\n  padding: 8px 14px;\n  font-size: 12px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  display: inline-flex;\n  align-items: center;\n  gap: 8px;\n  cursor: pointer;\n  transition:\n    background var(--transition-fast),\n    border-color var(--transition-fast),\n    transform var(--transition-fast),\n    box-shadow var(--transition-fast);\n}\n\n.ghost-button:hover {\n  border-color: rgba(255, 255, 255, 0.28);\n  background: rgba(12, 12, 22, 0.96);\n  transform: translateY(-1px);\n  box-shadow: 0 12px 30px rgba(0, 0, 0, 0.65);\n}\n\n.primary-button {\n  border-color: rgba(255, 204, 87, 0.8);\n  background: radial-gradient(circle at 0 0, rgba(255, 204, 87, 0.4), rgba(110, 80, 9, 0.8));\n  box-shadow:\n    0 14px 40px rgba(0, 0, 0, 0.9),\n    0 0 0 1px rgba(5, 5, 8, 0.6) inset;\n}\n\n.primary-button:hover {\n  transform: translateY(-1px);\n  border-color: #ffe39d;\n  box-shadow:\n    0 20px 60px rgba(0, 0, 0, 0.95),\n    0 0 18px rgba(255, 213, 132, 0.5);\n}\n\n/* Stage */\n\n.canvas-stage {\n  position: relative;\n  height: calc(100% - 60px);\n  border-radius: 26px;\n  border: 1px solid rgba(255, 255, 255, 0.06);\n  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.03), transparent 60%),\n    radial-gradient(circle at 100% 100%, rgba(255, 204, 87, 0.06), transparent 60%),\n    rgba(5, 5, 8, 0.84);\n  box-shadow: var(--shadow-soft);\n  padding: 18px;\n  overflow: hidden;\n}\n\n.grid-overlay {\n  position: absolute;\n  inset: 0;\n  opacity: 0;\n  pointer-events: none;\n  transition: opacity var(--transition-med);\n  background-image:\n    linear-gradient(to right, var(--grid-color) 1px, transparent 1px),\n    linear-gradient(to bottom, var(--grid-color) 1px, transparent 1px);\n  background-size: 30px 30px;\n}\n\n.grid-overlay[data-visible=\"true\"] {\n  opacity: 1;\n}\n\n/* Card stack */\n\n.card-stack {\n  position: relative;\n  width: 100%;\n  height: 100%;\n}\n\n.canvas-card {\n  position: absolute;\n  inset: 24px;\n  border-radius: var(--radius-lg);\n  border: 1px solid var(--border-subtle);\n  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.05), transparent 65%),\n    rgba(9, 9, 17, 0.95);\n  box-shadow: 0 26px 70px rgba(0, 0, 0, 0.9);\n  display: flex;\n  flex-direction: column;\n  overflow: hidden;\n  cursor: grab;\n  transform-origin: 50% 50%;\n  transition:\n    transform var(--transition-med),\n    box-shadow var(--transition-med),\n    border-color var(--transition-med),\n    background var(--transition-med);\n}\n\n.canvas-card--primary {\n  transform: translate(-12px, 4px) rotate(-0.6deg);\n  z-index: 2;\n}\n\n.canvas-card--accent {\n  transform: translate(40%, -14px) rotate(4deg) scale(0.78);\n  max-width: 280px;\n  right: 32px;\n  inset-inline-start: auto;\n  border-style: dashed;\n  background: radial-gradient(circle at 110% 0, rgba(255, 204, 87, 0.18), transparent 60%),\n    rgba(20, 13, 9, 0.96);\n}\n\n.canvas-card:active {\n  cursor: grabbing;\n}\n\n.card-chrome {\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  padding: 9px 12px;\n  border-bottom: 1px solid rgba(255, 255, 255, 0.06);\n  background: linear-gradient(to bottom, rgba(255, 255, 255, 0.08), transparent);\n}\n\n.card-chrome--soft {\n  background: linear-gradient(to bottom, rgba(255, 215, 140, 0.22), transparent);\n}\n\n.chrome-dots {\n  display: inline-flex;\n  gap: 6px;\n}\n\n.chrome-dots span {\n  width: 8px;\n  height: 8px;\n  border-radius: 999px;\n  background: radial-gradient(circle at 30% 30%, #fff7d0, #e29a5a);\n  box-shadow: 0 0 0 1px rgba(5, 5, 8, 0.9);\n}\n\n.chrome-label {\n  font-size: 11px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  color: rgba(204, 200, 184, 0.9);\n}\n\n.card-body {\n  padding: 18px 20px 20px;\n  display: flex;\n  flex-direction: column;\n  gap: 14px;\n}\n\n.card-body--compact {\n  gap: 8px;\n}\n\n.page-title {\n  font-family: var(--font-display);\n  font-size: 30px;\n  letter-spacing: 0.19em;\n  text-transform: uppercase;\n  margin: 0;\n}\n\n.page-subtitle {\n  margin: 0;\n  max-width: 420px;\n  font-size: 13px;\n  line-height: 1.6;\n  color: var(--fg-muted);\n}\n\n/* Form shell */\n\n.form-shell {\n  position: relative;\n  margin-top: 2px;\n  border-radius: 18px;\n  border: 1px dashed rgba(255, 255, 255, 0.18);\n  padding: 14px 14px 18px;\n  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.06), transparent 65%),\n    rgba(9, 9, 17, 0.9);\n  box-shadow: inset 0 0 0 1px rgba(5, 5, 8, 0.9);\n}\n\n.shell-caption {\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  gap: 10px;\n  margin-bottom: 8px;\n}\n\n.caption-label {\n  font-size: 10px;\n  letter-spacing: 0.22em;\n  text-transform: uppercase;\n  color: rgba(213, 210, 196, 0.9);\n}\n\n.caption-meta {\n  font-size: 10px;\n  letter-spacing: 0.16em;\n  text-transform: uppercase;\n  color: rgba(154, 154, 184, 0.8);\n}\n\n.design-form {\n  min-height: 110px;\n  border-radius: 14px;\n  border: 1px dashed rgba(255, 255, 255, 0.2);\n  background-image: repeating-linear-gradient(\n      135deg,\n      rgba(255, 255, 255, 0.04),\n      rgba(255, 255, 255, 0.04) 1px,\n      transparent 1px,\n      transparent 6px\n    );\n  background-color: rgba(5, 5, 8, 0.85);\n}\n\n/* Microcopy */\n\n.microcopy {\n  margin-top: 2px;\n  font-size: 11px;\n  letter-spacing: 0.08em;\n  text-transform: uppercase;\n  color: rgba(154, 154, 184, 0.85);\n}\n\n/* Theme reference */\n\n.theme-list {\n  list-style: none;\n  padding: 0;\n  margin: 0;\n  display: grid;\n  gap: 10px;\n}\n\n.theme-list li {\n  display: grid;\n  grid-template-columns: auto 1fr;\n  grid-template-rows: auto auto;\n  column-gap: 8px;\n  row-gap: 0;\n  align-items: center;\n  padding: 6px 8px;\n  border-radius: 12px;\n  border: 1px solid rgba(255, 255, 255, 0.08);\n  background: rgba(12, 10, 6, 0.9);\n}\n\n.theme-dot {\n  grid-row: span 2;\n  width: 16px;\n  height: 16px;\n  border-radius: 999px;\n  box-shadow:\n    0 0 0 1px rgba(5, 5, 8, 0.9),\n    0 0 12px rgba(0, 0, 0, 0.7);\n}\n\n.theme-dot--noir {\n  background: conic-gradient(from 210deg, #ffffff, #9fa3d9, #454567, #010108, #ffffff);\n}\n\n.theme-dot--sand {\n  background: conic-gradient(from 90deg, #f5e2c0, #c69b63, #8b5a2b, #f5e2c0);\n}\n\n.theme-dot--neon {\n  background: conic-gradient(from 180deg, #ffed75, #ff7fd1, #58f0ff, #ffed75);\n}\n\n.theme-name {\n  font-size: 12px;\n  letter-spacing: 0.14em;\n  text-transform: uppercase;\n}\n\n.theme-meta {\n  font-size: 10px;\n  color: rgba(206, 198, 182, 0.85);\n  letter-spacing: 0.08em;\n  text-transform: uppercase;\n}\n\n/* Theme variants */\n\n[data-theme=\"sand\"] body {\n  --bg: #14100c;\n  --bg-elevated: #211910;\n  --bg-soft: #231b12;\n  --fg: #f8f0e6;\n  --fg-muted: #9e8870;\n  --accent: #e9b86d;\n  --accent-soft: rgba(233, 184, 109, 0.2);\n  --accent-strong: #ffd38b;\n  --border-subtle: rgba(248, 240, 230, 0.12);\n  --border-strong: rgba(248, 240, 230, 0.28);\n  --grid-color: rgba(233, 184, 109, 0.12);\n}\n\n[data-theme=\"neon\"] body {\n  --bg: #020010;\n  --bg-elevated: #05001c;\n  --bg-soft: #050024;\n  --fg: #f6f9ff;\n  --fg-muted: #8790c0;\n  --accent: #60f6ff;\n  --accent-soft: rgba(96, 246, 255, 0.18);\n  --accent-strong: #b9f9ff;\n  --border-subtle: rgba(152, 208, 255, 0.22);\n  --border-strong: rgba(188, 239, 255, 0.6);\n  --grid-color: rgba(96, 246, 255, 0.2);\n}\n\n/* Drag interaction elevation */\n\n.canvas-card[data-elevated=\"true\"] {\n  transform: translate(-16px, 0) rotate(-1.2deg) scale(1.01);\n  border-color: rgba(255, 255, 255, 0.2);\n  box-shadow: 0 32px 90px rgba(0, 0, 0, 0.95);\n}\n\n/* Responsive */\n\n@media (max-width: 960px) {\n  .page-shell {\n    grid-template-columns: minmax(0, 1fr);\n  }\n\n  .side-rail {\n    display: none;\n  }\n\n  .canvas-shell {\n    padding: 14px;\n  }\n\n  .canvas-stage {\n    padding: 12px;\n  }\n\n  .canvas-card--accent {\n    display: none;\n  }\n\n  .canvas-card--primary {\n    inset: 16px;\n    transform: none;\n  }\n}\n\n@media (max-width: 640px) {\n  .canvas-card {\n    border-radius: 20px;\n  }\n\n  .page-title {\n    font-size: 22px;\n  }\n\n  .page-subtitle {\n    font-size: 12px;\n  }\n\n  .canvas-header {\n    flex-direction: column-reverse;\n    align-items: flex-start;\n  }\n\n  .header-actions {\n    width: 100%;\n  }\n\n  .header-actions button {\n    flex: 1;\n    justify-content: center;\n  }\n}\n``````design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Design Lab</title>\n  <link rel=\"stylesheet\" href=\"design.css\">\n  <script type=\"module\" src=\"design.js\"></script>\n</head>\n<body>\n  <div class=\"page-shell\">\n    <aside class=\"side-rail\">\n      <div class=\"brand-mark\">\n        <span class=\"brand-badge\">DL-07</span>\n        <span class=\"brand-title\">Design Lab</span>\n      </div>\n      <div class=\"rail-section\">\n        <h2 class=\"rail-label\">Mode</h2>\n        <button class=\"rail-chip rail-chip--active\" data-theme=\"noir\">Noir</button>\n        <button class=\"rail-chip\" data-theme=\"sand\">Sand</button>\n        <button class=\"rail-chip\" data-theme=\"neon\">Neon</button>\n      </div>\n      <div class=\"rail-section\">\n        <h2 class=\"rail-label\">Grid</h2>\n        <button class=\"rail-toggle\" data-grid-toggle>\n          <span class=\"rail-toggle__dot\"></span>\n          <span class=\"rail-toggle__label\">Show layout grid</span>\n        </button>\n      </div>\n      <div class=\"rail-footer\">\n        <span class=\"rail-hint\">Press <kbd>G</kbd> to toggle grid</span>\n      </div>\n    </aside>\n\n    <main class=\"canvas-shell\">\n      <header class=\"canvas-header\">\n        <div class=\"header-meta\">\n          <span class=\"meta-pill\">Form blueprint</span>\n          <span class=\"meta-coord\" data-cursor-readout>–, –</span>\n        </div>\n        <div class=\"header-actions\">\n          <button class=\"ghost-button\" data-randomize>\n            Shuffle layout\n          </button>\n          <button class=\"primary-button\" data-open-preview>\n            Open Preview →\n          </button>\n        </div>\n      </header>\n\n      <section class=\"canvas-stage\">\n        <div class=\"grid-overlay\" data-grid></div>\n\n        <div class=\"card-stack\">\n          <article class=\"canvas-card canvas-card--primary\" data-draggable>\n            <div class=\"card-chrome\">\n              <div class=\"chrome-dots\">\n                <span></span><span></span><span></span>\n              </div>\n              <span class=\"chrome-label\">/design.html</span>\n            </div>\n            <div class=\"card-body\">\n              <h1 class=\"page-title\">Form shell</h1>\n              <p class=\"page-subtitle\">\n                This is the structural sandbox. The form below is intentionally empty;\n                your fields live in another universe.\n              </p>\n\n              <div class=\"form-shell\" data-shell>\n                <div class=\"shell-caption\">\n                  <span class=\"caption-label\">FORM</span>\n                  <span class=\"caption-meta\">static | accepts styling only</span>\n                </div>\n                <form class=\"design-form\">\n                </form>\n              </div>\n\n              <p class=\"microcopy\">\n                Configure visuals, rhythm, and atmosphere here. Content will be injected\n                when you switch to preview mode.\n              </p>\n            </div>\n          </article>\n\n          <article class=\"canvas-card canvas-card--accent\" data-draggable>\n            <div class=\"card-chrome card-chrome--soft\">\n              <span class=\"chrome-label\">Live theming</span>\n            </div>\n            <div class=\"card-body card-body--compact\">\n              <ul class=\"theme-list\">\n                <li>\n                  <span class=\"theme-dot theme-dot--noir\"></span>\n                  <span class=\"theme-name\">Noir blueprint</span>\n                  <span class=\"theme-meta\">High contrast · Grid lines</span>\n                </li>\n                <li>\n                  <span class=\"theme-dot theme-dot--sand\"></span>\n                  <span class=\"theme-name\">Desert proof</span>\n                  <span class=\"theme-meta\">Soft ink · Paper grain</span>\n                </li>\n                <li>\n                  <span class=\"theme-dot theme-dot--neon\"></span>\n                  <span class=\"theme-name\">Signal noise</span>\n                  <span class=\"theme-meta\">Glare · Chromatic edges</span>\n                </li>\n              </ul>\n            </div>\n          </article>\n        </div>\n      </section>\n    </main>\n  </div>\n</body>\n</html>\n``````design.js\nconst root = document.documentElement;\nconst body = document.body;\nconst grid = document.querySelector(\"[data-grid]\");\nconst gridToggle = document.querySelector(\"[data-grid-toggle]\");\nconst themeButtons = document.querySelectorAll(\".rail-chip\");\nconst cursorReadout = document.querySelector(\"[data-cursor-readout]\");\nconst openPreviewBtn = document.querySelector(\"[data-open-preview]\");\nconst randomizeBtn = document.querySelector(\"[data-randomize]\");\nconst draggableCards = document.querySelectorAll(\"[data-draggable]\");\n\n// Theme switching using data-theme on html element\nconst applyTheme = themeName => {\n  document.documentElement.setAttribute(\"data-theme\", themeName);\n};\n\nthemeButtons.forEach(button => {\n  button.addEventListener(\"click\", () => {\n    const themeName = button.getAttribute(\"data-theme\") || \"noir\";\n\n    themeButtons.forEach(b => b.classList.remove(\"rail-chip--active\"));\n    button.classList.add(\"rail-chip--active\");\n\n    applyTheme(themeName);\n  });\n});\n\n// Grid toggle via button + keyboard\nconst setGridVisible = visible => {\n  if (!grid) return;\n  if (visible) {\n    grid.setAttribute(\"data-visible\", \"true\");\n    gridToggle?.setAttribute(\"data-active\", \"true\");\n  } else {\n    grid.removeAttribute(\"data-visible\");\n    gridToggle?.setAttribute(\"data-active\", \"false\");\n  }\n};\n\ngridToggle?.addEventListener(\"click\", () => {\n  const isActive = gridToggle.getAttribute(\"data-active\") === \"true\";\n  setGridVisible(!isActive);\n});\n\nwindow.addEventListener(\"keydown\", event => {\n  if (event.key.toLowerCase() === \"g\") {\n    const isVisible = grid?.getAttribute(\"data-visible\") === \"true\";\n    setGridVisible(!isVisible);\n  }\n});\n\n// Cursor readout inside canvas\nconst canvasStage = document.querySelector(\".canvas-stage\");\nif (canvasStage && cursorReadout) {\n  const rectCache = { left: 0, top: 0 };\n\n  const updateRect = () => {\n    const r = canvasStage.getBoundingClientRect();\n    rectCache.left = r.left;\n    rectCache.top = r.top;\n  };\n\n  updateRect();\n  window.addEventListener(\"resize\", updateRect);\n\n  canvasStage.addEventListener(\"mousemove\", event => {\n    const x = Math.max(0, event.clientX - rectCache.left);\n    const y = Math.max(0, event.clientY - rectCache.top);\n    const snap = value => Math.round(value / 10) * 10;\n    cursorReadout.textContent = `${snap(x)}px, ${snap(y)}px`;\n  });\n\n  canvasStage.addEventListener(\"mouseleave\", () => {\n    cursorReadout.textContent = \"–, –\";\n  });\n}\n\n// Open preview in new tab\nopenPreviewBtn?.addEventListener(\"click\", () => {\n  window.open(\"preview.html\", \"_blank\", \"noopener,noreferrer\");\n});\n\n// Simple pseudo-random layout jitter for cards\nconst jitters = [\n  { x: -14, y: 4, r: -0.6 },\n  { x: -8, y: 10, r: 0.3 },\n  { x: -20, y: -4, r: -1.3 },\n  { x: -4, y: 2, r: 0.9 }\n];\n\nrandomizeBtn?.addEventListener(\"click\", () => {\n  const primaryCard = document.querySelector(\".canvas-card--primary\");\n  const accentCard = document.querySelector(\".canvas-card--accent\");\n  if (!primaryCard) return;\n\n  const pick = jitters[Math.floor(Math.random() * jitters.length)];\n  primaryCard.style.transform = `translate(${pick.x}px, ${pick.y}px) rotate(${pick.r}deg)`;\n\n  if (accentCard) {\n    const sign = Math.random() > 0.5 ? 1 : -1;\n    const scale = 0.72 + Math.random() * 0.12;\n    accentCard.style.transform = `translate(${40 * sign}%, -14px) rotate(${4 * sign}deg) scale(${scale})`;\n  }\n});\n\n// Draggable cards within stage\ndraggableCards.forEach(card => {\n  let startX = 0;\n  let startY = 0;\n  let offsetX = 0;\n  let offsetY = 0;\n  let isDragging = false;\n\n  const onPointerDown = event => {\n    isDragging = true;\n    card.setPointerCapture(event.pointerId);\n    const rect = card.getBoundingClientRect();\n    startX = event.clientX - rect.left;\n    startY = event.clientY - rect.top;\n    const current = new DOMMatrixReadOnly(getComputedStyle(card).transform);\n    offsetX = current.m41;\n    offsetY = current.m42;\n    card.setAttribute(\"data-elevated\", \"true\");\n  };\n\n  const onPointerMove = event => {\n    if (!isDragging) return;\n    const parentRect = canvasStage?.getBoundingClientRect();\n    if (!parentRect) return;\n\n    const nextX = event.clientX - parentRect.left - startX;\n    const nextY = event.clientY - parentRect.top - startY;\n\n    card.style.transform = `translate(${offsetX + nextX}px, ${offsetY + nextY}px)`;\n  };\n\n  const onPointerUp = event => {\n    if (!isDragging) return;\n    isDragging = false;\n    card.releasePointerCapture(event.pointerId);\n    card.removeAttribute(\"data-elevated\");\n  };\n\n  card.addEventListener(\"pointerdown\", onPointerDown);\n  card.addEventListener(\"pointermove\", onPointerMove);\n  card.addEventListener(\"pointerup\", onPointerUp);\n  card.addEventListener(\"pointercancel\", onPointerUp);\n});\n``````preview.css\n:root {\n  --bg: #04070c;\n  --bg-panel: #050c15;\n  --bg-panel-soft: #07121f;\n  --fg: #f9fcff;\n  --fg-muted: #9aafc9;\n  --accent: #4ee6b7;\n  --accent-soft: rgba(78, 230, 183, 0.14);\n  --accent-strong: #9effd7;\n  --danger: #ff667c;\n  --danger-soft: rgba(255, 102, 124, 0.15);\n  --border-subtle: rgba(255, 255, 255, 0.08);\n  --border-strong: rgba(158, 214, 255, 0.6);\n  --shadow-soft: 0 30px 90px rgba(0, 0, 0, 0.9);\n  --font-display: \"Fraunces\", \"Times New Roman\", serif;\n  --font-sans: \"Suisse Intl\", system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n  --radius-lg: 26px;\n  --radius-md: 999px;\n  --transition-fast: 140ms cubic-bezier(0.33, 1, 0.68, 1);\n  --transition-med: 260ms cubic-bezier(0.22, 0.61, 0.36, 1);\n}\n\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  height: 100%;\n}\n\nbody {\n  font-family: var(--font-sans);\n  color: var(--fg);\n  background:\n    radial-gradient(circle at 0 0, #1c234b 0, transparent 55%),\n    radial-gradient(circle at 100% 120%, #11413a 0, transparent 55%),\n    #020309;\n  background-attachment: fixed;\n  -webkit-font-smoothing: antialiased;\n}\n\n.viewport {\n  height: 100vh;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  padding: 20px;\n}\n\n.preview-frame {\n  width: 100%;\n  max-width: 920px;\n  border-radius: var(--radius-lg);\n  border: 1px solid var(--border-subtle);\n  background:\n    radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.14), transparent 60%),\n    radial-gradient(circle at 100% 100%, rgba(78, 230, 183, 0.16), transparent 50%),\n    rgba(5, 10, 18, 0.98);\n  box-shadow: var(--shadow-soft);\n  padding: 22px 24px 24px;\n  position: relative;\n  overflow: hidden;\n}\n\n.preview-frame::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  pointer-events: none;\n  opacity: 0.18;\n  mix-blend-mode: soft-light;\n  background-image: url(\"data:image/svg+xml,%3Csvg viewBox='0 0 160 160' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.9' numOctaves='2' stitchTiles='noStitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)' opacity='0.6'/%3E%3C/svg%3E\");\n}\n\n.preview-header {\n  position: relative;\n  z-index: 1;\n  margin-bottom: 18px;\n}\n\n.preview-badge {\n  display: inline-flex;\n  align-items: center;\n  padding: 4px 12px;\n  border-radius: 999px;\n  border: 1px solid rgba(158, 214, 255, 0.6);\n  background: radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.28), transparent 60%);\n  font-size: 10px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  color: #cfe8ff;\n}\n\n.preview-title {\n  margin: 10px 0 4px;\n  font-family: var(--font-display);\n  font-size: 32px;\n  letter-spacing: 0.19em;\n  text-transform: uppercase;\n}\n\n.preview-subtitle {\n  margin: 0;\n  max-width: 520px;\n  font-size: 13px;\n  line-height: 1.6;\n  color: var(--fg-muted);\n}\n\n.preview-subtitle code {\n  font-family: \"JetBrains Mono\", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, \"Liberation Mono\",\n    \"Courier New\", monospace;\n  font-size: 11px;\n  padding: 2px 4px;\n  border-radius: 4px;\n  background: rgba(5, 10, 18, 0.9);\n  border: 1px solid rgba(158, 214, 255, 0.4);\n}\n\n/* Body layout */\n\n.preview-body {\n  position: relative;\n  z-index: 1;\n  display: grid;\n  grid-template-columns: 1.1fr minmax(280px, 1.1fr);\n  gap: 18px;\n  margin-top: 8px;\n}\n\n/* Log */\n\n.aside-copy {\n  border-radius: 20px;\n  padding: 12px 14px 12px;\n  background: linear-gradient(135deg, rgba(7, 19, 32, 0.9), rgba(6, 13, 24, 0.96));\n  border: 1px solid rgba(158, 214, 255, 0.16);\n  box-shadow: inset 0 0 0 1px rgba(1, 3, 8, 0.8);\n}\n\n.aside-label {\n  margin: 0 0 6px;\n  font-size: 11px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  color: rgba(158, 214, 255, 0.9);\n}\n\n.log-window {\n  border-radius: 14px;\n  border: 1px solid rgba(33, 65, 106, 0.9);\n  background: radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.15), transparent 60%),\n    rgba(1, 7, 18, 0.96);\n  padding: 8px 10px;\n  font-family: \"JetBrains Mono\", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, \"Liberation Mono\",\n    \"Courier New\", monospace;\n  font-size: 11px;\n  height: 150px;\n  overflow: hidden;\n  position: relative;\n}\n\n.log-window::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background-image: linear-gradient(\n      to bottom,\n      rgba(5, 10, 18, 0.7),\n      transparent 24%,\n      transparent 76%,\n      rgba(5, 10, 18, 0.9)\n    );\n  pointer-events: none;\n}\n\n.log-line {\n  white-space: nowrap;\n  overflow: hidden;\n  text-overflow: ellipsis;\n  padding: 1px 0;\n}\n\n.log-line--muted {\n  color: rgba(154, 175, 201, 0.85);\n}\n\n/* Form viewport */\n\n.form-viewport {\n  border-radius: 22px;\n  border: 1px solid rgba(158, 214, 255, 0.22);\n  background:\n    radial-gradient(circle at 110% 0, rgba(78, 230, 183, 0.2), transparent 50%),\n    radial-gradient(circle at 0 100%, rgba(158, 214, 255, 0.15), transparent 50%),\n    rgba(5, 8, 18, 0.96);\n  box-shadow: 0 20px 60px rgba(0, 0, 0, 0.85);\n  padding: 14px 14px 12px;\n  display: flex;\n  flex-direction: column;\n  gap: 10px;\n  position: relative;\n  overflow: hidden;\n  transition:\n    border-color var(--transition-med),\n    box-shadow var(--transition-med),\n    transform var(--transition-med),\n    background var(--transition-med);\n}\n\n.form-shell {\n  border-radius: 18px;\n  padding: 10px 10px 12px;\n  border: 1px solid rgba(158, 214, 255, 0.3);\n  background: linear-gradient(135deg, rgba(5, 10, 18, 0.9), rgba(5, 16, 27, 0.96));\n  box-shadow: inset 0 0 0 1px rgba(1, 3, 8, 0.8);\n  position: relative;\n}\n\n.shell-header {\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  gap: 12px;\n  margin-bottom: 8px;\n}\n\n.shell-label {\n  font-family: \"JetBrains Mono\", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, \"Liberation Mono\",\n    \"Courier New\", monospace;\n  font-size: 11px;\n  color: rgba(158, 214, 255, 0.95);\n}\n\n.shell-meta {\n  font-size: 10px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  border-radius: 999px;\n  padding: 3px 10px;\n  border: 1px solid rgba(158, 214, 255, 0.5);\n  background: radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.18), transparent 60%);\n  color: rgba(191, 237, 255, 0.9);\n}\n\n/* Preview form */\n\n.preview-form {\n  margin: 0;\n  border-radius: 14px;\n  border: 1px dashed rgba(158, 214, 255, 0.55);\n  padding: 18px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  min-height: 88px;\n  background-image: linear-gradient(\n      120deg,\n      rgba(158, 214, 255, 0.08),\n      transparent 36%,\n      transparent 64%,\n      rgba(78, 230, 183, 0.08)\n    ),\n    repeating-linear-gradient(135deg, rgba(12, 24, 40, 0.9), rgba(12, 24, 40, 0.9) 1px, transparent 1px, transparent 6px);\n  background-color: rgba(1, 7, 18, 0.96);\n}\n\n/* Submit button */\n\n.submit-button {\n  border-radius: 999px;\n  border: 1px solid rgba(78, 230, 183, 0.9);\n  padding: 10px 28px;\n  font-size: 13px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  font-weight: 500;\n  background: radial-gradient(circle at 0 0, rgba(78, 230, 183, 0.5), rgba(5, 10, 18, 0.9));\n  color: #051510;\n  box-shadow:\n    0 18px 40px rgba(0, 0, 0, 0.95),\n    0 0 0 1px rgba(1, 3, 8, 0.8) inset;\n  cursor: pointer;\n  display: inline-flex;\n  align-items: center;\n  gap: 10px;\n  position: relative;\n  overflow: hidden;\n  transition:\n    transform var(--transition-fast),\n    box-shadow var(--transition-fast),\n    background var(--transition-fast),\n    border-color var(--transition-fast),\n    color var(--transition-fast);\n}\n\n.submit-button::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background: linear-gradient(120deg, rgba(255, 255, 255, 0), rgba(255, 255, 255, 0.5), rgba(255, 255, 255, 0));\n  transform: translateX(-120%);\n  opacity: 0.0;\n  pointer-events: none;\n}\n\n.submit-button:hover {\n  transform: translateY(-1px) translateZ(0);\n  box-shadow:\n    0 26px 70px rgba(0, 0, 0, 0.95),\n    0 0 22px rgba(78, 230, 183, 0.65);\n  border-color: var(--accent-strong);\n  color: #020a05;\n}\n\n.submit-button:active {\n  transform: translateY(0) scale(0.99);\n  box-shadow: 0 18px 40px rgba(0, 0, 0, 0.95);\n}\n\n/* Status lights */\n\n.status-lights {\n  display: flex;\n  align-items: center;\n  justify-content: flex-end;\n  gap: 6px;\n}\n\n.light {\n  width: 14px;\n  height: 14px;\n  border-radius: 999px;\n  border: 1px solid rgba(255, 255, 255, 0.2);\n  background: radial-gradient(circle at 30% 30%, #1b2438, #050a15);\n  box-shadow: 0 0 0 1px rgba(1, 3, 8, 0.8);\n  opacity: 0.35;\n  transform: scale(0.95);\n  transition:\n    opacity var(--transition-fast),\n    transform var(--transition-fast),\n    box-shadow var(--transition-fast),\n    border-color var(--transition-fast),\n    background var(--transition-fast);\n}\n\n.light--idle[data-active=\"true\"] {\n  opacity: 0.85;\n  border-color: rgba(158, 214, 255, 0.9);\n  background: radial-gradient(circle at 30% 30%, #aed8ff, #1b3558);\n  box-shadow: 0 0 18px rgba(158, 214, 255, 0.9);\n  transform: scale(1);\n}\n\n.light--sending[data-active=\"true\"] {\n  opacity: 1;\n  border-color: rgba(255, 217, 111, 0.9);\n  background: radial-gradient(circle at 30% 30%, #ffeaa0, #9a6c1a);\n  box-shadow: 0 0 18px rgba(255, 217, 111, 0.9);\n  transform: scale(1.05);\n}\n\n.light--success[data-active=\"true\"] {\n  opacity: 1;\n  border-color: rgba(78, 230, 183, 0.9);\n  background: radial-gradient(circle at 30% 30%, #b0ffe0, #14724b);\n  box-shadow: 0 0 18px rgba(78, 230, 183, 0.9);\n  transform: scale(1.05);\n}\n\n.light--error[data-active=\"true\"] {\n  opacity: 1;\n  border-color: rgba(255, 102, 124, 0.9);\n  background: radial-gradient(circle at 30% 30%, #ffc0cc, #872334);\n  box-shadow: 0 0 18px rgba(255, 102, 124, 0.9);\n  transform: scale(1.05);\n}\n\n/* Form viewport state visuals */\n\n.form-viewport[data-state=\"sending\"] {\n  border-color: rgba(255, 217, 111, 0.8);\n  box-shadow:\n    0 26px 80px rgba(0, 0, 0, 0.9),\n    0 0 32px rgba(255, 217, 111, 0.4);\n}\n\n.form-viewport[data-state=\"success\"] {\n  border-color: rgba(78, 230, 183, 0.8);\n  box-shadow:\n    0 26px 80px rgba(0, 0, 0, 0.9),\n    0 0 32px rgba(78, 230, 183, 0.4);\n}\n\n.form-viewport[data-state=\"error\"] {\n  border-color: rgba(255, 102, 124, 0.7);\n  box-shadow:\n    0 26px 80px rgba(0, 0, 0, 0.9),\n    0 0 32px rgba(255, 102, 124, 0.35);\n}\n\n/* Responsive */\n\n@media (max-width: 840px) {\n  .preview-frame {\n    padding: 18px 16px 18px;\n  }\n\n  .preview-title {\n    font-size: 26px;\n  }\n\n  .preview-body {\n    grid-template-columns: minmax(0, 1fr);\n  }\n}\n\n@media (max-width: 640px) {\n  .viewport {\n    padding: 10px;\n  }\n\n  .preview-frame {\n    border-radius: 20px;\n  }\n\n  .preview-body {\n    margin-top: 6px;\n  }\n\n  .preview-form {\n    padding: 14px;\n  }\n\n  .submit-button {\n    width: 100%;\n    justify-content: center;\n  }\n}\n``````preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Form Preview</title>\n  <link rel=\"stylesheet\" href=\"preview.css\">\n  <script type=\"module\" src=\"preview.js\"></script>\n</head>\n<body>\n  <main class=\"viewport\">\n    <section class=\"preview-frame\">\n      <header class=\"preview-header\">\n        <div class=\"preview-badge\">Preview channel</div>\n        <h1 class=\"preview-title\">Submit capsule</h1>\n        <p class=\"preview-subtitle\">\n          The form below is wired to a mock <code>/submit</code> endpoint.\n          Hit “Submit” to watch the transport animation.\n        </p>\n      </header>\n\n      <div class=\"preview-body\">\n        <div class=\"aside-copy\">\n          <p class=\"aside-label\">Transmission log</p>\n          <div class=\"log-window\" data-log>\n            <div class=\"log-line log-line--muted\">Awaiting payload…</div>\n          </div>\n        </div>\n\n        <div class=\"form-viewport\" data-state=\"idle\">\n          <div class=\"form-shell\">\n            <div class=\"shell-header\">\n              <span class=\"shell-label\">/submit</span>\n              <span class=\"shell-meta\" data-status-pill>idle</span>\n            </div>\n            <form class=\"preview-form\" action=\"submit\" method=\"post\">\n              <button class=\"submit-button\" type=\"submit\">Submit</button>\n            </form>\n          </div>\n\n          <div class=\"status-lights\">\n            <span class=\"light light--idle\"></span>\n            <span class=\"light light--sending\"></span>\n            <span class=\"light light--success\"></span>\n            <span class=\"light light--error\"></span>\n          </div>\n        </div>\n      </div>\n    </section>\n  </main>\n</body>\n</html>\n``````preview.js\nconst form = document.querySelector(\".preview-form\");\nconst viewport = document.querySelector(\".form-viewport\");\nconst statusPill = document.querySelector(\"[data-status-pill]\");\nconst logWindow = document.querySelector(\"[data-log]\");\nconst lights = {\n  idle: document.querySelector(\".light--idle\"),\n  sending: document.querySelector(\".light--sending\"),\n  success: document.querySelector(\".light--success\"),\n  error: document.querySelector(\".light--error\")\n};\n\nconst setLightState = state => {\n  Object.entries(lights).forEach(([key, el]) => {\n    if (!el) return;\n    if (key === state) {\n      el.setAttribute(\"data-active\", \"true\");\n    } else {\n      el.removeAttribute(\"data-active\");\n    }\n  });\n};\n\nconst pushLog = message => {\n  if (!logWindow) return;\n  const line = document.createElement(\"div\");\n  line.className = \"log-line\";\n  const time = new Date().toISOString().split(\"T\")[1].replace(\"Z\", \"\");\n  line.textContent = `[${time}] ${message}`;\n  logWindow.appendChild(line);\n  logWindow.scrollTop = logWindow.scrollHeight;\n};\n\nconst setState = state => {\n  if (!viewport || !statusPill) return;\n  viewport.setAttribute(\"data-state\", state);\n  statusPill.textContent = state;\n  switch (state) {\n    case \"idle\":\n      statusPill.style.borderColor = \"rgba(158,214,255,0.5)\";\n      setLightState(\"idle\");\n      break;\n    case \"sending\":\n      statusPill.style.borderColor = \"rgba(255,217,111,0.8)\";\n      setLightState(\"sending\");\n      break;\n    case \"success\":\n      statusPill.style.borderColor = \"rgba(78,230,183,0.8)\";\n      setLightState(\"success\");\n      break;\n    case \"error\":\n      statusPill.style.borderColor = \"rgba(255,102,124,0.85)\";\n      setLightState(\"error\");\n      break;\n  }\n};\n\nif (form) {\n  form.addEventListener(\"submit\", event => {\n    event.preventDefault();\n    setState(\"sending\");\n    pushLog(\"Dispatching payload to /submit …\");\n\n    const shimmer = form.querySelector(\".submit-button\");\n    if (shimmer) {\n      shimmer.style.setProperty(\"--running\", \"true\");\n      shimmer.style.animation = \"none\";\n      // Trigger reflow\n      void shimmer.offsetWidth;\n      shimmer.style.animation = \"buttonSweep 900ms cubic-bezier(0.33, 1, 0.68, 1)\";\n    }\n\n    setTimeout(() => {\n      const succeed = Math.random() > 0.18;\n      if (succeed) {\n        setState(\"success\");\n        pushLog(\"Payload accepted (200 OK). Channel stable.\");\n      } else {\n        setState(\"error\");\n        pushLog(\"Transmission failed (503). Please retry.\");\n      }\n      setTimeout(() => {\n        setState(\"idle\");\n      }, 2000);\n    }, 900);\n  });\n}\n\n// Inject sweep animation if button exists\nconst style = document.createElement(\"style\");\nstyle.textContent = `\n@keyframes buttonSweep {\n  0% {\n    transform: translateY(-1px);\n    box-shadow:\n      0 26px 70px rgba(0, 0, 0, 0.95),\n      0 0 22px rgba(78, 230, 183, 0.65);\n  }\n  10% {\n    transform: translateY(-1px);\n  }\n  40% {\n    transform: translateY(-1px);\n  }\n  100% {\n    transform: translateY(-1px);\n  }\n}\n.submit-button::before {\n  animation: sweep 900ms cubic-bezier(0.33, 1, 0.68, 1);\n}\n@keyframes sweep {\n  0% {\n    transform: translateX(-120%);\n    opacity: 0.0;\n  }\n  10% {\n    opacity: 0.75;\n  }\n  80% {\n    transform: translateX(120%);\n    opacity: 0.0;\n  }\n  100% {\n    transform: translateX(120%);\n    opacity: 0.0;\n  }\n}\n`;\ndocument.head.appendChild(style);\n```JS class Question constructor params are: title (string), name (string), preview (boolean, default false), and has a member 'root'. 'Question.root' is a fieldset (class 'q', id is param 'name',) containing a title legend (class 'q-title') and a body container (class 'q-body'). Save codes as es-module file 'common/Question.js'. Add a button 'Add Question' (class 'add-question') in 'design.js', and click it to create a Question (random title and unique name) whose root is prepended to the form. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Question.js,design.css,design.html,design.js,preview.css,preview.html,preview.js for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/survey@0.0.1 test\n> npx @web-bench/test-util 1\ntest/init.spec test/task-1.spec \nRunning 6 tests using 6 workers\n  1) [chromium] › test/task-1.spec.js:27:1 › add question ──────────────────────────────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: locator('.add-question')\n    Expected: visible\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for locator('.add-question')\n      26 |\n      27 | test('add question', async ({ page }) => {\n    > 28 |   await expect(page.locator('.add-question')).toBeVisible()\n         |                                               ^\n      29 |   await page.locator('.add-question').click()\n      30 |   await expect(page.locator('fieldset.q')).toHaveCount(1)\n      31 |   await expect(page.locator('fieldset.q legend.q-title')).toBeVisible()\n        at ./task-1.spec.js:28:47\n    Error Context: test-results/task-1-add-question-chromium/error-context.md\n  2) [chromium] › test/task-1.spec.js:35:1 › add questions ─────────────────────────────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: locator('.add-question')\n    Expected: visible\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for locator('.add-question')\n      34 |\n      35 | test('add questions', async ({ page }) => {\n    > 36 |   await expect(page.locator('.add-question')).toBeVisible()\n         |                                               ^\n      37 |   await page.locator('.add-question').click()\n      38 |   await page.locator('.add-question').click()\n      39 |   await expect(page.locator('.q')).toHaveCount(2)\n        at ./task-1.spec.js:36:47\n    Error Context: test-results/task-1-add-questions-chromium/error-context.md\n  2 failed\n    [chromium] › test/task-1.spec.js:27:1 › add question ───────────────────────────────────────────\n    [chromium] › test/task-1.spec.js:35:1 › add questions ──────────────────────────────────────────\n  4 passed (6.0s)"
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
/common/Question.js
export class Question {
  constructor(title, name, preview = false) {
    this.title = title;
    this.name = name;
    this.preview = preview;
    this.root = this.#createRoot();
  }

  #createRoot() {
    const fieldset = document.createElement("fieldset");
    fieldset.className = "q";
    fieldset.id = this.name;

    const legend = document.createElement("legend");
    legend.className = "q-title";
    legend.textContent = this.title;

    const body = document.createElement("div");
    body.className = "q-body";

    fieldset.appendChild(legend);
    fieldset.appendChild(body);

    return fieldset;
  }
}
```
```css
/design.css
:root {
  --bg: #050508;
  --bg-elevated: #101018;
  --bg-soft: #131320;
  --fg: #f5f5fb;
  --fg-muted: #9a9ab8;
  --accent: #ffcc57;
  --accent-soft: rgba(255, 204, 87, 0.14);
  --accent-strong: #ffd978;
  --border-subtle: rgba(255, 255, 255, 0.06);
  --border-strong: rgba(255, 255, 255, 0.18);
  --shadow-soft: 0 28px 80px rgba(0, 0, 0, 0.8);
  --radius-lg: 22px;
  --radius-md: 999px;
  --grid-color: rgba(255, 255, 255, 0.03);
  --noise-opacity: 0.12;
  --transition-fast: 160ms cubic-bezier(0.33, 1, 0.68, 1);
  --transition-med: 260ms cubic-bezier(0.22, 0.61, 0.36, 1);
  --font-display: "DM Serif Display", "Bodoni MT", "Times New Roman", serif;
  --font-sans: "IBM Plex Sans", system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
}

*,
*::before,
*::after {
  box-sizing: border-box;
}

html,
body {
  margin: 0;
  padding: 0;
  height: 100%;
}

body {
  font-family: var(--font-sans);
  color: var(--fg);
  background:
    radial-gradient(circle at 0% 0%, #15152a 0, transparent 46%),
    radial-gradient(circle at 100% 100%, #3b1e40 0, transparent 50%),
    radial-gradient(circle at 50% 120%, #313154 0, transparent 60%),
    #050508;
  background-attachment: fixed;
  -webkit-font-smoothing: antialiased;
  display: flex;
}

/* Layout shell */

.page-shell {
  display: grid;
  grid-template-columns: minmax(220px, 280px) minmax(0, 1fr);
  width: 100%;
  height: 100vh;
  color: var(--fg);
}

/* Side rail */

.side-rail {
  border-right: 1px solid var(--border-subtle);
  padding: 20px 18px 18px;
  display: flex;
  flex-direction: column;
  gap: 28px;
  position: relative;
  backdrop-filter: blur(18px);
  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.03), transparent 55%);
}

.side-rail::before {
  content: "";
  position: absolute;
  inset: 0;
  background-image: linear-gradient(
      135deg,
      rgba(255, 255, 255, 0.08),
      transparent 18%,
      transparent 82%,
      rgba(255, 255, 255, 0.14)
    );
  opacity: 0.09;
  mix-blend-mode: screen;
  pointer-events: none;
}

.brand-mark {
  display: flex;
  flex-direction: column;
  gap: 8px;
  margin-bottom: 8px;
  position: relative;
  z-index: 1;
}

.brand-badge {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  font-size: 11px;
  letter-spacing: 0.26em;
  text-transform: uppercase;
  border-radius: 999px;
  padding: 5px 12px;
  border: 1px solid rgba(255, 255, 255, 0.18);
  background: radial-gradient(circle at 0 0, rgba(255, 231, 173, 0.32), transparent 60%);
  box-shadow:
    inset 0 0 0 1px rgba(5, 5, 8, 0.8),
    0 8px 20px rgba(0, 0, 0, 0.8);
}

.brand-title {
  font-family: var(--font-display);
  font-size: 26px;
  letter-spacing: 0.12em;
  text-transform: uppercase;
  color: var(--accent-strong);
}

.rail-section {
  position: relative;
  z-index: 1;
  padding: 8px 0 6px;
  border-top: 1px solid rgba(255, 255, 255, 0.04);
}

.rail-label {
  font-size: 11px;
  text-transform: uppercase;
  letter-spacing: 0.22em;
  color: var(--fg-muted);
  margin: 0 0 10px;
}

.rail-chip {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  border-radius: 999px;
  border: 1px solid var(--border-subtle);
  padding: 6px 12px;
  font-size: 11px;
  text-transform: uppercase;
  letter-spacing: 0.16em;
  color: var(--fg-muted);
  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.04), transparent 60%);
  cursor: pointer;
  transition:
    border-color var(--transition-fast),
    color var(--transition-fast),
    background var(--transition-fast),
    transform var(--transition-fast);
}

.rail-chip:hover {
  border-color: rgba(255, 255, 255, 0.22);
  color: var(--fg);
  transform: translateY(-1px);
}

.rail-chip--active {
  border-color: rgba(255, 204, 87, 0.9);
  background: linear-gradient(135deg, rgba(255, 204, 87, 0.2), rgba(108, 81, 23, 0.25));
  color: var(--accent-strong);
}

.rail-toggle {
  display: inline-flex;
  align-items: center;
  gap: 10px;
  border-radius: 999px;
  padding: 5px 10px;
  border: 1px dashed rgba(255, 255, 255, 0.26);
  background: rgba(5, 5, 8, 0.7);
  color: var(--fg-muted);
  font-size: 11px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  cursor: pointer;
  transition:
    border-color var(--transition-fast),
    background var(--transition-fast),
    color var(--transition-fast);
}

.rail-toggle__dot {
  width: 13px;
  height: 13px;
  border-radius: 999px;
  border: 1px solid rgba(255, 255, 255, 0.4);
  box-shadow: 0 0 0 1px rgba(5, 5, 8, 0.8), 0 0 16px rgba(255, 255, 255, 0.2) inset;
  background: radial-gradient(circle at 30% 30%, #fff7d5, #c6a33c);
}

.rail-toggle__label {
  white-space: nowrap;
}

.rail-toggle[data-active="true"] {
  border-style: solid;
  color: var(--accent-strong);
  background: rgba(255, 204, 87, 0.06);
}

.rail-footer {
  margin-top: auto;
  padding-top: 18px;
  border-top: 1px solid rgba(255, 255, 255, 0.05);
  font-size: 11px;
  color: var(--fg-muted);
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 8px;
  position: relative;
  z-index: 1;
}

.rail-hint kbd {
  display: inline-flex;
  border-radius: 4px;
  padding: 2px 5px;
  border: 1px solid rgba(255, 255, 255, 0.26);
  font-size: 10px;
  font-family: inherit;
}

/* Main canvas */

.canvas-shell {
  position: relative;
  overflow: hidden;
  padding: 18px 20px 20px;
}

.canvas-shell::before {
  content: "";
  position: absolute;
  inset: 0;
  opacity: var(--noise-opacity);
  pointer-events: none;
  background-image: url("data:image/svg+xml,%3Csvg viewBox='0 0 160 160' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.8' numOctaves='3' stitchTiles='noStitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)' opacity='0.45'/%3E%3C/svg%3E");
  mix-blend-mode: soft-light;
}

.canvas-header {
  position: relative;
  z-index: 1;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 18px;
  margin-bottom: 18px;
}

.header-meta {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.meta-pill {
  display: inline-flex;
  align-items: center;
  padding: 3px 10px;
  border-radius: 999px;
  border: 1px solid var(--border-subtle);
  font-size: 11px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  color: var(--fg-muted);
  background: rgba(5, 5, 8, 0.75);
}

.meta-coord {
  font-size: 11px;
  letter-spacing: 0.08em;
  text-transform: uppercase;
  color: rgba(154, 154, 184, 0.85);
}

.header-actions {
  display: flex;
  align-items: center;
  gap: 10px;
}

.ghost-button,
.primary-button {
  border-radius: 999px;
  border: 1px solid var(--border-subtle);
  background: rgba(5, 5, 8, 0.82);
  color: var(--fg);
  padding: 8px 14px;
  font-size: 12px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  display: inline-flex;
  align-items: center;
  gap: 8px;
  cursor: pointer;
  transition:
    background var(--transition-fast),
    border-color var(--transition-fast),
    transform var(--transition-fast),
    box-shadow var(--transition-fast);
}

.ghost-button:hover {
  border-color: rgba(255, 255, 255, 0.28);
  background: rgba(12, 12, 22, 0.96);
  transform: translateY(-1px);
  box-shadow: 0 12px 30px rgba(0, 0, 0, 0.65);
}

.primary-button {
  border-color: rgba(255, 204, 87, 0.8);
  background: radial-gradient(circle at 0 0, rgba(255, 204, 87, 0.4), rgba(110, 80, 9, 0.8));
  box-shadow:
    0 14px 40px rgba(0, 0, 0, 0.9),
    0 0 0 1px rgba(5, 5, 8, 0.6) inset;
}

.primary-button:hover {
  transform: translateY(-1px);
  border-color: #ffe39d;
  box-shadow:
    0 20px 60px rgba(0, 0, 0, 0.95),
    0 0 18px rgba(255, 213, 132, 0.5);
}

/* Stage */

.canvas-stage {
  position: relative;
  height: calc(100% - 60px);
  border-radius: 26px;
  border: 1px solid rgba(255, 255, 255, 0.06);
  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.03), transparent 60%),
    radial-gradient(circle at 100% 100%, rgba(255, 204, 87, 0.06), transparent 60%),
    rgba(5, 5, 8, 0.84);
  box-shadow: var(--shadow-soft);
  padding: 18px;
  overflow: hidden;
}

.grid-overlay {
  position: absolute;
  inset: 0;
  opacity: 0;
  pointer-events: none;
  transition: opacity var(--transition-med);
  background-image:
    linear-gradient(to right, var(--grid-color) 1px, transparent 1px),
    linear-gradient(to bottom, var(--grid-color) 1px, transparent 1px);
  background-size: 30px 30px;
}

.grid-overlay[data-visible="true"] {
  opacity: 1;
}

/* Card stack */

.card-stack {
  position: relative;
  width: 100%;
  height: 100%;
}

.canvas-card {
  position: absolute;
  inset: 24px;
  border-radius: var(--radius-lg);
  border: 1px solid var(--border-subtle);
  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.05), transparent 65%),
    rgba(9, 9, 17, 0.95);
  box-shadow: 0 26px 70px rgba(0, 0, 0, 0.9);
  display: flex;
  flex-direction: column;
  overflow: hidden;
  cursor: grab;
  transform-origin: 50% 50%;
  transition:
    transform var(--transition-med),
    box-shadow var(--transition-med),
    border-color var(--transition-med),
    background var(--transition-med);
}

.canvas-card--primary {
  transform: translate(-12px, 4px) rotate(-0.6deg);
  z-index: 2;
}

.canvas-card--accent {
  transform: translate(40%, -14px) rotate(4deg) scale(0.78);
  max-width: 280px;
  right: 32px;
  inset-inline-start: auto;
  border-style: dashed;
  background: radial-gradient(circle at 110% 0, rgba(255, 204, 87, 0.18), transparent 60%),
    rgba(20, 13, 9, 0.96);
}

.canvas-card:active {
  cursor: grabbing;
}

.card-chrome {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 9px 12px;
  border-bottom: 1px solid rgba(255, 255, 255, 0.06);
  background: linear-gradient(to bottom, rgba(255, 255, 255, 0.08), transparent);
}

.card-chrome--soft {
  background: linear-gradient(to bottom, rgba(255, 215, 140, 0.22), transparent);
}

.chrome-dots {
  display: inline-flex;
  gap: 6px;
}

.chrome-dots span {
  width: 8px;
  height: 8px;
  border-radius: 999px;
  background: radial-gradient(circle at 30% 30%, #fff7d0, #e29a5a);
  box-shadow: 0 0 0 1px rgba(5, 5, 8, 0.9);
}

.chrome-label {
  font-size: 11px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  color: rgba(204, 200, 184, 0.9);
}

.card-body {
  padding: 18px 20px 20px;
  display: flex;
  flex-direction: column;
  gap: 14px;
}

.card-body--compact {
  gap: 8px;
}

.page-title {
  font-family: var(--font-display);
  font-size: 30px;
  letter-spacing: 0.19em;
  text-transform: uppercase;
  margin: 0;
}

.page-subtitle {
  margin: 0;
  max-width: 420px;
  font-size: 13px;
  line-height: 1.6;
  color: var(--fg-muted);
}

/* Form shell */

.form-shell {
  position: relative;
  margin-top: 2px;
  border-radius: 18px;
  border: 1px dashed rgba(255, 255, 255, 0.18);
  padding: 14px 14px 18px;
  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.06), transparent 65%),
    rgba(9, 9, 17, 0.9);
  box-shadow: inset 0 0 0 1px rgba(5, 5, 8, 0.9);
}

.shell-caption {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 10px;
  margin-bottom: 8px;
}

.caption-label {
  font-size: 10px;
  letter-spacing: 0.22em;
  text-transform: uppercase;
  color: rgba(213, 210, 196, 0.9);
}

.caption-meta {
  font-size: 10px;
  letter-spacing: 0.16em;
  text-transform: uppercase;
  color: rgba(154, 154, 184, 0.8);
}

.design-form {
  min-height: 110px;
  border-radius: 14px;
  border: 1px dashed rgba(255, 255, 255, 0.2);
  background-image: repeating-linear-gradient(
      135deg,
      rgba(255, 255, 255, 0.04),
      rgba(255, 255, 255, 0.04) 1px,
      transparent 1px,
      transparent 6px
    );
  background-color: rgba(5, 5, 8, 0.85);
}

/* Microcopy */

.microcopy {
  margin-top: 2px;
  font-size: 11px;
  letter-spacing: 0.08em;
  text-transform: uppercase;
  color: rgba(154, 154, 184, 0.85);
}

/* Theme reference */

.theme-list {
  list-style: none;
  padding: 0;
  margin: 0;
  display: grid;
  gap: 10px;
}

.theme-list li {
  display: grid;
  grid-template-columns: auto 1fr;
  grid-template-rows: auto auto;
  column-gap: 8px;
  row-gap: 0;
  align-items: center;
  padding: 6px 8px;
  border-radius: 12px;
  border: 1px solid rgba(255, 255, 255, 0.08);
  background: rgba(12, 10, 6, 0.9);
}

.theme-dot {
  grid-row: span 2;
  width: 16px;
  height: 16px;
  border-radius: 999px;
  box-shadow:
    0 0 0 1px rgba(5, 5, 8, 0.9),
    0 0 12px rgba(0, 0, 0, 0.7);
}

.theme-dot--noir {
  background: conic-gradient(from 210deg, #ffffff, #9fa3d9, #454567, #010108, #ffffff);
}

.theme-dot--sand {
  background: conic-gradient(from 90deg, #f5e2c0, #c69b63, #8b5a2b, #f5e2c0);
}

.theme-dot--neon {
  background: conic-gradient(from 180deg, #ffed75, #ff7fd1, #58f0ff, #ffed75);
}

.theme-name {
  font-size: 12px;
  letter-spacing: 0.14em;
  text-transform: uppercase;
}

.theme-meta {
  font-size: 10px;
  color: rgba(206, 198, 182, 0.85);
  letter-spacing: 0.08em;
  text-transform: uppercase;
}

/* Theme variants */

[data-theme="sand"] body {
  --bg: #14100c;
  --bg-elevated: #211910;
  --bg-soft: #231b12;
  --fg: #f8f0e6;
  --fg-muted: #9e8870;
  --accent: #e9b86d;
  --accent-soft: rgba(233, 184, 109, 0.2);
  --accent-strong: #ffd38b;
  --border-subtle: rgba(248, 240, 230, 0.12);
  --border-strong: rgba(248, 240, 230, 0.28);
  --grid-color: rgba(233, 184, 109, 0.12);
}

[data-theme="neon"] body {
  --bg: #020010;
  --bg-elevated: #05001c;
  --bg-soft: #050024;
  --fg: #f6f9ff;
  --fg-muted: #8790c0;
  --accent: #60f6ff;
  --accent-soft: rgba(96, 246, 255, 0.18);
  --accent-strong: #b9f9ff;
  --border-subtle: rgba(152, 208, 255, 0.22);
  --border-strong: rgba(188, 239, 255, 0.6);
  --grid-color: rgba(96, 246, 255, 0.2);
}

/* Drag interaction elevation */

.canvas-card[data-elevated="true"] {
  transform: translate(-16px, 0) rotate(-1.2deg) scale(1.01);
  border-color: rgba(255, 255, 255, 0.2);
  box-shadow: 0 32px 90px rgba(0, 0, 0, 0.95);
}

/* Add Question button */

.add-question {
  border-radius: 999px;
  border: 1px solid var(--border-subtle);
  background: rgba(5, 5, 8, 0.82);
  color: var(--fg);
  padding: 8px 14px;
  font-size: 12px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  display: inline-flex;
  align-items: center;
  gap: 8px;
  cursor: pointer;
  transition:
    background var(--transition-fast),
    border-color var(--transition-fast),
    transform var(--transition-fast),
    box-shadow var(--transition-fast);
}

.add-question:hover {
  border-color: rgba(255, 255, 255, 0.28);
  background: rgba(12, 12, 22, 0.96);
  transform: translateY(-1px);
  box-shadow: 0 12px 30px rgba(0, 0, 0, 0.65);
}

/* Question styling */

.q {
  border-radius: 10px;
  border: 1px solid var(--border-subtle);
  padding: 10px 12px;
  margin: 6px;
  color: var(--fg);
}

.q-title {
  font-size: 13px;
  letter-spacing: 0.12em;
  text-transform: uppercase;
  padding: 0 4px;
}

.q-body {
  margin-top: 6px;
}

/* Responsive */

@media (max-width: 960px) {
  .page-shell {
    grid-template-columns: minmax(0, 1fr);
  }

  .side-rail {
    display: none;
  }

  .canvas-shell {
    padding: 14px;
  }

  .canvas-stage {
    padding: 12px;
  }

  .canvas-card--accent {
    display: none;
  }

  .canvas-card--primary {
    inset: 16px;
    transform: none;
  }
}

@media (max-width: 640px) {
  .canvas-card {
    border-radius: 20px;
  }

  .page-title {
    font-size: 22px;
  }

  .page-subtitle {
    font-size: 12px;
  }

  .canvas-header {
    flex-direction: column-reverse;
    align-items: flex-start;
  }

  .header-actions {
    width: 100%;
  }

  .header-actions button {
    flex: 1;
    justify-content: center;
  }
}
```
```html
/design.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Design Lab</title>
  <link rel="stylesheet" href="design.css">
  <script type="module" src="design.js"></script>
</head>
<body>
  <div class="page-shell">
    <aside class="side-rail">
      <div class="brand-mark">
        <span class="brand-badge">DL-07</span>
        <span class="brand-title">Design Lab</span>
      </div>
      <div class="rail-section">
        <h2 class="rail-label">Mode</h2>
        <button class="rail-chip rail-chip--active" data-theme="noir">Noir</button>
        <button class="rail-chip" data-theme="sand">Sand</button>
        <button class="rail-chip" data-theme="neon">Neon</button>
      </div>
      <div class="rail-section">
        <h2 class="rail-label">Grid</h2>
        <button class="rail-toggle" data-grid-toggle>
          <span class="rail-toggle__dot"></span>
          <span class="rail-toggle__label">Show layout grid</span>
        </button>
      </div>
      <div class="rail-footer">
        <span class="rail-hint">Press <kbd>G</kbd> to toggle grid</span>
      </div>
    </aside>

    <main class="canvas-shell">
      <header class="canvas-header">
        <div class="header-meta">
          <span class="meta-pill">Form blueprint</span>
          <span class="meta-coord" data-cursor-readout>–, –</span>
        </div>
        <div class="header-actions">
          <button class="ghost-button add-question" type="button">
            Add Question
          </button>
          <button class="ghost-button" data-randomize>
            Shuffle layout
          </button>
          <button class="primary-button" data-open-preview>
            Open Preview →
          </button>
        </div>
      </header>

      <section class="canvas-stage">
        <div class="grid-overlay" data-grid></div>

        <div class="card-stack">
          <article class="canvas-card canvas-card--primary" data-draggable>
            <div class="card-chrome">
              <div class="chrome-dots">
                <span></span><span></span><span></span>
              </div>
              <span class="chrome-label">/design.html</span>
            </div>
            <div class="card-body">
              <h1 class="page-title">Form shell</h1>
              <p class="page-subtitle">
                This is the structural sandbox. The form below is intentionally empty;
                your fields live in another universe.
              </p>

              <div class="form-shell" data-shell>
                <div class="shell-caption">
                  <span class="caption-label">FORM</span>
                  <span class="caption-meta">static | accepts styling only</span>
                </div>
                <form class="design-form">
                </form>
              </div>

              <p class="microcopy">
                Configure visuals, rhythm, and atmosphere here. Content will be injected
                when you switch to preview mode.
              </p>
            </div>
          </article>

          <article class="canvas-card canvas-card--accent" data-draggable>
            <div class="card-chrome card-chrome--soft">
              <span class="chrome-label">Live theming</span>
            </div>
            <div class="card-body card-body--compact">
              <ul class="theme-list">
                <li>
                  <span class="theme-dot theme-dot--noir"></span>
                  <span class="theme-name">Noir blueprint</span>
                  <span class="theme-meta">High contrast · Grid lines</span>
                </li>
                <li>
                  <span class="theme-dot theme-dot--sand"></span>
                  <span class="theme-name">Desert proof</span>
                  <span class="theme-meta">Soft ink · Paper grain</span>
                </li>
                <li>
                  <span class="theme-dot theme-dot--neon"></span>
                  <span class="theme-name">Signal noise</span>
                  <span class="theme-meta">Glare · Chromatic edges</span>
                </li>
              </ul>
            </div>
          </article>
        </div>
      </section>
    </main>
  </div>
</body>
</html>
```
```javascript
/design.js
import { Question } from "./common/Question.js";

const root = document.documentElement;
const body = document.body;
const grid = document.querySelector("[data-grid]");
const gridToggle = document.querySelector("[data-grid-toggle]");
const themeButtons = document.querySelectorAll(".rail-chip");
const cursorReadout = document.querySelector("[data-cursor-readout]");
const openPreviewBtn = document.querySelector("[data-open-preview]");
const randomizeBtn = document.querySelector("[data-randomize]");
const draggableCards = document.querySelectorAll("[data-draggable]");
const addQuestionBtn = document.querySelector(".add-question");
const designForm = document.querySelector(".design-form");

// Theme switching using data-theme on html element
const applyTheme = themeName => {
  document.documentElement.setAttribute("data-theme", themeName);
};

themeButtons.forEach(button => {
  button.addEventListener("click", () => {
    const themeName = button.getAttribute("data-theme") || "noir";

    themeButtons.forEach(b => b.classList.remove("rail-chip--active"));
    button.classList.add("rail-chip--active");

    applyTheme(themeName);
  });
});

// Grid toggle via button + keyboard
const setGridVisible = visible => {
  if (!grid) return;
  if (visible) {
    grid.setAttribute("data-visible", "true");
    gridToggle?.setAttribute("data-active", "true");
  } else {
    grid.removeAttribute("data-visible");
    gridToggle?.setAttribute("data-active", "false");
  }
};

gridToggle?.addEventListener("click", () => {
  const isActive = gridToggle.getAttribute("data-active") === "true";
  setGridVisible(!isActive);
});

window.addEventListener("keydown", event => {
  if (event.key.toLowerCase() === "g") {
    const isVisible = grid?.getAttribute("data-visible") === "true";
    setGridVisible(!isVisible);
  }
});

// Cursor readout inside canvas
const canvasStage = document.querySelector(".canvas-stage");
if (canvasStage && cursorReadout) {
  const rectCache = { left: 0, top: 0 };

  const updateRect = () => {
    const r = canvasStage.getBoundingClientRect();
    rectCache.left = r.left;
    rectCache.top = r.top;
  };

  updateRect();
  window.addEventListener("resize", updateRect);

  canvasStage.addEventListener("mousemove", event => {
    const x = Math.max(0, event.clientX - rectCache.left);
    const y = Math.max(0, event.clientY - rectCache.top);
    const snap = value => Math.round(value / 10) * 10;
    cursorReadout.textContent = `${snap(x)}px, ${snap(y)}px`;
  });

  canvasStage.addEventListener("mouseleave", () => {
    cursorReadout.textContent = "–, –";
  });
}

// Open preview in new tab
openPreviewBtn?.addEventListener("click", () => {
  window.open("preview.html", "_blank", "noopener,noreferrer");
});

// Simple pseudo-random layout jitter for cards
const jitters = [
  { x: -14, y: 4, r: -0.6 },
  { x: -8, y: 10, r: 0.3 },
  { x: -20, y: -4, r: -1.3 },
  { x: -4, y: 2, r: 0.9 }
];

randomizeBtn?.addEventListener("click", () => {
  const primaryCard = document.querySelector(".canvas-card--primary");
  const accentCard = document.querySelector(".canvas-card--accent");
  if (!primaryCard) return;

  const pick = jitters[Math.floor(Math.random() * jitters.length)];
  primaryCard.style.transform = `translate(${pick.x}px, ${pick.y}px) rotate(${pick.r}deg)`;

  if (accentCard) {
    const sign = Math.random() > 0.5 ? 1 : -1;
    const scale = 0.72 + Math.random() * 0.12;
    accentCard.style.transform = `translate(${40 * sign}%, -14px) rotate(${4 * sign}deg) scale(${scale})`;
  }
});

// Draggable cards within stage
draggableCards.forEach(card => {
  let startX = 0;
  let startY = 0;
  let offsetX = 0;
  let offsetY = 0;
  let isDragging = false;

  const onPointerDown = event => {
    isDragging = true;
    card.setPointerCapture(event.pointerId);
    const rect = card.getBoundingClientRect();
    startX = event.clientX - rect.left;
    startY = event.clientY - rect.top;
    const current = new DOMMatrixReadOnly(getComputedStyle(card).transform);
    offsetX = current.m41;
    offsetY = current.m42;
    card.setAttribute("data-elevated", "true");
  };

  const onPointerMove = event => {
    if (!isDragging) return;
    const parentRect = canvasStage?.getBoundingClientRect();
    if (!parentRect) return;

    const nextX = event.clientX - parentRect.left - startX;
    const nextY = event.clientY - parentRect.top - startY;

    card.style.transform = `translate(${offsetX + nextX}px, ${offsetY + nextY}px)`;
  };

  const onPointerUp = event => {
    if (!isDragging) return;
    isDragging = false;
    card.releasePointerCapture(event.pointerId);
    card.removeAttribute("data-elevated");
  };

  card.addEventListener("pointerdown", onPointerDown);
  card.addEventListener("pointermove", onPointerMove);
  card.addEventListener("pointerup", onPointerUp);
  card.addEventListener("pointercancel", onPointerUp);
});

// Add Question handling
let questionCount = 0;
const sampleTitles = [
  "Untitled Question",
  "Signal Check",
  "Field Probe",
  "Latency Pulse",
  "Channel Query"
];

const getRandomTitle = () => {
  const idx = Math.floor(Math.random() * sampleTitles.length);
  return sampleTitles[idx];
};

addQuestionBtn?.addEventListener("click", () => {
  if (!designForm) return;
  questionCount += 1;
  const title = getRandomTitle();
  const name = `q-${questionCount}`;
  const question = new Question(title, name, false);
  if (designForm.firstChild) {
    designForm.insertBefore(question.root, designForm.firstChild);
  } else {
    designForm.appendChild(question.root);
  }
});
```
```css
/preview.css
:root {
  --bg: #04070c;
  --bg-panel: #050c15;
  --bg-panel-soft: #07121f;
  --fg: #f9fcff;
  --fg-muted: #9aafc9;
  --accent: #4ee6b7;
  --accent-soft: rgba(78, 230, 183, 0.14);
  --accent-strong: #9effd7;
  --danger: #ff667c;
  --danger-soft: rgba(255, 102, 124, 0.15);
  --border-subtle: rgba(255, 255, 255, 0.08);
  --border-strong: rgba(158, 214, 255, 0.6);
  --shadow-soft: 0 30px 90px rgba(0, 0, 0, 0.9);
  --font-display: "Fraunces", "Times New Roman", serif;
  --font-sans: "Suisse Intl", system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
  --radius-lg: 26px;
  --radius-md: 999px;
  --transition-fast: 140ms cubic-bezier(0.33, 1, 0.68, 1);
  --transition-med: 260ms cubic-bezier(0.22, 0.61, 0.36, 1);
}

*,
*::before,
*::after {
  box-sizing: border-box;
}

html,
body {
  margin: 0;
  padding: 0;
  height: 100%;
}

body {
  font-family: var(--font-sans);
  color: var(--fg);
  background:
    radial-gradient(circle at 0 0, #1c234b 0, transparent 55%),
    radial-gradient(circle at 100% 120%, #11413a 0, transparent 55%),
    #020309;
  background-attachment: fixed;
  -webkit-font-smoothing: antialiased;
}

.viewport {
  height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 20px;
}

.preview-frame {
  width: 100%;
  max-width: 920px;
  border-radius: var(--radius-lg);
  border: 1px solid var(--border-subtle);
  background:
    radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.14), transparent 60%),
    radial-gradient(circle at 100% 100%, rgba(78, 230, 183, 0.16), transparent 50%),
    rgba(5, 10, 18, 0.98);
  box-shadow: var(--shadow-soft);
  padding: 22px 24px 24px;
  position: relative;
  overflow: hidden;
}

.preview-frame::before {
  content: "";
  position: absolute;
  inset: 0;
  pointer-events: none;
  opacity: 0.18;
  mix-blend-mode: soft-light;
  background-image: url("data:image/svg+xml,%3Csvg viewBox='0 0 160 160' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.9' numOctaves='2' stitchTiles='noStitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)' opacity='0.6'/%3E%3C/svg%3E");
}

.preview-header {
  position: relative;
  z-index: 1;
  margin-bottom: 18px;
}

.preview-badge {
  display: inline-flex;
  align-items: center;
  padding: 4px 12px;
  border-radius: 999px;
  border: 1px solid rgba(158, 214, 255, 0.6);
  background: radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.28), transparent 60%);
  font-size: 10px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  color: #cfe8ff;
}

.preview-title {
  margin: 10px 0 4px;
  font-family: var(--font-display);
  font-size: 32px;
  letter-spacing: 0.19em;
  text-transform: uppercase;
}

.preview-subtitle {
  margin: 0;
  max-width: 520px;
  font-size: 13px;
  line-height: 1.6;
  color: var(--fg-muted);
}

.preview-subtitle code {
  font-family: "JetBrains Mono", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, "Liberation Mono",
    "Courier New", monospace;
  font-size: 11px;
  padding: 2px 4px;
  border-radius: 4px;
  background: rgba(5, 10, 18, 0.9);
  border: 1px solid rgba(158, 214, 255, 0.4);
}

/* Body layout */

.preview-body {
  position: relative;
  z-index: 1;
  display: grid;
  grid-template-columns: 1.1fr minmax(280px, 1.1fr);
  gap: 18px;
  margin-top: 8px;
}

/* Log */

.aside-copy {
  border-radius: 20px;
  padding: 12px 14px 12px;
  background: linear-gradient(135deg, rgba(7, 19, 32, 0.9), rgba(6, 13, 24, 0.96));
  border: 1px solid rgba(158, 214, 255, 0.16);
  box-shadow: inset 0 0 0 1px rgba(1, 3, 8, 0.8);
}

.aside-label {
  margin: 0 0 6px;
  font-size: 11px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  color: rgba(158, 214, 255, 0.9);
}

.log-window {
  border-radius: 14px;
  border: 1px solid rgba(33, 65, 106, 0.9);
  background: radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.15), transparent 60%),
    rgba(1, 7, 18, 0.96);
  padding: 8px 10px;
  font-family: "JetBrains Mono", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, "Liberation Mono",
    "Courier New", monospace;
  font-size: 11px;
  height: 150px;
  overflow: hidden;
  position: relative;
}

.log-window::before {
  content: "";
  position: absolute;
  inset: 0;
  background-image: linear-gradient(
      to bottom,
      rgba(5, 10, 18, 0.7),
      transparent 24%,
      transparent 76%,
      rgba(5, 10, 18, 0.9)
    );
  pointer-events: none;
}

.log-line {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
  padding: 1px 0;
}

.log-line--muted {
  color: rgba(154, 175, 201, 0.85);
}

/* Form viewport */

.form-viewport {
  border-radius: 22px;
  border: 1px solid rgba(158, 214, 255, 0.22);
  background:
    radial-gradient(circle at 110% 0, rgba(78, 230, 183, 0.2), transparent 50%),
    radial-gradient(circle at 0 100%, rgba(158, 214, 255, 0.15), transparent 50%),
    rgba(5, 8, 18, 0.96);
  box-shadow: 0 20px 60px rgba(0, 0, 0, 0.85);
  padding: 14px 14px 12px;
  display: flex;
  flex-direction: column;
  gap: 10px;
  position: relative;
  overflow: hidden;
  transition:
    border-color var(--transition-med),
    box-shadow var(--transition-med),
    transform var(--transition-med),
    background var(--transition-med);
}

.form-shell {
  border-radius: 18px;
  padding: 10px 10px 12px;
  border: 1px solid rgba(158, 214, 255, 0.3);
  background: linear-gradient(135deg, rgba(5, 10, 18, 0.9), rgba(5, 16, 27, 0.96));
  box-shadow: inset 0 0 0 1px rgba(1, 3, 8, 0.8);
  position: relative;
}

.shell-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  margin-bottom: 8px;
}

.shell-label {
  font-family: "JetBrains Mono", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, "Liberation Mono",
    "Courier New", monospace;
  font-size: 11px;
  color: rgba(158, 214, 255, 0.95);
}

.shell-meta {
  font-size: 10px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  border-radius: 999px;
  padding: 3px 10px;
  border: 1px solid rgba(158, 214, 255, 0.5);
  background: radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.18), transparent 60%);
  color: rgba(191, 237, 255, 0.9);
}

/* Preview form */

.preview-form {
  margin: 0;
  border-radius: 14px;
  border: 1px dashed rgba(158, 214, 255, 0.55);
  padding: 18px;
  display: flex;
  align-items: center;
  justify-content: center;
  min-height: 88px;
  background-image: linear-gradient(
      120deg,
      rgba(158, 214, 255, 0.08),
      transparent 36%,
      transparent 64%,
      rgba(78, 230, 183, 0.08)
    ),
    repeating-linear-gradient(135deg, rgba(12, 24, 40, 0.9), rgba(12, 24, 40, 0.9) 1px, transparent 1px, transparent 6px);
  background-color: rgba(1, 7, 18, 0.96);
}

/* Submit button */

.submit-button {
  border-radius: 999px;
  border: 1px solid rgba(78, 230, 183, 0.9);
  padding: 10px 28px;
  font-size: 13px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  font-weight: 500;
  background: radial-gradient(circle at 0 0, rgba(78, 230, 183, 0.5), rgba(5, 10, 18, 0.9));
  color: #051510;
  box-shadow:
    0 18px 40px rgba(0, 0, 0, 0.95),
    0 0 0 1px rgba(1, 3, 8, 0.8) inset;
  cursor: pointer;
  display: inline-flex;
  align-items: center;
  gap: 10px;
  position: relative;
  overflow: hidden;
  transition:
    transform var(--transition-fast),
    box-shadow var(--transition-fast),
    background var(--transition-fast),
    border-color var(--transition-fast),
    color var(--transition-fast);
}

.submit-button::before {
  content: "";
  position: absolute;
  inset: 0;
  background: linear-gradient(120deg, rgba(255, 255, 255, 0), rgba(255, 255, 255, 0.5), rgba(255, 255, 255, 0));
  transform: translateX(-120%);
  opacity: 0.0;
  pointer-events: none;
}

.submit-button:hover {
  transform: translateY(-1px) translateZ(0);
  box-shadow:
    0 26px 70px rgba(0, 0, 0, 0.95),
    0 0 22px rgba(78, 230, 183, 0.65);
  border-color: var(--accent-strong);
  color: #020a05;
}

.submit-button:active {
  transform: translateY(0) scale(0.99);
  box-shadow: 0 18px 40px rgba(0, 0, 0, 0.95);
}

/* Status lights */

.status-lights {
  display: flex;
  align-items: center;
  justify-content: flex-end;
  gap: 6px;
}

.light {
  width: 14px;
  height: 14px;
  border-radius: 999px;
  border: 1px solid rgba(255, 255, 255, 0.2);
  background: radial-gradient(circle at 30% 30%, #1b2438, #050a15);
  box-shadow: 0 0 0 1px rgba(1, 3, 8, 0.8);
  opacity: 0.35;
  transform: scale(0.95);
  transition:
    opacity var(--transition-fast),
    transform var(--transition-fast),
    box-shadow var(--transition-fast),
    border-color var(--transition-fast),
    background var(--transition-fast);
}

.light--idle[data-active="true"] {
  opacity: 0.85;
  border-color: rgba(158, 214, 255, 0.9);
  background: radial-gradient(circle at 30% 30%, #aed8ff, #1b3558);
  box-shadow: 0 0 18px rgba(158, 214, 255, 0.9);
  transform: scale(1);
}

.light--sending[data-active="true"] {
  opacity: 1;
  border-color: rgba(255, 217, 111, 0.9);
  background: radial-gradient(circle at 30% 30%, #ffeaa0, #9a6c1a);
  box-shadow: 0 0 18px rgba(255, 217, 111, 0.9);
  transform: scale(1.05);
}

.light--success[data-active="true"] {
  opacity: 1;
  border-color: rgba(78, 230, 183, 0.9);
  background: radial-gradient(circle at 30% 30%, #b0ffe0, #14724b);
  box-shadow: 0 0 18px rgba(78, 230, 183, 0.9);
  transform: scale(1.05);
}

.light--error[data-active="true"] {
  opacity: 1;
  border-color: rgba(255, 102, 124, 0.9);
  background: radial-gradient(circle at 30% 30%, #ffc0cc, #872334);
  box-shadow: 0 0 18px rgba(255, 102, 124, 0.9);
  transform: scale(1.05);
}

/* Form viewport state visuals */

.form-viewport[data-state="sending"] {
  border-color: rgba(255, 217, 111, 0.8);
  box-shadow:
    0 26px 80px rgba(0, 0, 0, 0.9),
    0 0 32px rgba(255, 217, 111, 0.4);
}

.form-viewport[data-state="success"] {
  border-color: rgba(78, 230, 183, 0.8);
  box-shadow:
    0 26px 80px rgba(0, 0, 0, 0.9),
    0 0 32px rgba(78, 230, 183, 0.4);
}

.form-viewport[data-state="error"] {
  border-color: rgba(255, 102, 124, 0.7);
  box-shadow:
    0 26px 80px rgba(0, 0, 0, 0.9),
    0 0 32px rgba(255, 102, 124, 0.35);
}

/* Responsive */

@media (max-width: 840px) {
  .preview-frame {
    padding: 18px 16px 18px;
  }

  .preview-title {
    font-size: 26px;
  }

  .preview-body {
    grid-template-columns: minmax(0, 1fr);
  }
}

@media (max-width: 640px) {
  .viewport {
    padding: 10px;
  }

  .preview-frame {
    border-radius: 20px;
  }

  .preview-body {
    margin-top: 6px;
  }

  .preview-form {
    padding: 14px;
  }

  .submit-button {
    width: 100%;
    justify-content: center;
  }
}
```
```html
/preview.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Form Preview</title>
  <link rel="stylesheet" href="preview.css">
  <script type="module" src="preview.js"></script>
</head>
<body>
  <main class="viewport">
    <section class="preview-frame">
      <header class="preview-header">
        <div class="preview-badge">Preview channel</div>
        <h1 class="preview-title">Submit capsule</h1>
        <p class="preview-subtitle">
          The form below is wired to a mock <code>/submit</code> endpoint.
          Hit “Submit” to watch the transport animation.
        </p>
      </header>

      <div class="preview-body">
        <div class="aside-copy">
          <p class="aside-label">Transmission log</p>
          <div class="log-window" data-log>
            <div class="log-line log-line--muted">Awaiting payload…</div>
          </div>
        </div>

        <div class="form-viewport" data-state="idle">
          <div class="form-shell">
            <div class="shell-header">
              <span class="shell-label">/submit</span>
              <span class="shell-meta" data-status-pill>idle</span>
            </div>
            <form class="preview-form" action="submit" method="post">
              <button class="submit-button" type="submit">Submit</button>
            </form>
          </div>

          <div class="status-lights">
            <span class="light light--idle"></span>
            <span class="light light--sending"></span>
            <span class="light light--success"></span>
            <span class="light light--error"></span>
          </div>
        </div>
      </div>
    </section>
  </main>
</body>
</html>
```
```javascript
/preview.js
const form = document.querySelector(".preview-form");
const viewport = document.querySelector(".form-viewport");
const statusPill = document.querySelector("[data-status-pill]");
const logWindow = document.querySelector("[data-log]");
const lights = {
  idle: document.querySelector(".light--idle"),
  sending: document.querySelector(".light--sending"),
  success: document.querySelector(".light--success"),
  error: document.querySelector(".light--error")
};

const setLightState = state => {
  Object.entries(lights).forEach(([key, el]) => {
    if (!el) return;
    if (key === state) {
      el.setAttribute("data-active", "true");
    } else {
      el.removeAttribute("data-active");
    }
  });
};

const pushLog = message => {
  if (!logWindow) return;
  const line = document.createElement("div");
  line.className = "log-line";
  const time = new Date().toISOString().split("T")[1].replace("Z", "");
  line.textContent = `[${time}] ${message}`;
  logWindow.appendChild(line);
  logWindow.scrollTop = logWindow.scrollHeight;
};

const setState = state => {
  if (!viewport || !statusPill) return;
  viewport.setAttribute("data-state", state);
  statusPill.textContent = state;
  switch (state) {
    case "idle":
      statusPill.style.borderColor = "rgba(158,214,255,0.5)";
      setLightState("idle");
      break;
    case "sending":
      statusPill.style.borderColor = "rgba(255,217,111,0.8)";
      setLightState("sending");
      break;
    case "success":
      statusPill.style.borderColor = "rgba(78,230,183,0.8)";
      setLightState("success");
      break;
    case "error":
      statusPill.style.borderColor = "rgba(255,102,124,0.85)";
      setLightState("error");
      break;
  }
};

if (form) {
  form.addEventListener("submit", event => {
    event.preventDefault();
    setState("sending");
    pushLog("Dispatching payload to /submit …");

    const shimmer = form.querySelector(".submit-button");
    if (shimmer) {
      shimmer.style.setProperty("--running", "true");
      shimmer.style.animation = "none";
      // Trigger reflow
      void shimmer.offsetWidth;
      shimmer.style.animation = "buttonSweep 900ms cubic-bezier(0.33, 1, 0.68, 1)";
    }

    setTimeout(() => {
      const succeed = Math.random() > 0.18;
      if (succeed) {
        setState("success");
        pushLog("Payload accepted (200 OK). Channel stable.");
      } else {
        setState("error");
        pushLog("Transmission failed (503). Please retry.");
      }
      setTimeout(() => {
        setState("idle");
      }, 2000);
    }, 900);
  });
}

// Inject sweep animation if button exists
const style = document.createElement("style");
style.textContent = `
@keyframes buttonSweep {
  0% {
    transform: translateY(-1px);
    box-shadow:
      0 26px 70px rgba(0, 0, 0, 0.95),
      0 0 22px rgba(78, 230, 183, 0.65);
  }
  10% {
    transform: translateY(-1px);
  }
  40% {
    transform: translateY(-1px);
  }
  100% {
    transform: translateY(-1px);
  }
}
.submit-button::before {
  animation: sweep 900ms cubic-bezier(0.33, 1, 0.68, 1);
}
@keyframes sweep {
  0% {
    transform: translateX(-120%);
    opacity: 0.0;
  }
  10% {
    opacity: 0.75;
  }
  80% {
    transform: translateX(120%);
    opacity: 0.0;
  }
  100% {
    transform: translateX(120%);
    opacity: 0.0;
  }
}
`;
document.head.appendChild(style);
```
# task-2 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: frontend-design\ndescription: Create distinctive, production-grade frontend interfaces with high design quality. Use this skill when the user asks to build web components, pages, artifacts, posters, or applications (examples include websites, landing pages, dashboards, React components, HTML/CSS layouts, or when styling/beautifying any web UI). Generates creative, polished code and UI design that avoids generic AI aesthetics.\nlicense: Complete terms in LICENSE.txt\n---\n\nThis skill guides creation of distinctive, production-grade frontend interfaces that avoid generic \"AI slop\" aesthetics. Implement real working code with exceptional attention to aesthetic details and creative choices.\n\nThe user provides frontend requirements: a component, page, application, or interface to build. They may include context about the purpose, audience, or technical constraints.\n\n## Design Thinking\n\nBefore coding, understand the context and commit to a BOLD aesthetic direction:\n- **Purpose**: What problem does this interface solve? Who uses it?\n- **Tone**: Pick an extreme: brutally minimal, maximalist chaos, retro-futuristic, organic/natural, luxury/refined, playful/toy-like, editorial/magazine, brutalist/raw, art deco/geometric, soft/pastel, industrial/utilitarian, etc. There are so many flavors to choose from. Use these for inspiration but design one that is true to the aesthetic direction.\n- **Constraints**: Technical requirements (framework, performance, accessibility).\n- **Differentiation**: What makes this UNFORGETTABLE? What's the one thing someone will remember?\n\n**CRITICAL**: Choose a clear conceptual direction and execute it with precision. Bold maximalism and refined minimalism both work - the key is intentionality, not intensity.\n\nThen implement working code (HTML/CSS/JS, React, Vue, etc.) that is:\n- Production-grade and functional\n- Visually striking and memorable\n- Cohesive with a clear aesthetic point-of-view\n- Meticulously refined in every detail\n\n## Frontend Aesthetics Guidelines\n\nFocus on:\n- **Typography**: Choose fonts that are beautiful, unique, and interesting. Avoid generic fonts like Arial and Inter; opt instead for distinctive choices that elevate the frontend's aesthetics; unexpected, characterful font choices. Pair a distinctive display font with a refined body font.\n- **Color & Theme**: Commit to a cohesive aesthetic. Use CSS variables for consistency. Dominant colors with sharp accents outperform timid, evenly-distributed palettes.\n- **Motion**: Use animations for effects and micro-interactions. Prioritize CSS-only solutions for HTML. Use Motion library for React when available. Focus on high-impact moments: one well-orchestrated page load with staggered reveals (animation-delay) creates more delight than scattered micro-interactions. Use scroll-triggering and hover states that surprise.\n- **Spatial Composition**: Unexpected layouts. Asymmetry. Overlap. Diagonal flow. Grid-breaking elements. Generous negative space OR controlled density.\n- **Backgrounds & Visual Details**: Create atmosphere and depth rather than defaulting to solid colors. Add contextual effects and textures that match the overall aesthetic. Apply creative forms like gradient meshes, noise textures, geometric patterns, layered transparencies, dramatic shadows, decorative borders, custom cursors, and grain overlays.\n\nNEVER use generic AI-generated aesthetics like overused font families (Inter, Roboto, Arial, system fonts), cliched color schemes (particularly purple gradients on white backgrounds), predictable layouts and component patterns, and cookie-cutter design that lacks context-specific character.\n\nInterpret creatively and make unexpected choices that feel genuinely designed for the context. No design should be the same. Vary between light and dark themes, different fonts, different aesthetics. NEVER converge on common choices (Space Grotesk, for example) across generations.\n\n**IMPORTANT**: Match implementation complexity to the aesthetic vision. Maximalist designs need elaborate code with extensive animations and effects. Minimalist or refined designs need restraint, precision, and careful attention to spacing, typography, and subtle details. Elegance comes from executing the vision well.\n\nRemember: Claude is capable of extraordinary creative work. Don't hold back, show what can truly be created when thinking outside the box and committing fully to a distinctive vision.\n\n"
    },
    {
      "role": "user",
      "content": "```common/Question.js\nexport class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n    this.root = this.#createRoot();\n  }\n\n  #createRoot() {\n    const fieldset = document.createElement(\"fieldset\");\n    fieldset.className = \"q\";\n    fieldset.id = this.name;\n\n    const legend = document.createElement(\"legend\");\n    legend.className = \"q-title\";\n    legend.textContent = this.title;\n\n    const body = document.createElement(\"div\");\n    body.className = \"q-body\";\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n\n    return fieldset;\n  }\n}\n``````design.css\n:root {\n  --bg: #050508;\n  --bg-elevated: #101018;\n  --bg-soft: #131320;\n  --fg: #f5f5fb;\n  --fg-muted: #9a9ab8;\n  --accent: #ffcc57;\n  --accent-soft: rgba(255, 204, 87, 0.14);\n  --accent-strong: #ffd978;\n  --border-subtle: rgba(255, 255, 255, 0.06);\n  --border-strong: rgba(255, 255, 255, 0.18);\n  --shadow-soft: 0 28px 80px rgba(0, 0, 0, 0.8);\n  --radius-lg: 22px;\n  --radius-md: 999px;\n  --grid-color: rgba(255, 255, 255, 0.03);\n  --noise-opacity: 0.12;\n  --transition-fast: 160ms cubic-bezier(0.33, 1, 0.68, 1);\n  --transition-med: 260ms cubic-bezier(0.22, 0.61, 0.36, 1);\n  --font-display: \"DM Serif Display\", \"Bodoni MT\", \"Times New Roman\", serif;\n  --font-sans: \"IBM Plex Sans\", system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n}\n\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  height: 100%;\n}\n\nbody {\n  font-family: var(--font-sans);\n  color: var(--fg);\n  background:\n    radial-gradient(circle at 0% 0%, #15152a 0, transparent 46%),\n    radial-gradient(circle at 100% 100%, #3b1e40 0, transparent 50%),\n    radial-gradient(circle at 50% 120%, #313154 0, transparent 60%),\n    #050508;\n  background-attachment: fixed;\n  -webkit-font-smoothing: antialiased;\n  display: flex;\n}\n\n/* Layout shell */\n\n.page-shell {\n  display: grid;\n  grid-template-columns: minmax(220px, 280px) minmax(0, 1fr);\n  width: 100%;\n  height: 100vh;\n  color: var(--fg);\n}\n\n/* Side rail */\n\n.side-rail {\n  border-right: 1px solid var(--border-subtle);\n  padding: 20px 18px 18px;\n  display: flex;\n  flex-direction: column;\n  gap: 28px;\n  position: relative;\n  backdrop-filter: blur(18px);\n  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.03), transparent 55%);\n}\n\n.side-rail::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background-image: linear-gradient(\n      135deg,\n      rgba(255, 255, 255, 0.08),\n      transparent 18%,\n      transparent 82%,\n      rgba(255, 255, 255, 0.14)\n    );\n  opacity: 0.09;\n  mix-blend-mode: screen;\n  pointer-events: none;\n}\n\n.brand-mark {\n  display: flex;\n  flex-direction: column;\n  gap: 8px;\n  margin-bottom: 8px;\n  position: relative;\n  z-index: 1;\n}\n\n.brand-badge {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  font-size: 11px;\n  letter-spacing: 0.26em;\n  text-transform: uppercase;\n  border-radius: 999px;\n  padding: 5px 12px;\n  border: 1px solid rgba(255, 255, 255, 0.18);\n  background: radial-gradient(circle at 0 0, rgba(255, 231, 173, 0.32), transparent 60%);\n  box-shadow:\n    inset 0 0 0 1px rgba(5, 5, 8, 0.8),\n    0 8px 20px rgba(0, 0, 0, 0.8);\n}\n\n.brand-title {\n  font-family: var(--font-display);\n  font-size: 26px;\n  letter-spacing: 0.12em;\n  text-transform: uppercase;\n  color: var(--accent-strong);\n}\n\n.rail-section {\n  position: relative;\n  z-index: 1;\n  padding: 8px 0 6px;\n  border-top: 1px solid rgba(255, 255, 255, 0.04);\n}\n\n.rail-label {\n  font-size: 11px;\n  text-transform: uppercase;\n  letter-spacing: 0.22em;\n  color: var(--fg-muted);\n  margin: 0 0 10px;\n}\n\n.rail-chip {\n  display: inline-flex;\n  align-items: center;\n  gap: 8px;\n  border-radius: 999px;\n  border: 1px solid var(--border-subtle);\n  padding: 6px 12px;\n  font-size: 11px;\n  text-transform: uppercase;\n  letter-spacing: 0.16em;\n  color: var(--fg-muted);\n  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.04), transparent 60%);\n  cursor: pointer;\n  transition:\n    border-color var(--transition-fast),\n    color var(--transition-fast),\n    background var(--transition-fast),\n    transform var(--transition-fast);\n}\n\n.rail-chip:hover {\n  border-color: rgba(255, 255, 255, 0.22);\n  color: var(--fg);\n  transform: translateY(-1px);\n}\n\n.rail-chip--active {\n  border-color: rgba(255, 204, 87, 0.9);\n  background: linear-gradient(135deg, rgba(255, 204, 87, 0.2), rgba(108, 81, 23, 0.25));\n  color: var(--accent-strong);\n}\n\n.rail-toggle {\n  display: inline-flex;\n  align-items: center;\n  gap: 10px;\n  border-radius: 999px;\n  padding: 5px 10px;\n  border: 1px dashed rgba(255, 255, 255, 0.26);\n  background: rgba(5, 5, 8, 0.7);\n  color: var(--fg-muted);\n  font-size: 11px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  cursor: pointer;\n  transition:\n    border-color var(--transition-fast),\n    background var(--transition-fast),\n    color var(--transition-fast);\n}\n\n.rail-toggle__dot {\n  width: 13px;\n  height: 13px;\n  border-radius: 999px;\n  border: 1px solid rgba(255, 255, 255, 0.4);\n  box-shadow: 0 0 0 1px rgba(5, 5, 8, 0.8), 0 0 16px rgba(255, 255, 255, 0.2) inset;\n  background: radial-gradient(circle at 30% 30%, #fff7d5, #c6a33c);\n}\n\n.rail-toggle__label {\n  white-space: nowrap;\n}\n\n.rail-toggle[data-active=\"true\"] {\n  border-style: solid;\n  color: var(--accent-strong);\n  background: rgba(255, 204, 87, 0.06);\n}\n\n.rail-footer {\n  margin-top: auto;\n  padding-top: 18px;\n  border-top: 1px solid rgba(255, 255, 255, 0.05);\n  font-size: 11px;\n  color: var(--fg-muted);\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  gap: 8px;\n  position: relative;\n  z-index: 1;\n}\n\n.rail-hint kbd {\n  display: inline-flex;\n  border-radius: 4px;\n  padding: 2px 5px;\n  border: 1px solid rgba(255, 255, 255, 0.26);\n  font-size: 10px;\n  font-family: inherit;\n}\n\n/* Main canvas */\n\n.canvas-shell {\n  position: relative;\n  overflow: hidden;\n  padding: 18px 20px 20px;\n}\n\n.canvas-shell::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  opacity: var(--noise-opacity);\n  pointer-events: none;\n  background-image: url(\"data:image/svg+xml,%3Csvg viewBox='0 0 160 160' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.8' numOctaves='3' stitchTiles='noStitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)' opacity='0.45'/%3E%3C/svg%3E\");\n  mix-blend-mode: soft-light;\n}\n\n.canvas-header {\n  position: relative;\n  z-index: 1;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  gap: 18px;\n  margin-bottom: 18px;\n}\n\n.header-meta {\n  display: flex;\n  flex-direction: column;\n  gap: 6px;\n}\n\n.meta-pill {\n  display: inline-flex;\n  align-items: center;\n  padding: 3px 10px;\n  border-radius: 999px;\n  border: 1px solid var(--border-subtle);\n  font-size: 11px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  color: var(--fg-muted);\n  background: rgba(5, 5, 8, 0.75);\n}\n\n.meta-coord {\n  font-size: 11px;\n  letter-spacing: 0.08em;\n  text-transform: uppercase;\n  color: rgba(154, 154, 184, 0.85);\n}\n\n.header-actions {\n  display: flex;\n  align-items: center;\n  gap: 10px;\n}\n\n.ghost-button,\n.primary-button {\n  border-radius: 999px;\n  border: 1px solid var(--border-subtle);\n  background: rgba(5, 5, 8, 0.82);\n  color: var(--fg);\n  padding: 8px 14px;\n  font-size: 12px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  display: inline-flex;\n  align-items: center;\n  gap: 8px;\n  cursor: pointer;\n  transition:\n    background var(--transition-fast),\n    border-color var(--transition-fast),\n    transform var(--transition-fast),\n    box-shadow var(--transition-fast);\n}\n\n.ghost-button:hover {\n  border-color: rgba(255, 255, 255, 0.28);\n  background: rgba(12, 12, 22, 0.96);\n  transform: translateY(-1px);\n  box-shadow: 0 12px 30px rgba(0, 0, 0, 0.65);\n}\n\n.primary-button {\n  border-color: rgba(255, 204, 87, 0.8);\n  background: radial-gradient(circle at 0 0, rgba(255, 204, 87, 0.4), rgba(110, 80, 9, 0.8));\n  box-shadow:\n    0 14px 40px rgba(0, 0, 0, 0.9),\n    0 0 0 1px rgba(5, 5, 8, 0.6) inset;\n}\n\n.primary-button:hover {\n  transform: translateY(-1px);\n  border-color: #ffe39d;\n  box-shadow:\n    0 20px 60px rgba(0, 0, 0, 0.95),\n    0 0 18px rgba(255, 213, 132, 0.5);\n}\n\n/* Stage */\n\n.canvas-stage {\n  position: relative;\n  height: calc(100% - 60px);\n  border-radius: 26px;\n  border: 1px solid rgba(255, 255, 255, 0.06);\n  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.03), transparent 60%),\n    radial-gradient(circle at 100% 100%, rgba(255, 204, 87, 0.06), transparent 60%),\n    rgba(5, 5, 8, 0.84);\n  box-shadow: var(--shadow-soft);\n  padding: 18px;\n  overflow: hidden;\n}\n\n.grid-overlay {\n  position: absolute;\n  inset: 0;\n  opacity: 0;\n  pointer-events: none;\n  transition: opacity var(--transition-med);\n  background-image:\n    linear-gradient(to right, var(--grid-color) 1px, transparent 1px),\n    linear-gradient(to bottom, var(--grid-color) 1px, transparent 1px);\n  background-size: 30px 30px;\n}\n\n.grid-overlay[data-visible=\"true\"] {\n  opacity: 1;\n}\n\n/* Card stack */\n\n.card-stack {\n  position: relative;\n  width: 100%;\n  height: 100%;\n}\n\n.canvas-card {\n  position: absolute;\n  inset: 24px;\n  border-radius: var(--radius-lg);\n  border: 1px solid var(--border-subtle);\n  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.05), transparent 65%),\n    rgba(9, 9, 17, 0.95);\n  box-shadow: 0 26px 70px rgba(0, 0, 0, 0.9);\n  display: flex;\n  flex-direction: column;\n  overflow: hidden;\n  cursor: grab;\n  transform-origin: 50% 50%;\n  transition:\n    transform var(--transition-med),\n    box-shadow var(--transition-med),\n    border-color var(--transition-med),\n    background var(--transition-med);\n}\n\n.canvas-card--primary {\n  transform: translate(-12px, 4px) rotate(-0.6deg);\n  z-index: 2;\n}\n\n.canvas-card--accent {\n  transform: translate(40%, -14px) rotate(4deg) scale(0.78);\n  max-width: 280px;\n  right: 32px;\n  inset-inline-start: auto;\n  border-style: dashed;\n  background: radial-gradient(circle at 110% 0, rgba(255, 204, 87, 0.18), transparent 60%),\n    rgba(20, 13, 9, 0.96);\n}\n\n.canvas-card:active {\n  cursor: grabbing;\n}\n\n.card-chrome {\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  padding: 9px 12px;\n  border-bottom: 1px solid rgba(255, 255, 255, 0.06);\n  background: linear-gradient(to bottom, rgba(255, 255, 255, 0.08), transparent);\n}\n\n.card-chrome--soft {\n  background: linear-gradient(to bottom, rgba(255, 215, 140, 0.22), transparent);\n}\n\n.chrome-dots {\n  display: inline-flex;\n  gap: 6px;\n}\n\n.chrome-dots span {\n  width: 8px;\n  height: 8px;\n  border-radius: 999px;\n  background: radial-gradient(circle at 30% 30%, #fff7d0, #e29a5a);\n  box-shadow: 0 0 0 1px rgba(5, 5, 8, 0.9);\n}\n\n.chrome-label {\n  font-size: 11px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  color: rgba(204, 200, 184, 0.9);\n}\n\n.card-body {\n  padding: 18px 20px 20px;\n  display: flex;\n  flex-direction: column;\n  gap: 14px;\n}\n\n.card-body--compact {\n  gap: 8px;\n}\n\n.page-title {\n  font-family: var(--font-display);\n  font-size: 30px;\n  letter-spacing: 0.19em;\n  text-transform: uppercase;\n  margin: 0;\n}\n\n.page-subtitle {\n  margin: 0;\n  max-width: 420px;\n  font-size: 13px;\n  line-height: 1.6;\n  color: var(--fg-muted);\n}\n\n/* Form shell */\n\n.form-shell {\n  position: relative;\n  margin-top: 2px;\n  border-radius: 18px;\n  border: 1px dashed rgba(255, 255, 255, 0.18);\n  padding: 14px 14px 18px;\n  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.06), transparent 65%),\n    rgba(9, 9, 17, 0.9);\n  box-shadow: inset 0 0 0 1px rgba(5, 5, 8, 0.9);\n}\n\n.shell-caption {\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  gap: 10px;\n  margin-bottom: 8px;\n}\n\n.caption-label {\n  font-size: 10px;\n  letter-spacing: 0.22em;\n  text-transform: uppercase;\n  color: rgba(213, 210, 196, 0.9);\n}\n\n.caption-meta {\n  font-size: 10px;\n  letter-spacing: 0.16em;\n  text-transform: uppercase;\n  color: rgba(154, 154, 184, 0.8);\n}\n\n.design-form {\n  min-height: 110px;\n  border-radius: 14px;\n  border: 1px dashed rgba(255, 255, 255, 0.2);\n  background-image: repeating-linear-gradient(\n      135deg,\n      rgba(255, 255, 255, 0.04),\n      rgba(255, 255, 255, 0.04) 1px,\n      transparent 1px,\n      transparent 6px\n    );\n  background-color: rgba(5, 5, 8, 0.85);\n}\n\n/* Microcopy */\n\n.microcopy {\n  margin-top: 2px;\n  font-size: 11px;\n  letter-spacing: 0.08em;\n  text-transform: uppercase;\n  color: rgba(154, 154, 184, 0.85);\n}\n\n/* Theme reference */\n\n.theme-list {\n  list-style: none;\n  padding: 0;\n  margin: 0;\n  display: grid;\n  gap: 10px;\n}\n\n.theme-list li {\n  display: grid;\n  grid-template-columns: auto 1fr;\n  grid-template-rows: auto auto;\n  column-gap: 8px;\n  row-gap: 0;\n  align-items: center;\n  padding: 6px 8px;\n  border-radius: 12px;\n  border: 1px solid rgba(255, 255, 255, 0.08);\n  background: rgba(12, 10, 6, 0.9);\n}\n\n.theme-dot {\n  grid-row: span 2;\n  width: 16px;\n  height: 16px;\n  border-radius: 999px;\n  box-shadow:\n    0 0 0 1px rgba(5, 5, 8, 0.9),\n    0 0 12px rgba(0, 0, 0, 0.7);\n}\n\n.theme-dot--noir {\n  background: conic-gradient(from 210deg, #ffffff, #9fa3d9, #454567, #010108, #ffffff);\n}\n\n.theme-dot--sand {\n  background: conic-gradient(from 90deg, #f5e2c0, #c69b63, #8b5a2b, #f5e2c0);\n}\n\n.theme-dot--neon {\n  background: conic-gradient(from 180deg, #ffed75, #ff7fd1, #58f0ff, #ffed75);\n}\n\n.theme-name {\n  font-size: 12px;\n  letter-spacing: 0.14em;\n  text-transform: uppercase;\n}\n\n.theme-meta {\n  font-size: 10px;\n  color: rgba(206, 198, 182, 0.85);\n  letter-spacing: 0.08em;\n  text-transform: uppercase;\n}\n\n/* Theme variants */\n\n[data-theme=\"sand\"] body {\n  --bg: #14100c;\n  --bg-elevated: #211910;\n  --bg-soft: #231b12;\n  --fg: #f8f0e6;\n  --fg-muted: #9e8870;\n  --accent: #e9b86d;\n  --accent-soft: rgba(233, 184, 109, 0.2);\n  --accent-strong: #ffd38b;\n  --border-subtle: rgba(248, 240, 230, 0.12);\n  --border-strong: rgba(248, 240, 230, 0.28);\n  --grid-color: rgba(233, 184, 109, 0.12);\n}\n\n[data-theme=\"neon\"] body {\n  --bg: #020010;\n  --bg-elevated: #05001c;\n  --bg-soft: #050024;\n  --fg: #f6f9ff;\n  --fg-muted: #8790c0;\n  --accent: #60f6ff;\n  --accent-soft: rgba(96, 246, 255, 0.18);\n  --accent-strong: #b9f9ff;\n  --border-subtle: rgba(152, 208, 255, 0.22);\n  --border-strong: rgba(188, 239, 255, 0.6);\n  --grid-color: rgba(96, 246, 255, 0.2);\n}\n\n/* Drag interaction elevation */\n\n.canvas-card[data-elevated=\"true\"] {\n  transform: translate(-16px, 0) rotate(-1.2deg) scale(1.01);\n  border-color: rgba(255, 255, 255, 0.2);\n  box-shadow: 0 32px 90px rgba(0, 0, 0, 0.95);\n}\n\n/* Add Question button */\n\n.add-question {\n  border-radius: 999px;\n  border: 1px solid var(--border-subtle);\n  background: rgba(5, 5, 8, 0.82);\n  color: var(--fg);\n  padding: 8px 14px;\n  font-size: 12px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  display: inline-flex;\n  align-items: center;\n  gap: 8px;\n  cursor: pointer;\n  transition:\n    background var(--transition-fast),\n    border-color var(--transition-fast),\n    transform var(--transition-fast),\n    box-shadow var(--transition-fast);\n}\n\n.add-question:hover {\n  border-color: rgba(255, 255, 255, 0.28);\n  background: rgba(12, 12, 22, 0.96);\n  transform: translateY(-1px);\n  box-shadow: 0 12px 30px rgba(0, 0, 0, 0.65);\n}\n\n/* Question styling */\n\n.q {\n  border-radius: 10px;\n  border: 1px solid var(--border-subtle);\n  padding: 10px 12px;\n  margin: 6px;\n  color: var(--fg);\n}\n\n.q-title {\n  font-size: 13px;\n  letter-spacing: 0.12em;\n  text-transform: uppercase;\n  padding: 0 4px;\n}\n\n.q-body {\n  margin-top: 6px;\n}\n\n/* Responsive */\n\n@media (max-width: 960px) {\n  .page-shell {\n    grid-template-columns: minmax(0, 1fr);\n  }\n\n  .side-rail {\n    display: none;\n  }\n\n  .canvas-shell {\n    padding: 14px;\n  }\n\n  .canvas-stage {\n    padding: 12px;\n  }\n\n  .canvas-card--accent {\n    display: none;\n  }\n\n  .canvas-card--primary {\n    inset: 16px;\n    transform: none;\n  }\n}\n\n@media (max-width: 640px) {\n  .canvas-card {\n    border-radius: 20px;\n  }\n\n  .page-title {\n    font-size: 22px;\n  }\n\n  .page-subtitle {\n    font-size: 12px;\n  }\n\n  .canvas-header {\n    flex-direction: column-reverse;\n    align-items: flex-start;\n  }\n\n  .header-actions {\n    width: 100%;\n  }\n\n  .header-actions button {\n    flex: 1;\n    justify-content: center;\n  }\n}\n``````design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Design Lab</title>\n  <link rel=\"stylesheet\" href=\"design.css\">\n  <script type=\"module\" src=\"design.js\"></script>\n</head>\n<body>\n  <div class=\"page-shell\">\n    <aside class=\"side-rail\">\n      <div class=\"brand-mark\">\n        <span class=\"brand-badge\">DL-07</span>\n        <span class=\"brand-title\">Design Lab</span>\n      </div>\n      <div class=\"rail-section\">\n        <h2 class=\"rail-label\">Mode</h2>\n        <button class=\"rail-chip rail-chip--active\" data-theme=\"noir\">Noir</button>\n        <button class=\"rail-chip\" data-theme=\"sand\">Sand</button>\n        <button class=\"rail-chip\" data-theme=\"neon\">Neon</button>\n      </div>\n      <div class=\"rail-section\">\n        <h2 class=\"rail-label\">Grid</h2>\n        <button class=\"rail-toggle\" data-grid-toggle>\n          <span class=\"rail-toggle__dot\"></span>\n          <span class=\"rail-toggle__label\">Show layout grid</span>\n        </button>\n      </div>\n      <div class=\"rail-footer\">\n        <span class=\"rail-hint\">Press <kbd>G</kbd> to toggle grid</span>\n      </div>\n    </aside>\n\n    <main class=\"canvas-shell\">\n      <header class=\"canvas-header\">\n        <div class=\"header-meta\">\n          <span class=\"meta-pill\">Form blueprint</span>\n          <span class=\"meta-coord\" data-cursor-readout>–, –</span>\n        </div>\n        <div class=\"header-actions\">\n          <button class=\"ghost-button add-question\" type=\"button\">\n            Add Question\n          </button>\n          <button class=\"ghost-button\" data-randomize>\n            Shuffle layout\n          </button>\n          <button class=\"primary-button\" data-open-preview>\n            Open Preview →\n          </button>\n        </div>\n      </header>\n\n      <section class=\"canvas-stage\">\n        <div class=\"grid-overlay\" data-grid></div>\n\n        <div class=\"card-stack\">\n          <article class=\"canvas-card canvas-card--primary\" data-draggable>\n            <div class=\"card-chrome\">\n              <div class=\"chrome-dots\">\n                <span></span><span></span><span></span>\n              </div>\n              <span class=\"chrome-label\">/design.html</span>\n            </div>\n            <div class=\"card-body\">\n              <h1 class=\"page-title\">Form shell</h1>\n              <p class=\"page-subtitle\">\n                This is the structural sandbox. The form below is intentionally empty;\n                your fields live in another universe.\n              </p>\n\n              <div class=\"form-shell\" data-shell>\n                <div class=\"shell-caption\">\n                  <span class=\"caption-label\">FORM</span>\n                  <span class=\"caption-meta\">static | accepts styling only</span>\n                </div>\n                <form class=\"design-form\">\n                </form>\n              </div>\n\n              <p class=\"microcopy\">\n                Configure visuals, rhythm, and atmosphere here. Content will be injected\n                when you switch to preview mode.\n              </p>\n            </div>\n          </article>\n\n          <article class=\"canvas-card canvas-card--accent\" data-draggable>\n            <div class=\"card-chrome card-chrome--soft\">\n              <span class=\"chrome-label\">Live theming</span>\n            </div>\n            <div class=\"card-body card-body--compact\">\n              <ul class=\"theme-list\">\n                <li>\n                  <span class=\"theme-dot theme-dot--noir\"></span>\n                  <span class=\"theme-name\">Noir blueprint</span>\n                  <span class=\"theme-meta\">High contrast · Grid lines</span>\n                </li>\n                <li>\n                  <span class=\"theme-dot theme-dot--sand\"></span>\n                  <span class=\"theme-name\">Desert proof</span>\n                  <span class=\"theme-meta\">Soft ink · Paper grain</span>\n                </li>\n                <li>\n                  <span class=\"theme-dot theme-dot--neon\"></span>\n                  <span class=\"theme-name\">Signal noise</span>\n                  <span class=\"theme-meta\">Glare · Chromatic edges</span>\n                </li>\n              </ul>\n            </div>\n          </article>\n        </div>\n      </section>\n    </main>\n  </div>\n</body>\n</html>\n``````design.js\nimport { Question } from \"./common/Question.js\";\n\nconst root = document.documentElement;\nconst body = document.body;\nconst grid = document.querySelector(\"[data-grid]\");\nconst gridToggle = document.querySelector(\"[data-grid-toggle]\");\nconst themeButtons = document.querySelectorAll(\".rail-chip\");\nconst cursorReadout = document.querySelector(\"[data-cursor-readout]\");\nconst openPreviewBtn = document.querySelector(\"[data-open-preview]\");\nconst randomizeBtn = document.querySelector(\"[data-randomize]\");\nconst draggableCards = document.querySelectorAll(\"[data-draggable]\");\nconst addQuestionBtn = document.querySelector(\".add-question\");\nconst designForm = document.querySelector(\".design-form\");\n\n// Theme switching using data-theme on html element\nconst applyTheme = themeName => {\n  document.documentElement.setAttribute(\"data-theme\", themeName);\n};\n\nthemeButtons.forEach(button => {\n  button.addEventListener(\"click\", () => {\n    const themeName = button.getAttribute(\"data-theme\") || \"noir\";\n\n    themeButtons.forEach(b => b.classList.remove(\"rail-chip--active\"));\n    button.classList.add(\"rail-chip--active\");\n\n    applyTheme(themeName);\n  });\n});\n\n// Grid toggle via button + keyboard\nconst setGridVisible = visible => {\n  if (!grid) return;\n  if (visible) {\n    grid.setAttribute(\"data-visible\", \"true\");\n    gridToggle?.setAttribute(\"data-active\", \"true\");\n  } else {\n    grid.removeAttribute(\"data-visible\");\n    gridToggle?.setAttribute(\"data-active\", \"false\");\n  }\n};\n\ngridToggle?.addEventListener(\"click\", () => {\n  const isActive = gridToggle.getAttribute(\"data-active\") === \"true\";\n  setGridVisible(!isActive);\n});\n\nwindow.addEventListener(\"keydown\", event => {\n  if (event.key.toLowerCase() === \"g\") {\n    const isVisible = grid?.getAttribute(\"data-visible\") === \"true\";\n    setGridVisible(!isVisible);\n  }\n});\n\n// Cursor readout inside canvas\nconst canvasStage = document.querySelector(\".canvas-stage\");\nif (canvasStage && cursorReadout) {\n  const rectCache = { left: 0, top: 0 };\n\n  const updateRect = () => {\n    const r = canvasStage.getBoundingClientRect();\n    rectCache.left = r.left;\n    rectCache.top = r.top;\n  };\n\n  updateRect();\n  window.addEventListener(\"resize\", updateRect);\n\n  canvasStage.addEventListener(\"mousemove\", event => {\n    const x = Math.max(0, event.clientX - rectCache.left);\n    const y = Math.max(0, event.clientY - rectCache.top);\n    const snap = value => Math.round(value / 10) * 10;\n    cursorReadout.textContent = `${snap(x)}px, ${snap(y)}px`;\n  });\n\n  canvasStage.addEventListener(\"mouseleave\", () => {\n    cursorReadout.textContent = \"–, –\";\n  });\n}\n\n// Open preview in new tab\nopenPreviewBtn?.addEventListener(\"click\", () => {\n  window.open(\"preview.html\", \"_blank\", \"noopener,noreferrer\");\n});\n\n// Simple pseudo-random layout jitter for cards\nconst jitters = [\n  { x: -14, y: 4, r: -0.6 },\n  { x: -8, y: 10, r: 0.3 },\n  { x: -20, y: -4, r: -1.3 },\n  { x: -4, y: 2, r: 0.9 }\n];\n\nrandomizeBtn?.addEventListener(\"click\", () => {\n  const primaryCard = document.querySelector(\".canvas-card--primary\");\n  const accentCard = document.querySelector(\".canvas-card--accent\");\n  if (!primaryCard) return;\n\n  const pick = jitters[Math.floor(Math.random() * jitters.length)];\n  primaryCard.style.transform = `translate(${pick.x}px, ${pick.y}px) rotate(${pick.r}deg)`;\n\n  if (accentCard) {\n    const sign = Math.random() > 0.5 ? 1 : -1;\n    const scale = 0.72 + Math.random() * 0.12;\n    accentCard.style.transform = `translate(${40 * sign}%, -14px) rotate(${4 * sign}deg) scale(${scale})`;\n  }\n});\n\n// Draggable cards within stage\ndraggableCards.forEach(card => {\n  let startX = 0;\n  let startY = 0;\n  let offsetX = 0;\n  let offsetY = 0;\n  let isDragging = false;\n\n  const onPointerDown = event => {\n    isDragging = true;\n    card.setPointerCapture(event.pointerId);\n    const rect = card.getBoundingClientRect();\n    startX = event.clientX - rect.left;\n    startY = event.clientY - rect.top;\n    const current = new DOMMatrixReadOnly(getComputedStyle(card).transform);\n    offsetX = current.m41;\n    offsetY = current.m42;\n    card.setAttribute(\"data-elevated\", \"true\");\n  };\n\n  const onPointerMove = event => {\n    if (!isDragging) return;\n    const parentRect = canvasStage?.getBoundingClientRect();\n    if (!parentRect) return;\n\n    const nextX = event.clientX - parentRect.left - startX;\n    const nextY = event.clientY - parentRect.top - startY;\n\n    card.style.transform = `translate(${offsetX + nextX}px, ${offsetY + nextY}px)`;\n  };\n\n  const onPointerUp = event => {\n    if (!isDragging) return;\n    isDragging = false;\n    card.releasePointerCapture(event.pointerId);\n    card.removeAttribute(\"data-elevated\");\n  };\n\n  card.addEventListener(\"pointerdown\", onPointerDown);\n  card.addEventListener(\"pointermove\", onPointerMove);\n  card.addEventListener(\"pointerup\", onPointerUp);\n  card.addEventListener(\"pointercancel\", onPointerUp);\n});\n\n// Add Question handling\nlet questionCount = 0;\nconst sampleTitles = [\n  \"Untitled Question\",\n  \"Signal Check\",\n  \"Field Probe\",\n  \"Latency Pulse\",\n  \"Channel Query\"\n];\n\nconst getRandomTitle = () => {\n  const idx = Math.floor(Math.random() * sampleTitles.length);\n  return sampleTitles[idx];\n};\n\naddQuestionBtn?.addEventListener(\"click\", () => {\n  if (!designForm) return;\n  questionCount += 1;\n  const title = getRandomTitle();\n  const name = `q-${questionCount}`;\n  const question = new Question(title, name, false);\n  if (designForm.firstChild) {\n    designForm.insertBefore(question.root, designForm.firstChild);\n  } else {\n    designForm.appendChild(question.root);\n  }\n});\n``````preview.css\n:root {\n  --bg: #04070c;\n  --bg-panel: #050c15;\n  --bg-panel-soft: #07121f;\n  --fg: #f9fcff;\n  --fg-muted: #9aafc9;\n  --accent: #4ee6b7;\n  --accent-soft: rgba(78, 230, 183, 0.14);\n  --accent-strong: #9effd7;\n  --danger: #ff667c;\n  --danger-soft: rgba(255, 102, 124, 0.15);\n  --border-subtle: rgba(255, 255, 255, 0.08);\n  --border-strong: rgba(158, 214, 255, 0.6);\n  --shadow-soft: 0 30px 90px rgba(0, 0, 0, 0.9);\n  --font-display: \"Fraunces\", \"Times New Roman\", serif;\n  --font-sans: \"Suisse Intl\", system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n  --radius-lg: 26px;\n  --radius-md: 999px;\n  --transition-fast: 140ms cubic-bezier(0.33, 1, 0.68, 1);\n  --transition-med: 260ms cubic-bezier(0.22, 0.61, 0.36, 1);\n}\n\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  height: 100%;\n}\n\nbody {\n  font-family: var(--font-sans);\n  color: var(--fg);\n  background:\n    radial-gradient(circle at 0 0, #1c234b 0, transparent 55%),\n    radial-gradient(circle at 100% 120%, #11413a 0, transparent 55%),\n    #020309;\n  background-attachment: fixed;\n  -webkit-font-smoothing: antialiased;\n}\n\n.viewport {\n  height: 100vh;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  padding: 20px;\n}\n\n.preview-frame {\n  width: 100%;\n  max-width: 920px;\n  border-radius: var(--radius-lg);\n  border: 1px solid var(--border-subtle);\n  background:\n    radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.14), transparent 60%),\n    radial-gradient(circle at 100% 100%, rgba(78, 230, 183, 0.16), transparent 50%),\n    rgba(5, 10, 18, 0.98);\n  box-shadow: var(--shadow-soft);\n  padding: 22px 24px 24px;\n  position: relative;\n  overflow: hidden;\n}\n\n.preview-frame::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  pointer-events: none;\n  opacity: 0.18;\n  mix-blend-mode: soft-light;\n  background-image: url(\"data:image/svg+xml,%3Csvg viewBox='0 0 160 160' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.9' numOctaves='2' stitchTiles='noStitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)' opacity='0.6'/%3E%3C/svg%3E\");\n}\n\n.preview-header {\n  position: relative;\n  z-index: 1;\n  margin-bottom: 18px;\n}\n\n.preview-badge {\n  display: inline-flex;\n  align-items: center;\n  padding: 4px 12px;\n  border-radius: 999px;\n  border: 1px solid rgba(158, 214, 255, 0.6);\n  background: radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.28), transparent 60%);\n  font-size: 10px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  color: #cfe8ff;\n}\n\n.preview-title {\n  margin: 10px 0 4px;\n  font-family: var(--font-display);\n  font-size: 32px;\n  letter-spacing: 0.19em;\n  text-transform: uppercase;\n}\n\n.preview-subtitle {\n  margin: 0;\n  max-width: 520px;\n  font-size: 13px;\n  line-height: 1.6;\n  color: var(--fg-muted);\n}\n\n.preview-subtitle code {\n  font-family: \"JetBrains Mono\", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, \"Liberation Mono\",\n    \"Courier New\", monospace;\n  font-size: 11px;\n  padding: 2px 4px;\n  border-radius: 4px;\n  background: rgba(5, 10, 18, 0.9);\n  border: 1px solid rgba(158, 214, 255, 0.4);\n}\n\n/* Body layout */\n\n.preview-body {\n  position: relative;\n  z-index: 1;\n  display: grid;\n  grid-template-columns: 1.1fr minmax(280px, 1.1fr);\n  gap: 18px;\n  margin-top: 8px;\n}\n\n/* Log */\n\n.aside-copy {\n  border-radius: 20px;\n  padding: 12px 14px 12px;\n  background: linear-gradient(135deg, rgba(7, 19, 32, 0.9), rgba(6, 13, 24, 0.96));\n  border: 1px solid rgba(158, 214, 255, 0.16);\n  box-shadow: inset 0 0 0 1px rgba(1, 3, 8, 0.8);\n}\n\n.aside-label {\n  margin: 0 0 6px;\n  font-size: 11px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  color: rgba(158, 214, 255, 0.9);\n}\n\n.log-window {\n  border-radius: 14px;\n  border: 1px solid rgba(33, 65, 106, 0.9);\n  background: radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.15), transparent 60%),\n    rgba(1, 7, 18, 0.96);\n  padding: 8px 10px;\n  font-family: \"JetBrains Mono\", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, \"Liberation Mono\",\n    \"Courier New\", monospace;\n  font-size: 11px;\n  height: 150px;\n  overflow: hidden;\n  position: relative;\n}\n\n.log-window::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background-image: linear-gradient(\n      to bottom,\n      rgba(5, 10, 18, 0.7),\n      transparent 24%,\n      transparent 76%,\n      rgba(5, 10, 18, 0.9)\n    );\n  pointer-events: none;\n}\n\n.log-line {\n  white-space: nowrap;\n  overflow: hidden;\n  text-overflow: ellipsis;\n  padding: 1px 0;\n}\n\n.log-line--muted {\n  color: rgba(154, 175, 201, 0.85);\n}\n\n/* Form viewport */\n\n.form-viewport {\n  border-radius: 22px;\n  border: 1px solid rgba(158, 214, 255, 0.22);\n  background:\n    radial-gradient(circle at 110% 0, rgba(78, 230, 183, 0.2), transparent 50%),\n    radial-gradient(circle at 0 100%, rgba(158, 214, 255, 0.15), transparent 50%),\n    rgba(5, 8, 18, 0.96);\n  box-shadow: 0 20px 60px rgba(0, 0, 0, 0.85);\n  padding: 14px 14px 12px;\n  display: flex;\n  flex-direction: column;\n  gap: 10px;\n  position: relative;\n  overflow: hidden;\n  transition:\n    border-color var(--transition-med),\n    box-shadow var(--transition-med),\n    transform var(--transition-med),\n    background var(--transition-med);\n}\n\n.form-shell {\n  border-radius: 18px;\n  padding: 10px 10px 12px;\n  border: 1px solid rgba(158, 214, 255, 0.3);\n  background: linear-gradient(135deg, rgba(5, 10, 18, 0.9), rgba(5, 16, 27, 0.96));\n  box-shadow: inset 0 0 0 1px rgba(1, 3, 8, 0.8);\n  position: relative;\n}\n\n.shell-header {\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  gap: 12px;\n  margin-bottom: 8px;\n}\n\n.shell-label {\n  font-family: \"JetBrains Mono\", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, \"Liberation Mono\",\n    \"Courier New\", monospace;\n  font-size: 11px;\n  color: rgba(158, 214, 255, 0.95);\n}\n\n.shell-meta {\n  font-size: 10px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  border-radius: 999px;\n  padding: 3px 10px;\n  border: 1px solid rgba(158, 214, 255, 0.5);\n  background: radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.18), transparent 60%);\n  color: rgba(191, 237, 255, 0.9);\n}\n\n/* Preview form */\n\n.preview-form {\n  margin: 0;\n  border-radius: 14px;\n  border: 1px dashed rgba(158, 214, 255, 0.55);\n  padding: 18px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  min-height: 88px;\n  background-image: linear-gradient(\n      120deg,\n      rgba(158, 214, 255, 0.08),\n      transparent 36%,\n      transparent 64%,\n      rgba(78, 230, 183, 0.08)\n    ),\n    repeating-linear-gradient(135deg, rgba(12, 24, 40, 0.9), rgba(12, 24, 40, 0.9) 1px, transparent 1px, transparent 6px);\n  background-color: rgba(1, 7, 18, 0.96);\n}\n\n/* Submit button */\n\n.submit-button {\n  border-radius: 999px;\n  border: 1px solid rgba(78, 230, 183, 0.9);\n  padding: 10px 28px;\n  font-size: 13px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  font-weight: 500;\n  background: radial-gradient(circle at 0 0, rgba(78, 230, 183, 0.5), rgba(5, 10, 18, 0.9));\n  color: #051510;\n  box-shadow:\n    0 18px 40px rgba(0, 0, 0, 0.95),\n    0 0 0 1px rgba(1, 3, 8, 0.8) inset;\n  cursor: pointer;\n  display: inline-flex;\n  align-items: center;\n  gap: 10px;\n  position: relative;\n  overflow: hidden;\n  transition:\n    transform var(--transition-fast),\n    box-shadow var(--transition-fast),\n    background var(--transition-fast),\n    border-color var(--transition-fast),\n    color var(--transition-fast);\n}\n\n.submit-button::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background: linear-gradient(120deg, rgba(255, 255, 255, 0), rgba(255, 255, 255, 0.5), rgba(255, 255, 255, 0));\n  transform: translateX(-120%);\n  opacity: 0.0;\n  pointer-events: none;\n}\n\n.submit-button:hover {\n  transform: translateY(-1px) translateZ(0);\n  box-shadow:\n    0 26px 70px rgba(0, 0, 0, 0.95),\n    0 0 22px rgba(78, 230, 183, 0.65);\n  border-color: var(--accent-strong);\n  color: #020a05;\n}\n\n.submit-button:active {\n  transform: translateY(0) scale(0.99);\n  box-shadow: 0 18px 40px rgba(0, 0, 0, 0.95);\n}\n\n/* Status lights */\n\n.status-lights {\n  display: flex;\n  align-items: center;\n  justify-content: flex-end;\n  gap: 6px;\n}\n\n.light {\n  width: 14px;\n  height: 14px;\n  border-radius: 999px;\n  border: 1px solid rgba(255, 255, 255, 0.2);\n  background: radial-gradient(circle at 30% 30%, #1b2438, #050a15);\n  box-shadow: 0 0 0 1px rgba(1, 3, 8, 0.8);\n  opacity: 0.35;\n  transform: scale(0.95);\n  transition:\n    opacity var(--transition-fast),\n    transform var(--transition-fast),\n    box-shadow var(--transition-fast),\n    border-color var(--transition-fast),\n    background var(--transition-fast);\n}\n\n.light--idle[data-active=\"true\"] {\n  opacity: 0.85;\n  border-color: rgba(158, 214, 255, 0.9);\n  background: radial-gradient(circle at 30% 30%, #aed8ff, #1b3558);\n  box-shadow: 0 0 18px rgba(158, 214, 255, 0.9);\n  transform: scale(1);\n}\n\n.light--sending[data-active=\"true\"] {\n  opacity: 1;\n  border-color: rgba(255, 217, 111, 0.9);\n  background: radial-gradient(circle at 30% 30%, #ffeaa0, #9a6c1a);\n  box-shadow: 0 0 18px rgba(255, 217, 111, 0.9);\n  transform: scale(1.05);\n}\n\n.light--success[data-active=\"true\"] {\n  opacity: 1;\n  border-color: rgba(78, 230, 183, 0.9);\n  background: radial-gradient(circle at 30% 30%, #b0ffe0, #14724b);\n  box-shadow: 0 0 18px rgba(78, 230, 183, 0.9);\n  transform: scale(1.05);\n}\n\n.light--error[data-active=\"true\"] {\n  opacity: 1;\n  border-color: rgba(255, 102, 124, 0.9);\n  background: radial-gradient(circle at 30% 30%, #ffc0cc, #872334);\n  box-shadow: 0 0 18px rgba(255, 102, 124, 0.9);\n  transform: scale(1.05);\n}\n\n/* Form viewport state visuals */\n\n.form-viewport[data-state=\"sending\"] {\n  border-color: rgba(255, 217, 111, 0.8);\n  box-shadow:\n    0 26px 80px rgba(0, 0, 0, 0.9),\n    0 0 32px rgba(255, 217, 111, 0.4);\n}\n\n.form-viewport[data-state=\"success\"] {\n  border-color: rgba(78, 230, 183, 0.8);\n  box-shadow:\n    0 26px 80px rgba(0, 0, 0, 0.9),\n    0 0 32px rgba(78, 230, 183, 0.4);\n}\n\n.form-viewport[data-state=\"error\"] {\n  border-color: rgba(255, 102, 124, 0.7);\n  box-shadow:\n    0 26px 80px rgba(0, 0, 0, 0.9),\n    0 0 32px rgba(255, 102, 124, 0.35);\n}\n\n/* Responsive */\n\n@media (max-width: 840px) {\n  .preview-frame {\n    padding: 18px 16px 18px;\n  }\n\n  .preview-title {\n    font-size: 26px;\n  }\n\n  .preview-body {\n    grid-template-columns: minmax(0, 1fr);\n  }\n}\n\n@media (max-width: 640px) {\n  .viewport {\n    padding: 10px;\n  }\n\n  .preview-frame {\n    border-radius: 20px;\n  }\n\n  .preview-body {\n    margin-top: 6px;\n  }\n\n  .preview-form {\n    padding: 14px;\n  }\n\n  .submit-button {\n    width: 100%;\n    justify-content: center;\n  }\n}\n``````preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Form Preview</title>\n  <link rel=\"stylesheet\" href=\"preview.css\">\n  <script type=\"module\" src=\"preview.js\"></script>\n</head>\n<body>\n  <main class=\"viewport\">\n    <section class=\"preview-frame\">\n      <header class=\"preview-header\">\n        <div class=\"preview-badge\">Preview channel</div>\n        <h1 class=\"preview-title\">Submit capsule</h1>\n        <p class=\"preview-subtitle\">\n          The form below is wired to a mock <code>/submit</code> endpoint.\n          Hit “Submit” to watch the transport animation.\n        </p>\n      </header>\n\n      <div class=\"preview-body\">\n        <div class=\"aside-copy\">\n          <p class=\"aside-label\">Transmission log</p>\n          <div class=\"log-window\" data-log>\n            <div class=\"log-line log-line--muted\">Awaiting payload…</div>\n          </div>\n        </div>\n\n        <div class=\"form-viewport\" data-state=\"idle\">\n          <div class=\"form-shell\">\n            <div class=\"shell-header\">\n              <span class=\"shell-label\">/submit</span>\n              <span class=\"shell-meta\" data-status-pill>idle</span>\n            </div>\n            <form class=\"preview-form\" action=\"submit\" method=\"post\">\n              <button class=\"submit-button\" type=\"submit\">Submit</button>\n            </form>\n          </div>\n\n          <div class=\"status-lights\">\n            <span class=\"light light--idle\"></span>\n            <span class=\"light light--sending\"></span>\n            <span class=\"light light--success\"></span>\n            <span class=\"light light--error\"></span>\n          </div>\n        </div>\n      </div>\n    </section>\n  </main>\n</body>\n</html>\n``````preview.js\nconst form = document.querySelector(\".preview-form\");\nconst viewport = document.querySelector(\".form-viewport\");\nconst statusPill = document.querySelector(\"[data-status-pill]\");\nconst logWindow = document.querySelector(\"[data-log]\");\nconst lights = {\n  idle: document.querySelector(\".light--idle\"),\n  sending: document.querySelector(\".light--sending\"),\n  success: document.querySelector(\".light--success\"),\n  error: document.querySelector(\".light--error\")\n};\n\nconst setLightState = state => {\n  Object.entries(lights).forEach(([key, el]) => {\n    if (!el) return;\n    if (key === state) {\n      el.setAttribute(\"data-active\", \"true\");\n    } else {\n      el.removeAttribute(\"data-active\");\n    }\n  });\n};\n\nconst pushLog = message => {\n  if (!logWindow) return;\n  const line = document.createElement(\"div\");\n  line.className = \"log-line\";\n  const time = new Date().toISOString().split(\"T\")[1].replace(\"Z\", \"\");\n  line.textContent = `[${time}] ${message}`;\n  logWindow.appendChild(line);\n  logWindow.scrollTop = logWindow.scrollHeight;\n};\n\nconst setState = state => {\n  if (!viewport || !statusPill) return;\n  viewport.setAttribute(\"data-state\", state);\n  statusPill.textContent = state;\n  switch (state) {\n    case \"idle\":\n      statusPill.style.borderColor = \"rgba(158,214,255,0.5)\";\n      setLightState(\"idle\");\n      break;\n    case \"sending\":\n      statusPill.style.borderColor = \"rgba(255,217,111,0.8)\";\n      setLightState(\"sending\");\n      break;\n    case \"success\":\n      statusPill.style.borderColor = \"rgba(78,230,183,0.8)\";\n      setLightState(\"success\");\n      break;\n    case \"error\":\n      statusPill.style.borderColor = \"rgba(255,102,124,0.85)\";\n      setLightState(\"error\");\n      break;\n  }\n};\n\nif (form) {\n  form.addEventListener(\"submit\", event => {\n    event.preventDefault();\n    setState(\"sending\");\n    pushLog(\"Dispatching payload to /submit …\");\n\n    const shimmer = form.querySelector(\".submit-button\");\n    if (shimmer) {\n      shimmer.style.setProperty(\"--running\", \"true\");\n      shimmer.style.animation = \"none\";\n      // Trigger reflow\n      void shimmer.offsetWidth;\n      shimmer.style.animation = \"buttonSweep 900ms cubic-bezier(0.33, 1, 0.68, 1)\";\n    }\n\n    setTimeout(() => {\n      const succeed = Math.random() > 0.18;\n      if (succeed) {\n        setState(\"success\");\n        pushLog(\"Payload accepted (200 OK). Channel stable.\");\n      } else {\n        setState(\"error\");\n        pushLog(\"Transmission failed (503). Please retry.\");\n      }\n      setTimeout(() => {\n        setState(\"idle\");\n      }, 2000);\n    }, 900);\n  });\n}\n\n// Inject sweep animation if button exists\nconst style = document.createElement(\"style\");\nstyle.textContent = `\n@keyframes buttonSweep {\n  0% {\n    transform: translateY(-1px);\n    box-shadow:\n      0 26px 70px rgba(0, 0, 0, 0.95),\n      0 0 22px rgba(78, 230, 183, 0.65);\n  }\n  10% {\n    transform: translateY(-1px);\n  }\n  40% {\n    transform: translateY(-1px);\n  }\n  100% {\n    transform: translateY(-1px);\n  }\n}\n.submit-button::before {\n  animation: sweep 900ms cubic-bezier(0.33, 1, 0.68, 1);\n}\n@keyframes sweep {\n  0% {\n    transform: translateX(-120%);\n    opacity: 0.0;\n  }\n  10% {\n    opacity: 0.75;\n  }\n  80% {\n    transform: translateX(120%);\n    opacity: 0.0;\n  }\n  100% {\n    transform: translateX(120%);\n    opacity: 0.0;\n  }\n}\n`;\ndocument.head.appendChild(style);\n```In design page, a Question title is clicked to edit (contenteditable=true) in place. In preview page, title can not be edited. Append 'Question.root' with a config panel (class 'q-config') containing a button (class 'q-remove') clicked to remove the question from the form. Config panel should be hidden in preview page. \n Do not compress the original code in file and return full file.I only want the returned results to contain code, without any explanations."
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
    this.root = this.#createRoot();
  }

  #createRoot() {
    const fieldset = document.createElement("fieldset");
    fieldset.className = "q";
    fieldset.id = this.name;

    const legend = document.createElement("legend");
    legend.className = "q-title";
    legend.textContent = this.title;

    if (!this.preview) {
      legend.setAttribute("contenteditable", "true");
    }

    const body = document.createElement("div");
    body.className = "q-body";

    const config = document.createElement("div");
    config.className = "q-config";

    if (this.preview) {
      config.style.display = "none";
    } else {
      const removeBtn = document.createElement("button");
      removeBtn.type = "button";
      removeBtn.className = "q-remove";
      removeBtn.textContent = "Remove";
      removeBtn.addEventListener("click", () => {
        fieldset.remove();
      });
      config.appendChild(removeBtn);
    }

    fieldset.appendChild(legend);
    fieldset.appendChild(body);
    fieldset.appendChild(config);

    return fieldset;
  }
}
```
# task-2 1st Attempt
## Request
```json
{
  "messages": [
    {
      "role": "system",
      "content": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n\n# Skill Reference\nFollow these domain-specific guidelines when applicable:\n\n---\nname: frontend-design\ndescription: Create distinctive, production-grade frontend interfaces with high design quality. Use this skill when the user asks to build web components, pages, artifacts, posters, or applications (examples include websites, landing pages, dashboards, React components, HTML/CSS layouts, or when styling/beautifying any web UI). Generates creative, polished code and UI design that avoids generic AI aesthetics.\nlicense: Complete terms in LICENSE.txt\n---\n\nThis skill guides creation of distinctive, production-grade frontend interfaces that avoid generic \"AI slop\" aesthetics. Implement real working code with exceptional attention to aesthetic details and creative choices.\n\nThe user provides frontend requirements: a component, page, application, or interface to build. They may include context about the purpose, audience, or technical constraints.\n\n## Design Thinking\n\nBefore coding, understand the context and commit to a BOLD aesthetic direction:\n- **Purpose**: What problem does this interface solve? Who uses it?\n- **Tone**: Pick an extreme: brutally minimal, maximalist chaos, retro-futuristic, organic/natural, luxury/refined, playful/toy-like, editorial/magazine, brutalist/raw, art deco/geometric, soft/pastel, industrial/utilitarian, etc. There are so many flavors to choose from. Use these for inspiration but design one that is true to the aesthetic direction.\n- **Constraints**: Technical requirements (framework, performance, accessibility).\n- **Differentiation**: What makes this UNFORGETTABLE? What's the one thing someone will remember?\n\n**CRITICAL**: Choose a clear conceptual direction and execute it with precision. Bold maximalism and refined minimalism both work - the key is intentionality, not intensity.\n\nThen implement working code (HTML/CSS/JS, React, Vue, etc.) that is:\n- Production-grade and functional\n- Visually striking and memorable\n- Cohesive with a clear aesthetic point-of-view\n- Meticulously refined in every detail\n\n## Frontend Aesthetics Guidelines\n\nFocus on:\n- **Typography**: Choose fonts that are beautiful, unique, and interesting. Avoid generic fonts like Arial and Inter; opt instead for distinctive choices that elevate the frontend's aesthetics; unexpected, characterful font choices. Pair a distinctive display font with a refined body font.\n- **Color & Theme**: Commit to a cohesive aesthetic. Use CSS variables for consistency. Dominant colors with sharp accents outperform timid, evenly-distributed palettes.\n- **Motion**: Use animations for effects and micro-interactions. Prioritize CSS-only solutions for HTML. Use Motion library for React when available. Focus on high-impact moments: one well-orchestrated page load with staggered reveals (animation-delay) creates more delight than scattered micro-interactions. Use scroll-triggering and hover states that surprise.\n- **Spatial Composition**: Unexpected layouts. Asymmetry. Overlap. Diagonal flow. Grid-breaking elements. Generous negative space OR controlled density.\n- **Backgrounds & Visual Details**: Create atmosphere and depth rather than defaulting to solid colors. Add contextual effects and textures that match the overall aesthetic. Apply creative forms like gradient meshes, noise textures, geometric patterns, layered transparencies, dramatic shadows, decorative borders, custom cursors, and grain overlays.\n\nNEVER use generic AI-generated aesthetics like overused font families (Inter, Roboto, Arial, system fonts), cliched color schemes (particularly purple gradients on white backgrounds), predictable layouts and component patterns, and cookie-cutter design that lacks context-specific character.\n\nInterpret creatively and make unexpected choices that feel genuinely designed for the context. No design should be the same. Vary between light and dark themes, different fonts, different aesthetics. NEVER converge on common choices (Space Grotesk, for example) across generations.\n\n**IMPORTANT**: Match implementation complexity to the aesthetic vision. Maximalist designs need elaborate code with extensive animations and effects. Minimalist or refined designs need restraint, precision, and careful attention to spacing, typography, and subtle details. Elegance comes from executing the vision well.\n\nRemember: Claude is capable of extraordinary creative work. Don't hold back, show what can truly be created when thinking outside the box and committing fully to a distinctive vision.\n\n"
    },
    {
      "role": "user",
      "content": "```common/Question.js\nexport class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n    this.root = this.#createRoot();\n  }\n\n  #createRoot() {\n    const fieldset = document.createElement(\"fieldset\");\n    fieldset.className = \"q\";\n    fieldset.id = this.name;\n\n    const legend = document.createElement(\"legend\");\n    legend.className = \"q-title\";\n    legend.textContent = this.title;\n\n    if (!this.preview) {\n      legend.setAttribute(\"contenteditable\", \"true\");\n    }\n\n    const body = document.createElement(\"div\");\n    body.className = \"q-body\";\n\n    const config = document.createElement(\"div\");\n    config.className = \"q-config\";\n\n    if (this.preview) {\n      config.style.display = \"none\";\n    } else {\n      const removeBtn = document.createElement(\"button\");\n      removeBtn.type = \"button\";\n      removeBtn.className = \"q-remove\";\n      removeBtn.textContent = \"Remove\";\n      removeBtn.addEventListener(\"click\", () => {\n        fieldset.remove();\n      });\n      config.appendChild(removeBtn);\n    }\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n    fieldset.appendChild(config);\n\n    return fieldset;\n  }\n}\n``````design.css\n:root {\n  --bg: #050508;\n  --bg-elevated: #101018;\n  --bg-soft: #131320;\n  --fg: #f5f5fb;\n  --fg-muted: #9a9ab8;\n  --accent: #ffcc57;\n  --accent-soft: rgba(255, 204, 87, 0.14);\n  --accent-strong: #ffd978;\n  --border-subtle: rgba(255, 255, 255, 0.06);\n  --border-strong: rgba(255, 255, 255, 0.18);\n  --shadow-soft: 0 28px 80px rgba(0, 0, 0, 0.8);\n  --radius-lg: 22px;\n  --radius-md: 999px;\n  --grid-color: rgba(255, 255, 255, 0.03);\n  --noise-opacity: 0.12;\n  --transition-fast: 160ms cubic-bezier(0.33, 1, 0.68, 1);\n  --transition-med: 260ms cubic-bezier(0.22, 0.61, 0.36, 1);\n  --font-display: \"DM Serif Display\", \"Bodoni MT\", \"Times New Roman\", serif;\n  --font-sans: \"IBM Plex Sans\", system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n}\n\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  height: 100%;\n}\n\nbody {\n  font-family: var(--font-sans);\n  color: var(--fg);\n  background:\n    radial-gradient(circle at 0% 0%, #15152a 0, transparent 46%),\n    radial-gradient(circle at 100% 100%, #3b1e40 0, transparent 50%),\n    radial-gradient(circle at 50% 120%, #313154 0, transparent 60%),\n    #050508;\n  background-attachment: fixed;\n  -webkit-font-smoothing: antialiased;\n  display: flex;\n}\n\n/* Layout shell */\n\n.page-shell {\n  display: grid;\n  grid-template-columns: minmax(220px, 280px) minmax(0, 1fr);\n  width: 100%;\n  height: 100vh;\n  color: var(--fg);\n}\n\n/* Side rail */\n\n.side-rail {\n  border-right: 1px solid var(--border-subtle);\n  padding: 20px 18px 18px;\n  display: flex;\n  flex-direction: column;\n  gap: 28px;\n  position: relative;\n  backdrop-filter: blur(18px);\n  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.03), transparent 55%);\n}\n\n.side-rail::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background-image: linear-gradient(\n      135deg,\n      rgba(255, 255, 255, 0.08),\n      transparent 18%,\n      transparent 82%,\n      rgba(255, 255, 255, 0.14)\n    );\n  opacity: 0.09;\n  mix-blend-mode: screen;\n  pointer-events: none;\n}\n\n.brand-mark {\n  display: flex;\n  flex-direction: column;\n  gap: 8px;\n  margin-bottom: 8px;\n  position: relative;\n  z-index: 1;\n}\n\n.brand-badge {\n  display: inline-flex;\n  align-items: center;\n  justify-content: center;\n  font-size: 11px;\n  letter-spacing: 0.26em;\n  text-transform: uppercase;\n  border-radius: 999px;\n  padding: 5px 12px;\n  border: 1px solid rgba(255, 255, 255, 0.18);\n  background: radial-gradient(circle at 0 0, rgba(255, 231, 173, 0.32), transparent 60%);\n  box-shadow:\n    inset 0 0 0 1px rgba(5, 5, 8, 0.8),\n    0 8px 20px rgba(0, 0, 0, 0.8);\n}\n\n.brand-title {\n  font-family: var(--font-display);\n  font-size: 26px;\n  letter-spacing: 0.12em;\n  text-transform: uppercase;\n  color: var(--accent-strong);\n}\n\n.rail-section {\n  position: relative;\n  z-index: 1;\n  padding: 8px 0 6px;\n  border-top: 1px solid rgba(255, 255, 255, 0.04);\n}\n\n.rail-label {\n  font-size: 11px;\n  text-transform: uppercase;\n  letter-spacing: 0.22em;\n  color: var(--fg-muted);\n  margin: 0 0 10px;\n}\n\n.rail-chip {\n  display: inline-flex;\n  align-items: center;\n  gap: 8px;\n  border-radius: 999px;\n  border: 1px solid var(--border-subtle);\n  padding: 6px 12px;\n  font-size: 11px;\n  text-transform: uppercase;\n  letter-spacing: 0.16em;\n  color: var(--fg-muted);\n  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.04), transparent 60%);\n  cursor: pointer;\n  transition:\n    border-color var(--transition-fast),\n    color var(--transition-fast),\n    background var(--transition-fast),\n    transform var(--transition-fast);\n}\n\n.rail-chip:hover {\n  border-color: rgba(255, 255, 255, 0.22);\n  color: var(--fg);\n  transform: translateY(-1px);\n}\n\n.rail-chip--active {\n  border-color: rgba(255, 204, 87, 0.9);\n  background: linear-gradient(135deg, rgba(255, 204, 87, 0.2), rgba(108, 81, 23, 0.25));\n  color: var(--accent-strong);\n}\n\n.rail-toggle {\n  display: inline-flex;\n  align-items: center;\n  gap: 10px;\n  border-radius: 999px;\n  padding: 5px 10px;\n  border: 1px dashed rgba(255, 255, 255, 0.26);\n  background: rgba(5, 5, 8, 0.7);\n  color: var(--fg-muted);\n  font-size: 11px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  cursor: pointer;\n  transition:\n    border-color var(--transition-fast),\n    background var(--transition-fast),\n    color var(--transition-fast);\n}\n\n.rail-toggle__dot {\n  width: 13px;\n  height: 13px;\n  border-radius: 999px;\n  border: 1px solid rgba(255, 255, 255, 0.4);\n  box-shadow: 0 0 0 1px rgba(5, 5, 8, 0.8), 0 0 16px rgba(255, 255, 255, 0.2) inset;\n  background: radial-gradient(circle at 30% 30%, #fff7d5, #c6a33c);\n}\n\n.rail-toggle__label {\n  white-space: nowrap;\n}\n\n.rail-toggle[data-active=\"true\"] {\n  border-style: solid;\n  color: var(--accent-strong);\n  background: rgba(255, 204, 87, 0.06);\n}\n\n.rail-footer {\n  margin-top: auto;\n  padding-top: 18px;\n  border-top: 1px solid rgba(255, 255, 255, 0.05);\n  font-size: 11px;\n  color: var(--fg-muted);\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  gap: 8px;\n  position: relative;\n  z-index: 1;\n}\n\n.rail-hint kbd {\n  display: inline-flex;\n  border-radius: 4px;\n  padding: 2px 5px;\n  border: 1px solid rgba(255, 255, 255, 0.26);\n  font-size: 10px;\n  font-family: inherit;\n}\n\n/* Main canvas */\n\n.canvas-shell {\n  position: relative;\n  overflow: hidden;\n  padding: 18px 20px 20px;\n}\n\n.canvas-shell::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  opacity: var(--noise-opacity);\n  pointer-events: none;\n  background-image: url(\"data:image/svg+xml,%3Csvg viewBox='0 0 160 160' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.8' numOctaves='3' stitchTiles='noStitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)' opacity='0.45'/%3E%3C/svg%3E\");\n  mix-blend-mode: soft-light;\n}\n\n.canvas-header {\n  position: relative;\n  z-index: 1;\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  gap: 18px;\n  margin-bottom: 18px;\n}\n\n.header-meta {\n  display: flex;\n  flex-direction: column;\n  gap: 6px;\n}\n\n.meta-pill {\n  display: inline-flex;\n  align-items: center;\n  padding: 3px 10px;\n  border-radius: 999px;\n  border: 1px solid var(--border-subtle);\n  font-size: 11px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  color: var(--fg-muted);\n  background: rgba(5, 5, 8, 0.75);\n}\n\n.meta-coord {\n  font-size: 11px;\n  letter-spacing: 0.08em;\n  text-transform: uppercase;\n  color: rgba(154, 154, 184, 0.85);\n}\n\n.header-actions {\n  display: flex;\n  align-items: center;\n  gap: 10px;\n}\n\n.ghost-button,\n.primary-button {\n  border-radius: 999px;\n  border: 1px solid var(--border-subtle);\n  background: rgba(5, 5, 8, 0.82);\n  color: var(--fg);\n  padding: 8px 14px;\n  font-size: 12px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  display: inline-flex;\n  align-items: center;\n  gap: 8px;\n  cursor: pointer;\n  transition:\n    background var(--transition-fast),\n    border-color var(--transition-fast),\n    transform var(--transition-fast),\n    box-shadow var(--transition-fast);\n}\n\n.ghost-button:hover {\n  border-color: rgba(255, 255, 255, 0.28);\n  background: rgba(12, 12, 22, 0.96);\n  transform: translateY(-1px);\n  box-shadow: 0 12px 30px rgba(0, 0, 0, 0.65);\n}\n\n.primary-button {\n  border-color: rgba(255, 204, 87, 0.8);\n  background: radial-gradient(circle at 0 0, rgba(255, 204, 87, 0.4), rgba(110, 80, 9, 0.8));\n  box-shadow:\n    0 14px 40px rgba(0, 0, 0, 0.9),\n    0 0 0 1px rgba(5, 5, 8, 0.6) inset;\n}\n\n.primary-button:hover {\n  transform: translateY(-1px);\n  border-color: #ffe39d;\n  box-shadow:\n    0 20px 60px rgba(0, 0, 0, 0.95),\n    0 0 18px rgba(255, 213, 132, 0.5);\n}\n\n/* Stage */\n\n.canvas-stage {\n  position: relative;\n  height: calc(100% - 60px);\n  border-radius: 26px;\n  border: 1px solid rgba(255, 255, 255, 0.06);\n  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.03), transparent 60%),\n    radial-gradient(circle at 100% 100%, rgba(255, 204, 87, 0.06), transparent 60%),\n    rgba(5, 5, 8, 0.84);\n  box-shadow: var(--shadow-soft);\n  padding: 18px;\n  overflow: hidden;\n}\n\n.grid-overlay {\n  position: absolute;\n  inset: 0;\n  opacity: 0;\n  pointer-events: none;\n  transition: opacity var(--transition-med);\n  background-image:\n    linear-gradient(to right, var(--grid-color) 1px, transparent 1px),\n    linear-gradient(to bottom, var(--grid-color) 1px, transparent 1px);\n  background-size: 30px 30px;\n}\n\n.grid-overlay[data-visible=\"true\"] {\n  opacity: 1;\n}\n\n/* Card stack */\n\n.card-stack {\n  position: relative;\n  width: 100%;\n  height: 100%;\n}\n\n.canvas-card {\n  position: absolute;\n  inset: 24px;\n  border-radius: var(--radius-lg);\n  border: 1px solid var(--border-subtle);\n  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.05), transparent 65%),\n    rgba(9, 9, 17, 0.95);\n  box-shadow: 0 26px 70px rgba(0, 0, 0, 0.9);\n  display: flex;\n  flex-direction: column;\n  overflow: hidden;\n  cursor: grab;\n  transform-origin: 50% 50%;\n  transition:\n    transform var(--transition-med),\n    box-shadow var(--transition-med),\n    border-color var(--transition-med),\n    background var(--transition-med);\n}\n\n.canvas-card--primary {\n  transform: translate(-12px, 4px) rotate(-0.6deg);\n  z-index: 2;\n}\n\n.canvas-card--accent {\n  transform: translate(40%, -14px) rotate(4deg) scale(0.78);\n  max-width: 280px;\n  right: 32px;\n  inset-inline-start: auto;\n  border-style: dashed;\n  background: radial-gradient(circle at 110% 0, rgba(255, 204, 87, 0.18), transparent 60%),\n    rgba(20, 13, 9, 0.96);\n}\n\n.canvas-card:active {\n  cursor: grabbing;\n}\n\n.card-chrome {\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  padding: 9px 12px;\n  border-bottom: 1px solid rgba(255, 255, 255, 0.06);\n  background: linear-gradient(to bottom, rgba(255, 255, 255, 0.08), transparent);\n}\n\n.card-chrome--soft {\n  background: linear-gradient(to bottom, rgba(255, 215, 140, 0.22), transparent);\n}\n\n.chrome-dots {\n  display: inline-flex;\n  gap: 6px;\n}\n\n.chrome-dots span {\n  width: 8px;\n  height: 8px;\n  border-radius: 999px;\n  background: radial-gradient(circle at 30% 30%, #fff7d0, #e29a5a);\n  box-shadow: 0 0 0 1px rgba(5, 5, 8, 0.9);\n}\n\n.chrome-label {\n  font-size: 11px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  color: rgba(204, 200, 184, 0.9);\n}\n\n.card-body {\n  padding: 18px 20px 20px;\n  display: flex;\n  flex-direction: column;\n  gap: 14px;\n}\n\n.card-body--compact {\n  gap: 8px;\n}\n\n.page-title {\n  font-family: var(--font-display);\n  font-size: 30px;\n  letter-spacing: 0.19em;\n  text-transform: uppercase;\n  margin: 0;\n}\n\n.page-subtitle {\n  margin: 0;\n  max-width: 420px;\n  font-size: 13px;\n  line-height: 1.6;\n  color: var(--fg-muted);\n}\n\n/* Form shell */\n\n.form-shell {\n  position: relative;\n  margin-top: 2px;\n  border-radius: 18px;\n  border: 1px dashed rgba(255, 255, 255, 0.18);\n  padding: 14px 14px 18px;\n  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.06), transparent 65%),\n    rgba(9, 9, 17, 0.9);\n  box-shadow: inset 0 0 0 1px rgba(5, 5, 8, 0.9);\n}\n\n.shell-caption {\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  gap: 10px;\n  margin-bottom: 8px;\n}\n\n.caption-label {\n  font-size: 10px;\n  letter-spacing: 0.22em;\n  text-transform: uppercase;\n  color: rgba(213, 210, 196, 0.9);\n}\n\n.caption-meta {\n  font-size: 10px;\n  letter-spacing: 0.16em;\n  text-transform: uppercase;\n  color: rgba(154, 154, 184, 0.8);\n}\n\n.design-form {\n  min-height: 110px;\n  border-radius: 14px;\n  border: 1px dashed rgba(255, 255, 255, 0.2);\n  background-image: repeating-linear-gradient(\n      135deg,\n      rgba(255, 255, 255, 0.04),\n      rgba(255, 255, 255, 0.04) 1px,\n      transparent 1px,\n      transparent 6px\n    );\n  background-color: rgba(5, 5, 8, 0.85);\n}\n\n/* Microcopy */\n\n.microcopy {\n  margin-top: 2px;\n  font-size: 11px;\n  letter-spacing: 0.08em;\n  text-transform: uppercase;\n  color: rgba(154, 154, 184, 0.85);\n}\n\n/* Theme reference */\n\n.theme-list {\n  list-style: none;\n  padding: 0;\n  margin: 0;\n  display: grid;\n  gap: 10px;\n}\n\n.theme-list li {\n  display: grid;\n  grid-template-columns: auto 1fr;\n  grid-template-rows: auto auto;\n  column-gap: 8px;\n  row-gap: 0;\n  align-items: center;\n  padding: 6px 8px;\n  border-radius: 12px;\n  border: 1px solid rgba(255, 255, 255, 0.08);\n  background: rgba(12, 10, 6, 0.9);\n}\n\n.theme-dot {\n  grid-row: span 2;\n  width: 16px;\n  height: 16px;\n  border-radius: 999px;\n  box-shadow:\n    0 0 0 1px rgba(5, 5, 8, 0.9),\n    0 0 12px rgba(0, 0, 0, 0.7);\n}\n\n.theme-dot--noir {\n  background: conic-gradient(from 210deg, #ffffff, #9fa3d9, #454567, #010108, #ffffff);\n}\n\n.theme-dot--sand {\n  background: conic-gradient(from 90deg, #f5e2c0, #c69b63, #8b5a2b, #f5e2c0);\n}\n\n.theme-dot--neon {\n  background: conic-gradient(from 180deg, #ffed75, #ff7fd1, #58f0ff, #ffed75);\n}\n\n.theme-name {\n  font-size: 12px;\n  letter-spacing: 0.14em;\n  text-transform: uppercase;\n}\n\n.theme-meta {\n  font-size: 10px;\n  color: rgba(206, 198, 182, 0.85);\n  letter-spacing: 0.08em;\n  text-transform: uppercase;\n}\n\n/* Theme variants */\n\n[data-theme=\"sand\"] body {\n  --bg: #14100c;\n  --bg-elevated: #211910;\n  --bg-soft: #231b12;\n  --fg: #f8f0e6;\n  --fg-muted: #9e8870;\n  --accent: #e9b86d;\n  --accent-soft: rgba(233, 184, 109, 0.2);\n  --accent-strong: #ffd38b;\n  --border-subtle: rgba(248, 240, 230, 0.12);\n  --border-strong: rgba(248, 240, 230, 0.28);\n  --grid-color: rgba(233, 184, 109, 0.12);\n}\n\n[data-theme=\"neon\"] body {\n  --bg: #020010;\n  --bg-elevated: #05001c;\n  --bg-soft: #050024;\n  --fg: #f6f9ff;\n  --fg-muted: #8790c0;\n  --accent: #60f6ff;\n  --accent-soft: rgba(96, 246, 255, 0.18);\n  --accent-strong: #b9f9ff;\n  --border-subtle: rgba(152, 208, 255, 0.22);\n  --border-strong: rgba(188, 239, 255, 0.6);\n  --grid-color: rgba(96, 246, 255, 0.2);\n}\n\n/* Drag interaction elevation */\n\n.canvas-card[data-elevated=\"true\"] {\n  transform: translate(-16px, 0) rotate(-1.2deg) scale(1.01);\n  border-color: rgba(255, 255, 255, 0.2);\n  box-shadow: 0 32px 90px rgba(0, 0, 0, 0.95);\n}\n\n/* Add Question button */\n\n.add-question {\n  border-radius: 999px;\n  border: 1px solid var(--border-subtle);\n  background: rgba(5, 5, 8, 0.82);\n  color: var(--fg);\n  padding: 8px 14px;\n  font-size: 12px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  display: inline-flex;\n  align-items: center;\n  gap: 8px;\n  cursor: pointer;\n  transition:\n    background var(--transition-fast),\n    border-color var(--transition-fast),\n    transform var(--transition-fast),\n    box-shadow var(--transition-fast);\n}\n\n.add-question:hover {\n  border-color: rgba(255, 255, 255, 0.28);\n  background: rgba(12, 12, 22, 0.96);\n  transform: translateY(-1px);\n  box-shadow: 0 12px 30px rgba(0, 0, 0, 0.65);\n}\n\n/* Question styling */\n\n.q {\n  border-radius: 10px;\n  border: 1px solid var(--border-subtle);\n  padding: 10px 12px;\n  margin: 6px;\n  color: var(--fg);\n}\n\n.q-title {\n  font-size: 13px;\n  letter-spacing: 0.12em;\n  text-transform: uppercase;\n  padding: 0 4px;\n}\n\n.q-body {\n  margin-top: 6px;\n}\n\n/* Responsive */\n\n@media (max-width: 960px) {\n  .page-shell {\n    grid-template-columns: minmax(0, 1fr);\n  }\n\n  .side-rail {\n    display: none;\n  }\n\n  .canvas-shell {\n    padding: 14px;\n  }\n\n  .canvas-stage {\n    padding: 12px;\n  }\n\n  .canvas-card--accent {\n    display: none;\n  }\n\n  .canvas-card--primary {\n    inset: 16px;\n    transform: none;\n  }\n}\n\n@media (max-width: 640px) {\n  .canvas-card {\n    border-radius: 20px;\n  }\n\n  .page-title {\n    font-size: 22px;\n  }\n\n  .page-subtitle {\n    font-size: 12px;\n  }\n\n  .canvas-header {\n    flex-direction: column-reverse;\n    align-items: flex-start;\n  }\n\n  .header-actions {\n    width: 100%;\n  }\n\n  .header-actions button {\n    flex: 1;\n    justify-content: center;\n  }\n}\n``````design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Design Lab</title>\n  <link rel=\"stylesheet\" href=\"design.css\">\n  <script type=\"module\" src=\"design.js\"></script>\n</head>\n<body>\n  <div class=\"page-shell\">\n    <aside class=\"side-rail\">\n      <div class=\"brand-mark\">\n        <span class=\"brand-badge\">DL-07</span>\n        <span class=\"brand-title\">Design Lab</span>\n      </div>\n      <div class=\"rail-section\">\n        <h2 class=\"rail-label\">Mode</h2>\n        <button class=\"rail-chip rail-chip--active\" data-theme=\"noir\">Noir</button>\n        <button class=\"rail-chip\" data-theme=\"sand\">Sand</button>\n        <button class=\"rail-chip\" data-theme=\"neon\">Neon</button>\n      </div>\n      <div class=\"rail-section\">\n        <h2 class=\"rail-label\">Grid</h2>\n        <button class=\"rail-toggle\" data-grid-toggle>\n          <span class=\"rail-toggle__dot\"></span>\n          <span class=\"rail-toggle__label\">Show layout grid</span>\n        </button>\n      </div>\n      <div class=\"rail-footer\">\n        <span class=\"rail-hint\">Press <kbd>G</kbd> to toggle grid</span>\n      </div>\n    </aside>\n\n    <main class=\"canvas-shell\">\n      <header class=\"canvas-header\">\n        <div class=\"header-meta\">\n          <span class=\"meta-pill\">Form blueprint</span>\n          <span class=\"meta-coord\" data-cursor-readout>–, –</span>\n        </div>\n        <div class=\"header-actions\">\n          <button class=\"ghost-button add-question\" type=\"button\">\n            Add Question\n          </button>\n          <button class=\"ghost-button\" data-randomize>\n            Shuffle layout\n          </button>\n          <button class=\"primary-button\" data-open-preview>\n            Open Preview →\n          </button>\n        </div>\n      </header>\n\n      <section class=\"canvas-stage\">\n        <div class=\"grid-overlay\" data-grid></div>\n\n        <div class=\"card-stack\">\n          <article class=\"canvas-card canvas-card--primary\" data-draggable>\n            <div class=\"card-chrome\">\n              <div class=\"chrome-dots\">\n                <span></span><span></span><span></span>\n              </div>\n              <span class=\"chrome-label\">/design.html</span>\n            </div>\n            <div class=\"card-body\">\n              <h1 class=\"page-title\">Form shell</h1>\n              <p class=\"page-subtitle\">\n                This is the structural sandbox. The form below is intentionally empty;\n                your fields live in another universe.\n              </p>\n\n              <div class=\"form-shell\" data-shell>\n                <div class=\"shell-caption\">\n                  <span class=\"caption-label\">FORM</span>\n                  <span class=\"caption-meta\">static | accepts styling only</span>\n                </div>\n                <form class=\"design-form\">\n                </form>\n              </div>\n\n              <p class=\"microcopy\">\n                Configure visuals, rhythm, and atmosphere here. Content will be injected\n                when you switch to preview mode.\n              </p>\n            </div>\n          </article>\n\n          <article class=\"canvas-card canvas-card--accent\" data-draggable>\n            <div class=\"card-chrome card-chrome--soft\">\n              <span class=\"chrome-label\">Live theming</span>\n            </div>\n            <div class=\"card-body card-body--compact\">\n              <ul class=\"theme-list\">\n                <li>\n                  <span class=\"theme-dot theme-dot--noir\"></span>\n                  <span class=\"theme-name\">Noir blueprint</span>\n                  <span class=\"theme-meta\">High contrast · Grid lines</span>\n                </li>\n                <li>\n                  <span class=\"theme-dot theme-dot--sand\"></span>\n                  <span class=\"theme-name\">Desert proof</span>\n                  <span class=\"theme-meta\">Soft ink · Paper grain</span>\n                </li>\n                <li>\n                  <span class=\"theme-dot theme-dot--neon\"></span>\n                  <span class=\"theme-name\">Signal noise</span>\n                  <span class=\"theme-meta\">Glare · Chromatic edges</span>\n                </li>\n              </ul>\n            </div>\n          </article>\n        </div>\n      </section>\n    </main>\n  </div>\n</body>\n</html>\n``````design.js\nimport { Question } from \"./common/Question.js\";\n\nconst root = document.documentElement;\nconst body = document.body;\nconst grid = document.querySelector(\"[data-grid]\");\nconst gridToggle = document.querySelector(\"[data-grid-toggle]\");\nconst themeButtons = document.querySelectorAll(\".rail-chip\");\nconst cursorReadout = document.querySelector(\"[data-cursor-readout]\");\nconst openPreviewBtn = document.querySelector(\"[data-open-preview]\");\nconst randomizeBtn = document.querySelector(\"[data-randomize]\");\nconst draggableCards = document.querySelectorAll(\"[data-draggable]\");\nconst addQuestionBtn = document.querySelector(\".add-question\");\nconst designForm = document.querySelector(\".design-form\");\n\n// Theme switching using data-theme on html element\nconst applyTheme = themeName => {\n  document.documentElement.setAttribute(\"data-theme\", themeName);\n};\n\nthemeButtons.forEach(button => {\n  button.addEventListener(\"click\", () => {\n    const themeName = button.getAttribute(\"data-theme\") || \"noir\";\n\n    themeButtons.forEach(b => b.classList.remove(\"rail-chip--active\"));\n    button.classList.add(\"rail-chip--active\");\n\n    applyTheme(themeName);\n  });\n});\n\n// Grid toggle via button + keyboard\nconst setGridVisible = visible => {\n  if (!grid) return;\n  if (visible) {\n    grid.setAttribute(\"data-visible\", \"true\");\n    gridToggle?.setAttribute(\"data-active\", \"true\");\n  } else {\n    grid.removeAttribute(\"data-visible\");\n    gridToggle?.setAttribute(\"data-active\", \"false\");\n  }\n};\n\ngridToggle?.addEventListener(\"click\", () => {\n  const isActive = gridToggle.getAttribute(\"data-active\") === \"true\";\n  setGridVisible(!isActive);\n});\n\nwindow.addEventListener(\"keydown\", event => {\n  if (event.key.toLowerCase() === \"g\") {\n    const isVisible = grid?.getAttribute(\"data-visible\") === \"true\";\n    setGridVisible(!isVisible);\n  }\n});\n\n// Cursor readout inside canvas\nconst canvasStage = document.querySelector(\".canvas-stage\");\nif (canvasStage && cursorReadout) {\n  const rectCache = { left: 0, top: 0 };\n\n  const updateRect = () => {\n    const r = canvasStage.getBoundingClientRect();\n    rectCache.left = r.left;\n    rectCache.top = r.top;\n  };\n\n  updateRect();\n  window.addEventListener(\"resize\", updateRect);\n\n  canvasStage.addEventListener(\"mousemove\", event => {\n    const x = Math.max(0, event.clientX - rectCache.left);\n    const y = Math.max(0, event.clientY - rectCache.top);\n    const snap = value => Math.round(value / 10) * 10;\n    cursorReadout.textContent = `${snap(x)}px, ${snap(y)}px`;\n  });\n\n  canvasStage.addEventListener(\"mouseleave\", () => {\n    cursorReadout.textContent = \"–, –\";\n  });\n}\n\n// Open preview in new tab\nopenPreviewBtn?.addEventListener(\"click\", () => {\n  window.open(\"preview.html\", \"_blank\", \"noopener,noreferrer\");\n});\n\n// Simple pseudo-random layout jitter for cards\nconst jitters = [\n  { x: -14, y: 4, r: -0.6 },\n  { x: -8, y: 10, r: 0.3 },\n  { x: -20, y: -4, r: -1.3 },\n  { x: -4, y: 2, r: 0.9 }\n];\n\nrandomizeBtn?.addEventListener(\"click\", () => {\n  const primaryCard = document.querySelector(\".canvas-card--primary\");\n  const accentCard = document.querySelector(\".canvas-card--accent\");\n  if (!primaryCard) return;\n\n  const pick = jitters[Math.floor(Math.random() * jitters.length)];\n  primaryCard.style.transform = `translate(${pick.x}px, ${pick.y}px) rotate(${pick.r}deg)`;\n\n  if (accentCard) {\n    const sign = Math.random() > 0.5 ? 1 : -1;\n    const scale = 0.72 + Math.random() * 0.12;\n    accentCard.style.transform = `translate(${40 * sign}%, -14px) rotate(${4 * sign}deg) scale(${scale})`;\n  }\n});\n\n// Draggable cards within stage\ndraggableCards.forEach(card => {\n  let startX = 0;\n  let startY = 0;\n  let offsetX = 0;\n  let offsetY = 0;\n  let isDragging = false;\n\n  const onPointerDown = event => {\n    isDragging = true;\n    card.setPointerCapture(event.pointerId);\n    const rect = card.getBoundingClientRect();\n    startX = event.clientX - rect.left;\n    startY = event.clientY - rect.top;\n    const current = new DOMMatrixReadOnly(getComputedStyle(card).transform);\n    offsetX = current.m41;\n    offsetY = current.m42;\n    card.setAttribute(\"data-elevated\", \"true\");\n  };\n\n  const onPointerMove = event => {\n    if (!isDragging) return;\n    const parentRect = canvasStage?.getBoundingClientRect();\n    if (!parentRect) return;\n\n    const nextX = event.clientX - parentRect.left - startX;\n    const nextY = event.clientY - parentRect.top - startY;\n\n    card.style.transform = `translate(${offsetX + nextX}px, ${offsetY + nextY}px)`;\n  };\n\n  const onPointerUp = event => {\n    if (!isDragging) return;\n    isDragging = false;\n    card.releasePointerCapture(event.pointerId);\n    card.removeAttribute(\"data-elevated\");\n  };\n\n  card.addEventListener(\"pointerdown\", onPointerDown);\n  card.addEventListener(\"pointermove\", onPointerMove);\n  card.addEventListener(\"pointerup\", onPointerUp);\n  card.addEventListener(\"pointercancel\", onPointerUp);\n});\n\n// Add Question handling\nlet questionCount = 0;\nconst sampleTitles = [\n  \"Untitled Question\",\n  \"Signal Check\",\n  \"Field Probe\",\n  \"Latency Pulse\",\n  \"Channel Query\"\n];\n\nconst getRandomTitle = () => {\n  const idx = Math.floor(Math.random() * sampleTitles.length);\n  return sampleTitles[idx];\n};\n\naddQuestionBtn?.addEventListener(\"click\", () => {\n  if (!designForm) return;\n  questionCount += 1;\n  const title = getRandomTitle();\n  const name = `q-${questionCount}`;\n  const question = new Question(title, name, false);\n  if (designForm.firstChild) {\n    designForm.insertBefore(question.root, designForm.firstChild);\n  } else {\n    designForm.appendChild(question.root);\n  }\n});\n``````preview.css\n:root {\n  --bg: #04070c;\n  --bg-panel: #050c15;\n  --bg-panel-soft: #07121f;\n  --fg: #f9fcff;\n  --fg-muted: #9aafc9;\n  --accent: #4ee6b7;\n  --accent-soft: rgba(78, 230, 183, 0.14);\n  --accent-strong: #9effd7;\n  --danger: #ff667c;\n  --danger-soft: rgba(255, 102, 124, 0.15);\n  --border-subtle: rgba(255, 255, 255, 0.08);\n  --border-strong: rgba(158, 214, 255, 0.6);\n  --shadow-soft: 0 30px 90px rgba(0, 0, 0, 0.9);\n  --font-display: \"Fraunces\", \"Times New Roman\", serif;\n  --font-sans: \"Suisse Intl\", system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n  --radius-lg: 26px;\n  --radius-md: 999px;\n  --transition-fast: 140ms cubic-bezier(0.33, 1, 0.68, 1);\n  --transition-med: 260ms cubic-bezier(0.22, 0.61, 0.36, 1);\n}\n\n*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nhtml,\nbody {\n  margin: 0;\n  padding: 0;\n  height: 100%;\n}\n\nbody {\n  font-family: var(--font-sans);\n  color: var(--fg);\n  background:\n    radial-gradient(circle at 0 0, #1c234b 0, transparent 55%),\n    radial-gradient(circle at 100% 120%, #11413a 0, transparent 55%),\n    #020309;\n  background-attachment: fixed;\n  -webkit-font-smoothing: antialiased;\n}\n\n.viewport {\n  height: 100vh;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  padding: 20px;\n}\n\n.preview-frame {\n  width: 100%;\n  max-width: 920px;\n  border-radius: var(--radius-lg);\n  border: 1px solid var(--border-subtle);\n  background:\n    radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.14), transparent 60%),\n    radial-gradient(circle at 100% 100%, rgba(78, 230, 183, 0.16), transparent 50%),\n    rgba(5, 10, 18, 0.98);\n  box-shadow: var(--shadow-soft);\n  padding: 22px 24px 24px;\n  position: relative;\n  overflow: hidden;\n}\n\n.preview-frame::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  pointer-events: none;\n  opacity: 0.18;\n  mix-blend-mode: soft-light;\n  background-image: url(\"data:image/svg+xml,%3Csvg viewBox='0 0 160 160' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.9' numOctaves='2' stitchTiles='noStitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)' opacity='0.6'/%3E%3C/svg%3E\");\n}\n\n.preview-header {\n  position: relative;\n  z-index: 1;\n  margin-bottom: 18px;\n}\n\n.preview-badge {\n  display: inline-flex;\n  align-items: center;\n  padding: 4px 12px;\n  border-radius: 999px;\n  border: 1px solid rgba(158, 214, 255, 0.6);\n  background: radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.28), transparent 60%);\n  font-size: 10px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  color: #cfe8ff;\n}\n\n.preview-title {\n  margin: 10px 0 4px;\n  font-family: var(--font-display);\n  font-size: 32px;\n  letter-spacing: 0.19em;\n  text-transform: uppercase;\n}\n\n.preview-subtitle {\n  margin: 0;\n  max-width: 520px;\n  font-size: 13px;\n  line-height: 1.6;\n  color: var(--fg-muted);\n}\n\n.preview-subtitle code {\n  font-family: \"JetBrains Mono\", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, \"Liberation Mono\",\n    \"Courier New\", monospace;\n  font-size: 11px;\n  padding: 2px 4px;\n  border-radius: 4px;\n  background: rgba(5, 10, 18, 0.9);\n  border: 1px solid rgba(158, 214, 255, 0.4);\n}\n\n/* Body layout */\n\n.preview-body {\n  position: relative;\n  z-index: 1;\n  display: grid;\n  grid-template-columns: 1.1fr minmax(280px, 1.1fr);\n  gap: 18px;\n  margin-top: 8px;\n}\n\n/* Log */\n\n.aside-copy {\n  border-radius: 20px;\n  padding: 12px 14px 12px;\n  background: linear-gradient(135deg, rgba(7, 19, 32, 0.9), rgba(6, 13, 24, 0.96));\n  border: 1px solid rgba(158, 214, 255, 0.16);\n  box-shadow: inset 0 0 0 1px rgba(1, 3, 8, 0.8);\n}\n\n.aside-label {\n  margin: 0 0 6px;\n  font-size: 11px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  color: rgba(158, 214, 255, 0.9);\n}\n\n.log-window {\n  border-radius: 14px;\n  border: 1px solid rgba(33, 65, 106, 0.9);\n  background: radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.15), transparent 60%),\n    rgba(1, 7, 18, 0.96);\n  padding: 8px 10px;\n  font-family: \"JetBrains Mono\", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, \"Liberation Mono\",\n    \"Courier New\", monospace;\n  font-size: 11px;\n  height: 150px;\n  overflow: hidden;\n  position: relative;\n}\n\n.log-window::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background-image: linear-gradient(\n      to bottom,\n      rgba(5, 10, 18, 0.7),\n      transparent 24%,\n      transparent 76%,\n      rgba(5, 10, 18, 0.9)\n    );\n  pointer-events: none;\n}\n\n.log-line {\n  white-space: nowrap;\n  overflow: hidden;\n  text-overflow: ellipsis;\n  padding: 1px 0;\n}\n\n.log-line--muted {\n  color: rgba(154, 175, 201, 0.85);\n}\n\n/* Form viewport */\n\n.form-viewport {\n  border-radius: 22px;\n  border: 1px solid rgba(158, 214, 255, 0.22);\n  background:\n    radial-gradient(circle at 110% 0, rgba(78, 230, 183, 0.2), transparent 50%),\n    radial-gradient(circle at 0 100%, rgba(158, 214, 255, 0.15), transparent 50%),\n    rgba(5, 8, 18, 0.96);\n  box-shadow: 0 20px 60px rgba(0, 0, 0, 0.85);\n  padding: 14px 14px 12px;\n  display: flex;\n  flex-direction: column;\n  gap: 10px;\n  position: relative;\n  overflow: hidden;\n  transition:\n    border-color var(--transition-med),\n    box-shadow var(--transition-med),\n    transform var(--transition-med),\n    background var(--transition-med);\n}\n\n.form-shell {\n  border-radius: 18px;\n  padding: 10px 10px 12px;\n  border: 1px solid rgba(158, 214, 255, 0.3);\n  background: linear-gradient(135deg, rgba(5, 10, 18, 0.9), rgba(5, 16, 27, 0.96));\n  box-shadow: inset 0 0 0 1px rgba(1, 3, 8, 0.8);\n  position: relative;\n}\n\n.shell-header {\n  display: flex;\n  align-items: center;\n  justify-content: space-between;\n  gap: 12px;\n  margin-bottom: 8px;\n}\n\n.shell-label {\n  font-family: \"JetBrains Mono\", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, \"Liberation Mono\",\n    \"Courier New\", monospace;\n  font-size: 11px;\n  color: rgba(158, 214, 255, 0.95);\n}\n\n.shell-meta {\n  font-size: 10px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  border-radius: 999px;\n  padding: 3px 10px;\n  border: 1px solid rgba(158, 214, 255, 0.5);\n  background: radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.18), transparent 60%);\n  color: rgba(191, 237, 255, 0.9);\n}\n\n/* Preview form */\n\n.preview-form {\n  margin: 0;\n  border-radius: 14px;\n  border: 1px dashed rgba(158, 214, 255, 0.55);\n  padding: 18px;\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  min-height: 88px;\n  background-image: linear-gradient(\n      120deg,\n      rgba(158, 214, 255, 0.08),\n      transparent 36%,\n      transparent 64%,\n      rgba(78, 230, 183, 0.08)\n    ),\n    repeating-linear-gradient(135deg, rgba(12, 24, 40, 0.9), rgba(12, 24, 40, 0.9) 1px, transparent 1px, transparent 6px);\n  background-color: rgba(1, 7, 18, 0.96);\n}\n\n/* Submit button */\n\n.submit-button {\n  border-radius: 999px;\n  border: 1px solid rgba(78, 230, 183, 0.9);\n  padding: 10px 28px;\n  font-size: 13px;\n  letter-spacing: 0.18em;\n  text-transform: uppercase;\n  font-weight: 500;\n  background: radial-gradient(circle at 0 0, rgba(78, 230, 183, 0.5), rgba(5, 10, 18, 0.9));\n  color: #051510;\n  box-shadow:\n    0 18px 40px rgba(0, 0, 0, 0.95),\n    0 0 0 1px rgba(1, 3, 8, 0.8) inset;\n  cursor: pointer;\n  display: inline-flex;\n  align-items: center;\n  gap: 10px;\n  position: relative;\n  overflow: hidden;\n  transition:\n    transform var(--transition-fast),\n    box-shadow var(--transition-fast),\n    background var(--transition-fast),\n    border-color var(--transition-fast),\n    color var(--transition-fast);\n}\n\n.submit-button::before {\n  content: \"\";\n  position: absolute;\n  inset: 0;\n  background: linear-gradient(120deg, rgba(255, 255, 255, 0), rgba(255, 255, 255, 0.5), rgba(255, 255, 255, 0));\n  transform: translateX(-120%);\n  opacity: 0.0;\n  pointer-events: none;\n}\n\n.submit-button:hover {\n  transform: translateY(-1px) translateZ(0);\n  box-shadow:\n    0 26px 70px rgba(0, 0, 0, 0.95),\n    0 0 22px rgba(78, 230, 183, 0.65);\n  border-color: var(--accent-strong);\n  color: #020a05;\n}\n\n.submit-button:active {\n  transform: translateY(0) scale(0.99);\n  box-shadow: 0 18px 40px rgba(0, 0, 0, 0.95);\n}\n\n/* Status lights */\n\n.status-lights {\n  display: flex;\n  align-items: center;\n  justify-content: flex-end;\n  gap: 6px;\n}\n\n.light {\n  width: 14px;\n  height: 14px;\n  border-radius: 999px;\n  border: 1px solid rgba(255, 255, 255, 0.2);\n  background: radial-gradient(circle at 30% 30%, #1b2438, #050a15);\n  box-shadow: 0 0 0 1px rgba(1, 3, 8, 0.8);\n  opacity: 0.35;\n  transform: scale(0.95);\n  transition:\n    opacity var(--transition-fast),\n    transform var(--transition-fast),\n    box-shadow var(--transition-fast),\n    border-color var(--transition-fast),\n    background var(--transition-fast);\n}\n\n.light--idle[data-active=\"true\"] {\n  opacity: 0.85;\n  border-color: rgba(158, 214, 255, 0.9);\n  background: radial-gradient(circle at 30% 30%, #aed8ff, #1b3558);\n  box-shadow: 0 0 18px rgba(158, 214, 255, 0.9);\n  transform: scale(1);\n}\n\n.light--sending[data-active=\"true\"] {\n  opacity: 1;\n  border-color: rgba(255, 217, 111, 0.9);\n  background: radial-gradient(circle at 30% 30%, #ffeaa0, #9a6c1a);\n  box-shadow: 0 0 18px rgba(255, 217, 111, 0.9);\n  transform: scale(1.05);\n}\n\n.light--success[data-active=\"true\"] {\n  opacity: 1;\n  border-color: rgba(78, 230, 183, 0.9);\n  background: radial-gradient(circle at 30% 30%, #b0ffe0, #14724b);\n  box-shadow: 0 0 18px rgba(78, 230, 183, 0.9);\n  transform: scale(1.05);\n}\n\n.light--error[data-active=\"true\"] {\n  opacity: 1;\n  border-color: rgba(255, 102, 124, 0.9);\n  background: radial-gradient(circle at 30% 30%, #ffc0cc, #872334);\n  box-shadow: 0 0 18px rgba(255, 102, 124, 0.9);\n  transform: scale(1.05);\n}\n\n/* Form viewport state visuals */\n\n.form-viewport[data-state=\"sending\"] {\n  border-color: rgba(255, 217, 111, 0.8);\n  box-shadow:\n    0 26px 80px rgba(0, 0, 0, 0.9),\n    0 0 32px rgba(255, 217, 111, 0.4);\n}\n\n.form-viewport[data-state=\"success\"] {\n  border-color: rgba(78, 230, 183, 0.8);\n  box-shadow:\n    0 26px 80px rgba(0, 0, 0, 0.9),\n    0 0 32px rgba(78, 230, 183, 0.4);\n}\n\n.form-viewport[data-state=\"error\"] {\n  border-color: rgba(255, 102, 124, 0.7);\n  box-shadow:\n    0 26px 80px rgba(0, 0, 0, 0.9),\n    0 0 32px rgba(255, 102, 124, 0.35);\n}\n\n/* Responsive */\n\n@media (max-width: 840px) {\n  .preview-frame {\n    padding: 18px 16px 18px;\n  }\n\n  .preview-title {\n    font-size: 26px;\n  }\n\n  .preview-body {\n    grid-template-columns: minmax(0, 1fr);\n  }\n}\n\n@media (max-width: 640px) {\n  .viewport {\n    padding: 10px;\n  }\n\n  .preview-frame {\n    border-radius: 20px;\n  }\n\n  .preview-body {\n    margin-top: 6px;\n  }\n\n  .preview-form {\n    padding: 14px;\n  }\n\n  .submit-button {\n    width: 100%;\n    justify-content: center;\n  }\n}\n``````preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Form Preview</title>\n  <link rel=\"stylesheet\" href=\"preview.css\">\n  <script type=\"module\" src=\"preview.js\"></script>\n</head>\n<body>\n  <main class=\"viewport\">\n    <section class=\"preview-frame\">\n      <header class=\"preview-header\">\n        <div class=\"preview-badge\">Preview channel</div>\n        <h1 class=\"preview-title\">Submit capsule</h1>\n        <p class=\"preview-subtitle\">\n          The form below is wired to a mock <code>/submit</code> endpoint.\n          Hit “Submit” to watch the transport animation.\n        </p>\n      </header>\n\n      <div class=\"preview-body\">\n        <div class=\"aside-copy\">\n          <p class=\"aside-label\">Transmission log</p>\n          <div class=\"log-window\" data-log>\n            <div class=\"log-line log-line--muted\">Awaiting payload…</div>\n          </div>\n        </div>\n\n        <div class=\"form-viewport\" data-state=\"idle\">\n          <div class=\"form-shell\">\n            <div class=\"shell-header\">\n              <span class=\"shell-label\">/submit</span>\n              <span class=\"shell-meta\" data-status-pill>idle</span>\n            </div>\n            <form class=\"preview-form\" action=\"submit\" method=\"post\">\n              <button class=\"submit-button\" type=\"submit\">Submit</button>\n            </form>\n          </div>\n\n          <div class=\"status-lights\">\n            <span class=\"light light--idle\"></span>\n            <span class=\"light light--sending\"></span>\n            <span class=\"light light--success\"></span>\n            <span class=\"light light--error\"></span>\n          </div>\n        </div>\n      </div>\n    </section>\n  </main>\n</body>\n</html>\n``````preview.js\nconst form = document.querySelector(\".preview-form\");\nconst viewport = document.querySelector(\".form-viewport\");\nconst statusPill = document.querySelector(\"[data-status-pill]\");\nconst logWindow = document.querySelector(\"[data-log]\");\nconst lights = {\n  idle: document.querySelector(\".light--idle\"),\n  sending: document.querySelector(\".light--sending\"),\n  success: document.querySelector(\".light--success\"),\n  error: document.querySelector(\".light--error\")\n};\n\nconst setLightState = state => {\n  Object.entries(lights).forEach(([key, el]) => {\n    if (!el) return;\n    if (key === state) {\n      el.setAttribute(\"data-active\", \"true\");\n    } else {\n      el.removeAttribute(\"data-active\");\n    }\n  });\n};\n\nconst pushLog = message => {\n  if (!logWindow) return;\n  const line = document.createElement(\"div\");\n  line.className = \"log-line\";\n  const time = new Date().toISOString().split(\"T\")[1].replace(\"Z\", \"\");\n  line.textContent = `[${time}] ${message}`;\n  logWindow.appendChild(line);\n  logWindow.scrollTop = logWindow.scrollHeight;\n};\n\nconst setState = state => {\n  if (!viewport || !statusPill) return;\n  viewport.setAttribute(\"data-state\", state);\n  statusPill.textContent = state;\n  switch (state) {\n    case \"idle\":\n      statusPill.style.borderColor = \"rgba(158,214,255,0.5)\";\n      setLightState(\"idle\");\n      break;\n    case \"sending\":\n      statusPill.style.borderColor = \"rgba(255,217,111,0.8)\";\n      setLightState(\"sending\");\n      break;\n    case \"success\":\n      statusPill.style.borderColor = \"rgba(78,230,183,0.8)\";\n      setLightState(\"success\");\n      break;\n    case \"error\":\n      statusPill.style.borderColor = \"rgba(255,102,124,0.85)\";\n      setLightState(\"error\");\n      break;\n  }\n};\n\nif (form) {\n  form.addEventListener(\"submit\", event => {\n    event.preventDefault();\n    setState(\"sending\");\n    pushLog(\"Dispatching payload to /submit …\");\n\n    const shimmer = form.querySelector(\".submit-button\");\n    if (shimmer) {\n      shimmer.style.setProperty(\"--running\", \"true\");\n      shimmer.style.animation = \"none\";\n      // Trigger reflow\n      void shimmer.offsetWidth;\n      shimmer.style.animation = \"buttonSweep 900ms cubic-bezier(0.33, 1, 0.68, 1)\";\n    }\n\n    setTimeout(() => {\n      const succeed = Math.random() > 0.18;\n      if (succeed) {\n        setState(\"success\");\n        pushLog(\"Payload accepted (200 OK). Channel stable.\");\n      } else {\n        setState(\"error\");\n        pushLog(\"Transmission failed (503). Please retry.\");\n      }\n      setTimeout(() => {\n        setState(\"idle\");\n      }, 2000);\n    }, 900);\n  });\n}\n\n// Inject sweep animation if button exists\nconst style = document.createElement(\"style\");\nstyle.textContent = `\n@keyframes buttonSweep {\n  0% {\n    transform: translateY(-1px);\n    box-shadow:\n      0 26px 70px rgba(0, 0, 0, 0.95),\n      0 0 22px rgba(78, 230, 183, 0.65);\n  }\n  10% {\n    transform: translateY(-1px);\n  }\n  40% {\n    transform: translateY(-1px);\n  }\n  100% {\n    transform: translateY(-1px);\n  }\n}\n.submit-button::before {\n  animation: sweep 900ms cubic-bezier(0.33, 1, 0.68, 1);\n}\n@keyframes sweep {\n  0% {\n    transform: translateX(-120%);\n    opacity: 0.0;\n  }\n  10% {\n    opacity: 0.75;\n  }\n  80% {\n    transform: translateX(120%);\n    opacity: 0.0;\n  }\n  100% {\n    transform: translateX(120%);\n    opacity: 0.0;\n  }\n}\n`;\ndocument.head.appendChild(style);\n```In design page, a Question title is clicked to edit (contenteditable=true) in place. In preview page, title can not be edited. Append 'Question.root' with a config panel (class 'q-config') containing a button (class 'q-remove') clicked to remove the question from the form. Config panel should be hidden in preview page. \n Do not compress the original code in file and return full file.I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/Question.js,design.css,design.html,design.js,preview.css,preview.html,preview.js for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/survey@0.0.1 test\n> npx @web-bench/test-util 2\ntest/init.spec test/task-1.spec test/task-2.spec \nRunning 9 tests using 9 workers\n  1) [chromium] › test/task-2.spec.js:37:1 › remove question ───────────────────────────────────────\n    Error: expect(locator).toHaveCount(expected) failed\n    Locator:  locator('.q')\n    Expected: 0\n    Received: 1\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveCount\" with timeout 5000ms\n      - waiting for locator('.q')\n        9 × locator resolved to 1 element\n          - unexpected value \"1\"\n      40 |   await expect(page.locator('.q')).toHaveCount(1)\n      41 |   await page.locator('.q-remove').click()\n    > 42 |   await expect(page.locator('.q')).toHaveCount(0)\n         |                                    ^\n      43 | })\n      44 |\n        at ./task-2.spec.js:42:36\n    Error Context: test-results/task-2-remove-question-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-2.spec.js:37:1 › remove question ────────────────────────────────────────\n  8 passed (6.2s)"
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
/home/project/common/Question.js
export class Question {
  constructor(title, name, preview = false) {
    this.title = title;
    this.name = name;
    this.preview = preview;
    this.root = this.#createRoot();
  }

  #createRoot() {
    const fieldset = document.createElement("fieldset");
    fieldset.className = "q";
    fieldset.id = this.name;

    const legend = document.createElement("legend");
    legend.className = "q-title";
    legend.textContent = this.title;

    if (!this.preview) {
      legend.setAttribute("contenteditable", "true");
    }

    const body = document.createElement("div");
    body.className = "q-body";

    const config = document.createElement("div");
    config.className = "q-config";

    if (this.preview) {
      config.style.display = "none";
    } else {
      const removeBtn = document.createElement("button");
      removeBtn.type = "button";
      removeBtn.className = "q-remove";
      removeBtn.textContent = "Remove";
      removeBtn.addEventListener("click", () => {
        fieldset.remove();
      });
      config.appendChild(removeBtn);
    }

    fieldset.appendChild(legend);
    fieldset.appendChild(body);
    fieldset.appendChild(config);

    return fieldset;
  }
}
```
```css
/home/project/design.css
:root {
  --bg: #050508;
  --bg-elevated: #101018;
  --bg-soft: #131320;
  --fg: #f5f5fb;
  --fg-muted: #9a9ab8;
  --accent: #ffcc57;
  --accent-soft: rgba(255, 204, 87, 0.14);
  --accent-strong: #ffd978;
  --border-subtle: rgba(255, 255, 255, 0.06);
  --border-strong: rgba(255, 255, 255, 0.18);
  --shadow-soft: 0 28px 80px rgba(0, 0, 0, 0.8);
  --radius-lg: 22px;
  --radius-md: 999px;
  --grid-color: rgba(255, 255, 255, 0.03);
  --noise-opacity: 0.12;
  --transition-fast: 160ms cubic-bezier(0.33, 1, 0.68, 1);
  --transition-med: 260ms cubic-bezier(0.22, 0.61, 0.36, 1);
  --font-display: "DM Serif Display", "Bodoni MT", "Times New Roman", serif;
  --font-sans: "IBM Plex Sans", system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
}

*,
*::before,
*::after {
  box-sizing: border-box;
}

html,
body {
  margin: 0;
  padding: 0;
  height: 100%;
}

body {
  font-family: var(--font-sans);
  color: var(--fg);
  background:
    radial-gradient(circle at 0% 0%, #15152a 0, transparent 46%),
    radial-gradient(circle at 100% 100%, #3b1e40 0, transparent 50%),
    radial-gradient(circle at 50% 120%, #313154 0, transparent 60%),
    #050508;
  background-attachment: fixed;
  -webkit-font-smoothing: antialiased;
  display: flex;
}

/* Layout shell */

.page-shell {
  display: grid;
  grid-template-columns: minmax(220px, 280px) minmax(0, 1fr);
  width: 100%;
  height: 100vh;
  color: var(--fg);
}

/* Side rail */

.side-rail {
  border-right: 1px solid var(--border-subtle);
  padding: 20px 18px 18px;
  display: flex;
  flex-direction: column;
  gap: 28px;
  position: relative;
  backdrop-filter: blur(18px);
  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.03), transparent 55%);
}

.side-rail::before {
  content: "";
  position: absolute;
  inset: 0;
  background-image: linear-gradient(
      135deg,
      rgba(255, 255, 255, 0.08),
      transparent 18%,
      transparent 82%,
      rgba(255, 255, 255, 0.14)
    );
  opacity: 0.09;
  mix-blend-mode: screen;
  pointer-events: none;
}

.brand-mark {
  display: flex;
  flex-direction: column;
  gap: 8px;
  margin-bottom: 8px;
  position: relative;
  z-index: 1;
}

.brand-badge {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  font-size: 11px;
  letter-spacing: 0.26em;
  text-transform: uppercase;
  border-radius: 999px;
  padding: 5px 12px;
  border: 1px solid rgba(255, 255, 255, 0.18);
  background: radial-gradient(circle at 0 0, rgba(255, 231, 173, 0.32), transparent 60%);
  box-shadow:
    inset 0 0 0 1px rgba(5, 5, 8, 0.8),
    0 8px 20px rgba(0, 0, 0, 0.8);
}

.brand-title {
  font-family: var(--font-display);
  font-size: 26px;
  letter-spacing: 0.12em;
  text-transform: uppercase;
  color: var(--accent-strong);
}

.rail-section {
  position: relative;
  z-index: 1;
  padding: 8px 0 6px;
  border-top: 1px solid rgba(255, 255, 255, 0.04);
}

.rail-label {
  font-size: 11px;
  text-transform: uppercase;
  letter-spacing: 0.22em;
  color: var(--fg-muted);
  margin: 0 0 10px;
}

.rail-chip {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  border-radius: 999px;
  border: 1px solid var(--border-subtle);
  padding: 6px 12px;
  font-size: 11px;
  text-transform: uppercase;
  letter-spacing: 0.16em;
  color: var(--fg-muted);
  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.04), transparent 60%);
  cursor: pointer;
  transition:
    border-color var(--transition-fast),
    color var(--transition-fast),
    background var(--transition-fast),
    transform var(--transition-fast);
}

.rail-chip:hover {
  border-color: rgba(255, 255, 255, 0.22);
  color: var(--fg);
  transform: translateY(-1px);
}

.rail-chip--active {
  border-color: rgba(255, 204, 87, 0.9);
  background: linear-gradient(135deg, rgba(255, 204, 87, 0.2), rgba(108, 81, 23, 0.25));
  color: var(--accent-strong);
}

.rail-toggle {
  display: inline-flex;
  align-items: center;
  gap: 10px;
  border-radius: 999px;
  padding: 5px 10px;
  border: 1px dashed rgba(255, 255, 255, 0.26);
  background: rgba(5, 5, 8, 0.7);
  color: var(--fg-muted);
  font-size: 11px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  cursor: pointer;
  transition:
    border-color var(--transition-fast),
    background var(--transition-fast),
    color var(--transition-fast);
}

.rail-toggle__dot {
  width: 13px;
  height: 13px;
  border-radius: 999px;
  border: 1px solid rgba(255, 255, 255, 0.4);
  box-shadow: 0 0 0 1px rgba(5, 5, 8, 0.8), 0 0 16px rgba(255, 255, 255, 0.2) inset;
  background: radial-gradient(circle at 30% 30%, #fff7d5, #c6a33c);
}

.rail-toggle__label {
  white-space: nowrap;
}

.rail-toggle[data-active="true"] {
  border-style: solid;
  color: var(--accent-strong);
  background: rgba(255, 204, 87, 0.06);
}

.rail-footer {
  margin-top: auto;
  padding-top: 18px;
  border-top: 1px solid rgba(255, 255, 255, 0.05);
  font-size: 11px;
  color: var(--fg-muted);
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 8px;
  position: relative;
  z-index: 1;
}

.rail-hint kbd {
  display: inline-flex;
  border-radius: 4px;
  padding: 2px 5px;
  border: 1px solid rgba(255, 255, 255, 0.26);
  font-size: 10px;
  font-family: inherit;
}

/* Main canvas */

.canvas-shell {
  position: relative;
  overflow: hidden;
  padding: 18px 20px 20px;
}

.canvas-shell::before {
  content: "";
  position: absolute;
  inset: 0;
  opacity: var(--noise-opacity);
  pointer-events: none;
  background-image: url("data:image/svg+xml,%3Csvg viewBox='0 0 160 160' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.8' numOctaves='3' stitchTiles='noStitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)' opacity='0.45'/%3E%3C/svg%3E");
  mix-blend-mode: soft-light;
}

.canvas-header {
  position: relative;
  z-index: 1;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 18px;
  margin-bottom: 18px;
}

.header-meta {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.meta-pill {
  display: inline-flex;
  align-items: center;
  padding: 3px 10px;
  border-radius: 999px;
  border: 1px solid var(--border-subtle);
  font-size: 11px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  color: var(--fg-muted);
  background: rgba(5, 5, 8, 0.75);
}

.meta-coord {
  font-size: 11px;
  letter-spacing: 0.08em;
  text-transform: uppercase;
  color: rgba(154, 154, 184, 0.85);
}

.header-actions {
  display: flex;
  align-items: center;
  gap: 10px;
}

.ghost-button,
.primary-button {
  border-radius: 999px;
  border: 1px solid var(--border-subtle);
  background: rgba(5, 5, 8, 0.82);
  color: var(--fg);
  padding: 8px 14px;
  font-size: 12px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  display: inline-flex;
  align-items: center;
  gap: 8px;
  cursor: pointer;
  transition:
    background var(--transition-fast),
    border-color var(--transition-fast),
    transform var(--transition-fast),
    box-shadow var(--transition-fast);
}

.ghost-button:hover {
  border-color: rgba(255, 255, 255, 0.28);
  background: rgba(12, 12, 22, 0.96);
  transform: translateY(-1px);
  box-shadow: 0 12px 30px rgba(0, 0, 0, 0.65);
}

.primary-button {
  border-color: rgba(255, 204, 87, 0.8);
  background: radial-gradient(circle at 0 0, rgba(255, 204, 87, 0.4), rgba(110, 80, 9, 0.8));
  box-shadow:
    0 14px 40px rgba(0, 0, 0, 0.9),
    0 0 0 1px rgba(5, 5, 8, 0.6) inset;
}

.primary-button:hover {
  transform: translateY(-1px);
  border-color: #ffe39d;
  box-shadow:
    0 20px 60px rgba(0, 0, 0, 0.95),
    0 0 18px rgba(255, 213, 132, 0.5);
}

/* Stage */

.canvas-stage {
  position: relative;
  height: calc(100% - 60px);
  border-radius: 26px;
  border: 1px solid rgba(255, 255, 255, 0.06);
  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.03), transparent 60%),
    radial-gradient(circle at 100% 100%, rgba(255, 204, 87, 0.06), transparent 60%),
    rgba(5, 5, 8, 0.84);
  box-shadow: var(--shadow-soft);
  padding: 18px;
  overflow: hidden;
}

.grid-overlay {
  position: absolute;
  inset: 0;
  opacity: 0;
  pointer-events: none;
  transition: opacity var(--transition-med);
  background-image:
    linear-gradient(to right, var(--grid-color) 1px, transparent 1px),
    linear-gradient(to bottom, var(--grid-color) 1px, transparent 1px);
  background-size: 30px 30px;
}

.grid-overlay[data-visible="true"] {
  opacity: 1;
}

/* Card stack */

.card-stack {
  position: relative;
  width: 100%;
  height: 100%;
}

.canvas-card {
  position: absolute;
  inset: 24px;
  border-radius: var(--radius-lg);
  border: 1px solid var(--border-subtle);
  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.05), transparent 65%),
    rgba(9, 9, 17, 0.95);
  box-shadow: 0 26px 70px rgba(0, 0, 0, 0.9);
  display: flex;
  flex-direction: column;
  overflow: hidden;
  cursor: grab;
  transform-origin: 50% 50%;
  transition:
    transform var(--transition-med),
    box-shadow var(--transition-med),
    border-color var(--transition-med),
    background var(--transition-med);
}

.canvas-card--primary {
  transform: translate(-12px, 4px) rotate(-0.6deg);
  z-index: 2;
}

.canvas-card--accent {
  transform: translate(40%, -14px) rotate(4deg) scale(0.78);
  max-width: 280px;
  right: 32px;
  inset-inline-start: auto;
  border-style: dashed;
  background: radial-gradient(circle at 110% 0, rgba(255, 204, 87, 0.18), transparent 60%),
    rgba(20, 13, 9, 0.96);
}

.canvas-card:active {
  cursor: grabbing;
}

.card-chrome {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 9px 12px;
  border-bottom: 1px solid rgba(255, 255, 255, 0.06);
  background: linear-gradient(to bottom, rgba(255, 255, 255, 0.08), transparent);
}

.card-chrome--soft {
  background: linear-gradient(to bottom, rgba(255, 215, 140, 0.22), transparent);
}

.chrome-dots {
  display: inline-flex;
  gap: 6px;
}

.chrome-dots span {
  width: 8px;
  height: 8px;
  border-radius: 999px;
  background: radial-gradient(circle at 30% 30%, #fff7d0, #e29a5a);
  box-shadow: 0 0 0 1px rgba(5, 5, 8, 0.9);
}

.chrome-label {
  font-size: 11px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  color: rgba(204, 200, 184, 0.9);
}

.card-body {
  padding: 18px 20px 20px;
  display: flex;
  flex-direction: column;
  gap: 14px;
}

.card-body--compact {
  gap: 8px;
}

.page-title {
  font-family: var(--font-display);
  font-size: 30px;
  letter-spacing: 0.19em;
  text-transform: uppercase;
  margin: 0;
}

.page-subtitle {
  margin: 0;
  max-width: 420px;
  font-size: 13px;
  line-height: 1.6;
  color: var(--fg-muted);
}

/* Form shell */

.form-shell {
  position: relative;
  margin-top: 2px;
  border-radius: 18px;
  border: 1px dashed rgba(255, 255, 255, 0.18);
  padding: 14px 14px 18px;
  background: radial-gradient(circle at 0 0, rgba(255, 255, 255, 0.06), transparent 65%),
    rgba(9, 9, 17, 0.9);
  box-shadow: inset 0 0 0 1px rgba(5, 5, 8, 0.9);
}

.shell-caption {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 10px;
  margin-bottom: 8px;
}

.caption-label {
  font-size: 10px;
  letter-spacing: 0.22em;
  text-transform: uppercase;
  color: rgba(213, 210, 196, 0.9);
}

.caption-meta {
  font-size: 10px;
  letter-spacing: 0.16em;
  text-transform: uppercase;
  color: rgba(154, 154, 184, 0.8);
}

.design-form {
  min-height: 110px;
  border-radius: 14px;
  border: 1px dashed rgba(255, 255, 255, 0.2);
  background-image: repeating-linear-gradient(
      135deg,
      rgba(255, 255, 255, 0.04),
      rgba(255, 255, 255, 0.04) 1px,
      transparent 1px,
      transparent 6px
    );
  background-color: rgba(5, 5, 8, 0.85);
}

/* Microcopy */

.microcopy {
  margin-top: 2px;
  font-size: 11px;
  letter-spacing: 0.08em;
  text-transform: uppercase;
  color: rgba(154, 154, 184, 0.85);
}

/* Theme reference */

.theme-list {
  list-style: none;
  padding: 0;
  margin: 0;
  display: grid;
  gap: 10px;
}

.theme-list li {
  display: grid;
  grid-template-columns: auto 1fr;
  grid-template-rows: auto auto;
  column-gap: 8px;
  row-gap: 0;
  align-items: center;
  padding: 6px 8px;
  border-radius: 12px;
  border: 1px solid rgba(255, 255, 255, 0.08);
  background: rgba(12, 10, 6, 0.9);
}

.theme-dot {
  grid-row: span 2;
  width: 16px;
  height: 16px;
  border-radius: 999px;
  box-shadow:
    0 0 0 1px rgba(5, 5, 8, 0.9),
    0 0 12px rgba(0, 0, 0, 0.7);
}

.theme-dot--noir {
  background: conic-gradient(from 210deg, #ffffff, #9fa3d9, #454567, #010108, #ffffff);
}

.theme-dot--sand {
  background: conic-gradient(from 90deg, #f5e2c0, #c69b63, #8b5a2b, #f5e2c0);
}

.theme-dot--neon {
  background: conic-gradient(from 180deg, #ffed75, #ff7fd1, #58f0ff, #ffed75);
}

.theme-name {
  font-size: 12px;
  letter-spacing: 0.14em;
  text-transform: uppercase;
}

.theme-meta {
  font-size: 10px;
  color: rgba(206, 198, 182, 0.85);
  letter-spacing: 0.08em;
  text-transform: uppercase;
}

/* Theme variants */

[data-theme="sand"] body {
  --bg: #14100c;
  --bg-elevated: #211910;
  --bg-soft: #231b12;
  --fg: #f8f0e6;
  --fg-muted: #9e8870;
  --accent: #e9b86d;
  --accent-soft: rgba(233, 184, 109, 0.2);
  --accent-strong: #ffd38b;
  --border-subtle: rgba(248, 240, 230, 0.12);
  --border-strong: rgba(248, 240, 230, 0.28);
  --grid-color: rgba(233, 184, 109, 0.12);
}

[data-theme="neon"] body {
  --bg: #020010;
  --bg-elevated: #05001c;
  --bg-soft: #050024;
  --fg: #f6f9ff;
  --fg-muted: #8790c0;
  --accent: #60f6ff;
  --accent-soft: rgba(96, 246, 255, 0.18);
  --accent-strong: #b9f9ff;
  --border-subtle: rgba(152, 208, 255, 0.22);
  --border-strong: rgba(188, 239, 255, 0.6);
  --grid-color: rgba(96, 246, 255, 0.2);
}

/* Drag interaction elevation */

.canvas-card[data-elevated="true"] {
  transform: translate(-16px, 0) rotate(-1.2deg) scale(1.01);
  border-color: rgba(255, 255, 255, 0.2);
  box-shadow: 0 32px 90px rgba(0, 0, 0, 0.95);
}

/* Add Question button */

.add-question {
  border-radius: 999px;
  border: 1px solid var(--border-subtle);
  background: rgba(5, 5, 8, 0.82);
  color: var(--fg);
  padding: 8px 14px;
  font-size: 12px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  display: inline-flex;
  align-items: center;
  gap: 8px;
  cursor: pointer;
  transition:
    background var(--transition-fast),
    border-color var(--transition-fast),
    transform var(--transition-fast),
    box-shadow var(--transition-fast);
}

.add-question:hover {
  border-color: rgba(255, 255, 255, 0.28);
  background: rgba(12, 12, 22, 0.96);
  transform: translateY(-1px);
  box-shadow: 0 12px 30px rgba(0, 0, 0, 0.65);
}

/* Question styling */

.q {
  border-radius: 10px;
  border: 1px solid var(--border-subtle);
  padding: 10px 12px;
  margin: 6px;
  color: var(--fg);
}

.q-title {
  font-size: 13px;
  letter-spacing: 0.12em;
  text-transform: uppercase;
  padding: 0 4px;
}

.q-body {
  margin-top: 6px;
}

.q-config {
  margin-top: 8px;
  display: flex;
  justify-content: flex-end;
}

.q-remove {
  border-radius: 999px;
  border: 1px solid var(--border-subtle);
  background: transparent;
  color: var(--fg-muted);
  padding: 4px 10px;
  font-size: 10px;
  letter-spacing: 0.16em;
  text-transform: uppercase;
  cursor: pointer;
  transition:
    background var(--transition-fast),
    border-color var(--transition-fast),
    color var(--transition-fast),
    transform var(--transition-fast);
}

.q-remove:hover {
  border-color: rgba(255, 102, 124, 0.8);
  background: rgba(255, 102, 124, 0.12);
  color: #ffb3c1;
  transform: translateY(-0.5px);
}

/* Responsive */

@media (max-width: 960px) {
  .page-shell {
    grid-template-columns: minmax(0, 1fr);
  }

  .side-rail {
    display: none;
  }

  .canvas-shell {
    padding: 14px;
  }

  .canvas-stage {
    padding: 12px;
  }

  .canvas-card--accent {
    display: none;
  }

  .canvas-card--primary {
    inset: 16px;
    transform: none;
  }
}

@media (max-width: 640px) {
  .canvas-card {
    border-radius: 20px;
  }

  .page-title {
    font-size: 22px;
  }

  .page-subtitle {
    font-size: 12px;
  }

  .canvas-header {
    flex-direction: column-reverse;
    align-items: flex-start;
  }

  .header-actions {
    width: 100%;
  }

  .header-actions button {
    flex: 1;
    justify-content: center;
  }
}
```
```html
/home/project/design.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Design Lab</title>
  <link rel="stylesheet" href="design.css">
  <script type="module" src="design.js"></script>
</head>
<body>
  <div class="page-shell">
    <aside class="side-rail">
      <div class="brand-mark">
        <span class="brand-badge">DL-07</span>
        <span class="brand-title">Design Lab</span>
      </div>
      <div class="rail-section">
        <h2 class="rail-label">Mode</h2>
        <button class="rail-chip rail-chip--active" data-theme="noir">Noir</button>
        <button class="rail-chip" data-theme="sand">Sand</button>
        <button class="rail-chip" data-theme="neon">Neon</button>
      </div>
      <div class="rail-section">
        <h2 class="rail-label">Grid</h2>
        <button class="rail-toggle" data-grid-toggle>
          <span class="rail-toggle__dot"></span>
          <span class="rail-toggle__label">Show layout grid</span>
        </button>
      </div>
      <div class="rail-footer">
        <span class="rail-hint">Press <kbd>G</kbd> to toggle grid</span>
      </div>
    </aside>

    <main class="canvas-shell">
      <header class="canvas-header">
        <div class="header-meta">
          <span class="meta-pill">Form blueprint</span>
          <span class="meta-coord" data-cursor-readout>–, –</span>
        </div>
        <div class="header-actions">
          <button class="ghost-button add-question" type="button">
            Add Question
          </button>
          <button class="ghost-button" data-randomize>
            Shuffle layout
          </button>
          <button class="primary-button" data-open-preview>
            Open Preview →
          </button>
        </div>
      </header>

      <section class="canvas-stage">
        <div class="grid-overlay" data-grid></div>

        <div class="card-stack">
          <article class="canvas-card canvas-card--primary" data-draggable>
            <div class="card-chrome">
              <div class="chrome-dots">
                <span></span><span></span><span></span>
              </div>
              <span class="chrome-label">/design.html</span>
            </div>
            <div class="card-body">
              <h1 class="page-title">Form shell</h1>
              <p class="page-subtitle">
                This is the structural sandbox. The form below is intentionally empty;
                your fields live in another universe.
              </p>

              <div class="form-shell" data-shell>
                <div class="shell-caption">
                  <span class="caption-label">FORM</span>
                  <span class="caption-meta">static | accepts styling only</span>
                </div>
                <form class="design-form">
                </form>
              </div>

              <p class="microcopy">
                Configure visuals, rhythm, and atmosphere here. Content will be injected
                when you switch to preview mode.
              </p>
            </div>
          </article>

          <article class="canvas-card canvas-card--accent" data-draggable>
            <div class="card-chrome card-chrome--soft">
              <span class="chrome-label">Live theming</span>
            </div>
            <div class="card-body card-body--compact">
              <ul class="theme-list">
                <li>
                  <span class="theme-dot theme-dot--noir"></span>
                  <span class="theme-name">Noir blueprint</span>
                  <span class="theme-meta">High contrast · Grid lines</span>
                </li>
                <li>
                  <span class="theme-dot theme-dot--sand"></span>
                  <span class="theme-name">Desert proof</span>
                  <span class="theme-meta">Soft ink · Paper grain</span>
                </li>
                <li>
                  <span class="theme-dot theme-dot--neon"></span>
                  <span class="theme-name">Signal noise</span>
                  <span class="theme-meta">Glare · Chromatic edges</span>
                </li>
              </ul>
            </div>
          </article>
        </div>
      </section>
    </main>
  </div>
</body>
</html>
```
```javascript
/home/project/design.js
import { Question } from "./common/Question.js";

const root = document.documentElement;
const body = document.body;
const grid = document.querySelector("[data-grid]");
const gridToggle = document.querySelector("[data-grid-toggle]");
const themeButtons = document.querySelectorAll(".rail-chip");
const cursorReadout = document.querySelector("[data-cursor-readout]");
const openPreviewBtn = document.querySelector("[data-open-preview]");
const randomizeBtn = document.querySelector("[data-randomize]");
const draggableCards = document.querySelectorAll("[data-draggable]");
const addQuestionBtn = document.querySelector(".add-question");
const designForm = document.querySelector(".design-form");

// Theme switching using data-theme on html element
const applyTheme = themeName => {
  document.documentElement.setAttribute("data-theme", themeName);
};

themeButtons.forEach(button => {
  button.addEventListener("click", () => {
    const themeName = button.getAttribute("data-theme") || "noir";

    themeButtons.forEach(b => b.classList.remove("rail-chip--active"));
    button.classList.add("rail-chip--active");

    applyTheme(themeName);
  });
});

// Grid toggle via button + keyboard
const setGridVisible = visible => {
  if (!grid) return;
  if (visible) {
    grid.setAttribute("data-visible", "true");
    gridToggle?.setAttribute("data-active", "true");
  } else {
    grid.removeAttribute("data-visible");
    gridToggle?.setAttribute("data-active", "false");
  }
};

gridToggle?.addEventListener("click", () => {
  const isActive = gridToggle.getAttribute("data-active") === "true";
  setGridVisible(!isActive);
});

window.addEventListener("keydown", event => {
  if (event.key.toLowerCase() === "g") {
    const isVisible = grid?.getAttribute("data-visible") === "true";
    setGridVisible(!isVisible);
  }
});

// Cursor readout inside canvas
const canvasStage = document.querySelector(".canvas-stage");
if (canvasStage && cursorReadout) {
  const rectCache = { left: 0, top: 0 };

  const updateRect = () => {
    const r = canvasStage.getBoundingClientRect();
    rectCache.left = r.left;
    rectCache.top = r.top;
  };

  updateRect();
  window.addEventListener("resize", updateRect);

  canvasStage.addEventListener("mousemove", event => {
    const x = Math.max(0, event.clientX - rectCache.left);
    const y = Math.max(0, event.clientY - rectCache.top);
    const snap = value => Math.round(value / 10) * 10;
    cursorReadout.textContent = `${snap(x)}px, ${snap(y)}px`;
  });

  canvasStage.addEventListener("mouseleave", () => {
    cursorReadout.textContent = "–, –";
  });
}

// Open preview in new tab
openPreviewBtn?.addEventListener("click", () => {
  window.open("preview.html", "_blank", "noopener,noreferrer");
});

// Simple pseudo-random layout jitter for cards
const jitters = [
  { x: -14, y: 4, r: -0.6 },
  { x: -8, y: 10, r: 0.3 },
  { x: -20, y: -4, r: -1.3 },
  { x: -4, y: 2, r: 0.9 }
];

randomizeBtn?.addEventListener("click", () => {
  const primaryCard = document.querySelector(".canvas-card--primary");
  const accentCard = document.querySelector(".canvas-card--accent");
  if (!primaryCard) return;

  const pick = jitters[Math.floor(Math.random() * jitters.length)];
  primaryCard.style.transform = `translate(${pick.x}px, ${pick.y}px) rotate(${pick.r}deg)`;

  if (accentCard) {
    const sign = Math.random() > 0.5 ? 1 : -1;
    const scale = 0.72 + Math.random() * 0.12;
    accentCard.style.transform = `translate(${40 * sign}%, -14px) rotate(${4 * sign}deg) scale(${scale})`;
  }
});

// Draggable cards within stage
draggableCards.forEach(card => {
  let startX = 0;
  let startY = 0;
  let offsetX = 0;
  let offsetY = 0;
  let isDragging = false;

  const onPointerDown = event => {
    isDragging = true;
    card.setPointerCapture(event.pointerId);
    const rect = card.getBoundingClientRect();
    startX = event.clientX - rect.left;
    startY = event.clientY - rect.top;
    const current = new DOMMatrixReadOnly(getComputedStyle(card).transform);
    offsetX = current.m41;
    offsetY = current.m42;
    card.setAttribute("data-elevated", "true");
  };

  const onPointerMove = event => {
    if (!isDragging) return;
    const parentRect = canvasStage?.getBoundingClientRect();
    if (!parentRect) return;

    const nextX = event.clientX - parentRect.left - startX;
    const nextY = event.clientY - parentRect.top - startY;

    card.style.transform = `translate(${offsetX + nextX}px, ${offsetY + nextY}px)`;
  };

  const onPointerUp = event => {
    if (!isDragging) return;
    isDragging = false;
    card.releasePointerCapture(event.pointerId);
    card.removeAttribute("data-elevated");
  };

  card.addEventListener("pointerdown", onPointerDown);
  card.addEventListener("pointermove", onPointerMove);
  card.addEventListener("pointerup", onPointerUp);
  card.addEventListener("pointercancel", onPointerUp);
});

// Add Question handling
let questionCount = 0;
const sampleTitles = [
  "Untitled Question",
  "Signal Check",
  "Field Probe",
  "Latency Pulse",
  "Channel Query"
];

const getRandomTitle = () => {
  const idx = Math.floor(Math.random() * sampleTitles.length);
  return sampleTitles[idx];
};

addQuestionBtn?.addEventListener("click", () => {
  if (!designForm) return;
  questionCount += 1;
  const title = getRandomTitle();
  const name = `q-${questionCount}`;
  const question = new Question(title, name, false);
  if (designForm.firstChild) {
    designForm.insertBefore(question.root, designForm.firstChild);
  } else {
    designForm.appendChild(question.root);
  }
});
```
```css
/home/project/preview.css
:root {
  --bg: #04070c;
  --bg-panel: #050c15;
  --bg-panel-soft: #07121f;
  --fg: #f9fcff;
  --fg-muted: #9aafc9;
  --accent: #4ee6b7;
  --accent-soft: rgba(78, 230, 183, 0.14);
  --accent-strong: #9effd7;
  --danger: #ff667c;
  --danger-soft: rgba(255, 102, 124, 0.15);
  --border-subtle: rgba(255, 255, 255, 0.08);
  --border-strong: rgba(158, 214, 255, 0.6);
  --shadow-soft: 0 30px 90px rgba(0, 0, 0, 0.9);
  --font-display: "Fraunces", "Times New Roman", serif;
  --font-sans: "Suisse Intl", system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
  --radius-lg: 26px;
  --radius-md: 999px;
  --transition-fast: 140ms cubic-bezier(0.33, 1, 0.68, 1);
  --transition-med: 260ms cubic-bezier(0.22, 0.61, 0.36, 1);
}

*,
*::before,
*::after {
  box-sizing: border-box;
}

html,
body {
  margin: 0;
  padding: 0;
  height: 100%;
}

body {
  font-family: var(--font-sans);
  color: var(--fg);
  background:
    radial-gradient(circle at 0 0, #1c234b 0, transparent 55%),
    radial-gradient(circle at 100% 120%, #11413a 0, transparent 55%),
    #020309;
  background-attachment: fixed;
  -webkit-font-smoothing: antialiased;
}

.viewport {
  height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 20px;
}

.preview-frame {
  width: 100%;
  max-width: 920px;
  border-radius: var(--radius-lg);
  border: 1px solid var(--border-subtle);
  background:
    radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.14), transparent 60%),
    radial-gradient(circle at 100% 100%, rgba(78, 230, 183, 0.16), transparent 50%),
    rgba(5, 10, 18, 0.98);
  box-shadow: var(--shadow-soft);
  padding: 22px 24px 24px;
  position: relative;
  overflow: hidden;
}

.preview-frame::before {
  content: "";
  position: absolute;
  inset: 0;
  pointer-events: none;
  opacity: 0.18;
  mix-blend-mode: soft-light;
  background-image: url("data:image/svg+xml,%3Csvg viewBox='0 0 160 160' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.9' numOctaves='2' stitchTiles='noStitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)' opacity='0.6'/%3E%3C/svg%3E");
}

.preview-header {
  position: relative;
  z-index: 1;
  margin-bottom: 18px;
}

.preview-badge {
  display: inline-flex;
  align-items: center;
  padding: 4px 12px;
  border-radius: 999px;
  border: 1px solid rgba(158, 214, 255, 0.6);
  background: radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.28), transparent 60%);
  font-size: 10px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  color: #cfe8ff;
}

.preview-title {
  margin: 10px 0 4px;
  font-family: var(--font-display);
  font-size: 32px;
  letter-spacing: 0.19em;
  text-transform: uppercase;
}

.preview-subtitle {
  margin: 0;
  max-width: 520px;
  font-size: 13px;
  line-height: 1.6;
  color: var(--fg-muted);
}

.preview-subtitle code {
  font-family: "JetBrains Mono", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, "Liberation Mono",
    "Courier New", monospace;
  font-size: 11px;
  padding: 2px 4px;
  border-radius: 4px;
  background: rgba(5, 10, 18, 0.9);
  border: 1px solid rgba(158, 214, 255, 0.4);
}

/* Body layout */

.preview-body {
  position: relative;
  z-index: 1;
  display: grid;
  grid-template-columns: 1.1fr minmax(280px, 1.1fr);
  gap: 18px;
  margin-top: 8px;
}

/* Log */

.aside-copy {
  border-radius: 20px;
  padding: 12px 14px 12px;
  background: linear-gradient(135deg, rgba(7, 19, 32, 0.9), rgba(6, 13, 24, 0.96));
  border: 1px solid rgba(158, 214, 255, 0.16);
  box-shadow: inset 0 0 0 1px rgba(1, 3, 8, 0.8);
}

.aside-label {
  margin: 0 0 6px;
  font-size: 11px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  color: rgba(158, 214, 255, 0.9);
}

.log-window {
  border-radius: 14px;
  border: 1px solid rgba(33, 65, 106, 0.9);
  background: radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.15), transparent 60%),
    rgba(1, 7, 18, 0.96);
  padding: 8px 10px;
  font-family: "JetBrains Mono", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, "Liberation Mono",
    "Courier New", monospace;
  font-size: 11px;
  height: 150px;
  overflow: hidden;
  position: relative;
}

.log-window::before {
  content: "";
  position: absolute;
  inset: 0;
  background-image: linear-gradient(
      to bottom,
      rgba(5, 10, 18, 0.7),
      transparent 24%,
      transparent 76%,
      rgba(5, 10, 18, 0.9)
    );
  pointer-events: none;
}

.log-line {
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
  padding: 1px 0;
}

.log-line--muted {
  color: rgba(154, 175, 201, 0.85);
}

/* Form viewport */

.form-viewport {
  border-radius: 22px;
  border: 1px solid rgba(158, 214, 255, 0.22);
  background:
    radial-gradient(circle at 110% 0, rgba(78, 230, 183, 0.2), transparent 50%),
    radial-gradient(circle at 0 100%, rgba(158, 214, 255, 0.15), transparent 50%),
    rgba(5, 8, 18, 0.96);
  box-shadow: 0 20px 60px rgba(0, 0, 0, 0.85);
  padding: 14px 14px 12px;
  display: flex;
  flex-direction: column;
  gap: 10px;
  position: relative;
  overflow: hidden;
  transition:
    border-color var(--transition-med),
    box-shadow var(--transition-med),
    transform var(--transition-med),
    background var(--transition-med);
}

.form-shell {
  border-radius: 18px;
  padding: 10px 10px 12px;
  border: 1px solid rgba(158, 214, 255, 0.3);
  background: linear-gradient(135deg, rgba(5, 10, 18, 0.9), rgba(5, 16, 27, 0.96));
  box-shadow: inset 0 0 0 1px rgba(1, 3, 8, 0.8);
  position: relative;
}

.shell-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  margin-bottom: 8px;
}

.shell-label {
  font-family: "JetBrains Mono", ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, "Liberation Mono",
    "Courier New", monospace;
  font-size: 11px;
  color: rgba(158, 214, 255, 0.95);
}

.shell-meta {
  font-size: 10px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  border-radius: 999px;
  padding: 3px 10px;
  border: 1px solid rgba(158, 214, 255, 0.5);
  background: radial-gradient(circle at 0 0, rgba(158, 214, 255, 0.18), transparent 60%);
  color: rgba(191, 237, 255, 0.9);
}

/* Preview form */

.preview-form {
  margin: 0;
  border-radius: 14px;
  border: 1px dashed rgba(158, 214, 255, 0.55);
  padding: 18px;
  display: flex;
  align-items: center;
  justify-content: center;
  min-height: 88px;
  background-image: linear-gradient(
      120deg,
      rgba(158, 214, 255, 0.08),
      transparent 36%,
      transparent 64%,
      rgba(78, 230, 183, 0.08)
    ),
    repeating-linear-gradient(135deg, rgba(12, 24, 40, 0.9), rgba(12, 24, 40, 0.9) 1px, transparent 1px, transparent 6px);
  background-color: rgba(1, 7, 18, 0.96);
}

/* Submit button */

.submit-button {
  border-radius: 999px;
  border: 1px solid rgba(78, 230, 183, 0.9);
  padding: 10px 28px;
  font-size: 13px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  font-weight: 500;
  background: radial-gradient(circle at 0 0, rgba(78, 230, 183, 0.5), rgba(5, 10, 18, 0.9));
  color: #051510;
  box-shadow:
    0 18px 40px rgba(0, 0, 0, 0.95),
    0 0 0 1px rgba(1, 3, 8, 0.8) inset;
  cursor: pointer;
  display: inline-flex;
  align-items: center;
  gap: 10px;
  position: relative;
  overflow: hidden;
  transition:
    transform var(--transition-fast),
    box-shadow var(--transition-fast),
    background var(--transition-fast),
    border-color var(--transition-fast),
    color var(--transition-fast);
}

.submit-button::before {
  content: "";
  position: absolute;
  inset: 0;
  background: linear-gradient(120deg, rgba(255, 255, 255, 0), rgba(255, 255, 255, 0.5), rgba(255, 255, 255, 0));
  transform: translateX(-120%);
  opacity: 0.0;
  pointer-events: none;
}

.submit-button:hover {
  transform: translateY(-1px) translateZ(0);
  box-shadow:
    0 26px 70px rgba(0, 0, 0, 0.95),
    0 0 22px rgba(78, 230, 183, 0.65);
  border-color: var(--accent-strong);
  color: #020a05;
}

.submit-button:active {
  transform: translateY(0) scale(0.99);
  box-shadow: 0 18px 40px rgba(0, 0, 0, 0.95);
}

/* Status lights */

.status-lights {
  display: flex;
  align-items: center;
  justify-content: flex-end;
  gap: 6px;
}

.light {
  width: 14px;
  height: 14px;
  border-radius: 999px;
  border: 1px solid rgba(255, 255, 255, 0.2);
  background: radial-gradient(circle at 30% 30%, #1b2438, #050a15);
  box-shadow: 0 0 0 1px rgba(1, 3, 8, 0.8);
  opacity: 0.35;
  transform: scale(0.95);
  transition:
    opacity var(--transition-fast),
    transform var(--transition-fast),
    box-shadow var(--transition-fast),
    border-color var(--transition-fast),
    background var(--transition-fast);
}

.light--idle[data-active="true"] {
  opacity: 0.85;
  border-color: rgba(158, 214, 255, 0.9);
  background: radial-gradient(circle at 30% 30%, #aed8ff, #1b3558);
  box-shadow: 0 0 18px rgba(158, 214, 255, 0.9);
  transform: scale(1);
}

.light--sending[data-active="true"] {
  opacity: 1;
  border-color: rgba(255, 217, 111, 0.9);
  background: radial-gradient(circle at 30% 30%, #ffeaa0, #9a6c1a);
  box-shadow: 0 0 18px rgba(255, 217, 111, 0.9);
  transform: scale(1.05);
}

.light--success[data-active="true"] {
  opacity: 1;
  border-color: rgba(78, 230, 183, 0.9);
  background: radial-gradient(circle at 30% 30%, #b0ffe0, #14724b);
  box-shadow: 0 0 18px rgba(78, 230, 183, 0.9);
  transform: scale(1.05);
}

.light--error[data-active="true"] {
  opacity: 1;
  border-color: rgba(255, 102, 124, 0.9);
  background: radial-gradient(circle at 30% 30%, #ffc0cc, #872334);
  box-shadow: 0 0 18px rgba(255, 102, 124, 0.9);
  transform: scale(1.05);
}

/* Form viewport state visuals */

.form-viewport[data-state="sending"] {
  border-color: rgba(255, 217, 111, 0.8);
  box-shadow:
    0 26px 80px rgba(0, 0, 0, 0.9),
    0 0 32px rgba(255, 217, 111, 0.4);
}

.form-viewport[data-state="success"] {
  border-color: rgba(78, 230, 183, 0.8);
  box-shadow:
    0 26px 80px rgba(0, 0, 0, 0.9),
    0 0 32px rgba(78, 230, 183, 0.4);
}

.form-viewport[data-state="error"] {
  border-color: rgba(255, 102, 124, 0.7);
  box-shadow:
    0 26px 80px rgba(0, 0, 0, 0.9),
    0 0 32px rgba(255, 102, 124, 0.35);
}

/* Responsive */

@media (max-width: 840px) {
  .preview-frame {
    padding: 18px 16px 18px;
  }

  .preview-title {
    font-size: 26px;
  }

  .preview-body {
    grid-template-columns: minmax(0, 1fr);
  }
}

@media (max-width: 640px) {
  .viewport {
    padding: 10px;
  }

  .preview-frame {
    border-radius: 20px;
  }

  .preview-body {
    margin-top: 6px;
  }

  .preview-form {
    padding: 14px;
  }

  .submit-button {
    width: 100%;
    justify-content: center;
  }
}
```
```html
/home/project/preview.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Form Preview</title>
  <link rel="stylesheet" href="preview.css">
  <script type="module" src="preview.js"></script>
</head>
<body>
  <main class="viewport">
    <section class="preview-frame">
      <header class="preview-header">
        <div class="preview-badge">Preview channel</div>
        <h1 class="preview-title">Submit capsule</h1>
        <p class="preview-subtitle">
          The form below is wired to a mock <code>/submit</code> endpoint.
          Hit “Submit” to watch the transport animation.
        </p>
      </header>

      <div class="preview-body">
        <div class="aside-copy">
          <p class="aside-label">Transmission log</p>
          <div class="log-window" data-log>
            <div class="log-line log-line--muted">Awaiting payload…</div>
          </div>
        </div>

        <div class="form-viewport" data-state="idle">
          <div class="form-shell">
            <div class="shell-header">
              <span class="shell-label">/submit</span>
              <span class="shell-meta" data-status-pill>idle</span>
            </div>
            <form class="preview-form" action="submit" method="post">
              <button class="submit-button" type="submit">Submit</button>
            </form>
          </div>

          <div class="status-lights">
            <span class="light light--idle"></span>
            <span class="light light--sending"></span>
            <span class="light light--success"></span>
            <span class="light light--error"></span>
          </div>
        </div>
      </div>
    </section>
  </main>
</body>
</html>
```
```javascript
/home/project/preview.js
const form = document.querySelector(".preview-form");
const viewport = document.querySelector(".form-viewport");
const statusPill = document.querySelector("[data-status-pill]");
const logWindow = document.querySelector("[data-log]");
const lights = {
  idle: document.querySelector(".light--idle"),
  sending: document.querySelector(".light--sending"),
  success: document.querySelector(".light--success"),
  error: document.querySelector(".light--error")
};

const setLightState = state => {
  Object.entries(lights).forEach(([key, el]) => {
    if (!el) return;
    if (key === state) {
      el.setAttribute("data-active", "true");
    } else {
      el.removeAttribute("data-active");
    }
  });
};

const pushLog = message => {
  if (!logWindow) return;
  const line = document.createElement("div");
  line.className = "log-line";
  const time = new Date().toISOString().split("T")[1].replace("Z", "");
  line.textContent = `[${time}] ${message}`;
  logWindow.appendChild(line);
  logWindow.scrollTop = logWindow.scrollHeight;
};

const setState = state => {
  if (!viewport || !statusPill) return;
  viewport.setAttribute("data-state", state);
  statusPill.textContent = state;
  switch (state) {
    case "idle":
      statusPill.style.borderColor = "rgba(158,214,255,0.5)";
      setLightState("idle");
      break;
    case "sending":
      statusPill.style.borderColor = "rgba(255,217,111,0.8)";
      setLightState("sending");
      break;
    case "success":
      statusPill.style.borderColor = "rgba(78,230,183,0.8)";
      setLightState("success");
      break;
    case "error":
      statusPill.style.borderColor = "rgba(255,102,124,0.85)";
      setLightState("error");
      break;
  }
};

if (form) {
  form.addEventListener("submit", event => {
    event.preventDefault();
    setState("sending");
    pushLog("Dispatching payload to /submit …");

    const shimmer = form.querySelector(".submit-button");
    if (shimmer) {
      shimmer.style.setProperty("--running", "true");
      shimmer.style.animation = "none";
      // Trigger reflow
      void shimmer.offsetWidth;
      shimmer.style.animation = "buttonSweep 900ms cubic-bezier(0.33, 1, 0.68, 1)";
    }

    setTimeout(() => {
      const succeed = Math.random() > 0.18;
      if (succeed) {
        setState("success");
        pushLog("Payload accepted (200 OK). Channel stable.");
      } else {
        setState("error");
        pushLog("Transmission failed (503). Please retry.");
      }
      setTimeout(() => {
        setState("idle");
      }, 2000);
    }, 900);
  });
}

// Inject sweep animation if button exists
const style = document.createElement("style");
style.textContent = `
@keyframes buttonSweep {
  0% {
    transform: translateY(-1px);
    box-shadow:
      0 26px 70px rgba(0, 0, 0, 0.95),
      0 0 22px rgba(78, 230, 183, 0.65);
  }
  10% {
    transform: translateY(-1px);
  }
  40% {
    transform: translateY(-1px);
  }
  100% {
    transform: translateY(-1px);
  }
}
.submit-button::before {
  animation: sweep 900ms cubic-bezier(0.33, 1, 0.68, 1);
}
@keyframes sweep {
  0% {
    transform: translateX(-120%);
    opacity: 0.0;
  }
  10% {
    opacity: 0.75;
  }
  80% {
    transform: translateX(120%);
    opacity: 0.0;
  }
  100% {
    transform: translateX(120%);
    opacity: 0.0;
  }
}
`;
document.head.appendChild(style);
```
