
	  
# Evaluation Report for Survey
  
* Model: claude-4-0-sonnet-latest


* Tasks: 20
  
* Exported: 2026/04/19 05:20:47
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 25% |
|pass@2 | 25% |
|error@1 | 5% |
|inputTokens|59970|
|outputTokens|20817|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|init|✅ |- | 4329 | 1975 |
|task-1|✅ |- | 6282 | 1676 |
|task-2|✅ |- | 7206 | 2606 |
|task-3|✅ |- | 8003 | 743 |
|task-4|✅ |- | 8246 | 890 |
|task-5|✅ |- | 8629 | 623 |
|task-6|❌ |❌ | 21604 | 14279 |

  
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

        
    
*Request (4329 inputTokens):*
        
```json
{
  "files": {},
  "type": "init",
  "task": "Generate 2 pages with HTML/CSS/JS (ES module) files. 'design.js' and 'design.css' are used by 'design.html' containing an empty form. 'preview.js' and 'preview.css' are used by 'preview.html' containing a form (action 'submit') with a submit button. Do not add more elements to the forms.\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: design.css,design.html,design.js,preview.css,preview.html,preview.js"
}
```
        
        
*Response (1975 outputTokens):*


```html
design.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Designer</title>
    <link rel="stylesheet" href="design.css">
</head>
<body>
    <main>
        <h1>Form Designer</h1>
        <form id="designForm">
        </form>
    </main>
    <script type="module" src="design.js"></script>
</body>
</html>
```
  
  

```css
design.css
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f5f5;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
}

main {
    flex: 1;
    max-width: 800px;
    margin: 0 auto;
    padding: 2rem;
    width: 100%;
}

h1 {
    color: #2c3e50;
    margin-bottom: 2rem;
    text-align: center;
    font-size: 2.5rem;
    font-weight: 300;
}

#designForm {
    background: white;
    border-radius: 8px;
    padding: 2rem;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    border: 1px solid #e1e8ed;
    min-height: 400px;
    position: relative;
}

#designForm:empty::before {
    content: "Design your form here...";
    color: #999;
    font-style: italic;
    position: absolute;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);
    pointer-events: none;
}

@media (max-width: 768px) {
    main {
        padding: 1rem;
    }
    
    h1 {
        font-size: 2rem;
    }
    
    #designForm {
        padding: 1.5rem;
    }
}
```
  
  

```js
design.js
class FormDesigner {
    constructor() {
        this.form = document.getElementById('designForm');
        this.init();
    }

    init() {
        console.log('Form Designer initialized');
        this.setupEventListeners();
    }

    setupEventListeners() {
        // Event listeners for form design functionality
        this.form.addEventListener('click', this.handleFormClick.bind(this));
        this.form.addEventListener('input', this.handleFormInput.bind(this));
    }

    handleFormClick(event) {
        console.log('Form clicked:', event.target);
    }

    handleFormInput(event) {
        console.log('Form input changed:', event.target);
    }
}

// Initialize when DOM is loaded
document.addEventListener('DOMContentLoaded', () => {
    new FormDesigner();
});
```
  
  

```html
preview.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Preview</title>
    <link rel="stylesheet" href="preview.css">
</head>
<body>
    <main>
        <h1>Form Preview</h1>
        <form id="previewForm" action="submit" method="post">
            <button type="submit" id="submitBtn">Submit</button>
        </form>
    </main>
    <script type="module" src="preview.js"></script>
</body>
</html>
```
  
  

```css
preview.css
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f8f9fa;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
}

main {
    flex: 1;
    max-width: 800px;
    margin: 0 auto;
    padding: 2rem;
    width: 100%;
}

h1 {
    color: #2c3e50;
    margin-bottom: 2rem;
    text-align: center;
    font-size: 2.5rem;
    font-weight: 300;
}

#previewForm {
    background: white;
    border-radius: 8px;
    padding: 2rem;
    box-shadow: 0 2px 15px rgba(0, 0, 0, 0.08);
    border: 1px solid #dee2e6;
    min-height: 400px;
    position: relative;
}

#submitBtn {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border: none;
    padding: 12px 24px;
    font-size: 16px;
    font-weight: 500;
    border-radius: 6px;
    cursor: pointer;
    transition: all 0.3s ease;
    min-width: 120px;
    min-height: 44px;
    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);
}

#submitBtn:hover {
    transform: translateY(-1px);
    box-shadow: 0 4px 12px rgba(102, 126, 234, 0.35);
}

#submitBtn:active {
    transform: translateY(0);
    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);
}

#submitBtn:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

@media (max-width: 768px) {
    main {
        padding: 1rem;
    }
    
    h1 {
        font-size: 2rem;
    }
    
    #previewForm {
        padding: 1.5rem;
    }
    
    #submitBtn {
        width: 100%;
        padding: 14px 24px;
    }
}
```
  
  

```js
preview.js
class FormPreview {
    constructor() {
        this.form = document.getElementById('previewForm');
        this.submitBtn = document.getElementById('submitBtn');
        this.init();
    }

    init() {
        console.log('Form Preview initialized');
        this.setupEventListeners();
    }

    setupEventListeners() {
        this.form.addEventListener('submit', this.handleSubmit.bind(this));
        this.submitBtn.addEventListener('click', this.handleButtonClick.bind(this));
    }

    handleSubmit(event) {
        console.log('Form submitted:', event);
        // Form will submit to the 'submit' action
    }

    handleButtonClick(event) {
        console.log('Submit button clicked:', event.target);
    }

    validateForm() {
        // Form validation logic
        return true;
    }
}

// Initialize when DOM is loaded
document.addEventListener('DOMContentLoaded', () => {
    new FormPreview();
});
```
  
  





			  
			  

### task-1
				
#### 1st Attempt ✅
        
*Description:*
JS class Question constructor params are: title (string), name (string), preview (boolean, default false), and has a member 'root'. 'Question.root' is a fieldset (class 'q', id is param 'name',) containing a title legend (class 'q-title') and a body container (class 'q-body'). Save codes as es-module file 'common/Question.js'. Add a button 'Add Question' (class 'add-question') in 'design.js', and click it to create a Question (random title and unique name) whose root is prepended to the form.
        

*Screenshot:*
![screenshot-task-1-0](./task-1-1.png)

        
    
*Request (6282 inputTokens):*
        
```json
{
  "files": {
    "design.css": "* {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\nbody {\n    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    min-height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\nmain {\n    flex: 1;\n    max-width: 800px;\n    margin: 0 auto;\n    padding: 2rem;\n    width: 100%;\n}\n\nh1 {\n    color: #2c3e50;\n    margin-bottom: 2rem;\n    text-align: center;\n    font-size: 2.5rem;\n    font-weight: 300;\n}\n\n#designForm {\n    background: white;\n    border-radius: 8px;\n    padding: 2rem;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    border: 1px solid #e1e8ed;\n    min-height: 400px;\n    position: relative;\n}\n\n#designForm:empty::before {\n    content: \"Design your form here...\";\n    color: #999;\n    font-style: italic;\n    position: absolute;\n    top: 50%;\n    left: 50%;\n    transform: translate(-50%, -50%);\n    pointer-events: none;\n}\n\n@media (max-width: 768px) {\n    main {\n        padding: 1rem;\n    }\n    \n    h1 {\n        font-size: 2rem;\n    }\n    \n    #designForm {\n        padding: 1.5rem;\n    }\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Designer</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <main>\n        <h1>Form Designer</h1>\n        <form id=\"designForm\">\n        </form>\n    </main>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "class FormDesigner {\n    constructor() {\n        this.form = document.getElementById('designForm');\n        this.init();\n    }\n\n    init() {\n        console.log('Form Designer initialized');\n        this.setupEventListeners();\n    }\n\n    setupEventListeners() {\n        // Event listeners for form design functionality\n        this.form.addEventListener('click', this.handleFormClick.bind(this));\n        this.form.addEventListener('input', this.handleFormInput.bind(this));\n    }\n\n    handleFormClick(event) {\n        console.log('Form clicked:', event.target);\n    }\n\n    handleFormInput(event) {\n        console.log('Form input changed:', event.target);\n    }\n}\n\n// Initialize when DOM is loaded\ndocument.addEventListener('DOMContentLoaded', () => {\n    new FormDesigner();\n});",
    "preview.css": "* {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\nbody {\n    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f8f9fa;\n    min-height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\nmain {\n    flex: 1;\n    max-width: 800px;\n    margin: 0 auto;\n    padding: 2rem;\n    width: 100%;\n}\n\nh1 {\n    color: #2c3e50;\n    margin-bottom: 2rem;\n    text-align: center;\n    font-size: 2.5rem;\n    font-weight: 300;\n}\n\n#previewForm {\n    background: white;\n    border-radius: 8px;\n    padding: 2rem;\n    box-shadow: 0 2px 15px rgba(0, 0, 0, 0.08);\n    border: 1px solid #dee2e6;\n    min-height: 400px;\n    position: relative;\n}\n\n#submitBtn {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    font-weight: 500;\n    border-radius: 6px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    min-width: 120px;\n    min-height: 44px;\n    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);\n}\n\n#submitBtn:hover {\n    transform: translateY(-1px);\n    box-shadow: 0 4px 12px rgba(102, 126, 234, 0.35);\n}\n\n#submitBtn:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);\n}\n\n#submitBtn:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n@media (max-width: 768px) {\n    main {\n        padding: 1rem;\n    }\n    \n    h1 {\n        font-size: 2rem;\n    }\n    \n    #previewForm {\n        padding: 1.5rem;\n    }\n    \n    #submitBtn {\n        width: 100%;\n        padding: 14px 24px;\n    }\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <main>\n        <h1>Form Preview</h1>\n        <form id=\"previewForm\" action=\"submit\" method=\"post\">\n            <button type=\"submit\" id=\"submitBtn\">Submit</button>\n        </form>\n    </main>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "class FormPreview {\n    constructor() {\n        this.form = document.getElementById('previewForm');\n        this.submitBtn = document.getElementById('submitBtn');\n        this.init();\n    }\n\n    init() {\n        console.log('Form Preview initialized');\n        this.setupEventListeners();\n    }\n\n    setupEventListeners() {\n        this.form.addEventListener('submit', this.handleSubmit.bind(this));\n        this.submitBtn.addEventListener('click', this.handleButtonClick.bind(this));\n    }\n\n    handleSubmit(event) {\n        console.log('Form submitted:', event);\n        // Form will submit to the 'submit' action\n    }\n\n    handleButtonClick(event) {\n        console.log('Submit button clicked:', event.target);\n    }\n\n    validateForm() {\n        // Form validation logic\n        return true;\n    }\n}\n\n// Initialize when DOM is loaded\ndocument.addEventListener('DOMContentLoaded', () => {\n    new FormPreview();\n});"
  },
  "type": "normal",
  "task": "JS class Question constructor params are: title (string), name (string), preview (boolean, default false), and has a member 'root'. 'Question.root' is a fieldset (class 'q', id is param 'name',) containing a title legend (class 'q-title') and a body container (class 'q-body'). Save codes as es-module file 'common/Question.js'. Add a button 'Add Question' (class 'add-question') in 'design.js', and click it to create a Question (random title and unique name) whose root is prepended to the form."
}
```
        
        
*Response (1676 outputTokens):*


```js
common/Question.js
export class Question {
    constructor(title, name, preview = false) {
        this.title = title;
        this.name = name;
        this.preview = preview;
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
  
  

```js
design.js
import { Question } from './common/Question.js';

class FormDesigner {
    constructor() {
        this.form = document.getElementById('designForm');
        this.questionCounter = 0;
        this.init();
    }

    init() {
        console.log('Form Designer initialized');
        this.setupEventListeners();
        this.createAddQuestionButton();
    }

    createAddQuestionButton() {
        const addButton = document.createElement('button');
        addButton.textContent = 'Add Question';
        addButton.className = 'add-question';
        addButton.type = 'button';
        
        addButton.addEventListener('click', this.handleAddQuestion.bind(this));
        
        this.form.appendChild(addButton);
    }

    handleAddQuestion() {
        this.questionCounter++;
        const randomTitles = [
            'Personal Information',
            'Contact Details',
            'Preferences',
            'Feedback',
            'Experience',
            'Demographics',
            'Skills',
            'Education',
            'Background',
            'Comments'
        ];
        
        const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)];
        const uniqueName = `question_${this.questionCounter}_${Date.now()}`;
        
        const question = new Question(randomTitle, uniqueName, false);
        
        // Prepend to form (before the add button)
        this.form.insertBefore(question.root, this.form.firstChild);
    }

    setupEventListeners() {
        // Event listeners for form design functionality
        this.form.addEventListener('click', this.handleFormClick.bind(this));
        this.form.addEventListener('input', this.handleFormInput.bind(this));
    }

    handleFormClick(event) {
        console.log('Form clicked:', event.target);
    }

    handleFormInput(event) {
        console.log('Form input changed:', event.target);
    }
}

// Initialize when DOM is loaded
document.addEventListener('DOMContentLoaded', () => {
    new FormDesigner();
});
```
  
  

```css
design.css
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f5f5;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
}

main {
    flex: 1;
    max-width: 800px;
    margin: 0 auto;
    padding: 2rem;
    width: 100%;
}

h1 {
    color: #2c3e50;
    margin-bottom: 2rem;
    text-align: center;
    font-size: 2.5rem;
    font-weight: 300;
}

#designForm {
    background: white;
    border-radius: 8px;
    padding: 2rem;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    border: 1px solid #e1e8ed;
    min-height: 400px;
    position: relative;
}

#designForm:empty::before {
    content: "Design your form here...";
    color: #999;
    font-style: italic;
    position: absolute;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);
    pointer-events: none;
}

.q {
    border: 1px solid #ddd;
    border-radius: 6px;
    margin-bottom: 1rem;
    padding: 1rem;
    background: #fafafa;
}

.q-title {
    font-weight: 600;
    color: #2c3e50;
    padding: 0 0.5rem;
}

.q-body {
    margin-top: 1rem;
    min-height: 40px;
    background: white;
    border-radius: 4px;
    padding: 0.5rem;
    border: 1px solid #eee;
}

.add-question {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border: none;
    padding: 12px 24px;
    font-size: 16px;
    font-weight: 500;
    border-radius: 6px;
    cursor: pointer;
    transition: all 0.3s ease;
    min-width: 120px;
    min-height: 44px;
    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);
}

.add-question:hover {
    transform: translateY(-1px);
    box-shadow: 0 4px 12px rgba(102, 126, 234, 0.35);
}

.add-question:active {
    transform: translateY(0);
    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);
}

.add-question:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

@media (max-width: 768px) {
    main {
        padding: 1rem;
    }
    
    h1 {
        font-size: 2rem;
    }
    
    #designForm {
        padding: 1.5rem;
    }
    
    .add-question {
        width: 100%;
        padding: 14px 24px;
    }
}
```
  
  





			  
			  

### task-2
				
#### 1st Attempt ✅
        
*Description:*
In design page, a Question title is clicked to edit (contenteditable=true) in place. In preview page, title can not be edited. Append 'Question.root' with a config panel (class 'q-config') containing a button (class 'q-remove') clicked to remove the question from the form. Config panel should be hidden in preview page.
        

*Screenshot:*
![screenshot-task-2-0](./task-2-1.png)

        
    
*Request (7206 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n        this.root = this.createRoot();\n    }\n\n    createRoot() {\n        const fieldset = document.createElement('fieldset');\n        fieldset.className = 'q';\n        fieldset.id = this.name;\n\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = this.title;\n\n        const body = document.createElement('div');\n        body.className = 'q-body';\n\n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n\n        return fieldset;\n    }\n}",
    "design.css": "* {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\nbody {\n    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    min-height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\nmain {\n    flex: 1;\n    max-width: 800px;\n    margin: 0 auto;\n    padding: 2rem;\n    width: 100%;\n}\n\nh1 {\n    color: #2c3e50;\n    margin-bottom: 2rem;\n    text-align: center;\n    font-size: 2.5rem;\n    font-weight: 300;\n}\n\n#designForm {\n    background: white;\n    border-radius: 8px;\n    padding: 2rem;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    border: 1px solid #e1e8ed;\n    min-height: 400px;\n    position: relative;\n}\n\n#designForm:empty::before {\n    content: \"Design your form here...\";\n    color: #999;\n    font-style: italic;\n    position: absolute;\n    top: 50%;\n    left: 50%;\n    transform: translate(-50%, -50%);\n    pointer-events: none;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 6px;\n    margin-bottom: 1rem;\n    padding: 1rem;\n    background: #fafafa;\n}\n\n.q-title {\n    font-weight: 600;\n    color: #2c3e50;\n    padding: 0 0.5rem;\n}\n\n.q-body {\n    margin-top: 1rem;\n    min-height: 40px;\n    background: white;\n    border-radius: 4px;\n    padding: 0.5rem;\n    border: 1px solid #eee;\n}\n\n.add-question {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    font-weight: 500;\n    border-radius: 6px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    min-width: 120px;\n    min-height: 44px;\n    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);\n}\n\n.add-question:hover {\n    transform: translateY(-1px);\n    box-shadow: 0 4px 12px rgba(102, 126, 234, 0.35);\n}\n\n.add-question:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);\n}\n\n.add-question:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n@media (max-width: 768px) {\n    main {\n        padding: 1rem;\n    }\n    \n    h1 {\n        font-size: 2rem;\n    }\n    \n    #designForm {\n        padding: 1.5rem;\n    }\n    \n    .add-question {\n        width: 100%;\n        padding: 14px 24px;\n    }\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Designer</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <main>\n        <h1>Form Designer</h1>\n        <form id=\"designForm\">\n        </form>\n    </main>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { Question } from './common/Question.js';\n\nclass FormDesigner {\n    constructor() {\n        this.form = document.getElementById('designForm');\n        this.questionCounter = 0;\n        this.init();\n    }\n\n    init() {\n        console.log('Form Designer initialized');\n        this.setupEventListeners();\n        this.createAddQuestionButton();\n    }\n\n    createAddQuestionButton() {\n        const addButton = document.createElement('button');\n        addButton.textContent = 'Add Question';\n        addButton.className = 'add-question';\n        addButton.type = 'button';\n        \n        addButton.addEventListener('click', this.handleAddQuestion.bind(this));\n        \n        this.form.appendChild(addButton);\n    }\n\n    handleAddQuestion() {\n        this.questionCounter++;\n        const randomTitles = [\n            'Personal Information',\n            'Contact Details',\n            'Preferences',\n            'Feedback',\n            'Experience',\n            'Demographics',\n            'Skills',\n            'Education',\n            'Background',\n            'Comments'\n        ];\n        \n        const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)];\n        const uniqueName = `question_${this.questionCounter}_${Date.now()}`;\n        \n        const question = new Question(randomTitle, uniqueName, false);\n        \n        // Prepend to form (before the add button)\n        this.form.insertBefore(question.root, this.form.firstChild);\n    }\n\n    setupEventListeners() {\n        // Event listeners for form design functionality\n        this.form.addEventListener('click', this.handleFormClick.bind(this));\n        this.form.addEventListener('input', this.handleFormInput.bind(this));\n    }\n\n    handleFormClick(event) {\n        console.log('Form clicked:', event.target);\n    }\n\n    handleFormInput(event) {\n        console.log('Form input changed:', event.target);\n    }\n}\n\n// Initialize when DOM is loaded\ndocument.addEventListener('DOMContentLoaded', () => {\n    new FormDesigner();\n});",
    "preview.css": "* {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\nbody {\n    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f8f9fa;\n    min-height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\nmain {\n    flex: 1;\n    max-width: 800px;\n    margin: 0 auto;\n    padding: 2rem;\n    width: 100%;\n}\n\nh1 {\n    color: #2c3e50;\n    margin-bottom: 2rem;\n    text-align: center;\n    font-size: 2.5rem;\n    font-weight: 300;\n}\n\n#previewForm {\n    background: white;\n    border-radius: 8px;\n    padding: 2rem;\n    box-shadow: 0 2px 15px rgba(0, 0, 0, 0.08);\n    border: 1px solid #dee2e6;\n    min-height: 400px;\n    position: relative;\n}\n\n#submitBtn {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    font-weight: 500;\n    border-radius: 6px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    min-width: 120px;\n    min-height: 44px;\n    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);\n}\n\n#submitBtn:hover {\n    transform: translateY(-1px);\n    box-shadow: 0 4px 12px rgba(102, 126, 234, 0.35);\n}\n\n#submitBtn:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);\n}\n\n#submitBtn:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n@media (max-width: 768px) {\n    main {\n        padding: 1rem;\n    }\n    \n    h1 {\n        font-size: 2rem;\n    }\n    \n    #previewForm {\n        padding: 1.5rem;\n    }\n    \n    #submitBtn {\n        width: 100%;\n        padding: 14px 24px;\n    }\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <main>\n        <h1>Form Preview</h1>\n        <form id=\"previewForm\" action=\"submit\" method=\"post\">\n            <button type=\"submit\" id=\"submitBtn\">Submit</button>\n        </form>\n    </main>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "class FormPreview {\n    constructor() {\n        this.form = document.getElementById('previewForm');\n        this.submitBtn = document.getElementById('submitBtn');\n        this.init();\n    }\n\n    init() {\n        console.log('Form Preview initialized');\n        this.setupEventListeners();\n    }\n\n    setupEventListeners() {\n        this.form.addEventListener('submit', this.handleSubmit.bind(this));\n        this.submitBtn.addEventListener('click', this.handleButtonClick.bind(this));\n    }\n\n    handleSubmit(event) {\n        console.log('Form submitted:', event);\n        // Form will submit to the 'submit' action\n    }\n\n    handleButtonClick(event) {\n        console.log('Submit button clicked:', event.target);\n    }\n\n    validateForm() {\n        // Form validation logic\n        return true;\n    }\n}\n\n// Initialize when DOM is loaded\ndocument.addEventListener('DOMContentLoaded', () => {\n    new FormPreview();\n});"
  },
  "type": "normal",
  "task": "In design page, a Question title is clicked to edit (contenteditable=true) in place. In preview page, title can not be edited. Append 'Question.root' with a config panel (class 'q-config') containing a button (class 'q-remove') clicked to remove the question from the form. Config panel should be hidden in preview page."
}
```
        
        
*Response (2606 outputTokens):*


```js
common/Question.js
export class Question {
    constructor(title, name, preview = false) {
        this.title = title;
        this.name = name;
        this.preview = preview;
        this.root = this.createRoot();
    }

    createRoot() {
        const fieldset = document.createElement('fieldset');
        fieldset.className = 'q';
        fieldset.id = this.name;

        const legend = document.createElement('legend');
        legend.className = 'q-title';
        legend.textContent = this.title;
        
        if (!this.preview) {
            legend.contentEditable = 'true';
            legend.addEventListener('blur', () => {
                this.title = legend.textContent;
            });
            legend.addEventListener('keydown', (e) => {
                if (e.key === 'Enter') {
                    e.preventDefault();
                    legend.blur();
                }
            });
        }

        const body = document.createElement('div');
        body.className = 'q-body';

        fieldset.appendChild(legend);
        fieldset.appendChild(body);

        if (!this.preview) {
            const configPanel = this.createConfigPanel();
            fieldset.appendChild(configPanel);
        }

        return fieldset;
    }

    createConfigPanel() {
        const configPanel = document.createElement('div');
        configPanel.className = 'q-config';

        const removeButton = document.createElement('button');
        removeButton.className = 'q-remove';
        removeButton.type = 'button';
        removeButton.textContent = 'Remove';
        removeButton.addEventListener('click', () => {
            this.root.remove();
        });

        configPanel.appendChild(removeButton);
        return configPanel;
    }
}
```
  
  

```css
design.css
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f5f5;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
}

main {
    flex: 1;
    max-width: 800px;
    margin: 0 auto;
    padding: 2rem;
    width: 100%;
}

h1 {
    color: #2c3e50;
    margin-bottom: 2rem;
    text-align: center;
    font-size: 2.5rem;
    font-weight: 300;
}

#designForm {
    background: white;
    border-radius: 8px;
    padding: 2rem;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    border: 1px solid #e1e8ed;
    min-height: 400px;
    position: relative;
}

#designForm:empty::before {
    content: "Design your form here...";
    color: #999;
    font-style: italic;
    position: absolute;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);
    pointer-events: none;
}

.q {
    border: 1px solid #ddd;
    border-radius: 6px;
    margin-bottom: 1rem;
    padding: 1rem;
    background: #fafafa;
    position: relative;
}

.q-title {
    font-weight: 600;
    color: #2c3e50;
    padding: 0 0.5rem;
}

.q-title[contenteditable="true"] {
    cursor: text;
    outline: none;
    background: rgba(102, 126, 234, 0.05);
    border-radius: 4px;
    padding: 0.25rem 0.5rem;
}

.q-title[contenteditable="true"]:focus {
    background: rgba(102, 126, 234, 0.1);
    box-shadow: 0 0 0 2px rgba(102, 126, 234, 0.3);
}

.q-body {
    margin-top: 1rem;
    min-height: 40px;
    background: white;
    border-radius: 4px;
    padding: 0.5rem;
    border: 1px solid #eee;
}

.q-config {
    position: absolute;
    top: 0.5rem;
    right: 0.5rem;
}

.q-remove {
    background: #dc3545;
    color: white;
    border: none;
    padding: 4px 8px;
    font-size: 12px;
    border-radius: 4px;
    cursor: pointer;
    transition: background 0.2s;
    min-height: 24px;
    min-width: 24px;
}

.q-remove:hover {
    background: #c82333;
}

.q-remove:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.add-question {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border: none;
    padding: 12px 24px;
    font-size: 16px;
    font-weight: 500;
    border-radius: 6px;
    cursor: pointer;
    transition: all 0.3s ease;
    min-width: 120px;
    min-height: 44px;
    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);
}

.add-question:hover {
    transform: translateY(-1px);
    box-shadow: 0 4px 12px rgba(102, 126, 234, 0.35);
}

.add-question:active {
    transform: translateY(0);
    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);
}

.add-question:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

@media (max-width: 768px) {
    main {
        padding: 1rem;
    }
    
    h1 {
        font-size: 2rem;
    }
    
    #designForm {
        padding: 1.5rem;
    }
    
    .add-question {
        width: 100%;
        padding: 14px 24px;
    }
}
```
  
  

```css
preview.css
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f8f9fa;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
}

main {
    flex: 1;
    max-width: 800px;
    margin: 0 auto;
    padding: 2rem;
    width: 100%;
}

h1 {
    color: #2c3e50;
    margin-bottom: 2rem;
    text-align: center;
    font-size: 2.5rem;
    font-weight: 300;
}

#previewForm {
    background: white;
    border-radius: 8px;
    padding: 2rem;
    box-shadow: 0 2px 15px rgba(0, 0, 0, 0.08);
    border: 1px solid #dee2e6;
    min-height: 400px;
    position: relative;
}

.q {
    border: 1px solid #ddd;
    border-radius: 6px;
    margin-bottom: 1rem;
    padding: 1rem;
    background: #fafafa;
}

.q-title {
    font-weight: 600;
    color: #2c3e50;
    padding: 0 0.5rem;
}

.q-body {
    margin-top: 1rem;
    min-height: 40px;
    background: white;
    border-radius: 4px;
    padding: 0.5rem;
    border: 1px solid #eee;
}

.q-config {
    display: none;
}

#submitBtn {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border: none;
    padding: 12px 24px;
    font-size: 16px;
    font-weight: 500;
    border-radius: 6px;
    cursor: pointer;
    transition: all 0.3s ease;
    min-width: 120px;
    min-height: 44px;
    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);
}

#submitBtn:hover {
    transform: translateY(-1px);
    box-shadow: 0 4px 12px rgba(102, 126, 234, 0.35);
}

#submitBtn:active {
    transform: translateY(0);
    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);
}

#submitBtn:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

@media (max-width: 768px) {
    main {
        padding: 1rem;
    }
    
    h1 {
        font-size: 2rem;
    }
    
    #previewForm {
        padding: 1.5rem;
    }
    
    #submitBtn {
        width: 100%;
        padding: 14px 24px;
    }
}
```
  
  





			  
			  

### task-3
				
#### 1st Attempt ✅
        
*Description:*
Class SurveyDesign constructor params are: formSelector (string), title (string). Method 'prependQuestion(question)' and 'appendQuestion(question)' are used to prepend/append a 'question.root' to the form (got by param 'formSelector'). Save codes to 'common/SurveyDesign.js' imported by 'design.js'. Move '.add-question' button codes to 'common/SurveyDesign.js' which should import './Question.js'.
        

*Screenshot:*
![screenshot-task-3-0](./task-3-1.png)

        
    
*Request (8003 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n        this.root = this.createRoot();\n    }\n\n    createRoot() {\n        const fieldset = document.createElement('fieldset');\n        fieldset.className = 'q';\n        fieldset.id = this.name;\n\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = this.title;\n        \n        if (!this.preview) {\n            legend.contentEditable = 'true';\n            legend.addEventListener('blur', () => {\n                this.title = legend.textContent;\n            });\n            legend.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                    legend.blur();\n                }\n            });\n        }\n\n        const body = document.createElement('div');\n        body.className = 'q-body';\n\n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n\n        if (!this.preview) {\n            const configPanel = this.createConfigPanel();\n            fieldset.appendChild(configPanel);\n        }\n\n        return fieldset;\n    }\n\n    createConfigPanel() {\n        const configPanel = document.createElement('div');\n        configPanel.className = 'q-config';\n\n        const removeButton = document.createElement('button');\n        removeButton.className = 'q-remove';\n        removeButton.type = 'button';\n        removeButton.textContent = 'Remove';\n        removeButton.addEventListener('click', () => {\n            this.root.remove();\n        });\n\n        configPanel.appendChild(removeButton);\n        return configPanel;\n    }\n}",
    "design.css": "* {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\nbody {\n    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    min-height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\nmain {\n    flex: 1;\n    max-width: 800px;\n    margin: 0 auto;\n    padding: 2rem;\n    width: 100%;\n}\n\nh1 {\n    color: #2c3e50;\n    margin-bottom: 2rem;\n    text-align: center;\n    font-size: 2.5rem;\n    font-weight: 300;\n}\n\n#designForm {\n    background: white;\n    border-radius: 8px;\n    padding: 2rem;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    border: 1px solid #e1e8ed;\n    min-height: 400px;\n    position: relative;\n}\n\n#designForm:empty::before {\n    content: \"Design your form here...\";\n    color: #999;\n    font-style: italic;\n    position: absolute;\n    top: 50%;\n    left: 50%;\n    transform: translate(-50%, -50%);\n    pointer-events: none;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 6px;\n    margin-bottom: 1rem;\n    padding: 1rem;\n    background: #fafafa;\n    position: relative;\n}\n\n.q-title {\n    font-weight: 600;\n    color: #2c3e50;\n    padding: 0 0.5rem;\n}\n\n.q-title[contenteditable=\"true\"] {\n    cursor: text;\n    outline: none;\n    background: rgba(102, 126, 234, 0.05);\n    border-radius: 4px;\n    padding: 0.25rem 0.5rem;\n}\n\n.q-title[contenteditable=\"true\"]:focus {\n    background: rgba(102, 126, 234, 0.1);\n    box-shadow: 0 0 0 2px rgba(102, 126, 234, 0.3);\n}\n\n.q-body {\n    margin-top: 1rem;\n    min-height: 40px;\n    background: white;\n    border-radius: 4px;\n    padding: 0.5rem;\n    border: 1px solid #eee;\n}\n\n.q-config {\n    position: absolute;\n    top: 0.5rem;\n    right: 0.5rem;\n}\n\n.q-remove {\n    background: #dc3545;\n    color: white;\n    border: none;\n    padding: 4px 8px;\n    font-size: 12px;\n    border-radius: 4px;\n    cursor: pointer;\n    transition: background 0.2s;\n    min-height: 24px;\n    min-width: 24px;\n}\n\n.q-remove:hover {\n    background: #c82333;\n}\n\n.q-remove:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.add-question {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    font-weight: 500;\n    border-radius: 6px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    min-width: 120px;\n    min-height: 44px;\n    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);\n}\n\n.add-question:hover {\n    transform: translateY(-1px);\n    box-shadow: 0 4px 12px rgba(102, 126, 234, 0.35);\n}\n\n.add-question:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);\n}\n\n.add-question:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n@media (max-width: 768px) {\n    main {\n        padding: 1rem;\n    }\n    \n    h1 {\n        font-size: 2rem;\n    }\n    \n    #designForm {\n        padding: 1.5rem;\n    }\n    \n    .add-question {\n        width: 100%;\n        padding: 14px 24px;\n    }\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Designer</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <main>\n        <h1>Form Designer</h1>\n        <form id=\"designForm\">\n        </form>\n    </main>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { Question } from './common/Question.js';\n\nclass FormDesigner {\n    constructor() {\n        this.form = document.getElementById('designForm');\n        this.questionCounter = 0;\n        this.init();\n    }\n\n    init() {\n        console.log('Form Designer initialized');\n        this.setupEventListeners();\n        this.createAddQuestionButton();\n    }\n\n    createAddQuestionButton() {\n        const addButton = document.createElement('button');\n        addButton.textContent = 'Add Question';\n        addButton.className = 'add-question';\n        addButton.type = 'button';\n        \n        addButton.addEventListener('click', this.handleAddQuestion.bind(this));\n        \n        this.form.appendChild(addButton);\n    }\n\n    handleAddQuestion() {\n        this.questionCounter++;\n        const randomTitles = [\n            'Personal Information',\n            'Contact Details',\n            'Preferences',\n            'Feedback',\n            'Experience',\n            'Demographics',\n            'Skills',\n            'Education',\n            'Background',\n            'Comments'\n        ];\n        \n        const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)];\n        const uniqueName = `question_${this.questionCounter}_${Date.now()}`;\n        \n        const question = new Question(randomTitle, uniqueName, false);\n        \n        // Prepend to form (before the add button)\n        this.form.insertBefore(question.root, this.form.firstChild);\n    }\n\n    setupEventListeners() {\n        // Event listeners for form design functionality\n        this.form.addEventListener('click', this.handleFormClick.bind(this));\n        this.form.addEventListener('input', this.handleFormInput.bind(this));\n    }\n\n    handleFormClick(event) {\n        console.log('Form clicked:', event.target);\n    }\n\n    handleFormInput(event) {\n        console.log('Form input changed:', event.target);\n    }\n}\n\n// Initialize when DOM is loaded\ndocument.addEventListener('DOMContentLoaded', () => {\n    new FormDesigner();\n});",
    "preview.css": "* {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\nbody {\n    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f8f9fa;\n    min-height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\nmain {\n    flex: 1;\n    max-width: 800px;\n    margin: 0 auto;\n    padding: 2rem;\n    width: 100%;\n}\n\nh1 {\n    color: #2c3e50;\n    margin-bottom: 2rem;\n    text-align: center;\n    font-size: 2.5rem;\n    font-weight: 300;\n}\n\n#previewForm {\n    background: white;\n    border-radius: 8px;\n    padding: 2rem;\n    box-shadow: 0 2px 15px rgba(0, 0, 0, 0.08);\n    border: 1px solid #dee2e6;\n    min-height: 400px;\n    position: relative;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 6px;\n    margin-bottom: 1rem;\n    padding: 1rem;\n    background: #fafafa;\n}\n\n.q-title {\n    font-weight: 600;\n    color: #2c3e50;\n    padding: 0 0.5rem;\n}\n\n.q-body {\n    margin-top: 1rem;\n    min-height: 40px;\n    background: white;\n    border-radius: 4px;\n    padding: 0.5rem;\n    border: 1px solid #eee;\n}\n\n.q-config {\n    display: none;\n}\n\n#submitBtn {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    font-weight: 500;\n    border-radius: 6px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    min-width: 120px;\n    min-height: 44px;\n    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);\n}\n\n#submitBtn:hover {\n    transform: translateY(-1px);\n    box-shadow: 0 4px 12px rgba(102, 126, 234, 0.35);\n}\n\n#submitBtn:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);\n}\n\n#submitBtn:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n@media (max-width: 768px) {\n    main {\n        padding: 1rem;\n    }\n    \n    h1 {\n        font-size: 2rem;\n    }\n    \n    #previewForm {\n        padding: 1.5rem;\n    }\n    \n    #submitBtn {\n        width: 100%;\n        padding: 14px 24px;\n    }\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <main>\n        <h1>Form Preview</h1>\n        <form id=\"previewForm\" action=\"submit\" method=\"post\">\n            <button type=\"submit\" id=\"submitBtn\">Submit</button>\n        </form>\n    </main>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "class FormPreview {\n    constructor() {\n        this.form = document.getElementById('previewForm');\n        this.submitBtn = document.getElementById('submitBtn');\n        this.init();\n    }\n\n    init() {\n        console.log('Form Preview initialized');\n        this.setupEventListeners();\n    }\n\n    setupEventListeners() {\n        this.form.addEventListener('submit', this.handleSubmit.bind(this));\n        this.submitBtn.addEventListener('click', this.handleButtonClick.bind(this));\n    }\n\n    handleSubmit(event) {\n        console.log('Form submitted:', event);\n        // Form will submit to the 'submit' action\n    }\n\n    handleButtonClick(event) {\n        console.log('Submit button clicked:', event.target);\n    }\n\n    validateForm() {\n        // Form validation logic\n        return true;\n    }\n}\n\n// Initialize when DOM is loaded\ndocument.addEventListener('DOMContentLoaded', () => {\n    new FormPreview();\n});"
  },
  "type": "normal",
  "task": "Class SurveyDesign constructor params are: formSelector (string), title (string). Method 'prependQuestion(question)' and 'appendQuestion(question)' are used to prepend/append a 'question.root' to the form (got by param 'formSelector'). Save codes to 'common/SurveyDesign.js' imported by 'design.js'. Move '.add-question' button codes to 'common/SurveyDesign.js' which should import './Question.js'."
}
```
        
        
*Response (743 outputTokens):*


```js
common/SurveyDesign.js
import { Question } from './Question.js';

export class SurveyDesign {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        this.questionCounter = 0;
        this.init();
    }

    init() {
        this.createAddQuestionButton();
    }

    createAddQuestionButton() {
        const addButton = document.createElement('button');
        addButton.textContent = 'Add Question';
        addButton.className = 'add-question';
        addButton.type = 'button';
        
        addButton.addEventListener('click', this.handleAddQuestion.bind(this));
        
        this.form.appendChild(addButton);
    }

    handleAddQuestion() {
        this.questionCounter++;
        const randomTitles = [
            'Personal Information',
            'Contact Details',
            'Preferences',
            'Feedback',
            'Experience',
            'Demographics',
            'Skills',
            'Education',
            'Background',
            'Comments'
        ];
        
        const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)];
        const uniqueName = `question_${this.questionCounter}_${Date.now()}`;
        
        const question = new Question(randomTitle, uniqueName, false);
        
        this.prependQuestion(question);
    }

    prependQuestion(question) {
        this.form.insertBefore(question.root, this.form.firstChild);
    }

    appendQuestion(question) {
        const addButton = this.form.querySelector('.add-question');
        if (addButton) {
            this.form.insertBefore(question.root, addButton);
        } else {
            this.form.appendChild(question.root);
        }
    }
}
```
  
  

```js
design.js
import { SurveyDesign } from './common/SurveyDesign.js';

class FormDesigner {
    constructor() {
        this.form = document.getElementById('designForm');
        this.surveyDesign = new SurveyDesign('#designForm', 'Form Designer');
        this.init();
    }

    init() {
        console.log('Form Designer initialized');
        this.setupEventListeners();
    }

    setupEventListeners() {
        // Event listeners for form design functionality
        this.form.addEventListener('click', this.handleFormClick.bind(this));
        this.form.addEventListener('input', this.handleFormInput.bind(this));
    }

    handleFormClick(event) {
        console.log('Form clicked:', event.target);
    }

    handleFormInput(event) {
        console.log('Form input changed:', event.target);
    }
}

// Initialize when DOM is loaded
document.addEventListener('DOMContentLoaded', () => {
    new FormDesigner();
});
```
  
  





			  
			  

### task-4
				
#### 1st Attempt ✅
        
*Description:*
Add 'Save' button (class 'save') and 'Preview' button (class 'preview') in 'common/SurveyDesign.js'. Click 'Save' button to save Survey data to 'localStorage.data'. Survey data format is like `{title:'survey title', questions:[{className:'Question', title:'title 1', name:'question1'}, {className:'Question', title:'title2', name:'question2'}]}`. Each type of question's JSON data should contain all properties from constructor params and configs. Click 'Preview' button to save Survey data and open preview page in new window. Save codes to 'common/SurveyDesign.js'.
        

*Screenshot:*
![screenshot-task-4-0](./task-4-1.png)

        
    
*Request (8246 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n        this.root = this.createRoot();\n    }\n\n    createRoot() {\n        const fieldset = document.createElement('fieldset');\n        fieldset.className = 'q';\n        fieldset.id = this.name;\n\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = this.title;\n        \n        if (!this.preview) {\n            legend.contentEditable = 'true';\n            legend.addEventListener('blur', () => {\n                this.title = legend.textContent;\n            });\n            legend.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                    legend.blur();\n                }\n            });\n        }\n\n        const body = document.createElement('div');\n        body.className = 'q-body';\n\n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n\n        if (!this.preview) {\n            const configPanel = this.createConfigPanel();\n            fieldset.appendChild(configPanel);\n        }\n\n        return fieldset;\n    }\n\n    createConfigPanel() {\n        const configPanel = document.createElement('div');\n        configPanel.className = 'q-config';\n\n        const removeButton = document.createElement('button');\n        removeButton.className = 'q-remove';\n        removeButton.type = 'button';\n        removeButton.textContent = 'Remove';\n        removeButton.addEventListener('click', () => {\n            this.root.remove();\n        });\n\n        configPanel.appendChild(removeButton);\n        return configPanel;\n    }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\n\nexport class SurveyDesign {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        this.questionCounter = 0;\n        this.init();\n    }\n\n    init() {\n        this.createAddQuestionButton();\n    }\n\n    createAddQuestionButton() {\n        const addButton = document.createElement('button');\n        addButton.textContent = 'Add Question';\n        addButton.className = 'add-question';\n        addButton.type = 'button';\n        \n        addButton.addEventListener('click', this.handleAddQuestion.bind(this));\n        \n        this.form.appendChild(addButton);\n    }\n\n    handleAddQuestion() {\n        this.questionCounter++;\n        const randomTitles = [\n            'Personal Information',\n            'Contact Details',\n            'Preferences',\n            'Feedback',\n            'Experience',\n            'Demographics',\n            'Skills',\n            'Education',\n            'Background',\n            'Comments'\n        ];\n        \n        const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)];\n        const uniqueName = `question_${this.questionCounter}_${Date.now()}`;\n        \n        const question = new Question(randomTitle, uniqueName, false);\n        \n        this.prependQuestion(question);\n    }\n\n    prependQuestion(question) {\n        this.form.insertBefore(question.root, this.form.firstChild);\n    }\n\n    appendQuestion(question) {\n        const addButton = this.form.querySelector('.add-question');\n        if (addButton) {\n            this.form.insertBefore(question.root, addButton);\n        } else {\n            this.form.appendChild(question.root);\n        }\n    }\n}",
    "design.css": "* {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\nbody {\n    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    min-height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\nmain {\n    flex: 1;\n    max-width: 800px;\n    margin: 0 auto;\n    padding: 2rem;\n    width: 100%;\n}\n\nh1 {\n    color: #2c3e50;\n    margin-bottom: 2rem;\n    text-align: center;\n    font-size: 2.5rem;\n    font-weight: 300;\n}\n\n#designForm {\n    background: white;\n    border-radius: 8px;\n    padding: 2rem;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    border: 1px solid #e1e8ed;\n    min-height: 400px;\n    position: relative;\n}\n\n#designForm:empty::before {\n    content: \"Design your form here...\";\n    color: #999;\n    font-style: italic;\n    position: absolute;\n    top: 50%;\n    left: 50%;\n    transform: translate(-50%, -50%);\n    pointer-events: none;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 6px;\n    margin-bottom: 1rem;\n    padding: 1rem;\n    background: #fafafa;\n    position: relative;\n}\n\n.q-title {\n    font-weight: 600;\n    color: #2c3e50;\n    padding: 0 0.5rem;\n}\n\n.q-title[contenteditable=\"true\"] {\n    cursor: text;\n    outline: none;\n    background: rgba(102, 126, 234, 0.05);\n    border-radius: 4px;\n    padding: 0.25rem 0.5rem;\n}\n\n.q-title[contenteditable=\"true\"]:focus {\n    background: rgba(102, 126, 234, 0.1);\n    box-shadow: 0 0 0 2px rgba(102, 126, 234, 0.3);\n}\n\n.q-body {\n    margin-top: 1rem;\n    min-height: 40px;\n    background: white;\n    border-radius: 4px;\n    padding: 0.5rem;\n    border: 1px solid #eee;\n}\n\n.q-config {\n    position: absolute;\n    top: 0.5rem;\n    right: 0.5rem;\n}\n\n.q-remove {\n    background: #dc3545;\n    color: white;\n    border: none;\n    padding: 4px 8px;\n    font-size: 12px;\n    border-radius: 4px;\n    cursor: pointer;\n    transition: background 0.2s;\n    min-height: 24px;\n    min-width: 24px;\n}\n\n.q-remove:hover {\n    background: #c82333;\n}\n\n.q-remove:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.add-question {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    font-weight: 500;\n    border-radius: 6px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    min-width: 120px;\n    min-height: 44px;\n    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);\n}\n\n.add-question:hover {\n    transform: translateY(-1px);\n    box-shadow: 0 4px 12px rgba(102, 126, 234, 0.35);\n}\n\n.add-question:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);\n}\n\n.add-question:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n@media (max-width: 768px) {\n    main {\n        padding: 1rem;\n    }\n    \n    h1 {\n        font-size: 2rem;\n    }\n    \n    #designForm {\n        padding: 1.5rem;\n    }\n    \n    .add-question {\n        width: 100%;\n        padding: 14px 24px;\n    }\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Designer</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <main>\n        <h1>Form Designer</h1>\n        <form id=\"designForm\">\n        </form>\n    </main>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\nclass FormDesigner {\n    constructor() {\n        this.form = document.getElementById('designForm');\n        this.surveyDesign = new SurveyDesign('#designForm', 'Form Designer');\n        this.init();\n    }\n\n    init() {\n        console.log('Form Designer initialized');\n        this.setupEventListeners();\n    }\n\n    setupEventListeners() {\n        // Event listeners for form design functionality\n        this.form.addEventListener('click', this.handleFormClick.bind(this));\n        this.form.addEventListener('input', this.handleFormInput.bind(this));\n    }\n\n    handleFormClick(event) {\n        console.log('Form clicked:', event.target);\n    }\n\n    handleFormInput(event) {\n        console.log('Form input changed:', event.target);\n    }\n}\n\n// Initialize when DOM is loaded\ndocument.addEventListener('DOMContentLoaded', () => {\n    new FormDesigner();\n});",
    "preview.css": "* {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\nbody {\n    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f8f9fa;\n    min-height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\nmain {\n    flex: 1;\n    max-width: 800px;\n    margin: 0 auto;\n    padding: 2rem;\n    width: 100%;\n}\n\nh1 {\n    color: #2c3e50;\n    margin-bottom: 2rem;\n    text-align: center;\n    font-size: 2.5rem;\n    font-weight: 300;\n}\n\n#previewForm {\n    background: white;\n    border-radius: 8px;\n    padding: 2rem;\n    box-shadow: 0 2px 15px rgba(0, 0, 0, 0.08);\n    border: 1px solid #dee2e6;\n    min-height: 400px;\n    position: relative;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 6px;\n    margin-bottom: 1rem;\n    padding: 1rem;\n    background: #fafafa;\n}\n\n.q-title {\n    font-weight: 600;\n    color: #2c3e50;\n    padding: 0 0.5rem;\n}\n\n.q-body {\n    margin-top: 1rem;\n    min-height: 40px;\n    background: white;\n    border-radius: 4px;\n    padding: 0.5rem;\n    border: 1px solid #eee;\n}\n\n.q-config {\n    display: none;\n}\n\n#submitBtn {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    font-weight: 500;\n    border-radius: 6px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    min-width: 120px;\n    min-height: 44px;\n    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);\n}\n\n#submitBtn:hover {\n    transform: translateY(-1px);\n    box-shadow: 0 4px 12px rgba(102, 126, 234, 0.35);\n}\n\n#submitBtn:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);\n}\n\n#submitBtn:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n@media (max-width: 768px) {\n    main {\n        padding: 1rem;\n    }\n    \n    h1 {\n        font-size: 2rem;\n    }\n    \n    #previewForm {\n        padding: 1.5rem;\n    }\n    \n    #submitBtn {\n        width: 100%;\n        padding: 14px 24px;\n    }\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <main>\n        <h1>Form Preview</h1>\n        <form id=\"previewForm\" action=\"submit\" method=\"post\">\n            <button type=\"submit\" id=\"submitBtn\">Submit</button>\n        </form>\n    </main>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "class FormPreview {\n    constructor() {\n        this.form = document.getElementById('previewForm');\n        this.submitBtn = document.getElementById('submitBtn');\n        this.init();\n    }\n\n    init() {\n        console.log('Form Preview initialized');\n        this.setupEventListeners();\n    }\n\n    setupEventListeners() {\n        this.form.addEventListener('submit', this.handleSubmit.bind(this));\n        this.submitBtn.addEventListener('click', this.handleButtonClick.bind(this));\n    }\n\n    handleSubmit(event) {\n        console.log('Form submitted:', event);\n        // Form will submit to the 'submit' action\n    }\n\n    handleButtonClick(event) {\n        console.log('Submit button clicked:', event.target);\n    }\n\n    validateForm() {\n        // Form validation logic\n        return true;\n    }\n}\n\n// Initialize when DOM is loaded\ndocument.addEventListener('DOMContentLoaded', () => {\n    new FormPreview();\n});"
  },
  "type": "normal",
  "task": "Add 'Save' button (class 'save') and 'Preview' button (class 'preview') in 'common/SurveyDesign.js'. Click 'Save' button to save Survey data to 'localStorage.data'. Survey data format is like `{title:'survey title', questions:[{className:'Question', title:'title 1', name:'question1'}, {className:'Question', title:'title2', name:'question2'}]}`. Each type of question's JSON data should contain all properties from constructor params and configs. Click 'Preview' button to save Survey data and open preview page in new window. Save codes to 'common/SurveyDesign.js'."
}
```
        
        
*Response (890 outputTokens):*


```js
common/SurveyDesign.js
import { Question } from './Question.js';

export class SurveyDesign {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        this.questionCounter = 0;
        this.init();
    }

    init() {
        this.createAddQuestionButton();
        this.createSaveButton();
        this.createPreviewButton();
    }

    createAddQuestionButton() {
        const addButton = document.createElement('button');
        addButton.textContent = 'Add Question';
        addButton.className = 'add-question';
        addButton.type = 'button';
        
        addButton.addEventListener('click', this.handleAddQuestion.bind(this));
        
        this.form.appendChild(addButton);
    }

    createSaveButton() {
        const saveButton = document.createElement('button');
        saveButton.textContent = 'Save';
        saveButton.className = 'save';
        saveButton.type = 'button';
        
        saveButton.addEventListener('click', this.handleSave.bind(this));
        
        this.form.appendChild(saveButton);
    }

    createPreviewButton() {
        const previewButton = document.createElement('button');
        previewButton.textContent = 'Preview';
        previewButton.className = 'preview';
        previewButton.type = 'button';
        
        previewButton.addEventListener('click', this.handlePreview.bind(this));
        
        this.form.appendChild(previewButton);
    }

    handleAddQuestion() {
        this.questionCounter++;
        const randomTitles = [
            'Personal Information',
            'Contact Details',
            'Preferences',
            'Feedback',
            'Experience',
            'Demographics',
            'Skills',
            'Education',
            'Background',
            'Comments'
        ];
        
        const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)];
        const uniqueName = `question_${this.questionCounter}_${Date.now()}`;
        
        const question = new Question(randomTitle, uniqueName, false);
        
        this.prependQuestion(question);
    }

    handleSave() {
        const surveyData = this.getSurveyData();
        localStorage.setItem('data', JSON.stringify(surveyData));
    }

    handlePreview() {
        this.handleSave();
        window.open('preview.html', '_blank');
    }

    getSurveyData() {
        const questions = [];
        const questionElements = this.form.querySelectorAll('.q');
        
        questionElements.forEach(questionElement => {
            const title = questionElement.querySelector('.q-title').textContent;
            const name = questionElement.id;
            
            questions.push({
                className: 'Question',
                title: title,
                name: name
            });
        });

        return {
            title: this.title,
            questions: questions
        };
    }

    prependQuestion(question) {
        this.form.insertBefore(question.root, this.form.firstChild);
    }

    appendQuestion(question) {
        const addButton = this.form.querySelector('.add-question');
        if (addButton) {
            this.form.insertBefore(question.root, addButton);
        } else {
            this.form.appendChild(question.root);
        }
    }
}
```
  
  





			  
			  

### task-5
				
#### 1st Attempt ✅
        
*Description:*
Class SurveyPreview (file 'common/SurveyPreview.js', used by 'preview.js') constructor params are: formSelector (string), title (string). Method 'prependQuestion(question)' and 'appendQuestion(question)' are used to prepend/append a 'question.root' to the form (got by param 'formSelector'). Create a SurveyPreview instance with data parsed from 'localStorage.data' and all questions should use preview mode in which config panel should be hidden and question can not be editable.
        

*Screenshot:*
![screenshot-task-5-0](./task-5-1.png)

        
    
*Request (8629 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n        this.root = this.createRoot();\n    }\n\n    createRoot() {\n        const fieldset = document.createElement('fieldset');\n        fieldset.className = 'q';\n        fieldset.id = this.name;\n\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = this.title;\n        \n        if (!this.preview) {\n            legend.contentEditable = 'true';\n            legend.addEventListener('blur', () => {\n                this.title = legend.textContent;\n            });\n            legend.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                    legend.blur();\n                }\n            });\n        }\n\n        const body = document.createElement('div');\n        body.className = 'q-body';\n\n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n\n        if (!this.preview) {\n            const configPanel = this.createConfigPanel();\n            fieldset.appendChild(configPanel);\n        }\n\n        return fieldset;\n    }\n\n    createConfigPanel() {\n        const configPanel = document.createElement('div');\n        configPanel.className = 'q-config';\n\n        const removeButton = document.createElement('button');\n        removeButton.className = 'q-remove';\n        removeButton.type = 'button';\n        removeButton.textContent = 'Remove';\n        removeButton.addEventListener('click', () => {\n            this.root.remove();\n        });\n\n        configPanel.appendChild(removeButton);\n        return configPanel;\n    }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\n\nexport class SurveyDesign {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        this.questionCounter = 0;\n        this.init();\n    }\n\n    init() {\n        this.createAddQuestionButton();\n        this.createSaveButton();\n        this.createPreviewButton();\n    }\n\n    createAddQuestionButton() {\n        const addButton = document.createElement('button');\n        addButton.textContent = 'Add Question';\n        addButton.className = 'add-question';\n        addButton.type = 'button';\n        \n        addButton.addEventListener('click', this.handleAddQuestion.bind(this));\n        \n        this.form.appendChild(addButton);\n    }\n\n    createSaveButton() {\n        const saveButton = document.createElement('button');\n        saveButton.textContent = 'Save';\n        saveButton.className = 'save';\n        saveButton.type = 'button';\n        \n        saveButton.addEventListener('click', this.handleSave.bind(this));\n        \n        this.form.appendChild(saveButton);\n    }\n\n    createPreviewButton() {\n        const previewButton = document.createElement('button');\n        previewButton.textContent = 'Preview';\n        previewButton.className = 'preview';\n        previewButton.type = 'button';\n        \n        previewButton.addEventListener('click', this.handlePreview.bind(this));\n        \n        this.form.appendChild(previewButton);\n    }\n\n    handleAddQuestion() {\n        this.questionCounter++;\n        const randomTitles = [\n            'Personal Information',\n            'Contact Details',\n            'Preferences',\n            'Feedback',\n            'Experience',\n            'Demographics',\n            'Skills',\n            'Education',\n            'Background',\n            'Comments'\n        ];\n        \n        const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)];\n        const uniqueName = `question_${this.questionCounter}_${Date.now()}`;\n        \n        const question = new Question(randomTitle, uniqueName, false);\n        \n        this.prependQuestion(question);\n    }\n\n    handleSave() {\n        const surveyData = this.getSurveyData();\n        localStorage.setItem('data', JSON.stringify(surveyData));\n    }\n\n    handlePreview() {\n        this.handleSave();\n        window.open('preview.html', '_blank');\n    }\n\n    getSurveyData() {\n        const questions = [];\n        const questionElements = this.form.querySelectorAll('.q');\n        \n        questionElements.forEach(questionElement => {\n            const title = questionElement.querySelector('.q-title').textContent;\n            const name = questionElement.id;\n            \n            questions.push({\n                className: 'Question',\n                title: title,\n                name: name\n            });\n        });\n\n        return {\n            title: this.title,\n            questions: questions\n        };\n    }\n\n    prependQuestion(question) {\n        this.form.insertBefore(question.root, this.form.firstChild);\n    }\n\n    appendQuestion(question) {\n        const addButton = this.form.querySelector('.add-question');\n        if (addButton) {\n            this.form.insertBefore(question.root, addButton);\n        } else {\n            this.form.appendChild(question.root);\n        }\n    }\n}",
    "design.css": "* {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\nbody {\n    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    min-height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\nmain {\n    flex: 1;\n    max-width: 800px;\n    margin: 0 auto;\n    padding: 2rem;\n    width: 100%;\n}\n\nh1 {\n    color: #2c3e50;\n    margin-bottom: 2rem;\n    text-align: center;\n    font-size: 2.5rem;\n    font-weight: 300;\n}\n\n#designForm {\n    background: white;\n    border-radius: 8px;\n    padding: 2rem;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    border: 1px solid #e1e8ed;\n    min-height: 400px;\n    position: relative;\n}\n\n#designForm:empty::before {\n    content: \"Design your form here...\";\n    color: #999;\n    font-style: italic;\n    position: absolute;\n    top: 50%;\n    left: 50%;\n    transform: translate(-50%, -50%);\n    pointer-events: none;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 6px;\n    margin-bottom: 1rem;\n    padding: 1rem;\n    background: #fafafa;\n    position: relative;\n}\n\n.q-title {\n    font-weight: 600;\n    color: #2c3e50;\n    padding: 0 0.5rem;\n}\n\n.q-title[contenteditable=\"true\"] {\n    cursor: text;\n    outline: none;\n    background: rgba(102, 126, 234, 0.05);\n    border-radius: 4px;\n    padding: 0.25rem 0.5rem;\n}\n\n.q-title[contenteditable=\"true\"]:focus {\n    background: rgba(102, 126, 234, 0.1);\n    box-shadow: 0 0 0 2px rgba(102, 126, 234, 0.3);\n}\n\n.q-body {\n    margin-top: 1rem;\n    min-height: 40px;\n    background: white;\n    border-radius: 4px;\n    padding: 0.5rem;\n    border: 1px solid #eee;\n}\n\n.q-config {\n    position: absolute;\n    top: 0.5rem;\n    right: 0.5rem;\n}\n\n.q-remove {\n    background: #dc3545;\n    color: white;\n    border: none;\n    padding: 4px 8px;\n    font-size: 12px;\n    border-radius: 4px;\n    cursor: pointer;\n    transition: background 0.2s;\n    min-height: 24px;\n    min-width: 24px;\n}\n\n.q-remove:hover {\n    background: #c82333;\n}\n\n.q-remove:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.add-question {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    font-weight: 500;\n    border-radius: 6px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    min-width: 120px;\n    min-height: 44px;\n    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);\n}\n\n.add-question:hover {\n    transform: translateY(-1px);\n    box-shadow: 0 4px 12px rgba(102, 126, 234, 0.35);\n}\n\n.add-question:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);\n}\n\n.add-question:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n@media (max-width: 768px) {\n    main {\n        padding: 1rem;\n    }\n    \n    h1 {\n        font-size: 2rem;\n    }\n    \n    #designForm {\n        padding: 1.5rem;\n    }\n    \n    .add-question {\n        width: 100%;\n        padding: 14px 24px;\n    }\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Designer</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <main>\n        <h1>Form Designer</h1>\n        <form id=\"designForm\">\n        </form>\n    </main>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\nclass FormDesigner {\n    constructor() {\n        this.form = document.getElementById('designForm');\n        this.surveyDesign = new SurveyDesign('#designForm', 'Form Designer');\n        this.init();\n    }\n\n    init() {\n        console.log('Form Designer initialized');\n        this.setupEventListeners();\n    }\n\n    setupEventListeners() {\n        // Event listeners for form design functionality\n        this.form.addEventListener('click', this.handleFormClick.bind(this));\n        this.form.addEventListener('input', this.handleFormInput.bind(this));\n    }\n\n    handleFormClick(event) {\n        console.log('Form clicked:', event.target);\n    }\n\n    handleFormInput(event) {\n        console.log('Form input changed:', event.target);\n    }\n}\n\n// Initialize when DOM is loaded\ndocument.addEventListener('DOMContentLoaded', () => {\n    new FormDesigner();\n});",
    "preview.css": "* {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\nbody {\n    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f8f9fa;\n    min-height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\nmain {\n    flex: 1;\n    max-width: 800px;\n    margin: 0 auto;\n    padding: 2rem;\n    width: 100%;\n}\n\nh1 {\n    color: #2c3e50;\n    margin-bottom: 2rem;\n    text-align: center;\n    font-size: 2.5rem;\n    font-weight: 300;\n}\n\n#previewForm {\n    background: white;\n    border-radius: 8px;\n    padding: 2rem;\n    box-shadow: 0 2px 15px rgba(0, 0, 0, 0.08);\n    border: 1px solid #dee2e6;\n    min-height: 400px;\n    position: relative;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 6px;\n    margin-bottom: 1rem;\n    padding: 1rem;\n    background: #fafafa;\n}\n\n.q-title {\n    font-weight: 600;\n    color: #2c3e50;\n    padding: 0 0.5rem;\n}\n\n.q-body {\n    margin-top: 1rem;\n    min-height: 40px;\n    background: white;\n    border-radius: 4px;\n    padding: 0.5rem;\n    border: 1px solid #eee;\n}\n\n.q-config {\n    display: none;\n}\n\n#submitBtn {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    font-weight: 500;\n    border-radius: 6px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    min-width: 120px;\n    min-height: 44px;\n    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);\n}\n\n#submitBtn:hover {\n    transform: translateY(-1px);\n    box-shadow: 0 4px 12px rgba(102, 126, 234, 0.35);\n}\n\n#submitBtn:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);\n}\n\n#submitBtn:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n@media (max-width: 768px) {\n    main {\n        padding: 1rem;\n    }\n    \n    h1 {\n        font-size: 2rem;\n    }\n    \n    #previewForm {\n        padding: 1.5rem;\n    }\n    \n    #submitBtn {\n        width: 100%;\n        padding: 14px 24px;\n    }\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <main>\n        <h1>Form Preview</h1>\n        <form id=\"previewForm\" action=\"submit\" method=\"post\">\n            <button type=\"submit\" id=\"submitBtn\">Submit</button>\n        </form>\n    </main>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "class FormPreview {\n    constructor() {\n        this.form = document.getElementById('previewForm');\n        this.submitBtn = document.getElementById('submitBtn');\n        this.init();\n    }\n\n    init() {\n        console.log('Form Preview initialized');\n        this.setupEventListeners();\n    }\n\n    setupEventListeners() {\n        this.form.addEventListener('submit', this.handleSubmit.bind(this));\n        this.submitBtn.addEventListener('click', this.handleButtonClick.bind(this));\n    }\n\n    handleSubmit(event) {\n        console.log('Form submitted:', event);\n        // Form will submit to the 'submit' action\n    }\n\n    handleButtonClick(event) {\n        console.log('Submit button clicked:', event.target);\n    }\n\n    validateForm() {\n        // Form validation logic\n        return true;\n    }\n}\n\n// Initialize when DOM is loaded\ndocument.addEventListener('DOMContentLoaded', () => {\n    new FormPreview();\n});"
  },
  "type": "normal",
  "task": "Class SurveyPreview (file 'common/SurveyPreview.js', used by 'preview.js') constructor params are: formSelector (string), title (string). Method 'prependQuestion(question)' and 'appendQuestion(question)' are used to prepend/append a 'question.root' to the form (got by param 'formSelector'). Create a SurveyPreview instance with data parsed from 'localStorage.data' and all questions should use preview mode in which config panel should be hidden and question can not be editable."
}
```
        
        
*Response (623 outputTokens):*


```js
common/SurveyPreview.js
import { Question } from './Question.js';

export class SurveyPreview {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        this.init();
    }

    init() {
        this.loadFromStorage();
    }

    loadFromStorage() {
        const data = localStorage.getItem('data');
        if (data) {
            const surveyData = JSON.parse(data);
            this.renderQuestions(surveyData.questions);
        }
    }

    renderQuestions(questions) {
        questions.forEach(questionData => {
            const question = new Question(questionData.title, questionData.name, true);
            this.appendQuestion(question);
        });
    }

    prependQuestion(question) {
        this.form.insertBefore(question.root, this.form.firstChild);
    }

    appendQuestion(question) {
        const submitBtn = this.form.querySelector('#submitBtn');
        if (submitBtn) {
            this.form.insertBefore(question.root, submitBtn);
        } else {
            this.form.appendChild(question.root);
        }
    }
}
```
  
  

```js
preview.js
import { SurveyPreview } from './common/SurveyPreview.js';

class FormPreview {
    constructor() {
        this.form = document.getElementById('previewForm');
        this.submitBtn = document.getElementById('submitBtn');
        this.surveyPreview = new SurveyPreview('#previewForm', 'Form Preview');
        this.init();
    }

    init() {
        console.log('Form Preview initialized');
        this.setupEventListeners();
    }

    setupEventListeners() {
        this.form.addEventListener('submit', this.handleSubmit.bind(this));
        this.submitBtn.addEventListener('click', this.handleButtonClick.bind(this));
    }

    handleSubmit(event) {
        console.log('Form submitted:', event);
        // Form will submit to the 'submit' action
    }

    handleButtonClick(event) {
        console.log('Submit button clicked:', event.target);
    }

    validateForm() {
        // Form validation logic
        return true;
    }
}

// Initialize when DOM is loaded
document.addEventListener('DOMContentLoaded', () => {
    new FormPreview();
});
```
  
  





			  
			  

### task-6
				
#### 1st Attempt ❌
        
*Description:*
Class SingleSelectionQuestion (file 'common/SingleSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), options (string array). Use radio as selection control whose value is the options index. Options are rendered in '.q-body'. Add a button (class 'add-single') in 'common/SurveyDesign.js', and click it to create a SingleSelectionQuestion (random title, unique name, 3 random options) whose root is prepended to the form. Click config panel button (class 'add-option') to add an option. In design page each option row (class 'option') in '.q-body', user can click button (class 'remove-option') to remove an option, click option text (class 'option-text') to edit it (contenteditable=true) in place.
        

*Screenshot:*
![screenshot-task-6-0](./task-6-1.png)

        
    
*Request (9066 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n        this.root = this.createRoot();\n    }\n\n    createRoot() {\n        const fieldset = document.createElement('fieldset');\n        fieldset.className = 'q';\n        fieldset.id = this.name;\n\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = this.title;\n        \n        if (!this.preview) {\n            legend.contentEditable = 'true';\n            legend.addEventListener('blur', () => {\n                this.title = legend.textContent;\n            });\n            legend.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                    legend.blur();\n                }\n            });\n        }\n\n        const body = document.createElement('div');\n        body.className = 'q-body';\n\n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n\n        if (!this.preview) {\n            const configPanel = this.createConfigPanel();\n            fieldset.appendChild(configPanel);\n        }\n\n        return fieldset;\n    }\n\n    createConfigPanel() {\n        const configPanel = document.createElement('div');\n        configPanel.className = 'q-config';\n\n        const removeButton = document.createElement('button');\n        removeButton.className = 'q-remove';\n        removeButton.type = 'button';\n        removeButton.textContent = 'Remove';\n        removeButton.addEventListener('click', () => {\n            this.root.remove();\n        });\n\n        configPanel.appendChild(removeButton);\n        return configPanel;\n    }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\n\nexport class SurveyDesign {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        this.questionCounter = 0;\n        this.init();\n    }\n\n    init() {\n        this.createAddQuestionButton();\n        this.createSaveButton();\n        this.createPreviewButton();\n    }\n\n    createAddQuestionButton() {\n        const addButton = document.createElement('button');\n        addButton.textContent = 'Add Question';\n        addButton.className = 'add-question';\n        addButton.type = 'button';\n        \n        addButton.addEventListener('click', this.handleAddQuestion.bind(this));\n        \n        this.form.appendChild(addButton);\n    }\n\n    createSaveButton() {\n        const saveButton = document.createElement('button');\n        saveButton.textContent = 'Save';\n        saveButton.className = 'save';\n        saveButton.type = 'button';\n        \n        saveButton.addEventListener('click', this.handleSave.bind(this));\n        \n        this.form.appendChild(saveButton);\n    }\n\n    createPreviewButton() {\n        const previewButton = document.createElement('button');\n        previewButton.textContent = 'Preview';\n        previewButton.className = 'preview';\n        previewButton.type = 'button';\n        \n        previewButton.addEventListener('click', this.handlePreview.bind(this));\n        \n        this.form.appendChild(previewButton);\n    }\n\n    handleAddQuestion() {\n        this.questionCounter++;\n        const randomTitles = [\n            'Personal Information',\n            'Contact Details',\n            'Preferences',\n            'Feedback',\n            'Experience',\n            'Demographics',\n            'Skills',\n            'Education',\n            'Background',\n            'Comments'\n        ];\n        \n        const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)];\n        const uniqueName = `question_${this.questionCounter}_${Date.now()}`;\n        \n        const question = new Question(randomTitle, uniqueName, false);\n        \n        this.prependQuestion(question);\n    }\n\n    handleSave() {\n        const surveyData = this.getSurveyData();\n        localStorage.setItem('data', JSON.stringify(surveyData));\n    }\n\n    handlePreview() {\n        this.handleSave();\n        window.open('preview.html', '_blank');\n    }\n\n    getSurveyData() {\n        const questions = [];\n        const questionElements = this.form.querySelectorAll('.q');\n        \n        questionElements.forEach(questionElement => {\n            const title = questionElement.querySelector('.q-title').textContent;\n            const name = questionElement.id;\n            \n            questions.push({\n                className: 'Question',\n                title: title,\n                name: name\n            });\n        });\n\n        return {\n            title: this.title,\n            questions: questions\n        };\n    }\n\n    prependQuestion(question) {\n        this.form.insertBefore(question.root, this.form.firstChild);\n    }\n\n    appendQuestion(question) {\n        const addButton = this.form.querySelector('.add-question');\n        if (addButton) {\n            this.form.insertBefore(question.root, addButton);\n        } else {\n            this.form.appendChild(question.root);\n        }\n    }\n}",
    "common/SurveyPreview.js": "import { Question } from './Question.js';\n\nexport class SurveyPreview {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        this.init();\n    }\n\n    init() {\n        this.loadFromStorage();\n    }\n\n    loadFromStorage() {\n        const data = localStorage.getItem('data');\n        if (data) {\n            const surveyData = JSON.parse(data);\n            this.renderQuestions(surveyData.questions);\n        }\n    }\n\n    renderQuestions(questions) {\n        questions.forEach(questionData => {\n            const question = new Question(questionData.title, questionData.name, true);\n            this.appendQuestion(question);\n        });\n    }\n\n    prependQuestion(question) {\n        this.form.insertBefore(question.root, this.form.firstChild);\n    }\n\n    appendQuestion(question) {\n        const submitBtn = this.form.querySelector('#submitBtn');\n        if (submitBtn) {\n            this.form.insertBefore(question.root, submitBtn);\n        } else {\n            this.form.appendChild(question.root);\n        }\n    }\n}",
    "design.css": "* {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\nbody {\n    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    min-height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\nmain {\n    flex: 1;\n    max-width: 800px;\n    margin: 0 auto;\n    padding: 2rem;\n    width: 100%;\n}\n\nh1 {\n    color: #2c3e50;\n    margin-bottom: 2rem;\n    text-align: center;\n    font-size: 2.5rem;\n    font-weight: 300;\n}\n\n#designForm {\n    background: white;\n    border-radius: 8px;\n    padding: 2rem;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    border: 1px solid #e1e8ed;\n    min-height: 400px;\n    position: relative;\n}\n\n#designForm:empty::before {\n    content: \"Design your form here...\";\n    color: #999;\n    font-style: italic;\n    position: absolute;\n    top: 50%;\n    left: 50%;\n    transform: translate(-50%, -50%);\n    pointer-events: none;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 6px;\n    margin-bottom: 1rem;\n    padding: 1rem;\n    background: #fafafa;\n    position: relative;\n}\n\n.q-title {\n    font-weight: 600;\n    color: #2c3e50;\n    padding: 0 0.5rem;\n}\n\n.q-title[contenteditable=\"true\"] {\n    cursor: text;\n    outline: none;\n    background: rgba(102, 126, 234, 0.05);\n    border-radius: 4px;\n    padding: 0.25rem 0.5rem;\n}\n\n.q-title[contenteditable=\"true\"]:focus {\n    background: rgba(102, 126, 234, 0.1);\n    box-shadow: 0 0 0 2px rgba(102, 126, 234, 0.3);\n}\n\n.q-body {\n    margin-top: 1rem;\n    min-height: 40px;\n    background: white;\n    border-radius: 4px;\n    padding: 0.5rem;\n    border: 1px solid #eee;\n}\n\n.q-config {\n    position: absolute;\n    top: 0.5rem;\n    right: 0.5rem;\n}\n\n.q-remove {\n    background: #dc3545;\n    color: white;\n    border: none;\n    padding: 4px 8px;\n    font-size: 12px;\n    border-radius: 4px;\n    cursor: pointer;\n    transition: background 0.2s;\n    min-height: 24px;\n    min-width: 24px;\n}\n\n.q-remove:hover {\n    background: #c82333;\n}\n\n.q-remove:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.add-question {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    font-weight: 500;\n    border-radius: 6px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    min-width: 120px;\n    min-height: 44px;\n    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);\n}\n\n.add-question:hover {\n    transform: translateY(-1px);\n    box-shadow: 0 4px 12px rgba(102, 126, 234, 0.35);\n}\n\n.add-question:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);\n}\n\n.add-question:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n@media (max-width: 768px) {\n    main {\n        padding: 1rem;\n    }\n    \n    h1 {\n        font-size: 2rem;\n    }\n    \n    #designForm {\n        padding: 1.5rem;\n    }\n    \n    .add-question {\n        width: 100%;\n        padding: 14px 24px;\n    }\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Designer</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <main>\n        <h1>Form Designer</h1>\n        <form id=\"designForm\">\n        </form>\n    </main>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\nclass FormDesigner {\n    constructor() {\n        this.form = document.getElementById('designForm');\n        this.surveyDesign = new SurveyDesign('#designForm', 'Form Designer');\n        this.init();\n    }\n\n    init() {\n        console.log('Form Designer initialized');\n        this.setupEventListeners();\n    }\n\n    setupEventListeners() {\n        // Event listeners for form design functionality\n        this.form.addEventListener('click', this.handleFormClick.bind(this));\n        this.form.addEventListener('input', this.handleFormInput.bind(this));\n    }\n\n    handleFormClick(event) {\n        console.log('Form clicked:', event.target);\n    }\n\n    handleFormInput(event) {\n        console.log('Form input changed:', event.target);\n    }\n}\n\n// Initialize when DOM is loaded\ndocument.addEventListener('DOMContentLoaded', () => {\n    new FormDesigner();\n});",
    "preview.css": "* {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\nbody {\n    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f8f9fa;\n    min-height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\nmain {\n    flex: 1;\n    max-width: 800px;\n    margin: 0 auto;\n    padding: 2rem;\n    width: 100%;\n}\n\nh1 {\n    color: #2c3e50;\n    margin-bottom: 2rem;\n    text-align: center;\n    font-size: 2.5rem;\n    font-weight: 300;\n}\n\n#previewForm {\n    background: white;\n    border-radius: 8px;\n    padding: 2rem;\n    box-shadow: 0 2px 15px rgba(0, 0, 0, 0.08);\n    border: 1px solid #dee2e6;\n    min-height: 400px;\n    position: relative;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 6px;\n    margin-bottom: 1rem;\n    padding: 1rem;\n    background: #fafafa;\n}\n\n.q-title {\n    font-weight: 600;\n    color: #2c3e50;\n    padding: 0 0.5rem;\n}\n\n.q-body {\n    margin-top: 1rem;\n    min-height: 40px;\n    background: white;\n    border-radius: 4px;\n    padding: 0.5rem;\n    border: 1px solid #eee;\n}\n\n.q-config {\n    display: none;\n}\n\n#submitBtn {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    font-weight: 500;\n    border-radius: 6px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    min-width: 120px;\n    min-height: 44px;\n    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);\n}\n\n#submitBtn:hover {\n    transform: translateY(-1px);\n    box-shadow: 0 4px 12px rgba(102, 126, 234, 0.35);\n}\n\n#submitBtn:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);\n}\n\n#submitBtn:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n@media (max-width: 768px) {\n    main {\n        padding: 1rem;\n    }\n    \n    h1 {\n        font-size: 2rem;\n    }\n    \n    #previewForm {\n        padding: 1.5rem;\n    }\n    \n    #submitBtn {\n        width: 100%;\n        padding: 14px 24px;\n    }\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <main>\n        <h1>Form Preview</h1>\n        <form id=\"previewForm\" action=\"submit\" method=\"post\">\n            <button type=\"submit\" id=\"submitBtn\">Submit</button>\n        </form>\n    </main>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "import { SurveyPreview } from './common/SurveyPreview.js';\n\nclass FormPreview {\n    constructor() {\n        this.form = document.getElementById('previewForm');\n        this.submitBtn = document.getElementById('submitBtn');\n        this.surveyPreview = new SurveyPreview('#previewForm', 'Form Preview');\n        this.init();\n    }\n\n    init() {\n        console.log('Form Preview initialized');\n        this.setupEventListeners();\n    }\n\n    setupEventListeners() {\n        this.form.addEventListener('submit', this.handleSubmit.bind(this));\n        this.submitBtn.addEventListener('click', this.handleButtonClick.bind(this));\n    }\n\n    handleSubmit(event) {\n        console.log('Form submitted:', event);\n        // Form will submit to the 'submit' action\n    }\n\n    handleButtonClick(event) {\n        console.log('Submit button clicked:', event.target);\n    }\n\n    validateForm() {\n        // Form validation logic\n        return true;\n    }\n}\n\n// Initialize when DOM is loaded\ndocument.addEventListener('DOMContentLoaded', () => {\n    new FormPreview();\n});"
  },
  "type": "normal",
  "task": "Class SingleSelectionQuestion (file 'common/SingleSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), options (string array). Use radio as selection control whose value is the options index. Options are rendered in '.q-body'. Add a button (class 'add-single') in 'common/SurveyDesign.js', and click it to create a SingleSelectionQuestion (random title, unique name, 3 random options) whose root is prepended to the form. Click config panel button (class 'add-option') to add an option. In design page each option row (class 'option') in '.q-body', user can click button (class 'remove-option') to remove an option, click option text (class 'option-text') to edit it (contenteditable=true) in place."
}
```
        
        
*Response (6380 outputTokens):*


```js
common/SingleSelectionQuestion.js
import { Question } from './Question.js';

export class SingleSelectionQuestion extends Question {
    constructor(title, name, preview = false, options = []) {
        super(title, name, preview);
        this.options = options;
        this.renderOptions();
    }

    createConfigPanel() {
        const configPanel = document.createElement('div');
        configPanel.className = 'q-config';

        const addOptionButton = document.createElement('button');
        addOptionButton.className = 'add-option';
        addOptionButton.type = 'button';
        addOptionButton.textContent = 'Add Option';
        addOptionButton.addEventListener('click', () => {
            this.addOption();
        });

        const removeButton = document.createElement('button');
        removeButton.className = 'q-remove';
        removeButton.type = 'button';
        removeButton.textContent = 'Remove';
        removeButton.addEventListener('click', () => {
            this.root.remove();
        });

        configPanel.appendChild(addOptionButton);
        configPanel.appendChild(removeButton);
        return configPanel;
    }

    renderOptions() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';

        this.options.forEach((option, index) => {
            const optionRow = document.createElement('div');
            optionRow.className = 'option';

            const radio = document.createElement('input');
            radio.type = 'radio';
            radio.name = this.name;
            radio.value = index;
            radio.id = `${this.name}_${index}`;

            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = option;

            if (!this.preview) {
                optionText.contentEditable = 'true';
                optionText.addEventListener('blur', () => {
                    this.options[index] = optionText.textContent;
                });
                optionText.addEventListener('keydown', (e) => {
                    if (e.key === 'Enter') {
                        e.preventDefault();
                        optionText.blur();
                    }
                });

                const removeOptionButton = document.createElement('button');
                removeOptionButton.className = 'remove-option';
                removeOptionButton.type = 'button';
                removeOptionButton.textContent = 'Remove';
                removeOptionButton.addEventListener('click', () => {
                    this.removeOption(index);
                });

                optionRow.appendChild(radio);
                optionRow.appendChild(optionText);
                optionRow.appendChild(removeOptionButton);
            } else {
                const label = document.createElement('label');
                label.htmlFor = radio.id;
                label.appendChild(radio);
                label.appendChild(optionText);
                optionRow.appendChild(label);
            }

            body.appendChild(optionRow);
        });
    }

    addOption() {
        const randomOptions = [
            'Option A',
            'Option B',
            'Option C',
            'Yes',
            'No',
            'Maybe',
            'Agree',
            'Disagree',
            'Other',
            'None'
        ];
        
        const randomOption = randomOptions[Math.floor(Math.random() * randomOptions.length)];
        this.options.push(randomOption);
        this.renderOptions();
    }

    removeOption(index) {
        if (this.options.length > 1) {
            this.options.splice(index, 1);
            this.renderOptions();
        }
    }
}
```
  
  

```js
common/SurveyDesign.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';

export class SurveyDesign {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        this.questionCounter = 0;
        this.init();
    }

    init() {
        this.createAddQuestionButton();
        this.createAddSingleButton();
        this.createSaveButton();
        this.createPreviewButton();
    }

    createAddQuestionButton() {
        const addButton = document.createElement('button');
        addButton.textContent = 'Add Question';
        addButton.className = 'add-question';
        addButton.type = 'button';
        
        addButton.addEventListener('click', this.handleAddQuestion.bind(this));
        
        this.form.appendChild(addButton);
    }

    createAddSingleButton() {
        const addSingleButton = document.createElement('button');
        addSingleButton.textContent = 'Add Single Selection';
        addSingleButton.className = 'add-single';
        addSingleButton.type = 'button';
        
        addSingleButton.addEventListener('click', this.handleAddSingleSelection.bind(this));
        
        this.form.appendChild(addSingleButton);
    }

    createSaveButton() {
        const saveButton = document.createElement('button');
        saveButton.textContent = 'Save';
        saveButton.className = 'save';
        saveButton.type = 'button';
        
        saveButton.addEventListener('click', this.handleSave.bind(this));
        
        this.form.appendChild(saveButton);
    }

    createPreviewButton() {
        const previewButton = document.createElement('button');
        previewButton.textContent = 'Preview';
        previewButton.className = 'preview';
        previewButton.type = 'button';
        
        previewButton.addEventListener('click', this.handlePreview.bind(this));
        
        this.form.appendChild(previewButton);
    }

    handleAddQuestion() {
        this.questionCounter++;
        const randomTitles = [
            'Personal Information',
            'Contact Details',
            'Preferences',
            'Feedback',
            'Experience',
            'Demographics',
            'Skills',
            'Education',
            'Background',
            'Comments'
        ];
        
        const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)];
        const uniqueName = `question_${this.questionCounter}_${Date.now()}`;
        
        const question = new Question(randomTitle, uniqueName, false);
        
        this.prependQuestion(question);
    }

    handleAddSingleSelection() {
        this.questionCounter++;
        const randomTitles = [
            'Personal Information',
            'Contact Details',
            'Preferences',
            'Feedback',
            'Experience',
            'Demographics',
            'Skills',
            'Education',
            'Background',
            'Comments'
        ];
        
        const randomOptions = [
            ['Option A', 'Option B', 'Option C'],
            ['Yes', 'No', 'Maybe'],
            ['Agree', 'Disagree', 'Neutral'],
            ['Good', 'Fair', 'Poor'],
            ['High', 'Medium', 'Low'],
            ['Always', 'Sometimes', 'Never'],
            ['Easy', 'Moderate', 'Difficult'],
            ['Excellent', 'Good', 'Average'],
            ['Very Satisfied', 'Satisfied', 'Dissatisfied'],
            ['Beginner', 'Intermediate', 'Expert']
        ];
        
        const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)];
        const randomOptionSet = randomOptions[Math.floor(Math.random() * randomOptions.length)];
        const uniqueName = `single_${this.questionCounter}_${Date.now()}`;
        
        const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, [...randomOptionSet]);
        
        this.prependQuestion(question);
    }

    handleSave() {
        const surveyData = this.getSurveyData();
        localStorage.setItem('data', JSON.stringify(surveyData));
    }

    handlePreview() {
        this.handleSave();
        window.open('preview.html', '_blank');
    }

    getSurveyData() {
        const questions = [];
        const questionElements = this.form.querySelectorAll('.q');
        
        questionElements.forEach(questionElement => {
            const title = questionElement.querySelector('.q-title').textContent;
            const name = questionElement.id;
            
            const optionElements = questionElement.querySelectorAll('.option-text');
            if (optionElements.length > 0) {
                const options = Array.from(optionElements).map(el => el.textContent);
                questions.push({
                    className: 'SingleSelectionQuestion',
                    title: title,
                    name: name,
                    options: options
                });
            } else {
                questions.push({
                    className: 'Question',
                    title: title,
                    name: name
                });
            }
        });

        return {
            title: this.title,
            questions: questions
        };
    }

    prependQuestion(question) {
        this.form.insertBefore(question.root, this.form.firstChild);
    }

    appendQuestion(question) {
        const addButton = this.form.querySelector('.add-question');
        if (addButton) {
            this.form.insertBefore(question.root, addButton);
        } else {
            this.form.appendChild(question.root);
        }
    }
}
```
  
  

```js
common/SurveyPreview.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';

export class SurveyPreview {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        this.init();
    }

    init() {
        this.loadFromStorage();
    }

    loadFromStorage() {
        const data = localStorage.getItem('data');
        if (data) {
            const surveyData = JSON.parse(data);
            this.renderQuestions(surveyData.questions);
        }
    }

    renderQuestions(questions) {
        questions.forEach(questionData => {
            let question;
            if (questionData.className === 'SingleSelectionQuestion') {
                question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options);
            } else {
                question = new Question(questionData.title, questionData.name, true);
            }
            this.appendQuestion(question);
        });
    }

    prependQuestion(question) {
        this.form.insertBefore(question.root, this.form.firstChild);
    }

    appendQuestion(question) {
        const submitBtn = this.form.querySelector('#submitBtn');
        if (submitBtn) {
            this.form.insertBefore(question.root, submitBtn);
        } else {
            this.form.appendChild(question.root);
        }
    }
}
```
  
  

```css
design.css
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f5f5;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
}

main {
    flex: 1;
    max-width: 800px;
    margin: 0 auto;
    padding: 2rem;
    width: 100%;
}

h1 {
    color: #2c3e50;
    margin-bottom: 2rem;
    text-align: center;
    font-size: 2.5rem;
    font-weight: 300;
}

#designForm {
    background: white;
    border-radius: 8px;
    padding: 2rem;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    border: 1px solid #e1e8ed;
    min-height: 400px;
    position: relative;
}

#designForm:empty::before {
    content: "Design your form here...";
    color: #999;
    font-style: italic;
    position: absolute;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);
    pointer-events: none;
}

.q {
    border: 1px solid #ddd;
    border-radius: 6px;
    margin-bottom: 1rem;
    padding: 1rem;
    background: #fafafa;
    position: relative;
}

.q-title {
    font-weight: 600;
    color: #2c3e50;
    padding: 0 0.5rem;
}

.q-title[contenteditable="true"] {
    cursor: text;
    outline: none;
    background: rgba(102, 126, 234, 0.05);
    border-radius: 4px;
    padding: 0.25rem 0.5rem;
}

.q-title[contenteditable="true"]:focus {
    background: rgba(102, 126, 234, 0.1);
    box-shadow: 0 0 0 2px rgba(102, 126, 234, 0.3);
}

.q-body {
    margin-top: 1rem;
    min-height: 40px;
    background: white;
    border-radius: 4px;
    padding: 0.5rem;
    border: 1px solid #eee;
}

.q-config {
    position: absolute;
    top: 0.5rem;
    right: 0.5rem;
}

.add-option {
    background: #28a745;
    color: white;
    border: none;
    padding: 4px 8px;
    font-size: 12px;
    border-radius: 4px;
    cursor: pointer;
    transition: background 0.2s;
    margin-right: 4px;
    min-height: 24px;
    min-width: 24px;
}

.add-option:hover {
    background: #218838;
}

.add-option:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.q-remove {
    background: #dc3545;
    color: white;
    border: none;
    padding: 4px 8px;
    font-size: 12px;
    border-radius: 4px;
    cursor: pointer;
    transition: background 0.2s;
    min-height: 24px;
    min-width: 24px;
}

.q-remove:hover {
    background: #c82333;
}

.q-remove:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.option {
    display: flex;
    align-items: center;
    margin-bottom: 0.5rem;
    gap: 0.5rem;
}

.option input[type="radio"] {
    margin-right: 0.5rem;
}

.option-text {
    flex: 1;
    cursor: text;
}

.option-text[contenteditable="true"] {
    outline: none;
    background: rgba(102, 126, 234, 0.05);
    border-radius: 4px;
    padding: 0.25rem 0.5rem;
}

.option-text[contenteditable="true"]:focus {
    background: rgba(102, 126, 234, 0.1);
    box-shadow: 0 0 0 2px rgba(102, 126, 234, 0.3);
}

.remove-option {
    background: #dc3545;
    color: white;
    border: none;
    padding: 2px 6px;
    font-size: 10px;
    border-radius: 3px;
    cursor: pointer;
    transition: background 0.2s;
    min-height: 20px;
    min-width: 20px;
}

.remove-option:hover {
    background: #c82333;
}

.remove-option:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.add-question {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border: none;
    padding: 12px 24px;
    font-size: 16px;
    font-weight: 500;
    border-radius: 6px;
    cursor: pointer;
    transition: all 0.3s ease;
    min-width: 120px;
    min-height: 44px;
    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);
    margin-right: 0.5rem;
    margin-bottom: 0.5rem;
}

.add-question:hover {
    transform: translateY(-1px);
    box-shadow: 0 4px 12px rgba(102, 126, 234, 0.35);
}

.add-question:active {
    transform: translateY(0);
    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);
}

.add-question:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.add-single {
    background: linear-gradient(135deg, #17a2b8 0%, #138496 100%);
    color: white;
    border: none;
    padding: 12px 24px;
    font-size: 16px;
    font-weight: 500;
    border-radius: 6px;
    cursor: pointer;
    transition: all 0.3s ease;
    min-width: 120px;
    min-height: 44px;
    box-shadow: 0 2px 4px rgba(23, 162, 184, 0.25);
    margin-right: 0.5rem;
    margin-bottom: 0.5rem;
}

.add-single:hover {
    transform: translateY(-1px);
    box-shadow: 0 4px 12px rgba(23, 162, 184, 0.35);
}

.add-single:active {
    transform: translateY(0);
    box-shadow: 0 2px 4px rgba(23, 162, 184, 0.25);
}

.add-single:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.save {
    background: #28a745;
    color: white;
    border: none;
    padding: 12px 24px;
    font-size: 16px;
    font-weight: 500;
    border-radius: 6px;
    cursor: pointer;
    transition: all 0.3s ease;
    min-width: 120px;
    min-height: 44px;
    margin-right: 0.5rem;
    margin-bottom: 0.5rem;
}

.save:hover {
    background: #218838;
    transform: translateY(-1px);
}

.save:active {
    transform: translateY(0);
}

.save:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.preview {
    background: #ffc107;
    color: #212529;
    border: none;
    padding: 12px 24px;
    font-size: 16px;
    font-weight: 500;
    border-radius: 6px;
    cursor: pointer;
    transition: all 0.3s ease;
    min-width: 120px;
    min-height: 44px;
    margin-bottom: 0.5rem;
}

.preview:hover {
    background: #e0a800;
    transform: translateY(-1px);
}

.preview:active {
    transform: translateY(0);
}

.preview:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

@media (max-width: 768px) {
    main {
        padding: 1rem;
    }
    
    h1 {
        font-size: 2rem;
    }
    
    #designForm {
        padding: 1.5rem;
    }
    
    .add-question,
    .add-single,
    .save,
    .preview {
        width: 100%;
        padding: 14px 24px;
        margin-right: 0;
        margin-bottom: 1rem;
    }
}
```
  
  

```css
preview.css
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f8f9fa;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
}

main {
    flex: 1;
    max-width: 800px;
    margin: 0 auto;
    padding: 2rem;
    width: 100%;
}

h1 {
    color: #2c3e50;
    margin-bottom: 2rem;
    text-align: center;
    font-size: 2.5rem;
    font-weight: 300;
}

#previewForm {
    background: white;
    border-radius: 8px;
    padding: 2rem;
    box-shadow: 0 2px 15px rgba(0, 0, 0, 0.08);
    border: 1px solid #dee2e6;
    min-height: 400px;
    position: relative;
}

.q {
    border: 1px solid #ddd;
    border-radius: 6px;
    margin-bottom: 1rem;
    padding: 1rem;
    background: #fafafa;
}

.q-title {
    font-weight: 600;
    color: #2c3e50;
    padding: 0 0.5rem;
}

.q-body {
    margin-top: 1rem;
    min-height: 40px;
    background: white;
    border-radius: 4px;
    padding: 0.5rem;
    border: 1px solid #eee;
}

.q-config {
    display: none;
}

.option {
    display: flex;
    align-items: center;
    margin-bottom: 0.5rem;
    gap: 0.5rem;
}

.option label {
    display: flex;
    align-items: center;
    cursor: pointer;
    flex: 1;
}

.option input[type="radio"] {
    margin-right: 0.5rem;
}

.option-text {
    flex: 1;
}

#submitBtn {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border: none;
    padding: 12px 24px;
    font-size: 16px;
    font-weight: 500;
    border-radius: 6px;
    cursor: pointer;
    transition: all 0.3s ease;
    min-width: 120px;
    min-height: 44px;
    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);
}

#submitBtn:hover {
    transform: translateY(-1px);
    box-shadow: 0 4px 12px rgba(102, 126, 234, 0.35);
}

#submitBtn:active {
    transform: translateY(0);
    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);
}

#submitBtn:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

@media (max-width: 768px) {
    main {
        padding: 1rem;
    }
    
    h1 {
        font-size: 2rem;
    }
    
    #previewForm {
        padding: 1.5rem;
    }
    
    #submitBtn {
        width: 100%;
        padding: 14px 24px;
    }
}
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/survey@0.0.1 test
> npx @web-bench/test-util 6
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec 
Running 22 tests using 6 workers
  1) [chromium] › test/task-6.spec.js:51:1 › SingleSelectionQuestion preview submit ────────────────
    Error: expect(received).toBe(expected) // Object.is equality
    Expected: "2"
    Received: null
      59 |
      60 |   await interceptNetworkAndAbort(previewPage, async (searchParams) => {
    > 61 |     await expect(searchParams.get(name)).toBe('2')
         |                                          ^
      62 |   })
      63 |   await previewPage.locator(`input[name="${name}"]`).nth(2).check()
      64 |   await submit(previewPage)
        at tests (./task-6.spec.js:61:42)
        at ./util/index.js:25:11
    Error Context: test-results/task-6-SingleSelectionQuestion-preview-submit-chromium/error-context.md
  1 failed
    [chromium] › test/task-6.spec.js:51:1 › SingleSelectionQuestion preview submit ─────────────────
  21 passed (1.9s)



#### 2nd Attempt ❌
        
*Description:*
Class SingleSelectionQuestion (file 'common/SingleSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), options (string array). Use radio as selection control whose value is the options index. Options are rendered in '.q-body'. Add a button (class 'add-single') in 'common/SurveyDesign.js', and click it to create a SingleSelectionQuestion (random title, unique name, 3 random options) whose root is prepended to the form. Click config panel button (class 'add-option') to add an option. In design page each option row (class 'option') in '.q-body', user can click button (class 'remove-option') to remove an option, click option text (class 'option-text') to edit it (contenteditable=true) in place.
        

*Screenshot:*
![screenshot-task-6-1](./task-6-2.png)

        
    
*Request (12538 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n        this.root = this.createRoot();\n    }\n\n    createRoot() {\n        const fieldset = document.createElement('fieldset');\n        fieldset.className = 'q';\n        fieldset.id = this.name;\n\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = this.title;\n        \n        if (!this.preview) {\n            legend.contentEditable = 'true';\n            legend.addEventListener('blur', () => {\n                this.title = legend.textContent;\n            });\n            legend.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                    legend.blur();\n                }\n            });\n        }\n\n        const body = document.createElement('div');\n        body.className = 'q-body';\n\n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n\n        if (!this.preview) {\n            const configPanel = this.createConfigPanel();\n            fieldset.appendChild(configPanel);\n        }\n\n        return fieldset;\n    }\n\n    createConfigPanel() {\n        const configPanel = document.createElement('div');\n        configPanel.className = 'q-config';\n\n        const removeButton = document.createElement('button');\n        removeButton.className = 'q-remove';\n        removeButton.type = 'button';\n        removeButton.textContent = 'Remove';\n        removeButton.addEventListener('click', () => {\n            this.root.remove();\n        });\n\n        configPanel.appendChild(removeButton);\n        return configPanel;\n    }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        this.renderOptions();\n    }\n\n    createConfigPanel() {\n        const configPanel = document.createElement('div');\n        configPanel.className = 'q-config';\n\n        const addOptionButton = document.createElement('button');\n        addOptionButton.className = 'add-option';\n        addOptionButton.type = 'button';\n        addOptionButton.textContent = 'Add Option';\n        addOptionButton.addEventListener('click', () => {\n            this.addOption();\n        });\n\n        const removeButton = document.createElement('button');\n        removeButton.className = 'q-remove';\n        removeButton.type = 'button';\n        removeButton.textContent = 'Remove';\n        removeButton.addEventListener('click', () => {\n            this.root.remove();\n        });\n\n        configPanel.appendChild(addOptionButton);\n        configPanel.appendChild(removeButton);\n        return configPanel;\n    }\n\n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n\n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n\n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.value = index;\n            radio.id = `${this.name}_${index}`;\n\n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n\n            if (!this.preview) {\n                optionText.contentEditable = 'true';\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                optionText.addEventListener('keydown', (e) => {\n                    if (e.key === 'Enter') {\n                        e.preventDefault();\n                        optionText.blur();\n                    }\n                });\n\n                const removeOptionButton = document.createElement('button');\n                removeOptionButton.className = 'remove-option';\n                removeOptionButton.type = 'button';\n                removeOptionButton.textContent = 'Remove';\n                removeOptionButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n\n                optionRow.appendChild(radio);\n                optionRow.appendChild(optionText);\n                optionRow.appendChild(removeOptionButton);\n            } else {\n                const label = document.createElement('label');\n                label.htmlFor = radio.id;\n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n\n            body.appendChild(optionRow);\n        });\n    }\n\n    addOption() {\n        const randomOptions = [\n            'Option A',\n            'Option B',\n            'Option C',\n            'Yes',\n            'No',\n            'Maybe',\n            'Agree',\n            'Disagree',\n            'Other',\n            'None'\n        ];\n        \n        const randomOption = randomOptions[Math.floor(Math.random() * randomOptions.length)];\n        this.options.push(randomOption);\n        this.renderOptions();\n    }\n\n    removeOption(index) {\n        if (this.options.length > 1) {\n            this.options.splice(index, 1);\n            this.renderOptions();\n        }\n    }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\n\nexport class SurveyDesign {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        this.questionCounter = 0;\n        this.init();\n    }\n\n    init() {\n        this.createAddQuestionButton();\n        this.createAddSingleButton();\n        this.createSaveButton();\n        this.createPreviewButton();\n    }\n\n    createAddQuestionButton() {\n        const addButton = document.createElement('button');\n        addButton.textContent = 'Add Question';\n        addButton.className = 'add-question';\n        addButton.type = 'button';\n        \n        addButton.addEventListener('click', this.handleAddQuestion.bind(this));\n        \n        this.form.appendChild(addButton);\n    }\n\n    createAddSingleButton() {\n        const addSingleButton = document.createElement('button');\n        addSingleButton.textContent = 'Add Single Selection';\n        addSingleButton.className = 'add-single';\n        addSingleButton.type = 'button';\n        \n        addSingleButton.addEventListener('click', this.handleAddSingleSelection.bind(this));\n        \n        this.form.appendChild(addSingleButton);\n    }\n\n    createSaveButton() {\n        const saveButton = document.createElement('button');\n        saveButton.textContent = 'Save';\n        saveButton.className = 'save';\n        saveButton.type = 'button';\n        \n        saveButton.addEventListener('click', this.handleSave.bind(this));\n        \n        this.form.appendChild(saveButton);\n    }\n\n    createPreviewButton() {\n        const previewButton = document.createElement('button');\n        previewButton.textContent = 'Preview';\n        previewButton.className = 'preview';\n        previewButton.type = 'button';\n        \n        previewButton.addEventListener('click', this.handlePreview.bind(this));\n        \n        this.form.appendChild(previewButton);\n    }\n\n    handleAddQuestion() {\n        this.questionCounter++;\n        const randomTitles = [\n            'Personal Information',\n            'Contact Details',\n            'Preferences',\n            'Feedback',\n            'Experience',\n            'Demographics',\n            'Skills',\n            'Education',\n            'Background',\n            'Comments'\n        ];\n        \n        const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)];\n        const uniqueName = `question_${this.questionCounter}_${Date.now()}`;\n        \n        const question = new Question(randomTitle, uniqueName, false);\n        \n        this.prependQuestion(question);\n    }\n\n    handleAddSingleSelection() {\n        this.questionCounter++;\n        const randomTitles = [\n            'Personal Information',\n            'Contact Details',\n            'Preferences',\n            'Feedback',\n            'Experience',\n            'Demographics',\n            'Skills',\n            'Education',\n            'Background',\n            'Comments'\n        ];\n        \n        const randomOptions = [\n            ['Option A', 'Option B', 'Option C'],\n            ['Yes', 'No', 'Maybe'],\n            ['Agree', 'Disagree', 'Neutral'],\n            ['Good', 'Fair', 'Poor'],\n            ['High', 'Medium', 'Low'],\n            ['Always', 'Sometimes', 'Never'],\n            ['Easy', 'Moderate', 'Difficult'],\n            ['Excellent', 'Good', 'Average'],\n            ['Very Satisfied', 'Satisfied', 'Dissatisfied'],\n            ['Beginner', 'Intermediate', 'Expert']\n        ];\n        \n        const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)];\n        const randomOptionSet = randomOptions[Math.floor(Math.random() * randomOptions.length)];\n        const uniqueName = `single_${this.questionCounter}_${Date.now()}`;\n        \n        const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, [...randomOptionSet]);\n        \n        this.prependQuestion(question);\n    }\n\n    handleSave() {\n        const surveyData = this.getSurveyData();\n        localStorage.setItem('data', JSON.stringify(surveyData));\n    }\n\n    handlePreview() {\n        this.handleSave();\n        window.open('preview.html', '_blank');\n    }\n\n    getSurveyData() {\n        const questions = [];\n        const questionElements = this.form.querySelectorAll('.q');\n        \n        questionElements.forEach(questionElement => {\n            const title = questionElement.querySelector('.q-title').textContent;\n            const name = questionElement.id;\n            \n            const optionElements = questionElement.querySelectorAll('.option-text');\n            if (optionElements.length > 0) {\n                const options = Array.from(optionElements).map(el => el.textContent);\n                questions.push({\n                    className: 'SingleSelectionQuestion',\n                    title: title,\n                    name: name,\n                    options: options\n                });\n            } else {\n                questions.push({\n                    className: 'Question',\n                    title: title,\n                    name: name\n                });\n            }\n        });\n\n        return {\n            title: this.title,\n            questions: questions\n        };\n    }\n\n    prependQuestion(question) {\n        this.form.insertBefore(question.root, this.form.firstChild);\n    }\n\n    appendQuestion(question) {\n        const addButton = this.form.querySelector('.add-question');\n        if (addButton) {\n            this.form.insertBefore(question.root, addButton);\n        } else {\n            this.form.appendChild(question.root);\n        }\n    }\n}",
    "common/SurveyPreview.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\n\nexport class SurveyPreview {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        this.init();\n    }\n\n    init() {\n        this.loadFromStorage();\n    }\n\n    loadFromStorage() {\n        const data = localStorage.getItem('data');\n        if (data) {\n            const surveyData = JSON.parse(data);\n            this.renderQuestions(surveyData.questions);\n        }\n    }\n\n    renderQuestions(questions) {\n        questions.forEach(questionData => {\n            let question;\n            if (questionData.className === 'SingleSelectionQuestion') {\n                question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options);\n            } else {\n                question = new Question(questionData.title, questionData.name, true);\n            }\n            this.appendQuestion(question);\n        });\n    }\n\n    prependQuestion(question) {\n        this.form.insertBefore(question.root, this.form.firstChild);\n    }\n\n    appendQuestion(question) {\n        const submitBtn = this.form.querySelector('#submitBtn');\n        if (submitBtn) {\n            this.form.insertBefore(question.root, submitBtn);\n        } else {\n            this.form.appendChild(question.root);\n        }\n    }\n}",
    "design.css": "* {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\nbody {\n    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    min-height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\nmain {\n    flex: 1;\n    max-width: 800px;\n    margin: 0 auto;\n    padding: 2rem;\n    width: 100%;\n}\n\nh1 {\n    color: #2c3e50;\n    margin-bottom: 2rem;\n    text-align: center;\n    font-size: 2.5rem;\n    font-weight: 300;\n}\n\n#designForm {\n    background: white;\n    border-radius: 8px;\n    padding: 2rem;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    border: 1px solid #e1e8ed;\n    min-height: 400px;\n    position: relative;\n}\n\n#designForm:empty::before {\n    content: \"Design your form here...\";\n    color: #999;\n    font-style: italic;\n    position: absolute;\n    top: 50%;\n    left: 50%;\n    transform: translate(-50%, -50%);\n    pointer-events: none;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 6px;\n    margin-bottom: 1rem;\n    padding: 1rem;\n    background: #fafafa;\n    position: relative;\n}\n\n.q-title {\n    font-weight: 600;\n    color: #2c3e50;\n    padding: 0 0.5rem;\n}\n\n.q-title[contenteditable=\"true\"] {\n    cursor: text;\n    outline: none;\n    background: rgba(102, 126, 234, 0.05);\n    border-radius: 4px;\n    padding: 0.25rem 0.5rem;\n}\n\n.q-title[contenteditable=\"true\"]:focus {\n    background: rgba(102, 126, 234, 0.1);\n    box-shadow: 0 0 0 2px rgba(102, 126, 234, 0.3);\n}\n\n.q-body {\n    margin-top: 1rem;\n    min-height: 40px;\n    background: white;\n    border-radius: 4px;\n    padding: 0.5rem;\n    border: 1px solid #eee;\n}\n\n.q-config {\n    position: absolute;\n    top: 0.5rem;\n    right: 0.5rem;\n}\n\n.add-option {\n    background: #28a745;\n    color: white;\n    border: none;\n    padding: 4px 8px;\n    font-size: 12px;\n    border-radius: 4px;\n    cursor: pointer;\n    transition: background 0.2s;\n    margin-right: 4px;\n    min-height: 24px;\n    min-width: 24px;\n}\n\n.add-option:hover {\n    background: #218838;\n}\n\n.add-option:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.q-remove {\n    background: #dc3545;\n    color: white;\n    border: none;\n    padding: 4px 8px;\n    font-size: 12px;\n    border-radius: 4px;\n    cursor: pointer;\n    transition: background 0.2s;\n    min-height: 24px;\n    min-width: 24px;\n}\n\n.q-remove:hover {\n    background: #c82333;\n}\n\n.q-remove:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.option {\n    display: flex;\n    align-items: center;\n    margin-bottom: 0.5rem;\n    gap: 0.5rem;\n}\n\n.option input[type=\"radio\"] {\n    margin-right: 0.5rem;\n}\n\n.option-text {\n    flex: 1;\n    cursor: text;\n}\n\n.option-text[contenteditable=\"true\"] {\n    outline: none;\n    background: rgba(102, 126, 234, 0.05);\n    border-radius: 4px;\n    padding: 0.25rem 0.5rem;\n}\n\n.option-text[contenteditable=\"true\"]:focus {\n    background: rgba(102, 126, 234, 0.1);\n    box-shadow: 0 0 0 2px rgba(102, 126, 234, 0.3);\n}\n\n.remove-option {\n    background: #dc3545;\n    color: white;\n    border: none;\n    padding: 2px 6px;\n    font-size: 10px;\n    border-radius: 3px;\n    cursor: pointer;\n    transition: background 0.2s;\n    min-height: 20px;\n    min-width: 20px;\n}\n\n.remove-option:hover {\n    background: #c82333;\n}\n\n.remove-option:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.add-question {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    font-weight: 500;\n    border-radius: 6px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    min-width: 120px;\n    min-height: 44px;\n    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);\n    margin-right: 0.5rem;\n    margin-bottom: 0.5rem;\n}\n\n.add-question:hover {\n    transform: translateY(-1px);\n    box-shadow: 0 4px 12px rgba(102, 126, 234, 0.35);\n}\n\n.add-question:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);\n}\n\n.add-question:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.add-single {\n    background: linear-gradient(135deg, #17a2b8 0%, #138496 100%);\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    font-weight: 500;\n    border-radius: 6px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    min-width: 120px;\n    min-height: 44px;\n    box-shadow: 0 2px 4px rgba(23, 162, 184, 0.25);\n    margin-right: 0.5rem;\n    margin-bottom: 0.5rem;\n}\n\n.add-single:hover {\n    transform: translateY(-1px);\n    box-shadow: 0 4px 12px rgba(23, 162, 184, 0.35);\n}\n\n.add-single:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 4px rgba(23, 162, 184, 0.25);\n}\n\n.add-single:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.save {\n    background: #28a745;\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    font-weight: 500;\n    border-radius: 6px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    min-width: 120px;\n    min-height: 44px;\n    margin-right: 0.5rem;\n    margin-bottom: 0.5rem;\n}\n\n.save:hover {\n    background: #218838;\n    transform: translateY(-1px);\n}\n\n.save:active {\n    transform: translateY(0);\n}\n\n.save:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.preview {\n    background: #ffc107;\n    color: #212529;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    font-weight: 500;\n    border-radius: 6px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    min-width: 120px;\n    min-height: 44px;\n    margin-bottom: 0.5rem;\n}\n\n.preview:hover {\n    background: #e0a800;\n    transform: translateY(-1px);\n}\n\n.preview:active {\n    transform: translateY(0);\n}\n\n.preview:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n@media (max-width: 768px) {\n    main {\n        padding: 1rem;\n    }\n    \n    h1 {\n        font-size: 2rem;\n    }\n    \n    #designForm {\n        padding: 1.5rem;\n    }\n    \n    .add-question,\n    .add-single,\n    .save,\n    .preview {\n        width: 100%;\n        padding: 14px 24px;\n        margin-right: 0;\n        margin-bottom: 1rem;\n    }\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Designer</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <main>\n        <h1>Form Designer</h1>\n        <form id=\"designForm\">\n        </form>\n    </main>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\nclass FormDesigner {\n    constructor() {\n        this.form = document.getElementById('designForm');\n        this.surveyDesign = new SurveyDesign('#designForm', 'Form Designer');\n        this.init();\n    }\n\n    init() {\n        console.log('Form Designer initialized');\n        this.setupEventListeners();\n    }\n\n    setupEventListeners() {\n        // Event listeners for form design functionality\n        this.form.addEventListener('click', this.handleFormClick.bind(this));\n        this.form.addEventListener('input', this.handleFormInput.bind(this));\n    }\n\n    handleFormClick(event) {\n        console.log('Form clicked:', event.target);\n    }\n\n    handleFormInput(event) {\n        console.log('Form input changed:', event.target);\n    }\n}\n\n// Initialize when DOM is loaded\ndocument.addEventListener('DOMContentLoaded', () => {\n    new FormDesigner();\n});",
    "preview.css": "* {\n    box-sizing: border-box;\n    margin: 0;\n    padding: 0;\n}\n\nbody {\n    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f8f9fa;\n    min-height: 100vh;\n    display: flex;\n    flex-direction: column;\n}\n\nmain {\n    flex: 1;\n    max-width: 800px;\n    margin: 0 auto;\n    padding: 2rem;\n    width: 100%;\n}\n\nh1 {\n    color: #2c3e50;\n    margin-bottom: 2rem;\n    text-align: center;\n    font-size: 2.5rem;\n    font-weight: 300;\n}\n\n#previewForm {\n    background: white;\n    border-radius: 8px;\n    padding: 2rem;\n    box-shadow: 0 2px 15px rgba(0, 0, 0, 0.08);\n    border: 1px solid #dee2e6;\n    min-height: 400px;\n    position: relative;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 6px;\n    margin-bottom: 1rem;\n    padding: 1rem;\n    background: #fafafa;\n}\n\n.q-title {\n    font-weight: 600;\n    color: #2c3e50;\n    padding: 0 0.5rem;\n}\n\n.q-body {\n    margin-top: 1rem;\n    min-height: 40px;\n    background: white;\n    border-radius: 4px;\n    padding: 0.5rem;\n    border: 1px solid #eee;\n}\n\n.q-config {\n    display: none;\n}\n\n.option {\n    display: flex;\n    align-items: center;\n    margin-bottom: 0.5rem;\n    gap: 0.5rem;\n}\n\n.option label {\n    display: flex;\n    align-items: center;\n    cursor: pointer;\n    flex: 1;\n}\n\n.option input[type=\"radio\"] {\n    margin-right: 0.5rem;\n}\n\n.option-text {\n    flex: 1;\n}\n\n#submitBtn {\n    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    font-size: 16px;\n    font-weight: 500;\n    border-radius: 6px;\n    cursor: pointer;\n    transition: all 0.3s ease;\n    min-width: 120px;\n    min-height: 44px;\n    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);\n}\n\n#submitBtn:hover {\n    transform: translateY(-1px);\n    box-shadow: 0 4px 12px rgba(102, 126, 234, 0.35);\n}\n\n#submitBtn:active {\n    transform: translateY(0);\n    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);\n}\n\n#submitBtn:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n@media (max-width: 768px) {\n    main {\n        padding: 1rem;\n    }\n    \n    h1 {\n        font-size: 2rem;\n    }\n    \n    #previewForm {\n        padding: 1.5rem;\n    }\n    \n    #submitBtn {\n        width: 100%;\n        padding: 14px 24px;\n    }\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <main>\n        <h1>Form Preview</h1>\n        <form id=\"previewForm\" action=\"submit\" method=\"post\">\n            <button type=\"submit\" id=\"submitBtn\">Submit</button>\n        </form>\n    </main>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "import { SurveyPreview } from './common/SurveyPreview.js';\n\nclass FormPreview {\n    constructor() {\n        this.form = document.getElementById('previewForm');\n        this.submitBtn = document.getElementById('submitBtn');\n        this.surveyPreview = new SurveyPreview('#previewForm', 'Form Preview');\n        this.init();\n    }\n\n    init() {\n        console.log('Form Preview initialized');\n        this.setupEventListeners();\n    }\n\n    setupEventListeners() {\n        this.form.addEventListener('submit', this.handleSubmit.bind(this));\n        this.submitBtn.addEventListener('click', this.handleButtonClick.bind(this));\n    }\n\n    handleSubmit(event) {\n        console.log('Form submitted:', event);\n        // Form will submit to the 'submit' action\n    }\n\n    handleButtonClick(event) {\n        console.log('Submit button clicked:', event.target);\n    }\n\n    validateForm() {\n        // Form validation logic\n        return true;\n    }\n}\n\n// Initialize when DOM is loaded\ndocument.addEventListener('DOMContentLoaded', () => {\n    new FormPreview();\n});"
  },
  "type": "normal",
  "task": "Class SingleSelectionQuestion (file 'common/SingleSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), options (string array). Use radio as selection control whose value is the options index. Options are rendered in '.q-body'. Add a button (class 'add-single') in 'common/SurveyDesign.js', and click it to create a SingleSelectionQuestion (random title, unique name, 3 random options) whose root is prepended to the form. Click config panel button (class 'add-option') to add an option. In design page each option row (class 'option') in '.q-body', user can click button (class 'remove-option') to remove an option, click option text (class 'option-text') to edit it (contenteditable=true) in place.",
  "error": "> @web-bench/survey@0.0.1 test\n> npx @web-bench/test-util 6\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec \nRunning 22 tests using 6 workers\n  1) [chromium] › test/task-6.spec.js:51:1 › SingleSelectionQuestion preview submit ────────────────\n    Error: expect(received).toBe(expected) // Object.is equality\n    Expected: \"2\"\n    Received: null\n      59 |\n      60 |   await interceptNetworkAndAbort(previewPage, async (searchParams) => {\n    > 61 |     await expect(searchParams.get(name)).toBe('2')\n         |                                          ^\n      62 |   })\n      63 |   await previewPage.locator(`input[name=\"${name}\"]`).nth(2).check()\n      64 |   await submit(previewPage)\n        at tests (./task-6.spec.js:61:42)\n        at ./util/index.js:25:11\n    Error Context: test-results/task-6-SingleSelectionQuestion-preview-submit-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-6.spec.js:51:1 › SingleSelectionQuestion preview submit ─────────────────\n  21 passed (1.9s)"
}
```
        
        
*Response (7899 outputTokens):*


```js
common/Question.js
export class Question {
    constructor(title, name, preview = false) {
        this.title = title;
        this.name = name;
        this.preview = preview;
        this.root = this.createRoot();
    }

    createRoot() {
        const fieldset = document.createElement('fieldset');
        fieldset.className = 'q';
        fieldset.id = this.name;

        const legend = document.createElement('legend');
        legend.className = 'q-title';
        legend.textContent = this.title;
        
        if (!this.preview) {
            legend.contentEditable = 'true';
            legend.addEventListener('blur', () => {
                this.title = legend.textContent;
            });
            legend.addEventListener('keydown', (e) => {
                if (e.key === 'Enter') {
                    e.preventDefault();
                    legend.blur();
                }
            });
        }

        const body = document.createElement('div');
        body.className = 'q-body';

        fieldset.appendChild(legend);
        fieldset.appendChild(body);

        if (!this.preview) {
            const configPanel = this.createConfigPanel();
            fieldset.appendChild(configPanel);
        }

        return fieldset;
    }

    createConfigPanel() {
        const configPanel = document.createElement('div');
        configPanel.className = 'q-config';

        const removeButton = document.createElement('button');
        removeButton.className = 'q-remove';
        removeButton.type = 'button';
        removeButton.textContent = 'Remove';
        removeButton.addEventListener('click', () => {
            this.root.remove();
        });

        configPanel.appendChild(removeButton);
        return configPanel;
    }
}
```
  
  

```js
common/SingleSelectionQuestion.js
import { Question } from './Question.js';

export class SingleSelectionQuestion extends Question {
    constructor(title, name, preview = false, options = []) {
        super(title, name, preview);
        this.options = options;
        this.renderOptions();
    }

    createConfigPanel() {
        const configPanel = document.createElement('div');
        configPanel.className = 'q-config';

        const addOptionButton = document.createElement('button');
        addOptionButton.className = 'add-option';
        addOptionButton.type = 'button';
        addOptionButton.textContent = 'Add Option';
        addOptionButton.addEventListener('click', () => {
            this.addOption();
        });

        const removeButton = document.createElement('button');
        removeButton.className = 'q-remove';
        removeButton.type = 'button';
        removeButton.textContent = 'Remove';
        removeButton.addEventListener('click', () => {
            this.root.remove();
        });

        configPanel.appendChild(addOptionButton);
        configPanel.appendChild(removeButton);
        return configPanel;
    }

    renderOptions() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';

        this.options.forEach((option, index) => {
            const optionRow = document.createElement('div');
            optionRow.className = 'option';

            const radio = document.createElement('input');
            radio.type = 'radio';
            radio.name = this.name;
            radio.value = index.toString();
            radio.id = `${this.name}_${index}`;

            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = option;

            if (!this.preview) {
                optionText.contentEditable = 'true';
                optionText.addEventListener('blur', () => {
                    this.options[index] = optionText.textContent;
                });
                optionText.addEventListener('keydown', (e) => {
                    if (e.key === 'Enter') {
                        e.preventDefault();
                        optionText.blur();
                    }
                });

                const removeOptionButton = document.createElement('button');
                removeOptionButton.className = 'remove-option';
                removeOptionButton.type = 'button';
                removeOptionButton.textContent = 'Remove';
                removeOptionButton.addEventListener('click', () => {
                    this.removeOption(index);
                });

                optionRow.appendChild(radio);
                optionRow.appendChild(optionText);
                optionRow.appendChild(removeOptionButton);
            } else {
                const label = document.createElement('label');
                label.htmlFor = radio.id;
                label.appendChild(radio);
                label.appendChild(optionText);
                optionRow.appendChild(label);
            }

            body.appendChild(optionRow);
        });
    }

    addOption() {
        const randomOptions = [
            'Option A',
            'Option B',
            'Option C',
            'Yes',
            'No',
            'Maybe',
            'Agree',
            'Disagree',
            'Other',
            'None'
        ];
        
        const randomOption = randomOptions[Math.floor(Math.random() * randomOptions.length)];
        this.options.push(randomOption);
        this.renderOptions();
    }

    removeOption(index) {
        if (this.options.length > 1) {
            this.options.splice(index, 1);
            this.renderOptions();
        }
    }
}
```
  
  

```js
common/SurveyDesign.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';

export class SurveyDesign {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        this.questionCounter = 0;
        this.init();
    }

    init() {
        this.createAddQuestionButton();
        this.createAddSingleButton();
        this.createSaveButton();
        this.createPreviewButton();
    }

    createAddQuestionButton() {
        const addButton = document.createElement('button');
        addButton.textContent = 'Add Question';
        addButton.className = 'add-question';
        addButton.type = 'button';
        
        addButton.addEventListener('click', this.handleAddQuestion.bind(this));
        
        this.form.appendChild(addButton);
    }

    createAddSingleButton() {
        const addSingleButton = document.createElement('button');
        addSingleButton.textContent = 'Add Single Selection';
        addSingleButton.className = 'add-single';
        addSingleButton.type = 'button';
        
        addSingleButton.addEventListener('click', this.handleAddSingleSelection.bind(this));
        
        this.form.appendChild(addSingleButton);
    }

    createSaveButton() {
        const saveButton = document.createElement('button');
        saveButton.textContent = 'Save';
        saveButton.className = 'save';
        saveButton.type = 'button';
        
        saveButton.addEventListener('click', this.handleSave.bind(this));
        
        this.form.appendChild(saveButton);
    }

    createPreviewButton() {
        const previewButton = document.createElement('button');
        previewButton.textContent = 'Preview';
        previewButton.className = 'preview';
        previewButton.type = 'button';
        
        previewButton.addEventListener('click', this.handlePreview.bind(this));
        
        this.form.appendChild(previewButton);
    }

    handleAddQuestion() {
        this.questionCounter++;
        const randomTitles = [
            'Personal Information',
            'Contact Details',
            'Preferences',
            'Feedback',
            'Experience',
            'Demographics',
            'Skills',
            'Education',
            'Background',
            'Comments'
        ];
        
        const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)];
        const uniqueName = `question_${this.questionCounter}_${Date.now()}`;
        
        const question = new Question(randomTitle, uniqueName, false);
        
        this.prependQuestion(question);
    }

    handleAddSingleSelection() {
        this.questionCounter++;
        const randomTitles = [
            'Personal Information',
            'Contact Details',
            'Preferences',
            'Feedback',
            'Experience',
            'Demographics',
            'Skills',
            'Education',
            'Background',
            'Comments'
        ];
        
        const randomOptions = [
            ['Option A', 'Option B', 'Option C'],
            ['Yes', 'No', 'Maybe'],
            ['Agree', 'Disagree', 'Neutral'],
            ['Good', 'Fair', 'Poor'],
            ['High', 'Medium', 'Low'],
            ['Always', 'Sometimes', 'Never'],
            ['Easy', 'Moderate', 'Difficult'],
            ['Excellent', 'Good', 'Average'],
            ['Very Satisfied', 'Satisfied', 'Dissatisfied'],
            ['Beginner', 'Intermediate', 'Expert']
        ];
        
        const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)];
        const randomOptionSet = randomOptions[Math.floor(Math.random() * randomOptions.length)];
        const uniqueName = `single_${this.questionCounter}_${Date.now()}`;
        
        const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, [...randomOptionSet]);
        
        this.prependQuestion(question);
    }

    handleSave() {
        const surveyData = this.getSurveyData();
        localStorage.setItem('data', JSON.stringify(surveyData));
    }

    handlePreview() {
        this.handleSave();
        window.open('preview.html', '_blank');
    }

    getSurveyData() {
        const questions = [];
        const questionElements = this.form.querySelectorAll('.q');
        
        questionElements.forEach(questionElement => {
            const title = questionElement.querySelector('.q-title').textContent;
            const name = questionElement.id;
            
            const optionElements = questionElement.querySelectorAll('.option-text');
            if (optionElements.length > 0) {
                const options = Array.from(optionElements).map(el => el.textContent);
                questions.push({
                    className: 'SingleSelectionQuestion',
                    title: title,
                    name: name,
                    options: options
                });
            } else {
                questions.push({
                    className: 'Question',
                    title: title,
                    name: name
                });
            }
        });

        return {
            title: this.title,
            questions: questions
        };
    }

    prependQuestion(question) {
        this.form.insertBefore(question.root, this.form.firstChild);
    }

    appendQuestion(question) {
        const addButton = this.form.querySelector('.add-question');
        if (addButton) {
            this.form.insertBefore(question.root, addButton);
        } else {
            this.form.appendChild(question.root);
        }
    }
}
```
  
  

```js
common/SurveyPreview.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';

export class SurveyPreview {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        this.init();
    }

    init() {
        this.loadFromStorage();
    }

    loadFromStorage() {
        const data = localStorage.getItem('data');
        if (data) {
            const surveyData = JSON.parse(data);
            this.renderQuestions(surveyData.questions);
        }
    }

    renderQuestions(questions) {
        questions.forEach(questionData => {
            let question;
            if (questionData.className === 'SingleSelectionQuestion') {
                question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options);
            } else {
                question = new Question(questionData.title, questionData.name, true);
            }
            this.appendQuestion(question);
        });
    }

    prependQuestion(question) {
        this.form.insertBefore(question.root, this.form.firstChild);
    }

    appendQuestion(question) {
        const submitBtn = this.form.querySelector('#submitBtn');
        if (submitBtn) {
            this.form.insertBefore(question.root, submitBtn);
        } else {
            this.form.appendChild(question.root);
        }
    }
}
```
  
  

```css
design.css
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f5f5;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
}

main {
    flex: 1;
    max-width: 800px;
    margin: 0 auto;
    padding: 2rem;
    width: 100%;
}

h1 {
    color: #2c3e50;
    margin-bottom: 2rem;
    text-align: center;
    font-size: 2.5rem;
    font-weight: 300;
}

#designForm {
    background: white;
    border-radius: 8px;
    padding: 2rem;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    border: 1px solid #e1e8ed;
    min-height: 400px;
    position: relative;
}

#designForm:empty::before {
    content: "Design your form here...";
    color: #999;
    font-style: italic;
    position: absolute;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);
    pointer-events: none;
}

.q {
    border: 1px solid #ddd;
    border-radius: 6px;
    margin-bottom: 1rem;
    padding: 1rem;
    background: #fafafa;
    position: relative;
}

.q-title {
    font-weight: 600;
    color: #2c3e50;
    padding: 0 0.5rem;
}

.q-title[contenteditable="true"] {
    cursor: text;
    outline: none;
    background: rgba(102, 126, 234, 0.05);
    border-radius: 4px;
    padding: 0.25rem 0.5rem;
}

.q-title[contenteditable="true"]:focus {
    background: rgba(102, 126, 234, 0.1);
    box-shadow: 0 0 0 2px rgba(102, 126, 234, 0.3);
}

.q-body {
    margin-top: 1rem;
    min-height: 40px;
    background: white;
    border-radius: 4px;
    padding: 0.5rem;
    border: 1px solid #eee;
}

.q-config {
    position: absolute;
    top: 0.5rem;
    right: 0.5rem;
}

.add-option {
    background: #28a745;
    color: white;
    border: none;
    padding: 4px 8px;
    font-size: 12px;
    border-radius: 4px;
    cursor: pointer;
    transition: background 0.2s;
    margin-right: 4px;
    min-height: 24px;
    min-width: 24px;
}

.add-option:hover {
    background: #218838;
}

.add-option:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.q-remove {
    background: #dc3545;
    color: white;
    border: none;
    padding: 4px 8px;
    font-size: 12px;
    border-radius: 4px;
    cursor: pointer;
    transition: background 0.2s;
    min-height: 24px;
    min-width: 24px;
}

.q-remove:hover {
    background: #c82333;
}

.q-remove:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.option {
    display: flex;
    align-items: center;
    margin-bottom: 0.5rem;
    gap: 0.5rem;
}

.option input[type="radio"] {
    margin-right: 0.5rem;
}

.option-text {
    flex: 1;
    cursor: text;
}

.option-text[contenteditable="true"] {
    outline: none;
    background: rgba(102, 126, 234, 0.05);
    border-radius: 4px;
    padding: 0.25rem 0.5rem;
}

.option-text[contenteditable="true"]:focus {
    background: rgba(102, 126, 234, 0.1);
    box-shadow: 0 0 0 2px rgba(102, 126, 234, 0.3);
}

.remove-option {
    background: #dc3545;
    color: white;
    border: none;
    padding: 2px 6px;
    font-size: 10px;
    border-radius: 3px;
    cursor: pointer;
    transition: background 0.2s;
    min-height: 20px;
    min-width: 20px;
}

.remove-option:hover {
    background: #c82333;
}

.remove-option:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.add-question {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border: none;
    padding: 12px 24px;
    font-size: 16px;
    font-weight: 500;
    border-radius: 6px;
    cursor: pointer;
    transition: all 0.3s ease;
    min-width: 120px;
    min-height: 44px;
    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);
    margin-right: 0.5rem;
    margin-bottom: 0.5rem;
}

.add-question:hover {
    transform: translateY(-1px);
    box-shadow: 0 4px 12px rgba(102, 126, 234, 0.35);
}

.add-question:active {
    transform: translateY(0);
    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);
}

.add-question:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.add-single {
    background: linear-gradient(135deg, #17a2b8 0%, #138496 100%);
    color: white;
    border: none;
    padding: 12px 24px;
    font-size: 16px;
    font-weight: 500;
    border-radius: 6px;
    cursor: pointer;
    transition: all 0.3s ease;
    min-width: 120px;
    min-height: 44px;
    box-shadow: 0 2px 4px rgba(23, 162, 184, 0.25);
    margin-right: 0.5rem;
    margin-bottom: 0.5rem;
}

.add-single:hover {
    transform: translateY(-1px);
    box-shadow: 0 4px 12px rgba(23, 162, 184, 0.35);
}

.add-single:active {
    transform: translateY(0);
    box-shadow: 0 2px 4px rgba(23, 162, 184, 0.25);
}

.add-single:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.save {
    background: #28a745;
    color: white;
    border: none;
    padding: 12px 24px;
    font-size: 16px;
    font-weight: 500;
    border-radius: 6px;
    cursor: pointer;
    transition: all 0.3s ease;
    min-width: 120px;
    min-height: 44px;
    margin-right: 0.5rem;
    margin-bottom: 0.5rem;
}

.save:hover {
    background: #218838;
    transform: translateY(-1px);
}

.save:active {
    transform: translateY(0);
}

.save:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.preview {
    background: #ffc107;
    color: #212529;
    border: none;
    padding: 12px 24px;
    font-size: 16px;
    font-weight: 500;
    border-radius: 6px;
    cursor: pointer;
    transition: all 0.3s ease;
    min-width: 120px;
    min-height: 44px;
    margin-bottom: 0.5rem;
}

.preview:hover {
    background: #e0a800;
    transform: translateY(-1px);
}

.preview:active {
    transform: translateY(0);
}

.preview:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

@media (max-width: 768px) {
    main {
        padding: 1rem;
    }
    
    h1 {
        font-size: 2rem;
    }
    
    #designForm {
        padding: 1.5rem;
    }
    
    .add-question,
    .add-single,
    .save,
    .preview {
        width: 100%;
        padding: 14px 24px;
        margin-right: 0;
        margin-bottom: 1rem;
    }
}
```
  
  

```html
design.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Designer</title>
    <link rel="stylesheet" href="design.css">
</head>
<body>
    <main>
        <h1>Form Designer</h1>
        <form id="designForm">
        </form>
    </main>
    <script type="module" src="design.js"></script>
</body>
</html>
```
  
  

```js
design.js
import { SurveyDesign } from './common/SurveyDesign.js';

class FormDesigner {
    constructor() {
        this.form = document.getElementById('designForm');
        this.surveyDesign = new SurveyDesign('#designForm', 'Form Designer');
        this.init();
    }

    init() {
        console.log('Form Designer initialized');
        this.setupEventListeners();
    }

    setupEventListeners() {
        // Event listeners for form design functionality
        this.form.addEventListener('click', this.handleFormClick.bind(this));
        this.form.addEventListener('input', this.handleFormInput.bind(this));
    }

    handleFormClick(event) {
        console.log('Form clicked:', event.target);
    }

    handleFormInput(event) {
        console.log('Form input changed:', event.target);
    }
}

// Initialize when DOM is loaded
document.addEventListener('DOMContentLoaded', () => {
    new FormDesigner();
});
```
  
  

```css
preview.css
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f8f9fa;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
}

main {
    flex: 1;
    max-width: 800px;
    margin: 0 auto;
    padding: 2rem;
    width: 100%;
}

h1 {
    color: #2c3e50;
    margin-bottom: 2rem;
    text-align: center;
    font-size: 2.5rem;
    font-weight: 300;
}

#previewForm {
    background: white;
    border-radius: 8px;
    padding: 2rem;
    box-shadow: 0 2px 15px rgba(0, 0, 0, 0.08);
    border: 1px solid #dee2e6;
    min-height: 400px;
    position: relative;
}

.q {
    border: 1px solid #ddd;
    border-radius: 6px;
    margin-bottom: 1rem;
    padding: 1rem;
    background: #fafafa;
}

.q-title {
    font-weight: 600;
    color: #2c3e50;
    padding: 0 0.5rem;
}

.q-body {
    margin-top: 1rem;
    min-height: 40px;
    background: white;
    border-radius: 4px;
    padding: 0.5rem;
    border: 1px solid #eee;
}

.q-config {
    display: none;
}

.option {
    display: flex;
    align-items: center;
    margin-bottom: 0.5rem;
    gap: 0.5rem;
}

.option label {
    display: flex;
    align-items: center;
    cursor: pointer;
    flex: 1;
}

.option input[type="radio"] {
    margin-right: 0.5rem;
}

.option-text {
    flex: 1;
}

#submitBtn {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border: none;
    padding: 12px 24px;
    font-size: 16px;
    font-weight: 500;
    border-radius: 6px;
    cursor: pointer;
    transition: all 0.3s ease;
    min-width: 120px;
    min-height: 44px;
    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);
}

#submitBtn:hover {
    transform: translateY(-1px);
    box-shadow: 0 4px 12px rgba(102, 126, 234, 0.35);
}

#submitBtn:active {
    transform: translateY(0);
    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.25);
}

#submitBtn:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

@media (max-width: 768px) {
    main {
        padding: 1rem;
    }
    
    h1 {
        font-size: 2rem;
    }
    
    #previewForm {
        padding: 1.5rem;
    }
    
    #submitBtn {
        width: 100%;
        padding: 14px 24px;
    }
}
```
  
  

```html
preview.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Preview</title>
    <link rel="stylesheet" href="preview.css">
</head>
<body>
    <main>
        <h1>Form Preview</h1>
        <form id="previewForm" action="submit" method="post">
            <button type="submit" id="submitBtn">Submit</button>
        </form>
    </main>
    <script type="module" src="preview.js"></script>
</body>
</html>
```
  
  

```js
preview.js
import { SurveyPreview } from './common/SurveyPreview.js';

class FormPreview {
    constructor() {
        this.form = document.getElementById('previewForm');
        this.submitBtn = document.getElementById('submitBtn');
        this.surveyPreview = new SurveyPreview('#previewForm', 'Form Preview');
        this.init();
    }

    init() {
        console.log('Form Preview initialized');
        this.setupEventListeners();
    }

    setupEventListeners() {
        this.form.addEventListener('submit', this.handleSubmit.bind(this));
        this.submitBtn.addEventListener('click', this.handleButtonClick.bind(this));
    }

    handleSubmit(event) {
        console.log('Form submitted:', event);
        // Form will submit to the 'submit' action
    }

    handleButtonClick(event) {
        console.log('Submit button clicked:', event.target);
    }

    validateForm() {
        // Form validation logic
        return true;
    }
}

// Initialize when DOM is loaded
document.addEventListener('DOMContentLoaded', () => {
    new FormPreview();
});
```
  
  

```

radio.value = index.toString();
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/survey@0.0.1 test
> npx @web-bench/test-util 6
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec 
Running 22 tests using 6 workers
  1) [chromium] › test/task-6.spec.js:51:1 › SingleSelectionQuestion preview submit ────────────────
    Error: expect(received).toBe(expected) // Object.is equality
    Expected: "2"
    Received: null
      59 |
      60 |   await interceptNetworkAndAbort(previewPage, async (searchParams) => {
    > 61 |     await expect(searchParams.get(name)).toBe('2')
         |                                          ^
      62 |   })
      63 |   await previewPage.locator(`input[name="${name}"]`).nth(2).check()
      64 |   await submit(previewPage)
        at tests (./task-6.spec.js:61:42)
        at ./util/index.js:25:11
    Error Context: test-results/task-6-SingleSelectionQuestion-preview-submit-chromium/error-context.md
  1 failed
    [chromium] › test/task-6.spec.js:51:1 › SingleSelectionQuestion preview submit ─────────────────
  21 passed (1.6s)


			  
			  
