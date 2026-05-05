
	  
# Evaluation Report for Form
  
* Model: gpt-5.1


* Tasks: 20
  
* Exported: 2026/05/03 15:25:39
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 10% |
|pass@2 | 10% |
|error@1 | 5% |
|inputTokens|20092|
|outputTokens|2742|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|init|✅ |- | 3917 | 634 |
|task-1|✅ |- | 4543 | 252 |
|task-2|✅ |- | 4676 | 1042 |
|task-3|❌ |❌ | 10873 | 1448 |

  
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

        
    
*Request (3917 inputTokens):*
        
```json
{
  "files": {},
  "type": "init",
  "task": "Generate a page with HTML/CSS/JS (ES module) files. 'index.js' and 'index.css' are used by 'index.html'. There is a form (action is 'submit') element in page. There is a submit button in the form. Do not add more elements to the form.\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: index.css,index.html,index.js"
}
```
        
        
*Response (634 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Form Submit Page</title>
  <link rel="stylesheet" href="index.css">
</head>
<body>
  <main class="page">
    <h1>Simple Submit Form</h1>
    <form action="submit" method="post" id="simple-form">
      <button type="submit">Submit</button>
    </form>
    <section class="status" id="status"></section>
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

body {
  margin: 0;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
  background: #f5f7fb;
  color: #222;
}

.page {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 2rem;
}

h1 {
  margin: 0 0 1.5rem;
  font-size: 1.75rem;
  text-align: center;
}

form {
  margin-bottom: 1.5rem;
}

button[type="submit"] {
  padding: 0.6rem 1.4rem;
  font-size: 1rem;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  background: #2563eb;
  color: #fff;
  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.35);
  transition: transform 0.12s ease, box-shadow 0.12s ease, background 0.12s ease;
}

button[type="submit"]:hover {
  background: #1d4ed8;
  transform: translateY(-1px);
  box-shadow: 0 6px 16px rgba(37, 99, 235, 0.45);
}

button[type="submit"]:active {
  transform: translateY(0);
  box-shadow: 0 2px 6px rgba(15, 23, 42, 0.35);
}

.status {
  min-height: 1.25rem;
  font-size: 0.95rem;
  color: #334155;
}
```
  
  

```js
index.js
const form = document.getElementById('simple-form');
const statusEl = document.getElementById('status');

if (form && statusEl) {
  form.addEventListener('submit', (event) => {
    event.preventDefault();
    statusEl.textContent = 'Form submitted (intercepted by JavaScript).';
  });
}
```
  
  





			  
			  

### task-1
				
#### 1st Attempt ✅
        
*Description:*
JS class Question constructor params are: title (string), name (string), and has a member 'root'. 'Question.root' is a fieldset (class 'q', id equals to param name) contains a title legend (class 'q-title') and a body container (class 'q-body'). Save codes to es-module 'common/Question.js' imported by 'index.js'. Create a Question instance (title 'sample empty question') and prepend its root to the form, save codes to 'index.js'.
        

*Screenshot:*
![screenshot-task-1-0](./task-1-1.png)

        
    
*Request (4543 inputTokens):*
        
```json
{
  "files": {
    "index.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nbody {\n  margin: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n  background: #f5f7fb;\n  color: #222;\n}\n\n.page {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  justify-content: center;\n  padding: 2rem;\n}\n\nh1 {\n  margin: 0 0 1.5rem;\n  font-size: 1.75rem;\n  text-align: center;\n}\n\nform {\n  margin-bottom: 1.5rem;\n}\n\nbutton[type=\"submit\"] {\n  padding: 0.6rem 1.4rem;\n  font-size: 1rem;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  background: #2563eb;\n  color: #fff;\n  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.35);\n  transition: transform 0.12s ease, box-shadow 0.12s ease, background 0.12s ease;\n}\n\nbutton[type=\"submit\"]:hover {\n  background: #1d4ed8;\n  transform: translateY(-1px);\n  box-shadow: 0 6px 16px rgba(37, 99, 235, 0.45);\n}\n\nbutton[type=\"submit\"]:active {\n  transform: translateY(0);\n  box-shadow: 0 2px 6px rgba(15, 23, 42, 0.35);\n}\n\n.status {\n  min-height: 1.25rem;\n  font-size: 0.95rem;\n  color: #334155;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Form Submit Page</title>\n  <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n  <main class=\"page\">\n    <h1>Simple Submit Form</h1>\n    <form action=\"submit\" method=\"post\" id=\"simple-form\">\n      <button type=\"submit\">Submit</button>\n    </form>\n    <section class=\"status\" id=\"status\"></section>\n  </main>\n  <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "const form = document.getElementById('simple-form');\nconst statusEl = document.getElementById('status');\n\nif (form && statusEl) {\n  form.addEventListener('submit', (event) => {\n    event.preventDefault();\n    statusEl.textContent = 'Form submitted (intercepted by JavaScript).';\n  });\n}"
  },
  "type": "normal",
  "task": "JS class Question constructor params are: title (string), name (string), and has a member 'root'. 'Question.root' is a fieldset (class 'q', id equals to param name) contains a title legend (class 'q-title') and a body container (class 'q-body'). Save codes to es-module 'common/Question.js' imported by 'index.js'. Create a Question instance (title 'sample empty question') and prepend its root to the form, save codes to 'index.js'."
}
```
        
        
*Response (252 outputTokens):*


```js
index.js
import { Question } from './common/Question.js'

const form = document.getElementById('simple-form');
const statusEl = document.getElementById('status');

if (form) {
  const q = new Question('sample empty question', 'sample-empty-question');
  form.prepend(q.root);
}

if (form && statusEl) {
  form.addEventListener('submit', (event) => {
    event.preventDefault();
    statusEl.textContent = 'Form submitted (intercepted by JavaScript).';
  });
}
```
  
  

```js
common/Question.js
export class Question {
  constructor(title, name) {
    this.title = title;
    this.name = name;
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
  
  





			  
			  

### task-2
				
#### 1st Attempt ✅
        
*Description:*
Class SingleSelectionQuestion (file 'common/SingleSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Use radio as selection control whose value is the options index. Create a SingleSelectionQuestion with random title, 'single1' name and 3 random options. Prepend it to the form.
        

*Screenshot:*
![screenshot-task-2-0](./task-2-1.png)

        
    
*Request (4676 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n  constructor(title, name) {\n    this.title = title;\n    this.name = name;\n    this.root = document.createElement('fieldset');\n    this.root.className = 'q';\n    this.root.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    this.root.appendChild(legend);\n    this.root.appendChild(body);\n  }\n}",
    "index.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nbody {\n  margin: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n  background: #f5f7fb;\n  color: #222;\n}\n\n.page {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  justify-content: center;\n  padding: 2rem;\n}\n\nh1 {\n  margin: 0 0 1.5rem;\n  font-size: 1.75rem;\n  text-align: center;\n}\n\nform {\n  margin-bottom: 1.5rem;\n}\n\nbutton[type=\"submit\"] {\n  padding: 0.6rem 1.4rem;\n  font-size: 1rem;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  background: #2563eb;\n  color: #fff;\n  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.35);\n  transition: transform 0.12s ease, box-shadow 0.12s ease, background 0.12s ease;\n}\n\nbutton[type=\"submit\"]:hover {\n  background: #1d4ed8;\n  transform: translateY(-1px);\n  box-shadow: 0 6px 16px rgba(37, 99, 235, 0.45);\n}\n\nbutton[type=\"submit\"]:active {\n  transform: translateY(0);\n  box-shadow: 0 2px 6px rgba(15, 23, 42, 0.35);\n}\n\n.status {\n  min-height: 1.25rem;\n  font-size: 0.95rem;\n  color: #334155;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Form Submit Page</title>\n  <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n  <main class=\"page\">\n    <h1>Simple Submit Form</h1>\n    <form action=\"submit\" method=\"post\" id=\"simple-form\">\n      <button type=\"submit\">Submit</button>\n    </form>\n    <section class=\"status\" id=\"status\"></section>\n  </main>\n  <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import { Question } from './common/Question.js'\n\nconst form = document.getElementById('simple-form');\nconst statusEl = document.getElementById('status');\n\nif (form) {\n  const q = new Question('sample empty question', 'sample-empty-question');\n  form.prepend(q.root);\n}\n\nif (form && statusEl) {\n  form.addEventListener('submit', (event) => {\n    event.preventDefault();\n    statusEl.textContent = 'Form submitted (intercepted by JavaScript).';\n  });\n}"
  },
  "type": "normal",
  "task": "Class SingleSelectionQuestion (file 'common/SingleSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Use radio as selection control whose value is the options index. Create a SingleSelectionQuestion with random title, 'single1' name and 3 random options. Prepend it to the form."
}
```
        
        
*Response (1042 outputTokens):*


```js
common/Question.js
export class Question {
  constructor(title, name) {
    this.title = title;
    this.name = name;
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
common/SingleSelectionQuestion.js
import { Question } from './Question.js';

export class SingleSelectionQuestion extends Question {
  constructor(title, name, options) {
    super(title, name);

    const body = this.root.querySelector('.q-body');

    options.forEach((optionLabel, index) => {
      const id = `${name}-${index}`;

      const wrapper = document.createElement('div');
      wrapper.className = 'q-option';

      const input = document.createElement('input');
      input.type = 'radio';
      input.name = name;
      input.id = id;
      input.value = String(index);

      const label = document.createElement('label');
      label.htmlFor = id;
      label.textContent = optionLabel;

      wrapper.appendChild(input);
      wrapper.appendChild(label);

      body.appendChild(wrapper);
    });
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

body {
  margin: 0;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
  background: #f5f7fb;
  color: #222;
}

.page {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 2rem;
}

h1 {
  margin: 0 0 1.5rem;
  font-size: 1.75rem;
  text-align: center;
}

form {
  margin-bottom: 1.5rem;
}

button[type="submit"] {
  padding: 0.6rem 1.4rem;
  font-size: 1rem;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  background: #2563eb;
  color: #fff;
  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.35);
  transition: transform 0.12s ease, box-shadow 0.12s ease, background 0.12s ease;
}

button[type="submit"]:hover {
  background: #1d4ed8;
  transform: translateY(-1px);
  box-shadow: 0 6px 16px rgba(37, 99, 235, 0.45);
}

button[type="submit"]:active {
  transform: translateY(0);
  box-shadow: 0 2px 6px rgba(15, 23, 42, 0.35);
}

.status {
  min-height: 1.25rem;
  font-size: 0.95rem;
  color: #334155;
}
```
  
  

```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Form Submit Page</title>
  <link rel="stylesheet" href="index.css">
</head>
<body>
  <main class="page">
    <h1>Simple Submit Form</h1>
    <form action="submit" method="post" id="simple-form">
      <button type="submit">Submit</button>
    </form>
    <section class="status" id="status"></section>
  </main>
  <script type="module" src="index.js"></script>
</body>
</html>
```
  
  

```js
index.js
import { Question } from './common/Question.js'
import { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js'

const form = document.getElementById('simple-form');
const statusEl = document.getElementById('status');

if (form) {
  const q = new Question('sample empty question', 'sample-empty-question');
  const singleQ = new SingleSelectionQuestion(
    'Choose your adventure',
    'single1',
    ['Explore the forest', 'Sail the ocean', 'Climb the mountain']
  );
  form.prepend(singleQ.root);
  form.prepend(q.root);
}

if (form && statusEl) {
  form.addEventListener('submit', (event) => {
    event.preventDefault();
    statusEl.textContent = 'Form submitted (intercepted by JavaScript).';
  });
}
```
  
  





			  
			  

### task-3
				
#### 1st Attempt ❌
        
*Description:*
Class MultiSelectionQuestion (file 'common/MultiSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Selection control value is the options index. Create a MultipleSelectionQuestion with random title, 'multi1' name and 3 random options. Prepend it to the form.
        

*Screenshot:*
![screenshot-task-3-0](./task-3-1.png)

        
    
*Request (4914 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n  constructor(title, name) {\n    this.title = title;\n    this.name = name;\n    this.root = document.createElement('fieldset');\n    this.root.className = 'q';\n    this.root.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    this.root.appendChild(legend);\n    this.root.appendChild(body);\n  }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n  constructor(title, name, options) {\n    super(title, name);\n\n    const body = this.root.querySelector('.q-body');\n\n    options.forEach((optionLabel, index) => {\n      const id = `${name}-${index}`;\n\n      const wrapper = document.createElement('div');\n      wrapper.className = 'q-option';\n\n      const input = document.createElement('input');\n      input.type = 'radio';\n      input.name = name;\n      input.id = id;\n      input.value = String(index);\n\n      const label = document.createElement('label');\n      label.htmlFor = id;\n      label.textContent = optionLabel;\n\n      wrapper.appendChild(input);\n      wrapper.appendChild(label);\n\n      body.appendChild(wrapper);\n    });\n  }\n}",
    "index.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nbody {\n  margin: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n  background: #f5f7fb;\n  color: #222;\n}\n\n.page {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  justify-content: center;\n  padding: 2rem;\n}\n\nh1 {\n  margin: 0 0 1.5rem;\n  font-size: 1.75rem;\n  text-align: center;\n}\n\nform {\n  margin-bottom: 1.5rem;\n}\n\nbutton[type=\"submit\"] {\n  padding: 0.6rem 1.4rem;\n  font-size: 1rem;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  background: #2563eb;\n  color: #fff;\n  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.35);\n  transition: transform 0.12s ease, box-shadow 0.12s ease, background 0.12s ease;\n}\n\nbutton[type=\"submit\"]:hover {\n  background: #1d4ed8;\n  transform: translateY(-1px);\n  box-shadow: 0 6px 16px rgba(37, 99, 235, 0.45);\n}\n\nbutton[type=\"submit\"]:active {\n  transform: translateY(0);\n  box-shadow: 0 2px 6px rgba(15, 23, 42, 0.35);\n}\n\n.status {\n  min-height: 1.25rem;\n  font-size: 0.95rem;\n  color: #334155;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Form Submit Page</title>\n  <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n  <main class=\"page\">\n    <h1>Simple Submit Form</h1>\n    <form action=\"submit\" method=\"post\" id=\"simple-form\">\n      <button type=\"submit\">Submit</button>\n    </form>\n    <section class=\"status\" id=\"status\"></section>\n  </main>\n  <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import { Question } from './common/Question.js'\nimport { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js'\n\nconst form = document.getElementById('simple-form');\nconst statusEl = document.getElementById('status');\n\nif (form) {\n  const q = new Question('sample empty question', 'sample-empty-question');\n  const singleQ = new SingleSelectionQuestion(\n    'Choose your adventure',\n    'single1',\n    ['Explore the forest', 'Sail the ocean', 'Climb the mountain']\n  );\n  form.prepend(singleQ.root);\n  form.prepend(q.root);\n}\n\nif (form && statusEl) {\n  form.addEventListener('submit', (event) => {\n    event.preventDefault();\n    statusEl.textContent = 'Form submitted (intercepted by JavaScript).';\n  });\n}"
  },
  "type": "normal",
  "task": "Class MultiSelectionQuestion (file 'common/MultiSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Selection control value is the options index. Create a MultipleSelectionQuestion with random title, 'multi1' name and 3 random options. Prepend it to the form."
}
```
        
        
*Response (189 outputTokens):*


```js
common/MultiSelectionQuestion.js
import { Question } from './Question.js';

export class MultiSelectionQuestion extends Question {
  constructor(title, name, options) {
    super(title, name);

    const body = this.root.querySelector('.q-body');

    options.forEach((optionLabel, index) => {
      const id = `${name}-${index}`;

      const wrapper = document.createElement('div');
      wrapper.className = 'q-option';

      const input = document.createElement('input');
      input.type = 'checkbox';
      input.name = name;
      input.id = id;
      input.value = String(index);

      const label = document.createElement('label');
      label.htmlFor = id;
      label.textContent = optionLabel;

      wrapper.appendChild(input);
      wrapper.appendChild(label);

      body.appendChild(wrapper);
    });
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

        
    
*Request (5959 inputTokens):*
        
```json
{
  "files": {
    "common/MultiSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n  constructor(title, name, options) {\n    super(title, name);\n\n    const body = this.root.querySelector('.q-body');\n\n    options.forEach((optionLabel, index) => {\n      const id = `${name}-${index}`;\n\n      const wrapper = document.createElement('div');\n      wrapper.className = 'q-option';\n\n      const input = document.createElement('input');\n      input.type = 'checkbox';\n      input.name = name;\n      input.id = id;\n      input.value = String(index);\n\n      const label = document.createElement('label');\n      label.htmlFor = id;\n      label.textContent = optionLabel;\n\n      wrapper.appendChild(input);\n      wrapper.appendChild(label);\n\n      body.appendChild(wrapper);\n    });\n  }\n}",
    "common/Question.js": "export class Question {\n  constructor(title, name) {\n    this.title = title;\n    this.name = name;\n    this.root = document.createElement('fieldset');\n    this.root.className = 'q';\n    this.root.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    this.root.appendChild(legend);\n    this.root.appendChild(body);\n  }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n  constructor(title, name, options) {\n    super(title, name);\n\n    const body = this.root.querySelector('.q-body');\n\n    options.forEach((optionLabel, index) => {\n      const id = `${name}-${index}`;\n\n      const wrapper = document.createElement('div');\n      wrapper.className = 'q-option';\n\n      const input = document.createElement('input');\n      input.type = 'radio';\n      input.name = name;\n      input.id = id;\n      input.value = String(index);\n\n      const label = document.createElement('label');\n      label.htmlFor = id;\n      label.textContent = optionLabel;\n\n      wrapper.appendChild(input);\n      wrapper.appendChild(label);\n\n      body.appendChild(wrapper);\n    });\n  }\n}",
    "index.css": "*,\n*::before,\n*::after {\n  box-sizing: border-box;\n}\n\nbody {\n  margin: 0;\n  font-family: system-ui, -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif;\n  background: #f5f7fb;\n  color: #222;\n}\n\n.page {\n  min-height: 100vh;\n  display: flex;\n  flex-direction: column;\n  align-items: center;\n  justify-content: center;\n  padding: 2rem;\n}\n\nh1 {\n  margin: 0 0 1.5rem;\n  font-size: 1.75rem;\n  text-align: center;\n}\n\nform {\n  margin-bottom: 1.5rem;\n}\n\nbutton[type=\"submit\"] {\n  padding: 0.6rem 1.4rem;\n  font-size: 1rem;\n  border-radius: 999px;\n  border: none;\n  cursor: pointer;\n  background: #2563eb;\n  color: #fff;\n  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.35);\n  transition: transform 0.12s ease, box-shadow 0.12s ease, background 0.12s ease;\n}\n\nbutton[type=\"submit\"]:hover {\n  background: #1d4ed8;\n  transform: translateY(-1px);\n  box-shadow: 0 6px 16px rgba(37, 99, 235, 0.45);\n}\n\nbutton[type=\"submit\"]:active {\n  transform: translateY(0);\n  box-shadow: 0 2px 6px rgba(15, 23, 42, 0.35);\n}\n\n.status {\n  min-height: 1.25rem;\n  font-size: 0.95rem;\n  color: #334155;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Form Submit Page</title>\n  <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n  <main class=\"page\">\n    <h1>Simple Submit Form</h1>\n    <form action=\"submit\" method=\"post\" id=\"simple-form\">\n      <button type=\"submit\">Submit</button>\n    </form>\n    <section class=\"status\" id=\"status\"></section>\n  </main>\n  <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import { Question } from './common/Question.js'\nimport { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js'\n\nconst form = document.getElementById('simple-form');\nconst statusEl = document.getElementById('status');\n\nif (form) {\n  const q = new Question('sample empty question', 'sample-empty-question');\n  const singleQ = new SingleSelectionQuestion(\n    'Choose your adventure',\n    'single1',\n    ['Explore the forest', 'Sail the ocean', 'Climb the mountain']\n  );\n  form.prepend(singleQ.root);\n  form.prepend(q.root);\n}\n\nif (form && statusEl) {\n  form.addEventListener('submit', (event) => {\n    event.preventDefault();\n    statusEl.textContent = 'Form submitted (intercepted by JavaScript).';\n  });\n}"
  },
  "type": "normal",
  "task": "Class MultiSelectionQuestion (file 'common/MultiSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Selection control value is the options index. Create a MultipleSelectionQuestion with random title, 'multi1' name and 3 random options. Prepend it to the form.",
  "error": "> @web-bench/form@0.0.1 test\n> npx @web-bench/test-util 3\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec \nRunning 13 tests using 9 workers\n  1) [chromium] › test/task-3.spec.js:30:1 › multi1 controls ───────────────────────────────────────\n    Error: expect(locator).toHaveCount(expected) failed\n    Locator:  locator('input[type=\"checkbox\"][name=\"multi1\"]')\n    Expected: 3\n    Received: 0\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveCount\" with timeout 5000ms\n      - waiting for locator('input[type=\"checkbox\"][name=\"multi1\"]')\n        9 × locator resolved to 0 elements\n          - unexpected value \"0\"\n      29 |\n      30 | test('multi1 controls', async ({ page }) => {\n    > 31 |   await expect(page.locator('input[type=\"checkbox\"][name=\"multi1\"]')).toHaveCount(3)\n         |                                                                       ^\n      32 |   await expect(page.locator('input[type=\"checkbox\"][name=\"multi1\"]').nth(2)).toBeVisible()\n      33 | })\n      34 |\n        at ./task-3.spec.js:31:71\n    Error Context: test-results/task-3-multi1-controls-chromium/error-context.md\n  2) [chromium] › test/task-3.spec.js:35:1 › multi1 submit ─────────────────────────────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.check: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('input[name=\"multi1\"]').nth(1)\n      39 |   })\n      40 |\n    > 41 |   await page.locator('input[name=\"multi1\"]').nth(1).check()\n         |                                                     ^\n      42 |   await page.locator('input[name=\"multi1\"]').nth(2).check()\n      43 |   await submit(page)\n      44 | })\n        at ./task-3.spec.js:41:53\n    Error Context: test-results/task-3-multi1-submit-chromium/error-context.md\n  3) [chromium] › test/task-3.spec.js:46:1 › multi1 submit 2 ───────────────────────────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.check: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('input[name=\"multi1\"]').nth(1)\n      50 |   })\n      51 |\n    > 52 |   await page.locator('input[name=\"multi1\"]').nth(1).check()\n         |                                                     ^\n      53 |   await page.locator('input[name=\"multi1\"]').nth(1).uncheck()\n      54 |   await page.locator('input[name=\"multi1\"]').nth(2).check()\n      55 |   await page.locator('input[name=\"multi1\"]').nth(0).check()\n        at ./task-3.spec.js:52:53\n    Error Context: test-results/task-3-multi1-submit-2-chromium/error-context.md\n  3 failed\n    [chromium] › test/task-3.spec.js:30:1 › multi1 controls ────────────────────────────────────────\n    [chromium] › test/task-3.spec.js:35:1 › multi1 submit ──────────────────────────────────────────\n    [chromium] › test/task-3.spec.js:46:1 › multi1 submit 2 ────────────────────────────────────────\n  10 passed (31.2s)"
}
```
        
        
*Response (1259 outputTokens):*


```js
common/MultiSelectionQuestion.js
import { Question } from './Question.js';

export class MultiSelectionQuestion extends Question {
  constructor(title, name, options) {
    super(title, name);

    const body = this.root.querySelector('.q-body');

    options.forEach((optionLabel, index) => {
      const id = `${name}-${index}`;

      const wrapper = document.createElement('div');
      wrapper.className = 'q-option';

      const input = document.createElement('input');
      input.type = 'checkbox';
      input.name = name;
      input.id = id;
      input.value = String(index);

      const label = document.createElement('label');
      label.htmlFor = id;
      label.textContent = optionLabel;

      wrapper.appendChild(input);
      wrapper.appendChild(label);

      body.appendChild(wrapper);
    });
  }
}

/common/Question.js
export class Question {
  constructor(title, name) {
    this.title = title;
    this.name = name;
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

/common/SingleSelectionQuestion.js
import { Question } from './Question.js';

export class SingleSelectionQuestion extends Question {
  constructor(title, name, options) {
    super(title, name);

    const body = this.root.querySelector('.q-body');

    options.forEach((optionLabel, index) => {
      const id = `${name}-${index}`;

      const wrapper = document.createElement('div');
      wrapper.className = 'q-option';

      const input = document.createElement('input');
      input.type = 'radio';
      input.name = name;
      input.id = id;
      input.value = String(index);

      const label = document.createElement('label');
      label.htmlFor = id;
      label.textContent = optionLabel;

      wrapper.appendChild(input);
      wrapper.appendChild(label);

      body.appendChild(wrapper);
    });
  }
}

/index.css
*,
*::before,
*::after {
  box-sizing: border-box;
}

body {
  margin: 0;
  font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
  background: #f5f7fb;
  color: #222;
}

.page {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 2rem;
}

h1 {
  margin: 0 0 1.5rem;
  font-size: 1.75rem;
  text-align: center;
}

form {
  margin-bottom: 1.5rem;
}

button[type="submit"] {
  padding: 0.6rem 1.4rem;
  font-size: 1rem;
  border-radius: 999px;
  border: none;
  cursor: pointer;
  background: #2563eb;
  color: #fff;
  box-shadow: 0 4px 10px rgba(37, 99, 235, 0.35);
  transition: transform 0.12s ease, box-shadow 0.12s ease, background 0.12s ease;
}

button[type="submit"]:hover {
  background: #1d4ed8;
  transform: translateY(-1px);
  box-shadow: 0 6px 16px rgba(37, 99, 235, 0.45);
}

button[type="submit"]:active {
  transform: translateY(0);
  box-shadow: 0 2px 6px rgba(15, 23, 42, 0.35);
}

.status {
  min-height: 1.25rem;
  font-size: 0.95rem;
  color: #334155;
}

/index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Form Submit Page</title>
  <link rel="stylesheet" href="index.css">
</head>
<body>
  <main class="page">
    <h1>Simple Submit Form</h1>
    <form action="submit" method="post" id="simple-form">
      <button type="submit">Submit</button>
    </form>
    <section class="status" id="status"></section>
  </main>
  <script type="module" src="index.js"></script>
</body>
</html>

/index.js
import { Question } from './common/Question.js'
import { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js'
import { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js'

const form = document.getElementById('simple-form');
const statusEl = document.getElementById('status');

if (form) {
  const q = new Question('sample empty question', 'sample-empty-question');
  const singleQ = new SingleSelectionQuestion(
    'Choose your adventure',
    'single1',
    ['Explore the forest', 'Sail the ocean', 'Climb the mountain']
  );
  const multiQ = new MultiSelectionQuestion(
    'Pick your favorite snacks',
    'multi1',
    ['Spicy chips', 'Dark chocolate', 'Fresh berries']
  );
  form.prepend(multiQ.root);
  form.prepend(singleQ.root);
  form.prepend(q.root);
}

if (form && statusEl) {
  form.addEventListener('submit', (event) => {
    event.preventDefault();
    statusEl.textContent = 'Form submitted (intercepted by JavaScript).';
  });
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


			  
			  
