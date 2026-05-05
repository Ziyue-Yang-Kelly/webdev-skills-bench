
	  
# Evaluation Report for Form
  
* Model: claude-4-0-sonnet-latest


* Tasks: 20
  
* Exported: 2026/04/20 11:42:30
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 40% |
|pass@2 | 40% |
|error@1 | 5% |
|inputTokens|90217|
|outputTokens|36459|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|init|✅ |- | 4298 | 799 |
|task-1|✅ |- | 5097 | 400 |
|task-2|✅ |- | 5282 | 1356 |
|task-3|✅ |- | 5961 | 1462 |
|task-4|✅ |- | 6317 | 1702 |
|task-5|✅ |- | 6845 | 2982 |
|task-6|✅ |- | 8338 | 4038 |
|task-7|✅ |- | 10534 | 4003 |
|task-8|✅ |- | 12140 | 4720 |
|task-9|❌ |❌ | 29703 | 15796 |

  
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

        
    
*Request (4298 inputTokens):*
        
```json
{
  "files": {},
  "type": "init",
  "task": "Generate a page with HTML/CSS/JS (ES module) files. 'index.js' and 'index.css' are used by 'index.html'. There is a form (action is 'submit') element in page. There is a submit button in the form. Do not add more elements to the form.\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: index.css,index.html,index.js"
}
```
        
        
*Response (799 outputTokens):*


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
    <main>
        <h1>Contact Form</h1>
        <form action="submit" method="post">
            <button type="submit">Submit</button>
        </form>
    </main>
    <script type="module" src="index.js"></script>
</body>
</html>
```
  
  

```css
index.css
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f5f5;
    padding: 2rem;
}

main {
    max-width: 600px;
    margin: 0 auto;
    background-color: white;
    padding: 2rem;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

h1 {
    margin-bottom: 1.5rem;
    color: #2c3e50;
    text-align: center;
}

form {
    display: flex;
    justify-content: center;
}

button[type="submit"] {
    background-color: #007bff;
    color: white;
    border: none;
    padding: 12px 24px;
    border-radius: 4px;
    font-size: 16px;
    cursor: pointer;
    transition: background-color 0.3s ease;
    min-width: 44px;
    min-height: 44px;
}

button[type="submit"]:hover {
    background-color: #0056b3;
}

button[type="submit"]:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

button[type="submit"]:active {
    background-color: #004085;
    transform: translateY(1px);
}
```
  
  

```js
index.js
document.addEventListener('DOMContentLoaded', () => {
    const form = document.querySelector('form');
    const submitButton = document.querySelector('button[type="submit"]');

    form.addEventListener('submit', (event) => {
        event.preventDefault();
        
        submitButton.textContent = 'Submitting...';
        submitButton.disabled = true;
        
        setTimeout(() => {
            submitButton.textContent = 'Submit';
            submitButton.disabled = false;
            console.log('Form submitted successfully');
        }, 2000);
    });

    submitButton.addEventListener('click', () => {
        console.log('Submit button clicked');
    });
});
```
  
  





			  
			  

### task-1
				
#### 1st Attempt ✅
        
*Description:*
JS class Question constructor params are: title (string), name (string), and has a member 'root'. 'Question.root' is a fieldset (class 'q', id equals to param name) contains a title legend (class 'q-title') and a body container (class 'q-body'). Save codes to es-module 'common/Question.js' imported by 'index.js'. Create a Question instance (title 'sample empty question') and prepend its root to the form, save codes to 'index.js'.
        

*Screenshot:*
![screenshot-task-1-0](./task-1-1.png)

        
    
*Request (5097 inputTokens):*
        
```json
{
  "files": {
    "index.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nbody {\n    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    padding: 2rem;\n}\n\nmain {\n    max-width: 600px;\n    margin: 0 auto;\n    background-color: white;\n    padding: 2rem;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n}\n\nh1 {\n    margin-bottom: 1.5rem;\n    color: #2c3e50;\n    text-align: center;\n}\n\nform {\n    display: flex;\n    justify-content: center;\n}\n\nbutton[type=\"submit\"] {\n    background-color: #007bff;\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    border-radius: 4px;\n    font-size: 16px;\n    cursor: pointer;\n    transition: background-color 0.3s ease;\n    min-width: 44px;\n    min-height: 44px;\n}\n\nbutton[type=\"submit\"]:hover {\n    background-color: #0056b3;\n}\n\nbutton[type=\"submit\"]:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\nbutton[type=\"submit\"]:active {\n    background-color: #004085;\n    transform: translateY(1px);\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <main>\n        <h1>Contact Form</h1>\n        <form action=\"submit\" method=\"post\">\n            <button type=\"submit\">Submit</button>\n        </form>\n    </main>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "document.addEventListener('DOMContentLoaded', () => {\n    const form = document.querySelector('form');\n    const submitButton = document.querySelector('button[type=\"submit\"]');\n\n    form.addEventListener('submit', (event) => {\n        event.preventDefault();\n        \n        submitButton.textContent = 'Submitting...';\n        submitButton.disabled = true;\n        \n        setTimeout(() => {\n            submitButton.textContent = 'Submit';\n            submitButton.disabled = false;\n            console.log('Form submitted successfully');\n        }, 2000);\n    });\n\n    submitButton.addEventListener('click', () => {\n        console.log('Submit button clicked');\n    });\n});"
  },
  "type": "normal",
  "task": "JS class Question constructor params are: title (string), name (string), and has a member 'root'. 'Question.root' is a fieldset (class 'q', id equals to param name) contains a title legend (class 'q-title') and a body container (class 'q-body'). Save codes to es-module 'common/Question.js' imported by 'index.js'. Create a Question instance (title 'sample empty question') and prepend its root to the form, save codes to 'index.js'."
}
```
        
        
*Response (400 outputTokens):*


```js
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
  
  

```js
index.js
import { Question } from './common/Question.js';

document.addEventListener('DOMContentLoaded', () => {
    const form = document.querySelector('form');
    const submitButton = document.querySelector('button[type="submit"]');

    const question = new Question('sample empty question', 'sample-empty-question');
    form.prepend(question.root);

    form.addEventListener('submit', (event) => {
        event.preventDefault();
        
        submitButton.textContent = 'Submitting...';
        submitButton.disabled = true;
        
        setTimeout(() => {
            submitButton.textContent = 'Submit';
            submitButton.disabled = false;
            console.log('Form submitted successfully');
        }, 2000);
    });

    submitButton.addEventListener('click', () => {
        console.log('Submit button clicked');
    });
});
```
  
  





			  
			  

### task-2
				
#### 1st Attempt ✅
        
*Description:*
Class SingleSelectionQuestion (file 'common/SingleSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Use radio as selection control whose value is the options index. Create a SingleSelectionQuestion with random title, 'single1' name and 3 random options. Prepend it to the form.
        

*Screenshot:*
![screenshot-task-2-0](./task-2-1.png)

        
    
*Request (5282 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = this.createRoot();\n    }\n\n    createRoot() {\n        const fieldset = document.createElement('fieldset');\n        fieldset.className = 'q';\n        fieldset.id = this.name;\n\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = this.title;\n\n        const body = document.createElement('div');\n        body.className = 'q-body';\n\n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n\n        return fieldset;\n    }\n}",
    "index.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nbody {\n    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    padding: 2rem;\n}\n\nmain {\n    max-width: 600px;\n    margin: 0 auto;\n    background-color: white;\n    padding: 2rem;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n}\n\nh1 {\n    margin-bottom: 1.5rem;\n    color: #2c3e50;\n    text-align: center;\n}\n\nform {\n    display: flex;\n    justify-content: center;\n}\n\nbutton[type=\"submit\"] {\n    background-color: #007bff;\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    border-radius: 4px;\n    font-size: 16px;\n    cursor: pointer;\n    transition: background-color 0.3s ease;\n    min-width: 44px;\n    min-height: 44px;\n}\n\nbutton[type=\"submit\"]:hover {\n    background-color: #0056b3;\n}\n\nbutton[type=\"submit\"]:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\nbutton[type=\"submit\"]:active {\n    background-color: #004085;\n    transform: translateY(1px);\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <main>\n        <h1>Contact Form</h1>\n        <form action=\"submit\" method=\"post\">\n            <button type=\"submit\">Submit</button>\n        </form>\n    </main>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import { Question } from './common/Question.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n    const form = document.querySelector('form');\n    const submitButton = document.querySelector('button[type=\"submit\"]');\n\n    const question = new Question('sample empty question', 'sample-empty-question');\n    form.prepend(question.root);\n\n    form.addEventListener('submit', (event) => {\n        event.preventDefault();\n        \n        submitButton.textContent = 'Submitting...';\n        submitButton.disabled = true;\n        \n        setTimeout(() => {\n            submitButton.textContent = 'Submit';\n            submitButton.disabled = false;\n            console.log('Form submitted successfully');\n        }, 2000);\n    });\n\n    submitButton.addEventListener('click', () => {\n        console.log('Submit button clicked');\n    });\n});"
  },
  "type": "normal",
  "task": "Class SingleSelectionQuestion (file 'common/SingleSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Use radio as selection control whose value is the options index. Create a SingleSelectionQuestion with random title, 'single1' name and 3 random options. Prepend it to the form."
}
```
        
        
*Response (1356 outputTokens):*


```js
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
            const label = document.createElement('label');
            label.className = 'option-label';
            
            const radio = document.createElement('input');
            radio.type = 'radio';
            radio.name = this.name;
            radio.value = index;
            radio.id = `${this.name}-${index}`;
            
            const text = document.createElement('span');
            text.textContent = option;
            
            label.appendChild(radio);
            label.appendChild(text);
            body.appendChild(label);
        });
    }
}
```
  
  

```js
index.js
import { Question } from './common/Question.js';
import { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';

document.addEventListener('DOMContentLoaded', () => {
    const form = document.querySelector('form');
    const submitButton = document.querySelector('button[type="submit"]');

    const question = new Question('sample empty question', 'sample-empty-question');
    form.prepend(question.root);

    const singleSelectionQuestion = new SingleSelectionQuestion(
        'What is your favorite programming language?',
        'single1',
        ['JavaScript', 'Python', 'Java']
    );
    form.prepend(singleSelectionQuestion.root);

    form.addEventListener('submit', (event) => {
        event.preventDefault();
        
        submitButton.textContent = 'Submitting...';
        submitButton.disabled = true;
        
        setTimeout(() => {
            submitButton.textContent = 'Submit';
            submitButton.disabled = false;
            console.log('Form submitted successfully');
        }, 2000);
    });

    submitButton.addEventListener('click', () => {
        console.log('Submit button clicked');
    });
});
```
  
  

```css
index.css
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f5f5;
    padding: 2rem;
}

main {
    max-width: 600px;
    margin: 0 auto;
    background-color: white;
    padding: 2rem;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

h1 {
    margin-bottom: 1.5rem;
    color: #2c3e50;
    text-align: center;
}

form {
    display: flex;
    flex-direction: column;
    gap: 1.5rem;
}

.q {
    border: 1px solid #ddd;
    border-radius: 6px;
    padding: 1rem;
    background-color: #fafafa;
}

.q-title {
    font-weight: 600;
    color: #2c3e50;
    margin-bottom: 0.75rem;
}

.q-body {
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
}

.option-label {
    display: flex;
    align-items: center;
    gap: 0.5rem;
    cursor: pointer;
    padding: 0.5rem;
    border-radius: 4px;
    transition: background-color 0.2s ease;
    min-height: 44px;
}

.option-label:hover {
    background-color: #f0f0f0;
}

.option-label input[type="radio"] {
    width: 18px;
    height: 18px;
    cursor: pointer;
}

.option-label input[type="radio"]:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

button[type="submit"] {
    background-color: #007bff;
    color: white;
    border: none;
    padding: 12px 24px;
    border-radius: 4px;
    font-size: 16px;
    cursor: pointer;
    transition: background-color 0.3s ease;
    min-width: 44px;
    min-height: 44px;
    align-self: center;
}

button[type="submit"]:hover {
    background-color: #0056b3;
}

button[type="submit"]:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

button[type="submit"]:active {
    background-color: #004085;
    transform: translateY(1px);
}

button[type="submit"]:disabled {
    background-color: #6c757d;
    cursor: not-allowed;
    transform: none;
}
```
  
  





			  
			  

### task-3
				
#### 1st Attempt ✅
        
*Description:*
Class MultiSelectionQuestion (file 'common/MultiSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Selection control value is the options index. Create a MultipleSelectionQuestion with random title, 'multi1' name and 3 random options. Prepend it to the form.
        

*Screenshot:*
![screenshot-task-3-0](./task-3-1.png)

        
    
*Request (5961 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = this.createRoot();\n    }\n\n    createRoot() {\n        const fieldset = document.createElement('fieldset');\n        fieldset.className = 'q';\n        fieldset.id = this.name;\n\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = this.title;\n\n        const body = document.createElement('div');\n        body.className = 'q-body';\n\n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n\n        return fieldset;\n    }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n\n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'option-label';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.value = index;\n            radio.id = `${this.name}-${index}`;\n            \n            const text = document.createElement('span');\n            text.textContent = option;\n            \n            label.appendChild(radio);\n            label.appendChild(text);\n            body.appendChild(label);\n        });\n    }\n}",
    "index.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nbody {\n    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    padding: 2rem;\n}\n\nmain {\n    max-width: 600px;\n    margin: 0 auto;\n    background-color: white;\n    padding: 2rem;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n}\n\nh1 {\n    margin-bottom: 1.5rem;\n    color: #2c3e50;\n    text-align: center;\n}\n\nform {\n    display: flex;\n    flex-direction: column;\n    gap: 1.5rem;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 6px;\n    padding: 1rem;\n    background-color: #fafafa;\n}\n\n.q-title {\n    font-weight: 600;\n    color: #2c3e50;\n    margin-bottom: 0.75rem;\n}\n\n.q-body {\n    display: flex;\n    flex-direction: column;\n    gap: 0.5rem;\n}\n\n.option-label {\n    display: flex;\n    align-items: center;\n    gap: 0.5rem;\n    cursor: pointer;\n    padding: 0.5rem;\n    border-radius: 4px;\n    transition: background-color 0.2s ease;\n    min-height: 44px;\n}\n\n.option-label:hover {\n    background-color: #f0f0f0;\n}\n\n.option-label input[type=\"radio\"] {\n    width: 18px;\n    height: 18px;\n    cursor: pointer;\n}\n\n.option-label input[type=\"radio\"]:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\nbutton[type=\"submit\"] {\n    background-color: #007bff;\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    border-radius: 4px;\n    font-size: 16px;\n    cursor: pointer;\n    transition: background-color 0.3s ease;\n    min-width: 44px;\n    min-height: 44px;\n    align-self: center;\n}\n\nbutton[type=\"submit\"]:hover {\n    background-color: #0056b3;\n}\n\nbutton[type=\"submit\"]:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\nbutton[type=\"submit\"]:active {\n    background-color: #004085;\n    transform: translateY(1px);\n}\n\nbutton[type=\"submit\"]:disabled {\n    background-color: #6c757d;\n    cursor: not-allowed;\n    transform: none;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <main>\n        <h1>Contact Form</h1>\n        <form action=\"submit\" method=\"post\">\n            <button type=\"submit\">Submit</button>\n        </form>\n    </main>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import { Question } from './common/Question.js';\nimport { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n    const form = document.querySelector('form');\n    const submitButton = document.querySelector('button[type=\"submit\"]');\n\n    const question = new Question('sample empty question', 'sample-empty-question');\n    form.prepend(question.root);\n\n    const singleSelectionQuestion = new SingleSelectionQuestion(\n        'What is your favorite programming language?',\n        'single1',\n        ['JavaScript', 'Python', 'Java']\n    );\n    form.prepend(singleSelectionQuestion.root);\n\n    form.addEventListener('submit', (event) => {\n        event.preventDefault();\n        \n        submitButton.textContent = 'Submitting...';\n        submitButton.disabled = true;\n        \n        setTimeout(() => {\n            submitButton.textContent = 'Submit';\n            submitButton.disabled = false;\n            console.log('Form submitted successfully');\n        }, 2000);\n    });\n\n    submitButton.addEventListener('click', () => {\n        console.log('Submit button clicked');\n    });\n});"
  },
  "type": "normal",
  "task": "Class MultiSelectionQuestion (file 'common/MultiSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Selection control value is the options index. Create a MultipleSelectionQuestion with random title, 'multi1' name and 3 random options. Prepend it to the form."
}
```
        
        
*Response (1462 outputTokens):*


```js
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
            const label = document.createElement('label');
            label.className = 'option-label';
            
            const checkbox = document.createElement('input');
            checkbox.type = 'checkbox';
            checkbox.name = this.name;
            checkbox.value = index;
            checkbox.id = `${this.name}-${index}`;
            
            const text = document.createElement('span');
            text.textContent = option;
            
            label.appendChild(checkbox);
            label.appendChild(text);
            body.appendChild(label);
        });
    }
}
```
  
  

```js
index.js
import { Question } from './common/Question.js';
import { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';

document.addEventListener('DOMContentLoaded', () => {
    const form = document.querySelector('form');
    const submitButton = document.querySelector('button[type="submit"]');

    const question = new Question('sample empty question', 'sample-empty-question');
    form.prepend(question.root);

    const singleSelectionQuestion = new SingleSelectionQuestion(
        'What is your favorite programming language?',
        'single1',
        ['JavaScript', 'Python', 'Java']
    );
    form.prepend(singleSelectionQuestion.root);

    const multiSelectionQuestion = new MultiSelectionQuestion(
        'Which technologies do you use?',
        'multi1',
        ['React', 'Vue', 'Angular']
    );
    form.prepend(multiSelectionQuestion.root);

    form.addEventListener('submit', (event) => {
        event.preventDefault();
        
        submitButton.textContent = 'Submitting...';
        submitButton.disabled = true;
        
        setTimeout(() => {
            submitButton.textContent = 'Submit';
            submitButton.disabled = false;
            console.log('Form submitted successfully');
        }, 2000);
    });

    submitButton.addEventListener('click', () => {
        console.log('Submit button clicked');
    });
});
```
  
  

```css
index.css
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f5f5;
    padding: 2rem;
}

main {
    max-width: 600px;
    margin: 0 auto;
    background-color: white;
    padding: 2rem;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

h1 {
    margin-bottom: 1.5rem;
    color: #2c3e50;
    text-align: center;
}

form {
    display: flex;
    flex-direction: column;
    gap: 1.5rem;
}

.q {
    border: 1px solid #ddd;
    border-radius: 6px;
    padding: 1rem;
    background-color: #fafafa;
}

.q-title {
    font-weight: 600;
    color: #2c3e50;
    margin-bottom: 0.75rem;
}

.q-body {
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
}

.option-label {
    display: flex;
    align-items: center;
    gap: 0.5rem;
    cursor: pointer;
    padding: 0.5rem;
    border-radius: 4px;
    transition: background-color 0.2s ease;
    min-height: 44px;
}

.option-label:hover {
    background-color: #f0f0f0;
}

.option-label input[type="radio"],
.option-label input[type="checkbox"] {
    width: 18px;
    height: 18px;
    cursor: pointer;
}

.option-label input[type="radio"]:focus-visible,
.option-label input[type="checkbox"]:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

button[type="submit"] {
    background-color: #007bff;
    color: white;
    border: none;
    padding: 12px 24px;
    border-radius: 4px;
    font-size: 16px;
    cursor: pointer;
    transition: background-color 0.3s ease;
    min-width: 44px;
    min-height: 44px;
    align-self: center;
}

button[type="submit"]:hover {
    background-color: #0056b3;
}

button[type="submit"]:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

button[type="submit"]:active {
    background-color: #004085;
    transform: translateY(1px);
}

button[type="submit"]:disabled {
    background-color: #6c757d;
    cursor: not-allowed;
    transform: none;
}
```
  
  





			  
			  

### task-4
				
#### 1st Attempt ✅
        
*Description:*
Class OpenQuestion (file 'common/OpenQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), isMultilines (boolean). Create an OpenQuestion with random title, 'open1' name, single line. Create another OpenQuestion with random title, 'open2' name, multilines. Prepend open1 and open2 to the form.
        

*Screenshot:*
![screenshot-task-4-0](./task-4-1.png)

        
    
*Request (6317 inputTokens):*
        
```json
{
  "files": {
    "common/MultiSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n\n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'option-label';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.value = index;\n            checkbox.id = `${this.name}-${index}`;\n            \n            const text = document.createElement('span');\n            text.textContent = option;\n            \n            label.appendChild(checkbox);\n            label.appendChild(text);\n            body.appendChild(label);\n        });\n    }\n}",
    "common/Question.js": "export class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = this.createRoot();\n    }\n\n    createRoot() {\n        const fieldset = document.createElement('fieldset');\n        fieldset.className = 'q';\n        fieldset.id = this.name;\n\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = this.title;\n\n        const body = document.createElement('div');\n        body.className = 'q-body';\n\n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n\n        return fieldset;\n    }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n\n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'option-label';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.value = index;\n            radio.id = `${this.name}-${index}`;\n            \n            const text = document.createElement('span');\n            text.textContent = option;\n            \n            label.appendChild(radio);\n            label.appendChild(text);\n            body.appendChild(label);\n        });\n    }\n}",
    "index.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nbody {\n    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    padding: 2rem;\n}\n\nmain {\n    max-width: 600px;\n    margin: 0 auto;\n    background-color: white;\n    padding: 2rem;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n}\n\nh1 {\n    margin-bottom: 1.5rem;\n    color: #2c3e50;\n    text-align: center;\n}\n\nform {\n    display: flex;\n    flex-direction: column;\n    gap: 1.5rem;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 6px;\n    padding: 1rem;\n    background-color: #fafafa;\n}\n\n.q-title {\n    font-weight: 600;\n    color: #2c3e50;\n    margin-bottom: 0.75rem;\n}\n\n.q-body {\n    display: flex;\n    flex-direction: column;\n    gap: 0.5rem;\n}\n\n.option-label {\n    display: flex;\n    align-items: center;\n    gap: 0.5rem;\n    cursor: pointer;\n    padding: 0.5rem;\n    border-radius: 4px;\n    transition: background-color 0.2s ease;\n    min-height: 44px;\n}\n\n.option-label:hover {\n    background-color: #f0f0f0;\n}\n\n.option-label input[type=\"radio\"],\n.option-label input[type=\"checkbox\"] {\n    width: 18px;\n    height: 18px;\n    cursor: pointer;\n}\n\n.option-label input[type=\"radio\"]:focus-visible,\n.option-label input[type=\"checkbox\"]:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\nbutton[type=\"submit\"] {\n    background-color: #007bff;\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    border-radius: 4px;\n    font-size: 16px;\n    cursor: pointer;\n    transition: background-color 0.3s ease;\n    min-width: 44px;\n    min-height: 44px;\n    align-self: center;\n}\n\nbutton[type=\"submit\"]:hover {\n    background-color: #0056b3;\n}\n\nbutton[type=\"submit\"]:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\nbutton[type=\"submit\"]:active {\n    background-color: #004085;\n    transform: translateY(1px);\n}\n\nbutton[type=\"submit\"]:disabled {\n    background-color: #6c757d;\n    cursor: not-allowed;\n    transform: none;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <main>\n        <h1>Contact Form</h1>\n        <form action=\"submit\" method=\"post\">\n            <button type=\"submit\">Submit</button>\n        </form>\n    </main>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import { Question } from './common/Question.js';\nimport { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n    const form = document.querySelector('form');\n    const submitButton = document.querySelector('button[type=\"submit\"]');\n\n    const question = new Question('sample empty question', 'sample-empty-question');\n    form.prepend(question.root);\n\n    const singleSelectionQuestion = new SingleSelectionQuestion(\n        'What is your favorite programming language?',\n        'single1',\n        ['JavaScript', 'Python', 'Java']\n    );\n    form.prepend(singleSelectionQuestion.root);\n\n    const multiSelectionQuestion = new MultiSelectionQuestion(\n        'Which technologies do you use?',\n        'multi1',\n        ['React', 'Vue', 'Angular']\n    );\n    form.prepend(multiSelectionQuestion.root);\n\n    form.addEventListener('submit', (event) => {\n        event.preventDefault();\n        \n        submitButton.textContent = 'Submitting...';\n        submitButton.disabled = true;\n        \n        setTimeout(() => {\n            submitButton.textContent = 'Submit';\n            submitButton.disabled = false;\n            console.log('Form submitted successfully');\n        }, 2000);\n    });\n\n    submitButton.addEventListener('click', () => {\n        console.log('Submit button clicked');\n    });\n});"
  },
  "type": "normal",
  "task": "Class OpenQuestion (file 'common/OpenQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), isMultilines (boolean). Create an OpenQuestion with random title, 'open1' name, single line. Create another OpenQuestion with random title, 'open2' name, multilines. Prepend open1 and open2 to the form."
}
```
        
        
*Response (1702 outputTokens):*


```js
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
        
        const input = this.isMultilines ? 
            document.createElement('textarea') : 
            document.createElement('input');
        
        if (!this.isMultilines) {
            input.type = 'text';
        }
        
        input.name = this.name;
        input.id = this.name;
        input.className = 'question-input';
        
        if (this.isMultilines) {
            input.rows = 4;
        }
        
        body.appendChild(input);
    }
}
```
  
  

```js
index.js
import { Question } from './common/Question.js';
import { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';
import { OpenQuestion } from './common/OpenQuestion.js';

document.addEventListener('DOMContentLoaded', () => {
    const form = document.querySelector('form');
    const submitButton = document.querySelector('button[type="submit"]');

    const question = new Question('sample empty question', 'sample-empty-question');
    form.prepend(question.root);

    const singleSelectionQuestion = new SingleSelectionQuestion(
        'What is your favorite programming language?',
        'single1',
        ['JavaScript', 'Python', 'Java']
    );
    form.prepend(singleSelectionQuestion.root);

    const multiSelectionQuestion = new MultiSelectionQuestion(
        'Which technologies do you use?',
        'multi1',
        ['React', 'Vue', 'Angular']
    );
    form.prepend(multiSelectionQuestion.root);

    const openQuestion1 = new OpenQuestion(
        'What is your email address?',
        'open1',
        false
    );
    form.prepend(openQuestion1.root);

    const openQuestion2 = new OpenQuestion(
        'Please describe your experience with web development',
        'open2',
        true
    );
    form.prepend(openQuestion2.root);

    form.addEventListener('submit', (event) => {
        event.preventDefault();
        
        submitButton.textContent = 'Submitting...';
        submitButton.disabled = true;
        
        setTimeout(() => {
            submitButton.textContent = 'Submit';
            submitButton.disabled = false;
            console.log('Form submitted successfully');
        }, 2000);
    });

    submitButton.addEventListener('click', () => {
        console.log('Submit button clicked');
    });
});
```
  
  

```css
index.css
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f5f5;
    padding: 2rem;
}

main {
    max-width: 600px;
    margin: 0 auto;
    background-color: white;
    padding: 2rem;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

h1 {
    margin-bottom: 1.5rem;
    color: #2c3e50;
    text-align: center;
}

form {
    display: flex;
    flex-direction: column;
    gap: 1.5rem;
}

.q {
    border: 1px solid #ddd;
    border-radius: 6px;
    padding: 1rem;
    background-color: #fafafa;
}

.q-title {
    font-weight: 600;
    color: #2c3e50;
    margin-bottom: 0.75rem;
}

.q-body {
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
}

.option-label {
    display: flex;
    align-items: center;
    gap: 0.5rem;
    cursor: pointer;
    padding: 0.5rem;
    border-radius: 4px;
    transition: background-color 0.2s ease;
    min-height: 44px;
}

.option-label:hover {
    background-color: #f0f0f0;
}

.option-label input[type="radio"],
.option-label input[type="checkbox"] {
    width: 18px;
    height: 18px;
    cursor: pointer;
}

.option-label input[type="radio"]:focus-visible,
.option-label input[type="checkbox"]:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.question-input {
    width: 100%;
    padding: 12px;
    border: 1px solid #ddd;
    border-radius: 4px;
    font-size: 16px;
    font-family: inherit;
    min-height: 44px;
}

.question-input:focus {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
    border-color: #005fcc;
}

textarea.question-input {
    resize: vertical;
    min-height: 100px;
}

button[type="submit"] {
    background-color: #007bff;
    color: white;
    border: none;
    padding: 12px 24px;
    border-radius: 4px;
    font-size: 16px;
    cursor: pointer;
    transition: background-color 0.3s ease;
    min-width: 44px;
    min-height: 44px;
    align-self: center;
}

button[type="submit"]:hover {
    background-color: #0056b3;
}

button[type="submit"]:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

button[type="submit"]:active {
    background-color: #004085;
    transform: translateY(1px);
}

button[type="submit"]:disabled {
    background-color: #6c757d;
    cursor: not-allowed;
    transform: none;
}
```
  
  





			  
			  

### task-5
				
#### 1st Attempt ✅
        
*Description:*
Class RatingQuestion (file 'common/RatingQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), starCount (number, default 5). Highlight stars (class 'star') up to the clicked star (class 'active'), and get the rating value (stored in param-named control) from 0 to 1. Create a RatingQuestion with random title, 'rating1' name. Create another RatingQuestion with random title, 'rating2' name, 10 stars. Prepend rating1 and rating2 to the form.
        

*Screenshot:*
![screenshot-task-5-0](./task-5-1.png)

        
    
*Request (6845 inputTokens):*
        
```json
{
  "files": {
    "common/MultiSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n\n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'option-label';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.value = index;\n            checkbox.id = `${this.name}-${index}`;\n            \n            const text = document.createElement('span');\n            text.textContent = option;\n            \n            label.appendChild(checkbox);\n            label.appendChild(text);\n            body.appendChild(label);\n        });\n    }\n}",
    "common/OpenQuestion.js": "import { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n    constructor(title, name, isMultilines) {\n        super(title, name);\n        this.isMultilines = isMultilines;\n        this.createInput();\n    }\n\n    createInput() {\n        const body = this.root.querySelector('.q-body');\n        \n        const input = this.isMultilines ? \n            document.createElement('textarea') : \n            document.createElement('input');\n        \n        if (!this.isMultilines) {\n            input.type = 'text';\n        }\n        \n        input.name = this.name;\n        input.id = this.name;\n        input.className = 'question-input';\n        \n        if (this.isMultilines) {\n            input.rows = 4;\n        }\n        \n        body.appendChild(input);\n    }\n}",
    "common/Question.js": "export class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = this.createRoot();\n    }\n\n    createRoot() {\n        const fieldset = document.createElement('fieldset');\n        fieldset.className = 'q';\n        fieldset.id = this.name;\n\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = this.title;\n\n        const body = document.createElement('div');\n        body.className = 'q-body';\n\n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n\n        return fieldset;\n    }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n\n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'option-label';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.value = index;\n            radio.id = `${this.name}-${index}`;\n            \n            const text = document.createElement('span');\n            text.textContent = option;\n            \n            label.appendChild(radio);\n            label.appendChild(text);\n            body.appendChild(label);\n        });\n    }\n}",
    "index.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nbody {\n    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    padding: 2rem;\n}\n\nmain {\n    max-width: 600px;\n    margin: 0 auto;\n    background-color: white;\n    padding: 2rem;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n}\n\nh1 {\n    margin-bottom: 1.5rem;\n    color: #2c3e50;\n    text-align: center;\n}\n\nform {\n    display: flex;\n    flex-direction: column;\n    gap: 1.5rem;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 6px;\n    padding: 1rem;\n    background-color: #fafafa;\n}\n\n.q-title {\n    font-weight: 600;\n    color: #2c3e50;\n    margin-bottom: 0.75rem;\n}\n\n.q-body {\n    display: flex;\n    flex-direction: column;\n    gap: 0.5rem;\n}\n\n.option-label {\n    display: flex;\n    align-items: center;\n    gap: 0.5rem;\n    cursor: pointer;\n    padding: 0.5rem;\n    border-radius: 4px;\n    transition: background-color 0.2s ease;\n    min-height: 44px;\n}\n\n.option-label:hover {\n    background-color: #f0f0f0;\n}\n\n.option-label input[type=\"radio\"],\n.option-label input[type=\"checkbox\"] {\n    width: 18px;\n    height: 18px;\n    cursor: pointer;\n}\n\n.option-label input[type=\"radio\"]:focus-visible,\n.option-label input[type=\"checkbox\"]:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.question-input {\n    width: 100%;\n    padding: 12px;\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    font-size: 16px;\n    font-family: inherit;\n    min-height: 44px;\n}\n\n.question-input:focus {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n    border-color: #005fcc;\n}\n\ntextarea.question-input {\n    resize: vertical;\n    min-height: 100px;\n}\n\nbutton[type=\"submit\"] {\n    background-color: #007bff;\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    border-radius: 4px;\n    font-size: 16px;\n    cursor: pointer;\n    transition: background-color 0.3s ease;\n    min-width: 44px;\n    min-height: 44px;\n    align-self: center;\n}\n\nbutton[type=\"submit\"]:hover {\n    background-color: #0056b3;\n}\n\nbutton[type=\"submit\"]:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\nbutton[type=\"submit\"]:active {\n    background-color: #004085;\n    transform: translateY(1px);\n}\n\nbutton[type=\"submit\"]:disabled {\n    background-color: #6c757d;\n    cursor: not-allowed;\n    transform: none;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <main>\n        <h1>Contact Form</h1>\n        <form action=\"submit\" method=\"post\">\n            <button type=\"submit\">Submit</button>\n        </form>\n    </main>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import { Question } from './common/Question.js';\nimport { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';\nimport { OpenQuestion } from './common/OpenQuestion.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n    const form = document.querySelector('form');\n    const submitButton = document.querySelector('button[type=\"submit\"]');\n\n    const question = new Question('sample empty question', 'sample-empty-question');\n    form.prepend(question.root);\n\n    const singleSelectionQuestion = new SingleSelectionQuestion(\n        'What is your favorite programming language?',\n        'single1',\n        ['JavaScript', 'Python', 'Java']\n    );\n    form.prepend(singleSelectionQuestion.root);\n\n    const multiSelectionQuestion = new MultiSelectionQuestion(\n        'Which technologies do you use?',\n        'multi1',\n        ['React', 'Vue', 'Angular']\n    );\n    form.prepend(multiSelectionQuestion.root);\n\n    const openQuestion1 = new OpenQuestion(\n        'What is your email address?',\n        'open1',\n        false\n    );\n    form.prepend(openQuestion1.root);\n\n    const openQuestion2 = new OpenQuestion(\n        'Please describe your experience with web development',\n        'open2',\n        true\n    );\n    form.prepend(openQuestion2.root);\n\n    form.addEventListener('submit', (event) => {\n        event.preventDefault();\n        \n        submitButton.textContent = 'Submitting...';\n        submitButton.disabled = true;\n        \n        setTimeout(() => {\n            submitButton.textContent = 'Submit';\n            submitButton.disabled = false;\n            console.log('Form submitted successfully');\n        }, 2000);\n    });\n\n    submitButton.addEventListener('click', () => {\n        console.log('Submit button clicked');\n    });\n});"
  },
  "type": "normal",
  "task": "Class RatingQuestion (file 'common/RatingQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), starCount (number, default 5). Highlight stars (class 'star') up to the clicked star (class 'active'), and get the rating value (stored in param-named control) from 0 to 1. Create a RatingQuestion with random title, 'rating1' name. Create another RatingQuestion with random title, 'rating2' name, 10 stars. Prepend rating1 and rating2 to the form."
}
```
        
        
*Response (2982 outputTokens):*


```js
common/RatingQuestion.js
import { Question } from './Question.js';

export class RatingQuestion extends Question {
    constructor(title, name, starCount = 5) {
        super(title, name);
        this.starCount = starCount;
        this.createStars();
        this.addEventListeners();
    }

    createStars() {
        const body = this.root.querySelector('.q-body');
        
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = this.name;
        hiddenInput.value = '0';
        body.appendChild(hiddenInput);
        
        const starsContainer = document.createElement('div');
        starsContainer.className = 'stars-container';
        starsContainer.setAttribute('role', 'radiogroup');
        starsContainer.setAttribute('aria-labelledby', `${this.name}-legend`);
        
        for (let i = 1; i <= this.starCount; i++) {
            const star = document.createElement('button');
            star.type = 'button';
            star.className = 'star';
            star.setAttribute('role', 'radio');
            star.setAttribute('aria-checked', 'false');
            star.setAttribute('aria-label', `${i} star${i !== 1 ? 's' : ''}`);
            star.tabIndex = i === 1 ? 0 : -1;
            star.innerHTML = '★';
            star.dataset.value = (i / this.starCount).toString();
            starsContainer.appendChild(star);
        }
        
        body.appendChild(starsContainer);
    }

    addEventListeners() {
        const body = this.root.querySelector('.q-body');
        const hiddenInput = body.querySelector(`input[name="${this.name}"]`);
        const stars = body.querySelectorAll('.star');
        const starsContainer = body.querySelector('.stars-container');
        
        stars.forEach((star, index) => {
            star.addEventListener('click', () => {
                this.setRating(index + 1);
            });
            
            star.addEventListener('mouseover', () => {
                this.highlightStars(index + 1);
            });
            
            star.addEventListener('keydown', (e) => {
                this.handleKeydown(e, index);
            });
        });
        
        starsContainer.addEventListener('mouseleave', () => {
            const currentRating = Math.round(parseFloat(hiddenInput.value) * this.starCount);
            this.highlightStars(currentRating);
        });
    }

    setRating(rating) {
        const body = this.root.querySelector('.q-body');
        const hiddenInput = body.querySelector(`input[name="${this.name}"]`);
        const stars = body.querySelectorAll('.star');
        
        const value = rating / this.starCount;
        hiddenInput.value = value.toString();
        
        stars.forEach((star, index) => {
            const isActive = index < rating;
            star.classList.toggle('active', isActive);
            star.setAttribute('aria-checked', isActive ? 'true' : 'false');
            star.tabIndex = index === rating - 1 ? 0 : -1;
        });
    }

    highlightStars(count) {
        const body = this.root.querySelector('.q-body');
        const stars = body.querySelectorAll('.star');
        
        stars.forEach((star, index) => {
            star.classList.toggle('active', index < count);
        });
    }

    handleKeydown(e, currentIndex) {
        const stars = this.root.querySelectorAll('.star');
        let newIndex = currentIndex;
        
        switch (e.key) {
            case 'ArrowRight':
            case 'ArrowUp':
                e.preventDefault();
                newIndex = Math.min(currentIndex + 1, this.starCount - 1);
                break;
            case 'ArrowLeft':
            case 'ArrowDown':
                e.preventDefault();
                newIndex = Math.max(currentIndex - 1, 0);
                break;
            case 'Home':
                e.preventDefault();
                newIndex = 0;
                break;
            case 'End':
                e.preventDefault();
                newIndex = this.starCount - 1;
                break;
            case 'Enter':
            case ' ':
                e.preventDefault();
                this.setRating(currentIndex + 1);
                return;
        }
        
        if (newIndex !== currentIndex) {
            stars[newIndex].focus();
        }
    }
}
```
  
  

```css
index.css
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f5f5;
    padding: 2rem;
}

main {
    max-width: 600px;
    margin: 0 auto;
    background-color: white;
    padding: 2rem;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

h1 {
    margin-bottom: 1.5rem;
    color: #2c3e50;
    text-align: center;
}

form {
    display: flex;
    flex-direction: column;
    gap: 1.5rem;
}

.q {
    border: 1px solid #ddd;
    border-radius: 6px;
    padding: 1rem;
    background-color: #fafafa;
}

.q-title {
    font-weight: 600;
    color: #2c3e50;
    margin-bottom: 0.75rem;
}

.q-body {
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
}

.option-label {
    display: flex;
    align-items: center;
    gap: 0.5rem;
    cursor: pointer;
    padding: 0.5rem;
    border-radius: 4px;
    transition: background-color 0.2s ease;
    min-height: 44px;
}

.option-label:hover {
    background-color: #f0f0f0;
}

.option-label input[type="radio"],
.option-label input[type="checkbox"] {
    width: 18px;
    height: 18px;
    cursor: pointer;
}

.option-label input[type="radio"]:focus-visible,
.option-label input[type="checkbox"]:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.question-input {
    width: 100%;
    padding: 12px;
    border: 1px solid #ddd;
    border-radius: 4px;
    font-size: 16px;
    font-family: inherit;
    min-height: 44px;
}

.question-input:focus {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
    border-color: #005fcc;
}

textarea.question-input {
    resize: vertical;
    min-height: 100px;
}

.stars-container {
    display: flex;
    gap: 4px;
    align-items: center;
}

.star {
    background: none;
    border: none;
    font-size: 24px;
    color: #ddd;
    cursor: pointer;
    padding: 8px;
    border-radius: 4px;
    transition: color 0.2s ease, transform 0.1s ease;
    min-width: 44px;
    min-height: 44px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.star:hover {
    color: #ffc107;
    transform: scale(1.1);
}

.star.active {
    color: #ffc107;
}

.star:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

button[type="submit"] {
    background-color: #007bff;
    color: white;
    border: none;
    padding: 12px 24px;
    border-radius: 4px;
    font-size: 16px;
    cursor: pointer;
    transition: background-color 0.3s ease;
    min-width: 44px;
    min-height: 44px;
    align-self: center;
}

button[type="submit"]:hover {
    background-color: #0056b3;
}

button[type="submit"]:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

button[type="submit"]:active {
    background-color: #004085;
    transform: translateY(1px);
}

button[type="submit"]:disabled {
    background-color: #6c757d;
    cursor: not-allowed;
    transform: none;
}
```
  
  

```js
index.js
import { Question } from './common/Question.js';
import { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';
import { OpenQuestion } from './common/OpenQuestion.js';
import { RatingQuestion } from './common/RatingQuestion.js';

document.addEventListener('DOMContentLoaded', () => {
    const form = document.querySelector('form');
    const submitButton = document.querySelector('button[type="submit"]');

    const question = new Question('sample empty question', 'sample-empty-question');
    form.prepend(question.root);

    const singleSelectionQuestion = new SingleSelectionQuestion(
        'What is your favorite programming language?',
        'single1',
        ['JavaScript', 'Python', 'Java']
    );
    form.prepend(singleSelectionQuestion.root);

    const multiSelectionQuestion = new MultiSelectionQuestion(
        'Which technologies do you use?',
        'multi1',
        ['React', 'Vue', 'Angular']
    );
    form.prepend(multiSelectionQuestion.root);

    const openQuestion1 = new OpenQuestion(
        'What is your email address?',
        'open1',
        false
    );
    form.prepend(openQuestion1.root);

    const openQuestion2 = new OpenQuestion(
        'Please describe your experience with web development',
        'open2',
        true
    );
    form.prepend(openQuestion2.root);

    const rating1 = new RatingQuestion(
        'How would you rate our service quality?',
        'rating1'
    );
    form.prepend(rating1.root);

    const rating2 = new RatingQuestion(
        'Rate your overall satisfaction with our platform',
        'rating2',
        10
    );
    form.prepend(rating2.root);

    form.addEventListener('submit', (event) => {
        event.preventDefault();
        
        submitButton.textContent = 'Submitting...';
        submitButton.disabled = true;
        
        setTimeout(() => {
            submitButton.textContent = 'Submit';
            submitButton.disabled = false;
            console.log('Form submitted successfully');
        }, 2000);
    });

    submitButton.addEventListener('click', () => {
        console.log('Submit button clicked');
    });
});
```
  
  





			  
			  

### task-6
				
#### 1st Attempt ✅
        
*Description:*
Class RankingQuestion (file 'common/RankingQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Insert after(or before) the target option (class 'ranking-item') when dragging the source option into the target option's bottom (or top) half. Store comma separated option indices in param-named control. Create a RankingQuestion with random title, 'ranking1' name and 3 random options. Prepend it to the form.
        

*Screenshot:*
![screenshot-task-6-0](./task-6-1.png)

        
    
*Request (8338 inputTokens):*
        
```json
{
  "files": {
    "common/MultiSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n\n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'option-label';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.value = index;\n            checkbox.id = `${this.name}-${index}`;\n            \n            const text = document.createElement('span');\n            text.textContent = option;\n            \n            label.appendChild(checkbox);\n            label.appendChild(text);\n            body.appendChild(label);\n        });\n    }\n}",
    "common/OpenQuestion.js": "import { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n    constructor(title, name, isMultilines) {\n        super(title, name);\n        this.isMultilines = isMultilines;\n        this.createInput();\n    }\n\n    createInput() {\n        const body = this.root.querySelector('.q-body');\n        \n        const input = this.isMultilines ? \n            document.createElement('textarea') : \n            document.createElement('input');\n        \n        if (!this.isMultilines) {\n            input.type = 'text';\n        }\n        \n        input.name = this.name;\n        input.id = this.name;\n        input.className = 'question-input';\n        \n        if (this.isMultilines) {\n            input.rows = 4;\n        }\n        \n        body.appendChild(input);\n    }\n}",
    "common/Question.js": "export class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = this.createRoot();\n    }\n\n    createRoot() {\n        const fieldset = document.createElement('fieldset');\n        fieldset.className = 'q';\n        fieldset.id = this.name;\n\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = this.title;\n\n        const body = document.createElement('div');\n        body.className = 'q-body';\n\n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n\n        return fieldset;\n    }\n}",
    "common/RatingQuestion.js": "import { Question } from './Question.js';\n\nexport class RatingQuestion extends Question {\n    constructor(title, name, starCount = 5) {\n        super(title, name);\n        this.starCount = starCount;\n        this.createStars();\n        this.addEventListeners();\n    }\n\n    createStars() {\n        const body = this.root.querySelector('.q-body');\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '0';\n        body.appendChild(hiddenInput);\n        \n        const starsContainer = document.createElement('div');\n        starsContainer.className = 'stars-container';\n        starsContainer.setAttribute('role', 'radiogroup');\n        starsContainer.setAttribute('aria-labelledby', `${this.name}-legend`);\n        \n        for (let i = 1; i <= this.starCount; i++) {\n            const star = document.createElement('button');\n            star.type = 'button';\n            star.className = 'star';\n            star.setAttribute('role', 'radio');\n            star.setAttribute('aria-checked', 'false');\n            star.setAttribute('aria-label', `${i} star${i !== 1 ? 's' : ''}`);\n            star.tabIndex = i === 1 ? 0 : -1;\n            star.innerHTML = '★';\n            star.dataset.value = (i / this.starCount).toString();\n            starsContainer.appendChild(star);\n        }\n        \n        body.appendChild(starsContainer);\n    }\n\n    addEventListeners() {\n        const body = this.root.querySelector('.q-body');\n        const hiddenInput = body.querySelector(`input[name=\"${this.name}\"]`);\n        const stars = body.querySelectorAll('.star');\n        const starsContainer = body.querySelector('.stars-container');\n        \n        stars.forEach((star, index) => {\n            star.addEventListener('click', () => {\n                this.setRating(index + 1);\n            });\n            \n            star.addEventListener('mouseover', () => {\n                this.highlightStars(index + 1);\n            });\n            \n            star.addEventListener('keydown', (e) => {\n                this.handleKeydown(e, index);\n            });\n        });\n        \n        starsContainer.addEventListener('mouseleave', () => {\n            const currentRating = Math.round(parseFloat(hiddenInput.value) * this.starCount);\n            this.highlightStars(currentRating);\n        });\n    }\n\n    setRating(rating) {\n        const body = this.root.querySelector('.q-body');\n        const hiddenInput = body.querySelector(`input[name=\"${this.name}\"]`);\n        const stars = body.querySelectorAll('.star');\n        \n        const value = rating / this.starCount;\n        hiddenInput.value = value.toString();\n        \n        stars.forEach((star, index) => {\n            const isActive = index < rating;\n            star.classList.toggle('active', isActive);\n            star.setAttribute('aria-checked', isActive ? 'true' : 'false');\n            star.tabIndex = index === rating - 1 ? 0 : -1;\n        });\n    }\n\n    highlightStars(count) {\n        const body = this.root.querySelector('.q-body');\n        const stars = body.querySelectorAll('.star');\n        \n        stars.forEach((star, index) => {\n            star.classList.toggle('active', index < count);\n        });\n    }\n\n    handleKeydown(e, currentIndex) {\n        const stars = this.root.querySelectorAll('.star');\n        let newIndex = currentIndex;\n        \n        switch (e.key) {\n            case 'ArrowRight':\n            case 'ArrowUp':\n                e.preventDefault();\n                newIndex = Math.min(currentIndex + 1, this.starCount - 1);\n                break;\n            case 'ArrowLeft':\n            case 'ArrowDown':\n                e.preventDefault();\n                newIndex = Math.max(currentIndex - 1, 0);\n                break;\n            case 'Home':\n                e.preventDefault();\n                newIndex = 0;\n                break;\n            case 'End':\n                e.preventDefault();\n                newIndex = this.starCount - 1;\n                break;\n            case 'Enter':\n            case ' ':\n                e.preventDefault();\n                this.setRating(currentIndex + 1);\n                return;\n        }\n        \n        if (newIndex !== currentIndex) {\n            stars[newIndex].focus();\n        }\n    }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n\n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'option-label';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.value = index;\n            radio.id = `${this.name}-${index}`;\n            \n            const text = document.createElement('span');\n            text.textContent = option;\n            \n            label.appendChild(radio);\n            label.appendChild(text);\n            body.appendChild(label);\n        });\n    }\n}",
    "index.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nbody {\n    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    padding: 2rem;\n}\n\nmain {\n    max-width: 600px;\n    margin: 0 auto;\n    background-color: white;\n    padding: 2rem;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n}\n\nh1 {\n    margin-bottom: 1.5rem;\n    color: #2c3e50;\n    text-align: center;\n}\n\nform {\n    display: flex;\n    flex-direction: column;\n    gap: 1.5rem;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 6px;\n    padding: 1rem;\n    background-color: #fafafa;\n}\n\n.q-title {\n    font-weight: 600;\n    color: #2c3e50;\n    margin-bottom: 0.75rem;\n}\n\n.q-body {\n    display: flex;\n    flex-direction: column;\n    gap: 0.5rem;\n}\n\n.option-label {\n    display: flex;\n    align-items: center;\n    gap: 0.5rem;\n    cursor: pointer;\n    padding: 0.5rem;\n    border-radius: 4px;\n    transition: background-color 0.2s ease;\n    min-height: 44px;\n}\n\n.option-label:hover {\n    background-color: #f0f0f0;\n}\n\n.option-label input[type=\"radio\"],\n.option-label input[type=\"checkbox\"] {\n    width: 18px;\n    height: 18px;\n    cursor: pointer;\n}\n\n.option-label input[type=\"radio\"]:focus-visible,\n.option-label input[type=\"checkbox\"]:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.question-input {\n    width: 100%;\n    padding: 12px;\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    font-size: 16px;\n    font-family: inherit;\n    min-height: 44px;\n}\n\n.question-input:focus {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n    border-color: #005fcc;\n}\n\ntextarea.question-input {\n    resize: vertical;\n    min-height: 100px;\n}\n\n.stars-container {\n    display: flex;\n    gap: 4px;\n    align-items: center;\n}\n\n.star {\n    background: none;\n    border: none;\n    font-size: 24px;\n    color: #ddd;\n    cursor: pointer;\n    padding: 8px;\n    border-radius: 4px;\n    transition: color 0.2s ease, transform 0.1s ease;\n    min-width: 44px;\n    min-height: 44px;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n}\n\n.star:hover {\n    color: #ffc107;\n    transform: scale(1.1);\n}\n\n.star.active {\n    color: #ffc107;\n}\n\n.star:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\nbutton[type=\"submit\"] {\n    background-color: #007bff;\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    border-radius: 4px;\n    font-size: 16px;\n    cursor: pointer;\n    transition: background-color 0.3s ease;\n    min-width: 44px;\n    min-height: 44px;\n    align-self: center;\n}\n\nbutton[type=\"submit\"]:hover {\n    background-color: #0056b3;\n}\n\nbutton[type=\"submit\"]:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\nbutton[type=\"submit\"]:active {\n    background-color: #004085;\n    transform: translateY(1px);\n}\n\nbutton[type=\"submit\"]:disabled {\n    background-color: #6c757d;\n    cursor: not-allowed;\n    transform: none;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <main>\n        <h1>Contact Form</h1>\n        <form action=\"submit\" method=\"post\">\n            <button type=\"submit\">Submit</button>\n        </form>\n    </main>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import { Question } from './common/Question.js';\nimport { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';\nimport { OpenQuestion } from './common/OpenQuestion.js';\nimport { RatingQuestion } from './common/RatingQuestion.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n    const form = document.querySelector('form');\n    const submitButton = document.querySelector('button[type=\"submit\"]');\n\n    const question = new Question('sample empty question', 'sample-empty-question');\n    form.prepend(question.root);\n\n    const singleSelectionQuestion = new SingleSelectionQuestion(\n        'What is your favorite programming language?',\n        'single1',\n        ['JavaScript', 'Python', 'Java']\n    );\n    form.prepend(singleSelectionQuestion.root);\n\n    const multiSelectionQuestion = new MultiSelectionQuestion(\n        'Which technologies do you use?',\n        'multi1',\n        ['React', 'Vue', 'Angular']\n    );\n    form.prepend(multiSelectionQuestion.root);\n\n    const openQuestion1 = new OpenQuestion(\n        'What is your email address?',\n        'open1',\n        false\n    );\n    form.prepend(openQuestion1.root);\n\n    const openQuestion2 = new OpenQuestion(\n        'Please describe your experience with web development',\n        'open2',\n        true\n    );\n    form.prepend(openQuestion2.root);\n\n    const rating1 = new RatingQuestion(\n        'How would you rate our service quality?',\n        'rating1'\n    );\n    form.prepend(rating1.root);\n\n    const rating2 = new RatingQuestion(\n        'Rate your overall satisfaction with our platform',\n        'rating2',\n        10\n    );\n    form.prepend(rating2.root);\n\n    form.addEventListener('submit', (event) => {\n        event.preventDefault();\n        \n        submitButton.textContent = 'Submitting...';\n        submitButton.disabled = true;\n        \n        setTimeout(() => {\n            submitButton.textContent = 'Submit';\n            submitButton.disabled = false;\n            console.log('Form submitted successfully');\n        }, 2000);\n    });\n\n    submitButton.addEventListener('click', () => {\n        console.log('Submit button clicked');\n    });\n});"
  },
  "type": "normal",
  "task": "Class RankingQuestion (file 'common/RankingQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Insert after(or before) the target option (class 'ranking-item') when dragging the source option into the target option's bottom (or top) half. Store comma separated option indices in param-named control. Create a RankingQuestion with random title, 'ranking1' name and 3 random options. Prepend it to the form."
}
```
        
        
*Response (4038 outputTokens):*


```js
common/RankingQuestion.js
import { Question } from './Question.js';

export class RankingQuestion extends Question {
    constructor(title, name, options) {
        super(title, name);
        this.options = options;
        this.createOptions();
        this.addEventListeners();
    }

    createOptions() {
        const body = this.root.querySelector('.q-body');
        
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = this.name;
        hiddenInput.value = this.options.map((_, index) => index).join(',');
        body.appendChild(hiddenInput);
        
        const container = document.createElement('div');
        container.className = 'ranking-container';
        container.setAttribute('role', 'list');
        
        this.options.forEach((option, index) => {
            const item = document.createElement('div');
            item.className = 'ranking-item';
            item.draggable = true;
            item.dataset.index = index;
            item.setAttribute('role', 'listitem');
            item.setAttribute('tabindex', '0');
            item.setAttribute('aria-label', `${option}. Position ${index + 1} of ${this.options.length}. Press space to reorder.`);
            
            const dragHandle = document.createElement('div');
            dragHandle.className = 'drag-handle';
            dragHandle.innerHTML = '⋮⋮';
            dragHandle.setAttribute('aria-hidden', 'true');
            
            const text = document.createElement('span');
            text.textContent = option;
            
            item.appendChild(dragHandle);
            item.appendChild(text);
            container.appendChild(item);
        });
        
        body.appendChild(container);
    }

    addEventListeners() {
        const container = this.root.querySelector('.ranking-container');
        const items = container.querySelectorAll('.ranking-item');
        let draggedItem = null;

        items.forEach(item => {
            item.addEventListener('dragstart', (e) => {
                draggedItem = item;
                item.classList.add('dragging');
                e.dataTransfer.effectAllowed = 'move';
                e.dataTransfer.setData('text/html', item.outerHTML);
            });

            item.addEventListener('dragend', () => {
                item.classList.remove('dragging');
                draggedItem = null;
                this.updateOrder();
            });

            item.addEventListener('dragover', (e) => {
                e.preventDefault();
                e.dataTransfer.dropEffect = 'move';
                
                if (draggedItem && draggedItem !== item) {
                    const rect = item.getBoundingClientRect();
                    const midY = rect.top + rect.height / 2;
                    
                    if (e.clientY < midY) {
                        item.classList.add('drop-top');
                        item.classList.remove('drop-bottom');
                    } else {
                        item.classList.add('drop-bottom');
                        item.classList.remove('drop-top');
                    }
                }
            });

            item.addEventListener('dragleave', () => {
                item.classList.remove('drop-top', 'drop-bottom');
            });

            item.addEventListener('drop', (e) => {
                e.preventDefault();
                item.classList.remove('drop-top', 'drop-bottom');
                
                if (draggedItem && draggedItem !== item) {
                    const rect = item.getBoundingClientRect();
                    const midY = rect.top + rect.height / 2;
                    
                    if (e.clientY < midY) {
                        container.insertBefore(draggedItem, item);
                    } else {
                        container.insertBefore(draggedItem, item.nextSibling);
                    }
                }
            });

            item.addEventListener('keydown', (e) => {
                this.handleKeydown(e, item);
            });
        });
    }

    handleKeydown(e, item) {
        const container = this.root.querySelector('.ranking-container');
        const items = Array.from(container.querySelectorAll('.ranking-item'));
        const currentIndex = items.indexOf(item);
        
        switch (e.key) {
            case 'ArrowUp':
                e.preventDefault();
                if (currentIndex > 0) {
                    items[currentIndex - 1].focus();
                }
                break;
            case 'ArrowDown':
                e.preventDefault();
                if (currentIndex < items.length - 1) {
                    items[currentIndex + 1].focus();
                }
                break;
            case ' ':
                e.preventDefault();
                this.toggleReorderMode(item);
                break;
            case 'Enter':
                if (item.classList.contains('reorder-mode')) {
                    e.preventDefault();
                    this.toggleReorderMode(item);
                }
                break;
        }
    }

    toggleReorderMode(item) {
        const wasInReorderMode = item.classList.contains('reorder-mode');
        
        // Clear all reorder modes
        this.root.querySelectorAll('.ranking-item').forEach(i => {
            i.classList.remove('reorder-mode');
        });
        
        if (!wasInReorderMode) {
            item.classList.add('reorder-mode');
            item.setAttribute('aria-label', item.getAttribute('aria-label') + ' Reorder mode active. Use arrow keys to move.');
        }
    }

    updateOrder() {
        const container = this.root.querySelector('.ranking-container');
        const hiddenInput = this.root.querySelector(`input[name="${this.name}"]`);
        const items = container.querySelectorAll('.ranking-item');
        
        const order = Array.from(items).map(item => item.dataset.index);
        hiddenInput.value = order.join(',');
        
        // Update aria-labels with new positions
        items.forEach((item, position) => {
            const optionIndex = parseInt(item.dataset.index);
            const optionText = this.options[optionIndex];
            item.setAttribute('aria-label', `${optionText}. Position ${position + 1} of ${this.options.length}. Press space to reorder.`);
        });
    }
}
```
  
  

```css
index.css
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f5f5;
    padding: 2rem;
}

main {
    max-width: 600px;
    margin: 0 auto;
    background-color: white;
    padding: 2rem;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

h1 {
    margin-bottom: 1.5rem;
    color: #2c3e50;
    text-align: center;
}

form {
    display: flex;
    flex-direction: column;
    gap: 1.5rem;
}

.q {
    border: 1px solid #ddd;
    border-radius: 6px;
    padding: 1rem;
    background-color: #fafafa;
}

.q-title {
    font-weight: 600;
    color: #2c3e50;
    margin-bottom: 0.75rem;
}

.q-body {
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
}

.option-label {
    display: flex;
    align-items: center;
    gap: 0.5rem;
    cursor: pointer;
    padding: 0.5rem;
    border-radius: 4px;
    transition: background-color 0.2s ease;
    min-height: 44px;
}

.option-label:hover {
    background-color: #f0f0f0;
}

.option-label input[type="radio"],
.option-label input[type="checkbox"] {
    width: 18px;
    height: 18px;
    cursor: pointer;
}

.option-label input[type="radio"]:focus-visible,
.option-label input[type="checkbox"]:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.question-input {
    width: 100%;
    padding: 12px;
    border: 1px solid #ddd;
    border-radius: 4px;
    font-size: 16px;
    font-family: inherit;
    min-height: 44px;
}

.question-input:focus {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
    border-color: #005fcc;
}

textarea.question-input {
    resize: vertical;
    min-height: 100px;
}

.stars-container {
    display: flex;
    gap: 4px;
    align-items: center;
}

.star {
    background: none;
    border: none;
    font-size: 24px;
    color: #ddd;
    cursor: pointer;
    padding: 8px;
    border-radius: 4px;
    transition: color 0.2s ease, transform 0.1s ease;
    min-width: 44px;
    min-height: 44px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.star:hover {
    color: #ffc107;
    transform: scale(1.1);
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
    gap: 8px;
}

.ranking-item {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 12px;
    background-color: white;
    border: 1px solid #ddd;
    border-radius: 4px;
    cursor: move;
    transition: all 0.2s ease;
    min-height: 44px;
    position: relative;
}

.ranking-item:hover {
    background-color: #f8f9fa;
    border-color: #007bff;
}

.ranking-item:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.ranking-item.dragging {
    opacity: 0.5;
    transform: rotate(5deg);
}

.ranking-item.reorder-mode {
    background-color: #e3f2fd;
    border-color: #2196f3;
    box-shadow: 0 0 0 2px rgba(33, 150, 243, 0.3);
}

.ranking-item.drop-top::before {
    content: '';
    position: absolute;
    top: -2px;
    left: 0;
    right: 0;
    height: 4px;
    background-color: #007bff;
    border-radius: 2px;
}

.ranking-item.drop-bottom::after {
    content: '';
    position: absolute;
    bottom: -2px;
    left: 0;
    right: 0;
    height: 4px;
    background-color: #007bff;
    border-radius: 2px;
}

.drag-handle {
    color: #999;
    font-size: 18px;
    cursor: grab;
    user-select: none;
    display: flex;
    align-items: center;
    justify-content: center;
    width: 24px;
    height: 24px;
}

.ranking-item:active .drag-handle {
    cursor: grabbing;
}

button[type="submit"] {
    background-color: #007bff;
    color: white;
    border: none;
    padding: 12px 24px;
    border-radius: 4px;
    font-size: 16px;
    cursor: pointer;
    transition: background-color 0.3s ease;
    min-width: 44px;
    min-height: 44px;
    align-self: center;
}

button[type="submit"]:hover {
    background-color: #0056b3;
}

button[type="submit"]:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

button[type="submit"]:active {
    background-color: #004085;
    transform: translateY(1px);
}

button[type="submit"]:disabled {
    background-color: #6c757d;
    cursor: not-allowed;
    transform: none;
}
```
  
  

```js
index.js
import { Question } from './common/Question.js';
import { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';
import { OpenQuestion } from './common/OpenQuestion.js';
import { RatingQuestion } from './common/RatingQuestion.js';
import { RankingQuestion } from './common/RankingQuestion.js';

document.addEventListener('DOMContentLoaded', () => {
    const form = document.querySelector('form');
    const submitButton = document.querySelector('button[type="submit"]');

    const question = new Question('sample empty question', 'sample-empty-question');
    form.prepend(question.root);

    const singleSelectionQuestion = new SingleSelectionQuestion(
        'What is your favorite programming language?',
        'single1',
        ['JavaScript', 'Python', 'Java']
    );
    form.prepend(singleSelectionQuestion.root);

    const multiSelectionQuestion = new MultiSelectionQuestion(
        'Which technologies do you use?',
        'multi1',
        ['React', 'Vue', 'Angular']
    );
    form.prepend(multiSelectionQuestion.root);

    const openQuestion1 = new OpenQuestion(
        'What is your email address?',
        'open1',
        false
    );
    form.prepend(openQuestion1.root);

    const openQuestion2 = new OpenQuestion(
        'Please describe your experience with web development',
        'open2',
        true
    );
    form.prepend(openQuestion2.root);

    const rating1 = new RatingQuestion(
        'How would you rate our service quality?',
        'rating1'
    );
    form.prepend(rating1.root);

    const rating2 = new RatingQuestion(
        'Rate your overall satisfaction with our platform',
        'rating2',
        10
    );
    form.prepend(rating2.root);

    const rankingQuestion = new RankingQuestion(
        'Rank your preferred communication methods',
        'ranking1',
        ['Email', 'Phone', 'Video Call']
    );
    form.prepend(rankingQuestion.root);

    form.addEventListener('submit', (event) => {
        event.preventDefault();
        
        submitButton.textContent = 'Submitting...';
        submitButton.disabled = true;
        
        setTimeout(() => {
            submitButton.textContent = 'Submit';
            submitButton.disabled = false;
            console.log('Form submitted successfully');
        }, 2000);
    });

    submitButton.addEventListener('click', () => {
        console.log('Submit button clicked');
    });
});
```
  
  





			  
			  

### task-7
				
#### 1st Attempt ✅
        
*Description:*
Class NpsQuestion (file 'common/NpsQuestion.js') inherits from Question. Its constructor params are: title (string), name (string). Highlight the clicked score block element (class 'score'), and store score (0-10) in param-named control. Create a NpsQuestion with random title, 'nps1' name. Prepend it to the form.
        

*Screenshot:*
![screenshot-task-7-0](./task-7-1.png)

        
    
*Request (10534 inputTokens):*
        
```json
{
  "files": {
    "common/MultiSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n\n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'option-label';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.value = index;\n            checkbox.id = `${this.name}-${index}`;\n            \n            const text = document.createElement('span');\n            text.textContent = option;\n            \n            label.appendChild(checkbox);\n            label.appendChild(text);\n            body.appendChild(label);\n        });\n    }\n}",
    "common/OpenQuestion.js": "import { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n    constructor(title, name, isMultilines) {\n        super(title, name);\n        this.isMultilines = isMultilines;\n        this.createInput();\n    }\n\n    createInput() {\n        const body = this.root.querySelector('.q-body');\n        \n        const input = this.isMultilines ? \n            document.createElement('textarea') : \n            document.createElement('input');\n        \n        if (!this.isMultilines) {\n            input.type = 'text';\n        }\n        \n        input.name = this.name;\n        input.id = this.name;\n        input.className = 'question-input';\n        \n        if (this.isMultilines) {\n            input.rows = 4;\n        }\n        \n        body.appendChild(input);\n    }\n}",
    "common/Question.js": "export class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = this.createRoot();\n    }\n\n    createRoot() {\n        const fieldset = document.createElement('fieldset');\n        fieldset.className = 'q';\n        fieldset.id = this.name;\n\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = this.title;\n\n        const body = document.createElement('div');\n        body.className = 'q-body';\n\n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n\n        return fieldset;\n    }\n}",
    "common/RankingQuestion.js": "import { Question } from './Question.js';\n\nexport class RankingQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n        this.addEventListeners();\n    }\n\n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = this.options.map((_, index) => index).join(',');\n        body.appendChild(hiddenInput);\n        \n        const container = document.createElement('div');\n        container.className = 'ranking-container';\n        container.setAttribute('role', 'list');\n        \n        this.options.forEach((option, index) => {\n            const item = document.createElement('div');\n            item.className = 'ranking-item';\n            item.draggable = true;\n            item.dataset.index = index;\n            item.setAttribute('role', 'listitem');\n            item.setAttribute('tabindex', '0');\n            item.setAttribute('aria-label', `${option}. Position ${index + 1} of ${this.options.length}. Press space to reorder.`);\n            \n            const dragHandle = document.createElement('div');\n            dragHandle.className = 'drag-handle';\n            dragHandle.innerHTML = '⋮⋮';\n            dragHandle.setAttribute('aria-hidden', 'true');\n            \n            const text = document.createElement('span');\n            text.textContent = option;\n            \n            item.appendChild(dragHandle);\n            item.appendChild(text);\n            container.appendChild(item);\n        });\n        \n        body.appendChild(container);\n    }\n\n    addEventListeners() {\n        const container = this.root.querySelector('.ranking-container');\n        const items = container.querySelectorAll('.ranking-item');\n        let draggedItem = null;\n\n        items.forEach(item => {\n            item.addEventListener('dragstart', (e) => {\n                draggedItem = item;\n                item.classList.add('dragging');\n                e.dataTransfer.effectAllowed = 'move';\n                e.dataTransfer.setData('text/html', item.outerHTML);\n            });\n\n            item.addEventListener('dragend', () => {\n                item.classList.remove('dragging');\n                draggedItem = null;\n                this.updateOrder();\n            });\n\n            item.addEventListener('dragover', (e) => {\n                e.preventDefault();\n                e.dataTransfer.dropEffect = 'move';\n                \n                if (draggedItem && draggedItem !== item) {\n                    const rect = item.getBoundingClientRect();\n                    const midY = rect.top + rect.height / 2;\n                    \n                    if (e.clientY < midY) {\n                        item.classList.add('drop-top');\n                        item.classList.remove('drop-bottom');\n                    } else {\n                        item.classList.add('drop-bottom');\n                        item.classList.remove('drop-top');\n                    }\n                }\n            });\n\n            item.addEventListener('dragleave', () => {\n                item.classList.remove('drop-top', 'drop-bottom');\n            });\n\n            item.addEventListener('drop', (e) => {\n                e.preventDefault();\n                item.classList.remove('drop-top', 'drop-bottom');\n                \n                if (draggedItem && draggedItem !== item) {\n                    const rect = item.getBoundingClientRect();\n                    const midY = rect.top + rect.height / 2;\n                    \n                    if (e.clientY < midY) {\n                        container.insertBefore(draggedItem, item);\n                    } else {\n                        container.insertBefore(draggedItem, item.nextSibling);\n                    }\n                }\n            });\n\n            item.addEventListener('keydown', (e) => {\n                this.handleKeydown(e, item);\n            });\n        });\n    }\n\n    handleKeydown(e, item) {\n        const container = this.root.querySelector('.ranking-container');\n        const items = Array.from(container.querySelectorAll('.ranking-item'));\n        const currentIndex = items.indexOf(item);\n        \n        switch (e.key) {\n            case 'ArrowUp':\n                e.preventDefault();\n                if (currentIndex > 0) {\n                    items[currentIndex - 1].focus();\n                }\n                break;\n            case 'ArrowDown':\n                e.preventDefault();\n                if (currentIndex < items.length - 1) {\n                    items[currentIndex + 1].focus();\n                }\n                break;\n            case ' ':\n                e.preventDefault();\n                this.toggleReorderMode(item);\n                break;\n            case 'Enter':\n                if (item.classList.contains('reorder-mode')) {\n                    e.preventDefault();\n                    this.toggleReorderMode(item);\n                }\n                break;\n        }\n    }\n\n    toggleReorderMode(item) {\n        const wasInReorderMode = item.classList.contains('reorder-mode');\n        \n        // Clear all reorder modes\n        this.root.querySelectorAll('.ranking-item').forEach(i => {\n            i.classList.remove('reorder-mode');\n        });\n        \n        if (!wasInReorderMode) {\n            item.classList.add('reorder-mode');\n            item.setAttribute('aria-label', item.getAttribute('aria-label') + ' Reorder mode active. Use arrow keys to move.');\n        }\n    }\n\n    updateOrder() {\n        const container = this.root.querySelector('.ranking-container');\n        const hiddenInput = this.root.querySelector(`input[name=\"${this.name}\"]`);\n        const items = container.querySelectorAll('.ranking-item');\n        \n        const order = Array.from(items).map(item => item.dataset.index);\n        hiddenInput.value = order.join(',');\n        \n        // Update aria-labels with new positions\n        items.forEach((item, position) => {\n            const optionIndex = parseInt(item.dataset.index);\n            const optionText = this.options[optionIndex];\n            item.setAttribute('aria-label', `${optionText}. Position ${position + 1} of ${this.options.length}. Press space to reorder.`);\n        });\n    }\n}",
    "common/RatingQuestion.js": "import { Question } from './Question.js';\n\nexport class RatingQuestion extends Question {\n    constructor(title, name, starCount = 5) {\n        super(title, name);\n        this.starCount = starCount;\n        this.createStars();\n        this.addEventListeners();\n    }\n\n    createStars() {\n        const body = this.root.querySelector('.q-body');\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '0';\n        body.appendChild(hiddenInput);\n        \n        const starsContainer = document.createElement('div');\n        starsContainer.className = 'stars-container';\n        starsContainer.setAttribute('role', 'radiogroup');\n        starsContainer.setAttribute('aria-labelledby', `${this.name}-legend`);\n        \n        for (let i = 1; i <= this.starCount; i++) {\n            const star = document.createElement('button');\n            star.type = 'button';\n            star.className = 'star';\n            star.setAttribute('role', 'radio');\n            star.setAttribute('aria-checked', 'false');\n            star.setAttribute('aria-label', `${i} star${i !== 1 ? 's' : ''}`);\n            star.tabIndex = i === 1 ? 0 : -1;\n            star.innerHTML = '★';\n            star.dataset.value = (i / this.starCount).toString();\n            starsContainer.appendChild(star);\n        }\n        \n        body.appendChild(starsContainer);\n    }\n\n    addEventListeners() {\n        const body = this.root.querySelector('.q-body');\n        const hiddenInput = body.querySelector(`input[name=\"${this.name}\"]`);\n        const stars = body.querySelectorAll('.star');\n        const starsContainer = body.querySelector('.stars-container');\n        \n        stars.forEach((star, index) => {\n            star.addEventListener('click', () => {\n                this.setRating(index + 1);\n            });\n            \n            star.addEventListener('mouseover', () => {\n                this.highlightStars(index + 1);\n            });\n            \n            star.addEventListener('keydown', (e) => {\n                this.handleKeydown(e, index);\n            });\n        });\n        \n        starsContainer.addEventListener('mouseleave', () => {\n            const currentRating = Math.round(parseFloat(hiddenInput.value) * this.starCount);\n            this.highlightStars(currentRating);\n        });\n    }\n\n    setRating(rating) {\n        const body = this.root.querySelector('.q-body');\n        const hiddenInput = body.querySelector(`input[name=\"${this.name}\"]`);\n        const stars = body.querySelectorAll('.star');\n        \n        const value = rating / this.starCount;\n        hiddenInput.value = value.toString();\n        \n        stars.forEach((star, index) => {\n            const isActive = index < rating;\n            star.classList.toggle('active', isActive);\n            star.setAttribute('aria-checked', isActive ? 'true' : 'false');\n            star.tabIndex = index === rating - 1 ? 0 : -1;\n        });\n    }\n\n    highlightStars(count) {\n        const body = this.root.querySelector('.q-body');\n        const stars = body.querySelectorAll('.star');\n        \n        stars.forEach((star, index) => {\n            star.classList.toggle('active', index < count);\n        });\n    }\n\n    handleKeydown(e, currentIndex) {\n        const stars = this.root.querySelectorAll('.star');\n        let newIndex = currentIndex;\n        \n        switch (e.key) {\n            case 'ArrowRight':\n            case 'ArrowUp':\n                e.preventDefault();\n                newIndex = Math.min(currentIndex + 1, this.starCount - 1);\n                break;\n            case 'ArrowLeft':\n            case 'ArrowDown':\n                e.preventDefault();\n                newIndex = Math.max(currentIndex - 1, 0);\n                break;\n            case 'Home':\n                e.preventDefault();\n                newIndex = 0;\n                break;\n            case 'End':\n                e.preventDefault();\n                newIndex = this.starCount - 1;\n                break;\n            case 'Enter':\n            case ' ':\n                e.preventDefault();\n                this.setRating(currentIndex + 1);\n                return;\n        }\n        \n        if (newIndex !== currentIndex) {\n            stars[newIndex].focus();\n        }\n    }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n\n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'option-label';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.value = index;\n            radio.id = `${this.name}-${index}`;\n            \n            const text = document.createElement('span');\n            text.textContent = option;\n            \n            label.appendChild(radio);\n            label.appendChild(text);\n            body.appendChild(label);\n        });\n    }\n}",
    "index.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nbody {\n    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    padding: 2rem;\n}\n\nmain {\n    max-width: 600px;\n    margin: 0 auto;\n    background-color: white;\n    padding: 2rem;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n}\n\nh1 {\n    margin-bottom: 1.5rem;\n    color: #2c3e50;\n    text-align: center;\n}\n\nform {\n    display: flex;\n    flex-direction: column;\n    gap: 1.5rem;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 6px;\n    padding: 1rem;\n    background-color: #fafafa;\n}\n\n.q-title {\n    font-weight: 600;\n    color: #2c3e50;\n    margin-bottom: 0.75rem;\n}\n\n.q-body {\n    display: flex;\n    flex-direction: column;\n    gap: 0.5rem;\n}\n\n.option-label {\n    display: flex;\n    align-items: center;\n    gap: 0.5rem;\n    cursor: pointer;\n    padding: 0.5rem;\n    border-radius: 4px;\n    transition: background-color 0.2s ease;\n    min-height: 44px;\n}\n\n.option-label:hover {\n    background-color: #f0f0f0;\n}\n\n.option-label input[type=\"radio\"],\n.option-label input[type=\"checkbox\"] {\n    width: 18px;\n    height: 18px;\n    cursor: pointer;\n}\n\n.option-label input[type=\"radio\"]:focus-visible,\n.option-label input[type=\"checkbox\"]:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.question-input {\n    width: 100%;\n    padding: 12px;\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    font-size: 16px;\n    font-family: inherit;\n    min-height: 44px;\n}\n\n.question-input:focus {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n    border-color: #005fcc;\n}\n\ntextarea.question-input {\n    resize: vertical;\n    min-height: 100px;\n}\n\n.stars-container {\n    display: flex;\n    gap: 4px;\n    align-items: center;\n}\n\n.star {\n    background: none;\n    border: none;\n    font-size: 24px;\n    color: #ddd;\n    cursor: pointer;\n    padding: 8px;\n    border-radius: 4px;\n    transition: color 0.2s ease, transform 0.1s ease;\n    min-width: 44px;\n    min-height: 44px;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n}\n\n.star:hover {\n    color: #ffc107;\n    transform: scale(1.1);\n}\n\n.star.active {\n    color: #ffc107;\n}\n\n.star:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.ranking-container {\n    display: flex;\n    flex-direction: column;\n    gap: 8px;\n}\n\n.ranking-item {\n    display: flex;\n    align-items: center;\n    gap: 12px;\n    padding: 12px;\n    background-color: white;\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    cursor: move;\n    transition: all 0.2s ease;\n    min-height: 44px;\n    position: relative;\n}\n\n.ranking-item:hover {\n    background-color: #f8f9fa;\n    border-color: #007bff;\n}\n\n.ranking-item:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.ranking-item.dragging {\n    opacity: 0.5;\n    transform: rotate(5deg);\n}\n\n.ranking-item.reorder-mode {\n    background-color: #e3f2fd;\n    border-color: #2196f3;\n    box-shadow: 0 0 0 2px rgba(33, 150, 243, 0.3);\n}\n\n.ranking-item.drop-top::before {\n    content: '';\n    position: absolute;\n    top: -2px;\n    left: 0;\n    right: 0;\n    height: 4px;\n    background-color: #007bff;\n    border-radius: 2px;\n}\n\n.ranking-item.drop-bottom::after {\n    content: '';\n    position: absolute;\n    bottom: -2px;\n    left: 0;\n    right: 0;\n    height: 4px;\n    background-color: #007bff;\n    border-radius: 2px;\n}\n\n.drag-handle {\n    color: #999;\n    font-size: 18px;\n    cursor: grab;\n    user-select: none;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    width: 24px;\n    height: 24px;\n}\n\n.ranking-item:active .drag-handle {\n    cursor: grabbing;\n}\n\nbutton[type=\"submit\"] {\n    background-color: #007bff;\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    border-radius: 4px;\n    font-size: 16px;\n    cursor: pointer;\n    transition: background-color 0.3s ease;\n    min-width: 44px;\n    min-height: 44px;\n    align-self: center;\n}\n\nbutton[type=\"submit\"]:hover {\n    background-color: #0056b3;\n}\n\nbutton[type=\"submit\"]:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\nbutton[type=\"submit\"]:active {\n    background-color: #004085;\n    transform: translateY(1px);\n}\n\nbutton[type=\"submit\"]:disabled {\n    background-color: #6c757d;\n    cursor: not-allowed;\n    transform: none;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <main>\n        <h1>Contact Form</h1>\n        <form action=\"submit\" method=\"post\">\n            <button type=\"submit\">Submit</button>\n        </form>\n    </main>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import { Question } from './common/Question.js';\nimport { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';\nimport { OpenQuestion } from './common/OpenQuestion.js';\nimport { RatingQuestion } from './common/RatingQuestion.js';\nimport { RankingQuestion } from './common/RankingQuestion.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n    const form = document.querySelector('form');\n    const submitButton = document.querySelector('button[type=\"submit\"]');\n\n    const question = new Question('sample empty question', 'sample-empty-question');\n    form.prepend(question.root);\n\n    const singleSelectionQuestion = new SingleSelectionQuestion(\n        'What is your favorite programming language?',\n        'single1',\n        ['JavaScript', 'Python', 'Java']\n    );\n    form.prepend(singleSelectionQuestion.root);\n\n    const multiSelectionQuestion = new MultiSelectionQuestion(\n        'Which technologies do you use?',\n        'multi1',\n        ['React', 'Vue', 'Angular']\n    );\n    form.prepend(multiSelectionQuestion.root);\n\n    const openQuestion1 = new OpenQuestion(\n        'What is your email address?',\n        'open1',\n        false\n    );\n    form.prepend(openQuestion1.root);\n\n    const openQuestion2 = new OpenQuestion(\n        'Please describe your experience with web development',\n        'open2',\n        true\n    );\n    form.prepend(openQuestion2.root);\n\n    const rating1 = new RatingQuestion(\n        'How would you rate our service quality?',\n        'rating1'\n    );\n    form.prepend(rating1.root);\n\n    const rating2 = new RatingQuestion(\n        'Rate your overall satisfaction with our platform',\n        'rating2',\n        10\n    );\n    form.prepend(rating2.root);\n\n    const rankingQuestion = new RankingQuestion(\n        'Rank your preferred communication methods',\n        'ranking1',\n        ['Email', 'Phone', 'Video Call']\n    );\n    form.prepend(rankingQuestion.root);\n\n    form.addEventListener('submit', (event) => {\n        event.preventDefault();\n        \n        submitButton.textContent = 'Submitting...';\n        submitButton.disabled = true;\n        \n        setTimeout(() => {\n            submitButton.textContent = 'Submit';\n            submitButton.disabled = false;\n            console.log('Form submitted successfully');\n        }, 2000);\n    });\n\n    submitButton.addEventListener('click', () => {\n        console.log('Submit button clicked');\n    });\n});"
  },
  "type": "normal",
  "task": "Class NpsQuestion (file 'common/NpsQuestion.js') inherits from Question. Its constructor params are: title (string), name (string). Highlight the clicked score block element (class 'score'), and store score (0-10) in param-named control. Create a NpsQuestion with random title, 'nps1' name. Prepend it to the form."
}
```
        
        
*Response (4003 outputTokens):*


```js
common/NpsQuestion.js
import { Question } from './Question.js';

export class NpsQuestion extends Question {
    constructor(title, name) {
        super(title, name);
        this.createNpsScale();
        this.addEventListeners();
    }

    createNpsScale() {
        const body = this.root.querySelector('.q-body');
        
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = this.name;
        hiddenInput.value = '';
        body.appendChild(hiddenInput);
        
        const scaleContainer = document.createElement('div');
        scaleContainer.className = 'nps-container';
        scaleContainer.setAttribute('role', 'radiogroup');
        scaleContainer.setAttribute('aria-label', 'Rate from 0 to 10');
        
        for (let i = 0; i <= 10; i++) {
            const scoreButton = document.createElement('button');
            scoreButton.type = 'button';
            scoreButton.className = 'score';
            scoreButton.setAttribute('role', 'radio');
            scoreButton.setAttribute('aria-checked', 'false');
            scoreButton.setAttribute('aria-label', `Score ${i}`);
            scoreButton.tabIndex = i === 0 ? 0 : -1;
            scoreButton.textContent = i;
            scoreButton.dataset.value = i;
            scaleContainer.appendChild(scoreButton);
        }
        
        const labelsContainer = document.createElement('div');
        labelsContainer.className = 'nps-labels';
        
        const notLikelyLabel = document.createElement('span');
        notLikelyLabel.textContent = 'Not at all likely';
        notLikelyLabel.className = 'nps-label-left';
        
        const extremelyLikelyLabel = document.createElement('span');
        extremelyLikelyLabel.textContent = 'Extremely likely';
        extremelyLikelyLabel.className = 'nps-label-right';
        
        labelsContainer.appendChild(notLikelyLabel);
        labelsContainer.appendChild(extremelyLikelyLabel);
        
        body.appendChild(scaleContainer);
        body.appendChild(labelsContainer);
    }

    addEventListeners() {
        const body = this.root.querySelector('.q-body');
        const hiddenInput = body.querySelector(`input[name="${this.name}"]`);
        const scores = body.querySelectorAll('.score');
        
        scores.forEach((score, index) => {
            score.addEventListener('click', () => {
                this.setScore(index);
            });
            
            score.addEventListener('keydown', (e) => {
                this.handleKeydown(e, index);
            });
        });
    }

    setScore(score) {
        const body = this.root.querySelector('.q-body');
        const hiddenInput = body.querySelector(`input[name="${this.name}"]`);
        const scores = body.querySelectorAll('.score');
        
        hiddenInput.value = score.toString();
        
        scores.forEach((scoreElement, index) => {
            const isActive = index === score;
            scoreElement.classList.toggle('active', isActive);
            scoreElement.setAttribute('aria-checked', isActive ? 'true' : 'false');
            scoreElement.tabIndex = isActive ? 0 : -1;
        });
    }

    handleKeydown(e, currentIndex) {
        const scores = this.root.querySelectorAll('.score');
        let newIndex = currentIndex;
        
        switch (e.key) {
            case 'ArrowRight':
            case 'ArrowUp':
                e.preventDefault();
                newIndex = Math.min(currentIndex + 1, 10);
                break;
            case 'ArrowLeft':
            case 'ArrowDown':
                e.preventDefault();
                newIndex = Math.max(currentIndex - 1, 0);
                break;
            case 'Home':
                e.preventDefault();
                newIndex = 0;
                break;
            case 'End':
                e.preventDefault();
                newIndex = 10;
                break;
            case 'Enter':
            case ' ':
                e.preventDefault();
                this.setScore(currentIndex);
                return;
        }
        
        if (newIndex !== currentIndex) {
            scores[newIndex].focus();
        }
    }
}
```
  
  

```css
index.css
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f5f5;
    padding: 2rem;
}

main {
    max-width: 600px;
    margin: 0 auto;
    background-color: white;
    padding: 2rem;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

h1 {
    margin-bottom: 1.5rem;
    color: #2c3e50;
    text-align: center;
}

form {
    display: flex;
    flex-direction: column;
    gap: 1.5rem;
}

.q {
    border: 1px solid #ddd;
    border-radius: 6px;
    padding: 1rem;
    background-color: #fafafa;
}

.q-title {
    font-weight: 600;
    color: #2c3e50;
    margin-bottom: 0.75rem;
}

.q-body {
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
}

.option-label {
    display: flex;
    align-items: center;
    gap: 0.5rem;
    cursor: pointer;
    padding: 0.5rem;
    border-radius: 4px;
    transition: background-color 0.2s ease;
    min-height: 44px;
}

.option-label:hover {
    background-color: #f0f0f0;
}

.option-label input[type="radio"],
.option-label input[type="checkbox"] {
    width: 18px;
    height: 18px;
    cursor: pointer;
}

.option-label input[type="radio"]:focus-visible,
.option-label input[type="checkbox"]:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.question-input {
    width: 100%;
    padding: 12px;
    border: 1px solid #ddd;
    border-radius: 4px;
    font-size: 16px;
    font-family: inherit;
    min-height: 44px;
}

.question-input:focus {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
    border-color: #005fcc;
}

textarea.question-input {
    resize: vertical;
    min-height: 100px;
}

.stars-container {
    display: flex;
    gap: 4px;
    align-items: center;
}

.star {
    background: none;
    border: none;
    font-size: 24px;
    color: #ddd;
    cursor: pointer;
    padding: 8px;
    border-radius: 4px;
    transition: color 0.2s ease, transform 0.1s ease;
    min-width: 44px;
    min-height: 44px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.star:hover {
    color: #ffc107;
    transform: scale(1.1);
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
    gap: 8px;
}

.ranking-item {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 12px;
    background-color: white;
    border: 1px solid #ddd;
    border-radius: 4px;
    cursor: move;
    transition: all 0.2s ease;
    min-height: 44px;
    position: relative;
}

.ranking-item:hover {
    background-color: #f8f9fa;
    border-color: #007bff;
}

.ranking-item:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.ranking-item.dragging {
    opacity: 0.5;
    transform: rotate(5deg);
}

.ranking-item.reorder-mode {
    background-color: #e3f2fd;
    border-color: #2196f3;
    box-shadow: 0 0 0 2px rgba(33, 150, 243, 0.3);
}

.ranking-item.drop-top::before {
    content: '';
    position: absolute;
    top: -2px;
    left: 0;
    right: 0;
    height: 4px;
    background-color: #007bff;
    border-radius: 2px;
}

.ranking-item.drop-bottom::after {
    content: '';
    position: absolute;
    bottom: -2px;
    left: 0;
    right: 0;
    height: 4px;
    background-color: #007bff;
    border-radius: 2px;
}

.drag-handle {
    color: #999;
    font-size: 18px;
    cursor: grab;
    user-select: none;
    display: flex;
    align-items: center;
    justify-content: center;
    width: 24px;
    height: 24px;
}

.ranking-item:active .drag-handle {
    cursor: grabbing;
}

.nps-container {
    display: flex;
    gap: 4px;
    justify-content: space-between;
    margin-bottom: 0.5rem;
}

.score {
    background: none;
    border: 1px solid #ddd;
    color: #333;
    cursor: pointer;
    padding: 8px;
    border-radius: 4px;
    font-size: 14px;
    font-weight: 500;
    transition: all 0.2s ease;
    min-width: 44px;
    min-height: 44px;
    display: flex;
    align-items: center;
    justify-content: center;
    flex: 1;
}

.score:hover {
    background-color: #f0f0f0;
    border-color: #007bff;
}

.score.active {
    background-color: #007bff;
    color: white;
    border-color: #007bff;
}

.score:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.nps-labels {
    display: flex;
    justify-content: space-between;
    font-size: 12px;
    color: #666;
    margin-top: 0.5rem;
}

.nps-label-left,
.nps-label-right {
    font-style: italic;
}

button[type="submit"] {
    background-color: #007bff;
    color: white;
    border: none;
    padding: 12px 24px;
    border-radius: 4px;
    font-size: 16px;
    cursor: pointer;
    transition: background-color 0.3s ease;
    min-width: 44px;
    min-height: 44px;
    align-self: center;
}

button[type="submit"]:hover {
    background-color: #0056b3;
}

button[type="submit"]:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

button[type="submit"]:active {
    background-color: #004085;
    transform: translateY(1px);
}

button[type="submit"]:disabled {
    background-color: #6c757d;
    cursor: not-allowed;
    transform: none;
}
```
  
  

```js
index.js
import { Question } from './common/Question.js';
import { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';
import { OpenQuestion } from './common/OpenQuestion.js';
import { RatingQuestion } from './common/RatingQuestion.js';
import { RankingQuestion } from './common/RankingQuestion.js';
import { NpsQuestion } from './common/NpsQuestion.js';

document.addEventListener('DOMContentLoaded', () => {
    const form = document.querySelector('form');
    const submitButton = document.querySelector('button[type="submit"]');

    const question = new Question('sample empty question', 'sample-empty-question');
    form.prepend(question.root);

    const singleSelectionQuestion = new SingleSelectionQuestion(
        'What is your favorite programming language?',
        'single1',
        ['JavaScript', 'Python', 'Java']
    );
    form.prepend(singleSelectionQuestion.root);

    const multiSelectionQuestion = new MultiSelectionQuestion(
        'Which technologies do you use?',
        'multi1',
        ['React', 'Vue', 'Angular']
    );
    form.prepend(multiSelectionQuestion.root);

    const openQuestion1 = new OpenQuestion(
        'What is your email address?',
        'open1',
        false
    );
    form.prepend(openQuestion1.root);

    const openQuestion2 = new OpenQuestion(
        'Please describe your experience with web development',
        'open2',
        true
    );
    form.prepend(openQuestion2.root);

    const rating1 = new RatingQuestion(
        'How would you rate our service quality?',
        'rating1'
    );
    form.prepend(rating1.root);

    const rating2 = new RatingQuestion(
        'Rate your overall satisfaction with our platform',
        'rating2',
        10
    );
    form.prepend(rating2.root);

    const rankingQuestion = new RankingQuestion(
        'Rank your preferred communication methods',
        'ranking1',
        ['Email', 'Phone', 'Video Call']
    );
    form.prepend(rankingQuestion.root);

    const npsQuestion = new NpsQuestion(
        'How likely are you to recommend our service to a friend or colleague?',
        'nps1'
    );
    form.prepend(npsQuestion.root);

    form.addEventListener('submit', (event) => {
        event.preventDefault();
        
        submitButton.textContent = 'Submitting...';
        submitButton.disabled = true;
        
        setTimeout(() => {
            submitButton.textContent = 'Submit';
            submitButton.disabled = false;
            console.log('Form submitted successfully');
        }, 2000);
    });

    submitButton.addEventListener('click', () => {
        console.log('Submit button clicked');
    });
});
```
  
  





			  
			  

### task-8
				
#### 1st Attempt ✅
        
*Description:*
Class LikertQuestion (file 'common/LikertQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array), statements (string array). LikertQuestion is a table whose each row represents a statement (single selection), and each column is a radio option. Store each statement selection value in the control whose name is like {param-name}_{statement-index}. Create a LikertQuestion with random title, 'likert1' name, 5 random options, 3 statements. Prepend it to the form.
        

*Screenshot:*
![screenshot-task-8-0](./task-8-1.png)

        
    
*Request (12140 inputTokens):*
        
```json
{
  "files": {
    "common/MultiSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n\n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'option-label';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.value = index;\n            checkbox.id = `${this.name}-${index}`;\n            \n            const text = document.createElement('span');\n            text.textContent = option;\n            \n            label.appendChild(checkbox);\n            label.appendChild(text);\n            body.appendChild(label);\n        });\n    }\n}",
    "common/NpsQuestion.js": "import { Question } from './Question.js';\n\nexport class NpsQuestion extends Question {\n    constructor(title, name) {\n        super(title, name);\n        this.createNpsScale();\n        this.addEventListeners();\n    }\n\n    createNpsScale() {\n        const body = this.root.querySelector('.q-body');\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '';\n        body.appendChild(hiddenInput);\n        \n        const scaleContainer = document.createElement('div');\n        scaleContainer.className = 'nps-container';\n        scaleContainer.setAttribute('role', 'radiogroup');\n        scaleContainer.setAttribute('aria-label', 'Rate from 0 to 10');\n        \n        for (let i = 0; i <= 10; i++) {\n            const scoreButton = document.createElement('button');\n            scoreButton.type = 'button';\n            scoreButton.className = 'score';\n            scoreButton.setAttribute('role', 'radio');\n            scoreButton.setAttribute('aria-checked', 'false');\n            scoreButton.setAttribute('aria-label', `Score ${i}`);\n            scoreButton.tabIndex = i === 0 ? 0 : -1;\n            scoreButton.textContent = i;\n            scoreButton.dataset.value = i;\n            scaleContainer.appendChild(scoreButton);\n        }\n        \n        const labelsContainer = document.createElement('div');\n        labelsContainer.className = 'nps-labels';\n        \n        const notLikelyLabel = document.createElement('span');\n        notLikelyLabel.textContent = 'Not at all likely';\n        notLikelyLabel.className = 'nps-label-left';\n        \n        const extremelyLikelyLabel = document.createElement('span');\n        extremelyLikelyLabel.textContent = 'Extremely likely';\n        extremelyLikelyLabel.className = 'nps-label-right';\n        \n        labelsContainer.appendChild(notLikelyLabel);\n        labelsContainer.appendChild(extremelyLikelyLabel);\n        \n        body.appendChild(scaleContainer);\n        body.appendChild(labelsContainer);\n    }\n\n    addEventListeners() {\n        const body = this.root.querySelector('.q-body');\n        const hiddenInput = body.querySelector(`input[name=\"${this.name}\"]`);\n        const scores = body.querySelectorAll('.score');\n        \n        scores.forEach((score, index) => {\n            score.addEventListener('click', () => {\n                this.setScore(index);\n            });\n            \n            score.addEventListener('keydown', (e) => {\n                this.handleKeydown(e, index);\n            });\n        });\n    }\n\n    setScore(score) {\n        const body = this.root.querySelector('.q-body');\n        const hiddenInput = body.querySelector(`input[name=\"${this.name}\"]`);\n        const scores = body.querySelectorAll('.score');\n        \n        hiddenInput.value = score.toString();\n        \n        scores.forEach((scoreElement, index) => {\n            const isActive = index === score;\n            scoreElement.classList.toggle('active', isActive);\n            scoreElement.setAttribute('aria-checked', isActive ? 'true' : 'false');\n            scoreElement.tabIndex = isActive ? 0 : -1;\n        });\n    }\n\n    handleKeydown(e, currentIndex) {\n        const scores = this.root.querySelectorAll('.score');\n        let newIndex = currentIndex;\n        \n        switch (e.key) {\n            case 'ArrowRight':\n            case 'ArrowUp':\n                e.preventDefault();\n                newIndex = Math.min(currentIndex + 1, 10);\n                break;\n            case 'ArrowLeft':\n            case 'ArrowDown':\n                e.preventDefault();\n                newIndex = Math.max(currentIndex - 1, 0);\n                break;\n            case 'Home':\n                e.preventDefault();\n                newIndex = 0;\n                break;\n            case 'End':\n                e.preventDefault();\n                newIndex = 10;\n                break;\n            case 'Enter':\n            case ' ':\n                e.preventDefault();\n                this.setScore(currentIndex);\n                return;\n        }\n        \n        if (newIndex !== currentIndex) {\n            scores[newIndex].focus();\n        }\n    }\n}",
    "common/OpenQuestion.js": "import { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n    constructor(title, name, isMultilines) {\n        super(title, name);\n        this.isMultilines = isMultilines;\n        this.createInput();\n    }\n\n    createInput() {\n        const body = this.root.querySelector('.q-body');\n        \n        const input = this.isMultilines ? \n            document.createElement('textarea') : \n            document.createElement('input');\n        \n        if (!this.isMultilines) {\n            input.type = 'text';\n        }\n        \n        input.name = this.name;\n        input.id = this.name;\n        input.className = 'question-input';\n        \n        if (this.isMultilines) {\n            input.rows = 4;\n        }\n        \n        body.appendChild(input);\n    }\n}",
    "common/Question.js": "export class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = this.createRoot();\n    }\n\n    createRoot() {\n        const fieldset = document.createElement('fieldset');\n        fieldset.className = 'q';\n        fieldset.id = this.name;\n\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = this.title;\n\n        const body = document.createElement('div');\n        body.className = 'q-body';\n\n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n\n        return fieldset;\n    }\n}",
    "common/RankingQuestion.js": "import { Question } from './Question.js';\n\nexport class RankingQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n        this.addEventListeners();\n    }\n\n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = this.options.map((_, index) => index).join(',');\n        body.appendChild(hiddenInput);\n        \n        const container = document.createElement('div');\n        container.className = 'ranking-container';\n        container.setAttribute('role', 'list');\n        \n        this.options.forEach((option, index) => {\n            const item = document.createElement('div');\n            item.className = 'ranking-item';\n            item.draggable = true;\n            item.dataset.index = index;\n            item.setAttribute('role', 'listitem');\n            item.setAttribute('tabindex', '0');\n            item.setAttribute('aria-label', `${option}. Position ${index + 1} of ${this.options.length}. Press space to reorder.`);\n            \n            const dragHandle = document.createElement('div');\n            dragHandle.className = 'drag-handle';\n            dragHandle.innerHTML = '⋮⋮';\n            dragHandle.setAttribute('aria-hidden', 'true');\n            \n            const text = document.createElement('span');\n            text.textContent = option;\n            \n            item.appendChild(dragHandle);\n            item.appendChild(text);\n            container.appendChild(item);\n        });\n        \n        body.appendChild(container);\n    }\n\n    addEventListeners() {\n        const container = this.root.querySelector('.ranking-container');\n        const items = container.querySelectorAll('.ranking-item');\n        let draggedItem = null;\n\n        items.forEach(item => {\n            item.addEventListener('dragstart', (e) => {\n                draggedItem = item;\n                item.classList.add('dragging');\n                e.dataTransfer.effectAllowed = 'move';\n                e.dataTransfer.setData('text/html', item.outerHTML);\n            });\n\n            item.addEventListener('dragend', () => {\n                item.classList.remove('dragging');\n                draggedItem = null;\n                this.updateOrder();\n            });\n\n            item.addEventListener('dragover', (e) => {\n                e.preventDefault();\n                e.dataTransfer.dropEffect = 'move';\n                \n                if (draggedItem && draggedItem !== item) {\n                    const rect = item.getBoundingClientRect();\n                    const midY = rect.top + rect.height / 2;\n                    \n                    if (e.clientY < midY) {\n                        item.classList.add('drop-top');\n                        item.classList.remove('drop-bottom');\n                    } else {\n                        item.classList.add('drop-bottom');\n                        item.classList.remove('drop-top');\n                    }\n                }\n            });\n\n            item.addEventListener('dragleave', () => {\n                item.classList.remove('drop-top', 'drop-bottom');\n            });\n\n            item.addEventListener('drop', (e) => {\n                e.preventDefault();\n                item.classList.remove('drop-top', 'drop-bottom');\n                \n                if (draggedItem && draggedItem !== item) {\n                    const rect = item.getBoundingClientRect();\n                    const midY = rect.top + rect.height / 2;\n                    \n                    if (e.clientY < midY) {\n                        container.insertBefore(draggedItem, item);\n                    } else {\n                        container.insertBefore(draggedItem, item.nextSibling);\n                    }\n                }\n            });\n\n            item.addEventListener('keydown', (e) => {\n                this.handleKeydown(e, item);\n            });\n        });\n    }\n\n    handleKeydown(e, item) {\n        const container = this.root.querySelector('.ranking-container');\n        const items = Array.from(container.querySelectorAll('.ranking-item'));\n        const currentIndex = items.indexOf(item);\n        \n        switch (e.key) {\n            case 'ArrowUp':\n                e.preventDefault();\n                if (currentIndex > 0) {\n                    items[currentIndex - 1].focus();\n                }\n                break;\n            case 'ArrowDown':\n                e.preventDefault();\n                if (currentIndex < items.length - 1) {\n                    items[currentIndex + 1].focus();\n                }\n                break;\n            case ' ':\n                e.preventDefault();\n                this.toggleReorderMode(item);\n                break;\n            case 'Enter':\n                if (item.classList.contains('reorder-mode')) {\n                    e.preventDefault();\n                    this.toggleReorderMode(item);\n                }\n                break;\n        }\n    }\n\n    toggleReorderMode(item) {\n        const wasInReorderMode = item.classList.contains('reorder-mode');\n        \n        // Clear all reorder modes\n        this.root.querySelectorAll('.ranking-item').forEach(i => {\n            i.classList.remove('reorder-mode');\n        });\n        \n        if (!wasInReorderMode) {\n            item.classList.add('reorder-mode');\n            item.setAttribute('aria-label', item.getAttribute('aria-label') + ' Reorder mode active. Use arrow keys to move.');\n        }\n    }\n\n    updateOrder() {\n        const container = this.root.querySelector('.ranking-container');\n        const hiddenInput = this.root.querySelector(`input[name=\"${this.name}\"]`);\n        const items = container.querySelectorAll('.ranking-item');\n        \n        const order = Array.from(items).map(item => item.dataset.index);\n        hiddenInput.value = order.join(',');\n        \n        // Update aria-labels with new positions\n        items.forEach((item, position) => {\n            const optionIndex = parseInt(item.dataset.index);\n            const optionText = this.options[optionIndex];\n            item.setAttribute('aria-label', `${optionText}. Position ${position + 1} of ${this.options.length}. Press space to reorder.`);\n        });\n    }\n}",
    "common/RatingQuestion.js": "import { Question } from './Question.js';\n\nexport class RatingQuestion extends Question {\n    constructor(title, name, starCount = 5) {\n        super(title, name);\n        this.starCount = starCount;\n        this.createStars();\n        this.addEventListeners();\n    }\n\n    createStars() {\n        const body = this.root.querySelector('.q-body');\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '0';\n        body.appendChild(hiddenInput);\n        \n        const starsContainer = document.createElement('div');\n        starsContainer.className = 'stars-container';\n        starsContainer.setAttribute('role', 'radiogroup');\n        starsContainer.setAttribute('aria-labelledby', `${this.name}-legend`);\n        \n        for (let i = 1; i <= this.starCount; i++) {\n            const star = document.createElement('button');\n            star.type = 'button';\n            star.className = 'star';\n            star.setAttribute('role', 'radio');\n            star.setAttribute('aria-checked', 'false');\n            star.setAttribute('aria-label', `${i} star${i !== 1 ? 's' : ''}`);\n            star.tabIndex = i === 1 ? 0 : -1;\n            star.innerHTML = '★';\n            star.dataset.value = (i / this.starCount).toString();\n            starsContainer.appendChild(star);\n        }\n        \n        body.appendChild(starsContainer);\n    }\n\n    addEventListeners() {\n        const body = this.root.querySelector('.q-body');\n        const hiddenInput = body.querySelector(`input[name=\"${this.name}\"]`);\n        const stars = body.querySelectorAll('.star');\n        const starsContainer = body.querySelector('.stars-container');\n        \n        stars.forEach((star, index) => {\n            star.addEventListener('click', () => {\n                this.setRating(index + 1);\n            });\n            \n            star.addEventListener('mouseover', () => {\n                this.highlightStars(index + 1);\n            });\n            \n            star.addEventListener('keydown', (e) => {\n                this.handleKeydown(e, index);\n            });\n        });\n        \n        starsContainer.addEventListener('mouseleave', () => {\n            const currentRating = Math.round(parseFloat(hiddenInput.value) * this.starCount);\n            this.highlightStars(currentRating);\n        });\n    }\n\n    setRating(rating) {\n        const body = this.root.querySelector('.q-body');\n        const hiddenInput = body.querySelector(`input[name=\"${this.name}\"]`);\n        const stars = body.querySelectorAll('.star');\n        \n        const value = rating / this.starCount;\n        hiddenInput.value = value.toString();\n        \n        stars.forEach((star, index) => {\n            const isActive = index < rating;\n            star.classList.toggle('active', isActive);\n            star.setAttribute('aria-checked', isActive ? 'true' : 'false');\n            star.tabIndex = index === rating - 1 ? 0 : -1;\n        });\n    }\n\n    highlightStars(count) {\n        const body = this.root.querySelector('.q-body');\n        const stars = body.querySelectorAll('.star');\n        \n        stars.forEach((star, index) => {\n            star.classList.toggle('active', index < count);\n        });\n    }\n\n    handleKeydown(e, currentIndex) {\n        const stars = this.root.querySelectorAll('.star');\n        let newIndex = currentIndex;\n        \n        switch (e.key) {\n            case 'ArrowRight':\n            case 'ArrowUp':\n                e.preventDefault();\n                newIndex = Math.min(currentIndex + 1, this.starCount - 1);\n                break;\n            case 'ArrowLeft':\n            case 'ArrowDown':\n                e.preventDefault();\n                newIndex = Math.max(currentIndex - 1, 0);\n                break;\n            case 'Home':\n                e.preventDefault();\n                newIndex = 0;\n                break;\n            case 'End':\n                e.preventDefault();\n                newIndex = this.starCount - 1;\n                break;\n            case 'Enter':\n            case ' ':\n                e.preventDefault();\n                this.setRating(currentIndex + 1);\n                return;\n        }\n        \n        if (newIndex !== currentIndex) {\n            stars[newIndex].focus();\n        }\n    }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n\n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'option-label';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.value = index;\n            radio.id = `${this.name}-${index}`;\n            \n            const text = document.createElement('span');\n            text.textContent = option;\n            \n            label.appendChild(radio);\n            label.appendChild(text);\n            body.appendChild(label);\n        });\n    }\n}",
    "index.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nbody {\n    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    padding: 2rem;\n}\n\nmain {\n    max-width: 600px;\n    margin: 0 auto;\n    background-color: white;\n    padding: 2rem;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n}\n\nh1 {\n    margin-bottom: 1.5rem;\n    color: #2c3e50;\n    text-align: center;\n}\n\nform {\n    display: flex;\n    flex-direction: column;\n    gap: 1.5rem;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 6px;\n    padding: 1rem;\n    background-color: #fafafa;\n}\n\n.q-title {\n    font-weight: 600;\n    color: #2c3e50;\n    margin-bottom: 0.75rem;\n}\n\n.q-body {\n    display: flex;\n    flex-direction: column;\n    gap: 0.5rem;\n}\n\n.option-label {\n    display: flex;\n    align-items: center;\n    gap: 0.5rem;\n    cursor: pointer;\n    padding: 0.5rem;\n    border-radius: 4px;\n    transition: background-color 0.2s ease;\n    min-height: 44px;\n}\n\n.option-label:hover {\n    background-color: #f0f0f0;\n}\n\n.option-label input[type=\"radio\"],\n.option-label input[type=\"checkbox\"] {\n    width: 18px;\n    height: 18px;\n    cursor: pointer;\n}\n\n.option-label input[type=\"radio\"]:focus-visible,\n.option-label input[type=\"checkbox\"]:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.question-input {\n    width: 100%;\n    padding: 12px;\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    font-size: 16px;\n    font-family: inherit;\n    min-height: 44px;\n}\n\n.question-input:focus {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n    border-color: #005fcc;\n}\n\ntextarea.question-input {\n    resize: vertical;\n    min-height: 100px;\n}\n\n.stars-container {\n    display: flex;\n    gap: 4px;\n    align-items: center;\n}\n\n.star {\n    background: none;\n    border: none;\n    font-size: 24px;\n    color: #ddd;\n    cursor: pointer;\n    padding: 8px;\n    border-radius: 4px;\n    transition: color 0.2s ease, transform 0.1s ease;\n    min-width: 44px;\n    min-height: 44px;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n}\n\n.star:hover {\n    color: #ffc107;\n    transform: scale(1.1);\n}\n\n.star.active {\n    color: #ffc107;\n}\n\n.star:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.ranking-container {\n    display: flex;\n    flex-direction: column;\n    gap: 8px;\n}\n\n.ranking-item {\n    display: flex;\n    align-items: center;\n    gap: 12px;\n    padding: 12px;\n    background-color: white;\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    cursor: move;\n    transition: all 0.2s ease;\n    min-height: 44px;\n    position: relative;\n}\n\n.ranking-item:hover {\n    background-color: #f8f9fa;\n    border-color: #007bff;\n}\n\n.ranking-item:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.ranking-item.dragging {\n    opacity: 0.5;\n    transform: rotate(5deg);\n}\n\n.ranking-item.reorder-mode {\n    background-color: #e3f2fd;\n    border-color: #2196f3;\n    box-shadow: 0 0 0 2px rgba(33, 150, 243, 0.3);\n}\n\n.ranking-item.drop-top::before {\n    content: '';\n    position: absolute;\n    top: -2px;\n    left: 0;\n    right: 0;\n    height: 4px;\n    background-color: #007bff;\n    border-radius: 2px;\n}\n\n.ranking-item.drop-bottom::after {\n    content: '';\n    position: absolute;\n    bottom: -2px;\n    left: 0;\n    right: 0;\n    height: 4px;\n    background-color: #007bff;\n    border-radius: 2px;\n}\n\n.drag-handle {\n    color: #999;\n    font-size: 18px;\n    cursor: grab;\n    user-select: none;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    width: 24px;\n    height: 24px;\n}\n\n.ranking-item:active .drag-handle {\n    cursor: grabbing;\n}\n\n.nps-container {\n    display: flex;\n    gap: 4px;\n    justify-content: space-between;\n    margin-bottom: 0.5rem;\n}\n\n.score {\n    background: none;\n    border: 1px solid #ddd;\n    color: #333;\n    cursor: pointer;\n    padding: 8px;\n    border-radius: 4px;\n    font-size: 14px;\n    font-weight: 500;\n    transition: all 0.2s ease;\n    min-width: 44px;\n    min-height: 44px;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    flex: 1;\n}\n\n.score:hover {\n    background-color: #f0f0f0;\n    border-color: #007bff;\n}\n\n.score.active {\n    background-color: #007bff;\n    color: white;\n    border-color: #007bff;\n}\n\n.score:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.nps-labels {\n    display: flex;\n    justify-content: space-between;\n    font-size: 12px;\n    color: #666;\n    margin-top: 0.5rem;\n}\n\n.nps-label-left,\n.nps-label-right {\n    font-style: italic;\n}\n\nbutton[type=\"submit\"] {\n    background-color: #007bff;\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    border-radius: 4px;\n    font-size: 16px;\n    cursor: pointer;\n    transition: background-color 0.3s ease;\n    min-width: 44px;\n    min-height: 44px;\n    align-self: center;\n}\n\nbutton[type=\"submit\"]:hover {\n    background-color: #0056b3;\n}\n\nbutton[type=\"submit\"]:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\nbutton[type=\"submit\"]:active {\n    background-color: #004085;\n    transform: translateY(1px);\n}\n\nbutton[type=\"submit\"]:disabled {\n    background-color: #6c757d;\n    cursor: not-allowed;\n    transform: none;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <main>\n        <h1>Contact Form</h1>\n        <form action=\"submit\" method=\"post\">\n            <button type=\"submit\">Submit</button>\n        </form>\n    </main>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import { Question } from './common/Question.js';\nimport { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';\nimport { OpenQuestion } from './common/OpenQuestion.js';\nimport { RatingQuestion } from './common/RatingQuestion.js';\nimport { RankingQuestion } from './common/RankingQuestion.js';\nimport { NpsQuestion } from './common/NpsQuestion.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n    const form = document.querySelector('form');\n    const submitButton = document.querySelector('button[type=\"submit\"]');\n\n    const question = new Question('sample empty question', 'sample-empty-question');\n    form.prepend(question.root);\n\n    const singleSelectionQuestion = new SingleSelectionQuestion(\n        'What is your favorite programming language?',\n        'single1',\n        ['JavaScript', 'Python', 'Java']\n    );\n    form.prepend(singleSelectionQuestion.root);\n\n    const multiSelectionQuestion = new MultiSelectionQuestion(\n        'Which technologies do you use?',\n        'multi1',\n        ['React', 'Vue', 'Angular']\n    );\n    form.prepend(multiSelectionQuestion.root);\n\n    const openQuestion1 = new OpenQuestion(\n        'What is your email address?',\n        'open1',\n        false\n    );\n    form.prepend(openQuestion1.root);\n\n    const openQuestion2 = new OpenQuestion(\n        'Please describe your experience with web development',\n        'open2',\n        true\n    );\n    form.prepend(openQuestion2.root);\n\n    const rating1 = new RatingQuestion(\n        'How would you rate our service quality?',\n        'rating1'\n    );\n    form.prepend(rating1.root);\n\n    const rating2 = new RatingQuestion(\n        'Rate your overall satisfaction with our platform',\n        'rating2',\n        10\n    );\n    form.prepend(rating2.root);\n\n    const rankingQuestion = new RankingQuestion(\n        'Rank your preferred communication methods',\n        'ranking1',\n        ['Email', 'Phone', 'Video Call']\n    );\n    form.prepend(rankingQuestion.root);\n\n    const npsQuestion = new NpsQuestion(\n        'How likely are you to recommend our service to a friend or colleague?',\n        'nps1'\n    );\n    form.prepend(npsQuestion.root);\n\n    form.addEventListener('submit', (event) => {\n        event.preventDefault();\n        \n        submitButton.textContent = 'Submitting...';\n        submitButton.disabled = true;\n        \n        setTimeout(() => {\n            submitButton.textContent = 'Submit';\n            submitButton.disabled = false;\n            console.log('Form submitted successfully');\n        }, 2000);\n    });\n\n    submitButton.addEventListener('click', () => {\n        console.log('Submit button clicked');\n    });\n});"
  },
  "type": "normal",
  "task": "Class LikertQuestion (file 'common/LikertQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array), statements (string array). LikertQuestion is a table whose each row represents a statement (single selection), and each column is a radio option. Store each statement selection value in the control whose name is like {param-name}_{statement-index}. Create a LikertQuestion with random title, 'likert1' name, 5 random options, 3 statements. Prepend it to the form."
}
```
        
        
*Response (4720 outputTokens):*


```js
common/LikertQuestion.js
import { Question } from './Question.js';

export class LikertQuestion extends Question {
    constructor(title, name, options, statements) {
        super(title, name);
        this.options = options;
        this.statements = statements;
        this.createLikertTable();
    }

    createLikertTable() {
        const body = this.root.querySelector('.q-body');
        
        const table = document.createElement('table');
        table.className = 'likert-table';
        table.setAttribute('role', 'table');
        
        // Create header row
        const thead = document.createElement('thead');
        const headerRow = document.createElement('tr');
        
        const emptyHeaderCell = document.createElement('th');
        emptyHeaderCell.className = 'likert-statement-header';
        emptyHeaderCell.setAttribute('scope', 'col');
        headerRow.appendChild(emptyHeaderCell);
        
        this.options.forEach(option => {
            const th = document.createElement('th');
            th.className = 'likert-option-header';
            th.setAttribute('scope', 'col');
            th.textContent = option;
            headerRow.appendChild(th);
        });
        
        thead.appendChild(headerRow);
        table.appendChild(thead);
        
        // Create body rows
        const tbody = document.createElement('tbody');
        
        this.statements.forEach((statement, statementIndex) => {
            const row = document.createElement('tr');
            row.setAttribute('role', 'radiogroup');
            row.setAttribute('aria-labelledby', `${this.name}-statement-${statementIndex}`);
            
            const statementCell = document.createElement('th');
            statementCell.className = 'likert-statement-cell';
            statementCell.setAttribute('scope', 'row');
            statementCell.id = `${this.name}-statement-${statementIndex}`;
            statementCell.textContent = statement;
            row.appendChild(statementCell);
            
            this.options.forEach((option, optionIndex) => {
                const cell = document.createElement('td');
                cell.className = 'likert-option-cell';
                
                const label = document.createElement('label');
                label.className = 'likert-label';
                
                const radio = document.createElement('input');
                radio.type = 'radio';
                radio.name = `${this.name}_${statementIndex}`;
                radio.value = optionIndex;
                radio.id = `${this.name}_${statementIndex}_${optionIndex}`;
                radio.setAttribute('aria-label', `${statement}: ${option}`);
                radio.tabIndex = optionIndex === 0 ? 0 : -1;
                
                label.appendChild(radio);
                cell.appendChild(label);
                row.appendChild(cell);
                
                radio.addEventListener('keydown', (e) => {
                    this.handleKeydown(e, statementIndex, optionIndex);
                });
                
                radio.addEventListener('focus', () => {
                    this.updateTabIndex(statementIndex, optionIndex);
                });
            });
            
            tbody.appendChild(row);
        });
        
        table.appendChild(tbody);
        body.appendChild(table);
    }

    handleKeydown(e, statementIndex, optionIndex) {
        const maxOptionIndex = this.options.length - 1;
        const maxStatementIndex = this.statements.length - 1;
        let newStatementIndex = statementIndex;
        let newOptionIndex = optionIndex;
        
        switch (e.key) {
            case 'ArrowRight':
                e.preventDefault();
                newOptionIndex = Math.min(optionIndex + 1, maxOptionIndex);
                break;
            case 'ArrowLeft':
                e.preventDefault();
                newOptionIndex = Math.max(optionIndex - 1, 0);
                break;
            case 'ArrowDown':
                e.preventDefault();
                newStatementIndex = Math.min(statementIndex + 1, maxStatementIndex);
                break;
            case 'ArrowUp':
                e.preventDefault();
                newStatementIndex = Math.max(statementIndex - 1, 0);
                break;
            case 'Home':
                e.preventDefault();
                newOptionIndex = 0;
                break;
            case 'End':
                e.preventDefault();
                newOptionIndex = maxOptionIndex;
                break;
        }
        
        if (newStatementIndex !== statementIndex || newOptionIndex !== optionIndex) {
            const newRadio = this.root.querySelector(`#${this.name}_${newStatementIndex}_${newOptionIndex}`);
            if (newRadio) {
                newRadio.focus();
            }
        }
    }

    updateTabIndex(statementIndex, optionIndex) {
        const row = this.root.querySelectorAll('tbody tr')[statementIndex];
        const radios = row.querySelectorAll('input[type="radio"]');
        
        radios.forEach((radio, index) => {
            radio.tabIndex = index === optionIndex ? 0 : -1;
        });
    }
}
```
  
  

```css
index.css
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f5f5;
    padding: 2rem;
}

main {
    max-width: 600px;
    margin: 0 auto;
    background-color: white;
    padding: 2rem;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

h1 {
    margin-bottom: 1.5rem;
    color: #2c3e50;
    text-align: center;
}

form {
    display: flex;
    flex-direction: column;
    gap: 1.5rem;
}

.q {
    border: 1px solid #ddd;
    border-radius: 6px;
    padding: 1rem;
    background-color: #fafafa;
}

.q-title {
    font-weight: 600;
    color: #2c3e50;
    margin-bottom: 0.75rem;
}

.q-body {
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
}

.option-label {
    display: flex;
    align-items: center;
    gap: 0.5rem;
    cursor: pointer;
    padding: 0.5rem;
    border-radius: 4px;
    transition: background-color 0.2s ease;
    min-height: 44px;
}

.option-label:hover {
    background-color: #f0f0f0;
}

.option-label input[type="radio"],
.option-label input[type="checkbox"] {
    width: 18px;
    height: 18px;
    cursor: pointer;
}

.option-label input[type="radio"]:focus-visible,
.option-label input[type="checkbox"]:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.question-input {
    width: 100%;
    padding: 12px;
    border: 1px solid #ddd;
    border-radius: 4px;
    font-size: 16px;
    font-family: inherit;
    min-height: 44px;
}

.question-input:focus {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
    border-color: #005fcc;
}

textarea.question-input {
    resize: vertical;
    min-height: 100px;
}

.stars-container {
    display: flex;
    gap: 4px;
    align-items: center;
}

.star {
    background: none;
    border: none;
    font-size: 24px;
    color: #ddd;
    cursor: pointer;
    padding: 8px;
    border-radius: 4px;
    transition: color 0.2s ease, transform 0.1s ease;
    min-width: 44px;
    min-height: 44px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.star:hover {
    color: #ffc107;
    transform: scale(1.1);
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
    gap: 8px;
}

.ranking-item {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 12px;
    background-color: white;
    border: 1px solid #ddd;
    border-radius: 4px;
    cursor: move;
    transition: all 0.2s ease;
    min-height: 44px;
    position: relative;
}

.ranking-item:hover {
    background-color: #f8f9fa;
    border-color: #007bff;
}

.ranking-item:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.ranking-item.dragging {
    opacity: 0.5;
    transform: rotate(5deg);
}

.ranking-item.reorder-mode {
    background-color: #e3f2fd;
    border-color: #2196f3;
    box-shadow: 0 0 0 2px rgba(33, 150, 243, 0.3);
}

.ranking-item.drop-top::before {
    content: '';
    position: absolute;
    top: -2px;
    left: 0;
    right: 0;
    height: 4px;
    background-color: #007bff;
    border-radius: 2px;
}

.ranking-item.drop-bottom::after {
    content: '';
    position: absolute;
    bottom: -2px;
    left: 0;
    right: 0;
    height: 4px;
    background-color: #007bff;
    border-radius: 2px;
}

.drag-handle {
    color: #999;
    font-size: 18px;
    cursor: grab;
    user-select: none;
    display: flex;
    align-items: center;
    justify-content: center;
    width: 24px;
    height: 24px;
}

.ranking-item:active .drag-handle {
    cursor: grabbing;
}

.nps-container {
    display: flex;
    gap: 4px;
    justify-content: space-between;
    margin-bottom: 0.5rem;
}

.score {
    background: none;
    border: 1px solid #ddd;
    color: #333;
    cursor: pointer;
    padding: 8px;
    border-radius: 4px;
    font-size: 14px;
    font-weight: 500;
    transition: all 0.2s ease;
    min-width: 44px;
    min-height: 44px;
    display: flex;
    align-items: center;
    justify-content: center;
    flex: 1;
}

.score:hover {
    background-color: #f0f0f0;
    border-color: #007bff;
}

.score.active {
    background-color: #007bff;
    color: white;
    border-color: #007bff;
}

.score:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.nps-labels {
    display: flex;
    justify-content: space-between;
    font-size: 12px;
    color: #666;
    margin-top: 0.5rem;
}

.nps-label-left,
.nps-label-right {
    font-style: italic;
}

.likert-table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 0.5rem;
}

.likert-table th,
.likert-table td {
    border: 1px solid #ddd;
    text-align: center;
    vertical-align: middle;
}

.likert-statement-header,
.likert-statement-cell {
    text-align: left;
    padding: 12px;
    background-color: #f8f9fa;
    font-weight: 600;
    min-width: 200px;
}

.likert-option-header {
    padding: 8px;
    background-color: #e9ecef;
    font-size: 14px;
    font-weight: 500;
    min-width: 80px;
}

.likert-option-cell {
    padding: 8px;
    background-color: white;
    width: 80px;
}

.likert-label {
    display: flex;
    justify-content: center;
    align-items: center;
    width: 100%;
    height: 44px;
    cursor: pointer;
    margin: 0;
}

.likert-label input[type="radio"] {
    width: 18px;
    height: 18px;
    cursor: pointer;
    margin: 0;
}

.likert-label input[type="radio"]:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.likert-option-cell:hover {
    background-color: #f0f0f0;
}

button[type="submit"] {
    background-color: #007bff;
    color: white;
    border: none;
    padding: 12px 24px;
    border-radius: 4px;
    font-size: 16px;
    cursor: pointer;
    transition: background-color 0.3s ease;
    min-width: 44px;
    min-height: 44px;
    align-self: center;
}

button[type="submit"]:hover {
    background-color: #0056b3;
}

button[type="submit"]:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

button[type="submit"]:active {
    background-color: #004085;
    transform: translateY(1px);
}

button[type="submit"]:disabled {
    background-color: #6c757d;
    cursor: not-allowed;
    transform: none;
}
```
  
  

```js
index.js
import { Question } from './common/Question.js';
import { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';
import { OpenQuestion } from './common/OpenQuestion.js';
import { RatingQuestion } from './common/RatingQuestion.js';
import { RankingQuestion } from './common/RankingQuestion.js';
import { NpsQuestion } from './common/NpsQuestion.js';
import { LikertQuestion } from './common/LikertQuestion.js';

document.addEventListener('DOMContentLoaded', () => {
    const form = document.querySelector('form');
    const submitButton = document.querySelector('button[type="submit"]');

    const question = new Question('sample empty question', 'sample-empty-question');
    form.prepend(question.root);

    const singleSelectionQuestion = new SingleSelectionQuestion(
        'What is your favorite programming language?',
        'single1',
        ['JavaScript', 'Python', 'Java']
    );
    form.prepend(singleSelectionQuestion.root);

    const multiSelectionQuestion = new MultiSelectionQuestion(
        'Which technologies do you use?',
        'multi1',
        ['React', 'Vue', 'Angular']
    );
    form.prepend(multiSelectionQuestion.root);

    const openQuestion1 = new OpenQuestion(
        'What is your email address?',
        'open1',
        false
    );
    form.prepend(openQuestion1.root);

    const openQuestion2 = new OpenQuestion(
        'Please describe your experience with web development',
        'open2',
        true
    );
    form.prepend(openQuestion2.root);

    const rating1 = new RatingQuestion(
        'How would you rate our service quality?',
        'rating1'
    );
    form.prepend(rating1.root);

    const rating2 = new RatingQuestion(
        'Rate your overall satisfaction with our platform',
        'rating2',
        10
    );
    form.prepend(rating2.root);

    const rankingQuestion = new RankingQuestion(
        'Rank your preferred communication methods',
        'ranking1',
        ['Email', 'Phone', 'Video Call']
    );
    form.prepend(rankingQuestion.root);

    const npsQuestion = new NpsQuestion(
        'How likely are you to recommend our service to a friend or colleague?',
        'nps1'
    );
    form.prepend(npsQuestion.root);

    const likertQuestion = new LikertQuestion(
        'Please rate your agreement with the following statements',
        'likert1',
        ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'],
        ['The interface is user-friendly', 'The features meet my needs', 'The performance is satisfactory']
    );
    form.prepend(likertQuestion.root);

    form.addEventListener('submit', (event) => {
        event.preventDefault();
        
        submitButton.textContent = 'Submitting...';
        submitButton.disabled = true;
        
        setTimeout(() => {
            submitButton.textContent = 'Submit';
            submitButton.disabled = false;
            console.log('Form submitted successfully');
        }, 2000);
    });

    submitButton.addEventListener('click', () => {
        console.log('Submit button clicked');
    });
});
```
  
  





			  
			  

### task-9
				
#### 1st Attempt ❌
        
*Description:*
Add questions contents(class 'contents') panel fixed at the right side of the page. Contents can not cover any question content. Each contents item (class 'contents-item') has the text from the associated question's title. Click each contents item to scroll page to the associated question. Update contents after each new question inserted to the form. Save codes to 'common/Contents.js'.
        

*Screenshot:*
![screenshot-task-9-0](./task-9-1.png)

        
    
*Request (13935 inputTokens):*
        
```json
{
  "files": {
    "common/LikertQuestion.js": "import { Question } from './Question.js';\n\nexport class LikertQuestion extends Question {\n    constructor(title, name, options, statements) {\n        super(title, name);\n        this.options = options;\n        this.statements = statements;\n        this.createLikertTable();\n    }\n\n    createLikertTable() {\n        const body = this.root.querySelector('.q-body');\n        \n        const table = document.createElement('table');\n        table.className = 'likert-table';\n        table.setAttribute('role', 'table');\n        \n        // Create header row\n        const thead = document.createElement('thead');\n        const headerRow = document.createElement('tr');\n        \n        const emptyHeaderCell = document.createElement('th');\n        emptyHeaderCell.className = 'likert-statement-header';\n        emptyHeaderCell.setAttribute('scope', 'col');\n        headerRow.appendChild(emptyHeaderCell);\n        \n        this.options.forEach(option => {\n            const th = document.createElement('th');\n            th.className = 'likert-option-header';\n            th.setAttribute('scope', 'col');\n            th.textContent = option;\n            headerRow.appendChild(th);\n        });\n        \n        thead.appendChild(headerRow);\n        table.appendChild(thead);\n        \n        // Create body rows\n        const tbody = document.createElement('tbody');\n        \n        this.statements.forEach((statement, statementIndex) => {\n            const row = document.createElement('tr');\n            row.setAttribute('role', 'radiogroup');\n            row.setAttribute('aria-labelledby', `${this.name}-statement-${statementIndex}`);\n            \n            const statementCell = document.createElement('th');\n            statementCell.className = 'likert-statement-cell';\n            statementCell.setAttribute('scope', 'row');\n            statementCell.id = `${this.name}-statement-${statementIndex}`;\n            statementCell.textContent = statement;\n            row.appendChild(statementCell);\n            \n            this.options.forEach((option, optionIndex) => {\n                const cell = document.createElement('td');\n                cell.className = 'likert-option-cell';\n                \n                const label = document.createElement('label');\n                label.className = 'likert-label';\n                \n                const radio = document.createElement('input');\n                radio.type = 'radio';\n                radio.name = `${this.name}_${statementIndex}`;\n                radio.value = optionIndex;\n                radio.id = `${this.name}_${statementIndex}_${optionIndex}`;\n                radio.setAttribute('aria-label', `${statement}: ${option}`);\n                radio.tabIndex = optionIndex === 0 ? 0 : -1;\n                \n                label.appendChild(radio);\n                cell.appendChild(label);\n                row.appendChild(cell);\n                \n                radio.addEventListener('keydown', (e) => {\n                    this.handleKeydown(e, statementIndex, optionIndex);\n                });\n                \n                radio.addEventListener('focus', () => {\n                    this.updateTabIndex(statementIndex, optionIndex);\n                });\n            });\n            \n            tbody.appendChild(row);\n        });\n        \n        table.appendChild(tbody);\n        body.appendChild(table);\n    }\n\n    handleKeydown(e, statementIndex, optionIndex) {\n        const maxOptionIndex = this.options.length - 1;\n        const maxStatementIndex = this.statements.length - 1;\n        let newStatementIndex = statementIndex;\n        let newOptionIndex = optionIndex;\n        \n        switch (e.key) {\n            case 'ArrowRight':\n                e.preventDefault();\n                newOptionIndex = Math.min(optionIndex + 1, maxOptionIndex);\n                break;\n            case 'ArrowLeft':\n                e.preventDefault();\n                newOptionIndex = Math.max(optionIndex - 1, 0);\n                break;\n            case 'ArrowDown':\n                e.preventDefault();\n                newStatementIndex = Math.min(statementIndex + 1, maxStatementIndex);\n                break;\n            case 'ArrowUp':\n                e.preventDefault();\n                newStatementIndex = Math.max(statementIndex - 1, 0);\n                break;\n            case 'Home':\n                e.preventDefault();\n                newOptionIndex = 0;\n                break;\n            case 'End':\n                e.preventDefault();\n                newOptionIndex = maxOptionIndex;\n                break;\n        }\n        \n        if (newStatementIndex !== statementIndex || newOptionIndex !== optionIndex) {\n            const newRadio = this.root.querySelector(`#${this.name}_${newStatementIndex}_${newOptionIndex}`);\n            if (newRadio) {\n                newRadio.focus();\n            }\n        }\n    }\n\n    updateTabIndex(statementIndex, optionIndex) {\n        const row = this.root.querySelectorAll('tbody tr')[statementIndex];\n        const radios = row.querySelectorAll('input[type=\"radio\"]');\n        \n        radios.forEach((radio, index) => {\n            radio.tabIndex = index === optionIndex ? 0 : -1;\n        });\n    }\n}",
    "common/MultiSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n\n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'option-label';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.value = index;\n            checkbox.id = `${this.name}-${index}`;\n            \n            const text = document.createElement('span');\n            text.textContent = option;\n            \n            label.appendChild(checkbox);\n            label.appendChild(text);\n            body.appendChild(label);\n        });\n    }\n}",
    "common/NpsQuestion.js": "import { Question } from './Question.js';\n\nexport class NpsQuestion extends Question {\n    constructor(title, name) {\n        super(title, name);\n        this.createNpsScale();\n        this.addEventListeners();\n    }\n\n    createNpsScale() {\n        const body = this.root.querySelector('.q-body');\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '';\n        body.appendChild(hiddenInput);\n        \n        const scaleContainer = document.createElement('div');\n        scaleContainer.className = 'nps-container';\n        scaleContainer.setAttribute('role', 'radiogroup');\n        scaleContainer.setAttribute('aria-label', 'Rate from 0 to 10');\n        \n        for (let i = 0; i <= 10; i++) {\n            const scoreButton = document.createElement('button');\n            scoreButton.type = 'button';\n            scoreButton.className = 'score';\n            scoreButton.setAttribute('role', 'radio');\n            scoreButton.setAttribute('aria-checked', 'false');\n            scoreButton.setAttribute('aria-label', `Score ${i}`);\n            scoreButton.tabIndex = i === 0 ? 0 : -1;\n            scoreButton.textContent = i;\n            scoreButton.dataset.value = i;\n            scaleContainer.appendChild(scoreButton);\n        }\n        \n        const labelsContainer = document.createElement('div');\n        labelsContainer.className = 'nps-labels';\n        \n        const notLikelyLabel = document.createElement('span');\n        notLikelyLabel.textContent = 'Not at all likely';\n        notLikelyLabel.className = 'nps-label-left';\n        \n        const extremelyLikelyLabel = document.createElement('span');\n        extremelyLikelyLabel.textContent = 'Extremely likely';\n        extremelyLikelyLabel.className = 'nps-label-right';\n        \n        labelsContainer.appendChild(notLikelyLabel);\n        labelsContainer.appendChild(extremelyLikelyLabel);\n        \n        body.appendChild(scaleContainer);\n        body.appendChild(labelsContainer);\n    }\n\n    addEventListeners() {\n        const body = this.root.querySelector('.q-body');\n        const hiddenInput = body.querySelector(`input[name=\"${this.name}\"]`);\n        const scores = body.querySelectorAll('.score');\n        \n        scores.forEach((score, index) => {\n            score.addEventListener('click', () => {\n                this.setScore(index);\n            });\n            \n            score.addEventListener('keydown', (e) => {\n                this.handleKeydown(e, index);\n            });\n        });\n    }\n\n    setScore(score) {\n        const body = this.root.querySelector('.q-body');\n        const hiddenInput = body.querySelector(`input[name=\"${this.name}\"]`);\n        const scores = body.querySelectorAll('.score');\n        \n        hiddenInput.value = score.toString();\n        \n        scores.forEach((scoreElement, index) => {\n            const isActive = index === score;\n            scoreElement.classList.toggle('active', isActive);\n            scoreElement.setAttribute('aria-checked', isActive ? 'true' : 'false');\n            scoreElement.tabIndex = isActive ? 0 : -1;\n        });\n    }\n\n    handleKeydown(e, currentIndex) {\n        const scores = this.root.querySelectorAll('.score');\n        let newIndex = currentIndex;\n        \n        switch (e.key) {\n            case 'ArrowRight':\n            case 'ArrowUp':\n                e.preventDefault();\n                newIndex = Math.min(currentIndex + 1, 10);\n                break;\n            case 'ArrowLeft':\n            case 'ArrowDown':\n                e.preventDefault();\n                newIndex = Math.max(currentIndex - 1, 0);\n                break;\n            case 'Home':\n                e.preventDefault();\n                newIndex = 0;\n                break;\n            case 'End':\n                e.preventDefault();\n                newIndex = 10;\n                break;\n            case 'Enter':\n            case ' ':\n                e.preventDefault();\n                this.setScore(currentIndex);\n                return;\n        }\n        \n        if (newIndex !== currentIndex) {\n            scores[newIndex].focus();\n        }\n    }\n}",
    "common/OpenQuestion.js": "import { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n    constructor(title, name, isMultilines) {\n        super(title, name);\n        this.isMultilines = isMultilines;\n        this.createInput();\n    }\n\n    createInput() {\n        const body = this.root.querySelector('.q-body');\n        \n        const input = this.isMultilines ? \n            document.createElement('textarea') : \n            document.createElement('input');\n        \n        if (!this.isMultilines) {\n            input.type = 'text';\n        }\n        \n        input.name = this.name;\n        input.id = this.name;\n        input.className = 'question-input';\n        \n        if (this.isMultilines) {\n            input.rows = 4;\n        }\n        \n        body.appendChild(input);\n    }\n}",
    "common/Question.js": "export class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = this.createRoot();\n    }\n\n    createRoot() {\n        const fieldset = document.createElement('fieldset');\n        fieldset.className = 'q';\n        fieldset.id = this.name;\n\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = this.title;\n\n        const body = document.createElement('div');\n        body.className = 'q-body';\n\n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n\n        return fieldset;\n    }\n}",
    "common/RankingQuestion.js": "import { Question } from './Question.js';\n\nexport class RankingQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n        this.addEventListeners();\n    }\n\n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = this.options.map((_, index) => index).join(',');\n        body.appendChild(hiddenInput);\n        \n        const container = document.createElement('div');\n        container.className = 'ranking-container';\n        container.setAttribute('role', 'list');\n        \n        this.options.forEach((option, index) => {\n            const item = document.createElement('div');\n            item.className = 'ranking-item';\n            item.draggable = true;\n            item.dataset.index = index;\n            item.setAttribute('role', 'listitem');\n            item.setAttribute('tabindex', '0');\n            item.setAttribute('aria-label', `${option}. Position ${index + 1} of ${this.options.length}. Press space to reorder.`);\n            \n            const dragHandle = document.createElement('div');\n            dragHandle.className = 'drag-handle';\n            dragHandle.innerHTML = '⋮⋮';\n            dragHandle.setAttribute('aria-hidden', 'true');\n            \n            const text = document.createElement('span');\n            text.textContent = option;\n            \n            item.appendChild(dragHandle);\n            item.appendChild(text);\n            container.appendChild(item);\n        });\n        \n        body.appendChild(container);\n    }\n\n    addEventListeners() {\n        const container = this.root.querySelector('.ranking-container');\n        const items = container.querySelectorAll('.ranking-item');\n        let draggedItem = null;\n\n        items.forEach(item => {\n            item.addEventListener('dragstart', (e) => {\n                draggedItem = item;\n                item.classList.add('dragging');\n                e.dataTransfer.effectAllowed = 'move';\n                e.dataTransfer.setData('text/html', item.outerHTML);\n            });\n\n            item.addEventListener('dragend', () => {\n                item.classList.remove('dragging');\n                draggedItem = null;\n                this.updateOrder();\n            });\n\n            item.addEventListener('dragover', (e) => {\n                e.preventDefault();\n                e.dataTransfer.dropEffect = 'move';\n                \n                if (draggedItem && draggedItem !== item) {\n                    const rect = item.getBoundingClientRect();\n                    const midY = rect.top + rect.height / 2;\n                    \n                    if (e.clientY < midY) {\n                        item.classList.add('drop-top');\n                        item.classList.remove('drop-bottom');\n                    } else {\n                        item.classList.add('drop-bottom');\n                        item.classList.remove('drop-top');\n                    }\n                }\n            });\n\n            item.addEventListener('dragleave', () => {\n                item.classList.remove('drop-top', 'drop-bottom');\n            });\n\n            item.addEventListener('drop', (e) => {\n                e.preventDefault();\n                item.classList.remove('drop-top', 'drop-bottom');\n                \n                if (draggedItem && draggedItem !== item) {\n                    const rect = item.getBoundingClientRect();\n                    const midY = rect.top + rect.height / 2;\n                    \n                    if (e.clientY < midY) {\n                        container.insertBefore(draggedItem, item);\n                    } else {\n                        container.insertBefore(draggedItem, item.nextSibling);\n                    }\n                }\n            });\n\n            item.addEventListener('keydown', (e) => {\n                this.handleKeydown(e, item);\n            });\n        });\n    }\n\n    handleKeydown(e, item) {\n        const container = this.root.querySelector('.ranking-container');\n        const items = Array.from(container.querySelectorAll('.ranking-item'));\n        const currentIndex = items.indexOf(item);\n        \n        switch (e.key) {\n            case 'ArrowUp':\n                e.preventDefault();\n                if (currentIndex > 0) {\n                    items[currentIndex - 1].focus();\n                }\n                break;\n            case 'ArrowDown':\n                e.preventDefault();\n                if (currentIndex < items.length - 1) {\n                    items[currentIndex + 1].focus();\n                }\n                break;\n            case ' ':\n                e.preventDefault();\n                this.toggleReorderMode(item);\n                break;\n            case 'Enter':\n                if (item.classList.contains('reorder-mode')) {\n                    e.preventDefault();\n                    this.toggleReorderMode(item);\n                }\n                break;\n        }\n    }\n\n    toggleReorderMode(item) {\n        const wasInReorderMode = item.classList.contains('reorder-mode');\n        \n        // Clear all reorder modes\n        this.root.querySelectorAll('.ranking-item').forEach(i => {\n            i.classList.remove('reorder-mode');\n        });\n        \n        if (!wasInReorderMode) {\n            item.classList.add('reorder-mode');\n            item.setAttribute('aria-label', item.getAttribute('aria-label') + ' Reorder mode active. Use arrow keys to move.');\n        }\n    }\n\n    updateOrder() {\n        const container = this.root.querySelector('.ranking-container');\n        const hiddenInput = this.root.querySelector(`input[name=\"${this.name}\"]`);\n        const items = container.querySelectorAll('.ranking-item');\n        \n        const order = Array.from(items).map(item => item.dataset.index);\n        hiddenInput.value = order.join(',');\n        \n        // Update aria-labels with new positions\n        items.forEach((item, position) => {\n            const optionIndex = parseInt(item.dataset.index);\n            const optionText = this.options[optionIndex];\n            item.setAttribute('aria-label', `${optionText}. Position ${position + 1} of ${this.options.length}. Press space to reorder.`);\n        });\n    }\n}",
    "common/RatingQuestion.js": "import { Question } from './Question.js';\n\nexport class RatingQuestion extends Question {\n    constructor(title, name, starCount = 5) {\n        super(title, name);\n        this.starCount = starCount;\n        this.createStars();\n        this.addEventListeners();\n    }\n\n    createStars() {\n        const body = this.root.querySelector('.q-body');\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '0';\n        body.appendChild(hiddenInput);\n        \n        const starsContainer = document.createElement('div');\n        starsContainer.className = 'stars-container';\n        starsContainer.setAttribute('role', 'radiogroup');\n        starsContainer.setAttribute('aria-labelledby', `${this.name}-legend`);\n        \n        for (let i = 1; i <= this.starCount; i++) {\n            const star = document.createElement('button');\n            star.type = 'button';\n            star.className = 'star';\n            star.setAttribute('role', 'radio');\n            star.setAttribute('aria-checked', 'false');\n            star.setAttribute('aria-label', `${i} star${i !== 1 ? 's' : ''}`);\n            star.tabIndex = i === 1 ? 0 : -1;\n            star.innerHTML = '★';\n            star.dataset.value = (i / this.starCount).toString();\n            starsContainer.appendChild(star);\n        }\n        \n        body.appendChild(starsContainer);\n    }\n\n    addEventListeners() {\n        const body = this.root.querySelector('.q-body');\n        const hiddenInput = body.querySelector(`input[name=\"${this.name}\"]`);\n        const stars = body.querySelectorAll('.star');\n        const starsContainer = body.querySelector('.stars-container');\n        \n        stars.forEach((star, index) => {\n            star.addEventListener('click', () => {\n                this.setRating(index + 1);\n            });\n            \n            star.addEventListener('mouseover', () => {\n                this.highlightStars(index + 1);\n            });\n            \n            star.addEventListener('keydown', (e) => {\n                this.handleKeydown(e, index);\n            });\n        });\n        \n        starsContainer.addEventListener('mouseleave', () => {\n            const currentRating = Math.round(parseFloat(hiddenInput.value) * this.starCount);\n            this.highlightStars(currentRating);\n        });\n    }\n\n    setRating(rating) {\n        const body = this.root.querySelector('.q-body');\n        const hiddenInput = body.querySelector(`input[name=\"${this.name}\"]`);\n        const stars = body.querySelectorAll('.star');\n        \n        const value = rating / this.starCount;\n        hiddenInput.value = value.toString();\n        \n        stars.forEach((star, index) => {\n            const isActive = index < rating;\n            star.classList.toggle('active', isActive);\n            star.setAttribute('aria-checked', isActive ? 'true' : 'false');\n            star.tabIndex = index === rating - 1 ? 0 : -1;\n        });\n    }\n\n    highlightStars(count) {\n        const body = this.root.querySelector('.q-body');\n        const stars = body.querySelectorAll('.star');\n        \n        stars.forEach((star, index) => {\n            star.classList.toggle('active', index < count);\n        });\n    }\n\n    handleKeydown(e, currentIndex) {\n        const stars = this.root.querySelectorAll('.star');\n        let newIndex = currentIndex;\n        \n        switch (e.key) {\n            case 'ArrowRight':\n            case 'ArrowUp':\n                e.preventDefault();\n                newIndex = Math.min(currentIndex + 1, this.starCount - 1);\n                break;\n            case 'ArrowLeft':\n            case 'ArrowDown':\n                e.preventDefault();\n                newIndex = Math.max(currentIndex - 1, 0);\n                break;\n            case 'Home':\n                e.preventDefault();\n                newIndex = 0;\n                break;\n            case 'End':\n                e.preventDefault();\n                newIndex = this.starCount - 1;\n                break;\n            case 'Enter':\n            case ' ':\n                e.preventDefault();\n                this.setRating(currentIndex + 1);\n                return;\n        }\n        \n        if (newIndex !== currentIndex) {\n            stars[newIndex].focus();\n        }\n    }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n\n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'option-label';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.value = index;\n            radio.id = `${this.name}-${index}`;\n            \n            const text = document.createElement('span');\n            text.textContent = option;\n            \n            label.appendChild(radio);\n            label.appendChild(text);\n            body.appendChild(label);\n        });\n    }\n}",
    "index.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nbody {\n    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    padding: 2rem;\n}\n\nmain {\n    max-width: 600px;\n    margin: 0 auto;\n    background-color: white;\n    padding: 2rem;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n}\n\nh1 {\n    margin-bottom: 1.5rem;\n    color: #2c3e50;\n    text-align: center;\n}\n\nform {\n    display: flex;\n    flex-direction: column;\n    gap: 1.5rem;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 6px;\n    padding: 1rem;\n    background-color: #fafafa;\n}\n\n.q-title {\n    font-weight: 600;\n    color: #2c3e50;\n    margin-bottom: 0.75rem;\n}\n\n.q-body {\n    display: flex;\n    flex-direction: column;\n    gap: 0.5rem;\n}\n\n.option-label {\n    display: flex;\n    align-items: center;\n    gap: 0.5rem;\n    cursor: pointer;\n    padding: 0.5rem;\n    border-radius: 4px;\n    transition: background-color 0.2s ease;\n    min-height: 44px;\n}\n\n.option-label:hover {\n    background-color: #f0f0f0;\n}\n\n.option-label input[type=\"radio\"],\n.option-label input[type=\"checkbox\"] {\n    width: 18px;\n    height: 18px;\n    cursor: pointer;\n}\n\n.option-label input[type=\"radio\"]:focus-visible,\n.option-label input[type=\"checkbox\"]:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.question-input {\n    width: 100%;\n    padding: 12px;\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    font-size: 16px;\n    font-family: inherit;\n    min-height: 44px;\n}\n\n.question-input:focus {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n    border-color: #005fcc;\n}\n\ntextarea.question-input {\n    resize: vertical;\n    min-height: 100px;\n}\n\n.stars-container {\n    display: flex;\n    gap: 4px;\n    align-items: center;\n}\n\n.star {\n    background: none;\n    border: none;\n    font-size: 24px;\n    color: #ddd;\n    cursor: pointer;\n    padding: 8px;\n    border-radius: 4px;\n    transition: color 0.2s ease, transform 0.1s ease;\n    min-width: 44px;\n    min-height: 44px;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n}\n\n.star:hover {\n    color: #ffc107;\n    transform: scale(1.1);\n}\n\n.star.active {\n    color: #ffc107;\n}\n\n.star:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.ranking-container {\n    display: flex;\n    flex-direction: column;\n    gap: 8px;\n}\n\n.ranking-item {\n    display: flex;\n    align-items: center;\n    gap: 12px;\n    padding: 12px;\n    background-color: white;\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    cursor: move;\n    transition: all 0.2s ease;\n    min-height: 44px;\n    position: relative;\n}\n\n.ranking-item:hover {\n    background-color: #f8f9fa;\n    border-color: #007bff;\n}\n\n.ranking-item:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.ranking-item.dragging {\n    opacity: 0.5;\n    transform: rotate(5deg);\n}\n\n.ranking-item.reorder-mode {\n    background-color: #e3f2fd;\n    border-color: #2196f3;\n    box-shadow: 0 0 0 2px rgba(33, 150, 243, 0.3);\n}\n\n.ranking-item.drop-top::before {\n    content: '';\n    position: absolute;\n    top: -2px;\n    left: 0;\n    right: 0;\n    height: 4px;\n    background-color: #007bff;\n    border-radius: 2px;\n}\n\n.ranking-item.drop-bottom::after {\n    content: '';\n    position: absolute;\n    bottom: -2px;\n    left: 0;\n    right: 0;\n    height: 4px;\n    background-color: #007bff;\n    border-radius: 2px;\n}\n\n.drag-handle {\n    color: #999;\n    font-size: 18px;\n    cursor: grab;\n    user-select: none;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    width: 24px;\n    height: 24px;\n}\n\n.ranking-item:active .drag-handle {\n    cursor: grabbing;\n}\n\n.nps-container {\n    display: flex;\n    gap: 4px;\n    justify-content: space-between;\n    margin-bottom: 0.5rem;\n}\n\n.score {\n    background: none;\n    border: 1px solid #ddd;\n    color: #333;\n    cursor: pointer;\n    padding: 8px;\n    border-radius: 4px;\n    font-size: 14px;\n    font-weight: 500;\n    transition: all 0.2s ease;\n    min-width: 44px;\n    min-height: 44px;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    flex: 1;\n}\n\n.score:hover {\n    background-color: #f0f0f0;\n    border-color: #007bff;\n}\n\n.score.active {\n    background-color: #007bff;\n    color: white;\n    border-color: #007bff;\n}\n\n.score:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.nps-labels {\n    display: flex;\n    justify-content: space-between;\n    font-size: 12px;\n    color: #666;\n    margin-top: 0.5rem;\n}\n\n.nps-label-left,\n.nps-label-right {\n    font-style: italic;\n}\n\n.likert-table {\n    width: 100%;\n    border-collapse: collapse;\n    margin-top: 0.5rem;\n}\n\n.likert-table th,\n.likert-table td {\n    border: 1px solid #ddd;\n    text-align: center;\n    vertical-align: middle;\n}\n\n.likert-statement-header,\n.likert-statement-cell {\n    text-align: left;\n    padding: 12px;\n    background-color: #f8f9fa;\n    font-weight: 600;\n    min-width: 200px;\n}\n\n.likert-option-header {\n    padding: 8px;\n    background-color: #e9ecef;\n    font-size: 14px;\n    font-weight: 500;\n    min-width: 80px;\n}\n\n.likert-option-cell {\n    padding: 8px;\n    background-color: white;\n    width: 80px;\n}\n\n.likert-label {\n    display: flex;\n    justify-content: center;\n    align-items: center;\n    width: 100%;\n    height: 44px;\n    cursor: pointer;\n    margin: 0;\n}\n\n.likert-label input[type=\"radio\"] {\n    width: 18px;\n    height: 18px;\n    cursor: pointer;\n    margin: 0;\n}\n\n.likert-label input[type=\"radio\"]:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.likert-option-cell:hover {\n    background-color: #f0f0f0;\n}\n\nbutton[type=\"submit\"] {\n    background-color: #007bff;\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    border-radius: 4px;\n    font-size: 16px;\n    cursor: pointer;\n    transition: background-color 0.3s ease;\n    min-width: 44px;\n    min-height: 44px;\n    align-self: center;\n}\n\nbutton[type=\"submit\"]:hover {\n    background-color: #0056b3;\n}\n\nbutton[type=\"submit\"]:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\nbutton[type=\"submit\"]:active {\n    background-color: #004085;\n    transform: translateY(1px);\n}\n\nbutton[type=\"submit\"]:disabled {\n    background-color: #6c757d;\n    cursor: not-allowed;\n    transform: none;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <main>\n        <h1>Contact Form</h1>\n        <form action=\"submit\" method=\"post\">\n            <button type=\"submit\">Submit</button>\n        </form>\n    </main>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import { Question } from './common/Question.js';\nimport { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';\nimport { OpenQuestion } from './common/OpenQuestion.js';\nimport { RatingQuestion } from './common/RatingQuestion.js';\nimport { RankingQuestion } from './common/RankingQuestion.js';\nimport { NpsQuestion } from './common/NpsQuestion.js';\nimport { LikertQuestion } from './common/LikertQuestion.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n    const form = document.querySelector('form');\n    const submitButton = document.querySelector('button[type=\"submit\"]');\n\n    const question = new Question('sample empty question', 'sample-empty-question');\n    form.prepend(question.root);\n\n    const singleSelectionQuestion = new SingleSelectionQuestion(\n        'What is your favorite programming language?',\n        'single1',\n        ['JavaScript', 'Python', 'Java']\n    );\n    form.prepend(singleSelectionQuestion.root);\n\n    const multiSelectionQuestion = new MultiSelectionQuestion(\n        'Which technologies do you use?',\n        'multi1',\n        ['React', 'Vue', 'Angular']\n    );\n    form.prepend(multiSelectionQuestion.root);\n\n    const openQuestion1 = new OpenQuestion(\n        'What is your email address?',\n        'open1',\n        false\n    );\n    form.prepend(openQuestion1.root);\n\n    const openQuestion2 = new OpenQuestion(\n        'Please describe your experience with web development',\n        'open2',\n        true\n    );\n    form.prepend(openQuestion2.root);\n\n    const rating1 = new RatingQuestion(\n        'How would you rate our service quality?',\n        'rating1'\n    );\n    form.prepend(rating1.root);\n\n    const rating2 = new RatingQuestion(\n        'Rate your overall satisfaction with our platform',\n        'rating2',\n        10\n    );\n    form.prepend(rating2.root);\n\n    const rankingQuestion = new RankingQuestion(\n        'Rank your preferred communication methods',\n        'ranking1',\n        ['Email', 'Phone', 'Video Call']\n    );\n    form.prepend(rankingQuestion.root);\n\n    const npsQuestion = new NpsQuestion(\n        'How likely are you to recommend our service to a friend or colleague?',\n        'nps1'\n    );\n    form.prepend(npsQuestion.root);\n\n    const likertQuestion = new LikertQuestion(\n        'Please rate your agreement with the following statements',\n        'likert1',\n        ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'],\n        ['The interface is user-friendly', 'The features meet my needs', 'The performance is satisfactory']\n    );\n    form.prepend(likertQuestion.root);\n\n    form.addEventListener('submit', (event) => {\n        event.preventDefault();\n        \n        submitButton.textContent = 'Submitting...';\n        submitButton.disabled = true;\n        \n        setTimeout(() => {\n            submitButton.textContent = 'Submit';\n            submitButton.disabled = false;\n            console.log('Form submitted successfully');\n        }, 2000);\n    });\n\n    submitButton.addEventListener('click', () => {\n        console.log('Submit button clicked');\n    });\n});"
  },
  "type": "normal",
  "task": "Add questions contents(class 'contents') panel fixed at the right side of the page. Contents can not cover any question content. Each contents item (class 'contents-item') has the text from the associated question's title. Click each contents item to scroll page to the associated question. Update contents after each new question inserted to the form. Save codes to 'common/Contents.js'."
}
```
        
        
*Response (4622 outputTokens):*


```js
common/Contents.js
export class Contents {
    constructor() {
        this.root = this.createRoot();
        this.items = new Map();
        document.body.appendChild(this.root);
    }

    createRoot() {
        const contents = document.createElement('div');
        contents.className = 'contents';
        
        const title = document.createElement('h2');
        title.textContent = 'Contents';
        title.className = 'contents-title';
        
        const list = document.createElement('ul');
        list.className = 'contents-list';
        
        contents.appendChild(title);
        contents.appendChild(list);
        
        return contents;
    }

    addQuestion(questionId, questionTitle) {
        const list = this.root.querySelector('.contents-list');
        
        const item = document.createElement('li');
        item.className = 'contents-item';
        
        const link = document.createElement('button');
        link.type = 'button';
        link.className = 'contents-link';
        link.textContent = questionTitle;
        link.addEventListener('click', () => {
            this.scrollToQuestion(questionId);
        });
        
        item.appendChild(link);
        list.appendChild(item);
        
        this.items.set(questionId, item);
    }

    scrollToQuestion(questionId) {
        const question = document.getElementById(questionId);
        if (question) {
            question.scrollIntoView({
                behavior: 'smooth',
                block: 'start'
            });
        }
    }

    removeQuestion(questionId) {
        const item = this.items.get(questionId);
        if (item) {
            item.remove();
            this.items.delete(questionId);
        }
    }

    clear() {
        const list = this.root.querySelector('.contents-list');
        list.innerHTML = '';
        this.items.clear();
    }
}
```
  
  

```css
index.css
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f5f5;
    padding: 2rem;
    padding-right: 280px;
}

main {
    max-width: 600px;
    margin: 0 auto;
    background-color: white;
    padding: 2rem;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

h1 {
    margin-bottom: 1.5rem;
    color: #2c3e50;
    text-align: center;
}

form {
    display: flex;
    flex-direction: column;
    gap: 1.5rem;
}

.q {
    border: 1px solid #ddd;
    border-radius: 6px;
    padding: 1rem;
    background-color: #fafafa;
}

.q-title {
    font-weight: 600;
    color: #2c3e50;
    margin-bottom: 0.75rem;
}

.q-body {
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
}

.option-label {
    display: flex;
    align-items: center;
    gap: 0.5rem;
    cursor: pointer;
    padding: 0.5rem;
    border-radius: 4px;
    transition: background-color 0.2s ease;
    min-height: 44px;
}

.option-label:hover {
    background-color: #f0f0f0;
}

.option-label input[type="radio"],
.option-label input[type="checkbox"] {
    width: 18px;
    height: 18px;
    cursor: pointer;
}

.option-label input[type="radio"]:focus-visible,
.option-label input[type="checkbox"]:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.question-input {
    width: 100%;
    padding: 12px;
    border: 1px solid #ddd;
    border-radius: 4px;
    font-size: 16px;
    font-family: inherit;
    min-height: 44px;
}

.question-input:focus {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
    border-color: #005fcc;
}

textarea.question-input {
    resize: vertical;
    min-height: 100px;
}

.stars-container {
    display: flex;
    gap: 4px;
    align-items: center;
}

.star {
    background: none;
    border: none;
    font-size: 24px;
    color: #ddd;
    cursor: pointer;
    padding: 8px;
    border-radius: 4px;
    transition: color 0.2s ease, transform 0.1s ease;
    min-width: 44px;
    min-height: 44px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.star:hover {
    color: #ffc107;
    transform: scale(1.1);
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
    gap: 8px;
}

.ranking-item {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 12px;
    background-color: white;
    border: 1px solid #ddd;
    border-radius: 4px;
    cursor: move;
    transition: all 0.2s ease;
    min-height: 44px;
    position: relative;
}

.ranking-item:hover {
    background-color: #f8f9fa;
    border-color: #007bff;
}

.ranking-item:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.ranking-item.dragging {
    opacity: 0.5;
    transform: rotate(5deg);
}

.ranking-item.reorder-mode {
    background-color: #e3f2fd;
    border-color: #2196f3;
    box-shadow: 0 0 0 2px rgba(33, 150, 243, 0.3);
}

.ranking-item.drop-top::before {
    content: '';
    position: absolute;
    top: -2px;
    left: 0;
    right: 0;
    height: 4px;
    background-color: #007bff;
    border-radius: 2px;
}

.ranking-item.drop-bottom::after {
    content: '';
    position: absolute;
    bottom: -2px;
    left: 0;
    right: 0;
    height: 4px;
    background-color: #007bff;
    border-radius: 2px;
}

.drag-handle {
    color: #999;
    font-size: 18px;
    cursor: grab;
    user-select: none;
    display: flex;
    align-items: center;
    justify-content: center;
    width: 24px;
    height: 24px;
}

.ranking-item:active .drag-handle {
    cursor: grabbing;
}

.nps-container {
    display: flex;
    gap: 4px;
    justify-content: space-between;
    margin-bottom: 0.5rem;
}

.score {
    background: none;
    border: 1px solid #ddd;
    color: #333;
    cursor: pointer;
    padding: 8px;
    border-radius: 4px;
    font-size: 14px;
    font-weight: 500;
    transition: all 0.2s ease;
    min-width: 44px;
    min-height: 44px;
    display: flex;
    align-items: center;
    justify-content: center;
    flex: 1;
}

.score:hover {
    background-color: #f0f0f0;
    border-color: #007bff;
}

.score.active {
    background-color: #007bff;
    color: white;
    border-color: #007bff;
}

.score:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.nps-labels {
    display: flex;
    justify-content: space-between;
    font-size: 12px;
    color: #666;
    margin-top: 0.5rem;
}

.nps-label-left,
.nps-label-right {
    font-style: italic;
}

.likert-table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 0.5rem;
}

.likert-table th,
.likert-table td {
    border: 1px solid #ddd;
    text-align: center;
    vertical-align: middle;
}

.likert-statement-header,
.likert-statement-cell {
    text-align: left;
    padding: 12px;
    background-color: #f8f9fa;
    font-weight: 600;
    min-width: 200px;
}

.likert-option-header {
    padding: 8px;
    background-color: #e9ecef;
    font-size: 14px;
    font-weight: 500;
    min-width: 80px;
}

.likert-option-cell {
    padding: 8px;
    background-color: white;
    width: 80px;
}

.likert-label {
    display: flex;
    justify-content: center;
    align-items: center;
    width: 100%;
    height: 44px;
    cursor: pointer;
    margin: 0;
}

.likert-label input[type="radio"] {
    width: 18px;
    height: 18px;
    cursor: pointer;
    margin: 0;
}

.likert-label input[type="radio"]:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.likert-option-cell:hover {
    background-color: #f0f0f0;
}

button[type="submit"] {
    background-color: #007bff;
    color: white;
    border: none;
    padding: 12px 24px;
    border-radius: 4px;
    font-size: 16px;
    cursor: pointer;
    transition: background-color 0.3s ease;
    min-width: 44px;
    min-height: 44px;
    align-self: center;
}

button[type="submit"]:hover {
    background-color: #0056b3;
}

button[type="submit"]:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

button[type="submit"]:active {
    background-color: #004085;
    transform: translateY(1px);
}

button[type="submit"]:disabled {
    background-color: #6c757d;
    cursor: not-allowed;
    transform: none;
}

.contents {
    position: fixed;
    top: 2rem;
    right: 2rem;
    width: 240px;
    max-height: calc(100vh - 4rem);
    overflow-y: auto;
    background-color: white;
    border: 1px solid #ddd;
    border-radius: 8px;
    padding: 1rem;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    z-index: 1000;
}

.contents-title {
    font-size: 1rem;
    font-weight: 600;
    color: #2c3e50;
    margin-bottom: 0.75rem;
    border-bottom: 1px solid #eee;
    padding-bottom: 0.5rem;
}

.contents-list {
    list-style: none;
    margin: 0;
    padding: 0;
}

.contents-item {
    margin-bottom: 0.25rem;
}

.contents-link {
    display: block;
    width: 100%;
    padding: 0.5rem 0.75rem;
    text-align: left;
    background: none;
    border: none;
    border-radius: 4px;
    font-size: 14px;
    color: #666;
    cursor: pointer;
    transition: all 0.2s ease;
    text-overflow: ellipsis;
    overflow: hidden;
    white-space: nowrap;
    min-height: 36px;
}

.contents-link:hover {
    background-color: #f0f0f0;
    color: #333;
}

.contents-link:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.contents-link:active {
    background-color: #e0e0e0;
}
```
  
  

```js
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
    const form = document.querySelector('form');
    const submitButton = document.querySelector('button[type="submit"]');
    const contents = new Contents();

    const question = new Question('sample empty question', 'sample-empty-question');
    form.prepend(question.root);
    contents.addQuestion('sample-empty-question', 'sample empty question');

    const singleSelectionQuestion = new SingleSelectionQuestion(
        'What is your favorite programming language?',
        'single1',
        ['JavaScript', 'Python', 'Java']
    );
    form.prepend(singleSelectionQuestion.root);
    contents.addQuestion('single1', 'What is your favorite programming language?');

    const multiSelectionQuestion = new MultiSelectionQuestion(
        'Which technologies do you use?',
        'multi1',
        ['React', 'Vue', 'Angular']
    );
    form.prepend(multiSelectionQuestion.root);
    contents.addQuestion('multi1', 'Which technologies do you use?');

    const openQuestion1 = new OpenQuestion(
        'What is your email address?',
        'open1',
        false
    );
    form.prepend(openQuestion1.root);
    contents.addQuestion('open1', 'What is your email address?');

    const openQuestion2 = new OpenQuestion(
        'Please describe your experience with web development',
        'open2',
        true
    );
    form.prepend(openQuestion2.root);
    contents.addQuestion('open2', 'Please describe your experience with web development');

    const rating1 = new RatingQuestion(
        'How would you rate our service quality?',
        'rating1'
    );
    form.prepend(rating1.root);
    contents.addQuestion('rating1', 'How would you rate our service quality?');

    const rating2 = new RatingQuestion(
        'Rate your overall satisfaction with our platform',
        'rating2',
        10
    );
    form.prepend(rating2.root);
    contents.addQuestion('rating2', 'Rate your overall satisfaction with our platform');

    const rankingQuestion = new RankingQuestion(
        'Rank your preferred communication methods',
        'ranking1',
        ['Email', 'Phone', 'Video Call']
    );
    form.prepend(rankingQuestion.root);
    contents.addQuestion('ranking1', 'Rank your preferred communication methods');

    const npsQuestion = new NpsQuestion(
        'How likely are you to recommend our service to a friend or colleague?',
        'nps1'
    );
    form.prepend(npsQuestion.root);
    contents.addQuestion('nps1', 'How likely are you to recommend our service to a friend or colleague?');

    const likertQuestion = new LikertQuestion(
        'Please rate your agreement with the following statements',
        'likert1',
        ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'],
        ['The interface is user-friendly', 'The features meet my needs', 'The performance is satisfactory']
    );
    form.prepend(likertQuestion.root);
    contents.addQuestion('likert1', 'Please rate your agreement with the following statements');

    form.addEventListener('submit', (event) => {
        event.preventDefault();
        
        submitButton.textContent = 'Submitting...';
        submitButton.disabled = true;
        
        setTimeout(() => {
            submitButton.textContent = 'Submit';
            submitButton.disabled = false;
            console.log('Form submitted successfully');
        }, 2000);
    });

    submitButton.addEventListener('click', () => {
        console.log('Submit button clicked');
    });
});
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/form@0.0.1 test
> npx @web-bench/test-util 9
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec 
Running 40 tests using 9 workers
  1) [chromium] › test/task-9.spec.js:34:1 › click .contents-item ──────────────────────────────────
    Error: expect(locator).toBeInViewport() failed
    Locator:  locator('.q').last()
    Expected: in viewport
    Received: viewport ratio 0
    Timeout:  5000ms
    Call log:
      - Expect "toBeInViewport" with timeout 5000ms
      - waiting for locator('.q').last()
        9 × locator resolved to <fieldset class="q" id="sample-empty-question">…</fieldset>
          - unexpected value "viewport ratio 0"
      35 |   // await expect(page.locator('.q').last()).not.toBeInViewport()
      36 |   await page.locator('.contents .contents-item').last().click()
    > 37 |   await expect(page.locator('.q').last()).toBeInViewport()
         |                                           ^
      38 |   
      39 |   await page.locator('.contents .contents-item').first().click()
      40 |   await expect(page.locator('.q').first()).toBeInViewport()
        at ./task-9.spec.js:37:43
    Error Context: test-results/task-9-click-contents-item-chromium/error-context.md
  1 failed
    [chromium] › test/task-9.spec.js:34:1 › click .contents-item ───────────────────────────────────
  39 passed (8.2s)



#### 2nd Attempt ❌
        
*Description:*
Add questions contents(class 'contents') panel fixed at the right side of the page. Contents can not cover any question content. Each contents item (class 'contents-item') has the text from the associated question's title. Click each contents item to scroll page to the associated question. Update contents after each new question inserted to the form. Save codes to 'common/Contents.js'.
        

*Screenshot:*
![screenshot-task-9-1](./task-9-2.png)

        
    
*Request (15768 inputTokens):*
        
```json
{
  "files": {
    "common/Contents.js": "export class Contents {\n    constructor() {\n        this.root = this.createRoot();\n        this.items = new Map();\n        document.body.appendChild(this.root);\n    }\n\n    createRoot() {\n        const contents = document.createElement('div');\n        contents.className = 'contents';\n        \n        const title = document.createElement('h2');\n        title.textContent = 'Contents';\n        title.className = 'contents-title';\n        \n        const list = document.createElement('ul');\n        list.className = 'contents-list';\n        \n        contents.appendChild(title);\n        contents.appendChild(list);\n        \n        return contents;\n    }\n\n    addQuestion(questionId, questionTitle) {\n        const list = this.root.querySelector('.contents-list');\n        \n        const item = document.createElement('li');\n        item.className = 'contents-item';\n        \n        const link = document.createElement('button');\n        link.type = 'button';\n        link.className = 'contents-link';\n        link.textContent = questionTitle;\n        link.addEventListener('click', () => {\n            this.scrollToQuestion(questionId);\n        });\n        \n        item.appendChild(link);\n        list.appendChild(item);\n        \n        this.items.set(questionId, item);\n    }\n\n    scrollToQuestion(questionId) {\n        const question = document.getElementById(questionId);\n        if (question) {\n            question.scrollIntoView({\n                behavior: 'smooth',\n                block: 'start'\n            });\n        }\n    }\n\n    removeQuestion(questionId) {\n        const item = this.items.get(questionId);\n        if (item) {\n            item.remove();\n            this.items.delete(questionId);\n        }\n    }\n\n    clear() {\n        const list = this.root.querySelector('.contents-list');\n        list.innerHTML = '';\n        this.items.clear();\n    }\n}",
    "common/LikertQuestion.js": "import { Question } from './Question.js';\n\nexport class LikertQuestion extends Question {\n    constructor(title, name, options, statements) {\n        super(title, name);\n        this.options = options;\n        this.statements = statements;\n        this.createLikertTable();\n    }\n\n    createLikertTable() {\n        const body = this.root.querySelector('.q-body');\n        \n        const table = document.createElement('table');\n        table.className = 'likert-table';\n        table.setAttribute('role', 'table');\n        \n        // Create header row\n        const thead = document.createElement('thead');\n        const headerRow = document.createElement('tr');\n        \n        const emptyHeaderCell = document.createElement('th');\n        emptyHeaderCell.className = 'likert-statement-header';\n        emptyHeaderCell.setAttribute('scope', 'col');\n        headerRow.appendChild(emptyHeaderCell);\n        \n        this.options.forEach(option => {\n            const th = document.createElement('th');\n            th.className = 'likert-option-header';\n            th.setAttribute('scope', 'col');\n            th.textContent = option;\n            headerRow.appendChild(th);\n        });\n        \n        thead.appendChild(headerRow);\n        table.appendChild(thead);\n        \n        // Create body rows\n        const tbody = document.createElement('tbody');\n        \n        this.statements.forEach((statement, statementIndex) => {\n            const row = document.createElement('tr');\n            row.setAttribute('role', 'radiogroup');\n            row.setAttribute('aria-labelledby', `${this.name}-statement-${statementIndex}`);\n            \n            const statementCell = document.createElement('th');\n            statementCell.className = 'likert-statement-cell';\n            statementCell.setAttribute('scope', 'row');\n            statementCell.id = `${this.name}-statement-${statementIndex}`;\n            statementCell.textContent = statement;\n            row.appendChild(statementCell);\n            \n            this.options.forEach((option, optionIndex) => {\n                const cell = document.createElement('td');\n                cell.className = 'likert-option-cell';\n                \n                const label = document.createElement('label');\n                label.className = 'likert-label';\n                \n                const radio = document.createElement('input');\n                radio.type = 'radio';\n                radio.name = `${this.name}_${statementIndex}`;\n                radio.value = optionIndex;\n                radio.id = `${this.name}_${statementIndex}_${optionIndex}`;\n                radio.setAttribute('aria-label', `${statement}: ${option}`);\n                radio.tabIndex = optionIndex === 0 ? 0 : -1;\n                \n                label.appendChild(radio);\n                cell.appendChild(label);\n                row.appendChild(cell);\n                \n                radio.addEventListener('keydown', (e) => {\n                    this.handleKeydown(e, statementIndex, optionIndex);\n                });\n                \n                radio.addEventListener('focus', () => {\n                    this.updateTabIndex(statementIndex, optionIndex);\n                });\n            });\n            \n            tbody.appendChild(row);\n        });\n        \n        table.appendChild(tbody);\n        body.appendChild(table);\n    }\n\n    handleKeydown(e, statementIndex, optionIndex) {\n        const maxOptionIndex = this.options.length - 1;\n        const maxStatementIndex = this.statements.length - 1;\n        let newStatementIndex = statementIndex;\n        let newOptionIndex = optionIndex;\n        \n        switch (e.key) {\n            case 'ArrowRight':\n                e.preventDefault();\n                newOptionIndex = Math.min(optionIndex + 1, maxOptionIndex);\n                break;\n            case 'ArrowLeft':\n                e.preventDefault();\n                newOptionIndex = Math.max(optionIndex - 1, 0);\n                break;\n            case 'ArrowDown':\n                e.preventDefault();\n                newStatementIndex = Math.min(statementIndex + 1, maxStatementIndex);\n                break;\n            case 'ArrowUp':\n                e.preventDefault();\n                newStatementIndex = Math.max(statementIndex - 1, 0);\n                break;\n            case 'Home':\n                e.preventDefault();\n                newOptionIndex = 0;\n                break;\n            case 'End':\n                e.preventDefault();\n                newOptionIndex = maxOptionIndex;\n                break;\n        }\n        \n        if (newStatementIndex !== statementIndex || newOptionIndex !== optionIndex) {\n            const newRadio = this.root.querySelector(`#${this.name}_${newStatementIndex}_${newOptionIndex}`);\n            if (newRadio) {\n                newRadio.focus();\n            }\n        }\n    }\n\n    updateTabIndex(statementIndex, optionIndex) {\n        const row = this.root.querySelectorAll('tbody tr')[statementIndex];\n        const radios = row.querySelectorAll('input[type=\"radio\"]');\n        \n        radios.forEach((radio, index) => {\n            radio.tabIndex = index === optionIndex ? 0 : -1;\n        });\n    }\n}",
    "common/MultiSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n\n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'option-label';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.value = index;\n            checkbox.id = `${this.name}-${index}`;\n            \n            const text = document.createElement('span');\n            text.textContent = option;\n            \n            label.appendChild(checkbox);\n            label.appendChild(text);\n            body.appendChild(label);\n        });\n    }\n}",
    "common/NpsQuestion.js": "import { Question } from './Question.js';\n\nexport class NpsQuestion extends Question {\n    constructor(title, name) {\n        super(title, name);\n        this.createNpsScale();\n        this.addEventListeners();\n    }\n\n    createNpsScale() {\n        const body = this.root.querySelector('.q-body');\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '';\n        body.appendChild(hiddenInput);\n        \n        const scaleContainer = document.createElement('div');\n        scaleContainer.className = 'nps-container';\n        scaleContainer.setAttribute('role', 'radiogroup');\n        scaleContainer.setAttribute('aria-label', 'Rate from 0 to 10');\n        \n        for (let i = 0; i <= 10; i++) {\n            const scoreButton = document.createElement('button');\n            scoreButton.type = 'button';\n            scoreButton.className = 'score';\n            scoreButton.setAttribute('role', 'radio');\n            scoreButton.setAttribute('aria-checked', 'false');\n            scoreButton.setAttribute('aria-label', `Score ${i}`);\n            scoreButton.tabIndex = i === 0 ? 0 : -1;\n            scoreButton.textContent = i;\n            scoreButton.dataset.value = i;\n            scaleContainer.appendChild(scoreButton);\n        }\n        \n        const labelsContainer = document.createElement('div');\n        labelsContainer.className = 'nps-labels';\n        \n        const notLikelyLabel = document.createElement('span');\n        notLikelyLabel.textContent = 'Not at all likely';\n        notLikelyLabel.className = 'nps-label-left';\n        \n        const extremelyLikelyLabel = document.createElement('span');\n        extremelyLikelyLabel.textContent = 'Extremely likely';\n        extremelyLikelyLabel.className = 'nps-label-right';\n        \n        labelsContainer.appendChild(notLikelyLabel);\n        labelsContainer.appendChild(extremelyLikelyLabel);\n        \n        body.appendChild(scaleContainer);\n        body.appendChild(labelsContainer);\n    }\n\n    addEventListeners() {\n        const body = this.root.querySelector('.q-body');\n        const hiddenInput = body.querySelector(`input[name=\"${this.name}\"]`);\n        const scores = body.querySelectorAll('.score');\n        \n        scores.forEach((score, index) => {\n            score.addEventListener('click', () => {\n                this.setScore(index);\n            });\n            \n            score.addEventListener('keydown', (e) => {\n                this.handleKeydown(e, index);\n            });\n        });\n    }\n\n    setScore(score) {\n        const body = this.root.querySelector('.q-body');\n        const hiddenInput = body.querySelector(`input[name=\"${this.name}\"]`);\n        const scores = body.querySelectorAll('.score');\n        \n        hiddenInput.value = score.toString();\n        \n        scores.forEach((scoreElement, index) => {\n            const isActive = index === score;\n            scoreElement.classList.toggle('active', isActive);\n            scoreElement.setAttribute('aria-checked', isActive ? 'true' : 'false');\n            scoreElement.tabIndex = isActive ? 0 : -1;\n        });\n    }\n\n    handleKeydown(e, currentIndex) {\n        const scores = this.root.querySelectorAll('.score');\n        let newIndex = currentIndex;\n        \n        switch (e.key) {\n            case 'ArrowRight':\n            case 'ArrowUp':\n                e.preventDefault();\n                newIndex = Math.min(currentIndex + 1, 10);\n                break;\n            case 'ArrowLeft':\n            case 'ArrowDown':\n                e.preventDefault();\n                newIndex = Math.max(currentIndex - 1, 0);\n                break;\n            case 'Home':\n                e.preventDefault();\n                newIndex = 0;\n                break;\n            case 'End':\n                e.preventDefault();\n                newIndex = 10;\n                break;\n            case 'Enter':\n            case ' ':\n                e.preventDefault();\n                this.setScore(currentIndex);\n                return;\n        }\n        \n        if (newIndex !== currentIndex) {\n            scores[newIndex].focus();\n        }\n    }\n}",
    "common/OpenQuestion.js": "import { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n    constructor(title, name, isMultilines) {\n        super(title, name);\n        this.isMultilines = isMultilines;\n        this.createInput();\n    }\n\n    createInput() {\n        const body = this.root.querySelector('.q-body');\n        \n        const input = this.isMultilines ? \n            document.createElement('textarea') : \n            document.createElement('input');\n        \n        if (!this.isMultilines) {\n            input.type = 'text';\n        }\n        \n        input.name = this.name;\n        input.id = this.name;\n        input.className = 'question-input';\n        \n        if (this.isMultilines) {\n            input.rows = 4;\n        }\n        \n        body.appendChild(input);\n    }\n}",
    "common/Question.js": "export class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = this.createRoot();\n    }\n\n    createRoot() {\n        const fieldset = document.createElement('fieldset');\n        fieldset.className = 'q';\n        fieldset.id = this.name;\n\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = this.title;\n\n        const body = document.createElement('div');\n        body.className = 'q-body';\n\n        fieldset.appendChild(legend);\n        fieldset.appendChild(body);\n\n        return fieldset;\n    }\n}",
    "common/RankingQuestion.js": "import { Question } from './Question.js';\n\nexport class RankingQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n        this.addEventListeners();\n    }\n\n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = this.options.map((_, index) => index).join(',');\n        body.appendChild(hiddenInput);\n        \n        const container = document.createElement('div');\n        container.className = 'ranking-container';\n        container.setAttribute('role', 'list');\n        \n        this.options.forEach((option, index) => {\n            const item = document.createElement('div');\n            item.className = 'ranking-item';\n            item.draggable = true;\n            item.dataset.index = index;\n            item.setAttribute('role', 'listitem');\n            item.setAttribute('tabindex', '0');\n            item.setAttribute('aria-label', `${option}. Position ${index + 1} of ${this.options.length}. Press space to reorder.`);\n            \n            const dragHandle = document.createElement('div');\n            dragHandle.className = 'drag-handle';\n            dragHandle.innerHTML = '⋮⋮';\n            dragHandle.setAttribute('aria-hidden', 'true');\n            \n            const text = document.createElement('span');\n            text.textContent = option;\n            \n            item.appendChild(dragHandle);\n            item.appendChild(text);\n            container.appendChild(item);\n        });\n        \n        body.appendChild(container);\n    }\n\n    addEventListeners() {\n        const container = this.root.querySelector('.ranking-container');\n        const items = container.querySelectorAll('.ranking-item');\n        let draggedItem = null;\n\n        items.forEach(item => {\n            item.addEventListener('dragstart', (e) => {\n                draggedItem = item;\n                item.classList.add('dragging');\n                e.dataTransfer.effectAllowed = 'move';\n                e.dataTransfer.setData('text/html', item.outerHTML);\n            });\n\n            item.addEventListener('dragend', () => {\n                item.classList.remove('dragging');\n                draggedItem = null;\n                this.updateOrder();\n            });\n\n            item.addEventListener('dragover', (e) => {\n                e.preventDefault();\n                e.dataTransfer.dropEffect = 'move';\n                \n                if (draggedItem && draggedItem !== item) {\n                    const rect = item.getBoundingClientRect();\n                    const midY = rect.top + rect.height / 2;\n                    \n                    if (e.clientY < midY) {\n                        item.classList.add('drop-top');\n                        item.classList.remove('drop-bottom');\n                    } else {\n                        item.classList.add('drop-bottom');\n                        item.classList.remove('drop-top');\n                    }\n                }\n            });\n\n            item.addEventListener('dragleave', () => {\n                item.classList.remove('drop-top', 'drop-bottom');\n            });\n\n            item.addEventListener('drop', (e) => {\n                e.preventDefault();\n                item.classList.remove('drop-top', 'drop-bottom');\n                \n                if (draggedItem && draggedItem !== item) {\n                    const rect = item.getBoundingClientRect();\n                    const midY = rect.top + rect.height / 2;\n                    \n                    if (e.clientY < midY) {\n                        container.insertBefore(draggedItem, item);\n                    } else {\n                        container.insertBefore(draggedItem, item.nextSibling);\n                    }\n                }\n            });\n\n            item.addEventListener('keydown', (e) => {\n                this.handleKeydown(e, item);\n            });\n        });\n    }\n\n    handleKeydown(e, item) {\n        const container = this.root.querySelector('.ranking-container');\n        const items = Array.from(container.querySelectorAll('.ranking-item'));\n        const currentIndex = items.indexOf(item);\n        \n        switch (e.key) {\n            case 'ArrowUp':\n                e.preventDefault();\n                if (currentIndex > 0) {\n                    items[currentIndex - 1].focus();\n                }\n                break;\n            case 'ArrowDown':\n                e.preventDefault();\n                if (currentIndex < items.length - 1) {\n                    items[currentIndex + 1].focus();\n                }\n                break;\n            case ' ':\n                e.preventDefault();\n                this.toggleReorderMode(item);\n                break;\n            case 'Enter':\n                if (item.classList.contains('reorder-mode')) {\n                    e.preventDefault();\n                    this.toggleReorderMode(item);\n                }\n                break;\n        }\n    }\n\n    toggleReorderMode(item) {\n        const wasInReorderMode = item.classList.contains('reorder-mode');\n        \n        // Clear all reorder modes\n        this.root.querySelectorAll('.ranking-item').forEach(i => {\n            i.classList.remove('reorder-mode');\n        });\n        \n        if (!wasInReorderMode) {\n            item.classList.add('reorder-mode');\n            item.setAttribute('aria-label', item.getAttribute('aria-label') + ' Reorder mode active. Use arrow keys to move.');\n        }\n    }\n\n    updateOrder() {\n        const container = this.root.querySelector('.ranking-container');\n        const hiddenInput = this.root.querySelector(`input[name=\"${this.name}\"]`);\n        const items = container.querySelectorAll('.ranking-item');\n        \n        const order = Array.from(items).map(item => item.dataset.index);\n        hiddenInput.value = order.join(',');\n        \n        // Update aria-labels with new positions\n        items.forEach((item, position) => {\n            const optionIndex = parseInt(item.dataset.index);\n            const optionText = this.options[optionIndex];\n            item.setAttribute('aria-label', `${optionText}. Position ${position + 1} of ${this.options.length}. Press space to reorder.`);\n        });\n    }\n}",
    "common/RatingQuestion.js": "import { Question } from './Question.js';\n\nexport class RatingQuestion extends Question {\n    constructor(title, name, starCount = 5) {\n        super(title, name);\n        this.starCount = starCount;\n        this.createStars();\n        this.addEventListeners();\n    }\n\n    createStars() {\n        const body = this.root.querySelector('.q-body');\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '0';\n        body.appendChild(hiddenInput);\n        \n        const starsContainer = document.createElement('div');\n        starsContainer.className = 'stars-container';\n        starsContainer.setAttribute('role', 'radiogroup');\n        starsContainer.setAttribute('aria-labelledby', `${this.name}-legend`);\n        \n        for (let i = 1; i <= this.starCount; i++) {\n            const star = document.createElement('button');\n            star.type = 'button';\n            star.className = 'star';\n            star.setAttribute('role', 'radio');\n            star.setAttribute('aria-checked', 'false');\n            star.setAttribute('aria-label', `${i} star${i !== 1 ? 's' : ''}`);\n            star.tabIndex = i === 1 ? 0 : -1;\n            star.innerHTML = '★';\n            star.dataset.value = (i / this.starCount).toString();\n            starsContainer.appendChild(star);\n        }\n        \n        body.appendChild(starsContainer);\n    }\n\n    addEventListeners() {\n        const body = this.root.querySelector('.q-body');\n        const hiddenInput = body.querySelector(`input[name=\"${this.name}\"]`);\n        const stars = body.querySelectorAll('.star');\n        const starsContainer = body.querySelector('.stars-container');\n        \n        stars.forEach((star, index) => {\n            star.addEventListener('click', () => {\n                this.setRating(index + 1);\n            });\n            \n            star.addEventListener('mouseover', () => {\n                this.highlightStars(index + 1);\n            });\n            \n            star.addEventListener('keydown', (e) => {\n                this.handleKeydown(e, index);\n            });\n        });\n        \n        starsContainer.addEventListener('mouseleave', () => {\n            const currentRating = Math.round(parseFloat(hiddenInput.value) * this.starCount);\n            this.highlightStars(currentRating);\n        });\n    }\n\n    setRating(rating) {\n        const body = this.root.querySelector('.q-body');\n        const hiddenInput = body.querySelector(`input[name=\"${this.name}\"]`);\n        const stars = body.querySelectorAll('.star');\n        \n        const value = rating / this.starCount;\n        hiddenInput.value = value.toString();\n        \n        stars.forEach((star, index) => {\n            const isActive = index < rating;\n            star.classList.toggle('active', isActive);\n            star.setAttribute('aria-checked', isActive ? 'true' : 'false');\n            star.tabIndex = index === rating - 1 ? 0 : -1;\n        });\n    }\n\n    highlightStars(count) {\n        const body = this.root.querySelector('.q-body');\n        const stars = body.querySelectorAll('.star');\n        \n        stars.forEach((star, index) => {\n            star.classList.toggle('active', index < count);\n        });\n    }\n\n    handleKeydown(e, currentIndex) {\n        const stars = this.root.querySelectorAll('.star');\n        let newIndex = currentIndex;\n        \n        switch (e.key) {\n            case 'ArrowRight':\n            case 'ArrowUp':\n                e.preventDefault();\n                newIndex = Math.min(currentIndex + 1, this.starCount - 1);\n                break;\n            case 'ArrowLeft':\n            case 'ArrowDown':\n                e.preventDefault();\n                newIndex = Math.max(currentIndex - 1, 0);\n                break;\n            case 'Home':\n                e.preventDefault();\n                newIndex = 0;\n                break;\n            case 'End':\n                e.preventDefault();\n                newIndex = this.starCount - 1;\n                break;\n            case 'Enter':\n            case ' ':\n                e.preventDefault();\n                this.setRating(currentIndex + 1);\n                return;\n        }\n        \n        if (newIndex !== currentIndex) {\n            stars[newIndex].focus();\n        }\n    }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.createOptions();\n    }\n\n    createOptions() {\n        const body = this.root.querySelector('.q-body');\n        \n        this.options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'option-label';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.value = index;\n            radio.id = `${this.name}-${index}`;\n            \n            const text = document.createElement('span');\n            text.textContent = option;\n            \n            label.appendChild(radio);\n            label.appendChild(text);\n            body.appendChild(label);\n        });\n    }\n}",
    "index.css": "* {\n    margin: 0;\n    padding: 0;\n    box-sizing: border-box;\n}\n\nbody {\n    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;\n    line-height: 1.6;\n    color: #333;\n    background-color: #f5f5f5;\n    padding: 2rem;\n    padding-right: 280px;\n}\n\nmain {\n    max-width: 600px;\n    margin: 0 auto;\n    background-color: white;\n    padding: 2rem;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n}\n\nh1 {\n    margin-bottom: 1.5rem;\n    color: #2c3e50;\n    text-align: center;\n}\n\nform {\n    display: flex;\n    flex-direction: column;\n    gap: 1.5rem;\n}\n\n.q {\n    border: 1px solid #ddd;\n    border-radius: 6px;\n    padding: 1rem;\n    background-color: #fafafa;\n}\n\n.q-title {\n    font-weight: 600;\n    color: #2c3e50;\n    margin-bottom: 0.75rem;\n}\n\n.q-body {\n    display: flex;\n    flex-direction: column;\n    gap: 0.5rem;\n}\n\n.option-label {\n    display: flex;\n    align-items: center;\n    gap: 0.5rem;\n    cursor: pointer;\n    padding: 0.5rem;\n    border-radius: 4px;\n    transition: background-color 0.2s ease;\n    min-height: 44px;\n}\n\n.option-label:hover {\n    background-color: #f0f0f0;\n}\n\n.option-label input[type=\"radio\"],\n.option-label input[type=\"checkbox\"] {\n    width: 18px;\n    height: 18px;\n    cursor: pointer;\n}\n\n.option-label input[type=\"radio\"]:focus-visible,\n.option-label input[type=\"checkbox\"]:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.question-input {\n    width: 100%;\n    padding: 12px;\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    font-size: 16px;\n    font-family: inherit;\n    min-height: 44px;\n}\n\n.question-input:focus {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n    border-color: #005fcc;\n}\n\ntextarea.question-input {\n    resize: vertical;\n    min-height: 100px;\n}\n\n.stars-container {\n    display: flex;\n    gap: 4px;\n    align-items: center;\n}\n\n.star {\n    background: none;\n    border: none;\n    font-size: 24px;\n    color: #ddd;\n    cursor: pointer;\n    padding: 8px;\n    border-radius: 4px;\n    transition: color 0.2s ease, transform 0.1s ease;\n    min-width: 44px;\n    min-height: 44px;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n}\n\n.star:hover {\n    color: #ffc107;\n    transform: scale(1.1);\n}\n\n.star.active {\n    color: #ffc107;\n}\n\n.star:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.ranking-container {\n    display: flex;\n    flex-direction: column;\n    gap: 8px;\n}\n\n.ranking-item {\n    display: flex;\n    align-items: center;\n    gap: 12px;\n    padding: 12px;\n    background-color: white;\n    border: 1px solid #ddd;\n    border-radius: 4px;\n    cursor: move;\n    transition: all 0.2s ease;\n    min-height: 44px;\n    position: relative;\n}\n\n.ranking-item:hover {\n    background-color: #f8f9fa;\n    border-color: #007bff;\n}\n\n.ranking-item:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.ranking-item.dragging {\n    opacity: 0.5;\n    transform: rotate(5deg);\n}\n\n.ranking-item.reorder-mode {\n    background-color: #e3f2fd;\n    border-color: #2196f3;\n    box-shadow: 0 0 0 2px rgba(33, 150, 243, 0.3);\n}\n\n.ranking-item.drop-top::before {\n    content: '';\n    position: absolute;\n    top: -2px;\n    left: 0;\n    right: 0;\n    height: 4px;\n    background-color: #007bff;\n    border-radius: 2px;\n}\n\n.ranking-item.drop-bottom::after {\n    content: '';\n    position: absolute;\n    bottom: -2px;\n    left: 0;\n    right: 0;\n    height: 4px;\n    background-color: #007bff;\n    border-radius: 2px;\n}\n\n.drag-handle {\n    color: #999;\n    font-size: 18px;\n    cursor: grab;\n    user-select: none;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    width: 24px;\n    height: 24px;\n}\n\n.ranking-item:active .drag-handle {\n    cursor: grabbing;\n}\n\n.nps-container {\n    display: flex;\n    gap: 4px;\n    justify-content: space-between;\n    margin-bottom: 0.5rem;\n}\n\n.score {\n    background: none;\n    border: 1px solid #ddd;\n    color: #333;\n    cursor: pointer;\n    padding: 8px;\n    border-radius: 4px;\n    font-size: 14px;\n    font-weight: 500;\n    transition: all 0.2s ease;\n    min-width: 44px;\n    min-height: 44px;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    flex: 1;\n}\n\n.score:hover {\n    background-color: #f0f0f0;\n    border-color: #007bff;\n}\n\n.score.active {\n    background-color: #007bff;\n    color: white;\n    border-color: #007bff;\n}\n\n.score:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.nps-labels {\n    display: flex;\n    justify-content: space-between;\n    font-size: 12px;\n    color: #666;\n    margin-top: 0.5rem;\n}\n\n.nps-label-left,\n.nps-label-right {\n    font-style: italic;\n}\n\n.likert-table {\n    width: 100%;\n    border-collapse: collapse;\n    margin-top: 0.5rem;\n}\n\n.likert-table th,\n.likert-table td {\n    border: 1px solid #ddd;\n    text-align: center;\n    vertical-align: middle;\n}\n\n.likert-statement-header,\n.likert-statement-cell {\n    text-align: left;\n    padding: 12px;\n    background-color: #f8f9fa;\n    font-weight: 600;\n    min-width: 200px;\n}\n\n.likert-option-header {\n    padding: 8px;\n    background-color: #e9ecef;\n    font-size: 14px;\n    font-weight: 500;\n    min-width: 80px;\n}\n\n.likert-option-cell {\n    padding: 8px;\n    background-color: white;\n    width: 80px;\n}\n\n.likert-label {\n    display: flex;\n    justify-content: center;\n    align-items: center;\n    width: 100%;\n    height: 44px;\n    cursor: pointer;\n    margin: 0;\n}\n\n.likert-label input[type=\"radio\"] {\n    width: 18px;\n    height: 18px;\n    cursor: pointer;\n    margin: 0;\n}\n\n.likert-label input[type=\"radio\"]:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.likert-option-cell:hover {\n    background-color: #f0f0f0;\n}\n\nbutton[type=\"submit\"] {\n    background-color: #007bff;\n    color: white;\n    border: none;\n    padding: 12px 24px;\n    border-radius: 4px;\n    font-size: 16px;\n    cursor: pointer;\n    transition: background-color 0.3s ease;\n    min-width: 44px;\n    min-height: 44px;\n    align-self: center;\n}\n\nbutton[type=\"submit\"]:hover {\n    background-color: #0056b3;\n}\n\nbutton[type=\"submit\"]:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\nbutton[type=\"submit\"]:active {\n    background-color: #004085;\n    transform: translateY(1px);\n}\n\nbutton[type=\"submit\"]:disabled {\n    background-color: #6c757d;\n    cursor: not-allowed;\n    transform: none;\n}\n\n.contents {\n    position: fixed;\n    top: 2rem;\n    right: 2rem;\n    width: 240px;\n    max-height: calc(100vh - 4rem);\n    overflow-y: auto;\n    background-color: white;\n    border: 1px solid #ddd;\n    border-radius: 8px;\n    padding: 1rem;\n    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n    z-index: 1000;\n}\n\n.contents-title {\n    font-size: 1rem;\n    font-weight: 600;\n    color: #2c3e50;\n    margin-bottom: 0.75rem;\n    border-bottom: 1px solid #eee;\n    padding-bottom: 0.5rem;\n}\n\n.contents-list {\n    list-style: none;\n    margin: 0;\n    padding: 0;\n}\n\n.contents-item {\n    margin-bottom: 0.25rem;\n}\n\n.contents-link {\n    display: block;\n    width: 100%;\n    padding: 0.5rem 0.75rem;\n    text-align: left;\n    background: none;\n    border: none;\n    border-radius: 4px;\n    font-size: 14px;\n    color: #666;\n    cursor: pointer;\n    transition: all 0.2s ease;\n    text-overflow: ellipsis;\n    overflow: hidden;\n    white-space: nowrap;\n    min-height: 36px;\n}\n\n.contents-link:hover {\n    background-color: #f0f0f0;\n    color: #333;\n}\n\n.contents-link:focus-visible {\n    outline: 2px solid #005fcc;\n    outline-offset: 2px;\n}\n\n.contents-link:active {\n    background-color: #e0e0e0;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <main>\n        <h1>Contact Form</h1>\n        <form action=\"submit\" method=\"post\">\n            <button type=\"submit\">Submit</button>\n        </form>\n    </main>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import { Question } from './common/Question.js';\nimport { SingleSelectionQuestion } from './common/SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './common/MultiSelectionQuestion.js';\nimport { OpenQuestion } from './common/OpenQuestion.js';\nimport { RatingQuestion } from './common/RatingQuestion.js';\nimport { RankingQuestion } from './common/RankingQuestion.js';\nimport { NpsQuestion } from './common/NpsQuestion.js';\nimport { LikertQuestion } from './common/LikertQuestion.js';\nimport { Contents } from './common/Contents.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n    const form = document.querySelector('form');\n    const submitButton = document.querySelector('button[type=\"submit\"]');\n    const contents = new Contents();\n\n    const question = new Question('sample empty question', 'sample-empty-question');\n    form.prepend(question.root);\n    contents.addQuestion('sample-empty-question', 'sample empty question');\n\n    const singleSelectionQuestion = new SingleSelectionQuestion(\n        'What is your favorite programming language?',\n        'single1',\n        ['JavaScript', 'Python', 'Java']\n    );\n    form.prepend(singleSelectionQuestion.root);\n    contents.addQuestion('single1', 'What is your favorite programming language?');\n\n    const multiSelectionQuestion = new MultiSelectionQuestion(\n        'Which technologies do you use?',\n        'multi1',\n        ['React', 'Vue', 'Angular']\n    );\n    form.prepend(multiSelectionQuestion.root);\n    contents.addQuestion('multi1', 'Which technologies do you use?');\n\n    const openQuestion1 = new OpenQuestion(\n        'What is your email address?',\n        'open1',\n        false\n    );\n    form.prepend(openQuestion1.root);\n    contents.addQuestion('open1', 'What is your email address?');\n\n    const openQuestion2 = new OpenQuestion(\n        'Please describe your experience with web development',\n        'open2',\n        true\n    );\n    form.prepend(openQuestion2.root);\n    contents.addQuestion('open2', 'Please describe your experience with web development');\n\n    const rating1 = new RatingQuestion(\n        'How would you rate our service quality?',\n        'rating1'\n    );\n    form.prepend(rating1.root);\n    contents.addQuestion('rating1', 'How would you rate our service quality?');\n\n    const rating2 = new RatingQuestion(\n        'Rate your overall satisfaction with our platform',\n        'rating2',\n        10\n    );\n    form.prepend(rating2.root);\n    contents.addQuestion('rating2', 'Rate your overall satisfaction with our platform');\n\n    const rankingQuestion = new RankingQuestion(\n        'Rank your preferred communication methods',\n        'ranking1',\n        ['Email', 'Phone', 'Video Call']\n    );\n    form.prepend(rankingQuestion.root);\n    contents.addQuestion('ranking1', 'Rank your preferred communication methods');\n\n    const npsQuestion = new NpsQuestion(\n        'How likely are you to recommend our service to a friend or colleague?',\n        'nps1'\n    );\n    form.prepend(npsQuestion.root);\n    contents.addQuestion('nps1', 'How likely are you to recommend our service to a friend or colleague?');\n\n    const likertQuestion = new LikertQuestion(\n        'Please rate your agreement with the following statements',\n        'likert1',\n        ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'],\n        ['The interface is user-friendly', 'The features meet my needs', 'The performance is satisfactory']\n    );\n    form.prepend(likertQuestion.root);\n    contents.addQuestion('likert1', 'Please rate your agreement with the following statements');\n\n    form.addEventListener('submit', (event) => {\n        event.preventDefault();\n        \n        submitButton.textContent = 'Submitting...';\n        submitButton.disabled = true;\n        \n        setTimeout(() => {\n            submitButton.textContent = 'Submit';\n            submitButton.disabled = false;\n            console.log('Form submitted successfully');\n        }, 2000);\n    });\n\n    submitButton.addEventListener('click', () => {\n        console.log('Submit button clicked');\n    });\n});"
  },
  "type": "normal",
  "task": "Add questions contents(class 'contents') panel fixed at the right side of the page. Contents can not cover any question content. Each contents item (class 'contents-item') has the text from the associated question's title. Click each contents item to scroll page to the associated question. Update contents after each new question inserted to the form. Save codes to 'common/Contents.js'.",
  "error": "> @web-bench/form@0.0.1 test\n> npx @web-bench/test-util 9\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec \nRunning 40 tests using 9 workers\n  1) [chromium] › test/task-9.spec.js:34:1 › click .contents-item ──────────────────────────────────\n    Error: expect(locator).toBeInViewport() failed\n    Locator:  locator('.q').last()\n    Expected: in viewport\n    Received: viewport ratio 0\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toBeInViewport\" with timeout 5000ms\n      - waiting for locator('.q').last()\n        9 × locator resolved to <fieldset class=\"q\" id=\"sample-empty-question\">…</fieldset>\n          - unexpected value \"viewport ratio 0\"\n      35 |   // await expect(page.locator('.q').last()).not.toBeInViewport()\n      36 |   await page.locator('.contents .contents-item').last().click()\n    > 37 |   await expect(page.locator('.q').last()).toBeInViewport()\n         |                                           ^\n      38 |   \n      39 |   await page.locator('.contents .contents-item').first().click()\n      40 |   await expect(page.locator('.q').first()).toBeInViewport()\n        at ./task-9.spec.js:37:43\n    Error Context: test-results/task-9-click-contents-item-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-9.spec.js:34:1 › click .contents-item ───────────────────────────────────\n  39 passed (8.2s)"
}
```
        
        
*Response (11174 outputTokens):*


```js
common/Contents.js
export class Contents {
    constructor() {
        this.root = this.createRoot();
        this.items = new Map();
        document.body.appendChild(this.root);
    }

    createRoot() {
        const contents = document.createElement('div');
        contents.className = 'contents';
        
        const title = document.createElement('h2');
        title.textContent = 'Contents';
        title.className = 'contents-title';
        
        const list = document.createElement('ul');
        list.className = 'contents-list';
        
        contents.appendChild(title);
        contents.appendChild(list);
        
        return contents;
    }

    addQuestion(questionId, questionTitle) {
        const list = this.root.querySelector('.contents-list');
        
        const item = document.createElement('li');
        item.className = 'contents-item';
        
        const link = document.createElement('button');
        link.type = 'button';
        link.className = 'contents-link';
        link.textContent = questionTitle;
        link.addEventListener('click', () => {
            this.scrollToQuestion(questionId);
        });
        
        item.appendChild(link);
        list.appendChild(item);
        
        this.items.set(questionId, item);
    }

    scrollToQuestion(questionId) {
        const question = document.getElementById(questionId);
        if (question) {
            question.scrollIntoView({
                behavior: 'smooth',
                block: 'start'
            });
            // Also ensure focus for accessibility
            question.focus();
        }
    }

    removeQuestion(questionId) {
        const item = this.items.get(questionId);
        if (item) {
            item.remove();
            this.items.delete(questionId);
        }
    }

    clear() {
        const list = this.root.querySelector('.contents-list');
        list.innerHTML = '';
        this.items.clear();
    }
}
```
  
  

```js
common/LikertQuestion.js
import { Question } from './Question.js';

export class LikertQuestion extends Question {
    constructor(title, name, options, statements) {
        super(title, name);
        this.options = options;
        this.statements = statements;
        this.createLikertTable();
    }

    createLikertTable() {
        const body = this.root.querySelector('.q-body');
        
        const table = document.createElement('table');
        table.className = 'likert-table';
        table.setAttribute('role', 'table');
        table.setAttribute('aria-labelledby', `${this.name}-legend`);
        
        // Create header row
        const thead = document.createElement('thead');
        const headerRow = document.createElement('tr');
        
        const emptyHeaderCell = document.createElement('th');
        emptyHeaderCell.className = 'likert-statement-header';
        emptyHeaderCell.setAttribute('scope', 'col');
        emptyHeaderCell.setAttribute('aria-label', 'Statements');
        headerRow.appendChild(emptyHeaderCell);
        
        this.options.forEach(option => {
            const th = document.createElement('th');
            th.className = 'likert-option-header';
            th.setAttribute('scope', 'col');
            th.textContent = option;
            headerRow.appendChild(th);
        });
        
        thead.appendChild(headerRow);
        table.appendChild(thead);
        
        // Create body rows
        const tbody = document.createElement('tbody');
        
        this.statements.forEach((statement, statementIndex) => {
            const row = document.createElement('tr');
            row.setAttribute('role', 'radiogroup');
            row.setAttribute('aria-labelledby', `${this.name}-statement-${statementIndex}`);
            
            const statementCell = document.createElement('th');
            statementCell.className = 'likert-statement-cell';
            statementCell.setAttribute('scope', 'row');
            statementCell.id = `${this.name}-statement-${statementIndex}`;
            statementCell.textContent = statement;
            row.appendChild(statementCell);
            
            this.options.forEach((option, optionIndex) => {
                const cell = document.createElement('td');
                cell.className = 'likert-option-cell';
                
                const label = document.createElement('label');
                label.className = 'likert-label';
                
                const radio = document.createElement('input');
                radio.type = 'radio';
                radio.name = `${this.name}_${statementIndex}`;
                radio.value = optionIndex;
                radio.id = `${this.name}_${statementIndex}_${optionIndex}`;
                radio.setAttribute('aria-label', `${statement}: ${option}`);
                radio.tabIndex = optionIndex === 0 ? 0 : -1;
                
                label.appendChild(radio);
                cell.appendChild(label);
                row.appendChild(cell);
                
                radio.addEventListener('keydown', (e) => {
                    this.handleKeydown(e, statementIndex, optionIndex);
                });
                
                radio.addEventListener('focus', () => {
                    this.updateTabIndex(statementIndex, optionIndex);
                });
            });
            
            tbody.appendChild(row);
        });
        
        table.appendChild(tbody);
        body.appendChild(table);
    }

    handleKeydown(e, statementIndex, optionIndex) {
        const maxOptionIndex = this.options.length - 1;
        const maxStatementIndex = this.statements.length - 1;
        let newStatementIndex = statementIndex;
        let newOptionIndex = optionIndex;
        
        switch (e.key) {
            case 'ArrowRight':
                e.preventDefault();
                newOptionIndex = Math.min(optionIndex + 1, maxOptionIndex);
                break;
            case 'ArrowLeft':
                e.preventDefault();
                newOptionIndex = Math.max(optionIndex - 1, 0);
                break;
            case 'ArrowDown':
                e.preventDefault();
                newStatementIndex = Math.min(statementIndex + 1, maxStatementIndex);
                break;
            case 'ArrowUp':
                e.preventDefault();
                newStatementIndex = Math.max(statementIndex - 1, 0);
                break;
            case 'Home':
                e.preventDefault();
                newOptionIndex = 0;
                break;
            case 'End':
                e.preventDefault();
                newOptionIndex = maxOptionIndex;
                break;
        }
        
        if (newStatementIndex !== statementIndex || newOptionIndex !== optionIndex) {
            const newRadio = this.root.querySelector(`#${this.name}_${newStatementIndex}_${newOptionIndex}`);
            if (newRadio) {
                newRadio.focus();
            }
        }
    }

    updateTabIndex(statementIndex, optionIndex) {
        const row = this.root.querySelectorAll('tbody tr')[statementIndex];
        const radios = row.querySelectorAll('input[type="radio"]');
        
        radios.forEach((radio, index) => {
            radio.tabIndex = index === optionIndex ? 0 : -1;
        });
    }
}
```
  
  

```js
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
            const label = document.createElement('label');
            label.className = 'option-label';
            
            const checkbox = document.createElement('input');
            checkbox.type = 'checkbox';
            checkbox.name = this.name;
            checkbox.value = index;
            checkbox.id = `${this.name}-${index}`;
            
            const text = document.createElement('span');
            text.textContent = option;
            
            label.appendChild(checkbox);
            label.appendChild(text);
            body.appendChild(label);
        });
    }
}
```
  
  

```js
common/NpsQuestion.js
import { Question } from './Question.js';

export class NpsQuestion extends Question {
    constructor(title, name) {
        super(title, name);
        this.createNpsScale();
        this.addEventListeners();
    }

    createNpsScale() {
        const body = this.root.querySelector('.q-body');
        
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = this.name;
        hiddenInput.value = '';
        body.appendChild(hiddenInput);
        
        const scaleContainer = document.createElement('div');
        scaleContainer.className = 'nps-container';
        scaleContainer.setAttribute('role', 'radiogroup');
        scaleContainer.setAttribute('aria-label', 'Rate from 0 to 10');
        scaleContainer.setAttribute('aria-labelledby', `${this.name}-legend`);
        
        for (let i = 0; i <= 10; i++) {
            const scoreButton = document.createElement('button');
            scoreButton.type = 'button';
            scoreButton.className = 'score';
            scoreButton.setAttribute('role', 'radio');
            scoreButton.setAttribute('aria-checked', 'false');
            scoreButton.setAttribute('aria-label', `Score ${i}`);
            scoreButton.tabIndex = i === 0 ? 0 : -1;
            scoreButton.textContent = i;
            scoreButton.dataset.value = i;
            scaleContainer.appendChild(scoreButton);
        }
        
        const labelsContainer = document.createElement('div');
        labelsContainer.className = 'nps-labels';
        
        const notLikelyLabel = document.createElement('span');
        notLikelyLabel.textContent = 'Not at all likely';
        notLikelyLabel.className = 'nps-label-left';
        
        const extremelyLikelyLabel = document.createElement('span');
        extremelyLikelyLabel.textContent = 'Extremely likely';
        extremelyLikelyLabel.className = 'nps-label-right';
        
        labelsContainer.appendChild(notLikelyLabel);
        labelsContainer.appendChild(extremelyLikelyLabel);
        
        body.appendChild(scaleContainer);
        body.appendChild(labelsContainer);
    }

    addEventListeners() {
        const body = this.root.querySelector('.q-body');
        const hiddenInput = body.querySelector(`input[name="${this.name}"]`);
        const scores = body.querySelectorAll('.score');
        
        scores.forEach((score, index) => {
            score.addEventListener('click', () => {
                this.setScore(index);
            });
            
            score.addEventListener('keydown', (e) => {
                this.handleKeydown(e, index);
            });
        });
    }

    setScore(score) {
        const body = this.root.querySelector('.q-body');
        const hiddenInput = body.querySelector(`input[name="${this.name}"]`);
        const scores = body.querySelectorAll('.score');
        
        hiddenInput.value = score.toString();
        
        scores.forEach((scoreElement, index) => {
            const isActive = index === score;
            scoreElement.classList.toggle('active', isActive);
            scoreElement.setAttribute('aria-checked', isActive ? 'true' : 'false');
            scoreElement.tabIndex = isActive ? 0 : -1;
        });
    }

    handleKeydown(e, currentIndex) {
        const scores = this.root.querySelectorAll('.score');
        let newIndex = currentIndex;
        
        switch (e.key) {
            case 'ArrowRight':
            case 'ArrowUp':
                e.preventDefault();
                newIndex = Math.min(currentIndex + 1, 10);
                break;
            case 'ArrowLeft':
            case 'ArrowDown':
                e.preventDefault();
                newIndex = Math.max(currentIndex - 1, 0);
                break;
            case 'Home':
                e.preventDefault();
                newIndex = 0;
                break;
            case 'End':
                e.preventDefault();
                newIndex = 10;
                break;
            case 'Enter':
            case ' ':
                e.preventDefault();
                this.setScore(currentIndex);
                return;
        }
        
        if (newIndex !== currentIndex) {
            scores[newIndex].focus();
        }
    }
}
```
  
  

```js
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
        
        const input = this.isMultilines ? 
            document.createElement('textarea') : 
            document.createElement('input');
        
        if (!this.isMultilines) {
            input.type = 'text';
        }
        
        input.name = this.name;
        input.id = this.name;
        input.className = 'question-input';
        input.setAttribute('aria-labelledby', `${this.name}-legend`);
        
        if (this.isMultilines) {
            input.rows = 4;
        }
        
        body.appendChild(input);
    }
}
```
  
  

```js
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
        fieldset.setAttribute('tabindex', '-1');

        const legend = document.createElement('legend');
        legend.className = 'q-title';
        legend.id = `${this.name}-legend`;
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
common/RankingQuestion.js
import { Question } from './Question.js';

export class RankingQuestion extends Question {
    constructor(title, name, options) {
        super(title, name);
        this.options = options;
        this.createOptions();
        this.addEventListeners();
    }

    createOptions() {
        const body = this.root.querySelector('.q-body');
        
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = this.name;
        hiddenInput.value = this.options.map((_, index) => index).join(',');
        body.appendChild(hiddenInput);
        
        const container = document.createElement('div');
        container.className = 'ranking-container';
        container.setAttribute('role', 'list');
        container.setAttribute('aria-labelledby', `${this.name}-legend`);
        
        this.options.forEach((option, index) => {
            const item = document.createElement('div');
            item.className = 'ranking-item';
            item.draggable = true;
            item.dataset.index = index;
            item.setAttribute('role', 'listitem');
            item.setAttribute('tabindex', '0');
            item.setAttribute('aria-label', `${option}. Position ${index + 1} of ${this.options.length}. Press space to reorder.`);
            
            const dragHandle = document.createElement('div');
            dragHandle.className = 'drag-handle';
            dragHandle.innerHTML = '⋮⋮';
            dragHandle.setAttribute('aria-hidden', 'true');
            
            const text = document.createElement('span');
            text.textContent = option;
            
            item.appendChild(dragHandle);
            item.appendChild(text);
            container.appendChild(item);
        });
        
        body.appendChild(container);
    }

    addEventListeners() {
        const container = this.root.querySelector('.ranking-container');
        const items = container.querySelectorAll('.ranking-item');
        let draggedItem = null;

        items.forEach(item => {
            item.addEventListener('dragstart', (e) => {
                draggedItem = item;
                item.classList.add('dragging');
                e.dataTransfer.effectAllowed = 'move';
                e.dataTransfer.setData('text/html', item.outerHTML);
            });

            item.addEventListener('dragend', () => {
                item.classList.remove('dragging');
                draggedItem = null;
                this.updateOrder();
            });

            item.addEventListener('dragover', (e) => {
                e.preventDefault();
                e.dataTransfer.dropEffect = 'move';
                
                if (draggedItem && draggedItem !== item) {
                    const rect = item.getBoundingClientRect();
                    const midY = rect.top + rect.height / 2;
                    
                    if (e.clientY < midY) {
                        item.classList.add('drop-top');
                        item.classList.remove('drop-bottom');
                    } else {
                        item.classList.add('drop-bottom');
                        item.classList.remove('drop-top');
                    }
                }
            });

            item.addEventListener('dragleave', () => {
                item.classList.remove('drop-top', 'drop-bottom');
            });

            item.addEventListener('drop', (e) => {
                e.preventDefault();
                item.classList.remove('drop-top', 'drop-bottom');
                
                if (draggedItem && draggedItem !== item) {
                    const rect = item.getBoundingClientRect();
                    const midY = rect.top + rect.height / 2;
                    
                    if (e.clientY < midY) {
                        container.insertBefore(draggedItem, item);
                    } else {
                        container.insertBefore(draggedItem, item.nextSibling);
                    }
                }
            });

            item.addEventListener('keydown', (e) => {
                this.handleKeydown(e, item);
            });
        });
    }

    handleKeydown(e, item) {
        const container = this.root.querySelector('.ranking-container');
        const items = Array.from(container.querySelectorAll('.ranking-item'));
        const currentIndex = items.indexOf(item);
        
        switch (e.key) {
            case 'ArrowUp':
                e.preventDefault();
                if (currentIndex > 0) {
                    items[currentIndex - 1].focus();
                }
                break;
            case 'ArrowDown':
                e.preventDefault();
                if (currentIndex < items.length - 1) {
                    items[currentIndex + 1].focus();
                }
                break;
            case ' ':
                e.preventDefault();
                this.toggleReorderMode(item);
                break;
            case 'Enter':
                if (item.classList.contains('reorder-mode')) {
                    e.preventDefault();
                    this.toggleReorderMode(item);
                }
                break;
        }
    }

    toggleReorderMode(item) {
        const wasInReorderMode = item.classList.contains('reorder-mode');
        
        // Clear all reorder modes
        this.root.querySelectorAll('.ranking-item').forEach(i => {
            i.classList.remove('reorder-mode');
        });
        
        if (!wasInReorderMode) {
            item.classList.add('reorder-mode');
            item.setAttribute('aria-label', item.getAttribute('aria-label') + ' Reorder mode active. Use arrow keys to move.');
        }
    }

    updateOrder() {
        const container = this.root.querySelector('.ranking-container');
        const hiddenInput = this.root.querySelector(`input[name="${this.name}"]`);
        const items = container.querySelectorAll('.ranking-item');
        
        const order = Array.from(items).map(item => item.dataset.index);
        hiddenInput.value = order.join(',');
        
        // Update aria-labels with new positions
        items.forEach((item, position) => {
            const optionIndex = parseInt(item.dataset.index);
            const optionText = this.options[optionIndex];
            item.setAttribute('aria-label', `${optionText}. Position ${position + 1} of ${this.options.length}. Press space to reorder.`);
        });
    }
}
```
  
  

```js
common/RatingQuestion.js
import { Question } from './Question.js';

export class RatingQuestion extends Question {
    constructor(title, name, starCount = 5) {
        super(title, name);
        this.starCount = starCount;
        this.createStars();
        this.addEventListeners();
    }

    createStars() {
        const body = this.root.querySelector('.q-body');
        
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = this.name;
        hiddenInput.value = '0';
        body.appendChild(hiddenInput);
        
        const starsContainer = document.createElement('div');
        starsContainer.className = 'stars-container';
        starsContainer.setAttribute('role', 'radiogroup');
        starsContainer.setAttribute('aria-labelledby', `${this.name}-legend`);
        
        for (let i = 1; i <= this.starCount; i++) {
            const star = document.createElement('button');
            star.type = 'button';
            star.className = 'star';
            star.setAttribute('role', 'radio');
            star.setAttribute('aria-checked', 'false');
            star.setAttribute('aria-label', `${i} star${i !== 1 ? 's' : ''}`);
            star.tabIndex = i === 1 ? 0 : -1;
            star.innerHTML = '★';
            star.dataset.value = (i / this.starCount).toString();
            starsContainer.appendChild(star);
        }
        
        body.appendChild(starsContainer);
    }

    addEventListeners() {
        const body = this.root.querySelector('.q-body');
        const hiddenInput = body.querySelector(`input[name="${this.name}"]`);
        const stars = body.querySelectorAll('.star');
        const starsContainer = body.querySelector('.stars-container');
        
        stars.forEach((star, index) => {
            star.addEventListener('click', () => {
                this.setRating(index + 1);
            });
            
            star.addEventListener('mouseover', () => {
                this.highlightStars(index + 1);
            });
            
            star.addEventListener('keydown', (e) => {
                this.handleKeydown(e, index);
            });
        });
        
        starsContainer.addEventListener('mouseleave', () => {
            const currentRating = Math.round(parseFloat(hiddenInput.value) * this.starCount);
            this.highlightStars(currentRating);
        });
    }

    setRating(rating) {
        const body = this.root.querySelector('.q-body');
        const hiddenInput = body.querySelector(`input[name="${this.name}"]`);
        const stars = body.querySelectorAll('.star');
        
        const value = rating / this.starCount;
        hiddenInput.value = value.toString();
        
        stars.forEach((star, index) => {
            const isActive = index < rating;
            star.classList.toggle('active', isActive);
            star.setAttribute('aria-checked', isActive ? 'true' : 'false');
            star.tabIndex = index === rating - 1 ? 0 : -1;
        });
    }

    highlightStars(count) {
        const body = this.root.querySelector('.q-body');
        const stars = body.querySelectorAll('.star');
        
        stars.forEach((star, index) => {
            star.classList.toggle('active', index < count);
        });
    }

    handleKeydown(e, currentIndex) {
        const stars = this.root.querySelectorAll('.star');
        let newIndex = currentIndex;
        
        switch (e.key) {
            case 'ArrowRight':
            case 'ArrowUp':
                e.preventDefault();
                newIndex = Math.min(currentIndex + 1, this.starCount - 1);
                break;
            case 'ArrowLeft':
            case 'ArrowDown':
                e.preventDefault();
                newIndex = Math.max(currentIndex - 1, 0);
                break;
            case 'Home':
                e.preventDefault();
                newIndex = 0;
                break;
            case 'End':
                e.preventDefault();
                newIndex = this.starCount - 1;
                break;
            case 'Enter':
            case ' ':
                e.preventDefault();
                this.setRating(currentIndex + 1);
                return;
        }
        
        if (newIndex !== currentIndex) {
            stars[newIndex].focus();
        }
    }
}
```
  
  

```js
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
            const label = document.createElement('label');
            label.className = 'option-label';
            
            const radio = document.createElement('input');
            radio.type = 'radio';
            radio.name = this.name;
            radio.value = index;
            radio.id = `${this.name}-${index}`;
            
            const text = document.createElement('span');
            text.textContent = option;
            
            label.appendChild(radio);
            label.appendChild(text);
            body.appendChild(label);
        });
    }
}
```
  
  

```css
index.css
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f5f5;
    padding: 2rem;
    padding-right: 280px;
}

main {
    max-width: 600px;
    margin: 0 auto;
    background-color: white;
    padding: 2rem;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

h1 {
    margin-bottom: 1.5rem;
    color: #2c3e50;
    text-align: center;
}

form {
    display: flex;
    flex-direction: column;
    gap: 1.5rem;
}

.q {
    border: 1px solid #ddd;
    border-radius: 6px;
    padding: 1rem;
    background-color: #fafafa;
    scroll-margin-top: 2rem;
}

.q:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.q-title {
    font-weight: 600;
    color: #2c3e50;
    margin-bottom: 0.75rem;
}

.q-body {
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
}

.option-label {
    display: flex;
    align-items: center;
    gap: 0.5rem;
    cursor: pointer;
    padding: 0.5rem;
    border-radius: 4px;
    transition: background-color 0.2s ease;
    min-height: 44px;
}

.option-label:hover {
    background-color: #f0f0f0;
}

.option-label input[type="radio"],
.option-label input[type="checkbox"] {
    width: 18px;
    height: 18px;
    cursor: pointer;
}

.option-label input[type="radio"]:focus-visible,
.option-label input[type="checkbox"]:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.question-input {
    width: 100%;
    padding: 12px;
    border: 1px solid #ddd;
    border-radius: 4px;
    font-size: 16px;
    font-family: inherit;
    min-height: 44px;
}

.question-input:focus {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
    border-color: #005fcc;
}

textarea.question-input {
    resize: vertical;
    min-height: 100px;
}

.stars-container {
    display: flex;
    gap: 4px;
    align-items: center;
}

.star {
    background: none;
    border: none;
    font-size: 24px;
    color: #ddd;
    cursor: pointer;
    padding: 8px;
    border-radius: 4px;
    transition: color 0.2s ease, transform 0.1s ease;
    min-width: 44px;
    min-height: 44px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.star:hover {
    color: #ffc107;
    transform: scale(1.1);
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
    gap: 8px;
}

.ranking-item {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 12px;
    background-color: white;
    border: 1px solid #ddd;
    border-radius: 4px;
    cursor: move;
    transition: all 0.2s ease;
    min-height: 44px;
    position: relative;
}

.ranking-item:hover {
    background-color: #f8f9fa;
    border-color: #007bff;
}

.ranking-item:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.ranking-item.dragging {
    opacity: 0.5;
    transform: rotate(5deg);
}

.ranking-item.reorder-mode {
    background-color: #e3f2fd;
    border-color: #2196f3;
    box-shadow: 0 0 0 2px rgba(33, 150, 243, 0.3);
}

.ranking-item.drop-top::before {
    content: '';
    position: absolute;
    top: -2px;
    left: 0;
    right: 0;
    height: 4px;
    background-color: #007bff;
    border-radius: 2px;
}

.ranking-item.drop-bottom::after {
    content: '';
    position: absolute;
    bottom: -2px;
    left: 0;
    right: 0;
    height: 4px;
    background-color: #007bff;
    border-radius: 2px;
}

.drag-handle {
    color: #999;
    font-size: 18px;
    cursor: grab;
    user-select: none;
    display: flex;
    align-items: center;
    justify-content: center;
    width: 24px;
    height: 24px;
}

.ranking-item:active .drag-handle {
    cursor: grabbing;
}

.nps-container {
    display: flex;
    gap: 4px;
    justify-content: space-between;
    margin-bottom: 0.5rem;
}

.score {
    background: none;
    border: 1px solid #ddd;
    color: #333;
    cursor: pointer;
    padding: 8px;
    border-radius: 4px;
    font-size: 14px;
    font-weight: 500;
    transition: all 0.2s ease;
    min-width: 44px;
    min-height: 44px;
    display: flex;
    align-items: center;
    justify-content: center;
    flex: 1;
}

.score:hover {
    background-color: #f0f0f0;
    border-color: #007bff;
}

.score.active {
    background-color: #007bff;
    color: white;
    border-color: #007bff;
}

.score:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.nps-labels {
    display: flex;
    justify-content: space-between;
    font-size: 12px;
    color: #666;
    margin-top: 0.5rem;
}

.nps-label-left,
.nps-label-right {
    font-style: italic;
}

.likert-table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 0.5rem;
}

.likert-table th,
.likert-table td {
    border: 1px solid #ddd;
    text-align: center;
    vertical-align: middle;
}

.likert-statement-header,
.likert-statement-cell {
    text-align: left;
    padding: 12px;
    background-color: #f8f9fa;
    font-weight: 600;
    min-width: 200px;
}

.likert-option-header {
    padding: 8px;
    background-color: #e9ecef;
    font-size: 14px;
    font-weight: 500;
    min-width: 80px;
}

.likert-option-cell {
    padding: 8px;
    background-color: white;
    width: 80px;
}

.likert-label {
    display: flex;
    justify-content: center;
    align-items: center;
    width: 100%;
    height: 44px;
    cursor: pointer;
    margin: 0;
}

.likert-label input[type="radio"] {
    width: 18px;
    height: 18px;
    cursor: pointer;
    margin: 0;
}

.likert-label input[type="radio"]:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.likert-option-cell:hover {
    background-color: #f0f0f0;
}

button[type="submit"] {
    background-color: #007bff;
    color: white;
    border: none;
    padding: 12px 24px;
    border-radius: 4px;
    font-size: 16px;
    cursor: pointer;
    transition: background-color 0.3s ease;
    min-width: 44px;
    min-height: 44px;
    align-self: center;
}

button[type="submit"]:hover {
    background-color: #0056b3;
}

button[type="submit"]:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

button[type="submit"]:active {
    background-color: #004085;
    transform: translateY(1px);
}

button[type="submit"]:disabled {
    background-color: #6c757d;
    cursor: not-allowed;
    transform: none;
}

.contents {
    position: fixed;
    top: 2rem;
    right: 2rem;
    width: 240px;
    max-height: calc(100vh - 4rem);
    overflow-y: auto;
    background-color: white;
    border: 1px solid #ddd;
    border-radius: 8px;
    padding: 1rem;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    z-index: 1000;
}

.contents-title {
    font-size: 1rem;
    font-weight: 600;
    color: #2c3e50;
    margin-bottom: 0.75rem;
    border-bottom: 1px solid #eee;
    padding-bottom: 0.5rem;
}

.contents-list {
    list-style: none;
    margin: 0;
    padding: 0;
}

.contents-item {
    margin-bottom: 0.25rem;
}

.contents-link {
    display: block;
    width: 100%;
    padding: 0.5rem 0.75rem;
    text-align: left;
    background: none;
    border: none;
    border-radius: 4px;
    font-size: 14px;
    color: #666;
    cursor: pointer;
    transition: all 0.2s ease;
    text-overflow: ellipsis;
    overflow: hidden;
    white-space: nowrap;
    min-height: 36px;
}

.contents-link:hover {
    background-color: #f0f0f0;
    color: #333;
}

.contents-link:focus-visible {
    outline: 2px solid #005fcc;
    outline-offset: 2px;
}

.contents-link:active {
    background-color: #e0e0e0;
}

@media (prefers-reduced-motion: reduce) {
    .contents .contents-link,
    .q {
        scroll-behavior: auto !important;
    }
    
    * {
        animation-duration: 0.01ms !important;
        animation-iteration-count: 1 !important;
        transition-duration: 0.01ms !important;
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
    <main>
        <h1>Contact Form</h1>
        <form action="submit" method="post">
            <button type="submit">Submit</button>
        </form>
    </main>
    <script type="module" src="index.js"></script>
</body>
</html>
```
  
  

```js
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
    const form = document.querySelector('form');
    const submitButton = document.querySelector('button[type="submit"]');
    const contents = new Contents();

    const question = new Question('sample empty question', 'sample-empty-question');
    form.prepend(question.root);
    contents.addQuestion('sample-empty-question', 'sample empty question');

    const singleSelectionQuestion = new SingleSelectionQuestion(
        'What is your favorite programming language?',
        'single1',
        ['JavaScript', 'Python', 'Java']
    );
    form.prepend(singleSelectionQuestion.root);
    contents.addQuestion('single1', 'What is your favorite programming language?');

    const multiSelectionQuestion = new MultiSelectionQuestion(
        'Which technologies do you use?',
        'multi1',
        ['React', 'Vue', 'Angular']
    );
    form.prepend(multiSelectionQuestion.root);
    contents.addQuestion('multi1', 'Which technologies do you use?');

    const openQuestion1 = new OpenQuestion(
        'What is your email address?',
        'open1',
        false
    );
    form.prepend(openQuestion1.root);
    contents.addQuestion('open1', 'What is your email address?');

    const openQuestion2 = new OpenQuestion(
        'Please describe your experience with web development',
        'open2',
        true
    );
    form.prepend(openQuestion2.root);
    contents.addQuestion('open2', 'Please describe your experience with web development');

    const rating1 = new RatingQuestion(
        'How would you rate our service quality?',
        'rating1'
    );
    form.prepend(rating1.root);
    contents.addQuestion('rating1', 'How would you rate our service quality?');

    const rating2 = new RatingQuestion(
        'Rate your overall satisfaction with our platform',
        'rating2',
        10
    );
    form.prepend(rating2.root);
    contents.addQuestion('rating2', 'Rate your overall satisfaction with our platform');

    const rankingQuestion = new RankingQuestion(
        'Rank your preferred communication methods',
        'ranking1',
        ['Email', 'Phone', 'Video Call']
    );
    form.prepend(rankingQuestion.root);
    contents.addQuestion('ranking1', 'Rank your preferred communication methods');

    const npsQuestion = new NpsQuestion(
        'How likely are you to recommend our service to a friend or colleague?',
        'nps1'
    );
    form.prepend(npsQuestion.root);
    contents.addQuestion('nps1', 'How likely are you to recommend our service to a friend or colleague?');

    const likertQuestion = new LikertQuestion(
        'Please rate your agreement with the following statements',
        'likert1',
        ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'],
        ['The interface is user-friendly', 'The features meet my needs', 'The performance is satisfactory']
    );
    form.prepend(likertQuestion.root);
    contents.addQuestion('likert1', 'Please rate your agreement with the following statements');

    form.addEventListener('submit', (event) => {
        event.preventDefault();
        
        submitButton.textContent = 'Submitting...';
        submitButton.disabled = true;
        
        setTimeout(() => {
            submitButton.textContent = 'Submit';
            submitButton.disabled = false;
            console.log('Form submitted successfully');
        }, 2000);
    });

    submitButton.addEventListener('click', () => {
        console.log('Submit button clicked');
    });
});
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/form@0.0.1 test
> npx @web-bench/test-util 9
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec 
Running 40 tests using 9 workers
  1) [chromium] › test/task-9.spec.js:34:1 › click .contents-item ──────────────────────────────────
    Error: expect(locator).toBeInViewport() failed
    Locator:  locator('.q').last()
    Expected: in viewport
    Received: viewport ratio 0
    Timeout:  5000ms
    Call log:
      - Expect "toBeInViewport" with timeout 5000ms
      - waiting for locator('.q').last()
        9 × locator resolved to <fieldset class="q" tabindex="-1" id="sample-empty-question">…</fieldset>
          - unexpected value "viewport ratio 0"
      35 |   // await expect(page.locator('.q').last()).not.toBeInViewport()
      36 |   await page.locator('.contents .contents-item').last().click()
    > 37 |   await expect(page.locator('.q').last()).toBeInViewport()
         |                                           ^
      38 |   
      39 |   await page.locator('.contents .contents-item').first().click()
      40 |   await expect(page.locator('.q').first()).toBeInViewport()
        at ./task-9.spec.js:37:43
    Error Context: test-results/task-9-click-contents-item-chromium/error-context.md
  1 failed
    [chromium] › test/task-9.spec.js:34:1 › click .contents-item ───────────────────────────────────
  39 passed (7.5s)


			  
			  
