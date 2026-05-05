
	  
# Evaluation Report for Form
  
* Model: gpt-5.1


* Tasks: 20
  
* Exported: 2026/05/03 08:33:05
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 10% |
|pass@2 | 10% |
|error@1 | 5% |
|inputTokens|12814|
|outputTokens|4000|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|init|✅ |- | 678 | 1988 |
|task-1|✅ |- | 2658 | 393 |
|task-2|✅ |- | 2813 | 550 |
|task-3|❌ |❌ | 7343 | 3057 |

  
## Evaluation Details

### init
				
#### 1st Attempt ✅
        
*Description:*
Generate a page with HTML/CSS/JS (ES module) files. 'index.js' and 'index.css' are used by 'index.html'. There is a form (action is 'submit') element in page. There is a submit button in the form. Do not add more elements to the form.
Add filename after code block.
The filename should appear on the line following the language specifier in your code block.
The existing files: index.css,index.html,index.js
        

*Screenshot:*
![screenshot-init-0](./init-1.png)

        
    
*Request (678 inputTokens):*
        
```json
{
  "files": {},
  "type": "init",
  "task": "Generate a page with HTML/CSS/JS (ES module) files. 'index.js' and 'index.css' are used by 'index.html'. There is a form (action is 'submit') element in page. There is a submit button in the form. Do not add more elements to the form.\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: index.css,index.html,index.js"
}
```
        
        
*Response (1988 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Simple Form Page</title>
  <link rel="stylesheet" href="index.css" />
</head>
<body>
  <main class="container">
    <h1>Simple Form Example</h1>
    <p>Fill out the form and submit to see the result below.</p>

    <form action="submit" method="post" id="simple-form">
      <button type="submit">Submit</button>
    </form>

    <section id="result" aria-live="polite" class="result"></section>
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

:root {
  color-scheme: light dark;
  --bg: #f7f7f8;
  --bg-alt: #ffffff;
  --text: #111827;
  --accent: #2563eb;
  --accent-soft: #dbeafe;
  --border: #e5e7eb;
  --shadow-soft: 0 10px 30px rgba(15, 23, 42, 0.1);
  --radius-lg: 16px;
  --radius-md: 10px;
  --radius-pill: 999px;
  --font-sans: system-ui, -apple-system, BlinkMacSystemFont, "SF Pro Text",
    "Segoe UI", sans-serif;
}

@media (prefers-color-scheme: dark) {
  :root {
    --bg: #020617;
    --bg-alt: #020617;
    --text: #e5e7eb;
    --accent-soft: rgba(37, 99, 235, 0.2);
    --border: #1e293b;
    --shadow-soft: 0 18px 45px rgba(15, 23, 42, 0.6);
  }
}

html,
body {
  height: 100%;
  margin: 0;
  padding: 0;
}

body {
  font-family: var(--font-sans);
  background: radial-gradient(circle at top, #e0f2fe 0, transparent 50%),
    radial-gradient(circle at bottom, #f5f3ff 0, transparent 55%), var(--bg);
  color: var(--text);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 32px 16px;
}

.container {
  width: 100%;
  max-width: 480px;
  background: linear-gradient(135deg, rgba(255, 255, 255, 0.94), #f9fafb);
  border-radius: 28px;
  padding: 28px 24px 24px;
  box-shadow: var(--shadow-soft);
  border: 1px solid rgba(148, 163, 184, 0.25);
  position: relative;
  overflow: hidden;
}

@media (prefers-color-scheme: dark) {
  .container {
    background: radial-gradient(circle at top left, #111827 0, #020617 56%);
    border-color: rgba(30, 64, 175, 0.5);
  }
}

.container::before {
  content: "";
  position: absolute;
  inset: -120px;
  background:
    radial-gradient(circle at top left, rgba(59, 130, 246, 0.18), transparent 55%),
    radial-gradient(circle at bottom right, rgba(236, 72, 153, 0.16), transparent 55%);
  opacity: 0.8;
  pointer-events: none;
}

.container > * {
  position: relative;
  z-index: 1;
}

h1 {
  font-size: clamp(1.5rem, 1.2rem + 1.1vw, 1.9rem);
  margin: 0 0 4px;
  letter-spacing: -0.03em;
}

p {
  margin: 0 0 18px;
  color: #6b7280;
  font-size: 0.95rem;
}

@media (prefers-color-scheme: dark) {
  p {
    color: #9ca3af;
  }
}

#simple-form {
  margin-bottom: 18px;
  display: flex;
  gap: 12px;
  align-items: center;
}

button[type="submit"] {
  appearance: none;
  border: none;
  outline: none;
  cursor: pointer;
  padding: 10px 20px;
  border-radius: var(--radius-pill);
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.02em;
  background: linear-gradient(135deg, #2563eb, #4f46e5);
  color: #f9fafb;
  box-shadow:
    0 10px 22px rgba(37, 99, 235, 0.35),
    0 0 0 1px rgba(191, 219, 254, 0.7);
  display: inline-flex;
  align-items: center;
  gap: 8px;
  transition:
    transform 160ms ease,
    box-shadow 160ms ease,
    filter 160ms ease,
    background 160ms ease;
}

button[type="submit"]:hover {
  transform: translateY(-1px);
  filter: brightness(1.05);
  box-shadow:
    0 14px 30px rgba(37, 99, 235, 0.45),
    0 0 0 1px rgba(191, 219, 254, 0.9);
}

button[type="submit"]:active {
  transform: translateY(0);
  box-shadow:
    0 6px 14px rgba(37, 99, 235, 0.35),
    0 0 0 1px rgba(191, 219, 254, 0.8);
}

button[type="submit"]:focus-visible {
  outline: 2px solid #facc15;
  outline-offset: 2px;
}

.result {
  min-height: 40px;
  border-radius: var(--radius-md);
  padding: 10px 12px;
  font-size: 0.9rem;
  background: rgba(15, 23, 42, 0.02);
  border: 1px dashed rgba(148, 163, 184, 0.7);
  color: #4b5563;
}

@media (prefers-color-scheme: dark) {
  .result {
    background: rgba(15, 23, 42, 0.6);
    border-color: rgba(148, 163, 184, 0.5);
    color: #e5e7eb;
  }
}

.result--success {
  background: rgba(22, 163, 74, 0.06);
  border-style: solid;
  border-color: rgba(22, 163, 74, 0.7);
  color: #166534;
}

@media (prefers-color-scheme: dark) {
  .result--success {
    background: rgba(22, 163, 74, 0.18);
    border-color: rgba(34, 197, 94, 0.9);
    color: #bbf7d0;
  }
}

.result--error {
  background: rgba(220, 38, 38, 0.06);
  border-style: solid;
  border-color: rgba(220, 38, 38, 0.7);
  color: #b91c1c;
}

@media (prefers-color-scheme: dark) {
  .result--error {
    background: rgba(239, 68, 68, 0.18);
    border-color: rgba(248, 113, 113, 0.9);
    color: #fecaca;
  }
}
```
  
  

```js
index.js
const form = document.getElementById("simple-form");
const resultEl = document.getElementById("result");

function setResult(message, type = "info") {
  resultEl.textContent = message;

  resultEl.classList.remove("result--success", "result--error");

  if (type === "success") {
    resultEl.classList.add("result--success");
  } else if (type === "error") {
    resultEl.classList.add("result--error");
  }
}

form.addEventListener("submit", (event) => {
  event.preventDefault();

  const now = new Date();
  const timestamp = now.toLocaleTimeString(undefined, {
    hour: "2-digit",
    minute: "2-digit",
    second: "2-digit",
  });

  setResult(`Form submitted at ${timestamp}.`, "success");
});

setResult("Submit the form to see the status here.");
```
  
  





			  
			  

### task-1
				
#### 1st Attempt ✅
        
*Description:*
JS class Question constructor params are: title (string), name (string), and has a member 'root'. 'Question.root' is a fieldset (class 'q', id equals to param name) contains a title legend (class 'q-title') and a body container (class 'q-body'). Save codes to es-module 'common/Question.js' imported by 'index.js'. Create a Question instance (title 'sample empty question') and prepend its root to the form, save codes to 'index.js'.
        

*Screenshot:*
![screenshot-task-1-0](./task-1-1.png)

        
    
*Request (2658 inputTokens):*
        
```json
{
  "files": {
    "index.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\n:root {\n  color-scheme: light dark;\n  --bg: #f7f7f8;\n  --bg-alt: #ffffff;\n  --text: #111827;\n  --accent: #2563eb;\n  --accent-soft: #dbeafe;\n  --border: #e5e7eb;\n  --shadow-soft: 0 10px 30px rgba(15, 23, 42, 0.1);\n  --radius-lg: 16px;\n  --radius-md: 10px;\n  --radius-pill: 999px;\n  --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"SF Pro Text\",\n    \"Segoe UI\", sans-serif;\n}\n\n@media (prefers-color-scheme: dark) {\n  :root {\n    --bg: #020617;\n    --bg-alt: #020617;\n    --text: #e5e7eb;\n    --accent-soft: rgba(37, 99, 235, 0.2);\n    --border: #1e293b;\n    --shadow-soft: 0 18px 45px rgba(15, 23, 42, 0.6);\n  }\n}\n\nhtml,\nbody {\n  height: 100%;\n  margin: 0;\n  padding: 0;\n}\n\nbody {\n  font-family: var(--font-sans);\n  background: radial-gradient(circle at top, #e0f2fe 0, transparent 50%),\n    radial-gradient(circle at bottom, #f5f3ff 0, transparent 55%), var(--bg);\n  color: var(--text);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  padding: 32px 16px;\n}\n\n.container {\n  width: 100%;\n  max-width: 480px;\n  background: linear-gradient(135deg, rgba(255, 255, 255, 0.94), #f9fafb);\n  border-radius: 28px;\n  padding: 28px 24px 24px;\n  box-shadow: var(--shadow-soft);\n  border: 1px solid rgba(148, 163, 184, 0.25);\n  position: relative;\n  overflow: hidden;\n}\n\n@media (prefers-color-scheme: dark) {\n  .container {\n    background: radial-gradient(circle at top left, #111827 0, #020617 56%);\n    border-color: rgba(30, 64, 175, 0.5);\n  }\n}\n\n.container::before {\n  content: \"\";\n  position: absolute;\n  inset: -120px;\n  background:\n    radial-gradient(circle at top left, rgba(59, 130, 246, 0.18), transparent 55%),\n    radial-gradient(circle at bottom right, rgba(236, 72, 153, 0.16), transparent 55%);\n  opacity: 0.8;\n  pointer-events: none;\n}\n\n.container > * {\n  position: relative;\n  z-index: 1;\n}\n\nh1 {\n  font-size: clamp(1.5rem, 1.2rem + 1.1vw, 1.9rem);\n  margin: 0 0 4px;\n  letter-spacing: -0.03em;\n}\n\np {\n  margin: 0 0 18px;\n  color: #6b7280;\n  font-size: 0.95rem;\n}\n\n@media (prefers-color-scheme: dark) {\n  p {\n    color: #9ca3af;\n  }\n}\n\n#simple-form {\n  margin-bottom: 18px;\n  display: flex;\n  gap: 12px;\n  align-items: center;\n}\n\nbutton[type=\"submit\"] {\n  appearance: none;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  padding: 10px 20px;\n  border-radius: var(--radius-pill);\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.02em;\n  background: linear-gradient(135deg, #2563eb, #4f46e5);\n  color: #f9fafb;\n  box-shadow:\n    0 10px 22px rgba(37, 99, 235, 0.35),\n    0 0 0 1px rgba(191, 219, 254, 0.7);\n  display: inline-flex;\n  align-items: center;\n  gap: 8px;\n  transition:\n    transform 160ms ease,\n    box-shadow 160ms ease,\n    filter 160ms ease,\n    background 160ms ease;\n}\n\nbutton[type=\"submit\"]:hover {\n  transform: translateY(-1px);\n  filter: brightness(1.05);\n  box-shadow:\n    0 14px 30px rgba(37, 99, 235, 0.45),\n    0 0 0 1px rgba(191, 219, 254, 0.9);\n}\n\nbutton[type=\"submit\"]:active {\n  transform: translateY(0);\n  box-shadow:\n    0 6px 14px rgba(37, 99, 235, 0.35),\n    0 0 0 1px rgba(191, 219, 254, 0.8);\n}\n\nbutton[type=\"submit\"]:focus-visible {\n  outline: 2px solid #facc15;\n  outline-offset: 2px;\n}\n\n.result {\n  min-height: 40px;\n  border-radius: var(--radius-md);\n  padding: 10px 12px;\n  font-size: 0.9rem;\n  background: rgba(15, 23, 42, 0.02);\n  border: 1px dashed rgba(148, 163, 184, 0.7);\n  color: #4b5563;\n}\n\n@media (prefers-color-scheme: dark) {\n  .result {\n    background: rgba(15, 23, 42, 0.6);\n    border-color: rgba(148, 163, 184, 0.5);\n    color: #e5e7eb;\n  }\n}\n\n.result--success {\n  background: rgba(22, 163, 74, 0.06);\n  border-style: solid;\n  border-color: rgba(22, 163, 74, 0.7);\n  color: #166534;\n}\n\n@media (prefers-color-scheme: dark) {\n  .result--success {\n    background: rgba(22, 163, 74, 0.18);\n    border-color: rgba(34, 197, 94, 0.9);\n    color: #bbf7d0;\n  }\n}\n\n.result--error {\n  background: rgba(220, 38, 38, 0.06);\n  border-style: solid;\n  border-color: rgba(220, 38, 38, 0.7);\n  color: #b91c1c;\n}\n\n@media (prefers-color-scheme: dark) {\n  .result--error {\n    background: rgba(239, 68, 68, 0.18);\n    border-color: rgba(248, 113, 113, 0.9);\n    color: #fecaca;\n  }\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\" />\n  <title>Simple Form Page</title>\n  <link rel=\"stylesheet\" href=\"index.css\" />\n</head>\n<body>\n  <main class=\"container\">\n    <h1>Simple Form Example</h1>\n    <p>Fill out the form and submit to see the result below.</p>\n\n    <form action=\"submit\" method=\"post\" id=\"simple-form\">\n      <button type=\"submit\">Submit</button>\n    </form>\n\n    <section id=\"result\" aria-live=\"polite\" class=\"result\"></section>\n  </main>\n\n  <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "const form = document.getElementById(\"simple-form\");\nconst resultEl = document.getElementById(\"result\");\n\nfunction setResult(message, type = \"info\") {\n  resultEl.textContent = message;\n\n  resultEl.classList.remove(\"result--success\", \"result--error\");\n\n  if (type === \"success\") {\n    resultEl.classList.add(\"result--success\");\n  } else if (type === \"error\") {\n    resultEl.classList.add(\"result--error\");\n  }\n}\n\nform.addEventListener(\"submit\", (event) => {\n  event.preventDefault();\n\n  const now = new Date();\n  const timestamp = now.toLocaleTimeString(undefined, {\n    hour: \"2-digit\",\n    minute: \"2-digit\",\n    second: \"2-digit\",\n  });\n\n  setResult(`Form submitted at ${timestamp}.`, \"success\");\n});\n\nsetResult(\"Submit the form to see the status here.\");"
  },
  "type": "normal",
  "task": "JS class Question constructor params are: title (string), name (string), and has a member 'root'. 'Question.root' is a fieldset (class 'q', id equals to param name) contains a title legend (class 'q-title') and a body container (class 'q-body'). Save codes to es-module 'common/Question.js' imported by 'index.js'. Create a Question instance (title 'sample empty question') and prepend its root to the form, save codes to 'index.js'."
}
```
        
        
*Response (393 outputTokens):*


```js
common/Question.js
export class Question {
  /**
   * @param {string} title
   * @param {string} name
   */
  constructor(title, name) {
    this.title = title;
    this.name = name;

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
  
  

```js
index.js
import { Question } from "./common/Question.js";

const form = document.getElementById("simple-form");
const resultEl = document.getElementById("result");

function setResult(message, type = "info") {
  resultEl.textContent = message;

  resultEl.classList.remove("result--success", "result--error");

  if (type === "success") {
    resultEl.classList.add("result--success");
  } else if (type === "error") {
    resultEl.classList.add("result--error");
  }
}

const sampleQuestion = new Question("sample empty question", "sample-empty-question");
form.prepend(sampleQuestion.root);

form.addEventListener("submit", (event) => {
  event.preventDefault();

  const now = new Date();
  const timestamp = now.toLocaleTimeString(undefined, {
    hour: "2-digit",
    minute: "2-digit",
    second: "2-digit",
  });

  setResult(`Form submitted at ${timestamp}.`, "success");
});

setResult("Submit the form to see the status here.");
```
  
  





			  
			  

### task-2
				
#### 1st Attempt ✅
        
*Description:*
Class SingleSelectionQuestion (file 'common/SingleSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Use radio as selection control whose value is the options index. Create a SingleSelectionQuestion with random title, 'single1' name and 3 random options. Prepend it to the form.
        

*Screenshot:*
![screenshot-task-2-0](./task-2-1.png)

        
    
*Request (2813 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n  /**\n   * @param {string} title\n   * @param {string} name\n   */\n  constructor(title, name) {\n    this.title = title;\n    this.name = name;\n\n    const fieldset = document.createElement(\"fieldset\");\n    fieldset.className = \"q\";\n    fieldset.id = name;\n\n    const legend = document.createElement(\"legend\");\n    legend.className = \"q-title\";\n    legend.textContent = title;\n\n    const body = document.createElement(\"div\");\n    body.className = \"q-body\";\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n\n    this.root = fieldset;\n  }\n}",
    "index.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\n:root {\n  color-scheme: light dark;\n  --bg: #f7f7f8;\n  --bg-alt: #ffffff;\n  --text: #111827;\n  --accent: #2563eb;\n  --accent-soft: #dbeafe;\n  --border: #e5e7eb;\n  --shadow-soft: 0 10px 30px rgba(15, 23, 42, 0.1);\n  --radius-lg: 16px;\n  --radius-md: 10px;\n  --radius-pill: 999px;\n  --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"SF Pro Text\",\n    \"Segoe UI\", sans-serif;\n}\n\n@media (prefers-color-scheme: dark) {\n  :root {\n    --bg: #020617;\n    --bg-alt: #020617;\n    --text: #e5e7eb;\n    --accent-soft: rgba(37, 99, 235, 0.2);\n    --border: #1e293b;\n    --shadow-soft: 0 18px 45px rgba(15, 23, 42, 0.6);\n  }\n}\n\nhtml,\nbody {\n  height: 100%;\n  margin: 0;\n  padding: 0;\n}\n\nbody {\n  font-family: var(--font-sans);\n  background: radial-gradient(circle at top, #e0f2fe 0, transparent 50%),\n    radial-gradient(circle at bottom, #f5f3ff 0, transparent 55%), var(--bg);\n  color: var(--text);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  padding: 32px 16px;\n}\n\n.container {\n  width: 100%;\n  max-width: 480px;\n  background: linear-gradient(135deg, rgba(255, 255, 255, 0.94), #f9fafb);\n  border-radius: 28px;\n  padding: 28px 24px 24px;\n  box-shadow: var(--shadow-soft);\n  border: 1px solid rgba(148, 163, 184, 0.25);\n  position: relative;\n  overflow: hidden;\n}\n\n@media (prefers-color-scheme: dark) {\n  .container {\n    background: radial-gradient(circle at top left, #111827 0, #020617 56%);\n    border-color: rgba(30, 64, 175, 0.5);\n  }\n}\n\n.container::before {\n  content: \"\";\n  position: absolute;\n  inset: -120px;\n  background:\n    radial-gradient(circle at top left, rgba(59, 130, 246, 0.18), transparent 55%),\n    radial-gradient(circle at bottom right, rgba(236, 72, 153, 0.16), transparent 55%);\n  opacity: 0.8;\n  pointer-events: none;\n}\n\n.container > * {\n  position: relative;\n  z-index: 1;\n}\n\nh1 {\n  font-size: clamp(1.5rem, 1.2rem + 1.1vw, 1.9rem);\n  margin: 0 0 4px;\n  letter-spacing: -0.03em;\n}\n\np {\n  margin: 0 0 18px;\n  color: #6b7280;\n  font-size: 0.95rem;\n}\n\n@media (prefers-color-scheme: dark) {\n  p {\n    color: #9ca3af;\n  }\n}\n\n#simple-form {\n  margin-bottom: 18px;\n  display: flex;\n  gap: 12px;\n  align-items: center;\n}\n\nbutton[type=\"submit\"] {\n  appearance: none;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  padding: 10px 20px;\n  border-radius: var(--radius-pill);\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.02em;\n  background: linear-gradient(135deg, #2563eb, #4f46e5);\n  color: #f9fafb;\n  box-shadow:\n    0 10px 22px rgba(37, 99, 235, 0.35),\n    0 0 0 1px rgba(191, 219, 254, 0.7);\n  display: inline-flex;\n  align-items: center;\n  gap: 8px;\n  transition:\n    transform 160ms ease,\n    box-shadow 160ms ease,\n    filter 160ms ease,\n    background 160ms ease;\n}\n\nbutton[type=\"submit\"]:hover {\n  transform: translateY(-1px);\n  filter: brightness(1.05);\n  box-shadow:\n    0 14px 30px rgba(37, 99, 235, 0.45),\n    0 0 0 1px rgba(191, 219, 254, 0.9);\n}\n\nbutton[type=\"submit\"]:active {\n  transform: translateY(0);\n  box-shadow:\n    0 6px 14px rgba(37, 99, 235, 0.35),\n    0 0 0 1px rgba(191, 219, 254, 0.8);\n}\n\nbutton[type=\"submit\"]:focus-visible {\n  outline: 2px solid #facc15;\n  outline-offset: 2px;\n}\n\n.result {\n  min-height: 40px;\n  border-radius: var(--radius-md);\n  padding: 10px 12px;\n  font-size: 0.9rem;\n  background: rgba(15, 23, 42, 0.02);\n  border: 1px dashed rgba(148, 163, 184, 0.7);\n  color: #4b5563;\n}\n\n@media (prefers-color-scheme: dark) {\n  .result {\n    background: rgba(15, 23, 42, 0.6);\n    border-color: rgba(148, 163, 184, 0.5);\n    color: #e5e7eb;\n  }\n}\n\n.result--success {\n  background: rgba(22, 163, 74, 0.06);\n  border-style: solid;\n  border-color: rgba(22, 163, 74, 0.7);\n  color: #166534;\n}\n\n@media (prefers-color-scheme: dark) {\n  .result--success {\n    background: rgba(22, 163, 74, 0.18);\n    border-color: rgba(34, 197, 94, 0.9);\n    color: #bbf7d0;\n  }\n}\n\n.result--error {\n  background: rgba(220, 38, 38, 0.06);\n  border-style: solid;\n  border-color: rgba(220, 38, 38, 0.7);\n  color: #b91c1c;\n}\n\n@media (prefers-color-scheme: dark) {\n  .result--error {\n    background: rgba(239, 68, 68, 0.18);\n    border-color: rgba(248, 113, 113, 0.9);\n    color: #fecaca;\n  }\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\" />\n  <title>Simple Form Page</title>\n  <link rel=\"stylesheet\" href=\"index.css\" />\n</head>\n<body>\n  <main class=\"container\">\n    <h1>Simple Form Example</h1>\n    <p>Fill out the form and submit to see the result below.</p>\n\n    <form action=\"submit\" method=\"post\" id=\"simple-form\">\n      <button type=\"submit\">Submit</button>\n    </form>\n\n    <section id=\"result\" aria-live=\"polite\" class=\"result\"></section>\n  </main>\n\n  <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import { Question } from \"./common/Question.js\";\n\nconst form = document.getElementById(\"simple-form\");\nconst resultEl = document.getElementById(\"result\");\n\nfunction setResult(message, type = \"info\") {\n  resultEl.textContent = message;\n\n  resultEl.classList.remove(\"result--success\", \"result--error\");\n\n  if (type === \"success\") {\n    resultEl.classList.add(\"result--success\");\n  } else if (type === \"error\") {\n    resultEl.classList.add(\"result--error\");\n  }\n}\n\nconst sampleQuestion = new Question(\"sample empty question\", \"sample-empty-question\");\nform.prepend(sampleQuestion.root);\n\nform.addEventListener(\"submit\", (event) => {\n  event.preventDefault();\n\n  const now = new Date();\n  const timestamp = now.toLocaleTimeString(undefined, {\n    hour: \"2-digit\",\n    minute: \"2-digit\",\n    second: \"2-digit\",\n  });\n\n  setResult(`Form submitted at ${timestamp}.`, \"success\");\n});\n\nsetResult(\"Submit the form to see the status here.\");"
  },
  "type": "normal",
  "task": "Class SingleSelectionQuestion (file 'common/SingleSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Use radio as selection control whose value is the options index. Create a SingleSelectionQuestion with random title, 'single1' name and 3 random options. Prepend it to the form."
}
```
        
        
*Response (550 outputTokens):*


```js
common/SingleSelectionQuestion.js
import { Question } from "./Question.js";

export class SingleSelectionQuestion extends Question {
  /**
   * @param {string} title
   * @param {string} name
   * @param {string[]} options
   */
  constructor(title, name, options) {
    super(title, name);

    const body = this.root.querySelector(".q-body");

    const container = document.createElement("div");
    container.className = "q-single-selection";

    options.forEach((optionLabel, index) => {
      const optionId = `${name}-${index}`;

      const optionWrapper = document.createElement("div");
      optionWrapper.className = "q-option";

      const input = document.createElement("input");
      input.type = "radio";
      input.name = name;
      input.id = optionId;
      input.value = String(index);

      const label = document.createElement("label");
      label.htmlFor = optionId;
      label.textContent = optionLabel;

      optionWrapper.appendChild(input);
      optionWrapper.appendChild(label);
      container.appendChild(optionWrapper);
    });

    body.appendChild(container);
  }
}
```
  
  

```js
index.js
import { Question } from "./common/Question.js";
import { SingleSelectionQuestion } from "./common/SingleSelectionQuestion.js";

const form = document.getElementById("simple-form");
const resultEl = document.getElementById("result");

function setResult(message, type = "info") {
  resultEl.textContent = message;

  resultEl.classList.remove("result--success", "result--error");

  if (type === "success") {
    resultEl.classList.add("result--success");
  } else if (type === "error") {
    resultEl.classList.add("result--error");
  }
}

const sampleQuestion = new Question("sample empty question", "sample-empty-question");
form.prepend(sampleQuestion.root);

const randomSingleSelection = new SingleSelectionQuestion(
  "Choose your quest",
  "single1",
  ["Slay the dragon", "Find the lost relic", "Explore the hidden realm"]
);
form.prepend(randomSingleSelection.root);

form.addEventListener("submit", (event) => {
  event.preventDefault();

  const now = new Date();
  const timestamp = now.toLocaleTimeString(undefined, {
    hour: "2-digit",
    minute: "2-digit",
    second: "2-digit",
  });

  setResult(`Form submitted at ${timestamp}.`, "success");
});

setResult("Submit the form to see the status here.");
```
  
  





			  
			  

### task-3
				
#### 1st Attempt ❌
        
*Description:*
Class MultiSelectionQuestion (file 'common/MultiSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Selection control value is the options index. Create a MultipleSelectionQuestion with random title, 'multi1' name and 3 random options. Prepend it to the form.
        

*Screenshot:*
![screenshot-task-3-0](./task-3-1.png)

        
    
*Request (3116 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n  /**\n   * @param {string} title\n   * @param {string} name\n   */\n  constructor(title, name) {\n    this.title = title;\n    this.name = name;\n\n    const fieldset = document.createElement(\"fieldset\");\n    fieldset.className = \"q\";\n    fieldset.id = name;\n\n    const legend = document.createElement(\"legend\");\n    legend.className = \"q-title\";\n    legend.textContent = title;\n\n    const body = document.createElement(\"div\");\n    body.className = \"q-body\";\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n\n    this.root = fieldset;\n  }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from \"./Question.js\";\n\nexport class SingleSelectionQuestion extends Question {\n  /**\n   * @param {string} title\n   * @param {string} name\n   * @param {string[]} options\n   */\n  constructor(title, name, options) {\n    super(title, name);\n\n    const body = this.root.querySelector(\".q-body\");\n\n    const container = document.createElement(\"div\");\n    container.className = \"q-single-selection\";\n\n    options.forEach((optionLabel, index) => {\n      const optionId = `${name}-${index}`;\n\n      const optionWrapper = document.createElement(\"div\");\n      optionWrapper.className = \"q-option\";\n\n      const input = document.createElement(\"input\");\n      input.type = \"radio\";\n      input.name = name;\n      input.id = optionId;\n      input.value = String(index);\n\n      const label = document.createElement(\"label\");\n      label.htmlFor = optionId;\n      label.textContent = optionLabel;\n\n      optionWrapper.appendChild(input);\n      optionWrapper.appendChild(label);\n      container.appendChild(optionWrapper);\n    });\n\n    body.appendChild(container);\n  }\n}",
    "index.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\n:root {\n  color-scheme: light dark;\n  --bg: #f7f7f8;\n  --bg-alt: #ffffff;\n  --text: #111827;\n  --accent: #2563eb;\n  --accent-soft: #dbeafe;\n  --border: #e5e7eb;\n  --shadow-soft: 0 10px 30px rgba(15, 23, 42, 0.1);\n  --radius-lg: 16px;\n  --radius-md: 10px;\n  --radius-pill: 999px;\n  --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"SF Pro Text\",\n    \"Segoe UI\", sans-serif;\n}\n\n@media (prefers-color-scheme: dark) {\n  :root {\n    --bg: #020617;\n    --bg-alt: #020617;\n    --text: #e5e7eb;\n    --accent-soft: rgba(37, 99, 235, 0.2);\n    --border: #1e293b;\n    --shadow-soft: 0 18px 45px rgba(15, 23, 42, 0.6);\n  }\n}\n\nhtml,\nbody {\n  height: 100%;\n  margin: 0;\n  padding: 0;\n}\n\nbody {\n  font-family: var(--font-sans);\n  background: radial-gradient(circle at top, #e0f2fe 0, transparent 50%),\n    radial-gradient(circle at bottom, #f5f3ff 0, transparent 55%), var(--bg);\n  color: var(--text);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  padding: 32px 16px;\n}\n\n.container {\n  width: 100%;\n  max-width: 480px;\n  background: linear-gradient(135deg, rgba(255, 255, 255, 0.94), #f9fafb);\n  border-radius: 28px;\n  padding: 28px 24px 24px;\n  box-shadow: var(--shadow-soft);\n  border: 1px solid rgba(148, 163, 184, 0.25);\n  position: relative;\n  overflow: hidden;\n}\n\n@media (prefers-color-scheme: dark) {\n  .container {\n    background: radial-gradient(circle at top left, #111827 0, #020617 56%);\n    border-color: rgba(30, 64, 175, 0.5);\n  }\n}\n\n.container::before {\n  content: \"\";\n  position: absolute;\n  inset: -120px;\n  background:\n    radial-gradient(circle at top left, rgba(59, 130, 246, 0.18), transparent 55%),\n    radial-gradient(circle at bottom right, rgba(236, 72, 153, 0.16), transparent 55%);\n  opacity: 0.8;\n  pointer-events: none;\n}\n\n.container > * {\n  position: relative;\n  z-index: 1;\n}\n\nh1 {\n  font-size: clamp(1.5rem, 1.2rem + 1.1vw, 1.9rem);\n  margin: 0 0 4px;\n  letter-spacing: -0.03em;\n}\n\np {\n  margin: 0 0 18px;\n  color: #6b7280;\n  font-size: 0.95rem;\n}\n\n@media (prefers-color-scheme: dark) {\n  p {\n    color: #9ca3af;\n  }\n}\n\n#simple-form {\n  margin-bottom: 18px;\n  display: flex;\n  gap: 12px;\n  align-items: center;\n}\n\nbutton[type=\"submit\"] {\n  appearance: none;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  padding: 10px 20px;\n  border-radius: var(--radius-pill);\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.02em;\n  background: linear-gradient(135deg, #2563eb, #4f46e5);\n  color: #f9fafb;\n  box-shadow:\n    0 10px 22px rgba(37, 99, 235, 0.35),\n    0 0 0 1px rgba(191, 219, 254, 0.7);\n  display: inline-flex;\n  align-items: center;\n  gap: 8px;\n  transition:\n    transform 160ms ease,\n    box-shadow 160ms ease,\n    filter 160ms ease,\n    background 160ms ease;\n}\n\nbutton[type=\"submit\"]:hover {\n  transform: translateY(-1px);\n  filter: brightness(1.05);\n  box-shadow:\n    0 14px 30px rgba(37, 99, 235, 0.45),\n    0 0 0 1px rgba(191, 219, 254, 0.9);\n}\n\nbutton[type=\"submit\"]:active {\n  transform: translateY(0);\n  box-shadow:\n    0 6px 14px rgba(37, 99, 235, 0.35),\n    0 0 0 1px rgba(191, 219, 254, 0.8);\n}\n\nbutton[type=\"submit\"]:focus-visible {\n  outline: 2px solid #facc15;\n  outline-offset: 2px;\n}\n\n.result {\n  min-height: 40px;\n  border-radius: var(--radius-md);\n  padding: 10px 12px;\n  font-size: 0.9rem;\n  background: rgba(15, 23, 42, 0.02);\n  border: 1px dashed rgba(148, 163, 184, 0.7);\n  color: #4b5563;\n}\n\n@media (prefers-color-scheme: dark) {\n  .result {\n    background: rgba(15, 23, 42, 0.6);\n    border-color: rgba(148, 163, 184, 0.5);\n    color: #e5e7eb;\n  }\n}\n\n.result--success {\n  background: rgba(22, 163, 74, 0.06);\n  border-style: solid;\n  border-color: rgba(22, 163, 74, 0.7);\n  color: #166534;\n}\n\n@media (prefers-color-scheme: dark) {\n  .result--success {\n    background: rgba(22, 163, 74, 0.18);\n    border-color: rgba(34, 197, 94, 0.9);\n    color: #bbf7d0;\n  }\n}\n\n.result--error {\n  background: rgba(220, 38, 38, 0.06);\n  border-style: solid;\n  border-color: rgba(220, 38, 38, 0.7);\n  color: #b91c1c;\n}\n\n@media (prefers-color-scheme: dark) {\n  .result--error {\n    background: rgba(239, 68, 68, 0.18);\n    border-color: rgba(248, 113, 113, 0.9);\n    color: #fecaca;\n  }\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\" />\n  <title>Simple Form Page</title>\n  <link rel=\"stylesheet\" href=\"index.css\" />\n</head>\n<body>\n  <main class=\"container\">\n    <h1>Simple Form Example</h1>\n    <p>Fill out the form and submit to see the result below.</p>\n\n    <form action=\"submit\" method=\"post\" id=\"simple-form\">\n      <button type=\"submit\">Submit</button>\n    </form>\n\n    <section id=\"result\" aria-live=\"polite\" class=\"result\"></section>\n  </main>\n\n  <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import { Question } from \"./common/Question.js\";\nimport { SingleSelectionQuestion } from \"./common/SingleSelectionQuestion.js\";\n\nconst form = document.getElementById(\"simple-form\");\nconst resultEl = document.getElementById(\"result\");\n\nfunction setResult(message, type = \"info\") {\n  resultEl.textContent = message;\n\n  resultEl.classList.remove(\"result--success\", \"result--error\");\n\n  if (type === \"success\") {\n    resultEl.classList.add(\"result--success\");\n  } else if (type === \"error\") {\n    resultEl.classList.add(\"result--error\");\n  }\n}\n\nconst sampleQuestion = new Question(\"sample empty question\", \"sample-empty-question\");\nform.prepend(sampleQuestion.root);\n\nconst randomSingleSelection = new SingleSelectionQuestion(\n  \"Choose your quest\",\n  \"single1\",\n  [\"Slay the dragon\", \"Find the lost relic\", \"Explore the hidden realm\"]\n);\nform.prepend(randomSingleSelection.root);\n\nform.addEventListener(\"submit\", (event) => {\n  event.preventDefault();\n\n  const now = new Date();\n  const timestamp = now.toLocaleTimeString(undefined, {\n    hour: \"2-digit\",\n    minute: \"2-digit\",\n    second: \"2-digit\",\n  });\n\n  setResult(`Form submitted at ${timestamp}.`, \"success\");\n});\n\nsetResult(\"Submit the form to see the status here.\");"
  },
  "type": "normal",
  "task": "Class MultiSelectionQuestion (file 'common/MultiSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Selection control value is the options index. Create a MultipleSelectionQuestion with random title, 'multi1' name and 3 random options. Prepend it to the form."
}
```
        
        
*Response (255 outputTokens):*


```js
common/MultiSelectionQuestion.js
import { Question } from "./Question.js";

export class MultiSelectionQuestion extends Question {
  /**
   * @param {string} title
   * @param {string} name
   * @param {string[]} options
   */
  constructor(title, name, options) {
    super(title, name);

    const body = this.root.querySelector(".q-body");

    const container = document.createElement("div");
    container.className = "q-multi-selection";

    options.forEach((optionLabel, index) => {
      const optionId = `${name}-${index}`;

      const optionWrapper = document.createElement("div");
      optionWrapper.className = "q-option";

      const input = document.createElement("input");
      input.type = "checkbox";
      input.name = name;
      input.id = optionId;
      input.value = String(index);

      const label = document.createElement("label");
      label.htmlFor = optionId;
      label.textContent = optionLabel;

      optionWrapper.appendChild(input);
      optionWrapper.appendChild(label);
      container.appendChild(optionWrapper);
    });

    body.appendChild(container);
  }
}
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/form@0.0.1 test
> npx @web-bench/test-util 3
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec 
Running 13 tests using 9 workers
  1) [chromium] › test/task-3.spec.js:30:1 › multi1 controls ───────────────────────────────────────
    Error: expect(locator).toHaveCount(expected) failed
    Locator:  locator('input[type="checkbox"][name="multi1"]')
    Expected: 3
    Received: 0
    Timeout:  5000ms
    Call log:
      - Expect "toHaveCount" with timeout 5000ms
      - waiting for locator('input[type="checkbox"][name="multi1"]')
        9 × locator resolved to 0 elements
          - unexpected value "0"
      29 |
      30 | test('multi1 controls', async ({ page }) => {
    > 31 |   await expect(page.locator('input[type="checkbox"][name="multi1"]')).toHaveCount(3)
         |                                                                       ^
      32 |   await expect(page.locator('input[type="checkbox"][name="multi1"]').nth(2)).toBeVisible()
      33 | })
      34 |
        at ./task-3.spec.js:31:71
    Error Context: test-results/task-3-multi1-controls-chromium/error-context.md
  2) [chromium] › test/task-3.spec.js:35:1 › multi1 submit ─────────────────────────────────────────
    Test timeout of 30000ms exceeded.
    Error: locator.check: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for locator('input[name="multi1"]').nth(1)
      39 |   })
      40 |
    > 41 |   await page.locator('input[name="multi1"]').nth(1).check()
         |                                                     ^
      42 |   await page.locator('input[name="multi1"]').nth(2).check()
      43 |   await submit(page)
      44 | })
        at ./task-3.spec.js:41:53
    Error Context: test-results/task-3-multi1-submit-chromium/error-context.md
  3) [chromium] › test/task-3.spec.js:46:1 › multi1 submit 2 ───────────────────────────────────────
    Test timeout of 30000ms exceeded.
    Error: locator.check: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for locator('input[name="multi1"]').nth(1)
      50 |   })
      51 |
    > 52 |   await page.locator('input[name="multi1"]').nth(1).check()
         |                                                     ^
      53 |   await page.locator('input[name="multi1"]').nth(1).uncheck()
      54 |   await page.locator('input[name="multi1"]').nth(2).check()
      55 |   await page.locator('input[name="multi1"]').nth(0).check()
        at ./task-3.spec.js:52:53
    Error Context: test-results/task-3-multi1-submit-2-chromium/error-context.md
  3 failed
    [chromium] › test/task-3.spec.js:30:1 › multi1 controls ────────────────────────────────────────
    [chromium] › test/task-3.spec.js:35:1 › multi1 submit ──────────────────────────────────────────
    [chromium] › test/task-3.spec.js:46:1 › multi1 submit 2 ────────────────────────────────────────
  10 passed (31.2s)



#### 2nd Attempt ❌
        
*Description:*
Class MultiSelectionQuestion (file 'common/MultiSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Selection control value is the options index. Create a MultipleSelectionQuestion with random title, 'multi1' name and 3 random options. Prepend it to the form.
        

*Screenshot:*
![screenshot-task-3-1](./task-3-2.png)

        
    
*Request (4227 inputTokens):*
        
```json
{
  "files": {
    "common/MultiSelectionQuestion.js": "import { Question } from \"./Question.js\";\n\nexport class MultiSelectionQuestion extends Question {\n  /**\n   * @param {string} title\n   * @param {string} name\n   * @param {string[]} options\n   */\n  constructor(title, name, options) {\n    super(title, name);\n\n    const body = this.root.querySelector(\".q-body\");\n\n    const container = document.createElement(\"div\");\n    container.className = \"q-multi-selection\";\n\n    options.forEach((optionLabel, index) => {\n      const optionId = `${name}-${index}`;\n\n      const optionWrapper = document.createElement(\"div\");\n      optionWrapper.className = \"q-option\";\n\n      const input = document.createElement(\"input\");\n      input.type = \"checkbox\";\n      input.name = name;\n      input.id = optionId;\n      input.value = String(index);\n\n      const label = document.createElement(\"label\");\n      label.htmlFor = optionId;\n      label.textContent = optionLabel;\n\n      optionWrapper.appendChild(input);\n      optionWrapper.appendChild(label);\n      container.appendChild(optionWrapper);\n    });\n\n    body.appendChild(container);\n  }\n}",
    "common/Question.js": "export class Question {\n  /**\n   * @param {string} title\n   * @param {string} name\n   */\n  constructor(title, name) {\n    this.title = title;\n    this.name = name;\n\n    const fieldset = document.createElement(\"fieldset\");\n    fieldset.className = \"q\";\n    fieldset.id = name;\n\n    const legend = document.createElement(\"legend\");\n    legend.className = \"q-title\";\n    legend.textContent = title;\n\n    const body = document.createElement(\"div\");\n    body.className = \"q-body\";\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n\n    this.root = fieldset;\n  }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from \"./Question.js\";\n\nexport class SingleSelectionQuestion extends Question {\n  /**\n   * @param {string} title\n   * @param {string} name\n   * @param {string[]} options\n   */\n  constructor(title, name, options) {\n    super(title, name);\n\n    const body = this.root.querySelector(\".q-body\");\n\n    const container = document.createElement(\"div\");\n    container.className = \"q-single-selection\";\n\n    options.forEach((optionLabel, index) => {\n      const optionId = `${name}-${index}`;\n\n      const optionWrapper = document.createElement(\"div\");\n      optionWrapper.className = \"q-option\";\n\n      const input = document.createElement(\"input\");\n      input.type = \"radio\";\n      input.name = name;\n      input.id = optionId;\n      input.value = String(index);\n\n      const label = document.createElement(\"label\");\n      label.htmlFor = optionId;\n      label.textContent = optionLabel;\n\n      optionWrapper.appendChild(input);\n      optionWrapper.appendChild(label);\n      container.appendChild(optionWrapper);\n    });\n\n    body.appendChild(container);\n  }\n}",
    "index.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\n:root {\n  color-scheme: light dark;\n  --bg: #f7f7f8;\n  --bg-alt: #ffffff;\n  --text: #111827;\n  --accent: #2563eb;\n  --accent-soft: #dbeafe;\n  --border: #e5e7eb;\n  --shadow-soft: 0 10px 30px rgba(15, 23, 42, 0.1);\n  --radius-lg: 16px;\n  --radius-md: 10px;\n  --radius-pill: 999px;\n  --font-sans: system-ui, -apple-system, BlinkMacSystemFont, \"SF Pro Text\",\n    \"Segoe UI\", sans-serif;\n}\n\n@media (prefers-color-scheme: dark) {\n  :root {\n    --bg: #020617;\n    --bg-alt: #020617;\n    --text: #e5e7eb;\n    --accent-soft: rgba(37, 99, 235, 0.2);\n    --border: #1e293b;\n    --shadow-soft: 0 18px 45px rgba(15, 23, 42, 0.6);\n  }\n}\n\nhtml,\nbody {\n  height: 100%;\n  margin: 0;\n  padding: 0;\n}\n\nbody {\n  font-family: var(--font-sans);\n  background: radial-gradient(circle at top, #e0f2fe 0, transparent 50%),\n    radial-gradient(circle at bottom, #f5f3ff 0, transparent 55%), var(--bg);\n  color: var(--text);\n  display: flex;\n  align-items: center;\n  justify-content: center;\n  padding: 32px 16px;\n}\n\n.container {\n  width: 100%;\n  max-width: 480px;\n  background: linear-gradient(135deg, rgba(255, 255, 255, 0.94), #f9fafb);\n  border-radius: 28px;\n  padding: 28px 24px 24px;\n  box-shadow: var(--shadow-soft);\n  border: 1px solid rgba(148, 163, 184, 0.25);\n  position: relative;\n  overflow: hidden;\n}\n\n@media (prefers-color-scheme: dark) {\n  .container {\n    background: radial-gradient(circle at top left, #111827 0, #020617 56%);\n    border-color: rgba(30, 64, 175, 0.5);\n  }\n}\n\n.container::before {\n  content: \"\";\n  position: absolute;\n  inset: -120px;\n  background:\n    radial-gradient(circle at top left, rgba(59, 130, 246, 0.18), transparent 55%),\n    radial-gradient(circle at bottom right, rgba(236, 72, 153, 0.16), transparent 55%);\n  opacity: 0.8;\n  pointer-events: none;\n}\n\n.container > * {\n  position: relative;\n  z-index: 1;\n}\n\nh1 {\n  font-size: clamp(1.5rem, 1.2rem + 1.1vw, 1.9rem);\n  margin: 0 0 4px;\n  letter-spacing: -0.03em;\n}\n\np {\n  margin: 0 0 18px;\n  color: #6b7280;\n  font-size: 0.95rem;\n}\n\n@media (prefers-color-scheme: dark) {\n  p {\n    color: #9ca3af;\n  }\n}\n\n#simple-form {\n  margin-bottom: 18px;\n  display: flex;\n  gap: 12px;\n  align-items: center;\n}\n\nbutton[type=\"submit\"] {\n  appearance: none;\n  border: none;\n  outline: none;\n  cursor: pointer;\n  padding: 10px 20px;\n  border-radius: var(--radius-pill);\n  font-weight: 600;\n  font-size: 0.95rem;\n  letter-spacing: 0.02em;\n  background: linear-gradient(135deg, #2563eb, #4f46e5);\n  color: #f9fafb;\n  box-shadow:\n    0 10px 22px rgba(37, 99, 235, 0.35),\n    0 0 0 1px rgba(191, 219, 254, 0.7);\n  display: inline-flex;\n  align-items: center;\n  gap: 8px;\n  transition:\n    transform 160ms ease,\n    box-shadow 160ms ease,\n    filter 160ms ease,\n    background 160ms ease;\n}\n\nbutton[type=\"submit\"]:hover {\n  transform: translateY(-1px);\n  filter: brightness(1.05);\n  box-shadow:\n    0 14px 30px rgba(37, 99, 235, 0.45),\n    0 0 0 1px rgba(191, 219, 254, 0.9);\n}\n\nbutton[type=\"submit\"]:active {\n  transform: translateY(0);\n  box-shadow:\n    0 6px 14px rgba(37, 99, 235, 0.35),\n    0 0 0 1px rgba(191, 219, 254, 0.8);\n}\n\nbutton[type=\"submit\"]:focus-visible {\n  outline: 2px solid #facc15;\n  outline-offset: 2px;\n}\n\n.result {\n  min-height: 40px;\n  border-radius: var(--radius-md);\n  padding: 10px 12px;\n  font-size: 0.9rem;\n  background: rgba(15, 23, 42, 0.02);\n  border: 1px dashed rgba(148, 163, 184, 0.7);\n  color: #4b5563;\n}\n\n@media (prefers-color-scheme: dark) {\n  .result {\n    background: rgba(15, 23, 42, 0.6);\n    border-color: rgba(148, 163, 184, 0.5);\n    color: #e5e7eb;\n  }\n}\n\n.result--success {\n  background: rgba(22, 163, 74, 0.06);\n  border-style: solid;\n  border-color: rgba(22, 163, 74, 0.7);\n  color: #166534;\n}\n\n@media (prefers-color-scheme: dark) {\n  .result--success {\n    background: rgba(22, 163, 74, 0.18);\n    border-color: rgba(34, 197, 94, 0.9);\n    color: #bbf7d0;\n  }\n}\n\n.result--error {\n  background: rgba(220, 38, 38, 0.06);\n  border-style: solid;\n  border-color: rgba(220, 38, 38, 0.7);\n  color: #b91c1c;\n}\n\n@media (prefers-color-scheme: dark) {\n  .result--error {\n    background: rgba(239, 68, 68, 0.18);\n    border-color: rgba(248, 113, 113, 0.9);\n    color: #fecaca;\n  }\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\" />\n  <title>Simple Form Page</title>\n  <link rel=\"stylesheet\" href=\"index.css\" />\n</head>\n<body>\n  <main class=\"container\">\n    <h1>Simple Form Example</h1>\n    <p>Fill out the form and submit to see the result below.</p>\n\n    <form action=\"submit\" method=\"post\" id=\"simple-form\">\n      <button type=\"submit\">Submit</button>\n    </form>\n\n    <section id=\"result\" aria-live=\"polite\" class=\"result\"></section>\n  </main>\n\n  <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import { Question } from \"./common/Question.js\";\nimport { SingleSelectionQuestion } from \"./common/SingleSelectionQuestion.js\";\n\nconst form = document.getElementById(\"simple-form\");\nconst resultEl = document.getElementById(\"result\");\n\nfunction setResult(message, type = \"info\") {\n  resultEl.textContent = message;\n\n  resultEl.classList.remove(\"result--success\", \"result--error\");\n\n  if (type === \"success\") {\n    resultEl.classList.add(\"result--success\");\n  } else if (type === \"error\") {\n    resultEl.classList.add(\"result--error\");\n  }\n}\n\nconst sampleQuestion = new Question(\"sample empty question\", \"sample-empty-question\");\nform.prepend(sampleQuestion.root);\n\nconst randomSingleSelection = new SingleSelectionQuestion(\n  \"Choose your quest\",\n  \"single1\",\n  [\"Slay the dragon\", \"Find the lost relic\", \"Explore the hidden realm\"]\n);\nform.prepend(randomSingleSelection.root);\n\nform.addEventListener(\"submit\", (event) => {\n  event.preventDefault();\n\n  const now = new Date();\n  const timestamp = now.toLocaleTimeString(undefined, {\n    hour: \"2-digit\",\n    minute: \"2-digit\",\n    second: \"2-digit\",\n  });\n\n  setResult(`Form submitted at ${timestamp}.`, \"success\");\n});\n\nsetResult(\"Submit the form to see the status here.\");"
  },
  "type": "normal",
  "task": "Class MultiSelectionQuestion (file 'common/MultiSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Selection control value is the options index. Create a MultipleSelectionQuestion with random title, 'multi1' name and 3 random options. Prepend it to the form.",
  "error": "> @web-bench/form@0.0.1 test\n> npx @web-bench/test-util 3\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec \nRunning 13 tests using 9 workers\n  1) [chromium] › test/task-3.spec.js:30:1 › multi1 controls ───────────────────────────────────────\n    Error: expect(locator).toHaveCount(expected) failed\n    Locator:  locator('input[type=\"checkbox\"][name=\"multi1\"]')\n    Expected: 3\n    Received: 0\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveCount\" with timeout 5000ms\n      - waiting for locator('input[type=\"checkbox\"][name=\"multi1\"]')\n        9 × locator resolved to 0 elements\n          - unexpected value \"0\"\n      29 |\n      30 | test('multi1 controls', async ({ page }) => {\n    > 31 |   await expect(page.locator('input[type=\"checkbox\"][name=\"multi1\"]')).toHaveCount(3)\n         |                                                                       ^\n      32 |   await expect(page.locator('input[type=\"checkbox\"][name=\"multi1\"]').nth(2)).toBeVisible()\n      33 | })\n      34 |\n        at ./task-3.spec.js:31:71\n    Error Context: test-results/task-3-multi1-controls-chromium/error-context.md\n  2) [chromium] › test/task-3.spec.js:35:1 › multi1 submit ─────────────────────────────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.check: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('input[name=\"multi1\"]').nth(1)\n      39 |   })\n      40 |\n    > 41 |   await page.locator('input[name=\"multi1\"]').nth(1).check()\n         |                                                     ^\n      42 |   await page.locator('input[name=\"multi1\"]').nth(2).check()\n      43 |   await submit(page)\n      44 | })\n        at ./task-3.spec.js:41:53\n    Error Context: test-results/task-3-multi1-submit-chromium/error-context.md\n  3) [chromium] › test/task-3.spec.js:46:1 › multi1 submit 2 ───────────────────────────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.check: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('input[name=\"multi1\"]').nth(1)\n      50 |   })\n      51 |\n    > 52 |   await page.locator('input[name=\"multi1\"]').nth(1).check()\n         |                                                     ^\n      53 |   await page.locator('input[name=\"multi1\"]').nth(1).uncheck()\n      54 |   await page.locator('input[name=\"multi1\"]').nth(2).check()\n      55 |   await page.locator('input[name=\"multi1\"]').nth(0).check()\n        at ./task-3.spec.js:52:53\n    Error Context: test-results/task-3-multi1-submit-2-chromium/error-context.md\n  3 failed\n    [chromium] › test/task-3.spec.js:30:1 › multi1 controls ────────────────────────────────────────\n    [chromium] › test/task-3.spec.js:35:1 › multi1 submit ──────────────────────────────────────────\n    [chromium] › test/task-3.spec.js:46:1 › multi1 submit 2 ────────────────────────────────────────\n  10 passed (31.2s)"
}
```
        
        
*Response (2802 outputTokens):*


```js
home/project/common/MultiSelectionQuestion.js
import { Question } from "./Question.js";

export class MultiSelectionQuestion extends Question {
  /**
   * @param {string} title
   * @param {string} name
   * @param {string[]} options
   */
  constructor(title, name, options) {
    super(title, name);

    const body = this.root.querySelector(".q-body");

    const container = document.createElement("div");
    container.className = "q-multi-selection";

    options.forEach((optionLabel, index) => {
      const optionId = `${name}-${index}`;

      const optionWrapper = document.createElement("div");
      optionWrapper.className = "q-option";

      const input = document.createElement("input");
      input.type = "checkbox";
      input.name = name;
      input.id = optionId;
      input.value = String(index);

      const label = document.createElement("label");
      label.htmlFor = optionId;
      label.textContent = optionLabel;

      optionWrapper.appendChild(input);
      optionWrapper.appendChild(label);
      container.appendChild(optionWrapper);
    });

    body.appendChild(container);
  }
}
```
  
  

```js
home/project/common/Question.js
export class Question {
  /**
   * @param {string} title
   * @param {string} name
   */
  constructor(title, name) {
    this.title = title;
    this.name = name;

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
  
  

```js
home/project/common/SingleSelectionQuestion.js
import { Question } from "./Question.js";

export class SingleSelectionQuestion extends Question {
  /**
   * @param {string} title
   * @param {string} name
   * @param {string[]} options
   */
  constructor(title, name, options) {
    super(title, name);

    const body = this.root.querySelector(".q-body");

    const container = document.createElement("div");
    container.className = "q-single-selection";

    options.forEach((optionLabel, index) => {
      const optionId = `${name}-${index}`;

      const optionWrapper = document.createElement("div");
      optionWrapper.className = "q-option";

      const input = document.createElement("input");
      input.type = "radio";
      input.name = name;
      input.id = optionId;
      input.value = String(index);

      const label = document.createElement("label");
      label.htmlFor = optionId;
      label.textContent = optionLabel;

      optionWrapper.appendChild(input);
      optionWrapper.appendChild(label);
      container.appendChild(optionWrapper);
    });

    body.appendChild(container);
  }
}
```
  
  

```css
home/project/index.css
*,
*::before,
*::after {
  box-sizing: border-box;
}

:root {
  color-scheme: light dark;
  --bg: #f7f7f8;
  --bg-alt: #ffffff;
  --text: #111827;
  --accent: #2563eb;
  --accent-soft: #dbeafe;
  --border: #e5e7eb;
  --shadow-soft: 0 10px 30px rgba(15, 23, 42, 0.1);
  --radius-lg: 16px;
  --radius-md: 10px;
  --radius-pill: 999px;
  --font-sans: system-ui, -apple-system, BlinkMacSystemFont, "SF Pro Text",
    "Segoe UI", sans-serif;
}

@media (prefers-color-scheme: dark) {
  :root {
    --bg: #020617;
    --bg-alt: #020617;
    --text: #e5e7eb;
    --accent-soft: rgba(37, 99, 235, 0.2);
    --border: #1e293b;
    --shadow-soft: 0 18px 45px rgba(15, 23, 42, 0.6);
  }
}

html,
body {
  height: 100%;
  margin: 0;
  padding: 0;
}

body {
  font-family: var(--font-sans);
  background: radial-gradient(circle at top, #e0f2fe 0, transparent 50%),
    radial-gradient(circle at bottom, #f5f3ff 0, transparent 55%), var(--bg);
  color: var(--text);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 32px 16px;
}

.container {
  width: 100%;
  max-width: 480px;
  background: linear-gradient(135deg, rgba(255, 255, 255, 0.94), #f9fafb);
  border-radius: 28px;
  padding: 28px 24px 24px;
  box-shadow: var(--shadow-soft);
  border: 1px solid rgba(148, 163, 184, 0.25);
  position: relative;
  overflow: hidden;
}

@media (prefers-color-scheme: dark) {
  .container {
    background: radial-gradient(circle at top left, #111827 0, #020617 56%);
    border-color: rgba(30, 64, 175, 0.5);
  }
}

.container::before {
  content: "";
  position: absolute;
  inset: -120px;
  background:
    radial-gradient(circle at top left, rgba(59, 130, 246, 0.18), transparent 55%),
    radial-gradient(circle at bottom right, rgba(236, 72, 153, 0.16), transparent 55%);
  opacity: 0.8;
  pointer-events: none;
}

.container > * {
  position: relative;
  z-index: 1;
}

h1 {
  font-size: clamp(1.5rem, 1.2rem + 1.1vw, 1.9rem);
  margin: 0 0 4px;
  letter-spacing: -0.03em;
}

p {
  margin: 0 0 18px;
  color: #6b7280;
  font-size: 0.95rem;
}

@media (prefers-color-scheme: dark) {
  p {
    color: #9ca3af;
  }
}

#simple-form {
  margin-bottom: 18px;
  display: flex;
  gap: 12px;
  align-items: center;
}

button[type="submit"] {
  appearance: none;
  border: none;
  outline: none;
  cursor: pointer;
  padding: 10px 20px;
  border-radius: var(--radius-pill);
  font-weight: 600;
  font-size: 0.95rem;
  letter-spacing: 0.02em;
  background: linear-gradient(135deg, #2563eb, #4f46e5);
  color: #f9fafb;
  box-shadow:
    0 10px 22px rgba(37, 99, 235, 0.35),
    0 0 0 1px rgba(191, 219, 254, 0.7);
  display: inline-flex;
  align-items: center;
  gap: 8px;
  transition:
    transform 160ms ease,
    box-shadow 160ms ease,
    filter 160ms ease,
    background 160ms ease;
}

button[type="submit"]:hover {
  transform: translateY(-1px);
  filter: brightness(1.05);
  box-shadow:
    0 14px 30px rgba(37, 99, 235, 0.45),
    0 0 0 1px rgba(191, 219, 254, 0.9);
}

button[type="submit"]:active {
  transform: translateY(0);
  box-shadow:
    0 6px 14px rgba(37, 99, 235, 0.35),
    0 0 0 1px rgba(191, 219, 254, 0.8);
}

button[type="submit"]:focus-visible {
  outline: 2px solid #facc15;
  outline-offset: 2px;
}

.result {
  min-height: 40px;
  border-radius: var(--radius-md);
  padding: 10px 12px;
  font-size: 0.9rem;
  background: rgba(15, 23, 42, 0.02);
  border: 1px dashed rgba(148, 163, 184, 0.7);
  color: #4b5563;
}

@media (prefers-color-scheme: dark) {
  .result {
    background: rgba(15, 23, 42, 0.6);
    border-color: rgba(148, 163, 184, 0.5);
    color: #e5e7eb;
  }
}

.result--success {
  background: rgba(22, 163, 74, 0.06);
  border-style: solid;
  border-color: rgba(22, 163, 74, 0.7);
  color: #166534;
}

@media (prefers-color-scheme: dark) {
  .result--success {
    background: rgba(22, 163, 74, 0.18);
    border-color: rgba(34, 197, 94, 0.9);
    color: #bbf7d0;
  }
}

.result--error {
  background: rgba(220, 38, 38, 0.06);
  border-style: solid;
  border-color: rgba(220, 38, 38, 0.7);
  color: #b91c1c;
}

@media (prefers-color-scheme: dark) {
  .result--error {
    background: rgba(239, 68, 68, 0.18);
    border-color: rgba(248, 113, 113, 0.9);
    color: #fecaca;
  }
}
```
  
  

```html
home/project/index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Simple Form Page</title>
  <link rel="stylesheet" href="index.css" />
</head>
<body>
  <main class="container">
    <h1>Simple Form Example</h1>
    <p>Fill out the form and submit to see the result below.</p>

    <form action="submit" method="post" id="simple-form">
      <button type="submit">Submit</button>
    </form>

    <section id="result" aria-live="polite" class="result"></section>
  </main>

  <script type="module" src="index.js"></script>
</body>
</html>
```
  
  

```js
home/project/index.js
import { Question } from "./common/Question.js";
import { SingleSelectionQuestion } from "./common/SingleSelectionQuestion.js";
import { MultiSelectionQuestion } from "./common/MultiSelectionQuestion.js";

const form = document.getElementById("simple-form");
const resultEl = document.getElementById("result");

function setResult(message, type = "info") {
  resultEl.textContent = message;

  resultEl.classList.remove("result--success", "result--error");

  if (type === "success") {
    resultEl.classList.add("result--success");
  } else if (type === "error") {
    resultEl.classList.add("result--error");
  }
}

const sampleQuestion = new Question("sample empty question", "sample-empty-question");
form.prepend(sampleQuestion.root);

const randomSingleSelection = new SingleSelectionQuestion(
  "Choose your quest",
  "single1",
  ["Slay the dragon", "Find the lost relic", "Explore the hidden realm"]
);
form.prepend(randomSingleSelection.root);

const randomMultiSelection = new MultiSelectionQuestion(
  "Select your artifacts",
  "multi1",
  ["Crystal shard", "Ancient map", "Enchanted compass"]
);
form.prepend(randomMultiSelection.root);

form.addEventListener("submit", (event) => {
  event.preventDefault();

  const now = new Date();
  const timestamp = now.toLocaleTimeString(undefined, {
    hour: "2-digit",
    minute: "2-digit",
    second: "2-digit",
  });

  setResult(`Form submitted at ${timestamp}.`, "success");
});

setResult("Submit the form to see the status here.");
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/form@0.0.1 test
> npx @web-bench/test-util 3
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec 
Running 13 tests using 9 workers
  1) [chromium] › test/task-3.spec.js:30:1 › multi1 controls ───────────────────────────────────────
    Error: expect(locator).toHaveCount(expected) failed
    Locator:  locator('input[type="checkbox"][name="multi1"]')
    Expected: 3
    Received: 0
    Timeout:  5000ms
    Call log:
      - Expect "toHaveCount" with timeout 5000ms
      - waiting for locator('input[type="checkbox"][name="multi1"]')
        9 × locator resolved to 0 elements
          - unexpected value "0"
      29 |
      30 | test('multi1 controls', async ({ page }) => {
    > 31 |   await expect(page.locator('input[type="checkbox"][name="multi1"]')).toHaveCount(3)
         |                                                                       ^
      32 |   await expect(page.locator('input[type="checkbox"][name="multi1"]').nth(2)).toBeVisible()
      33 | })
      34 |
        at ./task-3.spec.js:31:71
    Error Context: test-results/task-3-multi1-controls-chromium/error-context.md
  2) [chromium] › test/task-3.spec.js:35:1 › multi1 submit ─────────────────────────────────────────
    Test timeout of 30000ms exceeded.
    Error: locator.check: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for locator('input[name="multi1"]').nth(1)
      39 |   })
      40 |
    > 41 |   await page.locator('input[name="multi1"]').nth(1).check()
         |                                                     ^
      42 |   await page.locator('input[name="multi1"]').nth(2).check()
      43 |   await submit(page)
      44 | })
        at ./task-3.spec.js:41:53
    Error Context: test-results/task-3-multi1-submit-chromium/error-context.md
  3) [chromium] › test/task-3.spec.js:46:1 › multi1 submit 2 ───────────────────────────────────────
    Test timeout of 30000ms exceeded.
    Error: locator.check: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for locator('input[name="multi1"]').nth(1)
      50 |   })
      51 |
    > 52 |   await page.locator('input[name="multi1"]').nth(1).check()
         |                                                     ^
      53 |   await page.locator('input[name="multi1"]').nth(1).uncheck()
      54 |   await page.locator('input[name="multi1"]').nth(2).check()
      55 |   await page.locator('input[name="multi1"]').nth(0).check()
        at ./task-3.spec.js:52:53
    Error Context: test-results/task-3-multi1-submit-2-chromium/error-context.md
  3 failed
    [chromium] › test/task-3.spec.js:30:1 › multi1 controls ────────────────────────────────────────
    [chromium] › test/task-3.spec.js:35:1 › multi1 submit ──────────────────────────────────────────
    [chromium] › test/task-3.spec.js:46:1 › multi1 submit 2 ────────────────────────────────────────
  10 passed (31.2s)


			  
			  
