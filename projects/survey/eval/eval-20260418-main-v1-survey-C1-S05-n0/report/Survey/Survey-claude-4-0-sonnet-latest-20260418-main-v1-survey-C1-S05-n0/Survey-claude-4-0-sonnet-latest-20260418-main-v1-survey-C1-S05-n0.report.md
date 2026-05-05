
	  
# Evaluation Report for Survey
  
* Model: claude-4-0-sonnet-latest


* Tasks: 20
  
* Exported: 2026/04/19 05:16:07
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 35% |
|pass@2 | 70% |
|error@1 | 25% |
|inputTokens|158323|
|outputTokens|95862|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|init|✅ |- | 798 | 562 |
|task-1|✅ |- | 1338 | 397 |
|task-2|✅ |- | 1652 | 339 |
|task-3|✅ |- | 1855 | 410 |
|task-4|✅ |- | 2075 | 718 |
|task-5|✅ |- | 2422 | 317 |
|task-6|✅ |- | 2789 | 2269 |
|task-7|✅ |- | 4075 | 2773 |
|task-8|❌ |✅ | 11984 | 8819 |
|task-9|❌ |✅ | 15267 | 10527 |
|task-10|❌ |✅ | 17771 | 13832 |
|task-11|✅ |- | 10149 | 4527 |
|task-12|✅ |- | 11378 | 5766 |
|task-13|❌ |✅ | 27515 | 14128 |
|task-14|✅ |- | 13564 | 6300 |
|task-15|❌ |❌ | 34489 | 24740 |

  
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

        
    
*Request (798 inputTokens):*
        
```json
{
  "files": {},
  "type": "init",
  "task": "Generate 2 pages with HTML/CSS/JS (ES module) files. 'design.js' and 'design.css' are used by 'design.html' containing an empty form. 'preview.js' and 'preview.css' are used by 'preview.html' containing a form (action 'submit') with a submit button. Do not add more elements to the forms.\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: design.css,design.html,design.js,preview.css,preview.html,preview.js"
}
```
        
        
*Response (562 outputTokens):*


```html
design.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Design</title>
    <link rel="stylesheet" href="design.css">
</head>
<body>
    <form></form>
    <script type="module" src="design.js"></script>
</body>
</html>
```
  
  

```css
design.css
body {
    margin: 0;
    padding: 20px;
    font-family: Arial, sans-serif;
}

form {
    max-width: 400px;
    margin: 0 auto;
    padding: 20px;
    border: 1px solid #ccc;
    border-radius: 5px;
}
```
  
  

```js
design.js
console.log('Design page loaded');
```
  
  

```html
preview.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Preview</title>
    <link rel="stylesheet" href="preview.css">
</head>
<body>
    <form action="submit">
        <button type="submit">Submit</button>
    </form>
    <script type="module" src="preview.js"></script>
</body>
</html>
```
  
  

```css
preview.css
body {
    margin: 0;
    padding: 20px;
    font-family: Arial, sans-serif;
}

form {
    max-width: 400px;
    margin: 0 auto;
    padding: 20px;
    border: 1px solid #ccc;
    border-radius: 5px;
}

button {
    padding: 10px 20px;
    background-color: #007bff;
    color: white;
    border: none;
    border-radius: 3px;
    cursor: pointer;
}

button:hover {
    background-color: #0056b3;
}
```
  
  

```js
preview.js
console.log('Preview page loaded');
```
  
  





			  
			  

### task-1
				
#### 1st Attempt ✅
        
*Description:*
JS class Question constructor params are: title (string), name (string), preview (boolean, default false), and has a member 'root'. 'Question.root' is a fieldset (class 'q', id is param 'name',) containing a title legend (class 'q-title') and a body container (class 'q-body'). Save codes as es-module file 'common/Question.js'. Add a button 'Add Question' (class 'add-question') in 'design.js', and click it to create a Question (random title and unique name) whose root is prepended to the form.
        

*Screenshot:*
![screenshot-task-1-0](./task-1-1.png)

        
    
*Request (1338 inputTokens):*
        
```json
{
  "files": {
    "design.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "console.log('Design page loaded');",
    "preview.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}\n\nbutton {\n    padding: 10px 20px;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 3px;\n    cursor: pointer;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "console.log('Preview page loaded');"
  },
  "type": "normal",
  "task": "JS class Question constructor params are: title (string), name (string), preview (boolean, default false), and has a member 'root'. 'Question.root' is a fieldset (class 'q', id is param 'name',) containing a title legend (class 'q-title') and a body container (class 'q-body'). Save codes as es-module file 'common/Question.js'. Add a button 'Add Question' (class 'add-question') in 'design.js', and click it to create a Question (random title and unique name) whose root is prepended to the form."
}
```
        
        
*Response (397 outputTokens):*


```js
common/Question.js
export class Question {
    constructor(title, name, preview = false) {
        this.title = title;
        this.name = name;
        this.preview = preview;
        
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
  
  

```js
design.js
import { Question } from './common/Question.js';

console.log('Design page loaded');

const form = document.querySelector('form');

const addButton = document.createElement('button');
addButton.textContent = 'Add Question';
addButton.className = 'add-question';
addButton.type = 'button';

addButton.addEventListener('click', () => {
    const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];
    const randomTitle = titles[Math.floor(Math.random() * titles.length)];
    const uniqueName = 'question-' + Date.now();
    
    const question = new Question(randomTitle, uniqueName);
    form.prepend(question.root);
});

form.appendChild(addButton);
```
  
  





			  
			  

### task-2
				
#### 1st Attempt ✅
        
*Description:*
In design page, a Question title is clicked to edit (contenteditable=true) in place. In preview page, title can not be edited. Append 'Question.root' with a config panel (class 'q-config') containing a button (class 'q-remove') clicked to remove the question from the form. Config panel should be hidden in preview page.
        

*Screenshot:*
![screenshot-task-2-0](./task-2-1.png)

        
    
*Request (1652 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n        \n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        this.root.appendChild(legend);\n        this.root.appendChild(body);\n    }\n}",
    "design.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { Question } from './common/Question.js';\n\nconsole.log('Design page loaded');\n\nconst form = document.querySelector('form');\n\nconst addButton = document.createElement('button');\naddButton.textContent = 'Add Question';\naddButton.className = 'add-question';\naddButton.type = 'button';\n\naddButton.addEventListener('click', () => {\n    const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];\n    const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n    const uniqueName = 'question-' + Date.now();\n    \n    const question = new Question(randomTitle, uniqueName);\n    form.prepend(question.root);\n});\n\nform.appendChild(addButton);",
    "preview.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}\n\nbutton {\n    padding: 10px 20px;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 3px;\n    cursor: pointer;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "console.log('Preview page loaded');"
  },
  "type": "normal",
  "task": "In design page, a Question title is clicked to edit (contenteditable=true) in place. In preview page, title can not be edited. Append 'Question.root' with a config panel (class 'q-config') containing a button (class 'q-remove') clicked to remove the question from the form. Config panel should be hidden in preview page."
}
```
        
        
*Response (339 outputTokens):*


```js
common/Question.js
export class Question {
    constructor(title, name, preview = false) {
        this.title = title;
        this.name = name;
        this.preview = preview;
        
        this.root = document.createElement('fieldset');
        this.root.className = 'q';
        this.root.id = name;
        
        const legend = document.createElement('legend');
        legend.className = 'q-title';
        legend.textContent = title;
        
        if (!preview) {
            legend.contentEditable = true;
        }
        
        const body = document.createElement('div');
        body.className = 'q-body';
        
        const config = document.createElement('div');
        config.className = 'q-config';
        if (preview) {
            config.style.display = 'none';
        }
        
        const removeButton = document.createElement('button');
        removeButton.className = 'q-remove';
        removeButton.textContent = 'Remove';
        removeButton.type = 'button';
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

        
    
*Request (1855 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n        \n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        \n        if (!preview) {\n            legend.contentEditable = true;\n        }\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        const config = document.createElement('div');\n        config.className = 'q-config';\n        if (preview) {\n            config.style.display = 'none';\n        }\n        \n        const removeButton = document.createElement('button');\n        removeButton.className = 'q-remove';\n        removeButton.textContent = 'Remove';\n        removeButton.type = 'button';\n        removeButton.addEventListener('click', () => {\n            this.root.remove();\n        });\n        \n        config.appendChild(removeButton);\n        \n        this.root.appendChild(legend);\n        this.root.appendChild(body);\n        this.root.appendChild(config);\n    }\n}",
    "design.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { Question } from './common/Question.js';\n\nconsole.log('Design page loaded');\n\nconst form = document.querySelector('form');\n\nconst addButton = document.createElement('button');\naddButton.textContent = 'Add Question';\naddButton.className = 'add-question';\naddButton.type = 'button';\n\naddButton.addEventListener('click', () => {\n    const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];\n    const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n    const uniqueName = 'question-' + Date.now();\n    \n    const question = new Question(randomTitle, uniqueName);\n    form.prepend(question.root);\n});\n\nform.appendChild(addButton);",
    "preview.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}\n\nbutton {\n    padding: 10px 20px;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 3px;\n    cursor: pointer;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "console.log('Preview page loaded');"
  },
  "type": "normal",
  "task": "Class SurveyDesign constructor params are: formSelector (string), title (string). Method 'prependQuestion(question)' and 'appendQuestion(question)' are used to prepend/append a 'question.root' to the form (got by param 'formSelector'). Save codes to 'common/SurveyDesign.js' imported by 'design.js'. Move '.add-question' button codes to 'common/SurveyDesign.js' which should import './Question.js'."
}
```
        
        
*Response (410 outputTokens):*


```js
common/SurveyDesign.js
import { Question } from './Question.js';

export class SurveyDesign {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.addButton = document.createElement('button');
        this.addButton.textContent = 'Add Question';
        this.addButton.className = 'add-question';
        this.addButton.type = 'button';
        
        this.addButton.addEventListener('click', () => {
            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'question-' + Date.now();
            
            const question = new Question(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.form.appendChild(this.addButton);
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.addButton);
    }
}
```
  
  

```js
design.js
import { SurveyDesign } from './common/SurveyDesign.js';

console.log('Design page loaded');

const surveyDesign = new SurveyDesign('form', 'Survey Design');
```
  
  





			  
			  

### task-4
				
#### 1st Attempt ✅
        
*Description:*
Add 'Save' button (class 'save') and 'Preview' button (class 'preview') in 'common/SurveyDesign.js'. Click 'Save' button to save Survey data to 'localStorage.data'. Survey data format is like `{title:'survey title', questions:[{className:'Question', title:'title 1', name:'question1'}, {className:'Question', title:'title2', name:'question2'}]}`. Each type of question's JSON data should contain all properties from constructor params and configs. Click 'Preview' button to save Survey data and open preview page in new window. Save codes to 'common/SurveyDesign.js'.
        

*Screenshot:*
![screenshot-task-4-0](./task-4-1.png)

        
    
*Request (2075 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n        \n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        \n        if (!preview) {\n            legend.contentEditable = true;\n        }\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        const config = document.createElement('div');\n        config.className = 'q-config';\n        if (preview) {\n            config.style.display = 'none';\n        }\n        \n        const removeButton = document.createElement('button');\n        removeButton.className = 'q-remove';\n        removeButton.textContent = 'Remove';\n        removeButton.type = 'button';\n        removeButton.addEventListener('click', () => {\n            this.root.remove();\n        });\n        \n        config.appendChild(removeButton);\n        \n        this.root.appendChild(legend);\n        this.root.appendChild(body);\n        this.root.appendChild(config);\n    }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\n\nexport class SurveyDesign {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.addButton = document.createElement('button');\n        this.addButton.textContent = 'Add Question';\n        this.addButton.className = 'add-question';\n        this.addButton.type = 'button';\n        \n        this.addButton.addEventListener('click', () => {\n            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'question-' + Date.now();\n            \n            const question = new Question(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.form.appendChild(this.addButton);\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.addButton);\n    }\n}",
    "design.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\nconsole.log('Design page loaded');\n\nconst surveyDesign = new SurveyDesign('form', 'Survey Design');",
    "preview.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}\n\nbutton {\n    padding: 10px 20px;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 3px;\n    cursor: pointer;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "console.log('Preview page loaded');"
  },
  "type": "normal",
  "task": "Add 'Save' button (class 'save') and 'Preview' button (class 'preview') in 'common/SurveyDesign.js'. Click 'Save' button to save Survey data to 'localStorage.data'. Survey data format is like `{title:'survey title', questions:[{className:'Question', title:'title 1', name:'question1'}, {className:'Question', title:'title2', name:'question2'}]}`. Each type of question's JSON data should contain all properties from constructor params and configs. Click 'Preview' button to save Survey data and open preview page in new window. Save codes to 'common/SurveyDesign.js'."
}
```
        
        
*Response (718 outputTokens):*


```js
common/SurveyDesign.js
import { Question } from './Question.js';

export class SurveyDesign {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.addButton = document.createElement('button');
        this.addButton.textContent = 'Add Question';
        this.addButton.className = 'add-question';
        this.addButton.type = 'button';
        
        this.addButton.addEventListener('click', () => {
            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'question-' + Date.now();
            
            const question = new Question(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.saveButton = document.createElement('button');
        this.saveButton.textContent = 'Save';
        this.saveButton.className = 'save';
        this.saveButton.type = 'button';
        
        this.saveButton.addEventListener('click', () => {
            this.saveSurveyData();
        });
        
        this.previewButton = document.createElement('button');
        this.previewButton.textContent = 'Preview';
        this.previewButton.className = 'preview';
        this.previewButton.type = 'button';
        
        this.previewButton.addEventListener('click', () => {
            this.saveSurveyData();
            window.open('preview.html', '_blank');
        });
        
        this.form.appendChild(this.addButton);
        this.form.appendChild(this.saveButton);
        this.form.appendChild(this.previewButton);
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.addButton);
    }
    
    saveSurveyData() {
        const questions = [];
        const questionElements = this.form.querySelectorAll('.q');
        
        questionElements.forEach(questionEl => {
            const title = questionEl.querySelector('.q-title').textContent;
            const name = questionEl.id;
            
            questions.push({
                className: 'Question',
                title: title,
                name: name
            });
        });
        
        const surveyData = {
            title: this.title,
            questions: questions
        };
        
        localStorage.setItem('data', JSON.stringify(surveyData));
    }
}
```
  
  





			  
			  

### task-5
				
#### 1st Attempt ✅
        
*Description:*
Class SurveyPreview (file 'common/SurveyPreview.js', used by 'preview.js') constructor params are: formSelector (string), title (string). Method 'prependQuestion(question)' and 'appendQuestion(question)' are used to prepend/append a 'question.root' to the form (got by param 'formSelector'). Create a SurveyPreview instance with data parsed from 'localStorage.data' and all questions should use preview mode in which config panel should be hidden and question can not be editable.
        

*Screenshot:*
![screenshot-task-5-0](./task-5-1.png)

        
    
*Request (2422 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n        \n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        \n        if (!preview) {\n            legend.contentEditable = true;\n        }\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        const config = document.createElement('div');\n        config.className = 'q-config';\n        if (preview) {\n            config.style.display = 'none';\n        }\n        \n        const removeButton = document.createElement('button');\n        removeButton.className = 'q-remove';\n        removeButton.textContent = 'Remove';\n        removeButton.type = 'button';\n        removeButton.addEventListener('click', () => {\n            this.root.remove();\n        });\n        \n        config.appendChild(removeButton);\n        \n        this.root.appendChild(legend);\n        this.root.appendChild(body);\n        this.root.appendChild(config);\n    }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\n\nexport class SurveyDesign {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.addButton = document.createElement('button');\n        this.addButton.textContent = 'Add Question';\n        this.addButton.className = 'add-question';\n        this.addButton.type = 'button';\n        \n        this.addButton.addEventListener('click', () => {\n            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'question-' + Date.now();\n            \n            const question = new Question(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.saveButton = document.createElement('button');\n        this.saveButton.textContent = 'Save';\n        this.saveButton.className = 'save';\n        this.saveButton.type = 'button';\n        \n        this.saveButton.addEventListener('click', () => {\n            this.saveSurveyData();\n        });\n        \n        this.previewButton = document.createElement('button');\n        this.previewButton.textContent = 'Preview';\n        this.previewButton.className = 'preview';\n        this.previewButton.type = 'button';\n        \n        this.previewButton.addEventListener('click', () => {\n            this.saveSurveyData();\n            window.open('preview.html', '_blank');\n        });\n        \n        this.form.appendChild(this.addButton);\n        this.form.appendChild(this.saveButton);\n        this.form.appendChild(this.previewButton);\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.addButton);\n    }\n    \n    saveSurveyData() {\n        const questions = [];\n        const questionElements = this.form.querySelectorAll('.q');\n        \n        questionElements.forEach(questionEl => {\n            const title = questionEl.querySelector('.q-title').textContent;\n            const name = questionEl.id;\n            \n            questions.push({\n                className: 'Question',\n                title: title,\n                name: name\n            });\n        });\n        \n        const surveyData = {\n            title: this.title,\n            questions: questions\n        };\n        \n        localStorage.setItem('data', JSON.stringify(surveyData));\n    }\n}",
    "design.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\nconsole.log('Design page loaded');\n\nconst surveyDesign = new SurveyDesign('form', 'Survey Design');",
    "preview.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}\n\nbutton {\n    padding: 10px 20px;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 3px;\n    cursor: pointer;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "console.log('Preview page loaded');"
  },
  "type": "normal",
  "task": "Class SurveyPreview (file 'common/SurveyPreview.js', used by 'preview.js') constructor params are: formSelector (string), title (string). Method 'prependQuestion(question)' and 'appendQuestion(question)' are used to prepend/append a 'question.root' to the form (got by param 'formSelector'). Create a SurveyPreview instance with data parsed from 'localStorage.data' and all questions should use preview mode in which config panel should be hidden and question can not be editable."
}
```
        
        
*Response (317 outputTokens):*


```js
common/SurveyPreview.js
import { Question } from './Question.js';

export class SurveyPreview {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.loadSurveyData();
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.form.lastElementChild);
    }
    
    loadSurveyData() {
        const data = localStorage.getItem('data');
        if (data) {
            const surveyData = JSON.parse(data);
            
            surveyData.questions.forEach(questionData => {
                const question = new Question(questionData.title, questionData.name, true);
                this.appendQuestion(question);
            });
        }
    }
}
```
  
  

```js
preview.js
import { SurveyPreview } from './common/SurveyPreview.js';

console.log('Preview page loaded');

const surveyPreview = new SurveyPreview('form', 'Survey Preview');
```
  
  





			  
			  

### task-6
				
#### 1st Attempt ✅
        
*Description:*
Class SingleSelectionQuestion (file 'common/SingleSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), options (string array). Use radio as selection control whose value is the options index. Options are rendered in '.q-body'. Add a button (class 'add-single') in 'common/SurveyDesign.js', and click it to create a SingleSelectionQuestion (random title, unique name, 3 random options) whose root is prepended to the form. Click config panel button (class 'add-option') to add an option. In design page each option row (class 'option') in '.q-body', user can click button (class 'remove-option') to remove an option, click option text (class 'option-text') to edit it (contenteditable=true) in place.
        

*Screenshot:*
![screenshot-task-6-0](./task-6-1.png)

        
    
*Request (2789 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n        \n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        \n        if (!preview) {\n            legend.contentEditable = true;\n        }\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        const config = document.createElement('div');\n        config.className = 'q-config';\n        if (preview) {\n            config.style.display = 'none';\n        }\n        \n        const removeButton = document.createElement('button');\n        removeButton.className = 'q-remove';\n        removeButton.textContent = 'Remove';\n        removeButton.type = 'button';\n        removeButton.addEventListener('click', () => {\n            this.root.remove();\n        });\n        \n        config.appendChild(removeButton);\n        \n        this.root.appendChild(legend);\n        this.root.appendChild(body);\n        this.root.appendChild(config);\n    }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\n\nexport class SurveyDesign {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.addButton = document.createElement('button');\n        this.addButton.textContent = 'Add Question';\n        this.addButton.className = 'add-question';\n        this.addButton.type = 'button';\n        \n        this.addButton.addEventListener('click', () => {\n            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'question-' + Date.now();\n            \n            const question = new Question(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.saveButton = document.createElement('button');\n        this.saveButton.textContent = 'Save';\n        this.saveButton.className = 'save';\n        this.saveButton.type = 'button';\n        \n        this.saveButton.addEventListener('click', () => {\n            this.saveSurveyData();\n        });\n        \n        this.previewButton = document.createElement('button');\n        this.previewButton.textContent = 'Preview';\n        this.previewButton.className = 'preview';\n        this.previewButton.type = 'button';\n        \n        this.previewButton.addEventListener('click', () => {\n            this.saveSurveyData();\n            window.open('preview.html', '_blank');\n        });\n        \n        this.form.appendChild(this.addButton);\n        this.form.appendChild(this.saveButton);\n        this.form.appendChild(this.previewButton);\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.addButton);\n    }\n    \n    saveSurveyData() {\n        const questions = [];\n        const questionElements = this.form.querySelectorAll('.q');\n        \n        questionElements.forEach(questionEl => {\n            const title = questionEl.querySelector('.q-title').textContent;\n            const name = questionEl.id;\n            \n            questions.push({\n                className: 'Question',\n                title: title,\n                name: name\n            });\n        });\n        \n        const surveyData = {\n            title: this.title,\n            questions: questions\n        };\n        \n        localStorage.setItem('data', JSON.stringify(surveyData));\n    }\n}",
    "common/SurveyPreview.js": "import { Question } from './Question.js';\n\nexport class SurveyPreview {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.loadSurveyData();\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.form.lastElementChild);\n    }\n    \n    loadSurveyData() {\n        const data = localStorage.getItem('data');\n        if (data) {\n            const surveyData = JSON.parse(data);\n            \n            surveyData.questions.forEach(questionData => {\n                const question = new Question(questionData.title, questionData.name, true);\n                this.appendQuestion(question);\n            });\n        }\n    }\n}",
    "design.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\nconsole.log('Design page loaded');\n\nconst surveyDesign = new SurveyDesign('form', 'Survey Design');",
    "preview.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}\n\nbutton {\n    padding: 10px 20px;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 3px;\n    cursor: pointer;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "import { SurveyPreview } from './common/SurveyPreview.js';\n\nconsole.log('Preview page loaded');\n\nconst surveyPreview = new SurveyPreview('form', 'Survey Preview');"
  },
  "type": "normal",
  "task": "Class SingleSelectionQuestion (file 'common/SingleSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), options (string array). Use radio as selection control whose value is the options index. Options are rendered in '.q-body'. Add a button (class 'add-single') in 'common/SurveyDesign.js', and click it to create a SingleSelectionQuestion (random title, unique name, 3 random options) whose root is prepended to the form. Click config panel button (class 'add-option') to add an option. In design page each option row (class 'option') in '.q-body', user can click button (class 'remove-option') to remove an option, click option text (class 'option-text') to edit it (contenteditable=true) in place."
}
```
        
        
*Response (2269 outputTokens):*


```js
common/SingleSelectionQuestion.js
import { Question } from './Question.js';

export class SingleSelectionQuestion extends Question {
    constructor(title, name, preview = false, options = []) {
        super(title, name, preview);
        this.options = options;
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const addOptionButton = document.createElement('button');
            addOptionButton.className = 'add-option';
            addOptionButton.textContent = 'Add Option';
            addOptionButton.type = 'button';
            addOptionButton.addEventListener('click', () => {
                this.addOption('New Option');
            });
            
            const config = this.root.querySelector('.q-config');
            config.insertBefore(addOptionButton, config.firstChild);
        }
        
        this.renderOptions();
    }
    
    addOption(text) {
        this.options.push(text);
        this.renderOptions();
    }
    
    removeOption(index) {
        this.options.splice(index, 1);
        this.renderOptions();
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
            radio.id = `${this.name}-${index}`;
            
            const label = document.createElement('label');
            label.htmlFor = `${this.name}-${index}`;
            
            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = option;
            
            if (!this.preview) {
                optionText.contentEditable = true;
                optionText.addEventListener('blur', () => {
                    this.options[index] = optionText.textContent;
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-option';
                removeButton.textContent = 'Remove';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeOption(index);
                });
                
                label.appendChild(radio);
                label.appendChild(optionText);
                optionRow.appendChild(label);
                optionRow.appendChild(removeButton);
            } else {
                label.appendChild(radio);
                label.appendChild(optionText);
                optionRow.appendChild(label);
            }
            
            body.appendChild(optionRow);
        });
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
        
        this.addButton = document.createElement('button');
        this.addButton.textContent = 'Add Question';
        this.addButton.className = 'add-question';
        this.addButton.type = 'button';
        
        this.addButton.addEventListener('click', () => {
            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'question-' + Date.now();
            
            const question = new Question(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addSingleButton = document.createElement('button');
        this.addSingleButton.textContent = 'Add Single Selection';
        this.addSingleButton.className = 'add-single';
        this.addSingleButton.type = 'button';
        
        this.addSingleButton.addEventListener('click', () => {
            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Yes', 'No', 'Maybe'],
                ['Apple', 'Orange', 'Banana', 'Grape']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'single-' + Date.now();
            
            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.saveButton = document.createElement('button');
        this.saveButton.textContent = 'Save';
        this.saveButton.className = 'save';
        this.saveButton.type = 'button';
        
        this.saveButton.addEventListener('click', () => {
            this.saveSurveyData();
        });
        
        this.previewButton = document.createElement('button');
        this.previewButton.textContent = 'Preview';
        this.previewButton.className = 'preview';
        this.previewButton.type = 'button';
        
        this.previewButton.addEventListener('click', () => {
            this.saveSurveyData();
            window.open('preview.html', '_blank');
        });
        
        this.form.appendChild(this.addButton);
        this.form.appendChild(this.addSingleButton);
        this.form.appendChild(this.saveButton);
        this.form.appendChild(this.previewButton);
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.addButton);
    }
    
    saveSurveyData() {
        const questions = [];
        const questionElements = this.form.querySelectorAll('.q');
        
        questionElements.forEach(questionEl => {
            const title = questionEl.querySelector('.q-title').textContent;
            const name = questionEl.id;
            const className = questionEl.querySelector('.option') ? 'SingleSelectionQuestion' : 'Question';
            
            const questionData = {
                className: className,
                title: title,
                name: name
            };
            
            if (className === 'SingleSelectionQuestion') {
                const options = [];
                const optionElements = questionEl.querySelectorAll('.option-text');
                optionElements.forEach(optionEl => {
                    options.push(optionEl.textContent);
                });
                questionData.options = options;
            }
            
            questions.push(questionData);
        });
        
        const surveyData = {
            title: this.title,
            questions: questions
        };
        
        localStorage.setItem('data', JSON.stringify(surveyData));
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
        
        this.loadSurveyData();
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.form.lastElementChild);
    }
    
    loadSurveyData() {
        const data = localStorage.getItem('data');
        if (data) {
            const surveyData = JSON.parse(data);
            
            surveyData.questions.forEach(questionData => {
                let question;
                if (questionData.className === 'SingleSelectionQuestion') {
                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else {
                    question = new Question(questionData.title, questionData.name, true);
                }
                this.appendQuestion(question);
            });
        }
    }
}
```
  
  





			  
			  

### task-7
				
#### 1st Attempt ✅
        
*Description:*
Class MultiSelectionQuestion (file 'common/MultiSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), options (string array). Use checkbox as selection control whose value is the options index.  Options are rendered in '.q-body'. Add a button (class 'add-multi') in 'common/SurveyDesign.js', and click it to create a MultiSelectionQuestion (random title, unique name, 3 random options) whose root is prepended to the form. Click config panel button (class 'add-option') to add an option. In design page each option row (class 'option') in '.q-body', user can click button (class 'remove-option') to remove an option, click option text (class 'option-text') to edit it in place.
        

*Screenshot:*
![screenshot-task-7-0](./task-7-1.png)

        
    
*Request (4075 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n        \n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        \n        if (!preview) {\n            legend.contentEditable = true;\n        }\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        const config = document.createElement('div');\n        config.className = 'q-config';\n        if (preview) {\n            config.style.display = 'none';\n        }\n        \n        const removeButton = document.createElement('button');\n        removeButton.className = 'q-remove';\n        removeButton.textContent = 'Remove';\n        removeButton.type = 'button';\n        removeButton.addEventListener('click', () => {\n            this.root.remove();\n        });\n        \n        config.appendChild(removeButton);\n        \n        this.root.appendChild(legend);\n        this.root.appendChild(body);\n        this.root.appendChild(config);\n    }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.value = index;\n            radio.id = `${this.name}-${index}`;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\n\nexport class SurveyDesign {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.addButton = document.createElement('button');\n        this.addButton.textContent = 'Add Question';\n        this.addButton.className = 'add-question';\n        this.addButton.type = 'button';\n        \n        this.addButton.addEventListener('click', () => {\n            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'question-' + Date.now();\n            \n            const question = new Question(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addSingleButton = document.createElement('button');\n        this.addSingleButton.textContent = 'Add Single Selection';\n        this.addSingleButton.className = 'add-single';\n        this.addSingleButton.type = 'button';\n        \n        this.addSingleButton.addEventListener('click', () => {\n            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Yes', 'No', 'Maybe'],\n                ['Apple', 'Orange', 'Banana', 'Grape']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'single-' + Date.now();\n            \n            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.saveButton = document.createElement('button');\n        this.saveButton.textContent = 'Save';\n        this.saveButton.className = 'save';\n        this.saveButton.type = 'button';\n        \n        this.saveButton.addEventListener('click', () => {\n            this.saveSurveyData();\n        });\n        \n        this.previewButton = document.createElement('button');\n        this.previewButton.textContent = 'Preview';\n        this.previewButton.className = 'preview';\n        this.previewButton.type = 'button';\n        \n        this.previewButton.addEventListener('click', () => {\n            this.saveSurveyData();\n            window.open('preview.html', '_blank');\n        });\n        \n        this.form.appendChild(this.addButton);\n        this.form.appendChild(this.addSingleButton);\n        this.form.appendChild(this.saveButton);\n        this.form.appendChild(this.previewButton);\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.addButton);\n    }\n    \n    saveSurveyData() {\n        const questions = [];\n        const questionElements = this.form.querySelectorAll('.q');\n        \n        questionElements.forEach(questionEl => {\n            const title = questionEl.querySelector('.q-title').textContent;\n            const name = questionEl.id;\n            const className = questionEl.querySelector('.option') ? 'SingleSelectionQuestion' : 'Question';\n            \n            const questionData = {\n                className: className,\n                title: title,\n                name: name\n            };\n            \n            if (className === 'SingleSelectionQuestion') {\n                const options = [];\n                const optionElements = questionEl.querySelectorAll('.option-text');\n                optionElements.forEach(optionEl => {\n                    options.push(optionEl.textContent);\n                });\n                questionData.options = options;\n            }\n            \n            questions.push(questionData);\n        });\n        \n        const surveyData = {\n            title: this.title,\n            questions: questions\n        };\n        \n        localStorage.setItem('data', JSON.stringify(surveyData));\n    }\n}",
    "common/SurveyPreview.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\n\nexport class SurveyPreview {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.loadSurveyData();\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.form.lastElementChild);\n    }\n    \n    loadSurveyData() {\n        const data = localStorage.getItem('data');\n        if (data) {\n            const surveyData = JSON.parse(data);\n            \n            surveyData.questions.forEach(questionData => {\n                let question;\n                if (questionData.className === 'SingleSelectionQuestion') {\n                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else {\n                    question = new Question(questionData.title, questionData.name, true);\n                }\n                this.appendQuestion(question);\n            });\n        }\n    }\n}",
    "design.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\nconsole.log('Design page loaded');\n\nconst surveyDesign = new SurveyDesign('form', 'Survey Design');",
    "preview.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}\n\nbutton {\n    padding: 10px 20px;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 3px;\n    cursor: pointer;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "import { SurveyPreview } from './common/SurveyPreview.js';\n\nconsole.log('Preview page loaded');\n\nconst surveyPreview = new SurveyPreview('form', 'Survey Preview');"
  },
  "type": "normal",
  "task": "Class MultiSelectionQuestion (file 'common/MultiSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), options (string array). Use checkbox as selection control whose value is the options index.  Options are rendered in '.q-body'. Add a button (class 'add-multi') in 'common/SurveyDesign.js', and click it to create a MultiSelectionQuestion (random title, unique name, 3 random options) whose root is prepended to the form. Click config panel button (class 'add-option') to add an option. In design page each option row (class 'option') in '.q-body', user can click button (class 'remove-option') to remove an option, click option text (class 'option-text') to edit it in place."
}
```
        
        
*Response (2773 outputTokens):*


```js
common/MultiSelectionQuestion.js
import { Question } from './Question.js';

export class MultiSelectionQuestion extends Question {
    constructor(title, name, preview = false, options = []) {
        super(title, name, preview);
        this.options = options;
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const addOptionButton = document.createElement('button');
            addOptionButton.className = 'add-option';
            addOptionButton.textContent = 'Add Option';
            addOptionButton.type = 'button';
            addOptionButton.addEventListener('click', () => {
                this.addOption('New Option');
            });
            
            const config = this.root.querySelector('.q-config');
            config.insertBefore(addOptionButton, config.firstChild);
        }
        
        this.renderOptions();
    }
    
    addOption(text) {
        this.options.push(text);
        this.renderOptions();
    }
    
    removeOption(index) {
        this.options.splice(index, 1);
        this.renderOptions();
    }
    
    renderOptions() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';
        
        this.options.forEach((option, index) => {
            const optionRow = document.createElement('div');
            optionRow.className = 'option';
            
            const checkbox = document.createElement('input');
            checkbox.type = 'checkbox';
            checkbox.name = this.name;
            checkbox.value = index;
            checkbox.id = `${this.name}-${index}`;
            
            const label = document.createElement('label');
            label.htmlFor = `${this.name}-${index}`;
            
            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = option;
            
            if (!this.preview) {
                optionText.contentEditable = true;
                optionText.addEventListener('blur', () => {
                    this.options[index] = optionText.textContent;
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-option';
                removeButton.textContent = 'Remove';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeOption(index);
                });
                
                label.appendChild(checkbox);
                label.appendChild(optionText);
                optionRow.appendChild(label);
                optionRow.appendChild(removeButton);
            } else {
                label.appendChild(checkbox);
                label.appendChild(optionText);
                optionRow.appendChild(label);
            }
            
            body.appendChild(optionRow);
        });
    }
}
```
  
  

```js
common/SurveyDesign.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';

export class SurveyDesign {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.addButton = document.createElement('button');
        this.addButton.textContent = 'Add Question';
        this.addButton.className = 'add-question';
        this.addButton.type = 'button';
        
        this.addButton.addEventListener('click', () => {
            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'question-' + Date.now();
            
            const question = new Question(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addSingleButton = document.createElement('button');
        this.addSingleButton.textContent = 'Add Single Selection';
        this.addSingleButton.className = 'add-single';
        this.addSingleButton.type = 'button';
        
        this.addSingleButton.addEventListener('click', () => {
            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Yes', 'No', 'Maybe'],
                ['Apple', 'Orange', 'Banana', 'Grape']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'single-' + Date.now();
            
            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addMultiButton = document.createElement('button');
        this.addMultiButton.textContent = 'Add Multi Selection';
        this.addMultiButton.className = 'add-multi';
        this.addMultiButton.type = 'button';
        
        this.addMultiButton.addEventListener('click', () => {
            const titles = ['Which colors do you like?', 'What sizes do you prefer?', 'How did you hear about us?', 'What features do you want?', 'Which topics interest you?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],
                ['Sports', 'Music', 'Movies', 'Books', 'Travel']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'multi-' + Date.now();
            
            const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.saveButton = document.createElement('button');
        this.saveButton.textContent = 'Save';
        this.saveButton.className = 'save';
        this.saveButton.type = 'button';
        
        this.saveButton.addEventListener('click', () => {
            this.saveSurveyData();
        });
        
        this.previewButton = document.createElement('button');
        this.previewButton.textContent = 'Preview';
        this.previewButton.className = 'preview';
        this.previewButton.type = 'button';
        
        this.previewButton.addEventListener('click', () => {
            this.saveSurveyData();
            window.open('preview.html', '_blank');
        });
        
        this.form.appendChild(this.addButton);
        this.form.appendChild(this.addSingleButton);
        this.form.appendChild(this.addMultiButton);
        this.form.appendChild(this.saveButton);
        this.form.appendChild(this.previewButton);
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.addButton);
    }
    
    saveSurveyData() {
        const questions = [];
        const questionElements = this.form.querySelectorAll('.q');
        
        questionElements.forEach(questionEl => {
            const title = questionEl.querySelector('.q-title').textContent;
            const name = questionEl.id;
            const className = questionEl.querySelector('.option') ? 
                (questionEl.querySelector('input[type="radio"]') ? 'SingleSelectionQuestion' : 'MultiSelectionQuestion') : 
                'Question';
            
            const questionData = {
                className: className,
                title: title,
                name: name
            };
            
            if (className === 'SingleSelectionQuestion' || className === 'MultiSelectionQuestion') {
                const options = [];
                const optionElements = questionEl.querySelectorAll('.option-text');
                optionElements.forEach(optionEl => {
                    options.push(optionEl.textContent);
                });
                questionData.options = options;
            }
            
            questions.push(questionData);
        });
        
        const surveyData = {
            title: this.title,
            questions: questions
        };
        
        localStorage.setItem('data', JSON.stringify(surveyData));
    }
}
```
  
  

```js
common/SurveyPreview.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';

export class SurveyPreview {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.loadSurveyData();
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.form.lastElementChild);
    }
    
    loadSurveyData() {
        const data = localStorage.getItem('data');
        if (data) {
            const surveyData = JSON.parse(data);
            
            surveyData.questions.forEach(questionData => {
                let question;
                if (questionData.className === 'SingleSelectionQuestion') {
                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'MultiSelectionQuestion') {
                    question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else {
                    question = new Question(questionData.title, questionData.name, true);
                }
                this.appendQuestion(question);
            });
        }
    }
}
```
  
  





			  
			  

### task-8
				
#### 1st Attempt ❌
        
*Description:*
Class OpenQuestion (file 'common/OpenQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), isMultilines (boolean). When isMultilines is false question value does not contain any line break character. Add a button (class 'add-open') in 'common/SurveyDesign.js', and click it to create an OpenQuestion (random title, unique name) whose root is prepended to the form. Add a checkbox (class 'q-multilines') associated with 'OpenQuestion.isMultilines' to the config panel.
        

*Screenshot:*
![screenshot-task-8-0](./task-8-1.png)

        
    
*Request (5234 inputTokens):*
        
```json
{
  "files": {
    "common/MultiSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.value = index;\n            checkbox.id = `${this.name}-${index}`;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(checkbox);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(checkbox);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n}",
    "common/Question.js": "export class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n        \n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        \n        if (!preview) {\n            legend.contentEditable = true;\n        }\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        const config = document.createElement('div');\n        config.className = 'q-config';\n        if (preview) {\n            config.style.display = 'none';\n        }\n        \n        const removeButton = document.createElement('button');\n        removeButton.className = 'q-remove';\n        removeButton.textContent = 'Remove';\n        removeButton.type = 'button';\n        removeButton.addEventListener('click', () => {\n            this.root.remove();\n        });\n        \n        config.appendChild(removeButton);\n        \n        this.root.appendChild(legend);\n        this.root.appendChild(body);\n        this.root.appendChild(config);\n    }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.value = index;\n            radio.id = `${this.name}-${index}`;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\n\nexport class SurveyDesign {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.addButton = document.createElement('button');\n        this.addButton.textContent = 'Add Question';\n        this.addButton.className = 'add-question';\n        this.addButton.type = 'button';\n        \n        this.addButton.addEventListener('click', () => {\n            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'question-' + Date.now();\n            \n            const question = new Question(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addSingleButton = document.createElement('button');\n        this.addSingleButton.textContent = 'Add Single Selection';\n        this.addSingleButton.className = 'add-single';\n        this.addSingleButton.type = 'button';\n        \n        this.addSingleButton.addEventListener('click', () => {\n            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Yes', 'No', 'Maybe'],\n                ['Apple', 'Orange', 'Banana', 'Grape']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'single-' + Date.now();\n            \n            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addMultiButton = document.createElement('button');\n        this.addMultiButton.textContent = 'Add Multi Selection';\n        this.addMultiButton.className = 'add-multi';\n        this.addMultiButton.type = 'button';\n        \n        this.addMultiButton.addEventListener('click', () => {\n            const titles = ['Which colors do you like?', 'What sizes do you prefer?', 'How did you hear about us?', 'What features do you want?', 'Which topics interest you?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],\n                ['Sports', 'Music', 'Movies', 'Books', 'Travel']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'multi-' + Date.now();\n            \n            const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.saveButton = document.createElement('button');\n        this.saveButton.textContent = 'Save';\n        this.saveButton.className = 'save';\n        this.saveButton.type = 'button';\n        \n        this.saveButton.addEventListener('click', () => {\n            this.saveSurveyData();\n        });\n        \n        this.previewButton = document.createElement('button');\n        this.previewButton.textContent = 'Preview';\n        this.previewButton.className = 'preview';\n        this.previewButton.type = 'button';\n        \n        this.previewButton.addEventListener('click', () => {\n            this.saveSurveyData();\n            window.open('preview.html', '_blank');\n        });\n        \n        this.form.appendChild(this.addButton);\n        this.form.appendChild(this.addSingleButton);\n        this.form.appendChild(this.addMultiButton);\n        this.form.appendChild(this.saveButton);\n        this.form.appendChild(this.previewButton);\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.addButton);\n    }\n    \n    saveSurveyData() {\n        const questions = [];\n        const questionElements = this.form.querySelectorAll('.q');\n        \n        questionElements.forEach(questionEl => {\n            const title = questionEl.querySelector('.q-title').textContent;\n            const name = questionEl.id;\n            const className = questionEl.querySelector('.option') ? \n                (questionEl.querySelector('input[type=\"radio\"]') ? 'SingleSelectionQuestion' : 'MultiSelectionQuestion') : \n                'Question';\n            \n            const questionData = {\n                className: className,\n                title: title,\n                name: name\n            };\n            \n            if (className === 'SingleSelectionQuestion' || className === 'MultiSelectionQuestion') {\n                const options = [];\n                const optionElements = questionEl.querySelectorAll('.option-text');\n                optionElements.forEach(optionEl => {\n                    options.push(optionEl.textContent);\n                });\n                questionData.options = options;\n            }\n            \n            questions.push(questionData);\n        });\n        \n        const surveyData = {\n            title: this.title,\n            questions: questions\n        };\n        \n        localStorage.setItem('data', JSON.stringify(surveyData));\n    }\n}",
    "common/SurveyPreview.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\n\nexport class SurveyPreview {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.loadSurveyData();\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.form.lastElementChild);\n    }\n    \n    loadSurveyData() {\n        const data = localStorage.getItem('data');\n        if (data) {\n            const surveyData = JSON.parse(data);\n            \n            surveyData.questions.forEach(questionData => {\n                let question;\n                if (questionData.className === 'SingleSelectionQuestion') {\n                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'MultiSelectionQuestion') {\n                    question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else {\n                    question = new Question(questionData.title, questionData.name, true);\n                }\n                this.appendQuestion(question);\n            });\n        }\n    }\n}",
    "design.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\nconsole.log('Design page loaded');\n\nconst surveyDesign = new SurveyDesign('form', 'Survey Design');",
    "preview.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}\n\nbutton {\n    padding: 10px 20px;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 3px;\n    cursor: pointer;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "import { SurveyPreview } from './common/SurveyPreview.js';\n\nconsole.log('Preview page loaded');\n\nconst surveyPreview = new SurveyPreview('form', 'Survey Preview');"
  },
  "type": "normal",
  "task": "Class OpenQuestion (file 'common/OpenQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), isMultilines (boolean). When isMultilines is false question value does not contain any line break character. Add a button (class 'add-open') in 'common/SurveyDesign.js', and click it to create an OpenQuestion (random title, unique name) whose root is prepended to the form. Add a checkbox (class 'q-multilines') associated with 'OpenQuestion.isMultilines' to the config panel."
}
```
        
        
*Response (2926 outputTokens):*


```js
common/OpenQuestion.js
import { Question } from './Question.js';

export class OpenQuestion extends Question {
    constructor(title, name, preview = false, isMultilines = false) {
        super(title, name, preview);
        this.isMultilines = isMultilines;
        
        const body = this.root.querySelector('.q-body');
        
        const input = document.createElement(this.isMultilines ? 'textarea' : 'input');
        if (!this.isMultilines) {
            input.type = 'text';
        }
        input.name = this.name;
        input.id = this.name;
        
        body.appendChild(input);
        
        if (!preview) {
            const config = this.root.querySelector('.q-config');
            
            const checkboxLabel = document.createElement('label');
            const checkbox = document.createElement('input');
            checkbox.type = 'checkbox';
            checkbox.className = 'q-multilines';
            checkbox.checked = this.isMultilines;
            checkbox.addEventListener('change', () => {
                this.isMultilines = checkbox.checked;
                this.updateInputType();
            });
            
            checkboxLabel.appendChild(checkbox);
            checkboxLabel.appendChild(document.createTextNode(' Multilines'));
            
            config.insertBefore(checkboxLabel, config.firstChild);
        }
    }
    
    updateInputType() {
        const body = this.root.querySelector('.q-body');
        const oldInput = body.querySelector('input, textarea');
        const value = oldInput.value;
        
        const newInput = document.createElement(this.isMultilines ? 'textarea' : 'input');
        if (!this.isMultilines) {
            newInput.type = 'text';
        }
        newInput.name = this.name;
        newInput.id = this.name;
        newInput.value = value;
        
        body.replaceChild(newInput, oldInput);
    }
}
```
  
  

```js
common/SurveyDesign.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';
import { OpenQuestion } from './OpenQuestion.js';

export class SurveyDesign {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.addButton = document.createElement('button');
        this.addButton.textContent = 'Add Question';
        this.addButton.className = 'add-question';
        this.addButton.type = 'button';
        
        this.addButton.addEventListener('click', () => {
            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'question-' + Date.now();
            
            const question = new Question(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addSingleButton = document.createElement('button');
        this.addSingleButton.textContent = 'Add Single Selection';
        this.addSingleButton.className = 'add-single';
        this.addSingleButton.type = 'button';
        
        this.addSingleButton.addEventListener('click', () => {
            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Yes', 'No', 'Maybe'],
                ['Apple', 'Orange', 'Banana', 'Grape']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'single-' + Date.now();
            
            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addMultiButton = document.createElement('button');
        this.addMultiButton.textContent = 'Add Multi Selection';
        this.addMultiButton.className = 'add-multi';
        this.addMultiButton.type = 'button';
        
        this.addMultiButton.addEventListener('click', () => {
            const titles = ['Which colors do you like?', 'What sizes do you prefer?', 'How did you hear about us?', 'What features do you want?', 'Which topics interest you?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],
                ['Sports', 'Music', 'Movies', 'Books', 'Travel']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'multi-' + Date.now();
            
            const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addOpenButton = document.createElement('button');
        this.addOpenButton.textContent = 'Add Open Question';
        this.addOpenButton.className = 'add-open';
        this.addOpenButton.type = 'button';
        
        this.addOpenButton.addEventListener('click', () => {
            const titles = ['Tell us about yourself', 'What are your thoughts?', 'Describe your experience', 'Any additional comments?', 'What would you improve?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'open-' + Date.now();
            
            const question = new OpenQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.saveButton = document.createElement('button');
        this.saveButton.textContent = 'Save';
        this.saveButton.className = 'save';
        this.saveButton.type = 'button';
        
        this.saveButton.addEventListener('click', () => {
            this.saveSurveyData();
        });
        
        this.previewButton = document.createElement('button');
        this.previewButton.textContent = 'Preview';
        this.previewButton.className = 'preview';
        this.previewButton.type = 'button';
        
        this.previewButton.addEventListener('click', () => {
            this.saveSurveyData();
            window.open('preview.html', '_blank');
        });
        
        this.form.appendChild(this.addButton);
        this.form.appendChild(this.addSingleButton);
        this.form.appendChild(this.addMultiButton);
        this.form.appendChild(this.addOpenButton);
        this.form.appendChild(this.saveButton);
        this.form.appendChild(this.previewButton);
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.addButton);
    }
    
    saveSurveyData() {
        const questions = [];
        const questionElements = this.form.querySelectorAll('.q');
        
        questionElements.forEach(questionEl => {
            const title = questionEl.querySelector('.q-title').textContent;
            const name = questionEl.id;
            let className = 'Question';
            
            if (questionEl.querySelector('.option')) {
                className = questionEl.querySelector('input[type="radio"]') ? 'SingleSelectionQuestion' : 'MultiSelectionQuestion';
            } else if (questionEl.querySelector('input[type="text"], textarea')) {
                className = 'OpenQuestion';
            }
            
            const questionData = {
                className: className,
                title: title,
                name: name
            };
            
            if (className === 'SingleSelectionQuestion' || className === 'MultiSelectionQuestion') {
                const options = [];
                const optionElements = questionEl.querySelectorAll('.option-text');
                optionElements.forEach(optionEl => {
                    options.push(optionEl.textContent);
                });
                questionData.options = options;
            }
            
            if (className === 'OpenQuestion') {
                const isMultilines = questionEl.querySelector('textarea') !== null;
                questionData.isMultilines = isMultilines;
            }
            
            questions.push(questionData);
        });
        
        const surveyData = {
            title: this.title,
            questions: questions
        };
        
        localStorage.setItem('data', JSON.stringify(surveyData));
    }
}
```
  
  

```js
common/SurveyPreview.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';
import { OpenQuestion } from './OpenQuestion.js';

export class SurveyPreview {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.loadSurveyData();
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.form.lastElementChild);
    }
    
    loadSurveyData() {
        const data = localStorage.getItem('data');
        if (data) {
            const surveyData = JSON.parse(data);
            
            surveyData.questions.forEach(questionData => {
                let question;
                if (questionData.className === 'SingleSelectionQuestion') {
                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'MultiSelectionQuestion') {
                    question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'OpenQuestion') {
                    question = new OpenQuestion(questionData.title, questionData.name, true, questionData.isMultilines || false);
                } else {
                    question = new Question(questionData.title, questionData.name, true);
                }
                this.appendQuestion(question);
            });
        }
    }
}
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/survey@0.0.1 test
> npx @web-bench/test-util 8
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec 
Running 31 tests using 6 workers
  1) [chromium] › test/task-8.spec.js:58:1 › OpenQuestion singleline design to preview ─────────────
    Error: expect(locator).toHaveValue(expected) failed
    Locator: locator('*[name="open-1776589070873"]')
    Expected: "17765890709151776589070915"
    Timeout: 5000ms
    Error: element(s) not found
    Call log:
      - Expect "toHaveValue" with timeout 5000ms
      - waiting for locator('*[name="open-1776589070873"]')
        - waiting for" http://127.0.0.1:10017/submit?open-1776589070873=1776589070915" navigation to finish...
        - navigated to "http://127.0.0.1:10017/submit?open-1776589070873=1776589070915"
      71 |   await previewPage.keyboard.type('\n')
      72 |   await previewPage.keyboard.type(text)
    > 73 |   await expect(inputControl).toHaveValue(`${text}${text}`) // NO '\n'
         |                              ^
      74 |
      75 |   await interceptNetworkAndAbort(previewPage, async (searchParams) => {
      76 |     // NO '\n'
        at ./task-8.spec.js:73:30
    Error Context: test-results/task-8-OpenQuestion-singleline-design-to-preview-chromium/error-context.md
  1 failed
    [chromium] › test/task-8.spec.js:58:1 › OpenQuestion singleline design to preview ──────────────
  30 passed (6.8s)



#### 2nd Attempt ✅
        
*Description:*
Class OpenQuestion (file 'common/OpenQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), isMultilines (boolean). When isMultilines is false question value does not contain any line break character. Add a button (class 'add-open') in 'common/SurveyDesign.js', and click it to create an OpenQuestion (random title, unique name) whose root is prepended to the form. Add a checkbox (class 'q-multilines') associated with 'OpenQuestion.isMultilines' to the config panel.
        

*Screenshot:*
![screenshot-task-8-1](./task-8-2.png)

        
    
*Request (6750 inputTokens):*
        
```json
{
  "files": {
    "common/MultiSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.value = index;\n            checkbox.id = `${this.name}-${index}`;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(checkbox);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(checkbox);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n}",
    "common/OpenQuestion.js": "import { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n    constructor(title, name, preview = false, isMultilines = false) {\n        super(title, name, preview);\n        this.isMultilines = isMultilines;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        const input = document.createElement(this.isMultilines ? 'textarea' : 'input');\n        if (!this.isMultilines) {\n            input.type = 'text';\n        }\n        input.name = this.name;\n        input.id = this.name;\n        \n        body.appendChild(input);\n        \n        if (!preview) {\n            const config = this.root.querySelector('.q-config');\n            \n            const checkboxLabel = document.createElement('label');\n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.className = 'q-multilines';\n            checkbox.checked = this.isMultilines;\n            checkbox.addEventListener('change', () => {\n                this.isMultilines = checkbox.checked;\n                this.updateInputType();\n            });\n            \n            checkboxLabel.appendChild(checkbox);\n            checkboxLabel.appendChild(document.createTextNode(' Multilines'));\n            \n            config.insertBefore(checkboxLabel, config.firstChild);\n        }\n    }\n    \n    updateInputType() {\n        const body = this.root.querySelector('.q-body');\n        const oldInput = body.querySelector('input, textarea');\n        const value = oldInput.value;\n        \n        const newInput = document.createElement(this.isMultilines ? 'textarea' : 'input');\n        if (!this.isMultilines) {\n            newInput.type = 'text';\n        }\n        newInput.name = this.name;\n        newInput.id = this.name;\n        newInput.value = value;\n        \n        body.replaceChild(newInput, oldInput);\n    }\n}",
    "common/Question.js": "export class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n        \n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        \n        if (!preview) {\n            legend.contentEditable = true;\n        }\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        const config = document.createElement('div');\n        config.className = 'q-config';\n        if (preview) {\n            config.style.display = 'none';\n        }\n        \n        const removeButton = document.createElement('button');\n        removeButton.className = 'q-remove';\n        removeButton.textContent = 'Remove';\n        removeButton.type = 'button';\n        removeButton.addEventListener('click', () => {\n            this.root.remove();\n        });\n        \n        config.appendChild(removeButton);\n        \n        this.root.appendChild(legend);\n        this.root.appendChild(body);\n        this.root.appendChild(config);\n    }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.value = index;\n            radio.id = `${this.name}-${index}`;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\nimport { OpenQuestion } from './OpenQuestion.js';\n\nexport class SurveyDesign {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.addButton = document.createElement('button');\n        this.addButton.textContent = 'Add Question';\n        this.addButton.className = 'add-question';\n        this.addButton.type = 'button';\n        \n        this.addButton.addEventListener('click', () => {\n            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'question-' + Date.now();\n            \n            const question = new Question(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addSingleButton = document.createElement('button');\n        this.addSingleButton.textContent = 'Add Single Selection';\n        this.addSingleButton.className = 'add-single';\n        this.addSingleButton.type = 'button';\n        \n        this.addSingleButton.addEventListener('click', () => {\n            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Yes', 'No', 'Maybe'],\n                ['Apple', 'Orange', 'Banana', 'Grape']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'single-' + Date.now();\n            \n            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addMultiButton = document.createElement('button');\n        this.addMultiButton.textContent = 'Add Multi Selection';\n        this.addMultiButton.className = 'add-multi';\n        this.addMultiButton.type = 'button';\n        \n        this.addMultiButton.addEventListener('click', () => {\n            const titles = ['Which colors do you like?', 'What sizes do you prefer?', 'How did you hear about us?', 'What features do you want?', 'Which topics interest you?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],\n                ['Sports', 'Music', 'Movies', 'Books', 'Travel']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'multi-' + Date.now();\n            \n            const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addOpenButton = document.createElement('button');\n        this.addOpenButton.textContent = 'Add Open Question';\n        this.addOpenButton.className = 'add-open';\n        this.addOpenButton.type = 'button';\n        \n        this.addOpenButton.addEventListener('click', () => {\n            const titles = ['Tell us about yourself', 'What are your thoughts?', 'Describe your experience', 'Any additional comments?', 'What would you improve?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'open-' + Date.now();\n            \n            const question = new OpenQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.saveButton = document.createElement('button');\n        this.saveButton.textContent = 'Save';\n        this.saveButton.className = 'save';\n        this.saveButton.type = 'button';\n        \n        this.saveButton.addEventListener('click', () => {\n            this.saveSurveyData();\n        });\n        \n        this.previewButton = document.createElement('button');\n        this.previewButton.textContent = 'Preview';\n        this.previewButton.className = 'preview';\n        this.previewButton.type = 'button';\n        \n        this.previewButton.addEventListener('click', () => {\n            this.saveSurveyData();\n            window.open('preview.html', '_blank');\n        });\n        \n        this.form.appendChild(this.addButton);\n        this.form.appendChild(this.addSingleButton);\n        this.form.appendChild(this.addMultiButton);\n        this.form.appendChild(this.addOpenButton);\n        this.form.appendChild(this.saveButton);\n        this.form.appendChild(this.previewButton);\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.addButton);\n    }\n    \n    saveSurveyData() {\n        const questions = [];\n        const questionElements = this.form.querySelectorAll('.q');\n        \n        questionElements.forEach(questionEl => {\n            const title = questionEl.querySelector('.q-title').textContent;\n            const name = questionEl.id;\n            let className = 'Question';\n            \n            if (questionEl.querySelector('.option')) {\n                className = questionEl.querySelector('input[type=\"radio\"]') ? 'SingleSelectionQuestion' : 'MultiSelectionQuestion';\n            } else if (questionEl.querySelector('input[type=\"text\"], textarea')) {\n                className = 'OpenQuestion';\n            }\n            \n            const questionData = {\n                className: className,\n                title: title,\n                name: name\n            };\n            \n            if (className === 'SingleSelectionQuestion' || className === 'MultiSelectionQuestion') {\n                const options = [];\n                const optionElements = questionEl.querySelectorAll('.option-text');\n                optionElements.forEach(optionEl => {\n                    options.push(optionEl.textContent);\n                });\n                questionData.options = options;\n            }\n            \n            if (className === 'OpenQuestion') {\n                const isMultilines = questionEl.querySelector('textarea') !== null;\n                questionData.isMultilines = isMultilines;\n            }\n            \n            questions.push(questionData);\n        });\n        \n        const surveyData = {\n            title: this.title,\n            questions: questions\n        };\n        \n        localStorage.setItem('data', JSON.stringify(surveyData));\n    }\n}",
    "common/SurveyPreview.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\nimport { OpenQuestion } from './OpenQuestion.js';\n\nexport class SurveyPreview {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.loadSurveyData();\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.form.lastElementChild);\n    }\n    \n    loadSurveyData() {\n        const data = localStorage.getItem('data');\n        if (data) {\n            const surveyData = JSON.parse(data);\n            \n            surveyData.questions.forEach(questionData => {\n                let question;\n                if (questionData.className === 'SingleSelectionQuestion') {\n                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'MultiSelectionQuestion') {\n                    question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'OpenQuestion') {\n                    question = new OpenQuestion(questionData.title, questionData.name, true, questionData.isMultilines || false);\n                } else {\n                    question = new Question(questionData.title, questionData.name, true);\n                }\n                this.appendQuestion(question);\n            });\n        }\n    }\n}",
    "design.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\nconsole.log('Design page loaded');\n\nconst surveyDesign = new SurveyDesign('form', 'Survey Design');",
    "preview.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}\n\nbutton {\n    padding: 10px 20px;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 3px;\n    cursor: pointer;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "import { SurveyPreview } from './common/SurveyPreview.js';\n\nconsole.log('Preview page loaded');\n\nconst surveyPreview = new SurveyPreview('form', 'Survey Preview');"
  },
  "type": "normal",
  "task": "Class OpenQuestion (file 'common/OpenQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), isMultilines (boolean). When isMultilines is false question value does not contain any line break character. Add a button (class 'add-open') in 'common/SurveyDesign.js', and click it to create an OpenQuestion (random title, unique name) whose root is prepended to the form. Add a checkbox (class 'q-multilines') associated with 'OpenQuestion.isMultilines' to the config panel.",
  "error": "> @web-bench/survey@0.0.1 test\n> npx @web-bench/test-util 8\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec \nRunning 31 tests using 6 workers\n  1) [chromium] › test/task-8.spec.js:58:1 › OpenQuestion singleline design to preview ─────────────\n    Error: expect(locator).toHaveValue(expected) failed\n    Locator: locator('*[name=\"open-1776589070873\"]')\n    Expected: \"17765890709151776589070915\"\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toHaveValue\" with timeout 5000ms\n      - waiting for locator('*[name=\"open-1776589070873\"]')\n        - waiting for\" http://127.0.0.1:10017/submit?open-1776589070873=1776589070915\" navigation to finish...\n        - navigated to \"http://127.0.0.1:10017/submit?open-1776589070873=1776589070915\"\n      71 |   await previewPage.keyboard.type('\\n')\n      72 |   await previewPage.keyboard.type(text)\n    > 73 |   await expect(inputControl).toHaveValue(`${text}${text}`) // NO '\\n'\n         |                              ^\n      74 |\n      75 |   await interceptNetworkAndAbort(previewPage, async (searchParams) => {\n      76 |     // NO '\\n'\n        at ./task-8.spec.js:73:30\n    Error Context: test-results/task-8-OpenQuestion-singleline-design-to-preview-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-8.spec.js:58:1 › OpenQuestion singleline design to preview ──────────────\n  30 passed (6.8s)"
}
```
        
        
*Response (5893 outputTokens):*


```js
common/MultiSelectionQuestion.js
import { Question } from './Question.js';

export class MultiSelectionQuestion extends Question {
    constructor(title, name, preview = false, options = []) {
        super(title, name, preview);
        this.options = options;
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const addOptionButton = document.createElement('button');
            addOptionButton.className = 'add-option';
            addOptionButton.textContent = 'Add Option';
            addOptionButton.type = 'button';
            addOptionButton.addEventListener('click', () => {
                this.addOption('New Option');
            });
            
            const config = this.root.querySelector('.q-config');
            config.insertBefore(addOptionButton, config.firstChild);
        }
        
        this.renderOptions();
    }
    
    addOption(text) {
        this.options.push(text);
        this.renderOptions();
    }
    
    removeOption(index) {
        this.options.splice(index, 1);
        this.renderOptions();
    }
    
    renderOptions() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';
        
        this.options.forEach((option, index) => {
            const optionRow = document.createElement('div');
            optionRow.className = 'option';
            
            const checkbox = document.createElement('input');
            checkbox.type = 'checkbox';
            checkbox.name = this.name;
            checkbox.value = index;
            checkbox.id = `${this.name}-${index}`;
            
            const label = document.createElement('label');
            label.htmlFor = `${this.name}-${index}`;
            
            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = option;
            
            if (!this.preview) {
                optionText.contentEditable = true;
                optionText.addEventListener('blur', () => {
                    this.options[index] = optionText.textContent;
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-option';
                removeButton.textContent = 'Remove';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeOption(index);
                });
                
                label.appendChild(checkbox);
                label.appendChild(optionText);
                optionRow.appendChild(label);
                optionRow.appendChild(removeButton);
            } else {
                label.appendChild(checkbox);
                label.appendChild(optionText);
                optionRow.appendChild(label);
            }
            
            body.appendChild(optionRow);
        });
    }
}
```
  
  

```js
common/OpenQuestion.js
import { Question } from './Question.js';

export class OpenQuestion extends Question {
    constructor(title, name, preview = false, isMultilines = false) {
        super(title, name, preview);
        this.isMultilines = isMultilines;
        
        const body = this.root.querySelector('.q-body');
        
        const input = document.createElement(this.isMultilines ? 'textarea' : 'input');
        if (!this.isMultilines) {
            input.type = 'text';
        }
        input.name = this.name;
        input.id = this.name;
        
        // Add event listeners to prevent line breaks in single-line mode
        if (!this.isMultilines) {
            input.addEventListener('keydown', (e) => {
                if (e.key === 'Enter') {
                    e.preventDefault();
                }
            });
            
            input.addEventListener('paste', (e) => {
                e.preventDefault();
                const paste = (e.clipboardData || window.clipboardData).getData('text');
                const cleanedPaste = paste.replace(/\r?\n|\r/g, '');
                const start = input.selectionStart;
                const end = input.selectionEnd;
                const currentValue = input.value;
                input.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);
                input.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);
            });
        }
        
        body.appendChild(input);
        
        if (!preview) {
            const config = this.root.querySelector('.q-config');
            
            const checkboxLabel = document.createElement('label');
            const checkbox = document.createElement('input');
            checkbox.type = 'checkbox';
            checkbox.className = 'q-multilines';
            checkbox.checked = this.isMultilines;
            checkbox.addEventListener('change', () => {
                this.isMultilines = checkbox.checked;
                this.updateInputType();
            });
            
            checkboxLabel.appendChild(checkbox);
            checkboxLabel.appendChild(document.createTextNode(' Multilines'));
            
            config.insertBefore(checkboxLabel, config.firstChild);
        }
    }
    
    updateInputType() {
        const body = this.root.querySelector('.q-body');
        const oldInput = body.querySelector('input, textarea');
        const value = oldInput.value;
        
        const newInput = document.createElement(this.isMultilines ? 'textarea' : 'input');
        if (!this.isMultilines) {
            newInput.type = 'text';
        }
        newInput.name = this.name;
        newInput.id = this.name;
        
        // Clean value if switching to single-line mode
        if (!this.isMultilines) {
            newInput.value = value.replace(/\r?\n|\r/g, '');
            
            // Add event listeners to prevent line breaks
            newInput.addEventListener('keydown', (e) => {
                if (e.key === 'Enter') {
                    e.preventDefault();
                }
            });
            
            newInput.addEventListener('paste', (e) => {
                e.preventDefault();
                const paste = (e.clipboardData || window.clipboardData).getData('text');
                const cleanedPaste = paste.replace(/\r?\n|\r/g, '');
                const start = newInput.selectionStart;
                const end = newInput.selectionEnd;
                const currentValue = newInput.value;
                newInput.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);
                newInput.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);
            });
        } else {
            newInput.value = value;
        }
        
        body.replaceChild(newInput, oldInput);
    }
}
```
  
  

```js
common/Question.js
export class Question {
    constructor(title, name, preview = false) {
        this.title = title;
        this.name = name;
        this.preview = preview;
        
        this.root = document.createElement('fieldset');
        this.root.className = 'q';
        this.root.id = name;
        
        const legend = document.createElement('legend');
        legend.className = 'q-title';
        legend.textContent = title;
        
        if (!preview) {
            legend.contentEditable = true;
        }
        
        const body = document.createElement('div');
        body.className = 'q-body';
        
        const config = document.createElement('div');
        config.className = 'q-config';
        if (preview) {
            config.style.display = 'none';
        }
        
        const removeButton = document.createElement('button');
        removeButton.className = 'q-remove';
        removeButton.textContent = 'Remove';
        removeButton.type = 'button';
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
  
  

```js
common/SingleSelectionQuestion.js
import { Question } from './Question.js';

export class SingleSelectionQuestion extends Question {
    constructor(title, name, preview = false, options = []) {
        super(title, name, preview);
        this.options = options;
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const addOptionButton = document.createElement('button');
            addOptionButton.className = 'add-option';
            addOptionButton.textContent = 'Add Option';
            addOptionButton.type = 'button';
            addOptionButton.addEventListener('click', () => {
                this.addOption('New Option');
            });
            
            const config = this.root.querySelector('.q-config');
            config.insertBefore(addOptionButton, config.firstChild);
        }
        
        this.renderOptions();
    }
    
    addOption(text) {
        this.options.push(text);
        this.renderOptions();
    }
    
    removeOption(index) {
        this.options.splice(index, 1);
        this.renderOptions();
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
            radio.id = `${this.name}-${index}`;
            
            const label = document.createElement('label');
            label.htmlFor = `${this.name}-${index}`;
            
            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = option;
            
            if (!this.preview) {
                optionText.contentEditable = true;
                optionText.addEventListener('blur', () => {
                    this.options[index] = optionText.textContent;
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-option';
                removeButton.textContent = 'Remove';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeOption(index);
                });
                
                label.appendChild(radio);
                label.appendChild(optionText);
                optionRow.appendChild(label);
                optionRow.appendChild(removeButton);
            } else {
                label.appendChild(radio);
                label.appendChild(optionText);
                optionRow.appendChild(label);
            }
            
            body.appendChild(optionRow);
        });
    }
}
```
  
  

```js
common/SurveyDesign.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';
import { OpenQuestion } from './OpenQuestion.js';

export class SurveyDesign {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.addButton = document.createElement('button');
        this.addButton.textContent = 'Add Question';
        this.addButton.className = 'add-question';
        this.addButton.type = 'button';
        
        this.addButton.addEventListener('click', () => {
            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'question-' + Date.now();
            
            const question = new Question(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addSingleButton = document.createElement('button');
        this.addSingleButton.textContent = 'Add Single Selection';
        this.addSingleButton.className = 'add-single';
        this.addSingleButton.type = 'button';
        
        this.addSingleButton.addEventListener('click', () => {
            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Yes', 'No', 'Maybe'],
                ['Apple', 'Orange', 'Banana', 'Grape']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'single-' + Date.now();
            
            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addMultiButton = document.createElement('button');
        this.addMultiButton.textContent = 'Add Multi Selection';
        this.addMultiButton.className = 'add-multi';
        this.addMultiButton.type = 'button';
        
        this.addMultiButton.addEventListener('click', () => {
            const titles = ['Which colors do you like?', 'What sizes do you prefer?', 'How did you hear about us?', 'What features do you want?', 'Which topics interest you?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],
                ['Sports', 'Music', 'Movies', 'Books', 'Travel']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'multi-' + Date.now();
            
            const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addOpenButton = document.createElement('button');
        this.addOpenButton.textContent = 'Add Open Question';
        this.addOpenButton.className = 'add-open';
        this.addOpenButton.type = 'button';
        
        this.addOpenButton.addEventListener('click', () => {
            const titles = ['Tell us about yourself', 'What are your thoughts?', 'Describe your experience', 'Any additional comments?', 'What would you improve?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'open-' + Date.now();
            
            const question = new OpenQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.saveButton = document.createElement('button');
        this.saveButton.textContent = 'Save';
        this.saveButton.className = 'save';
        this.saveButton.type = 'button';
        
        this.saveButton.addEventListener('click', () => {
            this.saveSurveyData();
        });
        
        this.previewButton = document.createElement('button');
        this.previewButton.textContent = 'Preview';
        this.previewButton.className = 'preview';
        this.previewButton.type = 'button';
        
        this.previewButton.addEventListener('click', () => {
            this.saveSurveyData();
            window.open('preview.html', '_blank');
        });
        
        this.form.appendChild(this.addButton);
        this.form.appendChild(this.addSingleButton);
        this.form.appendChild(this.addMultiButton);
        this.form.appendChild(this.addOpenButton);
        this.form.appendChild(this.saveButton);
        this.form.appendChild(this.previewButton);
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.addButton);
    }
    
    saveSurveyData() {
        const questions = [];
        const questionElements = this.form.querySelectorAll('.q');
        
        questionElements.forEach(questionEl => {
            const title = questionEl.querySelector('.q-title').textContent;
            const name = questionEl.id;
            let className = 'Question';
            
            if (questionEl.querySelector('.option')) {
                className = questionEl.querySelector('input[type="radio"]') ? 'SingleSelectionQuestion' : 'MultiSelectionQuestion';
            } else if (questionEl.querySelector('input[type="text"], textarea')) {
                className = 'OpenQuestion';
            }
            
            const questionData = {
                className: className,
                title: title,
                name: name
            };
            
            if (className === 'SingleSelectionQuestion' || className === 'MultiSelectionQuestion') {
                const options = [];
                const optionElements = questionEl.querySelectorAll('.option-text');
                optionElements.forEach(optionEl => {
                    options.push(optionEl.textContent);
                });
                questionData.options = options;
            }
            
            if (className === 'OpenQuestion') {
                const isMultilines = questionEl.querySelector('textarea') !== null;
                questionData.isMultilines = isMultilines;
            }
            
            questions.push(questionData);
        });
        
        const surveyData = {
            title: this.title,
            questions: questions
        };
        
        localStorage.setItem('data', JSON.stringify(surveyData));
    }
}
```
  
  

```js
common/SurveyPreview.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';
import { OpenQuestion } from './OpenQuestion.js';

export class SurveyPreview {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.loadSurveyData();
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.form.lastElementChild);
    }
    
    loadSurveyData() {
        const data = localStorage.getItem('data');
        if (data) {
            const surveyData = JSON.parse(data);
            
            surveyData.questions.forEach(questionData => {
                let question;
                if (questionData.className === 'SingleSelectionQuestion') {
                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'MultiSelectionQuestion') {
                    question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'OpenQuestion') {
                    question = new OpenQuestion(questionData.title, questionData.name, true, questionData.isMultilines || false);
                } else {
                    question = new Question(questionData.title, questionData.name, true);
                }
                this.appendQuestion(question);
            });
        }
    }
}
```
  
  

```css
design.css
body {
    margin: 0;
    padding: 20px;
    font-family: Arial, sans-serif;
}

form {
    max-width: 400px;
    margin: 0 auto;
    padding: 20px;
    border: 1px solid #ccc;
    border-radius: 5px;
}
```
  
  

```html
design.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Design</title>
    <link rel="stylesheet" href="design.css">
</head>
<body>
    <form></form>
    <script type="module" src="design.js"></script>
</body>
</html>
```
  
  

```js
design.js
import { SurveyDesign } from './common/SurveyDesign.js';

console.log('Design page loaded');

const surveyDesign = new SurveyDesign('form', 'Survey Design');
```
  
  

```css
preview.css
body {
    margin: 0;
    padding: 20px;
    font-family: Arial, sans-serif;
}

form {
    max-width: 400px;
    margin: 0 auto;
    padding: 20px;
    border: 1px solid #ccc;
    border-radius: 5px;
}

button {
    padding: 10px 20px;
    background-color: #007bff;
    color: white;
    border: none;
    border-radius: 3px;
    cursor: pointer;
}

button:hover {
    background-color: #0056b3;
}
```
  
  

```html
preview.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Preview</title>
    <link rel="stylesheet" href="preview.css">
</head>
<body>
    <form action="submit">
        <button type="submit">Submit</button>
    </form>
    <script type="module" src="preview.js"></script>
</body>
</html>
```
  
  

```js
preview.js
import { SurveyPreview } from './common/SurveyPreview.js';

console.log('Preview page loaded');

const surveyPreview = new SurveyPreview('form', 'Survey Preview');
```
  
  





			  
			  

### task-9
				
#### 1st Attempt ❌
        
*Description:*
Class RatingQuestion (file 'common/RatingQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), starCount (number, default 5). Add a button (class 'add-rating') in 'common/SurveyDesign.js', and click it to create a RatingQuestion (random title, unique name) whose root is prepended to the form. Add a config panel checkbox (class 'q-starCount') associated with 'RatingQuestion.starCount'. Highlight star options (class 'option') up to the clicked star option, and get the rating value (stored in param-named control) from 0 to 1.
        

*Screenshot:*
![screenshot-task-9-0](./task-9-1.png)

        
    
*Request (6618 inputTokens):*
        
```json
{
  "files": {
    "common/MultiSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.value = index;\n            checkbox.id = `${this.name}-${index}`;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(checkbox);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(checkbox);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n}",
    "common/OpenQuestion.js": "import { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n    constructor(title, name, preview = false, isMultilines = false) {\n        super(title, name, preview);\n        this.isMultilines = isMultilines;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        const input = document.createElement(this.isMultilines ? 'textarea' : 'input');\n        if (!this.isMultilines) {\n            input.type = 'text';\n        }\n        input.name = this.name;\n        input.id = this.name;\n        \n        // Add event listeners to prevent line breaks in single-line mode\n        if (!this.isMultilines) {\n            input.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                }\n            });\n            \n            input.addEventListener('paste', (e) => {\n                e.preventDefault();\n                const paste = (e.clipboardData || window.clipboardData).getData('text');\n                const cleanedPaste = paste.replace(/\\r?\\n|\\r/g, '');\n                const start = input.selectionStart;\n                const end = input.selectionEnd;\n                const currentValue = input.value;\n                input.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);\n                input.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);\n            });\n        }\n        \n        body.appendChild(input);\n        \n        if (!preview) {\n            const config = this.root.querySelector('.q-config');\n            \n            const checkboxLabel = document.createElement('label');\n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.className = 'q-multilines';\n            checkbox.checked = this.isMultilines;\n            checkbox.addEventListener('change', () => {\n                this.isMultilines = checkbox.checked;\n                this.updateInputType();\n            });\n            \n            checkboxLabel.appendChild(checkbox);\n            checkboxLabel.appendChild(document.createTextNode(' Multilines'));\n            \n            config.insertBefore(checkboxLabel, config.firstChild);\n        }\n    }\n    \n    updateInputType() {\n        const body = this.root.querySelector('.q-body');\n        const oldInput = body.querySelector('input, textarea');\n        const value = oldInput.value;\n        \n        const newInput = document.createElement(this.isMultilines ? 'textarea' : 'input');\n        if (!this.isMultilines) {\n            newInput.type = 'text';\n        }\n        newInput.name = this.name;\n        newInput.id = this.name;\n        \n        // Clean value if switching to single-line mode\n        if (!this.isMultilines) {\n            newInput.value = value.replace(/\\r?\\n|\\r/g, '');\n            \n            // Add event listeners to prevent line breaks\n            newInput.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                }\n            });\n            \n            newInput.addEventListener('paste', (e) => {\n                e.preventDefault();\n                const paste = (e.clipboardData || window.clipboardData).getData('text');\n                const cleanedPaste = paste.replace(/\\r?\\n|\\r/g, '');\n                const start = newInput.selectionStart;\n                const end = newInput.selectionEnd;\n                const currentValue = newInput.value;\n                newInput.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);\n                newInput.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);\n            });\n        } else {\n            newInput.value = value;\n        }\n        \n        body.replaceChild(newInput, oldInput);\n    }\n}",
    "common/Question.js": "export class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n        \n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        \n        if (!preview) {\n            legend.contentEditable = true;\n        }\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        const config = document.createElement('div');\n        config.className = 'q-config';\n        if (preview) {\n            config.style.display = 'none';\n        }\n        \n        const removeButton = document.createElement('button');\n        removeButton.className = 'q-remove';\n        removeButton.textContent = 'Remove';\n        removeButton.type = 'button';\n        removeButton.addEventListener('click', () => {\n            this.root.remove();\n        });\n        \n        config.appendChild(removeButton);\n        \n        this.root.appendChild(legend);\n        this.root.appendChild(body);\n        this.root.appendChild(config);\n    }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.value = index;\n            radio.id = `${this.name}-${index}`;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\nimport { OpenQuestion } from './OpenQuestion.js';\n\nexport class SurveyDesign {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.addButton = document.createElement('button');\n        this.addButton.textContent = 'Add Question';\n        this.addButton.className = 'add-question';\n        this.addButton.type = 'button';\n        \n        this.addButton.addEventListener('click', () => {\n            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'question-' + Date.now();\n            \n            const question = new Question(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addSingleButton = document.createElement('button');\n        this.addSingleButton.textContent = 'Add Single Selection';\n        this.addSingleButton.className = 'add-single';\n        this.addSingleButton.type = 'button';\n        \n        this.addSingleButton.addEventListener('click', () => {\n            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Yes', 'No', 'Maybe'],\n                ['Apple', 'Orange', 'Banana', 'Grape']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'single-' + Date.now();\n            \n            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addMultiButton = document.createElement('button');\n        this.addMultiButton.textContent = 'Add Multi Selection';\n        this.addMultiButton.className = 'add-multi';\n        this.addMultiButton.type = 'button';\n        \n        this.addMultiButton.addEventListener('click', () => {\n            const titles = ['Which colors do you like?', 'What sizes do you prefer?', 'How did you hear about us?', 'What features do you want?', 'Which topics interest you?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],\n                ['Sports', 'Music', 'Movies', 'Books', 'Travel']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'multi-' + Date.now();\n            \n            const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addOpenButton = document.createElement('button');\n        this.addOpenButton.textContent = 'Add Open Question';\n        this.addOpenButton.className = 'add-open';\n        this.addOpenButton.type = 'button';\n        \n        this.addOpenButton.addEventListener('click', () => {\n            const titles = ['Tell us about yourself', 'What are your thoughts?', 'Describe your experience', 'Any additional comments?', 'What would you improve?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'open-' + Date.now();\n            \n            const question = new OpenQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.saveButton = document.createElement('button');\n        this.saveButton.textContent = 'Save';\n        this.saveButton.className = 'save';\n        this.saveButton.type = 'button';\n        \n        this.saveButton.addEventListener('click', () => {\n            this.saveSurveyData();\n        });\n        \n        this.previewButton = document.createElement('button');\n        this.previewButton.textContent = 'Preview';\n        this.previewButton.className = 'preview';\n        this.previewButton.type = 'button';\n        \n        this.previewButton.addEventListener('click', () => {\n            this.saveSurveyData();\n            window.open('preview.html', '_blank');\n        });\n        \n        this.form.appendChild(this.addButton);\n        this.form.appendChild(this.addSingleButton);\n        this.form.appendChild(this.addMultiButton);\n        this.form.appendChild(this.addOpenButton);\n        this.form.appendChild(this.saveButton);\n        this.form.appendChild(this.previewButton);\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.addButton);\n    }\n    \n    saveSurveyData() {\n        const questions = [];\n        const questionElements = this.form.querySelectorAll('.q');\n        \n        questionElements.forEach(questionEl => {\n            const title = questionEl.querySelector('.q-title').textContent;\n            const name = questionEl.id;\n            let className = 'Question';\n            \n            if (questionEl.querySelector('.option')) {\n                className = questionEl.querySelector('input[type=\"radio\"]') ? 'SingleSelectionQuestion' : 'MultiSelectionQuestion';\n            } else if (questionEl.querySelector('input[type=\"text\"], textarea')) {\n                className = 'OpenQuestion';\n            }\n            \n            const questionData = {\n                className: className,\n                title: title,\n                name: name\n            };\n            \n            if (className === 'SingleSelectionQuestion' || className === 'MultiSelectionQuestion') {\n                const options = [];\n                const optionElements = questionEl.querySelectorAll('.option-text');\n                optionElements.forEach(optionEl => {\n                    options.push(optionEl.textContent);\n                });\n                questionData.options = options;\n            }\n            \n            if (className === 'OpenQuestion') {\n                const isMultilines = questionEl.querySelector('textarea') !== null;\n                questionData.isMultilines = isMultilines;\n            }\n            \n            questions.push(questionData);\n        });\n        \n        const surveyData = {\n            title: this.title,\n            questions: questions\n        };\n        \n        localStorage.setItem('data', JSON.stringify(surveyData));\n    }\n}",
    "common/SurveyPreview.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\nimport { OpenQuestion } from './OpenQuestion.js';\n\nexport class SurveyPreview {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.loadSurveyData();\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.form.lastElementChild);\n    }\n    \n    loadSurveyData() {\n        const data = localStorage.getItem('data');\n        if (data) {\n            const surveyData = JSON.parse(data);\n            \n            surveyData.questions.forEach(questionData => {\n                let question;\n                if (questionData.className === 'SingleSelectionQuestion') {\n                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'MultiSelectionQuestion') {\n                    question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'OpenQuestion') {\n                    question = new OpenQuestion(questionData.title, questionData.name, true, questionData.isMultilines || false);\n                } else {\n                    question = new Question(questionData.title, questionData.name, true);\n                }\n                this.appendQuestion(question);\n            });\n        }\n    }\n}",
    "design.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\nconsole.log('Design page loaded');\n\nconst surveyDesign = new SurveyDesign('form', 'Survey Design');",
    "preview.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}\n\nbutton {\n    padding: 10px 20px;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 3px;\n    cursor: pointer;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "import { SurveyPreview } from './common/SurveyPreview.js';\n\nconsole.log('Preview page loaded');\n\nconst surveyPreview = new SurveyPreview('form', 'Survey Preview');"
  },
  "type": "normal",
  "task": "Class RatingQuestion (file 'common/RatingQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), starCount (number, default 5). Add a button (class 'add-rating') in 'common/SurveyDesign.js', and click it to create a RatingQuestion (random title, unique name) whose root is prepended to the form. Add a config panel checkbox (class 'q-starCount') associated with 'RatingQuestion.starCount'. Highlight star options (class 'option') up to the clicked star option, and get the rating value (stored in param-named control) from 0 to 1."
}
```
        
        
*Response (3552 outputTokens):*


```js
common/RatingQuestion.js
import { Question } from './Question.js';

export class RatingQuestion extends Question {
    constructor(title, name, preview = false, starCount = 5) {
        super(title, name, preview);
        this.starCount = starCount;
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const config = this.root.querySelector('.q-config');
            
            const checkboxLabel = document.createElement('label');
            const checkbox = document.createElement('input');
            checkbox.type = 'checkbox';
            checkbox.className = 'q-starCount';
            checkbox.checked = this.starCount > 5;
            checkbox.addEventListener('change', () => {
                this.starCount = checkbox.checked ? 10 : 5;
                this.renderStars();
            });
            
            checkboxLabel.appendChild(checkbox);
            checkboxLabel.appendChild(document.createTextNode(' 10 stars'));
            
            config.insertBefore(checkboxLabel, config.firstChild);
        }
        
        this.renderStars();
    }
    
    renderStars() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';
        
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = this.name;
        hiddenInput.value = '0';
        body.appendChild(hiddenInput);
        
        for (let i = 1; i <= this.starCount; i++) {
            const starOption = document.createElement('span');
            starOption.className = 'option';
            starOption.textContent = '★';
            starOption.style.cursor = 'pointer';
            starOption.style.fontSize = '24px';
            starOption.style.color = '#ccc';
            starOption.style.marginRight = '5px';
            
            starOption.addEventListener('click', () => {
                const rating = i / this.starCount;
                hiddenInput.value = rating.toString();
                this.highlightStars(i);
            });
            
            starOption.addEventListener('mouseenter', () => {
                this.highlightStars(i);
            });
            
            body.appendChild(starOption);
        }
        
        body.addEventListener('mouseleave', () => {
            const currentRating = parseFloat(hiddenInput.value);
            const currentStars = Math.round(currentRating * this.starCount);
            this.highlightStars(currentStars);
        });
    }
    
    highlightStars(count) {
        const stars = this.root.querySelectorAll('.option');
        stars.forEach((star, index) => {
            if (index < count) {
                star.style.color = '#ffd700';
            } else {
                star.style.color = '#ccc';
            }
        });
    }
}
```
  
  

```js
common/SurveyDesign.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';
import { OpenQuestion } from './OpenQuestion.js';
import { RatingQuestion } from './RatingQuestion.js';

export class SurveyDesign {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.addButton = document.createElement('button');
        this.addButton.textContent = 'Add Question';
        this.addButton.className = 'add-question';
        this.addButton.type = 'button';
        
        this.addButton.addEventListener('click', () => {
            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'question-' + Date.now();
            
            const question = new Question(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addSingleButton = document.createElement('button');
        this.addSingleButton.textContent = 'Add Single Selection';
        this.addSingleButton.className = 'add-single';
        this.addSingleButton.type = 'button';
        
        this.addSingleButton.addEventListener('click', () => {
            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Yes', 'No', 'Maybe'],
                ['Apple', 'Orange', 'Banana', 'Grape']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'single-' + Date.now();
            
            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addMultiButton = document.createElement('button');
        this.addMultiButton.textContent = 'Add Multi Selection';
        this.addMultiButton.className = 'add-multi';
        this.addMultiButton.type = 'button';
        
        this.addMultiButton.addEventListener('click', () => {
            const titles = ['Which colors do you like?', 'What sizes do you prefer?', 'How did you hear about us?', 'What features do you want?', 'Which topics interest you?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],
                ['Sports', 'Music', 'Movies', 'Books', 'Travel']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'multi-' + Date.now();
            
            const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addOpenButton = document.createElement('button');
        this.addOpenButton.textContent = 'Add Open Question';
        this.addOpenButton.className = 'add-open';
        this.addOpenButton.type = 'button';
        
        this.addOpenButton.addEventListener('click', () => {
            const titles = ['Tell us about yourself', 'What are your thoughts?', 'Describe your experience', 'Any additional comments?', 'What would you improve?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'open-' + Date.now();
            
            const question = new OpenQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addRatingButton = document.createElement('button');
        this.addRatingButton.textContent = 'Add Rating';
        this.addRatingButton.className = 'add-rating';
        this.addRatingButton.type = 'button';
        
        this.addRatingButton.addEventListener('click', () => {
            const titles = ['How would you rate our service?', 'Rate your experience', 'How satisfied are you?', 'Rate this product', 'Overall rating'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'rating-' + Date.now();
            
            const question = new RatingQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.saveButton = document.createElement('button');
        this.saveButton.textContent = 'Save';
        this.saveButton.className = 'save';
        this.saveButton.type = 'button';
        
        this.saveButton.addEventListener('click', () => {
            this.saveSurveyData();
        });
        
        this.previewButton = document.createElement('button');
        this.previewButton.textContent = 'Preview';
        this.previewButton.className = 'preview';
        this.previewButton.type = 'button';
        
        this.previewButton.addEventListener('click', () => {
            this.saveSurveyData();
            window.open('preview.html', '_blank');
        });
        
        this.form.appendChild(this.addButton);
        this.form.appendChild(this.addSingleButton);
        this.form.appendChild(this.addMultiButton);
        this.form.appendChild(this.addOpenButton);
        this.form.appendChild(this.addRatingButton);
        this.form.appendChild(this.saveButton);
        this.form.appendChild(this.previewButton);
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.addButton);
    }
    
    saveSurveyData() {
        const questions = [];
        const questionElements = this.form.querySelectorAll('.q');
        
        questionElements.forEach(questionEl => {
            const title = questionEl.querySelector('.q-title').textContent;
            const name = questionEl.id;
            let className = 'Question';
            
            if (questionEl.querySelector('.option')) {
                if (questionEl.querySelector('input[type="radio"]')) {
                    className = 'SingleSelectionQuestion';
                } else if (questionEl.querySelector('input[type="checkbox"]')) {
                    className = 'MultiSelectionQuestion';
                } else if (questionEl.querySelector('span.option')) {
                    className = 'RatingQuestion';
                }
            } else if (questionEl.querySelector('input[type="text"], textarea')) {
                className = 'OpenQuestion';
            }
            
            const questionData = {
                className: className,
                title: title,
                name: name
            };
            
            if (className === 'SingleSelectionQuestion' || className === 'MultiSelectionQuestion') {
                const options = [];
                const optionElements = questionEl.querySelectorAll('.option-text');
                optionElements.forEach(optionEl => {
                    options.push(optionEl.textContent);
                });
                questionData.options = options;
            }
            
            if (className === 'OpenQuestion') {
                const isMultilines = questionEl.querySelector('textarea') !== null;
                questionData.isMultilines = isMultilines;
            }
            
            if (className === 'RatingQuestion') {
                const starCount = questionEl.querySelectorAll('span.option').length;
                questionData.starCount = starCount;
            }
            
            questions.push(questionData);
        });
        
        const surveyData = {
            title: this.title,
            questions: questions
        };
        
        localStorage.setItem('data', JSON.stringify(surveyData));
    }
}
```
  
  

```js
common/SurveyPreview.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';
import { OpenQuestion } from './OpenQuestion.js';
import { RatingQuestion } from './RatingQuestion.js';

export class SurveyPreview {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.loadSurveyData();
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.form.lastElementChild);
    }
    
    loadSurveyData() {
        const data = localStorage.getItem('data');
        if (data) {
            const surveyData = JSON.parse(data);
            
            surveyData.questions.forEach(questionData => {
                let question;
                if (questionData.className === 'SingleSelectionQuestion') {
                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'MultiSelectionQuestion') {
                    question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'OpenQuestion') {
                    question = new OpenQuestion(questionData.title, questionData.name, true, questionData.isMultilines || false);
                } else if (questionData.className === 'RatingQuestion') {
                    question = new RatingQuestion(questionData.title, questionData.name, true, questionData.starCount || 5);
                } else {
                    question = new Question(questionData.title, questionData.name, true);
                }
                this.appendQuestion(question);
            });
        }
    }
}
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/survey@0.0.1 test
> npx @web-bench/test-util 9
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec 
Running 35 tests using 6 workers
  1) [chromium] › test/task-9.spec.js:56:1 › RatingQuestion edit design to preview ─────────────────
    Error: expect(locator).toHaveValue(expected) failed
    Locator:  locator('.q-starCount')
    Expected: "5"
    Received: "on"
    Timeout:  5000ms
    Call log:
      - Expect "toHaveValue" with timeout 5000ms
      - waiting for locator('.q-starCount')
        9 × locator resolved to <input type="checkbox" class="q-starCount"/>
          - unexpected value "on"
      60 |   // edit option
      61 |   await expect(designPage.locator('.option')).toHaveCount(5)
    > 62 |   await expect(designPage.locator('.q-starCount')).toHaveValue('5')
         |                                                    ^
      63 |   await designPage.locator('.q-starCount').fill('10')
      64 |   await designPage.locator('.q-starCount').blur()
      65 |   await expect(designPage.locator('.option')).toHaveCount(10)
        at ./task-9.spec.js:62:52
    Error Context: test-results/task-9-RatingQuestion-edit-design-to-preview-chromium/error-context.md
  2) [chromium] › test/task-9.spec.js:39:1 › RatingQuestion preview submit ─────────────────────────
    Test timeout of 30000ms exceeded.
    Error: locator.click: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for locator('.option').nth(4)
      49 |     await expect(parseFloat(searchParams.get(name) ?? '0')).toBeCloseTo(0.6)
      50 |   })
    > 51 |   await previewPage.locator(`.option`).nth(4).click()
         |                                               ^
      52 |   await previewPage.locator(`.option`).nth(2).click()
      53 |   await submit(previewPage)
      54 | })
        at ./task-9.spec.js:51:47
    Error Context: test-results/task-9-RatingQuestion-preview-submit-chromium/error-context.md
  2 failed
    [chromium] › test/task-9.spec.js:39:1 › RatingQuestion preview submit ──────────────────────────
    [chromium] › test/task-9.spec.js:56:1 › RatingQuestion edit design to preview ──────────────────
  33 passed (31.8s)



#### 2nd Attempt ✅
        
*Description:*
Class RatingQuestion (file 'common/RatingQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), starCount (number, default 5). Add a button (class 'add-rating') in 'common/SurveyDesign.js', and click it to create a RatingQuestion (random title, unique name) whose root is prepended to the form. Add a config panel checkbox (class 'q-starCount') associated with 'RatingQuestion.starCount'. Highlight star options (class 'option') up to the clicked star option, and get the rating value (stored in param-named control) from 0 to 1.
        

*Screenshot:*
![screenshot-task-9-1](./task-9-2.png)

        
    
*Request (8649 inputTokens):*
        
```json
{
  "files": {
    "common/MultiSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.value = index;\n            checkbox.id = `${this.name}-${index}`;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(checkbox);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(checkbox);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n}",
    "common/OpenQuestion.js": "import { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n    constructor(title, name, preview = false, isMultilines = false) {\n        super(title, name, preview);\n        this.isMultilines = isMultilines;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        const input = document.createElement(this.isMultilines ? 'textarea' : 'input');\n        if (!this.isMultilines) {\n            input.type = 'text';\n        }\n        input.name = this.name;\n        input.id = this.name;\n        \n        // Add event listeners to prevent line breaks in single-line mode\n        if (!this.isMultilines) {\n            input.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                }\n            });\n            \n            input.addEventListener('paste', (e) => {\n                e.preventDefault();\n                const paste = (e.clipboardData || window.clipboardData).getData('text');\n                const cleanedPaste = paste.replace(/\\r?\\n|\\r/g, '');\n                const start = input.selectionStart;\n                const end = input.selectionEnd;\n                const currentValue = input.value;\n                input.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);\n                input.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);\n            });\n        }\n        \n        body.appendChild(input);\n        \n        if (!preview) {\n            const config = this.root.querySelector('.q-config');\n            \n            const checkboxLabel = document.createElement('label');\n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.className = 'q-multilines';\n            checkbox.checked = this.isMultilines;\n            checkbox.addEventListener('change', () => {\n                this.isMultilines = checkbox.checked;\n                this.updateInputType();\n            });\n            \n            checkboxLabel.appendChild(checkbox);\n            checkboxLabel.appendChild(document.createTextNode(' Multilines'));\n            \n            config.insertBefore(checkboxLabel, config.firstChild);\n        }\n    }\n    \n    updateInputType() {\n        const body = this.root.querySelector('.q-body');\n        const oldInput = body.querySelector('input, textarea');\n        const value = oldInput.value;\n        \n        const newInput = document.createElement(this.isMultilines ? 'textarea' : 'input');\n        if (!this.isMultilines) {\n            newInput.type = 'text';\n        }\n        newInput.name = this.name;\n        newInput.id = this.name;\n        \n        // Clean value if switching to single-line mode\n        if (!this.isMultilines) {\n            newInput.value = value.replace(/\\r?\\n|\\r/g, '');\n            \n            // Add event listeners to prevent line breaks\n            newInput.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                }\n            });\n            \n            newInput.addEventListener('paste', (e) => {\n                e.preventDefault();\n                const paste = (e.clipboardData || window.clipboardData).getData('text');\n                const cleanedPaste = paste.replace(/\\r?\\n|\\r/g, '');\n                const start = newInput.selectionStart;\n                const end = newInput.selectionEnd;\n                const currentValue = newInput.value;\n                newInput.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);\n                newInput.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);\n            });\n        } else {\n            newInput.value = value;\n        }\n        \n        body.replaceChild(newInput, oldInput);\n    }\n}",
    "common/Question.js": "export class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n        \n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        \n        if (!preview) {\n            legend.contentEditable = true;\n        }\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        const config = document.createElement('div');\n        config.className = 'q-config';\n        if (preview) {\n            config.style.display = 'none';\n        }\n        \n        const removeButton = document.createElement('button');\n        removeButton.className = 'q-remove';\n        removeButton.textContent = 'Remove';\n        removeButton.type = 'button';\n        removeButton.addEventListener('click', () => {\n            this.root.remove();\n        });\n        \n        config.appendChild(removeButton);\n        \n        this.root.appendChild(legend);\n        this.root.appendChild(body);\n        this.root.appendChild(config);\n    }\n}",
    "common/RatingQuestion.js": "import { Question } from './Question.js';\n\nexport class RatingQuestion extends Question {\n    constructor(title, name, preview = false, starCount = 5) {\n        super(title, name, preview);\n        this.starCount = starCount;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const config = this.root.querySelector('.q-config');\n            \n            const checkboxLabel = document.createElement('label');\n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.className = 'q-starCount';\n            checkbox.checked = this.starCount > 5;\n            checkbox.addEventListener('change', () => {\n                this.starCount = checkbox.checked ? 10 : 5;\n                this.renderStars();\n            });\n            \n            checkboxLabel.appendChild(checkbox);\n            checkboxLabel.appendChild(document.createTextNode(' 10 stars'));\n            \n            config.insertBefore(checkboxLabel, config.firstChild);\n        }\n        \n        this.renderStars();\n    }\n    \n    renderStars() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '0';\n        body.appendChild(hiddenInput);\n        \n        for (let i = 1; i <= this.starCount; i++) {\n            const starOption = document.createElement('span');\n            starOption.className = 'option';\n            starOption.textContent = '★';\n            starOption.style.cursor = 'pointer';\n            starOption.style.fontSize = '24px';\n            starOption.style.color = '#ccc';\n            starOption.style.marginRight = '5px';\n            \n            starOption.addEventListener('click', () => {\n                const rating = i / this.starCount;\n                hiddenInput.value = rating.toString();\n                this.highlightStars(i);\n            });\n            \n            starOption.addEventListener('mouseenter', () => {\n                this.highlightStars(i);\n            });\n            \n            body.appendChild(starOption);\n        }\n        \n        body.addEventListener('mouseleave', () => {\n            const currentRating = parseFloat(hiddenInput.value);\n            const currentStars = Math.round(currentRating * this.starCount);\n            this.highlightStars(currentStars);\n        });\n    }\n    \n    highlightStars(count) {\n        const stars = this.root.querySelectorAll('.option');\n        stars.forEach((star, index) => {\n            if (index < count) {\n                star.style.color = '#ffd700';\n            } else {\n                star.style.color = '#ccc';\n            }\n        });\n    }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.value = index;\n            radio.id = `${this.name}-${index}`;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\nimport { OpenQuestion } from './OpenQuestion.js';\nimport { RatingQuestion } from './RatingQuestion.js';\n\nexport class SurveyDesign {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.addButton = document.createElement('button');\n        this.addButton.textContent = 'Add Question';\n        this.addButton.className = 'add-question';\n        this.addButton.type = 'button';\n        \n        this.addButton.addEventListener('click', () => {\n            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'question-' + Date.now();\n            \n            const question = new Question(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addSingleButton = document.createElement('button');\n        this.addSingleButton.textContent = 'Add Single Selection';\n        this.addSingleButton.className = 'add-single';\n        this.addSingleButton.type = 'button';\n        \n        this.addSingleButton.addEventListener('click', () => {\n            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Yes', 'No', 'Maybe'],\n                ['Apple', 'Orange', 'Banana', 'Grape']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'single-' + Date.now();\n            \n            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addMultiButton = document.createElement('button');\n        this.addMultiButton.textContent = 'Add Multi Selection';\n        this.addMultiButton.className = 'add-multi';\n        this.addMultiButton.type = 'button';\n        \n        this.addMultiButton.addEventListener('click', () => {\n            const titles = ['Which colors do you like?', 'What sizes do you prefer?', 'How did you hear about us?', 'What features do you want?', 'Which topics interest you?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],\n                ['Sports', 'Music', 'Movies', 'Books', 'Travel']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'multi-' + Date.now();\n            \n            const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addOpenButton = document.createElement('button');\n        this.addOpenButton.textContent = 'Add Open Question';\n        this.addOpenButton.className = 'add-open';\n        this.addOpenButton.type = 'button';\n        \n        this.addOpenButton.addEventListener('click', () => {\n            const titles = ['Tell us about yourself', 'What are your thoughts?', 'Describe your experience', 'Any additional comments?', 'What would you improve?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'open-' + Date.now();\n            \n            const question = new OpenQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addRatingButton = document.createElement('button');\n        this.addRatingButton.textContent = 'Add Rating';\n        this.addRatingButton.className = 'add-rating';\n        this.addRatingButton.type = 'button';\n        \n        this.addRatingButton.addEventListener('click', () => {\n            const titles = ['How would you rate our service?', 'Rate your experience', 'How satisfied are you?', 'Rate this product', 'Overall rating'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'rating-' + Date.now();\n            \n            const question = new RatingQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.saveButton = document.createElement('button');\n        this.saveButton.textContent = 'Save';\n        this.saveButton.className = 'save';\n        this.saveButton.type = 'button';\n        \n        this.saveButton.addEventListener('click', () => {\n            this.saveSurveyData();\n        });\n        \n        this.previewButton = document.createElement('button');\n        this.previewButton.textContent = 'Preview';\n        this.previewButton.className = 'preview';\n        this.previewButton.type = 'button';\n        \n        this.previewButton.addEventListener('click', () => {\n            this.saveSurveyData();\n            window.open('preview.html', '_blank');\n        });\n        \n        this.form.appendChild(this.addButton);\n        this.form.appendChild(this.addSingleButton);\n        this.form.appendChild(this.addMultiButton);\n        this.form.appendChild(this.addOpenButton);\n        this.form.appendChild(this.addRatingButton);\n        this.form.appendChild(this.saveButton);\n        this.form.appendChild(this.previewButton);\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.addButton);\n    }\n    \n    saveSurveyData() {\n        const questions = [];\n        const questionElements = this.form.querySelectorAll('.q');\n        \n        questionElements.forEach(questionEl => {\n            const title = questionEl.querySelector('.q-title').textContent;\n            const name = questionEl.id;\n            let className = 'Question';\n            \n            if (questionEl.querySelector('.option')) {\n                if (questionEl.querySelector('input[type=\"radio\"]')) {\n                    className = 'SingleSelectionQuestion';\n                } else if (questionEl.querySelector('input[type=\"checkbox\"]')) {\n                    className = 'MultiSelectionQuestion';\n                } else if (questionEl.querySelector('span.option')) {\n                    className = 'RatingQuestion';\n                }\n            } else if (questionEl.querySelector('input[type=\"text\"], textarea')) {\n                className = 'OpenQuestion';\n            }\n            \n            const questionData = {\n                className: className,\n                title: title,\n                name: name\n            };\n            \n            if (className === 'SingleSelectionQuestion' || className === 'MultiSelectionQuestion') {\n                const options = [];\n                const optionElements = questionEl.querySelectorAll('.option-text');\n                optionElements.forEach(optionEl => {\n                    options.push(optionEl.textContent);\n                });\n                questionData.options = options;\n            }\n            \n            if (className === 'OpenQuestion') {\n                const isMultilines = questionEl.querySelector('textarea') !== null;\n                questionData.isMultilines = isMultilines;\n            }\n            \n            if (className === 'RatingQuestion') {\n                const starCount = questionEl.querySelectorAll('span.option').length;\n                questionData.starCount = starCount;\n            }\n            \n            questions.push(questionData);\n        });\n        \n        const surveyData = {\n            title: this.title,\n            questions: questions\n        };\n        \n        localStorage.setItem('data', JSON.stringify(surveyData));\n    }\n}",
    "common/SurveyPreview.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\nimport { OpenQuestion } from './OpenQuestion.js';\nimport { RatingQuestion } from './RatingQuestion.js';\n\nexport class SurveyPreview {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.loadSurveyData();\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.form.lastElementChild);\n    }\n    \n    loadSurveyData() {\n        const data = localStorage.getItem('data');\n        if (data) {\n            const surveyData = JSON.parse(data);\n            \n            surveyData.questions.forEach(questionData => {\n                let question;\n                if (questionData.className === 'SingleSelectionQuestion') {\n                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'MultiSelectionQuestion') {\n                    question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'OpenQuestion') {\n                    question = new OpenQuestion(questionData.title, questionData.name, true, questionData.isMultilines || false);\n                } else if (questionData.className === 'RatingQuestion') {\n                    question = new RatingQuestion(questionData.title, questionData.name, true, questionData.starCount || 5);\n                } else {\n                    question = new Question(questionData.title, questionData.name, true);\n                }\n                this.appendQuestion(question);\n            });\n        }\n    }\n}",
    "design.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\nconsole.log('Design page loaded');\n\nconst surveyDesign = new SurveyDesign('form', 'Survey Design');",
    "preview.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}\n\nbutton {\n    padding: 10px 20px;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 3px;\n    cursor: pointer;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "import { SurveyPreview } from './common/SurveyPreview.js';\n\nconsole.log('Preview page loaded');\n\nconst surveyPreview = new SurveyPreview('form', 'Survey Preview');"
  },
  "type": "normal",
  "task": "Class RatingQuestion (file 'common/RatingQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), starCount (number, default 5). Add a button (class 'add-rating') in 'common/SurveyDesign.js', and click it to create a RatingQuestion (random title, unique name) whose root is prepended to the form. Add a config panel checkbox (class 'q-starCount') associated with 'RatingQuestion.starCount'. Highlight star options (class 'option') up to the clicked star option, and get the rating value (stored in param-named control) from 0 to 1.",
  "error": "> @web-bench/survey@0.0.1 test\n> npx @web-bench/test-util 9\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec \nRunning 35 tests using 6 workers\n  1) [chromium] › test/task-9.spec.js:56:1 › RatingQuestion edit design to preview ─────────────────\n    Error: expect(locator).toHaveValue(expected) failed\n    Locator:  locator('.q-starCount')\n    Expected: \"5\"\n    Received: \"on\"\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveValue\" with timeout 5000ms\n      - waiting for locator('.q-starCount')\n        9 × locator resolved to <input type=\"checkbox\" class=\"q-starCount\"/>\n          - unexpected value \"on\"\n      60 |   // edit option\n      61 |   await expect(designPage.locator('.option')).toHaveCount(5)\n    > 62 |   await expect(designPage.locator('.q-starCount')).toHaveValue('5')\n         |                                                    ^\n      63 |   await designPage.locator('.q-starCount').fill('10')\n      64 |   await designPage.locator('.q-starCount').blur()\n      65 |   await expect(designPage.locator('.option')).toHaveCount(10)\n        at ./task-9.spec.js:62:52\n    Error Context: test-results/task-9-RatingQuestion-edit-design-to-preview-chromium/error-context.md\n  2) [chromium] › test/task-9.spec.js:39:1 › RatingQuestion preview submit ─────────────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.click: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('.option').nth(4)\n      49 |     await expect(parseFloat(searchParams.get(name) ?? '0')).toBeCloseTo(0.6)\n      50 |   })\n    > 51 |   await previewPage.locator(`.option`).nth(4).click()\n         |                                               ^\n      52 |   await previewPage.locator(`.option`).nth(2).click()\n      53 |   await submit(previewPage)\n      54 | })\n        at ./task-9.spec.js:51:47\n    Error Context: test-results/task-9-RatingQuestion-preview-submit-chromium/error-context.md\n  2 failed\n    [chromium] › test/task-9.spec.js:39:1 › RatingQuestion preview submit ──────────────────────────\n    [chromium] › test/task-9.spec.js:56:1 › RatingQuestion edit design to preview ──────────────────\n  33 passed (31.8s)"
}
```
        
        
*Response (6975 outputTokens):*


```js
common/MultiSelectionQuestion.js
import { Question } from './Question.js';

export class MultiSelectionQuestion extends Question {
    constructor(title, name, preview = false, options = []) {
        super(title, name, preview);
        this.options = options;
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const addOptionButton = document.createElement('button');
            addOptionButton.className = 'add-option';
            addOptionButton.textContent = 'Add Option';
            addOptionButton.type = 'button';
            addOptionButton.addEventListener('click', () => {
                this.addOption('New Option');
            });
            
            const config = this.root.querySelector('.q-config');
            config.insertBefore(addOptionButton, config.firstChild);
        }
        
        this.renderOptions();
    }
    
    addOption(text) {
        this.options.push(text);
        this.renderOptions();
    }
    
    removeOption(index) {
        this.options.splice(index, 1);
        this.renderOptions();
    }
    
    renderOptions() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';
        
        this.options.forEach((option, index) => {
            const optionRow = document.createElement('div');
            optionRow.className = 'option';
            
            const checkbox = document.createElement('input');
            checkbox.type = 'checkbox';
            checkbox.name = this.name;
            checkbox.value = index;
            checkbox.id = `${this.name}-${index}`;
            
            const label = document.createElement('label');
            label.htmlFor = `${this.name}-${index}`;
            
            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = option;
            
            if (!this.preview) {
                optionText.contentEditable = true;
                optionText.addEventListener('blur', () => {
                    this.options[index] = optionText.textContent;
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-option';
                removeButton.textContent = 'Remove';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeOption(index);
                });
                
                label.appendChild(checkbox);
                label.appendChild(optionText);
                optionRow.appendChild(label);
                optionRow.appendChild(removeButton);
            } else {
                label.appendChild(checkbox);
                label.appendChild(optionText);
                optionRow.appendChild(label);
            }
            
            body.appendChild(optionRow);
        });
    }
}
```
  
  

```js
common/OpenQuestion.js
import { Question } from './Question.js';

export class OpenQuestion extends Question {
    constructor(title, name, preview = false, isMultilines = false) {
        super(title, name, preview);
        this.isMultilines = isMultilines;
        
        const body = this.root.querySelector('.q-body');
        
        const input = document.createElement(this.isMultilines ? 'textarea' : 'input');
        if (!this.isMultilines) {
            input.type = 'text';
        }
        input.name = this.name;
        input.id = this.name;
        
        // Add event listeners to prevent line breaks in single-line mode
        if (!this.isMultilines) {
            input.addEventListener('keydown', (e) => {
                if (e.key === 'Enter') {
                    e.preventDefault();
                }
            });
            
            input.addEventListener('paste', (e) => {
                e.preventDefault();
                const paste = (e.clipboardData || window.clipboardData).getData('text');
                const cleanedPaste = paste.replace(/\r?\n|\r/g, '');
                const start = input.selectionStart;
                const end = input.selectionEnd;
                const currentValue = input.value;
                input.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);
                input.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);
            });
        }
        
        body.appendChild(input);
        
        if (!preview) {
            const config = this.root.querySelector('.q-config');
            
            const checkboxLabel = document.createElement('label');
            const checkbox = document.createElement('input');
            checkbox.type = 'checkbox';
            checkbox.className = 'q-multilines';
            checkbox.checked = this.isMultilines;
            checkbox.addEventListener('change', () => {
                this.isMultilines = checkbox.checked;
                this.updateInputType();
            });
            
            checkboxLabel.appendChild(checkbox);
            checkboxLabel.appendChild(document.createTextNode(' Multilines'));
            
            config.insertBefore(checkboxLabel, config.firstChild);
        }
    }
    
    updateInputType() {
        const body = this.root.querySelector('.q-body');
        const oldInput = body.querySelector('input, textarea');
        const value = oldInput.value;
        
        const newInput = document.createElement(this.isMultilines ? 'textarea' : 'input');
        if (!this.isMultilines) {
            newInput.type = 'text';
        }
        newInput.name = this.name;
        newInput.id = this.name;
        
        // Clean value if switching to single-line mode
        if (!this.isMultilines) {
            newInput.value = value.replace(/\r?\n|\r/g, '');
            
            // Add event listeners to prevent line breaks
            newInput.addEventListener('keydown', (e) => {
                if (e.key === 'Enter') {
                    e.preventDefault();
                }
            });
            
            newInput.addEventListener('paste', (e) => {
                e.preventDefault();
                const paste = (e.clipboardData || window.clipboardData).getData('text');
                const cleanedPaste = paste.replace(/\r?\n|\r/g, '');
                const start = newInput.selectionStart;
                const end = newInput.selectionEnd;
                const currentValue = newInput.value;
                newInput.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);
                newInput.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);
            });
        } else {
            newInput.value = value;
        }
        
        body.replaceChild(newInput, oldInput);
    }
}
```
  
  

```js
common/Question.js
export class Question {
    constructor(title, name, preview = false) {
        this.title = title;
        this.name = name;
        this.preview = preview;
        
        this.root = document.createElement('fieldset');
        this.root.className = 'q';
        this.root.id = name;
        
        const legend = document.createElement('legend');
        legend.className = 'q-title';
        legend.textContent = title;
        
        if (!preview) {
            legend.contentEditable = true;
        }
        
        const body = document.createElement('div');
        body.className = 'q-body';
        
        const config = document.createElement('div');
        config.className = 'q-config';
        if (preview) {
            config.style.display = 'none';
        }
        
        const removeButton = document.createElement('button');
        removeButton.className = 'q-remove';
        removeButton.textContent = 'Remove';
        removeButton.type = 'button';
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
  
  

```js
common/RatingQuestion.js
import { Question } from './Question.js';

export class RatingQuestion extends Question {
    constructor(title, name, preview = false, starCount = 5) {
        super(title, name, preview);
        this.starCount = starCount;
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const config = this.root.querySelector('.q-config');
            
            const starCountInput = document.createElement('input');
            starCountInput.type = 'number';
            starCountInput.className = 'q-starCount';
            starCountInput.value = this.starCount.toString();
            starCountInput.min = '1';
            starCountInput.max = '10';
            starCountInput.addEventListener('change', () => {
                this.starCount = parseInt(starCountInput.value) || 5;
                this.renderStars();
            });
            
            const starCountLabel = document.createElement('label');
            starCountLabel.textContent = 'Star Count: ';
            starCountLabel.appendChild(starCountInput);
            
            config.insertBefore(starCountLabel, config.firstChild);
        }
        
        this.renderStars();
    }
    
    renderStars() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';
        
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = this.name;
        hiddenInput.value = '0';
        body.appendChild(hiddenInput);
        
        for (let i = 1; i <= this.starCount; i++) {
            const starOption = document.createElement('span');
            starOption.className = 'option';
            starOption.textContent = '★';
            starOption.style.cursor = 'pointer';
            starOption.style.fontSize = '24px';
            starOption.style.color = '#ccc';
            starOption.style.marginRight = '5px';
            
            starOption.addEventListener('click', () => {
                const rating = i / this.starCount;
                hiddenInput.value = rating.toString();
                this.highlightStars(i);
            });
            
            starOption.addEventListener('mouseenter', () => {
                this.highlightStars(i);
            });
            
            body.appendChild(starOption);
        }
        
        body.addEventListener('mouseleave', () => {
            const currentRating = parseFloat(hiddenInput.value);
            const currentStars = Math.round(currentRating * this.starCount);
            this.highlightStars(currentStars);
        });
    }
    
    highlightStars(count) {
        const stars = this.root.querySelectorAll('.option');
        stars.forEach((star, index) => {
            if (index < count) {
                star.style.color = '#ffd700';
            } else {
                star.style.color = '#ccc';
            }
        });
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
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const addOptionButton = document.createElement('button');
            addOptionButton.className = 'add-option';
            addOptionButton.textContent = 'Add Option';
            addOptionButton.type = 'button';
            addOptionButton.addEventListener('click', () => {
                this.addOption('New Option');
            });
            
            const config = this.root.querySelector('.q-config');
            config.insertBefore(addOptionButton, config.firstChild);
        }
        
        this.renderOptions();
    }
    
    addOption(text) {
        this.options.push(text);
        this.renderOptions();
    }
    
    removeOption(index) {
        this.options.splice(index, 1);
        this.renderOptions();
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
            radio.id = `${this.name}-${index}`;
            
            const label = document.createElement('label');
            label.htmlFor = `${this.name}-${index}`;
            
            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = option;
            
            if (!this.preview) {
                optionText.contentEditable = true;
                optionText.addEventListener('blur', () => {
                    this.options[index] = optionText.textContent;
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-option';
                removeButton.textContent = 'Remove';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeOption(index);
                });
                
                label.appendChild(radio);
                label.appendChild(optionText);
                optionRow.appendChild(label);
                optionRow.appendChild(removeButton);
            } else {
                label.appendChild(radio);
                label.appendChild(optionText);
                optionRow.appendChild(label);
            }
            
            body.appendChild(optionRow);
        });
    }
}
```
  
  

```js
common/SurveyDesign.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';
import { OpenQuestion } from './OpenQuestion.js';
import { RatingQuestion } from './RatingQuestion.js';

export class SurveyDesign {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.addButton = document.createElement('button');
        this.addButton.textContent = 'Add Question';
        this.addButton.className = 'add-question';
        this.addButton.type = 'button';
        
        this.addButton.addEventListener('click', () => {
            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'question-' + Date.now();
            
            const question = new Question(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addSingleButton = document.createElement('button');
        this.addSingleButton.textContent = 'Add Single Selection';
        this.addSingleButton.className = 'add-single';
        this.addSingleButton.type = 'button';
        
        this.addSingleButton.addEventListener('click', () => {
            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Yes', 'No', 'Maybe'],
                ['Apple', 'Orange', 'Banana', 'Grape']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'single-' + Date.now();
            
            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addMultiButton = document.createElement('button');
        this.addMultiButton.textContent = 'Add Multi Selection';
        this.addMultiButton.className = 'add-multi';
        this.addMultiButton.type = 'button';
        
        this.addMultiButton.addEventListener('click', () => {
            const titles = ['Which colors do you like?', 'What sizes do you prefer?', 'How did you hear about us?', 'What features do you want?', 'Which topics interest you?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],
                ['Sports', 'Music', 'Movies', 'Books', 'Travel']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'multi-' + Date.now();
            
            const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addOpenButton = document.createElement('button');
        this.addOpenButton.textContent = 'Add Open Question';
        this.addOpenButton.className = 'add-open';
        this.addOpenButton.type = 'button';
        
        this.addOpenButton.addEventListener('click', () => {
            const titles = ['Tell us about yourself', 'What are your thoughts?', 'Describe your experience', 'Any additional comments?', 'What would you improve?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'open-' + Date.now();
            
            const question = new OpenQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addRatingButton = document.createElement('button');
        this.addRatingButton.textContent = 'Add Rating';
        this.addRatingButton.className = 'add-rating';
        this.addRatingButton.type = 'button';
        
        this.addRatingButton.addEventListener('click', () => {
            const titles = ['How would you rate our service?', 'Rate your experience', 'How satisfied are you?', 'Rate this product', 'Overall rating'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'rating-' + Date.now();
            
            const question = new RatingQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.saveButton = document.createElement('button');
        this.saveButton.textContent = 'Save';
        this.saveButton.className = 'save';
        this.saveButton.type = 'button';
        
        this.saveButton.addEventListener('click', () => {
            this.saveSurveyData();
        });
        
        this.previewButton = document.createElement('button');
        this.previewButton.textContent = 'Preview';
        this.previewButton.className = 'preview';
        this.previewButton.type = 'button';
        
        this.previewButton.addEventListener('click', () => {
            this.saveSurveyData();
            window.open('preview.html', '_blank');
        });
        
        this.form.appendChild(this.addButton);
        this.form.appendChild(this.addSingleButton);
        this.form.appendChild(this.addMultiButton);
        this.form.appendChild(this.addOpenButton);
        this.form.appendChild(this.addRatingButton);
        this.form.appendChild(this.saveButton);
        this.form.appendChild(this.previewButton);
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.addButton);
    }
    
    saveSurveyData() {
        const questions = [];
        const questionElements = this.form.querySelectorAll('.q');
        
        questionElements.forEach(questionEl => {
            const title = questionEl.querySelector('.q-title').textContent;
            const name = questionEl.id;
            let className = 'Question';
            
            if (questionEl.querySelector('.option')) {
                if (questionEl.querySelector('input[type="radio"]')) {
                    className = 'SingleSelectionQuestion';
                } else if (questionEl.querySelector('input[type="checkbox"]')) {
                    className = 'MultiSelectionQuestion';
                } else if (questionEl.querySelector('span.option')) {
                    className = 'RatingQuestion';
                }
            } else if (questionEl.querySelector('input[type="text"], textarea')) {
                className = 'OpenQuestion';
            }
            
            const questionData = {
                className: className,
                title: title,
                name: name
            };
            
            if (className === 'SingleSelectionQuestion' || className === 'MultiSelectionQuestion') {
                const options = [];
                const optionElements = questionEl.querySelectorAll('.option-text');
                optionElements.forEach(optionEl => {
                    options.push(optionEl.textContent);
                });
                questionData.options = options;
            }
            
            if (className === 'OpenQuestion') {
                const isMultilines = questionEl.querySelector('textarea') !== null;
                questionData.isMultilines = isMultilines;
            }
            
            if (className === 'RatingQuestion') {
                const starCount = questionEl.querySelectorAll('span.option').length;
                questionData.starCount = starCount;
            }
            
            questions.push(questionData);
        });
        
        const surveyData = {
            title: this.title,
            questions: questions
        };
        
        localStorage.setItem('data', JSON.stringify(surveyData));
    }
}
```
  
  

```js
common/SurveyPreview.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';
import { OpenQuestion } from './OpenQuestion.js';
import { RatingQuestion } from './RatingQuestion.js';

export class SurveyPreview {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.loadSurveyData();
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.form.lastElementChild);
    }
    
    loadSurveyData() {
        const data = localStorage.getItem('data');
        if (data) {
            const surveyData = JSON.parse(data);
            
            surveyData.questions.forEach(questionData => {
                let question;
                if (questionData.className === 'SingleSelectionQuestion') {
                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'MultiSelectionQuestion') {
                    question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'OpenQuestion') {
                    question = new OpenQuestion(questionData.title, questionData.name, true, questionData.isMultilines || false);
                } else if (questionData.className === 'RatingQuestion') {
                    question = new RatingQuestion(questionData.title, questionData.name, true, questionData.starCount || 5);
                } else {
                    question = new Question(questionData.title, questionData.name, true);
                }
                this.appendQuestion(question);
            });
        }
    }
}
```
  
  

```css
design.css
body {
    margin: 0;
    padding: 20px;
    font-family: Arial, sans-serif;
}

form {
    max-width: 400px;
    margin: 0 auto;
    padding: 20px;
    border: 1px solid #ccc;
    border-radius: 5px;
}
```
  
  

```html
design.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Design</title>
    <link rel="stylesheet" href="design.css">
</head>
<body>
    <form></form>
    <script type="module" src="design.js"></script>
</body>
</html>
```
  
  

```js
design.js
import { SurveyDesign } from './common/SurveyDesign.js';

console.log('Design page loaded');

const surveyDesign = new SurveyDesign('form', 'Survey Design');
```
  
  

```css
preview.css
body {
    margin: 0;
    padding: 20px;
    font-family: Arial, sans-serif;
}

form {
    max-width: 400px;
    margin: 0 auto;
    padding: 20px;
    border: 1px solid #ccc;
    border-radius: 5px;
}

button {
    padding: 10px 20px;
    background-color: #007bff;
    color: white;
    border: none;
    border-radius: 3px;
    cursor: pointer;
}

button:hover {
    background-color: #0056b3;
}
```
  
  

```html
preview.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Preview</title>
    <link rel="stylesheet" href="preview.css">
</head>
<body>
    <form action="submit">
        <button type="submit">Submit</button>
    </form>
    <script type="module" src="preview.js"></script>
</body>
</html>
```
  
  

```js
preview.js
import { SurveyPreview } from './common/SurveyPreview.js';

console.log('Preview page loaded');

const surveyPreview = new SurveyPreview('form', 'Survey Preview');
```
  
  





			  
			  

### task-10
				
#### 1st Attempt ❌
        
*Description:*
Class RankingQuestion (file 'common/RankingQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), options (string array). Add a button (class 'add-ranking') in 'common/SurveyDesign.js', and click it to create a RankingQuestion (random title, unique name and 3 random options) whose root is prepended to the form. Click config panel button (class 'add-option') to add an option. In design page, each option row (class 'option'), user can click button (class 'remove-option') to remove an option, click option text (class 'option-text') to edit it in place. In preview page, insert after the target option (class 'option') when dragging the source option to drop into the target one; Store comma separated option indices in param-named control.
        

*Screenshot:*
![screenshot-task-10-0](./task-10-1.png)

        
    
*Request (7821 inputTokens):*
        
```json
{
  "files": {
    "common/MultiSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.value = index;\n            checkbox.id = `${this.name}-${index}`;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(checkbox);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(checkbox);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n}",
    "common/OpenQuestion.js": "import { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n    constructor(title, name, preview = false, isMultilines = false) {\n        super(title, name, preview);\n        this.isMultilines = isMultilines;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        const input = document.createElement(this.isMultilines ? 'textarea' : 'input');\n        if (!this.isMultilines) {\n            input.type = 'text';\n        }\n        input.name = this.name;\n        input.id = this.name;\n        \n        // Add event listeners to prevent line breaks in single-line mode\n        if (!this.isMultilines) {\n            input.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                }\n            });\n            \n            input.addEventListener('paste', (e) => {\n                e.preventDefault();\n                const paste = (e.clipboardData || window.clipboardData).getData('text');\n                const cleanedPaste = paste.replace(/\\r?\\n|\\r/g, '');\n                const start = input.selectionStart;\n                const end = input.selectionEnd;\n                const currentValue = input.value;\n                input.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);\n                input.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);\n            });\n        }\n        \n        body.appendChild(input);\n        \n        if (!preview) {\n            const config = this.root.querySelector('.q-config');\n            \n            const checkboxLabel = document.createElement('label');\n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.className = 'q-multilines';\n            checkbox.checked = this.isMultilines;\n            checkbox.addEventListener('change', () => {\n                this.isMultilines = checkbox.checked;\n                this.updateInputType();\n            });\n            \n            checkboxLabel.appendChild(checkbox);\n            checkboxLabel.appendChild(document.createTextNode(' Multilines'));\n            \n            config.insertBefore(checkboxLabel, config.firstChild);\n        }\n    }\n    \n    updateInputType() {\n        const body = this.root.querySelector('.q-body');\n        const oldInput = body.querySelector('input, textarea');\n        const value = oldInput.value;\n        \n        const newInput = document.createElement(this.isMultilines ? 'textarea' : 'input');\n        if (!this.isMultilines) {\n            newInput.type = 'text';\n        }\n        newInput.name = this.name;\n        newInput.id = this.name;\n        \n        // Clean value if switching to single-line mode\n        if (!this.isMultilines) {\n            newInput.value = value.replace(/\\r?\\n|\\r/g, '');\n            \n            // Add event listeners to prevent line breaks\n            newInput.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                }\n            });\n            \n            newInput.addEventListener('paste', (e) => {\n                e.preventDefault();\n                const paste = (e.clipboardData || window.clipboardData).getData('text');\n                const cleanedPaste = paste.replace(/\\r?\\n|\\r/g, '');\n                const start = newInput.selectionStart;\n                const end = newInput.selectionEnd;\n                const currentValue = newInput.value;\n                newInput.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);\n                newInput.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);\n            });\n        } else {\n            newInput.value = value;\n        }\n        \n        body.replaceChild(newInput, oldInput);\n    }\n}",
    "common/Question.js": "export class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n        \n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        \n        if (!preview) {\n            legend.contentEditable = true;\n        }\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        const config = document.createElement('div');\n        config.className = 'q-config';\n        if (preview) {\n            config.style.display = 'none';\n        }\n        \n        const removeButton = document.createElement('button');\n        removeButton.className = 'q-remove';\n        removeButton.textContent = 'Remove';\n        removeButton.type = 'button';\n        removeButton.addEventListener('click', () => {\n            this.root.remove();\n        });\n        \n        config.appendChild(removeButton);\n        \n        this.root.appendChild(legend);\n        this.root.appendChild(body);\n        this.root.appendChild(config);\n    }\n}",
    "common/RatingQuestion.js": "import { Question } from './Question.js';\n\nexport class RatingQuestion extends Question {\n    constructor(title, name, preview = false, starCount = 5) {\n        super(title, name, preview);\n        this.starCount = starCount;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const config = this.root.querySelector('.q-config');\n            \n            const starCountInput = document.createElement('input');\n            starCountInput.type = 'number';\n            starCountInput.className = 'q-starCount';\n            starCountInput.value = this.starCount.toString();\n            starCountInput.min = '1';\n            starCountInput.max = '10';\n            starCountInput.addEventListener('change', () => {\n                this.starCount = parseInt(starCountInput.value) || 5;\n                this.renderStars();\n            });\n            \n            const starCountLabel = document.createElement('label');\n            starCountLabel.textContent = 'Star Count: ';\n            starCountLabel.appendChild(starCountInput);\n            \n            config.insertBefore(starCountLabel, config.firstChild);\n        }\n        \n        this.renderStars();\n    }\n    \n    renderStars() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '0';\n        body.appendChild(hiddenInput);\n        \n        for (let i = 1; i <= this.starCount; i++) {\n            const starOption = document.createElement('span');\n            starOption.className = 'option';\n            starOption.textContent = '★';\n            starOption.style.cursor = 'pointer';\n            starOption.style.fontSize = '24px';\n            starOption.style.color = '#ccc';\n            starOption.style.marginRight = '5px';\n            \n            starOption.addEventListener('click', () => {\n                const rating = i / this.starCount;\n                hiddenInput.value = rating.toString();\n                this.highlightStars(i);\n            });\n            \n            starOption.addEventListener('mouseenter', () => {\n                this.highlightStars(i);\n            });\n            \n            body.appendChild(starOption);\n        }\n        \n        body.addEventListener('mouseleave', () => {\n            const currentRating = parseFloat(hiddenInput.value);\n            const currentStars = Math.round(currentRating * this.starCount);\n            this.highlightStars(currentStars);\n        });\n    }\n    \n    highlightStars(count) {\n        const stars = this.root.querySelectorAll('.option');\n        stars.forEach((star, index) => {\n            if (index < count) {\n                star.style.color = '#ffd700';\n            } else {\n                star.style.color = '#ccc';\n            }\n        });\n    }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.value = index;\n            radio.id = `${this.name}-${index}`;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\nimport { OpenQuestion } from './OpenQuestion.js';\nimport { RatingQuestion } from './RatingQuestion.js';\n\nexport class SurveyDesign {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.addButton = document.createElement('button');\n        this.addButton.textContent = 'Add Question';\n        this.addButton.className = 'add-question';\n        this.addButton.type = 'button';\n        \n        this.addButton.addEventListener('click', () => {\n            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'question-' + Date.now();\n            \n            const question = new Question(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addSingleButton = document.createElement('button');\n        this.addSingleButton.textContent = 'Add Single Selection';\n        this.addSingleButton.className = 'add-single';\n        this.addSingleButton.type = 'button';\n        \n        this.addSingleButton.addEventListener('click', () => {\n            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Yes', 'No', 'Maybe'],\n                ['Apple', 'Orange', 'Banana', 'Grape']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'single-' + Date.now();\n            \n            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addMultiButton = document.createElement('button');\n        this.addMultiButton.textContent = 'Add Multi Selection';\n        this.addMultiButton.className = 'add-multi';\n        this.addMultiButton.type = 'button';\n        \n        this.addMultiButton.addEventListener('click', () => {\n            const titles = ['Which colors do you like?', 'What sizes do you prefer?', 'How did you hear about us?', 'What features do you want?', 'Which topics interest you?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],\n                ['Sports', 'Music', 'Movies', 'Books', 'Travel']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'multi-' + Date.now();\n            \n            const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addOpenButton = document.createElement('button');\n        this.addOpenButton.textContent = 'Add Open Question';\n        this.addOpenButton.className = 'add-open';\n        this.addOpenButton.type = 'button';\n        \n        this.addOpenButton.addEventListener('click', () => {\n            const titles = ['Tell us about yourself', 'What are your thoughts?', 'Describe your experience', 'Any additional comments?', 'What would you improve?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'open-' + Date.now();\n            \n            const question = new OpenQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addRatingButton = document.createElement('button');\n        this.addRatingButton.textContent = 'Add Rating';\n        this.addRatingButton.className = 'add-rating';\n        this.addRatingButton.type = 'button';\n        \n        this.addRatingButton.addEventListener('click', () => {\n            const titles = ['How would you rate our service?', 'Rate your experience', 'How satisfied are you?', 'Rate this product', 'Overall rating'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'rating-' + Date.now();\n            \n            const question = new RatingQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.saveButton = document.createElement('button');\n        this.saveButton.textContent = 'Save';\n        this.saveButton.className = 'save';\n        this.saveButton.type = 'button';\n        \n        this.saveButton.addEventListener('click', () => {\n            this.saveSurveyData();\n        });\n        \n        this.previewButton = document.createElement('button');\n        this.previewButton.textContent = 'Preview';\n        this.previewButton.className = 'preview';\n        this.previewButton.type = 'button';\n        \n        this.previewButton.addEventListener('click', () => {\n            this.saveSurveyData();\n            window.open('preview.html', '_blank');\n        });\n        \n        this.form.appendChild(this.addButton);\n        this.form.appendChild(this.addSingleButton);\n        this.form.appendChild(this.addMultiButton);\n        this.form.appendChild(this.addOpenButton);\n        this.form.appendChild(this.addRatingButton);\n        this.form.appendChild(this.saveButton);\n        this.form.appendChild(this.previewButton);\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.addButton);\n    }\n    \n    saveSurveyData() {\n        const questions = [];\n        const questionElements = this.form.querySelectorAll('.q');\n        \n        questionElements.forEach(questionEl => {\n            const title = questionEl.querySelector('.q-title').textContent;\n            const name = questionEl.id;\n            let className = 'Question';\n            \n            if (questionEl.querySelector('.option')) {\n                if (questionEl.querySelector('input[type=\"radio\"]')) {\n                    className = 'SingleSelectionQuestion';\n                } else if (questionEl.querySelector('input[type=\"checkbox\"]')) {\n                    className = 'MultiSelectionQuestion';\n                } else if (questionEl.querySelector('span.option')) {\n                    className = 'RatingQuestion';\n                }\n            } else if (questionEl.querySelector('input[type=\"text\"], textarea')) {\n                className = 'OpenQuestion';\n            }\n            \n            const questionData = {\n                className: className,\n                title: title,\n                name: name\n            };\n            \n            if (className === 'SingleSelectionQuestion' || className === 'MultiSelectionQuestion') {\n                const options = [];\n                const optionElements = questionEl.querySelectorAll('.option-text');\n                optionElements.forEach(optionEl => {\n                    options.push(optionEl.textContent);\n                });\n                questionData.options = options;\n            }\n            \n            if (className === 'OpenQuestion') {\n                const isMultilines = questionEl.querySelector('textarea') !== null;\n                questionData.isMultilines = isMultilines;\n            }\n            \n            if (className === 'RatingQuestion') {\n                const starCount = questionEl.querySelectorAll('span.option').length;\n                questionData.starCount = starCount;\n            }\n            \n            questions.push(questionData);\n        });\n        \n        const surveyData = {\n            title: this.title,\n            questions: questions\n        };\n        \n        localStorage.setItem('data', JSON.stringify(surveyData));\n    }\n}",
    "common/SurveyPreview.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\nimport { OpenQuestion } from './OpenQuestion.js';\nimport { RatingQuestion } from './RatingQuestion.js';\n\nexport class SurveyPreview {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.loadSurveyData();\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.form.lastElementChild);\n    }\n    \n    loadSurveyData() {\n        const data = localStorage.getItem('data');\n        if (data) {\n            const surveyData = JSON.parse(data);\n            \n            surveyData.questions.forEach(questionData => {\n                let question;\n                if (questionData.className === 'SingleSelectionQuestion') {\n                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'MultiSelectionQuestion') {\n                    question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'OpenQuestion') {\n                    question = new OpenQuestion(questionData.title, questionData.name, true, questionData.isMultilines || false);\n                } else if (questionData.className === 'RatingQuestion') {\n                    question = new RatingQuestion(questionData.title, questionData.name, true, questionData.starCount || 5);\n                } else {\n                    question = new Question(questionData.title, questionData.name, true);\n                }\n                this.appendQuestion(question);\n            });\n        }\n    }\n}",
    "design.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\nconsole.log('Design page loaded');\n\nconst surveyDesign = new SurveyDesign('form', 'Survey Design');",
    "preview.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}\n\nbutton {\n    padding: 10px 20px;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 3px;\n    cursor: pointer;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "import { SurveyPreview } from './common/SurveyPreview.js';\n\nconsole.log('Preview page loaded');\n\nconst surveyPreview = new SurveyPreview('form', 'Survey Preview');"
  },
  "type": "normal",
  "task": "Class RankingQuestion (file 'common/RankingQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), options (string array). Add a button (class 'add-ranking') in 'common/SurveyDesign.js', and click it to create a RankingQuestion (random title, unique name and 3 random options) whose root is prepended to the form. Click config panel button (class 'add-option') to add an option. In design page, each option row (class 'option'), user can click button (class 'remove-option') to remove an option, click option text (class 'option-text') to edit it in place. In preview page, insert after the target option (class 'option') when dragging the source option to drop into the target one; Store comma separated option indices in param-named control."
}
```
        
        
*Response (4412 outputTokens):*


```js
common/RankingQuestion.js
import { Question } from './Question.js';

export class RankingQuestion extends Question {
    constructor(title, name, preview = false, options = []) {
        super(title, name, preview);
        this.options = options;
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const addOptionButton = document.createElement('button');
            addOptionButton.className = 'add-option';
            addOptionButton.textContent = 'Add Option';
            addOptionButton.type = 'button';
            addOptionButton.addEventListener('click', () => {
                this.addOption('New Option');
            });
            
            const config = this.root.querySelector('.q-config');
            config.insertBefore(addOptionButton, config.firstChild);
        }
        
        this.renderOptions();
    }
    
    addOption(text) {
        this.options.push(text);
        this.renderOptions();
    }
    
    removeOption(index) {
        this.options.splice(index, 1);
        this.renderOptions();
    }
    
    renderOptions() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';
        
        if (this.preview) {
            const hiddenInput = document.createElement('input');
            hiddenInput.type = 'hidden';
            hiddenInput.name = this.name;
            hiddenInput.value = this.options.map((_, i) => i).join(',');
            body.appendChild(hiddenInput);
        }
        
        this.options.forEach((option, index) => {
            const optionRow = document.createElement('div');
            optionRow.className = 'option';
            optionRow.draggable = this.preview;
            optionRow.dataset.index = index;
            
            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = option;
            
            if (!this.preview) {
                optionText.contentEditable = true;
                optionText.addEventListener('blur', () => {
                    this.options[index] = optionText.textContent;
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-option';
                removeButton.textContent = 'Remove';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeOption(index);
                });
                
                optionRow.appendChild(optionText);
                optionRow.appendChild(removeButton);
            } else {
                optionRow.appendChild(optionText);
                
                optionRow.addEventListener('dragstart', (e) => {
                    e.dataTransfer.setData('text/plain', index);
                    optionRow.classList.add('dragging');
                });
                
                optionRow.addEventListener('dragend', () => {
                    optionRow.classList.remove('dragging');
                });
                
                optionRow.addEventListener('dragover', (e) => {
                    e.preventDefault();
                });
                
                optionRow.addEventListener('drop', (e) => {
                    e.preventDefault();
                    const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));
                    const targetIndex = parseInt(optionRow.dataset.index);
                    
                    if (sourceIndex !== targetIndex) {
                        const sourceOption = this.options[sourceIndex];
                        this.options.splice(sourceIndex, 1);
                        
                        const newTargetIndex = sourceIndex < targetIndex ? targetIndex : targetIndex + 1;
                        this.options.splice(newTargetIndex, 0, sourceOption);
                        
                        this.renderOptions();
                        this.updateHiddenInput();
                    }
                });
            }
            
            body.appendChild(optionRow);
        });
    }
    
    updateHiddenInput() {
        const hiddenInput = this.root.querySelector(`input[name="${this.name}"]`);
        if (hiddenInput) {
            hiddenInput.value = this.options.map((_, i) => i).join(',');
        }
    }
}
```
  
  

```js
common/SurveyDesign.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';
import { OpenQuestion } from './OpenQuestion.js';
import { RatingQuestion } from './RatingQuestion.js';
import { RankingQuestion } from './RankingQuestion.js';

export class SurveyDesign {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.addButton = document.createElement('button');
        this.addButton.textContent = 'Add Question';
        this.addButton.className = 'add-question';
        this.addButton.type = 'button';
        
        this.addButton.addEventListener('click', () => {
            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'question-' + Date.now();
            
            const question = new Question(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addSingleButton = document.createElement('button');
        this.addSingleButton.textContent = 'Add Single Selection';
        this.addSingleButton.className = 'add-single';
        this.addSingleButton.type = 'button';
        
        this.addSingleButton.addEventListener('click', () => {
            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Yes', 'No', 'Maybe'],
                ['Apple', 'Orange', 'Banana', 'Grape']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'single-' + Date.now();
            
            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addMultiButton = document.createElement('button');
        this.addMultiButton.textContent = 'Add Multi Selection';
        this.addMultiButton.className = 'add-multi';
        this.addMultiButton.type = 'button';
        
        this.addMultiButton.addEventListener('click', () => {
            const titles = ['Which colors do you like?', 'What sizes do you prefer?', 'How did you hear about us?', 'What features do you want?', 'Which topics interest you?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],
                ['Sports', 'Music', 'Movies', 'Books', 'Travel']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'multi-' + Date.now();
            
            const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addOpenButton = document.createElement('button');
        this.addOpenButton.textContent = 'Add Open Question';
        this.addOpenButton.className = 'add-open';
        this.addOpenButton.type = 'button';
        
        this.addOpenButton.addEventListener('click', () => {
            const titles = ['Tell us about yourself', 'What are your thoughts?', 'Describe your experience', 'Any additional comments?', 'What would you improve?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'open-' + Date.now();
            
            const question = new OpenQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addRatingButton = document.createElement('button');
        this.addRatingButton.textContent = 'Add Rating';
        this.addRatingButton.className = 'add-rating';
        this.addRatingButton.type = 'button';
        
        this.addRatingButton.addEventListener('click', () => {
            const titles = ['How would you rate our service?', 'Rate your experience', 'How satisfied are you?', 'Rate this product', 'Overall rating'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'rating-' + Date.now();
            
            const question = new RatingQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addRankingButton = document.createElement('button');
        this.addRankingButton.textContent = 'Add Ranking';
        this.addRankingButton.className = 'add-ranking';
        this.addRankingButton.type = 'button';
        
        this.addRankingButton.addEventListener('click', () => {
            const titles = ['Rank your preferences', 'Order by importance', 'Rank these options', 'Prioritize these items', 'Order from best to worst'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],
                ['Sports', 'Music', 'Movies', 'Books', 'Travel']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'ranking-' + Date.now();
            
            const question = new RankingQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.saveButton = document.createElement('button');
        this.saveButton.textContent = 'Save';
        this.saveButton.className = 'save';
        this.saveButton.type = 'button';
        
        this.saveButton.addEventListener('click', () => {
            this.saveSurveyData();
        });
        
        this.previewButton = document.createElement('button');
        this.previewButton.textContent = 'Preview';
        this.previewButton.className = 'preview';
        this.previewButton.type = 'button';
        
        this.previewButton.addEventListener('click', () => {
            this.saveSurveyData();
            window.open('preview.html', '_blank');
        });
        
        this.form.appendChild(this.addButton);
        this.form.appendChild(this.addSingleButton);
        this.form.appendChild(this.addMultiButton);
        this.form.appendChild(this.addOpenButton);
        this.form.appendChild(this.addRatingButton);
        this.form.appendChild(this.addRankingButton);
        this.form.appendChild(this.saveButton);
        this.form.appendChild(this.previewButton);
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.addButton);
    }
    
    saveSurveyData() {
        const questions = [];
        const questionElements = this.form.querySelectorAll('.q');
        
        questionElements.forEach(questionEl => {
            const title = questionEl.querySelector('.q-title').textContent;
            const name = questionEl.id;
            let className = 'Question';
            
            if (questionEl.querySelector('.option')) {
                if (questionEl.querySelector('input[type="radio"]')) {
                    className = 'SingleSelectionQuestion';
                } else if (questionEl.querySelector('input[type="checkbox"]')) {
                    className = 'MultiSelectionQuestion';
                } else if (questionEl.querySelector('span.option')) {
                    className = 'RatingQuestion';
                } else if (questionEl.querySelector('.option[draggable="true"]')) {
                    className = 'RankingQuestion';
                } else {
                    className = 'RankingQuestion';
                }
            } else if (questionEl.querySelector('input[type="text"], textarea')) {
                className = 'OpenQuestion';
            }
            
            const questionData = {
                className: className,
                title: title,
                name: name
            };
            
            if (className === 'SingleSelectionQuestion' || className === 'MultiSelectionQuestion' || className === 'RankingQuestion') {
                const options = [];
                const optionElements = questionEl.querySelectorAll('.option-text');
                optionElements.forEach(optionEl => {
                    options.push(optionEl.textContent);
                });
                questionData.options = options;
            }
            
            if (className === 'OpenQuestion') {
                const isMultilines = questionEl.querySelector('textarea') !== null;
                questionData.isMultilines = isMultilines;
            }
            
            if (className === 'RatingQuestion') {
                const starCount = questionEl.querySelectorAll('span.option').length;
                questionData.starCount = starCount;
            }
            
            questions.push(questionData);
        });
        
        const surveyData = {
            title: this.title,
            questions: questions
        };
        
        localStorage.setItem('data', JSON.stringify(surveyData));
    }
}
```
  
  

```js
common/SurveyPreview.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';
import { OpenQuestion } from './OpenQuestion.js';
import { RatingQuestion } from './RatingQuestion.js';
import { RankingQuestion } from './RankingQuestion.js';

export class SurveyPreview {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.loadSurveyData();
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.form.lastElementChild);
    }
    
    loadSurveyData() {
        const data = localStorage.getItem('data');
        if (data) {
            const surveyData = JSON.parse(data);
            
            surveyData.questions.forEach(questionData => {
                let question;
                if (questionData.className === 'SingleSelectionQuestion') {
                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'MultiSelectionQuestion') {
                    question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'OpenQuestion') {
                    question = new OpenQuestion(questionData.title, questionData.name, true, questionData.isMultilines || false);
                } else if (questionData.className === 'RatingQuestion') {
                    question = new RatingQuestion(questionData.title, questionData.name, true, questionData.starCount || 5);
                } else if (questionData.className === 'RankingQuestion') {
                    question = new RankingQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else {
                    question = new Question(questionData.title, questionData.name, true);
                }
                this.appendQuestion(question);
            });
        }
    }
}
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/survey@0.0.1 test
> npx @web-bench/test-util 10
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec 
Running 39 tests using 6 workers
  1) [chromium] › test/task-10.spec.js:39:1 › RankingQuestion preview submit ───────────────────────
    Error: expect(received).toBe(expected) // Object.is equality
    Expected: "1,0,2"
    Received: "0,1,2"
      47 |
      48 |   await interceptNetworkAndAbort(previewPage, async (searchParams) => {
    > 49 |     await expect(searchParams.get(name)).toBe('1,0,2')
         |                                          ^
      50 |   })
      51 |   
      52 |   const item1 = previewPage.locator('.option').nth(0)
        at tests (./task-10.spec.js:49:42)
        at ./util/index.js:25:11
    Error Context: test-results/task-10-RankingQuestion-preview-submit-chromium/error-context.md
  1 failed
    [chromium] › test/task-10.spec.js:39:1 › RankingQuestion preview submit ────────────────────────
  38 passed (4.2s)



#### 2nd Attempt ✅
        
*Description:*
Class RankingQuestion (file 'common/RankingQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), options (string array). Add a button (class 'add-ranking') in 'common/SurveyDesign.js', and click it to create a RankingQuestion (random title, unique name and 3 random options) whose root is prepended to the form. Click config panel button (class 'add-option') to add an option. In design page, each option row (class 'option'), user can click button (class 'remove-option') to remove an option, click option text (class 'option-text') to edit it in place. In preview page, insert after the target option (class 'option') when dragging the source option to drop into the target one; Store comma separated option indices in param-named control.
        

*Screenshot:*
![screenshot-task-10-1](./task-10-2.png)

        
    
*Request (9950 inputTokens):*
        
```json
{
  "files": {
    "common/MultiSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.value = index;\n            checkbox.id = `${this.name}-${index}`;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(checkbox);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(checkbox);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n}",
    "common/OpenQuestion.js": "import { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n    constructor(title, name, preview = false, isMultilines = false) {\n        super(title, name, preview);\n        this.isMultilines = isMultilines;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        const input = document.createElement(this.isMultilines ? 'textarea' : 'input');\n        if (!this.isMultilines) {\n            input.type = 'text';\n        }\n        input.name = this.name;\n        input.id = this.name;\n        \n        // Add event listeners to prevent line breaks in single-line mode\n        if (!this.isMultilines) {\n            input.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                }\n            });\n            \n            input.addEventListener('paste', (e) => {\n                e.preventDefault();\n                const paste = (e.clipboardData || window.clipboardData).getData('text');\n                const cleanedPaste = paste.replace(/\\r?\\n|\\r/g, '');\n                const start = input.selectionStart;\n                const end = input.selectionEnd;\n                const currentValue = input.value;\n                input.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);\n                input.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);\n            });\n        }\n        \n        body.appendChild(input);\n        \n        if (!preview) {\n            const config = this.root.querySelector('.q-config');\n            \n            const checkboxLabel = document.createElement('label');\n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.className = 'q-multilines';\n            checkbox.checked = this.isMultilines;\n            checkbox.addEventListener('change', () => {\n                this.isMultilines = checkbox.checked;\n                this.updateInputType();\n            });\n            \n            checkboxLabel.appendChild(checkbox);\n            checkboxLabel.appendChild(document.createTextNode(' Multilines'));\n            \n            config.insertBefore(checkboxLabel, config.firstChild);\n        }\n    }\n    \n    updateInputType() {\n        const body = this.root.querySelector('.q-body');\n        const oldInput = body.querySelector('input, textarea');\n        const value = oldInput.value;\n        \n        const newInput = document.createElement(this.isMultilines ? 'textarea' : 'input');\n        if (!this.isMultilines) {\n            newInput.type = 'text';\n        }\n        newInput.name = this.name;\n        newInput.id = this.name;\n        \n        // Clean value if switching to single-line mode\n        if (!this.isMultilines) {\n            newInput.value = value.replace(/\\r?\\n|\\r/g, '');\n            \n            // Add event listeners to prevent line breaks\n            newInput.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                }\n            });\n            \n            newInput.addEventListener('paste', (e) => {\n                e.preventDefault();\n                const paste = (e.clipboardData || window.clipboardData).getData('text');\n                const cleanedPaste = paste.replace(/\\r?\\n|\\r/g, '');\n                const start = newInput.selectionStart;\n                const end = newInput.selectionEnd;\n                const currentValue = newInput.value;\n                newInput.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);\n                newInput.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);\n            });\n        } else {\n            newInput.value = value;\n        }\n        \n        body.replaceChild(newInput, oldInput);\n    }\n}",
    "common/Question.js": "export class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n        \n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        \n        if (!preview) {\n            legend.contentEditable = true;\n        }\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        const config = document.createElement('div');\n        config.className = 'q-config';\n        if (preview) {\n            config.style.display = 'none';\n        }\n        \n        const removeButton = document.createElement('button');\n        removeButton.className = 'q-remove';\n        removeButton.textContent = 'Remove';\n        removeButton.type = 'button';\n        removeButton.addEventListener('click', () => {\n            this.root.remove();\n        });\n        \n        config.appendChild(removeButton);\n        \n        this.root.appendChild(legend);\n        this.root.appendChild(body);\n        this.root.appendChild(config);\n    }\n}",
    "common/RankingQuestion.js": "import { Question } from './Question.js';\n\nexport class RankingQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        if (this.preview) {\n            const hiddenInput = document.createElement('input');\n            hiddenInput.type = 'hidden';\n            hiddenInput.name = this.name;\n            hiddenInput.value = this.options.map((_, i) => i).join(',');\n            body.appendChild(hiddenInput);\n        }\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            optionRow.draggable = this.preview;\n            optionRow.dataset.index = index;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                optionRow.appendChild(optionText);\n                optionRow.appendChild(removeButton);\n            } else {\n                optionRow.appendChild(optionText);\n                \n                optionRow.addEventListener('dragstart', (e) => {\n                    e.dataTransfer.setData('text/plain', index);\n                    optionRow.classList.add('dragging');\n                });\n                \n                optionRow.addEventListener('dragend', () => {\n                    optionRow.classList.remove('dragging');\n                });\n                \n                optionRow.addEventListener('dragover', (e) => {\n                    e.preventDefault();\n                });\n                \n                optionRow.addEventListener('drop', (e) => {\n                    e.preventDefault();\n                    const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));\n                    const targetIndex = parseInt(optionRow.dataset.index);\n                    \n                    if (sourceIndex !== targetIndex) {\n                        const sourceOption = this.options[sourceIndex];\n                        this.options.splice(sourceIndex, 1);\n                        \n                        const newTargetIndex = sourceIndex < targetIndex ? targetIndex : targetIndex + 1;\n                        this.options.splice(newTargetIndex, 0, sourceOption);\n                        \n                        this.renderOptions();\n                        this.updateHiddenInput();\n                    }\n                });\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n    \n    updateHiddenInput() {\n        const hiddenInput = this.root.querySelector(`input[name=\"${this.name}\"]`);\n        if (hiddenInput) {\n            hiddenInput.value = this.options.map((_, i) => i).join(',');\n        }\n    }\n}",
    "common/RatingQuestion.js": "import { Question } from './Question.js';\n\nexport class RatingQuestion extends Question {\n    constructor(title, name, preview = false, starCount = 5) {\n        super(title, name, preview);\n        this.starCount = starCount;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const config = this.root.querySelector('.q-config');\n            \n            const starCountInput = document.createElement('input');\n            starCountInput.type = 'number';\n            starCountInput.className = 'q-starCount';\n            starCountInput.value = this.starCount.toString();\n            starCountInput.min = '1';\n            starCountInput.max = '10';\n            starCountInput.addEventListener('change', () => {\n                this.starCount = parseInt(starCountInput.value) || 5;\n                this.renderStars();\n            });\n            \n            const starCountLabel = document.createElement('label');\n            starCountLabel.textContent = 'Star Count: ';\n            starCountLabel.appendChild(starCountInput);\n            \n            config.insertBefore(starCountLabel, config.firstChild);\n        }\n        \n        this.renderStars();\n    }\n    \n    renderStars() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '0';\n        body.appendChild(hiddenInput);\n        \n        for (let i = 1; i <= this.starCount; i++) {\n            const starOption = document.createElement('span');\n            starOption.className = 'option';\n            starOption.textContent = '★';\n            starOption.style.cursor = 'pointer';\n            starOption.style.fontSize = '24px';\n            starOption.style.color = '#ccc';\n            starOption.style.marginRight = '5px';\n            \n            starOption.addEventListener('click', () => {\n                const rating = i / this.starCount;\n                hiddenInput.value = rating.toString();\n                this.highlightStars(i);\n            });\n            \n            starOption.addEventListener('mouseenter', () => {\n                this.highlightStars(i);\n            });\n            \n            body.appendChild(starOption);\n        }\n        \n        body.addEventListener('mouseleave', () => {\n            const currentRating = parseFloat(hiddenInput.value);\n            const currentStars = Math.round(currentRating * this.starCount);\n            this.highlightStars(currentStars);\n        });\n    }\n    \n    highlightStars(count) {\n        const stars = this.root.querySelectorAll('.option');\n        stars.forEach((star, index) => {\n            if (index < count) {\n                star.style.color = '#ffd700';\n            } else {\n                star.style.color = '#ccc';\n            }\n        });\n    }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.value = index;\n            radio.id = `${this.name}-${index}`;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\nimport { OpenQuestion } from './OpenQuestion.js';\nimport { RatingQuestion } from './RatingQuestion.js';\nimport { RankingQuestion } from './RankingQuestion.js';\n\nexport class SurveyDesign {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.addButton = document.createElement('button');\n        this.addButton.textContent = 'Add Question';\n        this.addButton.className = 'add-question';\n        this.addButton.type = 'button';\n        \n        this.addButton.addEventListener('click', () => {\n            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'question-' + Date.now();\n            \n            const question = new Question(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addSingleButton = document.createElement('button');\n        this.addSingleButton.textContent = 'Add Single Selection';\n        this.addSingleButton.className = 'add-single';\n        this.addSingleButton.type = 'button';\n        \n        this.addSingleButton.addEventListener('click', () => {\n            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Yes', 'No', 'Maybe'],\n                ['Apple', 'Orange', 'Banana', 'Grape']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'single-' + Date.now();\n            \n            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addMultiButton = document.createElement('button');\n        this.addMultiButton.textContent = 'Add Multi Selection';\n        this.addMultiButton.className = 'add-multi';\n        this.addMultiButton.type = 'button';\n        \n        this.addMultiButton.addEventListener('click', () => {\n            const titles = ['Which colors do you like?', 'What sizes do you prefer?', 'How did you hear about us?', 'What features do you want?', 'Which topics interest you?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],\n                ['Sports', 'Music', 'Movies', 'Books', 'Travel']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'multi-' + Date.now();\n            \n            const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addOpenButton = document.createElement('button');\n        this.addOpenButton.textContent = 'Add Open Question';\n        this.addOpenButton.className = 'add-open';\n        this.addOpenButton.type = 'button';\n        \n        this.addOpenButton.addEventListener('click', () => {\n            const titles = ['Tell us about yourself', 'What are your thoughts?', 'Describe your experience', 'Any additional comments?', 'What would you improve?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'open-' + Date.now();\n            \n            const question = new OpenQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addRatingButton = document.createElement('button');\n        this.addRatingButton.textContent = 'Add Rating';\n        this.addRatingButton.className = 'add-rating';\n        this.addRatingButton.type = 'button';\n        \n        this.addRatingButton.addEventListener('click', () => {\n            const titles = ['How would you rate our service?', 'Rate your experience', 'How satisfied are you?', 'Rate this product', 'Overall rating'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'rating-' + Date.now();\n            \n            const question = new RatingQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addRankingButton = document.createElement('button');\n        this.addRankingButton.textContent = 'Add Ranking';\n        this.addRankingButton.className = 'add-ranking';\n        this.addRankingButton.type = 'button';\n        \n        this.addRankingButton.addEventListener('click', () => {\n            const titles = ['Rank your preferences', 'Order by importance', 'Rank these options', 'Prioritize these items', 'Order from best to worst'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],\n                ['Sports', 'Music', 'Movies', 'Books', 'Travel']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'ranking-' + Date.now();\n            \n            const question = new RankingQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.saveButton = document.createElement('button');\n        this.saveButton.textContent = 'Save';\n        this.saveButton.className = 'save';\n        this.saveButton.type = 'button';\n        \n        this.saveButton.addEventListener('click', () => {\n            this.saveSurveyData();\n        });\n        \n        this.previewButton = document.createElement('button');\n        this.previewButton.textContent = 'Preview';\n        this.previewButton.className = 'preview';\n        this.previewButton.type = 'button';\n        \n        this.previewButton.addEventListener('click', () => {\n            this.saveSurveyData();\n            window.open('preview.html', '_blank');\n        });\n        \n        this.form.appendChild(this.addButton);\n        this.form.appendChild(this.addSingleButton);\n        this.form.appendChild(this.addMultiButton);\n        this.form.appendChild(this.addOpenButton);\n        this.form.appendChild(this.addRatingButton);\n        this.form.appendChild(this.addRankingButton);\n        this.form.appendChild(this.saveButton);\n        this.form.appendChild(this.previewButton);\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.addButton);\n    }\n    \n    saveSurveyData() {\n        const questions = [];\n        const questionElements = this.form.querySelectorAll('.q');\n        \n        questionElements.forEach(questionEl => {\n            const title = questionEl.querySelector('.q-title').textContent;\n            const name = questionEl.id;\n            let className = 'Question';\n            \n            if (questionEl.querySelector('.option')) {\n                if (questionEl.querySelector('input[type=\"radio\"]')) {\n                    className = 'SingleSelectionQuestion';\n                } else if (questionEl.querySelector('input[type=\"checkbox\"]')) {\n                    className = 'MultiSelectionQuestion';\n                } else if (questionEl.querySelector('span.option')) {\n                    className = 'RatingQuestion';\n                } else if (questionEl.querySelector('.option[draggable=\"true\"]')) {\n                    className = 'RankingQuestion';\n                } else {\n                    className = 'RankingQuestion';\n                }\n            } else if (questionEl.querySelector('input[type=\"text\"], textarea')) {\n                className = 'OpenQuestion';\n            }\n            \n            const questionData = {\n                className: className,\n                title: title,\n                name: name\n            };\n            \n            if (className === 'SingleSelectionQuestion' || className === 'MultiSelectionQuestion' || className === 'RankingQuestion') {\n                const options = [];\n                const optionElements = questionEl.querySelectorAll('.option-text');\n                optionElements.forEach(optionEl => {\n                    options.push(optionEl.textContent);\n                });\n                questionData.options = options;\n            }\n            \n            if (className === 'OpenQuestion') {\n                const isMultilines = questionEl.querySelector('textarea') !== null;\n                questionData.isMultilines = isMultilines;\n            }\n            \n            if (className === 'RatingQuestion') {\n                const starCount = questionEl.querySelectorAll('span.option').length;\n                questionData.starCount = starCount;\n            }\n            \n            questions.push(questionData);\n        });\n        \n        const surveyData = {\n            title: this.title,\n            questions: questions\n        };\n        \n        localStorage.setItem('data', JSON.stringify(surveyData));\n    }\n}",
    "common/SurveyPreview.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\nimport { OpenQuestion } from './OpenQuestion.js';\nimport { RatingQuestion } from './RatingQuestion.js';\nimport { RankingQuestion } from './RankingQuestion.js';\n\nexport class SurveyPreview {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.loadSurveyData();\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.form.lastElementChild);\n    }\n    \n    loadSurveyData() {\n        const data = localStorage.getItem('data');\n        if (data) {\n            const surveyData = JSON.parse(data);\n            \n            surveyData.questions.forEach(questionData => {\n                let question;\n                if (questionData.className === 'SingleSelectionQuestion') {\n                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'MultiSelectionQuestion') {\n                    question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'OpenQuestion') {\n                    question = new OpenQuestion(questionData.title, questionData.name, true, questionData.isMultilines || false);\n                } else if (questionData.className === 'RatingQuestion') {\n                    question = new RatingQuestion(questionData.title, questionData.name, true, questionData.starCount || 5);\n                } else if (questionData.className === 'RankingQuestion') {\n                    question = new RankingQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else {\n                    question = new Question(questionData.title, questionData.name, true);\n                }\n                this.appendQuestion(question);\n            });\n        }\n    }\n}",
    "design.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\nconsole.log('Design page loaded');\n\nconst surveyDesign = new SurveyDesign('form', 'Survey Design');",
    "preview.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}\n\nbutton {\n    padding: 10px 20px;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 3px;\n    cursor: pointer;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "import { SurveyPreview } from './common/SurveyPreview.js';\n\nconsole.log('Preview page loaded');\n\nconst surveyPreview = new SurveyPreview('form', 'Survey Preview');"
  },
  "type": "normal",
  "task": "Class RankingQuestion (file 'common/RankingQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), options (string array). Add a button (class 'add-ranking') in 'common/SurveyDesign.js', and click it to create a RankingQuestion (random title, unique name and 3 random options) whose root is prepended to the form. Click config panel button (class 'add-option') to add an option. In design page, each option row (class 'option'), user can click button (class 'remove-option') to remove an option, click option text (class 'option-text') to edit it in place. In preview page, insert after the target option (class 'option') when dragging the source option to drop into the target one; Store comma separated option indices in param-named control.",
  "error": "> @web-bench/survey@0.0.1 test\n> npx @web-bench/test-util 10\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec \nRunning 39 tests using 6 workers\n  1) [chromium] › test/task-10.spec.js:39:1 › RankingQuestion preview submit ───────────────────────\n    Error: expect(received).toBe(expected) // Object.is equality\n    Expected: \"1,0,2\"\n    Received: \"0,1,2\"\n      47 |\n      48 |   await interceptNetworkAndAbort(previewPage, async (searchParams) => {\n    > 49 |     await expect(searchParams.get(name)).toBe('1,0,2')\n         |                                          ^\n      50 |   })\n      51 |   \n      52 |   const item1 = previewPage.locator('.option').nth(0)\n        at tests (./task-10.spec.js:49:42)\n        at ./util/index.js:25:11\n    Error Context: test-results/task-10-RankingQuestion-preview-submit-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-10.spec.js:39:1 › RankingQuestion preview submit ────────────────────────\n  38 passed (4.2s)"
}
```
        
        
*Response (9420 outputTokens):*


```js
common/MultiSelectionQuestion.js
import { Question } from './Question.js';

export class MultiSelectionQuestion extends Question {
    constructor(title, name, preview = false, options = []) {
        super(title, name, preview);
        this.options = options;
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const addOptionButton = document.createElement('button');
            addOptionButton.className = 'add-option';
            addOptionButton.textContent = 'Add Option';
            addOptionButton.type = 'button';
            addOptionButton.addEventListener('click', () => {
                this.addOption('New Option');
            });
            
            const config = this.root.querySelector('.q-config');
            config.insertBefore(addOptionButton, config.firstChild);
        }
        
        this.renderOptions();
    }
    
    addOption(text) {
        this.options.push(text);
        this.renderOptions();
    }
    
    removeOption(index) {
        this.options.splice(index, 1);
        this.renderOptions();
    }
    
    renderOptions() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';
        
        this.options.forEach((option, index) => {
            const optionRow = document.createElement('div');
            optionRow.className = 'option';
            
            const checkbox = document.createElement('input');
            checkbox.type = 'checkbox';
            checkbox.name = this.name;
            checkbox.value = index;
            checkbox.id = `${this.name}-${index}`;
            
            const label = document.createElement('label');
            label.htmlFor = `${this.name}-${index}`;
            
            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = option;
            
            if (!this.preview) {
                optionText.contentEditable = true;
                optionText.addEventListener('blur', () => {
                    this.options[index] = optionText.textContent;
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-option';
                removeButton.textContent = 'Remove';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeOption(index);
                });
                
                label.appendChild(checkbox);
                label.appendChild(optionText);
                optionRow.appendChild(label);
                optionRow.appendChild(removeButton);
            } else {
                label.appendChild(checkbox);
                label.appendChild(optionText);
                optionRow.appendChild(label);
            }
            
            body.appendChild(optionRow);
        });
    }
}
```
  
  

```js
common/OpenQuestion.js
import { Question } from './Question.js';

export class OpenQuestion extends Question {
    constructor(title, name, preview = false, isMultilines = false) {
        super(title, name, preview);
        this.isMultilines = isMultilines;
        
        const body = this.root.querySelector('.q-body');
        
        const input = document.createElement(this.isMultilines ? 'textarea' : 'input');
        if (!this.isMultilines) {
            input.type = 'text';
        }
        input.name = this.name;
        input.id = this.name;
        
        // Add event listeners to prevent line breaks in single-line mode
        if (!this.isMultilines) {
            input.addEventListener('keydown', (e) => {
                if (e.key === 'Enter') {
                    e.preventDefault();
                }
            });
            
            input.addEventListener('paste', (e) => {
                e.preventDefault();
                const paste = (e.clipboardData || window.clipboardData).getData('text');
                const cleanedPaste = paste.replace(/\r?\n|\r/g, '');
                const start = input.selectionStart;
                const end = input.selectionEnd;
                const currentValue = input.value;
                input.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);
                input.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);
            });
        }
        
        body.appendChild(input);
        
        if (!preview) {
            const config = this.root.querySelector('.q-config');
            
            const checkboxLabel = document.createElement('label');
            const checkbox = document.createElement('input');
            checkbox.type = 'checkbox';
            checkbox.className = 'q-multilines';
            checkbox.checked = this.isMultilines;
            checkbox.addEventListener('change', () => {
                this.isMultilines = checkbox.checked;
                this.updateInputType();
            });
            
            checkboxLabel.appendChild(checkbox);
            checkboxLabel.appendChild(document.createTextNode(' Multilines'));
            
            config.insertBefore(checkboxLabel, config.firstChild);
        }
    }
    
    updateInputType() {
        const body = this.root.querySelector('.q-body');
        const oldInput = body.querySelector('input, textarea');
        const value = oldInput.value;
        
        const newInput = document.createElement(this.isMultilines ? 'textarea' : 'input');
        if (!this.isMultilines) {
            newInput.type = 'text';
        }
        newInput.name = this.name;
        newInput.id = this.name;
        
        // Clean value if switching to single-line mode
        if (!this.isMultilines) {
            newInput.value = value.replace(/\r?\n|\r/g, '');
            
            // Add event listeners to prevent line breaks
            newInput.addEventListener('keydown', (e) => {
                if (e.key === 'Enter') {
                    e.preventDefault();
                }
            });
            
            newInput.addEventListener('paste', (e) => {
                e.preventDefault();
                const paste = (e.clipboardData || window.clipboardData).getData('text');
                const cleanedPaste = paste.replace(/\r?\n|\r/g, '');
                const start = newInput.selectionStart;
                const end = newInput.selectionEnd;
                const currentValue = newInput.value;
                newInput.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);
                newInput.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);
            });
        } else {
            newInput.value = value;
        }
        
        body.replaceChild(newInput, oldInput);
    }
}
```
  
  

```js
common/Question.js
export class Question {
    constructor(title, name, preview = false) {
        this.title = title;
        this.name = name;
        this.preview = preview;
        
        this.root = document.createElement('fieldset');
        this.root.className = 'q';
        this.root.id = name;
        
        const legend = document.createElement('legend');
        legend.className = 'q-title';
        legend.textContent = title;
        
        if (!preview) {
            legend.contentEditable = true;
        }
        
        const body = document.createElement('div');
        body.className = 'q-body';
        
        const config = document.createElement('div');
        config.className = 'q-config';
        if (preview) {
            config.style.display = 'none';
        }
        
        const removeButton = document.createElement('button');
        removeButton.className = 'q-remove';
        removeButton.textContent = 'Remove';
        removeButton.type = 'button';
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
  
  

```js
common/RankingQuestion.js
import { Question } from './Question.js';

export class RankingQuestion extends Question {
    constructor(title, name, preview = false, options = []) {
        super(title, name, preview);
        this.options = options;
        this.currentOrder = [];
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const addOptionButton = document.createElement('button');
            addOptionButton.className = 'add-option';
            addOptionButton.textContent = 'Add Option';
            addOptionButton.type = 'button';
            addOptionButton.addEventListener('click', () => {
                this.addOption('New Option');
            });
            
            const config = this.root.querySelector('.q-config');
            config.insertBefore(addOptionButton, config.firstChild);
        }
        
        this.renderOptions();
    }
    
    addOption(text) {
        this.options.push(text);
        this.renderOptions();
    }
    
    removeOption(index) {
        this.options.splice(index, 1);
        this.renderOptions();
    }
    
    renderOptions() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';
        
        if (this.preview) {
            this.currentOrder = this.options.map((_, i) => i);
            
            const hiddenInput = document.createElement('input');
            hiddenInput.type = 'hidden';
            hiddenInput.name = this.name;
            hiddenInput.value = this.currentOrder.join(',');
            body.appendChild(hiddenInput);
        }
        
        this.options.forEach((option, index) => {
            const optionRow = document.createElement('div');
            optionRow.className = 'option';
            optionRow.draggable = this.preview;
            optionRow.dataset.index = index;
            
            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = option;
            
            if (!this.preview) {
                optionText.contentEditable = true;
                optionText.addEventListener('blur', () => {
                    this.options[index] = optionText.textContent;
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-option';
                removeButton.textContent = 'Remove';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeOption(index);
                });
                
                optionRow.appendChild(optionText);
                optionRow.appendChild(removeButton);
            } else {
                optionRow.appendChild(optionText);
                
                optionRow.addEventListener('dragstart', (e) => {
                    e.dataTransfer.setData('text/plain', index);
                    optionRow.classList.add('dragging');
                });
                
                optionRow.addEventListener('dragend', () => {
                    optionRow.classList.remove('dragging');
                });
                
                optionRow.addEventListener('dragover', (e) => {
                    e.preventDefault();
                });
                
                optionRow.addEventListener('drop', (e) => {
                    e.preventDefault();
                    const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));
                    const targetIndex = parseInt(optionRow.dataset.index);
                    
                    if (sourceIndex !== targetIndex) {
                        // Get the current order from the displayed elements
                        const displayOrder = [];
                        const displayedOptions = body.querySelectorAll('.option');
                        displayedOptions.forEach(opt => {
                            displayOrder.push(parseInt(opt.dataset.index));
                        });
                        
                        // Find positions in the current display order
                        const sourcePos = displayOrder.indexOf(sourceIndex);
                        const targetPos = displayOrder.indexOf(targetIndex);
                        
                        // Remove source from current position
                        displayOrder.splice(sourcePos, 1);
                        
                        // Insert source after target position
                        const insertPos = sourcePos < targetPos ? targetPos : targetPos + 1;
                        displayOrder.splice(insertPos, 0, sourceIndex);
                        
                        // Update currentOrder and re-render
                        this.currentOrder = displayOrder;
                        this.reorderOptions();
                        this.updateHiddenInput();
                    }
                });
            }
            
            body.appendChild(optionRow);
        });
    }
    
    reorderOptions() {
        if (!this.preview) return;
        
        const body = this.root.querySelector('.q-body');
        const hiddenInput = body.querySelector('input[type="hidden"]');
        
        // Clear body except hidden input
        const optionElements = body.querySelectorAll('.option');
        optionElements.forEach(el => el.remove());
        
        // Re-add options in new order
        this.currentOrder.forEach(originalIndex => {
            const optionRow = document.createElement('div');
            optionRow.className = 'option';
            optionRow.draggable = true;
            optionRow.dataset.index = originalIndex;
            
            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = this.options[originalIndex];
            
            optionRow.appendChild(optionText);
            
            optionRow.addEventListener('dragstart', (e) => {
                e.dataTransfer.setData('text/plain', originalIndex);
                optionRow.classList.add('dragging');
            });
            
            optionRow.addEventListener('dragend', () => {
                optionRow.classList.remove('dragging');
            });
            
            optionRow.addEventListener('dragover', (e) => {
                e.preventDefault();
            });
            
            optionRow.addEventListener('drop', (e) => {
                e.preventDefault();
                const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));
                const targetIndex = parseInt(optionRow.dataset.index);
                
                if (sourceIndex !== targetIndex) {
                    // Get the current order from the displayed elements
                    const displayOrder = [];
                    const displayedOptions = body.querySelectorAll('.option');
                    displayedOptions.forEach(opt => {
                        displayOrder.push(parseInt(opt.dataset.index));
                    });
                    
                    // Find positions in the current display order
                    const sourcePos = displayOrder.indexOf(sourceIndex);
                    const targetPos = displayOrder.indexOf(targetIndex);
                    
                    // Remove source from current position
                    displayOrder.splice(sourcePos, 1);
                    
                    // Insert source after target position
                    const insertPos = sourcePos < targetPos ? targetPos : targetPos + 1;
                    displayOrder.splice(insertPos, 0, sourceIndex);
                    
                    // Update currentOrder and re-render
                    this.currentOrder = displayOrder;
                    this.reorderOptions();
                    this.updateHiddenInput();
                }
            });
            
            body.appendChild(optionRow);
        });
    }
    
    updateHiddenInput() {
        const hiddenInput = this.root.querySelector(`input[name="${this.name}"]`);
        if (hiddenInput) {
            hiddenInput.value = this.currentOrder.join(',');
        }
    }
}
```
  
  

```js
common/RatingQuestion.js
import { Question } from './Question.js';

export class RatingQuestion extends Question {
    constructor(title, name, preview = false, starCount = 5) {
        super(title, name, preview);
        this.starCount = starCount;
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const config = this.root.querySelector('.q-config');
            
            const starCountInput = document.createElement('input');
            starCountInput.type = 'number';
            starCountInput.className = 'q-starCount';
            starCountInput.value = this.starCount.toString();
            starCountInput.min = '1';
            starCountInput.max = '10';
            starCountInput.addEventListener('change', () => {
                this.starCount = parseInt(starCountInput.value) || 5;
                this.renderStars();
            });
            
            const starCountLabel = document.createElement('label');
            starCountLabel.textContent = 'Star Count: ';
            starCountLabel.appendChild(starCountInput);
            
            config.insertBefore(starCountLabel, config.firstChild);
        }
        
        this.renderStars();
    }
    
    renderStars() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';
        
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = this.name;
        hiddenInput.value = '0';
        body.appendChild(hiddenInput);
        
        for (let i = 1; i <= this.starCount; i++) {
            const starOption = document.createElement('span');
            starOption.className = 'option';
            starOption.textContent = '★';
            starOption.style.cursor = 'pointer';
            starOption.style.fontSize = '24px';
            starOption.style.color = '#ccc';
            starOption.style.marginRight = '5px';
            
            starOption.addEventListener('click', () => {
                const rating = i / this.starCount;
                hiddenInput.value = rating.toString();
                this.highlightStars(i);
            });
            
            starOption.addEventListener('mouseenter', () => {
                this.highlightStars(i);
            });
            
            body.appendChild(starOption);
        }
        
        body.addEventListener('mouseleave', () => {
            const currentRating = parseFloat(hiddenInput.value);
            const currentStars = Math.round(currentRating * this.starCount);
            this.highlightStars(currentStars);
        });
    }
    
    highlightStars(count) {
        const stars = this.root.querySelectorAll('.option');
        stars.forEach((star, index) => {
            if (index < count) {
                star.style.color = '#ffd700';
            } else {
                star.style.color = '#ccc';
            }
        });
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
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const addOptionButton = document.createElement('button');
            addOptionButton.className = 'add-option';
            addOptionButton.textContent = 'Add Option';
            addOptionButton.type = 'button';
            addOptionButton.addEventListener('click', () => {
                this.addOption('New Option');
            });
            
            const config = this.root.querySelector('.q-config');
            config.insertBefore(addOptionButton, config.firstChild);
        }
        
        this.renderOptions();
    }
    
    addOption(text) {
        this.options.push(text);
        this.renderOptions();
    }
    
    removeOption(index) {
        this.options.splice(index, 1);
        this.renderOptions();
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
            radio.id = `${this.name}-${index}`;
            
            const label = document.createElement('label');
            label.htmlFor = `${this.name}-${index}`;
            
            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = option;
            
            if (!this.preview) {
                optionText.contentEditable = true;
                optionText.addEventListener('blur', () => {
                    this.options[index] = optionText.textContent;
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-option';
                removeButton.textContent = 'Remove';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeOption(index);
                });
                
                label.appendChild(radio);
                label.appendChild(optionText);
                optionRow.appendChild(label);
                optionRow.appendChild(removeButton);
            } else {
                label.appendChild(radio);
                label.appendChild(optionText);
                optionRow.appendChild(label);
            }
            
            body.appendChild(optionRow);
        });
    }
}
```
  
  

```js
common/SurveyDesign.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';
import { OpenQuestion } from './OpenQuestion.js';
import { RatingQuestion } from './RatingQuestion.js';
import { RankingQuestion } from './RankingQuestion.js';

export class SurveyDesign {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.addButton = document.createElement('button');
        this.addButton.textContent = 'Add Question';
        this.addButton.className = 'add-question';
        this.addButton.type = 'button';
        
        this.addButton.addEventListener('click', () => {
            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'question-' + Date.now();
            
            const question = new Question(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addSingleButton = document.createElement('button');
        this.addSingleButton.textContent = 'Add Single Selection';
        this.addSingleButton.className = 'add-single';
        this.addSingleButton.type = 'button';
        
        this.addSingleButton.addEventListener('click', () => {
            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Yes', 'No', 'Maybe'],
                ['Apple', 'Orange', 'Banana', 'Grape']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'single-' + Date.now();
            
            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addMultiButton = document.createElement('button');
        this.addMultiButton.textContent = 'Add Multi Selection';
        this.addMultiButton.className = 'add-multi';
        this.addMultiButton.type = 'button';
        
        this.addMultiButton.addEventListener('click', () => {
            const titles = ['Which colors do you like?', 'What sizes do you prefer?', 'How did you hear about us?', 'What features do you want?', 'Which topics interest you?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],
                ['Sports', 'Music', 'Movies', 'Books', 'Travel']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'multi-' + Date.now();
            
            const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addOpenButton = document.createElement('button');
        this.addOpenButton.textContent = 'Add Open Question';
        this.addOpenButton.className = 'add-open';
        this.addOpenButton.type = 'button';
        
        this.addOpenButton.addEventListener('click', () => {
            const titles = ['Tell us about yourself', 'What are your thoughts?', 'Describe your experience', 'Any additional comments?', 'What would you improve?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'open-' + Date.now();
            
            const question = new OpenQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addRatingButton = document.createElement('button');
        this.addRatingButton.textContent = 'Add Rating';
        this.addRatingButton.className = 'add-rating';
        this.addRatingButton.type = 'button';
        
        this.addRatingButton.addEventListener('click', () => {
            const titles = ['How would you rate our service?', 'Rate your experience', 'How satisfied are you?', 'Rate this product', 'Overall rating'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'rating-' + Date.now();
            
            const question = new RatingQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addRankingButton = document.createElement('button');
        this.addRankingButton.textContent = 'Add Ranking';
        this.addRankingButton.className = 'add-ranking';
        this.addRankingButton.type = 'button';
        
        this.addRankingButton.addEventListener('click', () => {
            const titles = ['Rank your preferences', 'Order by importance', 'Rank these options', 'Prioritize these items', 'Order from best to worst'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],
                ['Sports', 'Music', 'Movies', 'Books', 'Travel']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'ranking-' + Date.now();
            
            const question = new RankingQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.saveButton = document.createElement('button');
        this.saveButton.textContent = 'Save';
        this.saveButton.className = 'save';
        this.saveButton.type = 'button';
        
        this.saveButton.addEventListener('click', () => {
            this.saveSurveyData();
        });
        
        this.previewButton = document.createElement('button');
        this.previewButton.textContent = 'Preview';
        this.previewButton.className = 'preview';
        this.previewButton.type = 'button';
        
        this.previewButton.addEventListener('click', () => {
            this.saveSurveyData();
            window.open('preview.html', '_blank');
        });
        
        this.form.appendChild(this.addButton);
        this.form.appendChild(this.addSingleButton);
        this.form.appendChild(this.addMultiButton);
        this.form.appendChild(this.addOpenButton);
        this.form.appendChild(this.addRatingButton);
        this.form.appendChild(this.addRankingButton);
        this.form.appendChild(this.saveButton);
        this.form.appendChild(this.previewButton);
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.addButton);
    }
    
    saveSurveyData() {
        const questions = [];
        const questionElements = this.form.querySelectorAll('.q');
        
        questionElements.forEach(questionEl => {
            const title = questionEl.querySelector('.q-title').textContent;
            const name = questionEl.id;
            let className = 'Question';
            
            if (questionEl.querySelector('.option')) {
                if (questionEl.querySelector('input[type="radio"]')) {
                    className = 'SingleSelectionQuestion';
                } else if (questionEl.querySelector('input[type="checkbox"]')) {
                    className = 'MultiSelectionQuestion';
                } else if (questionEl.querySelector('span.option')) {
                    className = 'RatingQuestion';
                } else if (questionEl.querySelector('.option[draggable="true"]')) {
                    className = 'RankingQuestion';
                } else {
                    className = 'RankingQuestion';
                }
            } else if (questionEl.querySelector('input[type="text"], textarea')) {
                className = 'OpenQuestion';
            }
            
            const questionData = {
                className: className,
                title: title,
                name: name
            };
            
            if (className === 'SingleSelectionQuestion' || className === 'MultiSelectionQuestion' || className === 'RankingQuestion') {
                const options = [];
                const optionElements = questionEl.querySelectorAll('.option-text');
                optionElements.forEach(optionEl => {
                    options.push(optionEl.textContent);
                });
                questionData.options = options;
            }
            
            if (className === 'OpenQuestion') {
                const isMultilines = questionEl.querySelector('textarea') !== null;
                questionData.isMultilines = isMultilines;
            }
            
            if (className === 'RatingQuestion') {
                const starCount = questionEl.querySelectorAll('span.option').length;
                questionData.starCount = starCount;
            }
            
            questions.push(questionData);
        });
        
        const surveyData = {
            title: this.title,
            questions: questions
        };
        
        localStorage.setItem('data', JSON.stringify(surveyData));
    }
}
```
  
  

```js
common/SurveyPreview.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';
import { OpenQuestion } from './OpenQuestion.js';
import { RatingQuestion } from './RatingQuestion.js';
import { RankingQuestion } from './RankingQuestion.js';

export class SurveyPreview {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.loadSurveyData();
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.form.lastElementChild);
    }
    
    loadSurveyData() {
        const data = localStorage.getItem('data');
        if (data) {
            const surveyData = JSON.parse(data);
            
            surveyData.questions.forEach(questionData => {
                let question;
                if (questionData.className === 'SingleSelectionQuestion') {
                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'MultiSelectionQuestion') {
                    question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'OpenQuestion') {
                    question = new OpenQuestion(questionData.title, questionData.name, true, questionData.isMultilines || false);
                } else if (questionData.className === 'RatingQuestion') {
                    question = new RatingQuestion(questionData.title, questionData.name, true, questionData.starCount || 5);
                } else if (questionData.className === 'RankingQuestion') {
                    question = new RankingQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else {
                    question = new Question(questionData.title, questionData.name, true);
                }
                this.appendQuestion(question);
            });
        }
    }
}
```
  
  

```css
design.css
body {
    margin: 0;
    padding: 20px;
    font-family: Arial, sans-serif;
}

form {
    max-width: 400px;
    margin: 0 auto;
    padding: 20px;
    border: 1px solid #ccc;
    border-radius: 5px;
}
```
  
  

```html
design.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Design</title>
    <link rel="stylesheet" href="design.css">
</head>
<body>
    <form></form>
    <script type="module" src="design.js"></script>
</body>
</html>
```
  
  

```js
design.js
import { SurveyDesign } from './common/SurveyDesign.js';

console.log('Design page loaded');

const surveyDesign = new SurveyDesign('form', 'Survey Design');
```
  
  

```css
preview.css
body {
    margin: 0;
    padding: 20px;
    font-family: Arial, sans-serif;
}

form {
    max-width: 400px;
    margin: 0 auto;
    padding: 20px;
    border: 1px solid #ccc;
    border-radius: 5px;
}

button {
    padding: 10px 20px;
    background-color: #007bff;
    color: white;
    border: none;
    border-radius: 3px;
    cursor: pointer;
}

button:hover {
    background-color: #0056b3;
}
```
  
  

```html
preview.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Preview</title>
    <link rel="stylesheet" href="preview.css">
</head>
<body>
    <form action="submit">
        <button type="submit">Submit</button>
    </form>
    <script type="module" src="preview.js"></script>
</body>
</html>
```
  
  

```js
preview.js
import { SurveyPreview } from './common/SurveyPreview.js';

console.log('Preview page loaded');

const surveyPreview = new SurveyPreview('form', 'Survey Preview');
```
  
  





			  
			  

### task-11
				
#### 1st Attempt ✅
        
*Description:*
Class NpsQuestion (file 'common/NpsQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean). Add a button (class 'add-nps') in 'common/SurveyDesign.js', and click it to create a NpsQuestion (random title, unique name) whose root is prepended the form. In preview page, highlight the clicked score option (class 'option'), and store score (0-10) in param-named control.
        

*Screenshot:*
![screenshot-task-11-0](./task-11-1.png)

        
    
*Request (10149 inputTokens):*
        
```json
{
  "files": {
    "common/MultiSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.value = index;\n            checkbox.id = `${this.name}-${index}`;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(checkbox);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(checkbox);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n}",
    "common/OpenQuestion.js": "import { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n    constructor(title, name, preview = false, isMultilines = false) {\n        super(title, name, preview);\n        this.isMultilines = isMultilines;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        const input = document.createElement(this.isMultilines ? 'textarea' : 'input');\n        if (!this.isMultilines) {\n            input.type = 'text';\n        }\n        input.name = this.name;\n        input.id = this.name;\n        \n        // Add event listeners to prevent line breaks in single-line mode\n        if (!this.isMultilines) {\n            input.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                }\n            });\n            \n            input.addEventListener('paste', (e) => {\n                e.preventDefault();\n                const paste = (e.clipboardData || window.clipboardData).getData('text');\n                const cleanedPaste = paste.replace(/\\r?\\n|\\r/g, '');\n                const start = input.selectionStart;\n                const end = input.selectionEnd;\n                const currentValue = input.value;\n                input.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);\n                input.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);\n            });\n        }\n        \n        body.appendChild(input);\n        \n        if (!preview) {\n            const config = this.root.querySelector('.q-config');\n            \n            const checkboxLabel = document.createElement('label');\n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.className = 'q-multilines';\n            checkbox.checked = this.isMultilines;\n            checkbox.addEventListener('change', () => {\n                this.isMultilines = checkbox.checked;\n                this.updateInputType();\n            });\n            \n            checkboxLabel.appendChild(checkbox);\n            checkboxLabel.appendChild(document.createTextNode(' Multilines'));\n            \n            config.insertBefore(checkboxLabel, config.firstChild);\n        }\n    }\n    \n    updateInputType() {\n        const body = this.root.querySelector('.q-body');\n        const oldInput = body.querySelector('input, textarea');\n        const value = oldInput.value;\n        \n        const newInput = document.createElement(this.isMultilines ? 'textarea' : 'input');\n        if (!this.isMultilines) {\n            newInput.type = 'text';\n        }\n        newInput.name = this.name;\n        newInput.id = this.name;\n        \n        // Clean value if switching to single-line mode\n        if (!this.isMultilines) {\n            newInput.value = value.replace(/\\r?\\n|\\r/g, '');\n            \n            // Add event listeners to prevent line breaks\n            newInput.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                }\n            });\n            \n            newInput.addEventListener('paste', (e) => {\n                e.preventDefault();\n                const paste = (e.clipboardData || window.clipboardData).getData('text');\n                const cleanedPaste = paste.replace(/\\r?\\n|\\r/g, '');\n                const start = newInput.selectionStart;\n                const end = newInput.selectionEnd;\n                const currentValue = newInput.value;\n                newInput.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);\n                newInput.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);\n            });\n        } else {\n            newInput.value = value;\n        }\n        \n        body.replaceChild(newInput, oldInput);\n    }\n}",
    "common/Question.js": "export class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n        \n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        \n        if (!preview) {\n            legend.contentEditable = true;\n        }\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        const config = document.createElement('div');\n        config.className = 'q-config';\n        if (preview) {\n            config.style.display = 'none';\n        }\n        \n        const removeButton = document.createElement('button');\n        removeButton.className = 'q-remove';\n        removeButton.textContent = 'Remove';\n        removeButton.type = 'button';\n        removeButton.addEventListener('click', () => {\n            this.root.remove();\n        });\n        \n        config.appendChild(removeButton);\n        \n        this.root.appendChild(legend);\n        this.root.appendChild(body);\n        this.root.appendChild(config);\n    }\n}",
    "common/RankingQuestion.js": "import { Question } from './Question.js';\n\nexport class RankingQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        this.currentOrder = [];\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        if (this.preview) {\n            this.currentOrder = this.options.map((_, i) => i);\n            \n            const hiddenInput = document.createElement('input');\n            hiddenInput.type = 'hidden';\n            hiddenInput.name = this.name;\n            hiddenInput.value = this.currentOrder.join(',');\n            body.appendChild(hiddenInput);\n        }\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            optionRow.draggable = this.preview;\n            optionRow.dataset.index = index;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                optionRow.appendChild(optionText);\n                optionRow.appendChild(removeButton);\n            } else {\n                optionRow.appendChild(optionText);\n                \n                optionRow.addEventListener('dragstart', (e) => {\n                    e.dataTransfer.setData('text/plain', index);\n                    optionRow.classList.add('dragging');\n                });\n                \n                optionRow.addEventListener('dragend', () => {\n                    optionRow.classList.remove('dragging');\n                });\n                \n                optionRow.addEventListener('dragover', (e) => {\n                    e.preventDefault();\n                });\n                \n                optionRow.addEventListener('drop', (e) => {\n                    e.preventDefault();\n                    const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));\n                    const targetIndex = parseInt(optionRow.dataset.index);\n                    \n                    if (sourceIndex !== targetIndex) {\n                        // Get the current order from the displayed elements\n                        const displayOrder = [];\n                        const displayedOptions = body.querySelectorAll('.option');\n                        displayedOptions.forEach(opt => {\n                            displayOrder.push(parseInt(opt.dataset.index));\n                        });\n                        \n                        // Find positions in the current display order\n                        const sourcePos = displayOrder.indexOf(sourceIndex);\n                        const targetPos = displayOrder.indexOf(targetIndex);\n                        \n                        // Remove source from current position\n                        displayOrder.splice(sourcePos, 1);\n                        \n                        // Insert source after target position\n                        const insertPos = sourcePos < targetPos ? targetPos : targetPos + 1;\n                        displayOrder.splice(insertPos, 0, sourceIndex);\n                        \n                        // Update currentOrder and re-render\n                        this.currentOrder = displayOrder;\n                        this.reorderOptions();\n                        this.updateHiddenInput();\n                    }\n                });\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n    \n    reorderOptions() {\n        if (!this.preview) return;\n        \n        const body = this.root.querySelector('.q-body');\n        const hiddenInput = body.querySelector('input[type=\"hidden\"]');\n        \n        // Clear body except hidden input\n        const optionElements = body.querySelectorAll('.option');\n        optionElements.forEach(el => el.remove());\n        \n        // Re-add options in new order\n        this.currentOrder.forEach(originalIndex => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            optionRow.draggable = true;\n            optionRow.dataset.index = originalIndex;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = this.options[originalIndex];\n            \n            optionRow.appendChild(optionText);\n            \n            optionRow.addEventListener('dragstart', (e) => {\n                e.dataTransfer.setData('text/plain', originalIndex);\n                optionRow.classList.add('dragging');\n            });\n            \n            optionRow.addEventListener('dragend', () => {\n                optionRow.classList.remove('dragging');\n            });\n            \n            optionRow.addEventListener('dragover', (e) => {\n                e.preventDefault();\n            });\n            \n            optionRow.addEventListener('drop', (e) => {\n                e.preventDefault();\n                const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));\n                const targetIndex = parseInt(optionRow.dataset.index);\n                \n                if (sourceIndex !== targetIndex) {\n                    // Get the current order from the displayed elements\n                    const displayOrder = [];\n                    const displayedOptions = body.querySelectorAll('.option');\n                    displayedOptions.forEach(opt => {\n                        displayOrder.push(parseInt(opt.dataset.index));\n                    });\n                    \n                    // Find positions in the current display order\n                    const sourcePos = displayOrder.indexOf(sourceIndex);\n                    const targetPos = displayOrder.indexOf(targetIndex);\n                    \n                    // Remove source from current position\n                    displayOrder.splice(sourcePos, 1);\n                    \n                    // Insert source after target position\n                    const insertPos = sourcePos < targetPos ? targetPos : targetPos + 1;\n                    displayOrder.splice(insertPos, 0, sourceIndex);\n                    \n                    // Update currentOrder and re-render\n                    this.currentOrder = displayOrder;\n                    this.reorderOptions();\n                    this.updateHiddenInput();\n                }\n            });\n            \n            body.appendChild(optionRow);\n        });\n    }\n    \n    updateHiddenInput() {\n        const hiddenInput = this.root.querySelector(`input[name=\"${this.name}\"]`);\n        if (hiddenInput) {\n            hiddenInput.value = this.currentOrder.join(',');\n        }\n    }\n}",
    "common/RatingQuestion.js": "import { Question } from './Question.js';\n\nexport class RatingQuestion extends Question {\n    constructor(title, name, preview = false, starCount = 5) {\n        super(title, name, preview);\n        this.starCount = starCount;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const config = this.root.querySelector('.q-config');\n            \n            const starCountInput = document.createElement('input');\n            starCountInput.type = 'number';\n            starCountInput.className = 'q-starCount';\n            starCountInput.value = this.starCount.toString();\n            starCountInput.min = '1';\n            starCountInput.max = '10';\n            starCountInput.addEventListener('change', () => {\n                this.starCount = parseInt(starCountInput.value) || 5;\n                this.renderStars();\n            });\n            \n            const starCountLabel = document.createElement('label');\n            starCountLabel.textContent = 'Star Count: ';\n            starCountLabel.appendChild(starCountInput);\n            \n            config.insertBefore(starCountLabel, config.firstChild);\n        }\n        \n        this.renderStars();\n    }\n    \n    renderStars() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '0';\n        body.appendChild(hiddenInput);\n        \n        for (let i = 1; i <= this.starCount; i++) {\n            const starOption = document.createElement('span');\n            starOption.className = 'option';\n            starOption.textContent = '★';\n            starOption.style.cursor = 'pointer';\n            starOption.style.fontSize = '24px';\n            starOption.style.color = '#ccc';\n            starOption.style.marginRight = '5px';\n            \n            starOption.addEventListener('click', () => {\n                const rating = i / this.starCount;\n                hiddenInput.value = rating.toString();\n                this.highlightStars(i);\n            });\n            \n            starOption.addEventListener('mouseenter', () => {\n                this.highlightStars(i);\n            });\n            \n            body.appendChild(starOption);\n        }\n        \n        body.addEventListener('mouseleave', () => {\n            const currentRating = parseFloat(hiddenInput.value);\n            const currentStars = Math.round(currentRating * this.starCount);\n            this.highlightStars(currentStars);\n        });\n    }\n    \n    highlightStars(count) {\n        const stars = this.root.querySelectorAll('.option');\n        stars.forEach((star, index) => {\n            if (index < count) {\n                star.style.color = '#ffd700';\n            } else {\n                star.style.color = '#ccc';\n            }\n        });\n    }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.value = index;\n            radio.id = `${this.name}-${index}`;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\nimport { OpenQuestion } from './OpenQuestion.js';\nimport { RatingQuestion } from './RatingQuestion.js';\nimport { RankingQuestion } from './RankingQuestion.js';\n\nexport class SurveyDesign {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.addButton = document.createElement('button');\n        this.addButton.textContent = 'Add Question';\n        this.addButton.className = 'add-question';\n        this.addButton.type = 'button';\n        \n        this.addButton.addEventListener('click', () => {\n            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'question-' + Date.now();\n            \n            const question = new Question(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addSingleButton = document.createElement('button');\n        this.addSingleButton.textContent = 'Add Single Selection';\n        this.addSingleButton.className = 'add-single';\n        this.addSingleButton.type = 'button';\n        \n        this.addSingleButton.addEventListener('click', () => {\n            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Yes', 'No', 'Maybe'],\n                ['Apple', 'Orange', 'Banana', 'Grape']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'single-' + Date.now();\n            \n            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addMultiButton = document.createElement('button');\n        this.addMultiButton.textContent = 'Add Multi Selection';\n        this.addMultiButton.className = 'add-multi';\n        this.addMultiButton.type = 'button';\n        \n        this.addMultiButton.addEventListener('click', () => {\n            const titles = ['Which colors do you like?', 'What sizes do you prefer?', 'How did you hear about us?', 'What features do you want?', 'Which topics interest you?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],\n                ['Sports', 'Music', 'Movies', 'Books', 'Travel']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'multi-' + Date.now();\n            \n            const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addOpenButton = document.createElement('button');\n        this.addOpenButton.textContent = 'Add Open Question';\n        this.addOpenButton.className = 'add-open';\n        this.addOpenButton.type = 'button';\n        \n        this.addOpenButton.addEventListener('click', () => {\n            const titles = ['Tell us about yourself', 'What are your thoughts?', 'Describe your experience', 'Any additional comments?', 'What would you improve?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'open-' + Date.now();\n            \n            const question = new OpenQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addRatingButton = document.createElement('button');\n        this.addRatingButton.textContent = 'Add Rating';\n        this.addRatingButton.className = 'add-rating';\n        this.addRatingButton.type = 'button';\n        \n        this.addRatingButton.addEventListener('click', () => {\n            const titles = ['How would you rate our service?', 'Rate your experience', 'How satisfied are you?', 'Rate this product', 'Overall rating'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'rating-' + Date.now();\n            \n            const question = new RatingQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addRankingButton = document.createElement('button');\n        this.addRankingButton.textContent = 'Add Ranking';\n        this.addRankingButton.className = 'add-ranking';\n        this.addRankingButton.type = 'button';\n        \n        this.addRankingButton.addEventListener('click', () => {\n            const titles = ['Rank your preferences', 'Order by importance', 'Rank these options', 'Prioritize these items', 'Order from best to worst'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],\n                ['Sports', 'Music', 'Movies', 'Books', 'Travel']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'ranking-' + Date.now();\n            \n            const question = new RankingQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.saveButton = document.createElement('button');\n        this.saveButton.textContent = 'Save';\n        this.saveButton.className = 'save';\n        this.saveButton.type = 'button';\n        \n        this.saveButton.addEventListener('click', () => {\n            this.saveSurveyData();\n        });\n        \n        this.previewButton = document.createElement('button');\n        this.previewButton.textContent = 'Preview';\n        this.previewButton.className = 'preview';\n        this.previewButton.type = 'button';\n        \n        this.previewButton.addEventListener('click', () => {\n            this.saveSurveyData();\n            window.open('preview.html', '_blank');\n        });\n        \n        this.form.appendChild(this.addButton);\n        this.form.appendChild(this.addSingleButton);\n        this.form.appendChild(this.addMultiButton);\n        this.form.appendChild(this.addOpenButton);\n        this.form.appendChild(this.addRatingButton);\n        this.form.appendChild(this.addRankingButton);\n        this.form.appendChild(this.saveButton);\n        this.form.appendChild(this.previewButton);\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.addButton);\n    }\n    \n    saveSurveyData() {\n        const questions = [];\n        const questionElements = this.form.querySelectorAll('.q');\n        \n        questionElements.forEach(questionEl => {\n            const title = questionEl.querySelector('.q-title').textContent;\n            const name = questionEl.id;\n            let className = 'Question';\n            \n            if (questionEl.querySelector('.option')) {\n                if (questionEl.querySelector('input[type=\"radio\"]')) {\n                    className = 'SingleSelectionQuestion';\n                } else if (questionEl.querySelector('input[type=\"checkbox\"]')) {\n                    className = 'MultiSelectionQuestion';\n                } else if (questionEl.querySelector('span.option')) {\n                    className = 'RatingQuestion';\n                } else if (questionEl.querySelector('.option[draggable=\"true\"]')) {\n                    className = 'RankingQuestion';\n                } else {\n                    className = 'RankingQuestion';\n                }\n            } else if (questionEl.querySelector('input[type=\"text\"], textarea')) {\n                className = 'OpenQuestion';\n            }\n            \n            const questionData = {\n                className: className,\n                title: title,\n                name: name\n            };\n            \n            if (className === 'SingleSelectionQuestion' || className === 'MultiSelectionQuestion' || className === 'RankingQuestion') {\n                const options = [];\n                const optionElements = questionEl.querySelectorAll('.option-text');\n                optionElements.forEach(optionEl => {\n                    options.push(optionEl.textContent);\n                });\n                questionData.options = options;\n            }\n            \n            if (className === 'OpenQuestion') {\n                const isMultilines = questionEl.querySelector('textarea') !== null;\n                questionData.isMultilines = isMultilines;\n            }\n            \n            if (className === 'RatingQuestion') {\n                const starCount = questionEl.querySelectorAll('span.option').length;\n                questionData.starCount = starCount;\n            }\n            \n            questions.push(questionData);\n        });\n        \n        const surveyData = {\n            title: this.title,\n            questions: questions\n        };\n        \n        localStorage.setItem('data', JSON.stringify(surveyData));\n    }\n}",
    "common/SurveyPreview.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\nimport { OpenQuestion } from './OpenQuestion.js';\nimport { RatingQuestion } from './RatingQuestion.js';\nimport { RankingQuestion } from './RankingQuestion.js';\n\nexport class SurveyPreview {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.loadSurveyData();\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.form.lastElementChild);\n    }\n    \n    loadSurveyData() {\n        const data = localStorage.getItem('data');\n        if (data) {\n            const surveyData = JSON.parse(data);\n            \n            surveyData.questions.forEach(questionData => {\n                let question;\n                if (questionData.className === 'SingleSelectionQuestion') {\n                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'MultiSelectionQuestion') {\n                    question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'OpenQuestion') {\n                    question = new OpenQuestion(questionData.title, questionData.name, true, questionData.isMultilines || false);\n                } else if (questionData.className === 'RatingQuestion') {\n                    question = new RatingQuestion(questionData.title, questionData.name, true, questionData.starCount || 5);\n                } else if (questionData.className === 'RankingQuestion') {\n                    question = new RankingQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else {\n                    question = new Question(questionData.title, questionData.name, true);\n                }\n                this.appendQuestion(question);\n            });\n        }\n    }\n}",
    "design.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\nconsole.log('Design page loaded');\n\nconst surveyDesign = new SurveyDesign('form', 'Survey Design');",
    "preview.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}\n\nbutton {\n    padding: 10px 20px;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 3px;\n    cursor: pointer;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "import { SurveyPreview } from './common/SurveyPreview.js';\n\nconsole.log('Preview page loaded');\n\nconst surveyPreview = new SurveyPreview('form', 'Survey Preview');"
  },
  "type": "normal",
  "task": "Class NpsQuestion (file 'common/NpsQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean). Add a button (class 'add-nps') in 'common/SurveyDesign.js', and click it to create a NpsQuestion (random title, unique name) whose root is prepended the form. In preview page, highlight the clicked score option (class 'option'), and store score (0-10) in param-named control."
}
```
        
        
*Response (4527 outputTokens):*


```js
common/NpsQuestion.js
import { Question } from './Question.js';

export class NpsQuestion extends Question {
    constructor(title, name, preview = false) {
        super(title, name, preview);
        
        const body = this.root.querySelector('.q-body');
        
        this.renderNpsScale();
    }
    
    renderNpsScale() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';
        
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = this.name;
        hiddenInput.value = '';
        body.appendChild(hiddenInput);
        
        const scaleContainer = document.createElement('div');
        scaleContainer.className = 'nps-scale';
        
        for (let i = 0; i <= 10; i++) {
            const scoreOption = document.createElement('span');
            scoreOption.className = 'option';
            scoreOption.textContent = i;
            scoreOption.style.cursor = 'pointer';
            scoreOption.style.fontSize = '16px';
            scoreOption.style.color = '#333';
            scoreOption.style.border = '1px solid #ccc';
            scoreOption.style.padding = '10px';
            scoreOption.style.marginRight = '5px';
            scoreOption.style.display = 'inline-block';
            scoreOption.style.textAlign = 'center';
            scoreOption.style.minWidth = '30px';
            scoreOption.dataset.score = i;
            
            scoreOption.addEventListener('click', () => {
                hiddenInput.value = i.toString();
                this.highlightScore(i);
            });
            
            scaleContainer.appendChild(scoreOption);
        }
        
        body.appendChild(scaleContainer);
        
        const labels = document.createElement('div');
        labels.className = 'nps-labels';
        labels.style.display = 'flex';
        labels.style.justifyContent = 'space-between';
        labels.style.marginTop = '10px';
        
        const notLikelyLabel = document.createElement('span');
        notLikelyLabel.textContent = 'Not likely';
        notLikelyLabel.style.fontSize = '12px';
        notLikelyLabel.style.color = '#666';
        
        const veryLikelyLabel = document.createElement('span');
        veryLikelyLabel.textContent = 'Very likely';
        veryLikelyLabel.style.fontSize = '12px';
        veryLikelyLabel.style.color = '#666';
        
        labels.appendChild(notLikelyLabel);
        labels.appendChild(veryLikelyLabel);
        
        body.appendChild(labels);
    }
    
    highlightScore(selectedScore) {
        const scoreOptions = this.root.querySelectorAll('.option');
        scoreOptions.forEach((option, index) => {
            if (index === selectedScore) {
                option.style.backgroundColor = '#007bff';
                option.style.color = 'white';
                option.style.borderColor = '#007bff';
            } else {
                option.style.backgroundColor = 'white';
                option.style.color = '#333';
                option.style.borderColor = '#ccc';
            }
        });
    }
}
```
  
  

```js
common/SurveyDesign.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';
import { OpenQuestion } from './OpenQuestion.js';
import { RatingQuestion } from './RatingQuestion.js';
import { RankingQuestion } from './RankingQuestion.js';
import { NpsQuestion } from './NpsQuestion.js';

export class SurveyDesign {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.addButton = document.createElement('button');
        this.addButton.textContent = 'Add Question';
        this.addButton.className = 'add-question';
        this.addButton.type = 'button';
        
        this.addButton.addEventListener('click', () => {
            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'question-' + Date.now();
            
            const question = new Question(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addSingleButton = document.createElement('button');
        this.addSingleButton.textContent = 'Add Single Selection';
        this.addSingleButton.className = 'add-single';
        this.addSingleButton.type = 'button';
        
        this.addSingleButton.addEventListener('click', () => {
            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Yes', 'No', 'Maybe'],
                ['Apple', 'Orange', 'Banana', 'Grape']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'single-' + Date.now();
            
            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addMultiButton = document.createElement('button');
        this.addMultiButton.textContent = 'Add Multi Selection';
        this.addMultiButton.className = 'add-multi';
        this.addMultiButton.type = 'button';
        
        this.addMultiButton.addEventListener('click', () => {
            const titles = ['Which colors do you like?', 'What sizes do you prefer?', 'How did you hear about us?', 'What features do you want?', 'Which topics interest you?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],
                ['Sports', 'Music', 'Movies', 'Books', 'Travel']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'multi-' + Date.now();
            
            const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addOpenButton = document.createElement('button');
        this.addOpenButton.textContent = 'Add Open Question';
        this.addOpenButton.className = 'add-open';
        this.addOpenButton.type = 'button';
        
        this.addOpenButton.addEventListener('click', () => {
            const titles = ['Tell us about yourself', 'What are your thoughts?', 'Describe your experience', 'Any additional comments?', 'What would you improve?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'open-' + Date.now();
            
            const question = new OpenQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addRatingButton = document.createElement('button');
        this.addRatingButton.textContent = 'Add Rating';
        this.addRatingButton.className = 'add-rating';
        this.addRatingButton.type = 'button';
        
        this.addRatingButton.addEventListener('click', () => {
            const titles = ['How would you rate our service?', 'Rate your experience', 'How satisfied are you?', 'Rate this product', 'Overall rating'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'rating-' + Date.now();
            
            const question = new RatingQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addRankingButton = document.createElement('button');
        this.addRankingButton.textContent = 'Add Ranking';
        this.addRankingButton.className = 'add-ranking';
        this.addRankingButton.type = 'button';
        
        this.addRankingButton.addEventListener('click', () => {
            const titles = ['Rank your preferences', 'Order by importance', 'Rank these options', 'Prioritize these items', 'Order from best to worst'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],
                ['Sports', 'Music', 'Movies', 'Books', 'Travel']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'ranking-' + Date.now();
            
            const question = new RankingQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addNpsButton = document.createElement('button');
        this.addNpsButton.textContent = 'Add NPS';
        this.addNpsButton.className = 'add-nps';
        this.addNpsButton.type = 'button';
        
        this.addNpsButton.addEventListener('click', () => {
            const titles = ['How likely are you to recommend us?', 'Would you recommend our service?', 'How likely are you to refer us to friends?', 'Recommend our product to others?', 'Rate likelihood to recommend'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'nps-' + Date.now();
            
            const question = new NpsQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.saveButton = document.createElement('button');
        this.saveButton.textContent = 'Save';
        this.saveButton.className = 'save';
        this.saveButton.type = 'button';
        
        this.saveButton.addEventListener('click', () => {
            this.saveSurveyData();
        });
        
        this.previewButton = document.createElement('button');
        this.previewButton.textContent = 'Preview';
        this.previewButton.className = 'preview';
        this.previewButton.type = 'button';
        
        this.previewButton.addEventListener('click', () => {
            this.saveSurveyData();
            window.open('preview.html', '_blank');
        });
        
        this.form.appendChild(this.addButton);
        this.form.appendChild(this.addSingleButton);
        this.form.appendChild(this.addMultiButton);
        this.form.appendChild(this.addOpenButton);
        this.form.appendChild(this.addRatingButton);
        this.form.appendChild(this.addRankingButton);
        this.form.appendChild(this.addNpsButton);
        this.form.appendChild(this.saveButton);
        this.form.appendChild(this.previewButton);
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.addButton);
    }
    
    saveSurveyData() {
        const questions = [];
        const questionElements = this.form.querySelectorAll('.q');
        
        questionElements.forEach(questionEl => {
            const title = questionEl.querySelector('.q-title').textContent;
            const name = questionEl.id;
            let className = 'Question';
            
            if (questionEl.querySelector('.option')) {
                if (questionEl.querySelector('input[type="radio"]')) {
                    className = 'SingleSelectionQuestion';
                } else if (questionEl.querySelector('input[type="checkbox"]')) {
                    className = 'MultiSelectionQuestion';
                } else if (questionEl.querySelector('span.option') && questionEl.querySelector('.nps-scale')) {
                    className = 'NpsQuestion';
                } else if (questionEl.querySelector('span.option')) {
                    className = 'RatingQuestion';
                } else if (questionEl.querySelector('.option[draggable="true"]')) {
                    className = 'RankingQuestion';
                } else {
                    className = 'RankingQuestion';
                }
            } else if (questionEl.querySelector('input[type="text"], textarea')) {
                className = 'OpenQuestion';
            }
            
            const questionData = {
                className: className,
                title: title,
                name: name
            };
            
            if (className === 'SingleSelectionQuestion' || className === 'MultiSelectionQuestion' || className === 'RankingQuestion') {
                const options = [];
                const optionElements = questionEl.querySelectorAll('.option-text');
                optionElements.forEach(optionEl => {
                    options.push(optionEl.textContent);
                });
                questionData.options = options;
            }
            
            if (className === 'OpenQuestion') {
                const isMultilines = questionEl.querySelector('textarea') !== null;
                questionData.isMultilines = isMultilines;
            }
            
            if (className === 'RatingQuestion') {
                const starCount = questionEl.querySelectorAll('span.option').length;
                questionData.starCount = starCount;
            }
            
            questions.push(questionData);
        });
        
        const surveyData = {
            title: this.title,
            questions: questions
        };
        
        localStorage.setItem('data', JSON.stringify(surveyData));
    }
}
```
  
  

```js
common/SurveyPreview.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';
import { OpenQuestion } from './OpenQuestion.js';
import { RatingQuestion } from './RatingQuestion.js';
import { RankingQuestion } from './RankingQuestion.js';
import { NpsQuestion } from './NpsQuestion.js';

export class SurveyPreview {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.loadSurveyData();
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.form.lastElementChild);
    }
    
    loadSurveyData() {
        const data = localStorage.getItem('data');
        if (data) {
            const surveyData = JSON.parse(data);
            
            surveyData.questions.forEach(questionData => {
                let question;
                if (questionData.className === 'SingleSelectionQuestion') {
                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'MultiSelectionQuestion') {
                    question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'OpenQuestion') {
                    question = new OpenQuestion(questionData.title, questionData.name, true, questionData.isMultilines || false);
                } else if (questionData.className === 'RatingQuestion') {
                    question = new RatingQuestion(questionData.title, questionData.name, true, questionData.starCount || 5);
                } else if (questionData.className === 'RankingQuestion') {
                    question = new RankingQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'NpsQuestion') {
                    question = new NpsQuestion(questionData.title, questionData.name, true);
                } else {
                    question = new Question(questionData.title, questionData.name, true);
                }
                this.appendQuestion(question);
            });
        }
    }
}
```
  
  





			  
			  

### task-12
				
#### 1st Attempt ✅
        
*Description:*
Class LikertQuestion (file 'common/LikertQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), options (string array), statements (string array). LikertQuestion is a table whose each row represents a statement (single selection), and each column is a radio option. Store each statement selection value in the control whose name is like {param-name}_{statement-index}. Add a button (class 'add-likert') in 'common/SurveyDesign.js', and click it to create a LikertQuestion (random title, unique name, 5 random options, 3 statements) whose root is prepended to the form.
        

*Screenshot:*
![screenshot-task-12-0](./task-12-1.png)

        
    
*Request (11378 inputTokens):*
        
```json
{
  "files": {
    "common/MultiSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.value = index;\n            checkbox.id = `${this.name}-${index}`;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(checkbox);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(checkbox);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n}",
    "common/NpsQuestion.js": "import { Question } from './Question.js';\n\nexport class NpsQuestion extends Question {\n    constructor(title, name, preview = false) {\n        super(title, name, preview);\n        \n        const body = this.root.querySelector('.q-body');\n        \n        this.renderNpsScale();\n    }\n    \n    renderNpsScale() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '';\n        body.appendChild(hiddenInput);\n        \n        const scaleContainer = document.createElement('div');\n        scaleContainer.className = 'nps-scale';\n        \n        for (let i = 0; i <= 10; i++) {\n            const scoreOption = document.createElement('span');\n            scoreOption.className = 'option';\n            scoreOption.textContent = i;\n            scoreOption.style.cursor = 'pointer';\n            scoreOption.style.fontSize = '16px';\n            scoreOption.style.color = '#333';\n            scoreOption.style.border = '1px solid #ccc';\n            scoreOption.style.padding = '10px';\n            scoreOption.style.marginRight = '5px';\n            scoreOption.style.display = 'inline-block';\n            scoreOption.style.textAlign = 'center';\n            scoreOption.style.minWidth = '30px';\n            scoreOption.dataset.score = i;\n            \n            scoreOption.addEventListener('click', () => {\n                hiddenInput.value = i.toString();\n                this.highlightScore(i);\n            });\n            \n            scaleContainer.appendChild(scoreOption);\n        }\n        \n        body.appendChild(scaleContainer);\n        \n        const labels = document.createElement('div');\n        labels.className = 'nps-labels';\n        labels.style.display = 'flex';\n        labels.style.justifyContent = 'space-between';\n        labels.style.marginTop = '10px';\n        \n        const notLikelyLabel = document.createElement('span');\n        notLikelyLabel.textContent = 'Not likely';\n        notLikelyLabel.style.fontSize = '12px';\n        notLikelyLabel.style.color = '#666';\n        \n        const veryLikelyLabel = document.createElement('span');\n        veryLikelyLabel.textContent = 'Very likely';\n        veryLikelyLabel.style.fontSize = '12px';\n        veryLikelyLabel.style.color = '#666';\n        \n        labels.appendChild(notLikelyLabel);\n        labels.appendChild(veryLikelyLabel);\n        \n        body.appendChild(labels);\n    }\n    \n    highlightScore(selectedScore) {\n        const scoreOptions = this.root.querySelectorAll('.option');\n        scoreOptions.forEach((option, index) => {\n            if (index === selectedScore) {\n                option.style.backgroundColor = '#007bff';\n                option.style.color = 'white';\n                option.style.borderColor = '#007bff';\n            } else {\n                option.style.backgroundColor = 'white';\n                option.style.color = '#333';\n                option.style.borderColor = '#ccc';\n            }\n        });\n    }\n}",
    "common/OpenQuestion.js": "import { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n    constructor(title, name, preview = false, isMultilines = false) {\n        super(title, name, preview);\n        this.isMultilines = isMultilines;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        const input = document.createElement(this.isMultilines ? 'textarea' : 'input');\n        if (!this.isMultilines) {\n            input.type = 'text';\n        }\n        input.name = this.name;\n        input.id = this.name;\n        \n        // Add event listeners to prevent line breaks in single-line mode\n        if (!this.isMultilines) {\n            input.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                }\n            });\n            \n            input.addEventListener('paste', (e) => {\n                e.preventDefault();\n                const paste = (e.clipboardData || window.clipboardData).getData('text');\n                const cleanedPaste = paste.replace(/\\r?\\n|\\r/g, '');\n                const start = input.selectionStart;\n                const end = input.selectionEnd;\n                const currentValue = input.value;\n                input.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);\n                input.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);\n            });\n        }\n        \n        body.appendChild(input);\n        \n        if (!preview) {\n            const config = this.root.querySelector('.q-config');\n            \n            const checkboxLabel = document.createElement('label');\n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.className = 'q-multilines';\n            checkbox.checked = this.isMultilines;\n            checkbox.addEventListener('change', () => {\n                this.isMultilines = checkbox.checked;\n                this.updateInputType();\n            });\n            \n            checkboxLabel.appendChild(checkbox);\n            checkboxLabel.appendChild(document.createTextNode(' Multilines'));\n            \n            config.insertBefore(checkboxLabel, config.firstChild);\n        }\n    }\n    \n    updateInputType() {\n        const body = this.root.querySelector('.q-body');\n        const oldInput = body.querySelector('input, textarea');\n        const value = oldInput.value;\n        \n        const newInput = document.createElement(this.isMultilines ? 'textarea' : 'input');\n        if (!this.isMultilines) {\n            newInput.type = 'text';\n        }\n        newInput.name = this.name;\n        newInput.id = this.name;\n        \n        // Clean value if switching to single-line mode\n        if (!this.isMultilines) {\n            newInput.value = value.replace(/\\r?\\n|\\r/g, '');\n            \n            // Add event listeners to prevent line breaks\n            newInput.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                }\n            });\n            \n            newInput.addEventListener('paste', (e) => {\n                e.preventDefault();\n                const paste = (e.clipboardData || window.clipboardData).getData('text');\n                const cleanedPaste = paste.replace(/\\r?\\n|\\r/g, '');\n                const start = newInput.selectionStart;\n                const end = newInput.selectionEnd;\n                const currentValue = newInput.value;\n                newInput.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);\n                newInput.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);\n            });\n        } else {\n            newInput.value = value;\n        }\n        \n        body.replaceChild(newInput, oldInput);\n    }\n}",
    "common/Question.js": "export class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n        \n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        \n        if (!preview) {\n            legend.contentEditable = true;\n        }\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        const config = document.createElement('div');\n        config.className = 'q-config';\n        if (preview) {\n            config.style.display = 'none';\n        }\n        \n        const removeButton = document.createElement('button');\n        removeButton.className = 'q-remove';\n        removeButton.textContent = 'Remove';\n        removeButton.type = 'button';\n        removeButton.addEventListener('click', () => {\n            this.root.remove();\n        });\n        \n        config.appendChild(removeButton);\n        \n        this.root.appendChild(legend);\n        this.root.appendChild(body);\n        this.root.appendChild(config);\n    }\n}",
    "common/RankingQuestion.js": "import { Question } from './Question.js';\n\nexport class RankingQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        this.currentOrder = [];\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        if (this.preview) {\n            this.currentOrder = this.options.map((_, i) => i);\n            \n            const hiddenInput = document.createElement('input');\n            hiddenInput.type = 'hidden';\n            hiddenInput.name = this.name;\n            hiddenInput.value = this.currentOrder.join(',');\n            body.appendChild(hiddenInput);\n        }\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            optionRow.draggable = this.preview;\n            optionRow.dataset.index = index;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                optionRow.appendChild(optionText);\n                optionRow.appendChild(removeButton);\n            } else {\n                optionRow.appendChild(optionText);\n                \n                optionRow.addEventListener('dragstart', (e) => {\n                    e.dataTransfer.setData('text/plain', index);\n                    optionRow.classList.add('dragging');\n                });\n                \n                optionRow.addEventListener('dragend', () => {\n                    optionRow.classList.remove('dragging');\n                });\n                \n                optionRow.addEventListener('dragover', (e) => {\n                    e.preventDefault();\n                });\n                \n                optionRow.addEventListener('drop', (e) => {\n                    e.preventDefault();\n                    const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));\n                    const targetIndex = parseInt(optionRow.dataset.index);\n                    \n                    if (sourceIndex !== targetIndex) {\n                        // Get the current order from the displayed elements\n                        const displayOrder = [];\n                        const displayedOptions = body.querySelectorAll('.option');\n                        displayedOptions.forEach(opt => {\n                            displayOrder.push(parseInt(opt.dataset.index));\n                        });\n                        \n                        // Find positions in the current display order\n                        const sourcePos = displayOrder.indexOf(sourceIndex);\n                        const targetPos = displayOrder.indexOf(targetIndex);\n                        \n                        // Remove source from current position\n                        displayOrder.splice(sourcePos, 1);\n                        \n                        // Insert source after target position\n                        const insertPos = sourcePos < targetPos ? targetPos : targetPos + 1;\n                        displayOrder.splice(insertPos, 0, sourceIndex);\n                        \n                        // Update currentOrder and re-render\n                        this.currentOrder = displayOrder;\n                        this.reorderOptions();\n                        this.updateHiddenInput();\n                    }\n                });\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n    \n    reorderOptions() {\n        if (!this.preview) return;\n        \n        const body = this.root.querySelector('.q-body');\n        const hiddenInput = body.querySelector('input[type=\"hidden\"]');\n        \n        // Clear body except hidden input\n        const optionElements = body.querySelectorAll('.option');\n        optionElements.forEach(el => el.remove());\n        \n        // Re-add options in new order\n        this.currentOrder.forEach(originalIndex => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            optionRow.draggable = true;\n            optionRow.dataset.index = originalIndex;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = this.options[originalIndex];\n            \n            optionRow.appendChild(optionText);\n            \n            optionRow.addEventListener('dragstart', (e) => {\n                e.dataTransfer.setData('text/plain', originalIndex);\n                optionRow.classList.add('dragging');\n            });\n            \n            optionRow.addEventListener('dragend', () => {\n                optionRow.classList.remove('dragging');\n            });\n            \n            optionRow.addEventListener('dragover', (e) => {\n                e.preventDefault();\n            });\n            \n            optionRow.addEventListener('drop', (e) => {\n                e.preventDefault();\n                const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));\n                const targetIndex = parseInt(optionRow.dataset.index);\n                \n                if (sourceIndex !== targetIndex) {\n                    // Get the current order from the displayed elements\n                    const displayOrder = [];\n                    const displayedOptions = body.querySelectorAll('.option');\n                    displayedOptions.forEach(opt => {\n                        displayOrder.push(parseInt(opt.dataset.index));\n                    });\n                    \n                    // Find positions in the current display order\n                    const sourcePos = displayOrder.indexOf(sourceIndex);\n                    const targetPos = displayOrder.indexOf(targetIndex);\n                    \n                    // Remove source from current position\n                    displayOrder.splice(sourcePos, 1);\n                    \n                    // Insert source after target position\n                    const insertPos = sourcePos < targetPos ? targetPos : targetPos + 1;\n                    displayOrder.splice(insertPos, 0, sourceIndex);\n                    \n                    // Update currentOrder and re-render\n                    this.currentOrder = displayOrder;\n                    this.reorderOptions();\n                    this.updateHiddenInput();\n                }\n            });\n            \n            body.appendChild(optionRow);\n        });\n    }\n    \n    updateHiddenInput() {\n        const hiddenInput = this.root.querySelector(`input[name=\"${this.name}\"]`);\n        if (hiddenInput) {\n            hiddenInput.value = this.currentOrder.join(',');\n        }\n    }\n}",
    "common/RatingQuestion.js": "import { Question } from './Question.js';\n\nexport class RatingQuestion extends Question {\n    constructor(title, name, preview = false, starCount = 5) {\n        super(title, name, preview);\n        this.starCount = starCount;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const config = this.root.querySelector('.q-config');\n            \n            const starCountInput = document.createElement('input');\n            starCountInput.type = 'number';\n            starCountInput.className = 'q-starCount';\n            starCountInput.value = this.starCount.toString();\n            starCountInput.min = '1';\n            starCountInput.max = '10';\n            starCountInput.addEventListener('change', () => {\n                this.starCount = parseInt(starCountInput.value) || 5;\n                this.renderStars();\n            });\n            \n            const starCountLabel = document.createElement('label');\n            starCountLabel.textContent = 'Star Count: ';\n            starCountLabel.appendChild(starCountInput);\n            \n            config.insertBefore(starCountLabel, config.firstChild);\n        }\n        \n        this.renderStars();\n    }\n    \n    renderStars() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '0';\n        body.appendChild(hiddenInput);\n        \n        for (let i = 1; i <= this.starCount; i++) {\n            const starOption = document.createElement('span');\n            starOption.className = 'option';\n            starOption.textContent = '★';\n            starOption.style.cursor = 'pointer';\n            starOption.style.fontSize = '24px';\n            starOption.style.color = '#ccc';\n            starOption.style.marginRight = '5px';\n            \n            starOption.addEventListener('click', () => {\n                const rating = i / this.starCount;\n                hiddenInput.value = rating.toString();\n                this.highlightStars(i);\n            });\n            \n            starOption.addEventListener('mouseenter', () => {\n                this.highlightStars(i);\n            });\n            \n            body.appendChild(starOption);\n        }\n        \n        body.addEventListener('mouseleave', () => {\n            const currentRating = parseFloat(hiddenInput.value);\n            const currentStars = Math.round(currentRating * this.starCount);\n            this.highlightStars(currentStars);\n        });\n    }\n    \n    highlightStars(count) {\n        const stars = this.root.querySelectorAll('.option');\n        stars.forEach((star, index) => {\n            if (index < count) {\n                star.style.color = '#ffd700';\n            } else {\n                star.style.color = '#ccc';\n            }\n        });\n    }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.value = index;\n            radio.id = `${this.name}-${index}`;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\nimport { OpenQuestion } from './OpenQuestion.js';\nimport { RatingQuestion } from './RatingQuestion.js';\nimport { RankingQuestion } from './RankingQuestion.js';\nimport { NpsQuestion } from './NpsQuestion.js';\n\nexport class SurveyDesign {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.addButton = document.createElement('button');\n        this.addButton.textContent = 'Add Question';\n        this.addButton.className = 'add-question';\n        this.addButton.type = 'button';\n        \n        this.addButton.addEventListener('click', () => {\n            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'question-' + Date.now();\n            \n            const question = new Question(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addSingleButton = document.createElement('button');\n        this.addSingleButton.textContent = 'Add Single Selection';\n        this.addSingleButton.className = 'add-single';\n        this.addSingleButton.type = 'button';\n        \n        this.addSingleButton.addEventListener('click', () => {\n            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Yes', 'No', 'Maybe'],\n                ['Apple', 'Orange', 'Banana', 'Grape']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'single-' + Date.now();\n            \n            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addMultiButton = document.createElement('button');\n        this.addMultiButton.textContent = 'Add Multi Selection';\n        this.addMultiButton.className = 'add-multi';\n        this.addMultiButton.type = 'button';\n        \n        this.addMultiButton.addEventListener('click', () => {\n            const titles = ['Which colors do you like?', 'What sizes do you prefer?', 'How did you hear about us?', 'What features do you want?', 'Which topics interest you?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],\n                ['Sports', 'Music', 'Movies', 'Books', 'Travel']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'multi-' + Date.now();\n            \n            const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addOpenButton = document.createElement('button');\n        this.addOpenButton.textContent = 'Add Open Question';\n        this.addOpenButton.className = 'add-open';\n        this.addOpenButton.type = 'button';\n        \n        this.addOpenButton.addEventListener('click', () => {\n            const titles = ['Tell us about yourself', 'What are your thoughts?', 'Describe your experience', 'Any additional comments?', 'What would you improve?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'open-' + Date.now();\n            \n            const question = new OpenQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addRatingButton = document.createElement('button');\n        this.addRatingButton.textContent = 'Add Rating';\n        this.addRatingButton.className = 'add-rating';\n        this.addRatingButton.type = 'button';\n        \n        this.addRatingButton.addEventListener('click', () => {\n            const titles = ['How would you rate our service?', 'Rate your experience', 'How satisfied are you?', 'Rate this product', 'Overall rating'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'rating-' + Date.now();\n            \n            const question = new RatingQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addRankingButton = document.createElement('button');\n        this.addRankingButton.textContent = 'Add Ranking';\n        this.addRankingButton.className = 'add-ranking';\n        this.addRankingButton.type = 'button';\n        \n        this.addRankingButton.addEventListener('click', () => {\n            const titles = ['Rank your preferences', 'Order by importance', 'Rank these options', 'Prioritize these items', 'Order from best to worst'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],\n                ['Sports', 'Music', 'Movies', 'Books', 'Travel']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'ranking-' + Date.now();\n            \n            const question = new RankingQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addNpsButton = document.createElement('button');\n        this.addNpsButton.textContent = 'Add NPS';\n        this.addNpsButton.className = 'add-nps';\n        this.addNpsButton.type = 'button';\n        \n        this.addNpsButton.addEventListener('click', () => {\n            const titles = ['How likely are you to recommend us?', 'Would you recommend our service?', 'How likely are you to refer us to friends?', 'Recommend our product to others?', 'Rate likelihood to recommend'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'nps-' + Date.now();\n            \n            const question = new NpsQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.saveButton = document.createElement('button');\n        this.saveButton.textContent = 'Save';\n        this.saveButton.className = 'save';\n        this.saveButton.type = 'button';\n        \n        this.saveButton.addEventListener('click', () => {\n            this.saveSurveyData();\n        });\n        \n        this.previewButton = document.createElement('button');\n        this.previewButton.textContent = 'Preview';\n        this.previewButton.className = 'preview';\n        this.previewButton.type = 'button';\n        \n        this.previewButton.addEventListener('click', () => {\n            this.saveSurveyData();\n            window.open('preview.html', '_blank');\n        });\n        \n        this.form.appendChild(this.addButton);\n        this.form.appendChild(this.addSingleButton);\n        this.form.appendChild(this.addMultiButton);\n        this.form.appendChild(this.addOpenButton);\n        this.form.appendChild(this.addRatingButton);\n        this.form.appendChild(this.addRankingButton);\n        this.form.appendChild(this.addNpsButton);\n        this.form.appendChild(this.saveButton);\n        this.form.appendChild(this.previewButton);\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.addButton);\n    }\n    \n    saveSurveyData() {\n        const questions = [];\n        const questionElements = this.form.querySelectorAll('.q');\n        \n        questionElements.forEach(questionEl => {\n            const title = questionEl.querySelector('.q-title').textContent;\n            const name = questionEl.id;\n            let className = 'Question';\n            \n            if (questionEl.querySelector('.option')) {\n                if (questionEl.querySelector('input[type=\"radio\"]')) {\n                    className = 'SingleSelectionQuestion';\n                } else if (questionEl.querySelector('input[type=\"checkbox\"]')) {\n                    className = 'MultiSelectionQuestion';\n                } else if (questionEl.querySelector('span.option') && questionEl.querySelector('.nps-scale')) {\n                    className = 'NpsQuestion';\n                } else if (questionEl.querySelector('span.option')) {\n                    className = 'RatingQuestion';\n                } else if (questionEl.querySelector('.option[draggable=\"true\"]')) {\n                    className = 'RankingQuestion';\n                } else {\n                    className = 'RankingQuestion';\n                }\n            } else if (questionEl.querySelector('input[type=\"text\"], textarea')) {\n                className = 'OpenQuestion';\n            }\n            \n            const questionData = {\n                className: className,\n                title: title,\n                name: name\n            };\n            \n            if (className === 'SingleSelectionQuestion' || className === 'MultiSelectionQuestion' || className === 'RankingQuestion') {\n                const options = [];\n                const optionElements = questionEl.querySelectorAll('.option-text');\n                optionElements.forEach(optionEl => {\n                    options.push(optionEl.textContent);\n                });\n                questionData.options = options;\n            }\n            \n            if (className === 'OpenQuestion') {\n                const isMultilines = questionEl.querySelector('textarea') !== null;\n                questionData.isMultilines = isMultilines;\n            }\n            \n            if (className === 'RatingQuestion') {\n                const starCount = questionEl.querySelectorAll('span.option').length;\n                questionData.starCount = starCount;\n            }\n            \n            questions.push(questionData);\n        });\n        \n        const surveyData = {\n            title: this.title,\n            questions: questions\n        };\n        \n        localStorage.setItem('data', JSON.stringify(surveyData));\n    }\n}",
    "common/SurveyPreview.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\nimport { OpenQuestion } from './OpenQuestion.js';\nimport { RatingQuestion } from './RatingQuestion.js';\nimport { RankingQuestion } from './RankingQuestion.js';\nimport { NpsQuestion } from './NpsQuestion.js';\n\nexport class SurveyPreview {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.loadSurveyData();\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.form.lastElementChild);\n    }\n    \n    loadSurveyData() {\n        const data = localStorage.getItem('data');\n        if (data) {\n            const surveyData = JSON.parse(data);\n            \n            surveyData.questions.forEach(questionData => {\n                let question;\n                if (questionData.className === 'SingleSelectionQuestion') {\n                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'MultiSelectionQuestion') {\n                    question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'OpenQuestion') {\n                    question = new OpenQuestion(questionData.title, questionData.name, true, questionData.isMultilines || false);\n                } else if (questionData.className === 'RatingQuestion') {\n                    question = new RatingQuestion(questionData.title, questionData.name, true, questionData.starCount || 5);\n                } else if (questionData.className === 'RankingQuestion') {\n                    question = new RankingQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'NpsQuestion') {\n                    question = new NpsQuestion(questionData.title, questionData.name, true);\n                } else {\n                    question = new Question(questionData.title, questionData.name, true);\n                }\n                this.appendQuestion(question);\n            });\n        }\n    }\n}",
    "design.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\nconsole.log('Design page loaded');\n\nconst surveyDesign = new SurveyDesign('form', 'Survey Design');",
    "preview.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}\n\nbutton {\n    padding: 10px 20px;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 3px;\n    cursor: pointer;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "import { SurveyPreview } from './common/SurveyPreview.js';\n\nconsole.log('Preview page loaded');\n\nconst surveyPreview = new SurveyPreview('form', 'Survey Preview');"
  },
  "type": "normal",
  "task": "Class LikertQuestion (file 'common/LikertQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), options (string array), statements (string array). LikertQuestion is a table whose each row represents a statement (single selection), and each column is a radio option. Store each statement selection value in the control whose name is like {param-name}_{statement-index}. Add a button (class 'add-likert') in 'common/SurveyDesign.js', and click it to create a LikertQuestion (random title, unique name, 5 random options, 3 statements) whose root is prepended to the form."
}
```
        
        
*Response (5766 outputTokens):*


```js
common/LikertQuestion.js
import { Question } from './Question.js';

export class LikertQuestion extends Question {
    constructor(title, name, preview = false, options = [], statements = []) {
        super(title, name, preview);
        this.options = options;
        this.statements = statements;
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const addOptionButton = document.createElement('button');
            addOptionButton.className = 'add-option';
            addOptionButton.textContent = 'Add Option';
            addOptionButton.type = 'button';
            addOptionButton.addEventListener('click', () => {
                this.addOption('New Option');
            });
            
            const addStatementButton = document.createElement('button');
            addStatementButton.className = 'add-statement';
            addStatementButton.textContent = 'Add Statement';
            addStatementButton.type = 'button';
            addStatementButton.addEventListener('click', () => {
                this.addStatement('New Statement');
            });
            
            const config = this.root.querySelector('.q-config');
            config.insertBefore(addOptionButton, config.firstChild);
            config.insertBefore(addStatementButton, config.firstChild);
        }
        
        this.renderTable();
    }
    
    addOption(text) {
        this.options.push(text);
        this.renderTable();
    }
    
    removeOption(index) {
        this.options.splice(index, 1);
        this.renderTable();
    }
    
    addStatement(text) {
        this.statements.push(text);
        this.renderTable();
    }
    
    removeStatement(index) {
        this.statements.splice(index, 1);
        this.renderTable();
    }
    
    renderTable() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';
        
        const table = document.createElement('table');
        table.className = 'likert-table';
        
        // Create header row with options
        const headerRow = document.createElement('tr');
        const emptyCell = document.createElement('th');
        headerRow.appendChild(emptyCell);
        
        this.options.forEach((option, index) => {
            const headerCell = document.createElement('th');
            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = option;
            
            if (!this.preview) {
                optionText.contentEditable = true;
                optionText.addEventListener('blur', () => {
                    this.options[index] = optionText.textContent;
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-option';
                removeButton.textContent = 'X';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeOption(index);
                });
                
                headerCell.appendChild(optionText);
                headerCell.appendChild(removeButton);
            } else {
                headerCell.appendChild(optionText);
            }
            
            headerRow.appendChild(headerCell);
        });
        
        table.appendChild(headerRow);
        
        // Create rows for statements
        this.statements.forEach((statement, statementIndex) => {
            const row = document.createElement('tr');
            const statementCell = document.createElement('td');
            
            const statementText = document.createElement('span');
            statementText.className = 'statement-text';
            statementText.textContent = statement;
            
            if (!this.preview) {
                statementText.contentEditable = true;
                statementText.addEventListener('blur', () => {
                    this.statements[statementIndex] = statementText.textContent;
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-statement';
                removeButton.textContent = 'X';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeStatement(statementIndex);
                });
                
                statementCell.appendChild(statementText);
                statementCell.appendChild(removeButton);
            } else {
                statementCell.appendChild(statementText);
            }
            
            row.appendChild(statementCell);
            
            // Add radio buttons for each option
            this.options.forEach((option, optionIndex) => {
                const optionCell = document.createElement('td');
                const radio = document.createElement('input');
                radio.type = 'radio';
                radio.name = `${this.name}_${statementIndex}`;
                radio.value = optionIndex;
                radio.id = `${this.name}_${statementIndex}_${optionIndex}`;
                
                optionCell.appendChild(radio);
                row.appendChild(optionCell);
            });
            
            table.appendChild(row);
        });
        
        body.appendChild(table);
    }
}
```
  
  

```js
common/SurveyDesign.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';
import { OpenQuestion } from './OpenQuestion.js';
import { RatingQuestion } from './RatingQuestion.js';
import { RankingQuestion } from './RankingQuestion.js';
import { NpsQuestion } from './NpsQuestion.js';
import { LikertQuestion } from './LikertQuestion.js';

export class SurveyDesign {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.addButton = document.createElement('button');
        this.addButton.textContent = 'Add Question';
        this.addButton.className = 'add-question';
        this.addButton.type = 'button';
        
        this.addButton.addEventListener('click', () => {
            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'question-' + Date.now();
            
            const question = new Question(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addSingleButton = document.createElement('button');
        this.addSingleButton.textContent = 'Add Single Selection';
        this.addSingleButton.className = 'add-single';
        this.addSingleButton.type = 'button';
        
        this.addSingleButton.addEventListener('click', () => {
            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Yes', 'No', 'Maybe'],
                ['Apple', 'Orange', 'Banana', 'Grape']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'single-' + Date.now();
            
            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addMultiButton = document.createElement('button');
        this.addMultiButton.textContent = 'Add Multi Selection';
        this.addMultiButton.className = 'add-multi';
        this.addMultiButton.type = 'button';
        
        this.addMultiButton.addEventListener('click', () => {
            const titles = ['Which colors do you like?', 'What sizes do you prefer?', 'How did you hear about us?', 'What features do you want?', 'Which topics interest you?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],
                ['Sports', 'Music', 'Movies', 'Books', 'Travel']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'multi-' + Date.now();
            
            const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addOpenButton = document.createElement('button');
        this.addOpenButton.textContent = 'Add Open Question';
        this.addOpenButton.className = 'add-open';
        this.addOpenButton.type = 'button';
        
        this.addOpenButton.addEventListener('click', () => {
            const titles = ['Tell us about yourself', 'What are your thoughts?', 'Describe your experience', 'Any additional comments?', 'What would you improve?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'open-' + Date.now();
            
            const question = new OpenQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addRatingButton = document.createElement('button');
        this.addRatingButton.textContent = 'Add Rating';
        this.addRatingButton.className = 'add-rating';
        this.addRatingButton.type = 'button';
        
        this.addRatingButton.addEventListener('click', () => {
            const titles = ['How would you rate our service?', 'Rate your experience', 'How satisfied are you?', 'Rate this product', 'Overall rating'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'rating-' + Date.now();
            
            const question = new RatingQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addRankingButton = document.createElement('button');
        this.addRankingButton.textContent = 'Add Ranking';
        this.addRankingButton.className = 'add-ranking';
        this.addRankingButton.type = 'button';
        
        this.addRankingButton.addEventListener('click', () => {
            const titles = ['Rank your preferences', 'Order by importance', 'Rank these options', 'Prioritize these items', 'Order from best to worst'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],
                ['Sports', 'Music', 'Movies', 'Books', 'Travel']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'ranking-' + Date.now();
            
            const question = new RankingQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addNpsButton = document.createElement('button');
        this.addNpsButton.textContent = 'Add NPS';
        this.addNpsButton.className = 'add-nps';
        this.addNpsButton.type = 'button';
        
        this.addNpsButton.addEventListener('click', () => {
            const titles = ['How likely are you to recommend us?', 'Would you recommend our service?', 'How likely are you to refer us to friends?', 'Recommend our product to others?', 'Rate likelihood to recommend'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'nps-' + Date.now();
            
            const question = new NpsQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addLikertButton = document.createElement('button');
        this.addLikertButton.textContent = 'Add Likert';
        this.addLikertButton.className = 'add-likert';
        this.addLikertButton.type = 'button';
        
        this.addLikertButton.addEventListener('click', () => {
            const titles = ['Rate the following statements', 'How much do you agree?', 'Please evaluate each item', 'Rate your agreement level', 'Assessment scale'];
            const allOptions = [
                ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'],
                ['Very Poor', 'Poor', 'Fair', 'Good', 'Excellent'],
                ['Never', 'Rarely', 'Sometimes', 'Often', 'Always'],
                ['Very Unsatisfied', 'Unsatisfied', 'Neutral', 'Satisfied', 'Very Satisfied'],
                ['Strongly Oppose', 'Oppose', 'Neutral', 'Support', 'Strongly Support']
            ];
            const allStatements = [
                ['I am satisfied with the service', 'The staff was helpful', 'The process was easy'],
                ['The quality meets expectations', 'The price is reasonable', 'I would recommend this'],
                ['Communication was clear', 'Response time was good', 'The result was satisfactory'],
                ['The interface is user-friendly', 'Features work as expected', 'Performance is reliable'],
                ['Training was comprehensive', 'Support was available', 'Documentation was helpful']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomStatementsSet = allStatements[Math.floor(Math.random() * allStatements.length)];
            const uniqueName = 'likert-' + Date.now();
            
            const question = new LikertQuestion(randomTitle, uniqueName, false, randomOptionsSet, randomStatementsSet);
            this.prependQuestion(question);
        });
        
        this.saveButton = document.createElement('button');
        this.saveButton.textContent = 'Save';
        this.saveButton.className = 'save';
        this.saveButton.type = 'button';
        
        this.saveButton.addEventListener('click', () => {
            this.saveSurveyData();
        });
        
        this.previewButton = document.createElement('button');
        this.previewButton.textContent = 'Preview';
        this.previewButton.className = 'preview';
        this.previewButton.type = 'button';
        
        this.previewButton.addEventListener('click', () => {
            this.saveSurveyData();
            window.open('preview.html', '_blank');
        });
        
        this.form.appendChild(this.addButton);
        this.form.appendChild(this.addSingleButton);
        this.form.appendChild(this.addMultiButton);
        this.form.appendChild(this.addOpenButton);
        this.form.appendChild(this.addRatingButton);
        this.form.appendChild(this.addRankingButton);
        this.form.appendChild(this.addNpsButton);
        this.form.appendChild(this.addLikertButton);
        this.form.appendChild(this.saveButton);
        this.form.appendChild(this.previewButton);
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.addButton);
    }
    
    saveSurveyData() {
        const questions = [];
        const questionElements = this.form.querySelectorAll('.q');
        
        questionElements.forEach(questionEl => {
            const title = questionEl.querySelector('.q-title').textContent;
            const name = questionEl.id;
            let className = 'Question';
            
            if (questionEl.querySelector('.likert-table')) {
                className = 'LikertQuestion';
            } else if (questionEl.querySelector('.option')) {
                if (questionEl.querySelector('input[type="radio"]')) {
                    className = 'SingleSelectionQuestion';
                } else if (questionEl.querySelector('input[type="checkbox"]')) {
                    className = 'MultiSelectionQuestion';
                } else if (questionEl.querySelector('span.option') && questionEl.querySelector('.nps-scale')) {
                    className = 'NpsQuestion';
                } else if (questionEl.querySelector('span.option')) {
                    className = 'RatingQuestion';
                } else if (questionEl.querySelector('.option[draggable="true"]')) {
                    className = 'RankingQuestion';
                } else {
                    className = 'RankingQuestion';
                }
            } else if (questionEl.querySelector('input[type="text"], textarea')) {
                className = 'OpenQuestion';
            }
            
            const questionData = {
                className: className,
                title: title,
                name: name
            };
            
            if (className === 'SingleSelectionQuestion' || className === 'MultiSelectionQuestion' || className === 'RankingQuestion') {
                const options = [];
                const optionElements = questionEl.querySelectorAll('.option-text');
                optionElements.forEach(optionEl => {
                    options.push(optionEl.textContent);
                });
                questionData.options = options;
            }
            
            if (className === 'LikertQuestion') {
                const options = [];
                const optionElements = questionEl.querySelectorAll('th .option-text');
                optionElements.forEach(optionEl => {
                    options.push(optionEl.textContent);
                });
                questionData.options = options;
                
                const statements = [];
                const statementElements = questionEl.querySelectorAll('.statement-text');
                statementElements.forEach(statementEl => {
                    statements.push(statementEl.textContent);
                });
                questionData.statements = statements;
            }
            
            if (className === 'OpenQuestion') {
                const isMultilines = questionEl.querySelector('textarea') !== null;
                questionData.isMultilines = isMultilines;
            }
            
            if (className === 'RatingQuestion') {
                const starCount = questionEl.querySelectorAll('span.option').length;
                questionData.starCount = starCount;
            }
            
            questions.push(questionData);
        });
        
        const surveyData = {
            title: this.title,
            questions: questions
        };
        
        localStorage.setItem('data', JSON.stringify(surveyData));
    }
}
```
  
  

```js
common/SurveyPreview.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';
import { OpenQuestion } from './OpenQuestion.js';
import { RatingQuestion } from './RatingQuestion.js';
import { RankingQuestion } from './RankingQuestion.js';
import { NpsQuestion } from './NpsQuestion.js';
import { LikertQuestion } from './LikertQuestion.js';

export class SurveyPreview {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.loadSurveyData();
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.form.lastElementChild);
    }
    
    loadSurveyData() {
        const data = localStorage.getItem('data');
        if (data) {
            const surveyData = JSON.parse(data);
            
            surveyData.questions.forEach(questionData => {
                let question;
                if (questionData.className === 'SingleSelectionQuestion') {
                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'MultiSelectionQuestion') {
                    question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'OpenQuestion') {
                    question = new OpenQuestion(questionData.title, questionData.name, true, questionData.isMultilines || false);
                } else if (questionData.className === 'RatingQuestion') {
                    question = new RatingQuestion(questionData.title, questionData.name, true, questionData.starCount || 5);
                } else if (questionData.className === 'RankingQuestion') {
                    question = new RankingQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'NpsQuestion') {
                    question = new NpsQuestion(questionData.title, questionData.name, true);
                } else if (questionData.className === 'LikertQuestion') {
                    question = new LikertQuestion(questionData.title, questionData.name, true, questionData.options || [], questionData.statements || []);
                } else {
                    question = new Question(questionData.title, questionData.name, true);
                }
                this.appendQuestion(question);
            });
        }
    }
}
```
  
  





			  
			  

### task-13
				
#### 1st Attempt ❌
        
*Description:*
Click config panel button (class 'add-statement') to add an statement row. In design page each statement row (class 'statement'), user can click button (class 'remove-statement') to remove an statement row, click statement text (class 'statement-text') to edit it in place. In design page each option cell (class 'option'), user can click button (class 'add-option') to add an option column, click button (class 'remove-option') to remove an option column, click option text (class 'option-text') to edit it in place.
        

*Screenshot:*
![screenshot-task-13-0](./task-13-1.png)

        
    
*Request (13442 inputTokens):*
        
```json
{
  "files": {
    "common/LikertQuestion.js": "import { Question } from './Question.js';\n\nexport class LikertQuestion extends Question {\n    constructor(title, name, preview = false, options = [], statements = []) {\n        super(title, name, preview);\n        this.options = options;\n        this.statements = statements;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const addStatementButton = document.createElement('button');\n            addStatementButton.className = 'add-statement';\n            addStatementButton.textContent = 'Add Statement';\n            addStatementButton.type = 'button';\n            addStatementButton.addEventListener('click', () => {\n                this.addStatement('New Statement');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n            config.insertBefore(addStatementButton, config.firstChild);\n        }\n        \n        this.renderTable();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderTable();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderTable();\n    }\n    \n    addStatement(text) {\n        this.statements.push(text);\n        this.renderTable();\n    }\n    \n    removeStatement(index) {\n        this.statements.splice(index, 1);\n        this.renderTable();\n    }\n    \n    renderTable() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        const table = document.createElement('table');\n        table.className = 'likert-table';\n        \n        // Create header row with options\n        const headerRow = document.createElement('tr');\n        const emptyCell = document.createElement('th');\n        headerRow.appendChild(emptyCell);\n        \n        this.options.forEach((option, index) => {\n            const headerCell = document.createElement('th');\n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'X';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                headerCell.appendChild(optionText);\n                headerCell.appendChild(removeButton);\n            } else {\n                headerCell.appendChild(optionText);\n            }\n            \n            headerRow.appendChild(headerCell);\n        });\n        \n        table.appendChild(headerRow);\n        \n        // Create rows for statements\n        this.statements.forEach((statement, statementIndex) => {\n            const row = document.createElement('tr');\n            const statementCell = document.createElement('td');\n            \n            const statementText = document.createElement('span');\n            statementText.className = 'statement-text';\n            statementText.textContent = statement;\n            \n            if (!this.preview) {\n                statementText.contentEditable = true;\n                statementText.addEventListener('blur', () => {\n                    this.statements[statementIndex] = statementText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-statement';\n                removeButton.textContent = 'X';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeStatement(statementIndex);\n                });\n                \n                statementCell.appendChild(statementText);\n                statementCell.appendChild(removeButton);\n            } else {\n                statementCell.appendChild(statementText);\n            }\n            \n            row.appendChild(statementCell);\n            \n            // Add radio buttons for each option\n            this.options.forEach((option, optionIndex) => {\n                const optionCell = document.createElement('td');\n                const radio = document.createElement('input');\n                radio.type = 'radio';\n                radio.name = `${this.name}_${statementIndex}`;\n                radio.value = optionIndex;\n                radio.id = `${this.name}_${statementIndex}_${optionIndex}`;\n                \n                optionCell.appendChild(radio);\n                row.appendChild(optionCell);\n            });\n            \n            table.appendChild(row);\n        });\n        \n        body.appendChild(table);\n    }\n}",
    "common/MultiSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.value = index;\n            checkbox.id = `${this.name}-${index}`;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(checkbox);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(checkbox);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n}",
    "common/NpsQuestion.js": "import { Question } from './Question.js';\n\nexport class NpsQuestion extends Question {\n    constructor(title, name, preview = false) {\n        super(title, name, preview);\n        \n        const body = this.root.querySelector('.q-body');\n        \n        this.renderNpsScale();\n    }\n    \n    renderNpsScale() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '';\n        body.appendChild(hiddenInput);\n        \n        const scaleContainer = document.createElement('div');\n        scaleContainer.className = 'nps-scale';\n        \n        for (let i = 0; i <= 10; i++) {\n            const scoreOption = document.createElement('span');\n            scoreOption.className = 'option';\n            scoreOption.textContent = i;\n            scoreOption.style.cursor = 'pointer';\n            scoreOption.style.fontSize = '16px';\n            scoreOption.style.color = '#333';\n            scoreOption.style.border = '1px solid #ccc';\n            scoreOption.style.padding = '10px';\n            scoreOption.style.marginRight = '5px';\n            scoreOption.style.display = 'inline-block';\n            scoreOption.style.textAlign = 'center';\n            scoreOption.style.minWidth = '30px';\n            scoreOption.dataset.score = i;\n            \n            scoreOption.addEventListener('click', () => {\n                hiddenInput.value = i.toString();\n                this.highlightScore(i);\n            });\n            \n            scaleContainer.appendChild(scoreOption);\n        }\n        \n        body.appendChild(scaleContainer);\n        \n        const labels = document.createElement('div');\n        labels.className = 'nps-labels';\n        labels.style.display = 'flex';\n        labels.style.justifyContent = 'space-between';\n        labels.style.marginTop = '10px';\n        \n        const notLikelyLabel = document.createElement('span');\n        notLikelyLabel.textContent = 'Not likely';\n        notLikelyLabel.style.fontSize = '12px';\n        notLikelyLabel.style.color = '#666';\n        \n        const veryLikelyLabel = document.createElement('span');\n        veryLikelyLabel.textContent = 'Very likely';\n        veryLikelyLabel.style.fontSize = '12px';\n        veryLikelyLabel.style.color = '#666';\n        \n        labels.appendChild(notLikelyLabel);\n        labels.appendChild(veryLikelyLabel);\n        \n        body.appendChild(labels);\n    }\n    \n    highlightScore(selectedScore) {\n        const scoreOptions = this.root.querySelectorAll('.option');\n        scoreOptions.forEach((option, index) => {\n            if (index === selectedScore) {\n                option.style.backgroundColor = '#007bff';\n                option.style.color = 'white';\n                option.style.borderColor = '#007bff';\n            } else {\n                option.style.backgroundColor = 'white';\n                option.style.color = '#333';\n                option.style.borderColor = '#ccc';\n            }\n        });\n    }\n}",
    "common/OpenQuestion.js": "import { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n    constructor(title, name, preview = false, isMultilines = false) {\n        super(title, name, preview);\n        this.isMultilines = isMultilines;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        const input = document.createElement(this.isMultilines ? 'textarea' : 'input');\n        if (!this.isMultilines) {\n            input.type = 'text';\n        }\n        input.name = this.name;\n        input.id = this.name;\n        \n        // Add event listeners to prevent line breaks in single-line mode\n        if (!this.isMultilines) {\n            input.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                }\n            });\n            \n            input.addEventListener('paste', (e) => {\n                e.preventDefault();\n                const paste = (e.clipboardData || window.clipboardData).getData('text');\n                const cleanedPaste = paste.replace(/\\r?\\n|\\r/g, '');\n                const start = input.selectionStart;\n                const end = input.selectionEnd;\n                const currentValue = input.value;\n                input.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);\n                input.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);\n            });\n        }\n        \n        body.appendChild(input);\n        \n        if (!preview) {\n            const config = this.root.querySelector('.q-config');\n            \n            const checkboxLabel = document.createElement('label');\n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.className = 'q-multilines';\n            checkbox.checked = this.isMultilines;\n            checkbox.addEventListener('change', () => {\n                this.isMultilines = checkbox.checked;\n                this.updateInputType();\n            });\n            \n            checkboxLabel.appendChild(checkbox);\n            checkboxLabel.appendChild(document.createTextNode(' Multilines'));\n            \n            config.insertBefore(checkboxLabel, config.firstChild);\n        }\n    }\n    \n    updateInputType() {\n        const body = this.root.querySelector('.q-body');\n        const oldInput = body.querySelector('input, textarea');\n        const value = oldInput.value;\n        \n        const newInput = document.createElement(this.isMultilines ? 'textarea' : 'input');\n        if (!this.isMultilines) {\n            newInput.type = 'text';\n        }\n        newInput.name = this.name;\n        newInput.id = this.name;\n        \n        // Clean value if switching to single-line mode\n        if (!this.isMultilines) {\n            newInput.value = value.replace(/\\r?\\n|\\r/g, '');\n            \n            // Add event listeners to prevent line breaks\n            newInput.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                }\n            });\n            \n            newInput.addEventListener('paste', (e) => {\n                e.preventDefault();\n                const paste = (e.clipboardData || window.clipboardData).getData('text');\n                const cleanedPaste = paste.replace(/\\r?\\n|\\r/g, '');\n                const start = newInput.selectionStart;\n                const end = newInput.selectionEnd;\n                const currentValue = newInput.value;\n                newInput.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);\n                newInput.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);\n            });\n        } else {\n            newInput.value = value;\n        }\n        \n        body.replaceChild(newInput, oldInput);\n    }\n}",
    "common/Question.js": "export class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n        \n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        \n        if (!preview) {\n            legend.contentEditable = true;\n        }\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        const config = document.createElement('div');\n        config.className = 'q-config';\n        if (preview) {\n            config.style.display = 'none';\n        }\n        \n        const removeButton = document.createElement('button');\n        removeButton.className = 'q-remove';\n        removeButton.textContent = 'Remove';\n        removeButton.type = 'button';\n        removeButton.addEventListener('click', () => {\n            this.root.remove();\n        });\n        \n        config.appendChild(removeButton);\n        \n        this.root.appendChild(legend);\n        this.root.appendChild(body);\n        this.root.appendChild(config);\n    }\n}",
    "common/RankingQuestion.js": "import { Question } from './Question.js';\n\nexport class RankingQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        this.currentOrder = [];\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        if (this.preview) {\n            this.currentOrder = this.options.map((_, i) => i);\n            \n            const hiddenInput = document.createElement('input');\n            hiddenInput.type = 'hidden';\n            hiddenInput.name = this.name;\n            hiddenInput.value = this.currentOrder.join(',');\n            body.appendChild(hiddenInput);\n        }\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            optionRow.draggable = this.preview;\n            optionRow.dataset.index = index;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                optionRow.appendChild(optionText);\n                optionRow.appendChild(removeButton);\n            } else {\n                optionRow.appendChild(optionText);\n                \n                optionRow.addEventListener('dragstart', (e) => {\n                    e.dataTransfer.setData('text/plain', index);\n                    optionRow.classList.add('dragging');\n                });\n                \n                optionRow.addEventListener('dragend', () => {\n                    optionRow.classList.remove('dragging');\n                });\n                \n                optionRow.addEventListener('dragover', (e) => {\n                    e.preventDefault();\n                });\n                \n                optionRow.addEventListener('drop', (e) => {\n                    e.preventDefault();\n                    const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));\n                    const targetIndex = parseInt(optionRow.dataset.index);\n                    \n                    if (sourceIndex !== targetIndex) {\n                        // Get the current order from the displayed elements\n                        const displayOrder = [];\n                        const displayedOptions = body.querySelectorAll('.option');\n                        displayedOptions.forEach(opt => {\n                            displayOrder.push(parseInt(opt.dataset.index));\n                        });\n                        \n                        // Find positions in the current display order\n                        const sourcePos = displayOrder.indexOf(sourceIndex);\n                        const targetPos = displayOrder.indexOf(targetIndex);\n                        \n                        // Remove source from current position\n                        displayOrder.splice(sourcePos, 1);\n                        \n                        // Insert source after target position\n                        const insertPos = sourcePos < targetPos ? targetPos : targetPos + 1;\n                        displayOrder.splice(insertPos, 0, sourceIndex);\n                        \n                        // Update currentOrder and re-render\n                        this.currentOrder = displayOrder;\n                        this.reorderOptions();\n                        this.updateHiddenInput();\n                    }\n                });\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n    \n    reorderOptions() {\n        if (!this.preview) return;\n        \n        const body = this.root.querySelector('.q-body');\n        const hiddenInput = body.querySelector('input[type=\"hidden\"]');\n        \n        // Clear body except hidden input\n        const optionElements = body.querySelectorAll('.option');\n        optionElements.forEach(el => el.remove());\n        \n        // Re-add options in new order\n        this.currentOrder.forEach(originalIndex => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            optionRow.draggable = true;\n            optionRow.dataset.index = originalIndex;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = this.options[originalIndex];\n            \n            optionRow.appendChild(optionText);\n            \n            optionRow.addEventListener('dragstart', (e) => {\n                e.dataTransfer.setData('text/plain', originalIndex);\n                optionRow.classList.add('dragging');\n            });\n            \n            optionRow.addEventListener('dragend', () => {\n                optionRow.classList.remove('dragging');\n            });\n            \n            optionRow.addEventListener('dragover', (e) => {\n                e.preventDefault();\n            });\n            \n            optionRow.addEventListener('drop', (e) => {\n                e.preventDefault();\n                const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));\n                const targetIndex = parseInt(optionRow.dataset.index);\n                \n                if (sourceIndex !== targetIndex) {\n                    // Get the current order from the displayed elements\n                    const displayOrder = [];\n                    const displayedOptions = body.querySelectorAll('.option');\n                    displayedOptions.forEach(opt => {\n                        displayOrder.push(parseInt(opt.dataset.index));\n                    });\n                    \n                    // Find positions in the current display order\n                    const sourcePos = displayOrder.indexOf(sourceIndex);\n                    const targetPos = displayOrder.indexOf(targetIndex);\n                    \n                    // Remove source from current position\n                    displayOrder.splice(sourcePos, 1);\n                    \n                    // Insert source after target position\n                    const insertPos = sourcePos < targetPos ? targetPos : targetPos + 1;\n                    displayOrder.splice(insertPos, 0, sourceIndex);\n                    \n                    // Update currentOrder and re-render\n                    this.currentOrder = displayOrder;\n                    this.reorderOptions();\n                    this.updateHiddenInput();\n                }\n            });\n            \n            body.appendChild(optionRow);\n        });\n    }\n    \n    updateHiddenInput() {\n        const hiddenInput = this.root.querySelector(`input[name=\"${this.name}\"]`);\n        if (hiddenInput) {\n            hiddenInput.value = this.currentOrder.join(',');\n        }\n    }\n}",
    "common/RatingQuestion.js": "import { Question } from './Question.js';\n\nexport class RatingQuestion extends Question {\n    constructor(title, name, preview = false, starCount = 5) {\n        super(title, name, preview);\n        this.starCount = starCount;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const config = this.root.querySelector('.q-config');\n            \n            const starCountInput = document.createElement('input');\n            starCountInput.type = 'number';\n            starCountInput.className = 'q-starCount';\n            starCountInput.value = this.starCount.toString();\n            starCountInput.min = '1';\n            starCountInput.max = '10';\n            starCountInput.addEventListener('change', () => {\n                this.starCount = parseInt(starCountInput.value) || 5;\n                this.renderStars();\n            });\n            \n            const starCountLabel = document.createElement('label');\n            starCountLabel.textContent = 'Star Count: ';\n            starCountLabel.appendChild(starCountInput);\n            \n            config.insertBefore(starCountLabel, config.firstChild);\n        }\n        \n        this.renderStars();\n    }\n    \n    renderStars() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '0';\n        body.appendChild(hiddenInput);\n        \n        for (let i = 1; i <= this.starCount; i++) {\n            const starOption = document.createElement('span');\n            starOption.className = 'option';\n            starOption.textContent = '★';\n            starOption.style.cursor = 'pointer';\n            starOption.style.fontSize = '24px';\n            starOption.style.color = '#ccc';\n            starOption.style.marginRight = '5px';\n            \n            starOption.addEventListener('click', () => {\n                const rating = i / this.starCount;\n                hiddenInput.value = rating.toString();\n                this.highlightStars(i);\n            });\n            \n            starOption.addEventListener('mouseenter', () => {\n                this.highlightStars(i);\n            });\n            \n            body.appendChild(starOption);\n        }\n        \n        body.addEventListener('mouseleave', () => {\n            const currentRating = parseFloat(hiddenInput.value);\n            const currentStars = Math.round(currentRating * this.starCount);\n            this.highlightStars(currentStars);\n        });\n    }\n    \n    highlightStars(count) {\n        const stars = this.root.querySelectorAll('.option');\n        stars.forEach((star, index) => {\n            if (index < count) {\n                star.style.color = '#ffd700';\n            } else {\n                star.style.color = '#ccc';\n            }\n        });\n    }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.value = index;\n            radio.id = `${this.name}-${index}`;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\nimport { OpenQuestion } from './OpenQuestion.js';\nimport { RatingQuestion } from './RatingQuestion.js';\nimport { RankingQuestion } from './RankingQuestion.js';\nimport { NpsQuestion } from './NpsQuestion.js';\nimport { LikertQuestion } from './LikertQuestion.js';\n\nexport class SurveyDesign {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.addButton = document.createElement('button');\n        this.addButton.textContent = 'Add Question';\n        this.addButton.className = 'add-question';\n        this.addButton.type = 'button';\n        \n        this.addButton.addEventListener('click', () => {\n            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'question-' + Date.now();\n            \n            const question = new Question(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addSingleButton = document.createElement('button');\n        this.addSingleButton.textContent = 'Add Single Selection';\n        this.addSingleButton.className = 'add-single';\n        this.addSingleButton.type = 'button';\n        \n        this.addSingleButton.addEventListener('click', () => {\n            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Yes', 'No', 'Maybe'],\n                ['Apple', 'Orange', 'Banana', 'Grape']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'single-' + Date.now();\n            \n            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addMultiButton = document.createElement('button');\n        this.addMultiButton.textContent = 'Add Multi Selection';\n        this.addMultiButton.className = 'add-multi';\n        this.addMultiButton.type = 'button';\n        \n        this.addMultiButton.addEventListener('click', () => {\n            const titles = ['Which colors do you like?', 'What sizes do you prefer?', 'How did you hear about us?', 'What features do you want?', 'Which topics interest you?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],\n                ['Sports', 'Music', 'Movies', 'Books', 'Travel']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'multi-' + Date.now();\n            \n            const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addOpenButton = document.createElement('button');\n        this.addOpenButton.textContent = 'Add Open Question';\n        this.addOpenButton.className = 'add-open';\n        this.addOpenButton.type = 'button';\n        \n        this.addOpenButton.addEventListener('click', () => {\n            const titles = ['Tell us about yourself', 'What are your thoughts?', 'Describe your experience', 'Any additional comments?', 'What would you improve?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'open-' + Date.now();\n            \n            const question = new OpenQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addRatingButton = document.createElement('button');\n        this.addRatingButton.textContent = 'Add Rating';\n        this.addRatingButton.className = 'add-rating';\n        this.addRatingButton.type = 'button';\n        \n        this.addRatingButton.addEventListener('click', () => {\n            const titles = ['How would you rate our service?', 'Rate your experience', 'How satisfied are you?', 'Rate this product', 'Overall rating'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'rating-' + Date.now();\n            \n            const question = new RatingQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addRankingButton = document.createElement('button');\n        this.addRankingButton.textContent = 'Add Ranking';\n        this.addRankingButton.className = 'add-ranking';\n        this.addRankingButton.type = 'button';\n        \n        this.addRankingButton.addEventListener('click', () => {\n            const titles = ['Rank your preferences', 'Order by importance', 'Rank these options', 'Prioritize these items', 'Order from best to worst'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],\n                ['Sports', 'Music', 'Movies', 'Books', 'Travel']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'ranking-' + Date.now();\n            \n            const question = new RankingQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addNpsButton = document.createElement('button');\n        this.addNpsButton.textContent = 'Add NPS';\n        this.addNpsButton.className = 'add-nps';\n        this.addNpsButton.type = 'button';\n        \n        this.addNpsButton.addEventListener('click', () => {\n            const titles = ['How likely are you to recommend us?', 'Would you recommend our service?', 'How likely are you to refer us to friends?', 'Recommend our product to others?', 'Rate likelihood to recommend'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'nps-' + Date.now();\n            \n            const question = new NpsQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addLikertButton = document.createElement('button');\n        this.addLikertButton.textContent = 'Add Likert';\n        this.addLikertButton.className = 'add-likert';\n        this.addLikertButton.type = 'button';\n        \n        this.addLikertButton.addEventListener('click', () => {\n            const titles = ['Rate the following statements', 'How much do you agree?', 'Please evaluate each item', 'Rate your agreement level', 'Assessment scale'];\n            const allOptions = [\n                ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'],\n                ['Very Poor', 'Poor', 'Fair', 'Good', 'Excellent'],\n                ['Never', 'Rarely', 'Sometimes', 'Often', 'Always'],\n                ['Very Unsatisfied', 'Unsatisfied', 'Neutral', 'Satisfied', 'Very Satisfied'],\n                ['Strongly Oppose', 'Oppose', 'Neutral', 'Support', 'Strongly Support']\n            ];\n            const allStatements = [\n                ['I am satisfied with the service', 'The staff was helpful', 'The process was easy'],\n                ['The quality meets expectations', 'The price is reasonable', 'I would recommend this'],\n                ['Communication was clear', 'Response time was good', 'The result was satisfactory'],\n                ['The interface is user-friendly', 'Features work as expected', 'Performance is reliable'],\n                ['Training was comprehensive', 'Support was available', 'Documentation was helpful']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomStatementsSet = allStatements[Math.floor(Math.random() * allStatements.length)];\n            const uniqueName = 'likert-' + Date.now();\n            \n            const question = new LikertQuestion(randomTitle, uniqueName, false, randomOptionsSet, randomStatementsSet);\n            this.prependQuestion(question);\n        });\n        \n        this.saveButton = document.createElement('button');\n        this.saveButton.textContent = 'Save';\n        this.saveButton.className = 'save';\n        this.saveButton.type = 'button';\n        \n        this.saveButton.addEventListener('click', () => {\n            this.saveSurveyData();\n        });\n        \n        this.previewButton = document.createElement('button');\n        this.previewButton.textContent = 'Preview';\n        this.previewButton.className = 'preview';\n        this.previewButton.type = 'button';\n        \n        this.previewButton.addEventListener('click', () => {\n            this.saveSurveyData();\n            window.open('preview.html', '_blank');\n        });\n        \n        this.form.appendChild(this.addButton);\n        this.form.appendChild(this.addSingleButton);\n        this.form.appendChild(this.addMultiButton);\n        this.form.appendChild(this.addOpenButton);\n        this.form.appendChild(this.addRatingButton);\n        this.form.appendChild(this.addRankingButton);\n        this.form.appendChild(this.addNpsButton);\n        this.form.appendChild(this.addLikertButton);\n        this.form.appendChild(this.saveButton);\n        this.form.appendChild(this.previewButton);\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.addButton);\n    }\n    \n    saveSurveyData() {\n        const questions = [];\n        const questionElements = this.form.querySelectorAll('.q');\n        \n        questionElements.forEach(questionEl => {\n            const title = questionEl.querySelector('.q-title').textContent;\n            const name = questionEl.id;\n            let className = 'Question';\n            \n            if (questionEl.querySelector('.likert-table')) {\n                className = 'LikertQuestion';\n            } else if (questionEl.querySelector('.option')) {\n                if (questionEl.querySelector('input[type=\"radio\"]')) {\n                    className = 'SingleSelectionQuestion';\n                } else if (questionEl.querySelector('input[type=\"checkbox\"]')) {\n                    className = 'MultiSelectionQuestion';\n                } else if (questionEl.querySelector('span.option') && questionEl.querySelector('.nps-scale')) {\n                    className = 'NpsQuestion';\n                } else if (questionEl.querySelector('span.option')) {\n                    className = 'RatingQuestion';\n                } else if (questionEl.querySelector('.option[draggable=\"true\"]')) {\n                    className = 'RankingQuestion';\n                } else {\n                    className = 'RankingQuestion';\n                }\n            } else if (questionEl.querySelector('input[type=\"text\"], textarea')) {\n                className = 'OpenQuestion';\n            }\n            \n            const questionData = {\n                className: className,\n                title: title,\n                name: name\n            };\n            \n            if (className === 'SingleSelectionQuestion' || className === 'MultiSelectionQuestion' || className === 'RankingQuestion') {\n                const options = [];\n                const optionElements = questionEl.querySelectorAll('.option-text');\n                optionElements.forEach(optionEl => {\n                    options.push(optionEl.textContent);\n                });\n                questionData.options = options;\n            }\n            \n            if (className === 'LikertQuestion') {\n                const options = [];\n                const optionElements = questionEl.querySelectorAll('th .option-text');\n                optionElements.forEach(optionEl => {\n                    options.push(optionEl.textContent);\n                });\n                questionData.options = options;\n                \n                const statements = [];\n                const statementElements = questionEl.querySelectorAll('.statement-text');\n                statementElements.forEach(statementEl => {\n                    statements.push(statementEl.textContent);\n                });\n                questionData.statements = statements;\n            }\n            \n            if (className === 'OpenQuestion') {\n                const isMultilines = questionEl.querySelector('textarea') !== null;\n                questionData.isMultilines = isMultilines;\n            }\n            \n            if (className === 'RatingQuestion') {\n                const starCount = questionEl.querySelectorAll('span.option').length;\n                questionData.starCount = starCount;\n            }\n            \n            questions.push(questionData);\n        });\n        \n        const surveyData = {\n            title: this.title,\n            questions: questions\n        };\n        \n        localStorage.setItem('data', JSON.stringify(surveyData));\n    }\n}",
    "common/SurveyPreview.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\nimport { OpenQuestion } from './OpenQuestion.js';\nimport { RatingQuestion } from './RatingQuestion.js';\nimport { RankingQuestion } from './RankingQuestion.js';\nimport { NpsQuestion } from './NpsQuestion.js';\nimport { LikertQuestion } from './LikertQuestion.js';\n\nexport class SurveyPreview {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.loadSurveyData();\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.form.lastElementChild);\n    }\n    \n    loadSurveyData() {\n        const data = localStorage.getItem('data');\n        if (data) {\n            const surveyData = JSON.parse(data);\n            \n            surveyData.questions.forEach(questionData => {\n                let question;\n                if (questionData.className === 'SingleSelectionQuestion') {\n                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'MultiSelectionQuestion') {\n                    question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'OpenQuestion') {\n                    question = new OpenQuestion(questionData.title, questionData.name, true, questionData.isMultilines || false);\n                } else if (questionData.className === 'RatingQuestion') {\n                    question = new RatingQuestion(questionData.title, questionData.name, true, questionData.starCount || 5);\n                } else if (questionData.className === 'RankingQuestion') {\n                    question = new RankingQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'NpsQuestion') {\n                    question = new NpsQuestion(questionData.title, questionData.name, true);\n                } else if (questionData.className === 'LikertQuestion') {\n                    question = new LikertQuestion(questionData.title, questionData.name, true, questionData.options || [], questionData.statements || []);\n                } else {\n                    question = new Question(questionData.title, questionData.name, true);\n                }\n                this.appendQuestion(question);\n            });\n        }\n    }\n}",
    "design.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\nconsole.log('Design page loaded');\n\nconst surveyDesign = new SurveyDesign('form', 'Survey Design');",
    "preview.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}\n\nbutton {\n    padding: 10px 20px;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 3px;\n    cursor: pointer;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "import { SurveyPreview } from './common/SurveyPreview.js';\n\nconsole.log('Preview page loaded');\n\nconst surveyPreview = new SurveyPreview('form', 'Survey Preview');"
  },
  "type": "normal",
  "task": "Click config panel button (class 'add-statement') to add an statement row. In design page each statement row (class 'statement'), user can click button (class 'remove-statement') to remove an statement row, click statement text (class 'statement-text') to edit it in place. In design page each option cell (class 'option'), user can click button (class 'add-option') to add an option column, click button (class 'remove-option') to remove an option column, click option text (class 'option-text') to edit it in place."
}
```
        
        
*Response (1305 outputTokens):*


```js
common/LikertQuestion.js
import { Question } from './Question.js';

export class LikertQuestion extends Question {
    constructor(title, name, preview = false, options = [], statements = []) {
        super(title, name, preview);
        this.options = options;
        this.statements = statements;
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const addOptionButton = document.createElement('button');
            addOptionButton.className = 'add-option';
            addOptionButton.textContent = 'Add Option';
            addOptionButton.type = 'button';
            addOptionButton.addEventListener('click', () => {
                this.addOption('New Option');
            });
            
            const addStatementButton = document.createElement('button');
            addStatementButton.className = 'add-statement';
            addStatementButton.textContent = 'Add Statement';
            addStatementButton.type = 'button';
            addStatementButton.addEventListener('click', () => {
                this.addStatement('New Statement');
            });
            
            const config = this.root.querySelector('.q-config');
            config.insertBefore(addOptionButton, config.firstChild);
            config.insertBefore(addStatementButton, config.firstChild);
        }
        
        this.renderTable();
    }
    
    addOption(text) {
        this.options.push(text);
        this.renderTable();
    }
    
    removeOption(index) {
        this.options.splice(index, 1);
        this.renderTable();
    }
    
    addStatement(text) {
        this.statements.push(text);
        this.renderTable();
    }
    
    removeStatement(index) {
        this.statements.splice(index, 1);
        this.renderTable();
    }
    
    renderTable() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';
        
        const table = document.createElement('table');
        table.className = 'likert-table';
        
        // Create header row with options
        const headerRow = document.createElement('tr');
        const emptyCell = document.createElement('th');
        headerRow.appendChild(emptyCell);
        
        this.options.forEach((option, index) => {
            const headerCell = document.createElement('th');
            headerCell.className = 'option';
            
            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = option;
            
            if (!this.preview) {
                optionText.contentEditable = true;
                optionText.addEventListener('blur', () => {
                    this.options[index] = optionText.textContent;
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-option';
                removeButton.textContent = 'X';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeOption(index);
                });
                
                headerCell.appendChild(optionText);
                headerCell.appendChild(removeButton);
            } else {
                headerCell.appendChild(optionText);
            }
            
            headerRow.appendChild(headerCell);
        });
        
        table.appendChild(headerRow);
        
        // Create rows for statements
        this.statements.forEach((statement, statementIndex) => {
            const row = document.createElement('tr');
            row.className = 'statement';
            
            const statementCell = document.createElement('td');
            
            const statementText = document.createElement('span');
            statementText.className = 'statement-text';
            statementText.textContent = statement;
            
            if (!this.preview) {
                statementText.contentEditable = true;
                statementText.addEventListener('blur', () => {
                    this.statements[statementIndex] = statementText.textContent;
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-statement';
                removeButton.textContent = 'X';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeStatement(statementIndex);
                });
                
                statementCell.appendChild(statementText);
                statementCell.appendChild(removeButton);
            } else {
                statementCell.appendChild(statementText);
            }
            
            row.appendChild(statementCell);
            
            // Add radio buttons for each option
            this.options.forEach((option, optionIndex) => {
                const optionCell = document.createElement('td');
                const radio = document.createElement('input');
                radio.type = 'radio';
                radio.name = `${this.name}_${statementIndex}`;
                radio.value = optionIndex;
                radio.id = `${this.name}_${statementIndex}_${optionIndex}`;
                
                optionCell.appendChild(radio);
                row.appendChild(optionCell);
            });
            
            table.appendChild(row);
        });
        
        body.appendChild(table);
    }
}
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/survey@0.0.1 test
> npx @web-bench/test-util 13
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec test/task-11.spec test/task-12.spec test/task-13.spec 
Running 47 tests using 6 workers
  1) [chromium] › test/task-13.spec.js:53:1 › LikertQuestion edit options, design to preview ───────
    Test timeout of 30000ms exceeded.
    Error: locator.click: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for locator('.option').nth(1).locator('.add-option')
      61 |   // add option
      62 |   await designPage.locator('.option').nth(1).hover()
    > 63 |   await designPage.locator('.option').nth(1).locator('.add-option').click()
         |                                                                     ^
      64 |   await expect(designPage.locator('.option-text')).toHaveCount(5)
      65 |   // edit option
      66 |   const option3 = designPage.locator('.option-text').nth(2)
        at ./task-13.spec.js:63:69
    Error Context: test-results/task-13-LikertQuestion-edit-options-design-to-preview-chromium/error-context.md
  1 failed
    [chromium] › test/task-13.spec.js:53:1 › LikertQuestion edit options, design to preview ────────
  46 passed (31.4s)



#### 2nd Attempt ✅
        
*Description:*
Click config panel button (class 'add-statement') to add an statement row. In design page each statement row (class 'statement'), user can click button (class 'remove-statement') to remove an statement row, click statement text (class 'statement-text') to edit it in place. In design page each option cell (class 'option'), user can click button (class 'add-option') to add an option column, click button (class 'remove-option') to remove an option column, click option text (class 'option-text') to edit it in place.
        

*Screenshot:*
![screenshot-task-13-1](./task-13-2.png)

        
    
*Request (14073 inputTokens):*
        
```json
{
  "files": {
    "common/LikertQuestion.js": "import { Question } from './Question.js';\n\nexport class LikertQuestion extends Question {\n    constructor(title, name, preview = false, options = [], statements = []) {\n        super(title, name, preview);\n        this.options = options;\n        this.statements = statements;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const addStatementButton = document.createElement('button');\n            addStatementButton.className = 'add-statement';\n            addStatementButton.textContent = 'Add Statement';\n            addStatementButton.type = 'button';\n            addStatementButton.addEventListener('click', () => {\n                this.addStatement('New Statement');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n            config.insertBefore(addStatementButton, config.firstChild);\n        }\n        \n        this.renderTable();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderTable();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderTable();\n    }\n    \n    addStatement(text) {\n        this.statements.push(text);\n        this.renderTable();\n    }\n    \n    removeStatement(index) {\n        this.statements.splice(index, 1);\n        this.renderTable();\n    }\n    \n    renderTable() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        const table = document.createElement('table');\n        table.className = 'likert-table';\n        \n        // Create header row with options\n        const headerRow = document.createElement('tr');\n        const emptyCell = document.createElement('th');\n        headerRow.appendChild(emptyCell);\n        \n        this.options.forEach((option, index) => {\n            const headerCell = document.createElement('th');\n            headerCell.className = 'option';\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'X';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                headerCell.appendChild(optionText);\n                headerCell.appendChild(removeButton);\n            } else {\n                headerCell.appendChild(optionText);\n            }\n            \n            headerRow.appendChild(headerCell);\n        });\n        \n        table.appendChild(headerRow);\n        \n        // Create rows for statements\n        this.statements.forEach((statement, statementIndex) => {\n            const row = document.createElement('tr');\n            row.className = 'statement';\n            \n            const statementCell = document.createElement('td');\n            \n            const statementText = document.createElement('span');\n            statementText.className = 'statement-text';\n            statementText.textContent = statement;\n            \n            if (!this.preview) {\n                statementText.contentEditable = true;\n                statementText.addEventListener('blur', () => {\n                    this.statements[statementIndex] = statementText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-statement';\n                removeButton.textContent = 'X';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeStatement(statementIndex);\n                });\n                \n                statementCell.appendChild(statementText);\n                statementCell.appendChild(removeButton);\n            } else {\n                statementCell.appendChild(statementText);\n            }\n            \n            row.appendChild(statementCell);\n            \n            // Add radio buttons for each option\n            this.options.forEach((option, optionIndex) => {\n                const optionCell = document.createElement('td');\n                const radio = document.createElement('input');\n                radio.type = 'radio';\n                radio.name = `${this.name}_${statementIndex}`;\n                radio.value = optionIndex;\n                radio.id = `${this.name}_${statementIndex}_${optionIndex}`;\n                \n                optionCell.appendChild(radio);\n                row.appendChild(optionCell);\n            });\n            \n            table.appendChild(row);\n        });\n        \n        body.appendChild(table);\n    }\n}",
    "common/MultiSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.value = index;\n            checkbox.id = `${this.name}-${index}`;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(checkbox);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(checkbox);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n}",
    "common/NpsQuestion.js": "import { Question } from './Question.js';\n\nexport class NpsQuestion extends Question {\n    constructor(title, name, preview = false) {\n        super(title, name, preview);\n        \n        const body = this.root.querySelector('.q-body');\n        \n        this.renderNpsScale();\n    }\n    \n    renderNpsScale() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '';\n        body.appendChild(hiddenInput);\n        \n        const scaleContainer = document.createElement('div');\n        scaleContainer.className = 'nps-scale';\n        \n        for (let i = 0; i <= 10; i++) {\n            const scoreOption = document.createElement('span');\n            scoreOption.className = 'option';\n            scoreOption.textContent = i;\n            scoreOption.style.cursor = 'pointer';\n            scoreOption.style.fontSize = '16px';\n            scoreOption.style.color = '#333';\n            scoreOption.style.border = '1px solid #ccc';\n            scoreOption.style.padding = '10px';\n            scoreOption.style.marginRight = '5px';\n            scoreOption.style.display = 'inline-block';\n            scoreOption.style.textAlign = 'center';\n            scoreOption.style.minWidth = '30px';\n            scoreOption.dataset.score = i;\n            \n            scoreOption.addEventListener('click', () => {\n                hiddenInput.value = i.toString();\n                this.highlightScore(i);\n            });\n            \n            scaleContainer.appendChild(scoreOption);\n        }\n        \n        body.appendChild(scaleContainer);\n        \n        const labels = document.createElement('div');\n        labels.className = 'nps-labels';\n        labels.style.display = 'flex';\n        labels.style.justifyContent = 'space-between';\n        labels.style.marginTop = '10px';\n        \n        const notLikelyLabel = document.createElement('span');\n        notLikelyLabel.textContent = 'Not likely';\n        notLikelyLabel.style.fontSize = '12px';\n        notLikelyLabel.style.color = '#666';\n        \n        const veryLikelyLabel = document.createElement('span');\n        veryLikelyLabel.textContent = 'Very likely';\n        veryLikelyLabel.style.fontSize = '12px';\n        veryLikelyLabel.style.color = '#666';\n        \n        labels.appendChild(notLikelyLabel);\n        labels.appendChild(veryLikelyLabel);\n        \n        body.appendChild(labels);\n    }\n    \n    highlightScore(selectedScore) {\n        const scoreOptions = this.root.querySelectorAll('.option');\n        scoreOptions.forEach((option, index) => {\n            if (index === selectedScore) {\n                option.style.backgroundColor = '#007bff';\n                option.style.color = 'white';\n                option.style.borderColor = '#007bff';\n            } else {\n                option.style.backgroundColor = 'white';\n                option.style.color = '#333';\n                option.style.borderColor = '#ccc';\n            }\n        });\n    }\n}",
    "common/OpenQuestion.js": "import { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n    constructor(title, name, preview = false, isMultilines = false) {\n        super(title, name, preview);\n        this.isMultilines = isMultilines;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        const input = document.createElement(this.isMultilines ? 'textarea' : 'input');\n        if (!this.isMultilines) {\n            input.type = 'text';\n        }\n        input.name = this.name;\n        input.id = this.name;\n        \n        // Add event listeners to prevent line breaks in single-line mode\n        if (!this.isMultilines) {\n            input.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                }\n            });\n            \n            input.addEventListener('paste', (e) => {\n                e.preventDefault();\n                const paste = (e.clipboardData || window.clipboardData).getData('text');\n                const cleanedPaste = paste.replace(/\\r?\\n|\\r/g, '');\n                const start = input.selectionStart;\n                const end = input.selectionEnd;\n                const currentValue = input.value;\n                input.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);\n                input.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);\n            });\n        }\n        \n        body.appendChild(input);\n        \n        if (!preview) {\n            const config = this.root.querySelector('.q-config');\n            \n            const checkboxLabel = document.createElement('label');\n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.className = 'q-multilines';\n            checkbox.checked = this.isMultilines;\n            checkbox.addEventListener('change', () => {\n                this.isMultilines = checkbox.checked;\n                this.updateInputType();\n            });\n            \n            checkboxLabel.appendChild(checkbox);\n            checkboxLabel.appendChild(document.createTextNode(' Multilines'));\n            \n            config.insertBefore(checkboxLabel, config.firstChild);\n        }\n    }\n    \n    updateInputType() {\n        const body = this.root.querySelector('.q-body');\n        const oldInput = body.querySelector('input, textarea');\n        const value = oldInput.value;\n        \n        const newInput = document.createElement(this.isMultilines ? 'textarea' : 'input');\n        if (!this.isMultilines) {\n            newInput.type = 'text';\n        }\n        newInput.name = this.name;\n        newInput.id = this.name;\n        \n        // Clean value if switching to single-line mode\n        if (!this.isMultilines) {\n            newInput.value = value.replace(/\\r?\\n|\\r/g, '');\n            \n            // Add event listeners to prevent line breaks\n            newInput.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                }\n            });\n            \n            newInput.addEventListener('paste', (e) => {\n                e.preventDefault();\n                const paste = (e.clipboardData || window.clipboardData).getData('text');\n                const cleanedPaste = paste.replace(/\\r?\\n|\\r/g, '');\n                const start = newInput.selectionStart;\n                const end = newInput.selectionEnd;\n                const currentValue = newInput.value;\n                newInput.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);\n                newInput.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);\n            });\n        } else {\n            newInput.value = value;\n        }\n        \n        body.replaceChild(newInput, oldInput);\n    }\n}",
    "common/Question.js": "export class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n        \n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        \n        if (!preview) {\n            legend.contentEditable = true;\n        }\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        const config = document.createElement('div');\n        config.className = 'q-config';\n        if (preview) {\n            config.style.display = 'none';\n        }\n        \n        const removeButton = document.createElement('button');\n        removeButton.className = 'q-remove';\n        removeButton.textContent = 'Remove';\n        removeButton.type = 'button';\n        removeButton.addEventListener('click', () => {\n            this.root.remove();\n        });\n        \n        config.appendChild(removeButton);\n        \n        this.root.appendChild(legend);\n        this.root.appendChild(body);\n        this.root.appendChild(config);\n    }\n}",
    "common/RankingQuestion.js": "import { Question } from './Question.js';\n\nexport class RankingQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        this.currentOrder = [];\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        if (this.preview) {\n            this.currentOrder = this.options.map((_, i) => i);\n            \n            const hiddenInput = document.createElement('input');\n            hiddenInput.type = 'hidden';\n            hiddenInput.name = this.name;\n            hiddenInput.value = this.currentOrder.join(',');\n            body.appendChild(hiddenInput);\n        }\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            optionRow.draggable = this.preview;\n            optionRow.dataset.index = index;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                optionRow.appendChild(optionText);\n                optionRow.appendChild(removeButton);\n            } else {\n                optionRow.appendChild(optionText);\n                \n                optionRow.addEventListener('dragstart', (e) => {\n                    e.dataTransfer.setData('text/plain', index);\n                    optionRow.classList.add('dragging');\n                });\n                \n                optionRow.addEventListener('dragend', () => {\n                    optionRow.classList.remove('dragging');\n                });\n                \n                optionRow.addEventListener('dragover', (e) => {\n                    e.preventDefault();\n                });\n                \n                optionRow.addEventListener('drop', (e) => {\n                    e.preventDefault();\n                    const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));\n                    const targetIndex = parseInt(optionRow.dataset.index);\n                    \n                    if (sourceIndex !== targetIndex) {\n                        // Get the current order from the displayed elements\n                        const displayOrder = [];\n                        const displayedOptions = body.querySelectorAll('.option');\n                        displayedOptions.forEach(opt => {\n                            displayOrder.push(parseInt(opt.dataset.index));\n                        });\n                        \n                        // Find positions in the current display order\n                        const sourcePos = displayOrder.indexOf(sourceIndex);\n                        const targetPos = displayOrder.indexOf(targetIndex);\n                        \n                        // Remove source from current position\n                        displayOrder.splice(sourcePos, 1);\n                        \n                        // Insert source after target position\n                        const insertPos = sourcePos < targetPos ? targetPos : targetPos + 1;\n                        displayOrder.splice(insertPos, 0, sourceIndex);\n                        \n                        // Update currentOrder and re-render\n                        this.currentOrder = displayOrder;\n                        this.reorderOptions();\n                        this.updateHiddenInput();\n                    }\n                });\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n    \n    reorderOptions() {\n        if (!this.preview) return;\n        \n        const body = this.root.querySelector('.q-body');\n        const hiddenInput = body.querySelector('input[type=\"hidden\"]');\n        \n        // Clear body except hidden input\n        const optionElements = body.querySelectorAll('.option');\n        optionElements.forEach(el => el.remove());\n        \n        // Re-add options in new order\n        this.currentOrder.forEach(originalIndex => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            optionRow.draggable = true;\n            optionRow.dataset.index = originalIndex;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = this.options[originalIndex];\n            \n            optionRow.appendChild(optionText);\n            \n            optionRow.addEventListener('dragstart', (e) => {\n                e.dataTransfer.setData('text/plain', originalIndex);\n                optionRow.classList.add('dragging');\n            });\n            \n            optionRow.addEventListener('dragend', () => {\n                optionRow.classList.remove('dragging');\n            });\n            \n            optionRow.addEventListener('dragover', (e) => {\n                e.preventDefault();\n            });\n            \n            optionRow.addEventListener('drop', (e) => {\n                e.preventDefault();\n                const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));\n                const targetIndex = parseInt(optionRow.dataset.index);\n                \n                if (sourceIndex !== targetIndex) {\n                    // Get the current order from the displayed elements\n                    const displayOrder = [];\n                    const displayedOptions = body.querySelectorAll('.option');\n                    displayedOptions.forEach(opt => {\n                        displayOrder.push(parseInt(opt.dataset.index));\n                    });\n                    \n                    // Find positions in the current display order\n                    const sourcePos = displayOrder.indexOf(sourceIndex);\n                    const targetPos = displayOrder.indexOf(targetIndex);\n                    \n                    // Remove source from current position\n                    displayOrder.splice(sourcePos, 1);\n                    \n                    // Insert source after target position\n                    const insertPos = sourcePos < targetPos ? targetPos : targetPos + 1;\n                    displayOrder.splice(insertPos, 0, sourceIndex);\n                    \n                    // Update currentOrder and re-render\n                    this.currentOrder = displayOrder;\n                    this.reorderOptions();\n                    this.updateHiddenInput();\n                }\n            });\n            \n            body.appendChild(optionRow);\n        });\n    }\n    \n    updateHiddenInput() {\n        const hiddenInput = this.root.querySelector(`input[name=\"${this.name}\"]`);\n        if (hiddenInput) {\n            hiddenInput.value = this.currentOrder.join(',');\n        }\n    }\n}",
    "common/RatingQuestion.js": "import { Question } from './Question.js';\n\nexport class RatingQuestion extends Question {\n    constructor(title, name, preview = false, starCount = 5) {\n        super(title, name, preview);\n        this.starCount = starCount;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const config = this.root.querySelector('.q-config');\n            \n            const starCountInput = document.createElement('input');\n            starCountInput.type = 'number';\n            starCountInput.className = 'q-starCount';\n            starCountInput.value = this.starCount.toString();\n            starCountInput.min = '1';\n            starCountInput.max = '10';\n            starCountInput.addEventListener('change', () => {\n                this.starCount = parseInt(starCountInput.value) || 5;\n                this.renderStars();\n            });\n            \n            const starCountLabel = document.createElement('label');\n            starCountLabel.textContent = 'Star Count: ';\n            starCountLabel.appendChild(starCountInput);\n            \n            config.insertBefore(starCountLabel, config.firstChild);\n        }\n        \n        this.renderStars();\n    }\n    \n    renderStars() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '0';\n        body.appendChild(hiddenInput);\n        \n        for (let i = 1; i <= this.starCount; i++) {\n            const starOption = document.createElement('span');\n            starOption.className = 'option';\n            starOption.textContent = '★';\n            starOption.style.cursor = 'pointer';\n            starOption.style.fontSize = '24px';\n            starOption.style.color = '#ccc';\n            starOption.style.marginRight = '5px';\n            \n            starOption.addEventListener('click', () => {\n                const rating = i / this.starCount;\n                hiddenInput.value = rating.toString();\n                this.highlightStars(i);\n            });\n            \n            starOption.addEventListener('mouseenter', () => {\n                this.highlightStars(i);\n            });\n            \n            body.appendChild(starOption);\n        }\n        \n        body.addEventListener('mouseleave', () => {\n            const currentRating = parseFloat(hiddenInput.value);\n            const currentStars = Math.round(currentRating * this.starCount);\n            this.highlightStars(currentStars);\n        });\n    }\n    \n    highlightStars(count) {\n        const stars = this.root.querySelectorAll('.option');\n        stars.forEach((star, index) => {\n            if (index < count) {\n                star.style.color = '#ffd700';\n            } else {\n                star.style.color = '#ccc';\n            }\n        });\n    }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.value = index;\n            radio.id = `${this.name}-${index}`;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\nimport { OpenQuestion } from './OpenQuestion.js';\nimport { RatingQuestion } from './RatingQuestion.js';\nimport { RankingQuestion } from './RankingQuestion.js';\nimport { NpsQuestion } from './NpsQuestion.js';\nimport { LikertQuestion } from './LikertQuestion.js';\n\nexport class SurveyDesign {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.addButton = document.createElement('button');\n        this.addButton.textContent = 'Add Question';\n        this.addButton.className = 'add-question';\n        this.addButton.type = 'button';\n        \n        this.addButton.addEventListener('click', () => {\n            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'question-' + Date.now();\n            \n            const question = new Question(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addSingleButton = document.createElement('button');\n        this.addSingleButton.textContent = 'Add Single Selection';\n        this.addSingleButton.className = 'add-single';\n        this.addSingleButton.type = 'button';\n        \n        this.addSingleButton.addEventListener('click', () => {\n            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Yes', 'No', 'Maybe'],\n                ['Apple', 'Orange', 'Banana', 'Grape']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'single-' + Date.now();\n            \n            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addMultiButton = document.createElement('button');\n        this.addMultiButton.textContent = 'Add Multi Selection';\n        this.addMultiButton.className = 'add-multi';\n        this.addMultiButton.type = 'button';\n        \n        this.addMultiButton.addEventListener('click', () => {\n            const titles = ['Which colors do you like?', 'What sizes do you prefer?', 'How did you hear about us?', 'What features do you want?', 'Which topics interest you?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],\n                ['Sports', 'Music', 'Movies', 'Books', 'Travel']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'multi-' + Date.now();\n            \n            const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addOpenButton = document.createElement('button');\n        this.addOpenButton.textContent = 'Add Open Question';\n        this.addOpenButton.className = 'add-open';\n        this.addOpenButton.type = 'button';\n        \n        this.addOpenButton.addEventListener('click', () => {\n            const titles = ['Tell us about yourself', 'What are your thoughts?', 'Describe your experience', 'Any additional comments?', 'What would you improve?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'open-' + Date.now();\n            \n            const question = new OpenQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addRatingButton = document.createElement('button');\n        this.addRatingButton.textContent = 'Add Rating';\n        this.addRatingButton.className = 'add-rating';\n        this.addRatingButton.type = 'button';\n        \n        this.addRatingButton.addEventListener('click', () => {\n            const titles = ['How would you rate our service?', 'Rate your experience', 'How satisfied are you?', 'Rate this product', 'Overall rating'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'rating-' + Date.now();\n            \n            const question = new RatingQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addRankingButton = document.createElement('button');\n        this.addRankingButton.textContent = 'Add Ranking';\n        this.addRankingButton.className = 'add-ranking';\n        this.addRankingButton.type = 'button';\n        \n        this.addRankingButton.addEventListener('click', () => {\n            const titles = ['Rank your preferences', 'Order by importance', 'Rank these options', 'Prioritize these items', 'Order from best to worst'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],\n                ['Sports', 'Music', 'Movies', 'Books', 'Travel']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'ranking-' + Date.now();\n            \n            const question = new RankingQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addNpsButton = document.createElement('button');\n        this.addNpsButton.textContent = 'Add NPS';\n        this.addNpsButton.className = 'add-nps';\n        this.addNpsButton.type = 'button';\n        \n        this.addNpsButton.addEventListener('click', () => {\n            const titles = ['How likely are you to recommend us?', 'Would you recommend our service?', 'How likely are you to refer us to friends?', 'Recommend our product to others?', 'Rate likelihood to recommend'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'nps-' + Date.now();\n            \n            const question = new NpsQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addLikertButton = document.createElement('button');\n        this.addLikertButton.textContent = 'Add Likert';\n        this.addLikertButton.className = 'add-likert';\n        this.addLikertButton.type = 'button';\n        \n        this.addLikertButton.addEventListener('click', () => {\n            const titles = ['Rate the following statements', 'How much do you agree?', 'Please evaluate each item', 'Rate your agreement level', 'Assessment scale'];\n            const allOptions = [\n                ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'],\n                ['Very Poor', 'Poor', 'Fair', 'Good', 'Excellent'],\n                ['Never', 'Rarely', 'Sometimes', 'Often', 'Always'],\n                ['Very Unsatisfied', 'Unsatisfied', 'Neutral', 'Satisfied', 'Very Satisfied'],\n                ['Strongly Oppose', 'Oppose', 'Neutral', 'Support', 'Strongly Support']\n            ];\n            const allStatements = [\n                ['I am satisfied with the service', 'The staff was helpful', 'The process was easy'],\n                ['The quality meets expectations', 'The price is reasonable', 'I would recommend this'],\n                ['Communication was clear', 'Response time was good', 'The result was satisfactory'],\n                ['The interface is user-friendly', 'Features work as expected', 'Performance is reliable'],\n                ['Training was comprehensive', 'Support was available', 'Documentation was helpful']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomStatementsSet = allStatements[Math.floor(Math.random() * allStatements.length)];\n            const uniqueName = 'likert-' + Date.now();\n            \n            const question = new LikertQuestion(randomTitle, uniqueName, false, randomOptionsSet, randomStatementsSet);\n            this.prependQuestion(question);\n        });\n        \n        this.saveButton = document.createElement('button');\n        this.saveButton.textContent = 'Save';\n        this.saveButton.className = 'save';\n        this.saveButton.type = 'button';\n        \n        this.saveButton.addEventListener('click', () => {\n            this.saveSurveyData();\n        });\n        \n        this.previewButton = document.createElement('button');\n        this.previewButton.textContent = 'Preview';\n        this.previewButton.className = 'preview';\n        this.previewButton.type = 'button';\n        \n        this.previewButton.addEventListener('click', () => {\n            this.saveSurveyData();\n            window.open('preview.html', '_blank');\n        });\n        \n        this.form.appendChild(this.addButton);\n        this.form.appendChild(this.addSingleButton);\n        this.form.appendChild(this.addMultiButton);\n        this.form.appendChild(this.addOpenButton);\n        this.form.appendChild(this.addRatingButton);\n        this.form.appendChild(this.addRankingButton);\n        this.form.appendChild(this.addNpsButton);\n        this.form.appendChild(this.addLikertButton);\n        this.form.appendChild(this.saveButton);\n        this.form.appendChild(this.previewButton);\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.addButton);\n    }\n    \n    saveSurveyData() {\n        const questions = [];\n        const questionElements = this.form.querySelectorAll('.q');\n        \n        questionElements.forEach(questionEl => {\n            const title = questionEl.querySelector('.q-title').textContent;\n            const name = questionEl.id;\n            let className = 'Question';\n            \n            if (questionEl.querySelector('.likert-table')) {\n                className = 'LikertQuestion';\n            } else if (questionEl.querySelector('.option')) {\n                if (questionEl.querySelector('input[type=\"radio\"]')) {\n                    className = 'SingleSelectionQuestion';\n                } else if (questionEl.querySelector('input[type=\"checkbox\"]')) {\n                    className = 'MultiSelectionQuestion';\n                } else if (questionEl.querySelector('span.option') && questionEl.querySelector('.nps-scale')) {\n                    className = 'NpsQuestion';\n                } else if (questionEl.querySelector('span.option')) {\n                    className = 'RatingQuestion';\n                } else if (questionEl.querySelector('.option[draggable=\"true\"]')) {\n                    className = 'RankingQuestion';\n                } else {\n                    className = 'RankingQuestion';\n                }\n            } else if (questionEl.querySelector('input[type=\"text\"], textarea')) {\n                className = 'OpenQuestion';\n            }\n            \n            const questionData = {\n                className: className,\n                title: title,\n                name: name\n            };\n            \n            if (className === 'SingleSelectionQuestion' || className === 'MultiSelectionQuestion' || className === 'RankingQuestion') {\n                const options = [];\n                const optionElements = questionEl.querySelectorAll('.option-text');\n                optionElements.forEach(optionEl => {\n                    options.push(optionEl.textContent);\n                });\n                questionData.options = options;\n            }\n            \n            if (className === 'LikertQuestion') {\n                const options = [];\n                const optionElements = questionEl.querySelectorAll('th .option-text');\n                optionElements.forEach(optionEl => {\n                    options.push(optionEl.textContent);\n                });\n                questionData.options = options;\n                \n                const statements = [];\n                const statementElements = questionEl.querySelectorAll('.statement-text');\n                statementElements.forEach(statementEl => {\n                    statements.push(statementEl.textContent);\n                });\n                questionData.statements = statements;\n            }\n            \n            if (className === 'OpenQuestion') {\n                const isMultilines = questionEl.querySelector('textarea') !== null;\n                questionData.isMultilines = isMultilines;\n            }\n            \n            if (className === 'RatingQuestion') {\n                const starCount = questionEl.querySelectorAll('span.option').length;\n                questionData.starCount = starCount;\n            }\n            \n            questions.push(questionData);\n        });\n        \n        const surveyData = {\n            title: this.title,\n            questions: questions\n        };\n        \n        localStorage.setItem('data', JSON.stringify(surveyData));\n    }\n}",
    "common/SurveyPreview.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\nimport { OpenQuestion } from './OpenQuestion.js';\nimport { RatingQuestion } from './RatingQuestion.js';\nimport { RankingQuestion } from './RankingQuestion.js';\nimport { NpsQuestion } from './NpsQuestion.js';\nimport { LikertQuestion } from './LikertQuestion.js';\n\nexport class SurveyPreview {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.loadSurveyData();\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.form.lastElementChild);\n    }\n    \n    loadSurveyData() {\n        const data = localStorage.getItem('data');\n        if (data) {\n            const surveyData = JSON.parse(data);\n            \n            surveyData.questions.forEach(questionData => {\n                let question;\n                if (questionData.className === 'SingleSelectionQuestion') {\n                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'MultiSelectionQuestion') {\n                    question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'OpenQuestion') {\n                    question = new OpenQuestion(questionData.title, questionData.name, true, questionData.isMultilines || false);\n                } else if (questionData.className === 'RatingQuestion') {\n                    question = new RatingQuestion(questionData.title, questionData.name, true, questionData.starCount || 5);\n                } else if (questionData.className === 'RankingQuestion') {\n                    question = new RankingQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'NpsQuestion') {\n                    question = new NpsQuestion(questionData.title, questionData.name, true);\n                } else if (questionData.className === 'LikertQuestion') {\n                    question = new LikertQuestion(questionData.title, questionData.name, true, questionData.options || [], questionData.statements || []);\n                } else {\n                    question = new Question(questionData.title, questionData.name, true);\n                }\n                this.appendQuestion(question);\n            });\n        }\n    }\n}",
    "design.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\nconsole.log('Design page loaded');\n\nconst surveyDesign = new SurveyDesign('form', 'Survey Design');",
    "preview.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}\n\nbutton {\n    padding: 10px 20px;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 3px;\n    cursor: pointer;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "import { SurveyPreview } from './common/SurveyPreview.js';\n\nconsole.log('Preview page loaded');\n\nconst surveyPreview = new SurveyPreview('form', 'Survey Preview');"
  },
  "type": "normal",
  "task": "Click config panel button (class 'add-statement') to add an statement row. In design page each statement row (class 'statement'), user can click button (class 'remove-statement') to remove an statement row, click statement text (class 'statement-text') to edit it in place. In design page each option cell (class 'option'), user can click button (class 'add-option') to add an option column, click button (class 'remove-option') to remove an option column, click option text (class 'option-text') to edit it in place.",
  "error": "> @web-bench/survey@0.0.1 test\n> npx @web-bench/test-util 13\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec test/task-11.spec test/task-12.spec test/task-13.spec \nRunning 47 tests using 6 workers\n  1) [chromium] › test/task-13.spec.js:53:1 › LikertQuestion edit options, design to preview ───────\n    Test timeout of 30000ms exceeded.\n    Error: locator.click: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('.option').nth(1).locator('.add-option')\n      61 |   // add option\n      62 |   await designPage.locator('.option').nth(1).hover()\n    > 63 |   await designPage.locator('.option').nth(1).locator('.add-option').click()\n         |                                                                     ^\n      64 |   await expect(designPage.locator('.option-text')).toHaveCount(5)\n      65 |   // edit option\n      66 |   const option3 = designPage.locator('.option-text').nth(2)\n        at ./task-13.spec.js:63:69\n    Error Context: test-results/task-13-LikertQuestion-edit-options-design-to-preview-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-13.spec.js:53:1 › LikertQuestion edit options, design to preview ────────\n  46 passed (31.4s)"
}
```
        
        
*Response (12823 outputTokens):*


```js
common/LikertQuestion.js
import { Question } from './Question.js';

export class LikertQuestion extends Question {
    constructor(title, name, preview = false, options = [], statements = []) {
        super(title, name, preview);
        this.options = options;
        this.statements = statements;
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const addOptionButton = document.createElement('button');
            addOptionButton.className = 'add-option';
            addOptionButton.textContent = 'Add Option';
            addOptionButton.type = 'button';
            addOptionButton.addEventListener('click', () => {
                this.addOption('New Option');
            });
            
            const addStatementButton = document.createElement('button');
            addStatementButton.className = 'add-statement';
            addStatementButton.textContent = 'Add Statement';
            addStatementButton.type = 'button';
            addStatementButton.addEventListener('click', () => {
                this.addStatement('New Statement');
            });
            
            const config = this.root.querySelector('.q-config');
            config.insertBefore(addOptionButton, config.firstChild);
            config.insertBefore(addStatementButton, config.firstChild);
        }
        
        this.renderTable();
    }
    
    addOption(text) {
        this.options.push(text);
        this.renderTable();
    }
    
    removeOption(index) {
        this.options.splice(index, 1);
        this.renderTable();
    }
    
    addStatement(text) {
        this.statements.push(text);
        this.renderTable();
    }
    
    removeStatement(index) {
        this.statements.splice(index, 1);
        this.renderTable();
    }
    
    renderTable() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';
        
        const table = document.createElement('table');
        table.className = 'likert-table';
        
        // Create header row with options
        const headerRow = document.createElement('tr');
        const emptyCell = document.createElement('th');
        headerRow.appendChild(emptyCell);
        
        this.options.forEach((option, index) => {
            const headerCell = document.createElement('th');
            headerCell.className = 'option';
            
            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = option;
            
            if (!this.preview) {
                optionText.contentEditable = true;
                optionText.addEventListener('blur', () => {
                    this.options[index] = optionText.textContent;
                });
                
                const addOptionButton = document.createElement('button');
                addOptionButton.className = 'add-option';
                addOptionButton.textContent = '+';
                addOptionButton.type = 'button';
                addOptionButton.addEventListener('click', () => {
                    this.addOption('New Option');
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-option';
                removeButton.textContent = 'X';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeOption(index);
                });
                
                headerCell.appendChild(optionText);
                headerCell.appendChild(addOptionButton);
                headerCell.appendChild(removeButton);
            } else {
                headerCell.appendChild(optionText);
            }
            
            headerRow.appendChild(headerCell);
        });
        
        table.appendChild(headerRow);
        
        // Create rows for statements
        this.statements.forEach((statement, statementIndex) => {
            const row = document.createElement('tr');
            row.className = 'statement';
            
            const statementCell = document.createElement('td');
            
            const statementText = document.createElement('span');
            statementText.className = 'statement-text';
            statementText.textContent = statement;
            
            if (!this.preview) {
                statementText.contentEditable = true;
                statementText.addEventListener('blur', () => {
                    this.statements[statementIndex] = statementText.textContent;
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-statement';
                removeButton.textContent = 'X';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeStatement(statementIndex);
                });
                
                statementCell.appendChild(statementText);
                statementCell.appendChild(removeButton);
            } else {
                statementCell.appendChild(statementText);
            }
            
            row.appendChild(statementCell);
            
            // Add radio buttons for each option
            this.options.forEach((option, optionIndex) => {
                const optionCell = document.createElement('td');
                const radio = document.createElement('input');
                radio.type = 'radio';
                radio.name = `${this.name}_${statementIndex}`;
                radio.value = optionIndex;
                radio.id = `${this.name}_${statementIndex}_${optionIndex}`;
                
                optionCell.appendChild(radio);
                row.appendChild(optionCell);
            });
            
            table.appendChild(row);
        });
        
        body.appendChild(table);
    }
}
```
  
  

```js
common/MultiSelectionQuestion.js
import { Question } from './Question.js';

export class MultiSelectionQuestion extends Question {
    constructor(title, name, preview = false, options = []) {
        super(title, name, preview);
        this.options = options;
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const addOptionButton = document.createElement('button');
            addOptionButton.className = 'add-option';
            addOptionButton.textContent = 'Add Option';
            addOptionButton.type = 'button';
            addOptionButton.addEventListener('click', () => {
                this.addOption('New Option');
            });
            
            const config = this.root.querySelector('.q-config');
            config.insertBefore(addOptionButton, config.firstChild);
        }
        
        this.renderOptions();
    }
    
    addOption(text) {
        this.options.push(text);
        this.renderOptions();
    }
    
    removeOption(index) {
        this.options.splice(index, 1);
        this.renderOptions();
    }
    
    renderOptions() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';
        
        this.options.forEach((option, index) => {
            const optionRow = document.createElement('div');
            optionRow.className = 'option';
            
            const checkbox = document.createElement('input');
            checkbox.type = 'checkbox';
            checkbox.name = this.name;
            checkbox.value = index;
            checkbox.id = `${this.name}-${index}`;
            
            const label = document.createElement('label');
            label.htmlFor = `${this.name}-${index}`;
            
            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = option;
            
            if (!this.preview) {
                optionText.contentEditable = true;
                optionText.addEventListener('blur', () => {
                    this.options[index] = optionText.textContent;
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-option';
                removeButton.textContent = 'Remove';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeOption(index);
                });
                
                label.appendChild(checkbox);
                label.appendChild(optionText);
                optionRow.appendChild(label);
                optionRow.appendChild(removeButton);
            } else {
                label.appendChild(checkbox);
                label.appendChild(optionText);
                optionRow.appendChild(label);
            }
            
            body.appendChild(optionRow);
        });
    }
}
```
  
  

```js
common/NpsQuestion.js
import { Question } from './Question.js';

export class NpsQuestion extends Question {
    constructor(title, name, preview = false) {
        super(title, name, preview);
        
        const body = this.root.querySelector('.q-body');
        
        this.renderNpsScale();
    }
    
    renderNpsScale() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';
        
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = this.name;
        hiddenInput.value = '';
        body.appendChild(hiddenInput);
        
        const scaleContainer = document.createElement('div');
        scaleContainer.className = 'nps-scale';
        
        for (let i = 0; i <= 10; i++) {
            const scoreOption = document.createElement('span');
            scoreOption.className = 'option';
            scoreOption.textContent = i;
            scoreOption.style.cursor = 'pointer';
            scoreOption.style.fontSize = '16px';
            scoreOption.style.color = '#333';
            scoreOption.style.border = '1px solid #ccc';
            scoreOption.style.padding = '10px';
            scoreOption.style.marginRight = '5px';
            scoreOption.style.display = 'inline-block';
            scoreOption.style.textAlign = 'center';
            scoreOption.style.minWidth = '30px';
            scoreOption.dataset.score = i;
            
            scoreOption.addEventListener('click', () => {
                hiddenInput.value = i.toString();
                this.highlightScore(i);
            });
            
            scaleContainer.appendChild(scoreOption);
        }
        
        body.appendChild(scaleContainer);
        
        const labels = document.createElement('div');
        labels.className = 'nps-labels';
        labels.style.display = 'flex';
        labels.style.justifyContent = 'space-between';
        labels.style.marginTop = '10px';
        
        const notLikelyLabel = document.createElement('span');
        notLikelyLabel.textContent = 'Not likely';
        notLikelyLabel.style.fontSize = '12px';
        notLikelyLabel.style.color = '#666';
        
        const veryLikelyLabel = document.createElement('span');
        veryLikelyLabel.textContent = 'Very likely';
        veryLikelyLabel.style.fontSize = '12px';
        veryLikelyLabel.style.color = '#666';
        
        labels.appendChild(notLikelyLabel);
        labels.appendChild(veryLikelyLabel);
        
        body.appendChild(labels);
    }
    
    highlightScore(selectedScore) {
        const scoreOptions = this.root.querySelectorAll('.option');
        scoreOptions.forEach((option, index) => {
            if (index === selectedScore) {
                option.style.backgroundColor = '#007bff';
                option.style.color = 'white';
                option.style.borderColor = '#007bff';
            } else {
                option.style.backgroundColor = 'white';
                option.style.color = '#333';
                option.style.borderColor = '#ccc';
            }
        });
    }
}
```
  
  

```js
common/OpenQuestion.js
import { Question } from './Question.js';

export class OpenQuestion extends Question {
    constructor(title, name, preview = false, isMultilines = false) {
        super(title, name, preview);
        this.isMultilines = isMultilines;
        
        const body = this.root.querySelector('.q-body');
        
        const input = document.createElement(this.isMultilines ? 'textarea' : 'input');
        if (!this.isMultilines) {
            input.type = 'text';
        }
        input.name = this.name;
        input.id = this.name;
        
        // Add event listeners to prevent line breaks in single-line mode
        if (!this.isMultilines) {
            input.addEventListener('keydown', (e) => {
                if (e.key === 'Enter') {
                    e.preventDefault();
                }
            });
            
            input.addEventListener('paste', (e) => {
                e.preventDefault();
                const paste = (e.clipboardData || window.clipboardData).getData('text');
                const cleanedPaste = paste.replace(/\r?\n|\r/g, '');
                const start = input.selectionStart;
                const end = input.selectionEnd;
                const currentValue = input.value;
                input.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);
                input.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);
            });
        }
        
        body.appendChild(input);
        
        if (!preview) {
            const config = this.root.querySelector('.q-config');
            
            const checkboxLabel = document.createElement('label');
            const checkbox = document.createElement('input');
            checkbox.type = 'checkbox';
            checkbox.className = 'q-multilines';
            checkbox.checked = this.isMultilines;
            checkbox.addEventListener('change', () => {
                this.isMultilines = checkbox.checked;
                this.updateInputType();
            });
            
            checkboxLabel.appendChild(checkbox);
            checkboxLabel.appendChild(document.createTextNode(' Multilines'));
            
            config.insertBefore(checkboxLabel, config.firstChild);
        }
    }
    
    updateInputType() {
        const body = this.root.querySelector('.q-body');
        const oldInput = body.querySelector('input, textarea');
        const value = oldInput.value;
        
        const newInput = document.createElement(this.isMultilines ? 'textarea' : 'input');
        if (!this.isMultilines) {
            newInput.type = 'text';
        }
        newInput.name = this.name;
        newInput.id = this.name;
        
        // Clean value if switching to single-line mode
        if (!this.isMultilines) {
            newInput.value = value.replace(/\r?\n|\r/g, '');
            
            // Add event listeners to prevent line breaks
            newInput.addEventListener('keydown', (e) => {
                if (e.key === 'Enter') {
                    e.preventDefault();
                }
            });
            
            newInput.addEventListener('paste', (e) => {
                e.preventDefault();
                const paste = (e.clipboardData || window.clipboardData).getData('text');
                const cleanedPaste = paste.replace(/\r?\n|\r/g, '');
                const start = newInput.selectionStart;
                const end = newInput.selectionEnd;
                const currentValue = newInput.value;
                newInput.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);
                newInput.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);
            });
        } else {
            newInput.value = value;
        }
        
        body.replaceChild(newInput, oldInput);
    }
}
```
  
  

```js
common/Question.js
export class Question {
    constructor(title, name, preview = false) {
        this.title = title;
        this.name = name;
        this.preview = preview;
        
        this.root = document.createElement('fieldset');
        this.root.className = 'q';
        this.root.id = name;
        
        const legend = document.createElement('legend');
        legend.className = 'q-title';
        legend.textContent = title;
        
        if (!preview) {
            legend.contentEditable = true;
        }
        
        const body = document.createElement('div');
        body.className = 'q-body';
        
        const config = document.createElement('div');
        config.className = 'q-config';
        if (preview) {
            config.style.display = 'none';
        }
        
        const removeButton = document.createElement('button');
        removeButton.className = 'q-remove';
        removeButton.textContent = 'Remove';
        removeButton.type = 'button';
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
  
  

```js
common/RankingQuestion.js
import { Question } from './Question.js';

export class RankingQuestion extends Question {
    constructor(title, name, preview = false, options = []) {
        super(title, name, preview);
        this.options = options;
        this.currentOrder = [];
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const addOptionButton = document.createElement('button');
            addOptionButton.className = 'add-option';
            addOptionButton.textContent = 'Add Option';
            addOptionButton.type = 'button';
            addOptionButton.addEventListener('click', () => {
                this.addOption('New Option');
            });
            
            const config = this.root.querySelector('.q-config');
            config.insertBefore(addOptionButton, config.firstChild);
        }
        
        this.renderOptions();
    }
    
    addOption(text) {
        this.options.push(text);
        this.renderOptions();
    }
    
    removeOption(index) {
        this.options.splice(index, 1);
        this.renderOptions();
    }
    
    renderOptions() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';
        
        if (this.preview) {
            this.currentOrder = this.options.map((_, i) => i);
            
            const hiddenInput = document.createElement('input');
            hiddenInput.type = 'hidden';
            hiddenInput.name = this.name;
            hiddenInput.value = this.currentOrder.join(',');
            body.appendChild(hiddenInput);
        }
        
        this.options.forEach((option, index) => {
            const optionRow = document.createElement('div');
            optionRow.className = 'option';
            optionRow.draggable = this.preview;
            optionRow.dataset.index = index;
            
            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = option;
            
            if (!this.preview) {
                optionText.contentEditable = true;
                optionText.addEventListener('blur', () => {
                    this.options[index] = optionText.textContent;
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-option';
                removeButton.textContent = 'Remove';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeOption(index);
                });
                
                optionRow.appendChild(optionText);
                optionRow.appendChild(removeButton);
            } else {
                optionRow.appendChild(optionText);
                
                optionRow.addEventListener('dragstart', (e) => {
                    e.dataTransfer.setData('text/plain', index);
                    optionRow.classList.add('dragging');
                });
                
                optionRow.addEventListener('dragend', () => {
                    optionRow.classList.remove('dragging');
                });
                
                optionRow.addEventListener('dragover', (e) => {
                    e.preventDefault();
                });
                
                optionRow.addEventListener('drop', (e) => {
                    e.preventDefault();
                    const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));
                    const targetIndex = parseInt(optionRow.dataset.index);
                    
                    if (sourceIndex !== targetIndex) {
                        // Get the current order from the displayed elements
                        const displayOrder = [];
                        const displayedOptions = body.querySelectorAll('.option');
                        displayedOptions.forEach(opt => {
                            displayOrder.push(parseInt(opt.dataset.index));
                        });
                        
                        // Find positions in the current display order
                        const sourcePos = displayOrder.indexOf(sourceIndex);
                        const targetPos = displayOrder.indexOf(targetIndex);
                        
                        // Remove source from current position
                        displayOrder.splice(sourcePos, 1);
                        
                        // Insert source after target position
                        const insertPos = sourcePos < targetPos ? targetPos : targetPos + 1;
                        displayOrder.splice(insertPos, 0, sourceIndex);
                        
                        // Update currentOrder and re-render
                        this.currentOrder = displayOrder;
                        this.reorderOptions();
                        this.updateHiddenInput();
                    }
                });
            }
            
            body.appendChild(optionRow);
        });
    }
    
    reorderOptions() {
        if (!this.preview) return;
        
        const body = this.root.querySelector('.q-body');
        const hiddenInput = body.querySelector('input[type="hidden"]');
        
        // Clear body except hidden input
        const optionElements = body.querySelectorAll('.option');
        optionElements.forEach(el => el.remove());
        
        // Re-add options in new order
        this.currentOrder.forEach(originalIndex => {
            const optionRow = document.createElement('div');
            optionRow.className = 'option';
            optionRow.draggable = true;
            optionRow.dataset.index = originalIndex;
            
            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = this.options[originalIndex];
            
            optionRow.appendChild(optionText);
            
            optionRow.addEventListener('dragstart', (e) => {
                e.dataTransfer.setData('text/plain', originalIndex);
                optionRow.classList.add('dragging');
            });
            
            optionRow.addEventListener('dragend', () => {
                optionRow.classList.remove('dragging');
            });
            
            optionRow.addEventListener('dragover', (e) => {
                e.preventDefault();
            });
            
            optionRow.addEventListener('drop', (e) => {
                e.preventDefault();
                const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));
                const targetIndex = parseInt(optionRow.dataset.index);
                
                if (sourceIndex !== targetIndex) {
                    // Get the current order from the displayed elements
                    const displayOrder = [];
                    const displayedOptions = body.querySelectorAll('.option');
                    displayedOptions.forEach(opt => {
                        displayOrder.push(parseInt(opt.dataset.index));
                    });
                    
                    // Find positions in the current display order
                    const sourcePos = displayOrder.indexOf(sourceIndex);
                    const targetPos = displayOrder.indexOf(targetIndex);
                    
                    // Remove source from current position
                    displayOrder.splice(sourcePos, 1);
                    
                    // Insert source after target position
                    const insertPos = sourcePos < targetPos ? targetPos : targetPos + 1;
                    displayOrder.splice(insertPos, 0, sourceIndex);
                    
                    // Update currentOrder and re-render
                    this.currentOrder = displayOrder;
                    this.reorderOptions();
                    this.updateHiddenInput();
                }
            });
            
            body.appendChild(optionRow);
        });
    }
    
    updateHiddenInput() {
        const hiddenInput = this.root.querySelector(`input[name="${this.name}"]`);
        if (hiddenInput) {
            hiddenInput.value = this.currentOrder.join(',');
        }
    }
}
```
  
  

```js
common/RatingQuestion.js
import { Question } from './Question.js';

export class RatingQuestion extends Question {
    constructor(title, name, preview = false, starCount = 5) {
        super(title, name, preview);
        this.starCount = starCount;
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const config = this.root.querySelector('.q-config');
            
            const starCountInput = document.createElement('input');
            starCountInput.type = 'number';
            starCountInput.className = 'q-starCount';
            starCountInput.value = this.starCount.toString();
            starCountInput.min = '1';
            starCountInput.max = '10';
            starCountInput.addEventListener('change', () => {
                this.starCount = parseInt(starCountInput.value) || 5;
                this.renderStars();
            });
            
            const starCountLabel = document.createElement('label');
            starCountLabel.textContent = 'Star Count: ';
            starCountLabel.appendChild(starCountInput);
            
            config.insertBefore(starCountLabel, config.firstChild);
        }
        
        this.renderStars();
    }
    
    renderStars() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';
        
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = this.name;
        hiddenInput.value = '0';
        body.appendChild(hiddenInput);
        
        for (let i = 1; i <= this.starCount; i++) {
            const starOption = document.createElement('span');
            starOption.className = 'option';
            starOption.textContent = '★';
            starOption.style.cursor = 'pointer';
            starOption.style.fontSize = '24px';
            starOption.style.color = '#ccc';
            starOption.style.marginRight = '5px';
            
            starOption.addEventListener('click', () => {
                const rating = i / this.starCount;
                hiddenInput.value = rating.toString();
                this.highlightStars(i);
            });
            
            starOption.addEventListener('mouseenter', () => {
                this.highlightStars(i);
            });
            
            body.appendChild(starOption);
        }
        
        body.addEventListener('mouseleave', () => {
            const currentRating = parseFloat(hiddenInput.value);
            const currentStars = Math.round(currentRating * this.starCount);
            this.highlightStars(currentStars);
        });
    }
    
    highlightStars(count) {
        const stars = this.root.querySelectorAll('.option');
        stars.forEach((star, index) => {
            if (index < count) {
                star.style.color = '#ffd700';
            } else {
                star.style.color = '#ccc';
            }
        });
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
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const addOptionButton = document.createElement('button');
            addOptionButton.className = 'add-option';
            addOptionButton.textContent = 'Add Option';
            addOptionButton.type = 'button';
            addOptionButton.addEventListener('click', () => {
                this.addOption('New Option');
            });
            
            const config = this.root.querySelector('.q-config');
            config.insertBefore(addOptionButton, config.firstChild);
        }
        
        this.renderOptions();
    }
    
    addOption(text) {
        this.options.push(text);
        this.renderOptions();
    }
    
    removeOption(index) {
        this.options.splice(index, 1);
        this.renderOptions();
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
            radio.id = `${this.name}-${index}`;
            
            const label = document.createElement('label');
            label.htmlFor = `${this.name}-${index}`;
            
            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = option;
            
            if (!this.preview) {
                optionText.contentEditable = true;
                optionText.addEventListener('blur', () => {
                    this.options[index] = optionText.textContent;
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-option';
                removeButton.textContent = 'Remove';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeOption(index);
                });
                
                label.appendChild(radio);
                label.appendChild(optionText);
                optionRow.appendChild(label);
                optionRow.appendChild(removeButton);
            } else {
                label.appendChild(radio);
                label.appendChild(optionText);
                optionRow.appendChild(label);
            }
            
            body.appendChild(optionRow);
        });
    }
}
```
  
  

```js
common/SurveyDesign.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';
import { OpenQuestion } from './OpenQuestion.js';
import { RatingQuestion } from './RatingQuestion.js';
import { RankingQuestion } from './RankingQuestion.js';
import { NpsQuestion } from './NpsQuestion.js';
import { LikertQuestion } from './LikertQuestion.js';

export class SurveyDesign {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.addButton = document.createElement('button');
        this.addButton.textContent = 'Add Question';
        this.addButton.className = 'add-question';
        this.addButton.type = 'button';
        
        this.addButton.addEventListener('click', () => {
            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'question-' + Date.now();
            
            const question = new Question(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addSingleButton = document.createElement('button');
        this.addSingleButton.textContent = 'Add Single Selection';
        this.addSingleButton.className = 'add-single';
        this.addSingleButton.type = 'button';
        
        this.addSingleButton.addEventListener('click', () => {
            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Yes', 'No', 'Maybe'],
                ['Apple', 'Orange', 'Banana', 'Grape']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'single-' + Date.now();
            
            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addMultiButton = document.createElement('button');
        this.addMultiButton.textContent = 'Add Multi Selection';
        this.addMultiButton.className = 'add-multi';
        this.addMultiButton.type = 'button';
        
        this.addMultiButton.addEventListener('click', () => {
            const titles = ['Which colors do you like?', 'What sizes do you prefer?', 'How did you hear about us?', 'What features do you want?', 'Which topics interest you?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],
                ['Sports', 'Music', 'Movies', 'Books', 'Travel']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'multi-' + Date.now();
            
            const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addOpenButton = document.createElement('button');
        this.addOpenButton.textContent = 'Add Open Question';
        this.addOpenButton.className = 'add-open';
        this.addOpenButton.type = 'button';
        
        this.addOpenButton.addEventListener('click', () => {
            const titles = ['Tell us about yourself', 'What are your thoughts?', 'Describe your experience', 'Any additional comments?', 'What would you improve?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'open-' + Date.now();
            
            const question = new OpenQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addRatingButton = document.createElement('button');
        this.addRatingButton.textContent = 'Add Rating';
        this.addRatingButton.className = 'add-rating';
        this.addRatingButton.type = 'button';
        
        this.addRatingButton.addEventListener('click', () => {
            const titles = ['How would you rate our service?', 'Rate your experience', 'How satisfied are you?', 'Rate this product', 'Overall rating'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'rating-' + Date.now();
            
            const question = new RatingQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addRankingButton = document.createElement('button');
        this.addRankingButton.textContent = 'Add Ranking';
        this.addRankingButton.className = 'add-ranking';
        this.addRankingButton.type = 'button';
        
        this.addRankingButton.addEventListener('click', () => {
            const titles = ['Rank your preferences', 'Order by importance', 'Rank these options', 'Prioritize these items', 'Order from best to worst'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],
                ['Sports', 'Music', 'Movies', 'Books', 'Travel']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'ranking-' + Date.now();
            
            const question = new RankingQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addNpsButton = document.createElement('button');
        this.addNpsButton.textContent = 'Add NPS';
        this.addNpsButton.className = 'add-nps';
        this.addNpsButton.type = 'button';
        
        this.addNpsButton.addEventListener('click', () => {
            const titles = ['How likely are you to recommend us?', 'Would you recommend our service?', 'How likely are you to refer us to friends?', 'Recommend our product to others?', 'Rate likelihood to recommend'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'nps-' + Date.now();
            
            const question = new NpsQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addLikertButton = document.createElement('button');
        this.addLikertButton.textContent = 'Add Likert';
        this.addLikertButton.className = 'add-likert';
        this.addLikertButton.type = 'button';
        
        this.addLikertButton.addEventListener('click', () => {
            const titles = ['Rate the following statements', 'How much do you agree?', 'Please evaluate each item', 'Rate your agreement level', 'Assessment scale'];
            const allOptions = [
                ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'],
                ['Very Poor', 'Poor', 'Fair', 'Good', 'Excellent'],
                ['Never', 'Rarely', 'Sometimes', 'Often', 'Always'],
                ['Very Unsatisfied', 'Unsatisfied', 'Neutral', 'Satisfied', 'Very Satisfied'],
                ['Strongly Oppose', 'Oppose', 'Neutral', 'Support', 'Strongly Support']
            ];
            const allStatements = [
                ['I am satisfied with the service', 'The staff was helpful', 'The process was easy'],
                ['The quality meets expectations', 'The price is reasonable', 'I would recommend this'],
                ['Communication was clear', 'Response time was good', 'The result was satisfactory'],
                ['The interface is user-friendly', 'Features work as expected', 'Performance is reliable'],
                ['Training was comprehensive', 'Support was available', 'Documentation was helpful']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomStatementsSet = allStatements[Math.floor(Math.random() * allStatements.length)];
            const uniqueName = 'likert-' + Date.now();
            
            const question = new LikertQuestion(randomTitle, uniqueName, false, randomOptionsSet, randomStatementsSet);
            this.prependQuestion(question);
        });
        
        this.saveButton = document.createElement('button');
        this.saveButton.textContent = 'Save';
        this.saveButton.className = 'save';
        this.saveButton.type = 'button';
        
        this.saveButton.addEventListener('click', () => {
            this.saveSurveyData();
        });
        
        this.previewButton = document.createElement('button');
        this.previewButton.textContent = 'Preview';
        this.previewButton.className = 'preview';
        this.previewButton.type = 'button';
        
        this.previewButton.addEventListener('click', () => {
            this.saveSurveyData();
            window.open('preview.html', '_blank');
        });
        
        this.form.appendChild(this.addButton);
        this.form.appendChild(this.addSingleButton);
        this.form.appendChild(this.addMultiButton);
        this.form.appendChild(this.addOpenButton);
        this.form.appendChild(this.addRatingButton);
        this.form.appendChild(this.addRankingButton);
        this.form.appendChild(this.addNpsButton);
        this.form.appendChild(this.addLikertButton);
        this.form.appendChild(this.saveButton);
        this.form.appendChild(this.previewButton);
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.addButton);
    }
    
    saveSurveyData() {
        const questions = [];
        const questionElements = this.form.querySelectorAll('.q');
        
        questionElements.forEach(questionEl => {
            const title = questionEl.querySelector('.q-title').textContent;
            const name = questionEl.id;
            let className = 'Question';
            
            if (questionEl.querySelector('.likert-table')) {
                className = 'LikertQuestion';
            } else if (questionEl.querySelector('.option')) {
                if (questionEl.querySelector('input[type="radio"]')) {
                    className = 'SingleSelectionQuestion';
                } else if (questionEl.querySelector('input[type="checkbox"]')) {
                    className = 'MultiSelectionQuestion';
                } else if (questionEl.querySelector('span.option') && questionEl.querySelector('.nps-scale')) {
                    className = 'NpsQuestion';
                } else if (questionEl.querySelector('span.option')) {
                    className = 'RatingQuestion';
                } else if (questionEl.querySelector('.option[draggable="true"]')) {
                    className = 'RankingQuestion';
                } else {
                    className = 'RankingQuestion';
                }
            } else if (questionEl.querySelector('input[type="text"], textarea')) {
                className = 'OpenQuestion';
            }
            
            const questionData = {
                className: className,
                title: title,
                name: name
            };
            
            if (className === 'SingleSelectionQuestion' || className === 'MultiSelectionQuestion' || className === 'RankingQuestion') {
                const options = [];
                const optionElements = questionEl.querySelectorAll('.option-text');
                optionElements.forEach(optionEl => {
                    options.push(optionEl.textContent);
                });
                questionData.options = options;
            }
            
            if (className === 'LikertQuestion') {
                const options = [];
                const optionElements = questionEl.querySelectorAll('th .option-text');
                optionElements.forEach(optionEl => {
                    options.push(optionEl.textContent);
                });
                questionData.options = options;
                
                const statements = [];
                const statementElements = questionEl.querySelectorAll('.statement-text');
                statementElements.forEach(statementEl => {
                    statements.push(statementEl.textContent);
                });
                questionData.statements = statements;
            }
            
            if (className === 'OpenQuestion') {
                const isMultilines = questionEl.querySelector('textarea') !== null;
                questionData.isMultilines = isMultilines;
            }
            
            if (className === 'RatingQuestion') {
                const starCount = questionEl.querySelectorAll('span.option').length;
                questionData.starCount = starCount;
            }
            
            questions.push(questionData);
        });
        
        const surveyData = {
            title: this.title,
            questions: questions
        };
        
        localStorage.setItem('data', JSON.stringify(surveyData));
    }
}
```
  
  

```js
common/SurveyPreview.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';
import { OpenQuestion } from './OpenQuestion.js';
import { RatingQuestion } from './RatingQuestion.js';
import { RankingQuestion } from './RankingQuestion.js';
import { NpsQuestion } from './NpsQuestion.js';
import { LikertQuestion } from './LikertQuestion.js';

export class SurveyPreview {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.loadSurveyData();
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.form.lastElementChild);
    }
    
    loadSurveyData() {
        const data = localStorage.getItem('data');
        if (data) {
            const surveyData = JSON.parse(data);
            
            surveyData.questions.forEach(questionData => {
                let question;
                if (questionData.className === 'SingleSelectionQuestion') {
                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'MultiSelectionQuestion') {
                    question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'OpenQuestion') {
                    question = new OpenQuestion(questionData.title, questionData.name, true, questionData.isMultilines || false);
                } else if (questionData.className === 'RatingQuestion') {
                    question = new RatingQuestion(questionData.title, questionData.name, true, questionData.starCount || 5);
                } else if (questionData.className === 'RankingQuestion') {
                    question = new RankingQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'NpsQuestion') {
                    question = new NpsQuestion(questionData.title, questionData.name, true);
                } else if (questionData.className === 'LikertQuestion') {
                    question = new LikertQuestion(questionData.title, questionData.name, true, questionData.options || [], questionData.statements || []);
                } else {
                    question = new Question(questionData.title, questionData.name, true);
                }
                this.appendQuestion(question);
            });
        }
    }
}
```
  
  

```css
design.css
body {
    margin: 0;
    padding: 20px;
    font-family: Arial, sans-serif;
}

form {
    max-width: 400px;
    margin: 0 auto;
    padding: 20px;
    border: 1px solid #ccc;
    border-radius: 5px;
}
```
  
  

```html
design.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Design</title>
    <link rel="stylesheet" href="design.css">
</head>
<body>
    <form></form>
    <script type="module" src="design.js"></script>
</body>
</html>
```
  
  

```js
design.js
import { SurveyDesign } from './common/SurveyDesign.js';

console.log('Design page loaded');

const surveyDesign = new SurveyDesign('form', 'Survey Design');
```
  
  

```css
preview.css
body {
    margin: 0;
    padding: 20px;
    font-family: Arial, sans-serif;
}

form {
    max-width: 400px;
    margin: 0 auto;
    padding: 20px;
    border: 1px solid #ccc;
    border-radius: 5px;
}

button {
    padding: 10px 20px;
    background-color: #007bff;
    color: white;
    border: none;
    border-radius: 3px;
    cursor: pointer;
}

button:hover {
    background-color: #0056b3;
}
```
  
  

```html
preview.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Preview</title>
    <link rel="stylesheet" href="preview.css">
</head>
<body>
    <form action="submit">
        <button type="submit">Submit</button>
    </form>
    <script type="module" src="preview.js"></script>
</body>
</html>
```
  
  

```js
preview.js
import { SurveyPreview } from './common/SurveyPreview.js';

console.log('Preview page loaded');

const surveyPreview = new SurveyPreview('form', 'Survey Preview');
```
  
  





			  
			  

### task-14
				
#### 1st Attempt ✅
        
*Description:*
Add questions contents (class 'contents', file 'common/Contents.js' used by 'common/SurveyDesign.js' and 'common/SurveyPreview.js') panel fixed at the right side of the page. Contents can not cover any question content. Each contents item (class 'contents-item') has the text from the associated question's title. Click each contents item to scroll page to the associated question. Update contents after questions updated in the form. Insert after the target contents item when dragging the source one into the target one; Change the position of associated questions at the same time.
        

*Screenshot:*
![screenshot-task-14-0](./task-14-1.png)

        
    
*Request (13564 inputTokens):*
        
```json
{
  "files": {
    "common/LikertQuestion.js": "import { Question } from './Question.js';\n\nexport class LikertQuestion extends Question {\n    constructor(title, name, preview = false, options = [], statements = []) {\n        super(title, name, preview);\n        this.options = options;\n        this.statements = statements;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const addStatementButton = document.createElement('button');\n            addStatementButton.className = 'add-statement';\n            addStatementButton.textContent = 'Add Statement';\n            addStatementButton.type = 'button';\n            addStatementButton.addEventListener('click', () => {\n                this.addStatement('New Statement');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n            config.insertBefore(addStatementButton, config.firstChild);\n        }\n        \n        this.renderTable();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderTable();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderTable();\n    }\n    \n    addStatement(text) {\n        this.statements.push(text);\n        this.renderTable();\n    }\n    \n    removeStatement(index) {\n        this.statements.splice(index, 1);\n        this.renderTable();\n    }\n    \n    renderTable() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        const table = document.createElement('table');\n        table.className = 'likert-table';\n        \n        // Create header row with options\n        const headerRow = document.createElement('tr');\n        const emptyCell = document.createElement('th');\n        headerRow.appendChild(emptyCell);\n        \n        this.options.forEach((option, index) => {\n            const headerCell = document.createElement('th');\n            headerCell.className = 'option';\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const addOptionButton = document.createElement('button');\n                addOptionButton.className = 'add-option';\n                addOptionButton.textContent = '+';\n                addOptionButton.type = 'button';\n                addOptionButton.addEventListener('click', () => {\n                    this.addOption('New Option');\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'X';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                headerCell.appendChild(optionText);\n                headerCell.appendChild(addOptionButton);\n                headerCell.appendChild(removeButton);\n            } else {\n                headerCell.appendChild(optionText);\n            }\n            \n            headerRow.appendChild(headerCell);\n        });\n        \n        table.appendChild(headerRow);\n        \n        // Create rows for statements\n        this.statements.forEach((statement, statementIndex) => {\n            const row = document.createElement('tr');\n            row.className = 'statement';\n            \n            const statementCell = document.createElement('td');\n            \n            const statementText = document.createElement('span');\n            statementText.className = 'statement-text';\n            statementText.textContent = statement;\n            \n            if (!this.preview) {\n                statementText.contentEditable = true;\n                statementText.addEventListener('blur', () => {\n                    this.statements[statementIndex] = statementText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-statement';\n                removeButton.textContent = 'X';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeStatement(statementIndex);\n                });\n                \n                statementCell.appendChild(statementText);\n                statementCell.appendChild(removeButton);\n            } else {\n                statementCell.appendChild(statementText);\n            }\n            \n            row.appendChild(statementCell);\n            \n            // Add radio buttons for each option\n            this.options.forEach((option, optionIndex) => {\n                const optionCell = document.createElement('td');\n                const radio = document.createElement('input');\n                radio.type = 'radio';\n                radio.name = `${this.name}_${statementIndex}`;\n                radio.value = optionIndex;\n                radio.id = `${this.name}_${statementIndex}_${optionIndex}`;\n                \n                optionCell.appendChild(radio);\n                row.appendChild(optionCell);\n            });\n            \n            table.appendChild(row);\n        });\n        \n        body.appendChild(table);\n    }\n}",
    "common/MultiSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.value = index;\n            checkbox.id = `${this.name}-${index}`;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(checkbox);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(checkbox);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n}",
    "common/NpsQuestion.js": "import { Question } from './Question.js';\n\nexport class NpsQuestion extends Question {\n    constructor(title, name, preview = false) {\n        super(title, name, preview);\n        \n        const body = this.root.querySelector('.q-body');\n        \n        this.renderNpsScale();\n    }\n    \n    renderNpsScale() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '';\n        body.appendChild(hiddenInput);\n        \n        const scaleContainer = document.createElement('div');\n        scaleContainer.className = 'nps-scale';\n        \n        for (let i = 0; i <= 10; i++) {\n            const scoreOption = document.createElement('span');\n            scoreOption.className = 'option';\n            scoreOption.textContent = i;\n            scoreOption.style.cursor = 'pointer';\n            scoreOption.style.fontSize = '16px';\n            scoreOption.style.color = '#333';\n            scoreOption.style.border = '1px solid #ccc';\n            scoreOption.style.padding = '10px';\n            scoreOption.style.marginRight = '5px';\n            scoreOption.style.display = 'inline-block';\n            scoreOption.style.textAlign = 'center';\n            scoreOption.style.minWidth = '30px';\n            scoreOption.dataset.score = i;\n            \n            scoreOption.addEventListener('click', () => {\n                hiddenInput.value = i.toString();\n                this.highlightScore(i);\n            });\n            \n            scaleContainer.appendChild(scoreOption);\n        }\n        \n        body.appendChild(scaleContainer);\n        \n        const labels = document.createElement('div');\n        labels.className = 'nps-labels';\n        labels.style.display = 'flex';\n        labels.style.justifyContent = 'space-between';\n        labels.style.marginTop = '10px';\n        \n        const notLikelyLabel = document.createElement('span');\n        notLikelyLabel.textContent = 'Not likely';\n        notLikelyLabel.style.fontSize = '12px';\n        notLikelyLabel.style.color = '#666';\n        \n        const veryLikelyLabel = document.createElement('span');\n        veryLikelyLabel.textContent = 'Very likely';\n        veryLikelyLabel.style.fontSize = '12px';\n        veryLikelyLabel.style.color = '#666';\n        \n        labels.appendChild(notLikelyLabel);\n        labels.appendChild(veryLikelyLabel);\n        \n        body.appendChild(labels);\n    }\n    \n    highlightScore(selectedScore) {\n        const scoreOptions = this.root.querySelectorAll('.option');\n        scoreOptions.forEach((option, index) => {\n            if (index === selectedScore) {\n                option.style.backgroundColor = '#007bff';\n                option.style.color = 'white';\n                option.style.borderColor = '#007bff';\n            } else {\n                option.style.backgroundColor = 'white';\n                option.style.color = '#333';\n                option.style.borderColor = '#ccc';\n            }\n        });\n    }\n}",
    "common/OpenQuestion.js": "import { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n    constructor(title, name, preview = false, isMultilines = false) {\n        super(title, name, preview);\n        this.isMultilines = isMultilines;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        const input = document.createElement(this.isMultilines ? 'textarea' : 'input');\n        if (!this.isMultilines) {\n            input.type = 'text';\n        }\n        input.name = this.name;\n        input.id = this.name;\n        \n        // Add event listeners to prevent line breaks in single-line mode\n        if (!this.isMultilines) {\n            input.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                }\n            });\n            \n            input.addEventListener('paste', (e) => {\n                e.preventDefault();\n                const paste = (e.clipboardData || window.clipboardData).getData('text');\n                const cleanedPaste = paste.replace(/\\r?\\n|\\r/g, '');\n                const start = input.selectionStart;\n                const end = input.selectionEnd;\n                const currentValue = input.value;\n                input.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);\n                input.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);\n            });\n        }\n        \n        body.appendChild(input);\n        \n        if (!preview) {\n            const config = this.root.querySelector('.q-config');\n            \n            const checkboxLabel = document.createElement('label');\n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.className = 'q-multilines';\n            checkbox.checked = this.isMultilines;\n            checkbox.addEventListener('change', () => {\n                this.isMultilines = checkbox.checked;\n                this.updateInputType();\n            });\n            \n            checkboxLabel.appendChild(checkbox);\n            checkboxLabel.appendChild(document.createTextNode(' Multilines'));\n            \n            config.insertBefore(checkboxLabel, config.firstChild);\n        }\n    }\n    \n    updateInputType() {\n        const body = this.root.querySelector('.q-body');\n        const oldInput = body.querySelector('input, textarea');\n        const value = oldInput.value;\n        \n        const newInput = document.createElement(this.isMultilines ? 'textarea' : 'input');\n        if (!this.isMultilines) {\n            newInput.type = 'text';\n        }\n        newInput.name = this.name;\n        newInput.id = this.name;\n        \n        // Clean value if switching to single-line mode\n        if (!this.isMultilines) {\n            newInput.value = value.replace(/\\r?\\n|\\r/g, '');\n            \n            // Add event listeners to prevent line breaks\n            newInput.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                }\n            });\n            \n            newInput.addEventListener('paste', (e) => {\n                e.preventDefault();\n                const paste = (e.clipboardData || window.clipboardData).getData('text');\n                const cleanedPaste = paste.replace(/\\r?\\n|\\r/g, '');\n                const start = newInput.selectionStart;\n                const end = newInput.selectionEnd;\n                const currentValue = newInput.value;\n                newInput.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);\n                newInput.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);\n            });\n        } else {\n            newInput.value = value;\n        }\n        \n        body.replaceChild(newInput, oldInput);\n    }\n}",
    "common/Question.js": "export class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n        \n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        \n        if (!preview) {\n            legend.contentEditable = true;\n        }\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        const config = document.createElement('div');\n        config.className = 'q-config';\n        if (preview) {\n            config.style.display = 'none';\n        }\n        \n        const removeButton = document.createElement('button');\n        removeButton.className = 'q-remove';\n        removeButton.textContent = 'Remove';\n        removeButton.type = 'button';\n        removeButton.addEventListener('click', () => {\n            this.root.remove();\n        });\n        \n        config.appendChild(removeButton);\n        \n        this.root.appendChild(legend);\n        this.root.appendChild(body);\n        this.root.appendChild(config);\n    }\n}",
    "common/RankingQuestion.js": "import { Question } from './Question.js';\n\nexport class RankingQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        this.currentOrder = [];\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        if (this.preview) {\n            this.currentOrder = this.options.map((_, i) => i);\n            \n            const hiddenInput = document.createElement('input');\n            hiddenInput.type = 'hidden';\n            hiddenInput.name = this.name;\n            hiddenInput.value = this.currentOrder.join(',');\n            body.appendChild(hiddenInput);\n        }\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            optionRow.draggable = this.preview;\n            optionRow.dataset.index = index;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                optionRow.appendChild(optionText);\n                optionRow.appendChild(removeButton);\n            } else {\n                optionRow.appendChild(optionText);\n                \n                optionRow.addEventListener('dragstart', (e) => {\n                    e.dataTransfer.setData('text/plain', index);\n                    optionRow.classList.add('dragging');\n                });\n                \n                optionRow.addEventListener('dragend', () => {\n                    optionRow.classList.remove('dragging');\n                });\n                \n                optionRow.addEventListener('dragover', (e) => {\n                    e.preventDefault();\n                });\n                \n                optionRow.addEventListener('drop', (e) => {\n                    e.preventDefault();\n                    const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));\n                    const targetIndex = parseInt(optionRow.dataset.index);\n                    \n                    if (sourceIndex !== targetIndex) {\n                        // Get the current order from the displayed elements\n                        const displayOrder = [];\n                        const displayedOptions = body.querySelectorAll('.option');\n                        displayedOptions.forEach(opt => {\n                            displayOrder.push(parseInt(opt.dataset.index));\n                        });\n                        \n                        // Find positions in the current display order\n                        const sourcePos = displayOrder.indexOf(sourceIndex);\n                        const targetPos = displayOrder.indexOf(targetIndex);\n                        \n                        // Remove source from current position\n                        displayOrder.splice(sourcePos, 1);\n                        \n                        // Insert source after target position\n                        const insertPos = sourcePos < targetPos ? targetPos : targetPos + 1;\n                        displayOrder.splice(insertPos, 0, sourceIndex);\n                        \n                        // Update currentOrder and re-render\n                        this.currentOrder = displayOrder;\n                        this.reorderOptions();\n                        this.updateHiddenInput();\n                    }\n                });\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n    \n    reorderOptions() {\n        if (!this.preview) return;\n        \n        const body = this.root.querySelector('.q-body');\n        const hiddenInput = body.querySelector('input[type=\"hidden\"]');\n        \n        // Clear body except hidden input\n        const optionElements = body.querySelectorAll('.option');\n        optionElements.forEach(el => el.remove());\n        \n        // Re-add options in new order\n        this.currentOrder.forEach(originalIndex => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            optionRow.draggable = true;\n            optionRow.dataset.index = originalIndex;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = this.options[originalIndex];\n            \n            optionRow.appendChild(optionText);\n            \n            optionRow.addEventListener('dragstart', (e) => {\n                e.dataTransfer.setData('text/plain', originalIndex);\n                optionRow.classList.add('dragging');\n            });\n            \n            optionRow.addEventListener('dragend', () => {\n                optionRow.classList.remove('dragging');\n            });\n            \n            optionRow.addEventListener('dragover', (e) => {\n                e.preventDefault();\n            });\n            \n            optionRow.addEventListener('drop', (e) => {\n                e.preventDefault();\n                const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));\n                const targetIndex = parseInt(optionRow.dataset.index);\n                \n                if (sourceIndex !== targetIndex) {\n                    // Get the current order from the displayed elements\n                    const displayOrder = [];\n                    const displayedOptions = body.querySelectorAll('.option');\n                    displayedOptions.forEach(opt => {\n                        displayOrder.push(parseInt(opt.dataset.index));\n                    });\n                    \n                    // Find positions in the current display order\n                    const sourcePos = displayOrder.indexOf(sourceIndex);\n                    const targetPos = displayOrder.indexOf(targetIndex);\n                    \n                    // Remove source from current position\n                    displayOrder.splice(sourcePos, 1);\n                    \n                    // Insert source after target position\n                    const insertPos = sourcePos < targetPos ? targetPos : targetPos + 1;\n                    displayOrder.splice(insertPos, 0, sourceIndex);\n                    \n                    // Update currentOrder and re-render\n                    this.currentOrder = displayOrder;\n                    this.reorderOptions();\n                    this.updateHiddenInput();\n                }\n            });\n            \n            body.appendChild(optionRow);\n        });\n    }\n    \n    updateHiddenInput() {\n        const hiddenInput = this.root.querySelector(`input[name=\"${this.name}\"]`);\n        if (hiddenInput) {\n            hiddenInput.value = this.currentOrder.join(',');\n        }\n    }\n}",
    "common/RatingQuestion.js": "import { Question } from './Question.js';\n\nexport class RatingQuestion extends Question {\n    constructor(title, name, preview = false, starCount = 5) {\n        super(title, name, preview);\n        this.starCount = starCount;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const config = this.root.querySelector('.q-config');\n            \n            const starCountInput = document.createElement('input');\n            starCountInput.type = 'number';\n            starCountInput.className = 'q-starCount';\n            starCountInput.value = this.starCount.toString();\n            starCountInput.min = '1';\n            starCountInput.max = '10';\n            starCountInput.addEventListener('change', () => {\n                this.starCount = parseInt(starCountInput.value) || 5;\n                this.renderStars();\n            });\n            \n            const starCountLabel = document.createElement('label');\n            starCountLabel.textContent = 'Star Count: ';\n            starCountLabel.appendChild(starCountInput);\n            \n            config.insertBefore(starCountLabel, config.firstChild);\n        }\n        \n        this.renderStars();\n    }\n    \n    renderStars() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '0';\n        body.appendChild(hiddenInput);\n        \n        for (let i = 1; i <= this.starCount; i++) {\n            const starOption = document.createElement('span');\n            starOption.className = 'option';\n            starOption.textContent = '★';\n            starOption.style.cursor = 'pointer';\n            starOption.style.fontSize = '24px';\n            starOption.style.color = '#ccc';\n            starOption.style.marginRight = '5px';\n            \n            starOption.addEventListener('click', () => {\n                const rating = i / this.starCount;\n                hiddenInput.value = rating.toString();\n                this.highlightStars(i);\n            });\n            \n            starOption.addEventListener('mouseenter', () => {\n                this.highlightStars(i);\n            });\n            \n            body.appendChild(starOption);\n        }\n        \n        body.addEventListener('mouseleave', () => {\n            const currentRating = parseFloat(hiddenInput.value);\n            const currentStars = Math.round(currentRating * this.starCount);\n            this.highlightStars(currentStars);\n        });\n    }\n    \n    highlightStars(count) {\n        const stars = this.root.querySelectorAll('.option');\n        stars.forEach((star, index) => {\n            if (index < count) {\n                star.style.color = '#ffd700';\n            } else {\n                star.style.color = '#ccc';\n            }\n        });\n    }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.value = index;\n            radio.id = `${this.name}-${index}`;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\nimport { OpenQuestion } from './OpenQuestion.js';\nimport { RatingQuestion } from './RatingQuestion.js';\nimport { RankingQuestion } from './RankingQuestion.js';\nimport { NpsQuestion } from './NpsQuestion.js';\nimport { LikertQuestion } from './LikertQuestion.js';\n\nexport class SurveyDesign {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.addButton = document.createElement('button');\n        this.addButton.textContent = 'Add Question';\n        this.addButton.className = 'add-question';\n        this.addButton.type = 'button';\n        \n        this.addButton.addEventListener('click', () => {\n            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'question-' + Date.now();\n            \n            const question = new Question(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addSingleButton = document.createElement('button');\n        this.addSingleButton.textContent = 'Add Single Selection';\n        this.addSingleButton.className = 'add-single';\n        this.addSingleButton.type = 'button';\n        \n        this.addSingleButton.addEventListener('click', () => {\n            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Yes', 'No', 'Maybe'],\n                ['Apple', 'Orange', 'Banana', 'Grape']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'single-' + Date.now();\n            \n            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addMultiButton = document.createElement('button');\n        this.addMultiButton.textContent = 'Add Multi Selection';\n        this.addMultiButton.className = 'add-multi';\n        this.addMultiButton.type = 'button';\n        \n        this.addMultiButton.addEventListener('click', () => {\n            const titles = ['Which colors do you like?', 'What sizes do you prefer?', 'How did you hear about us?', 'What features do you want?', 'Which topics interest you?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],\n                ['Sports', 'Music', 'Movies', 'Books', 'Travel']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'multi-' + Date.now();\n            \n            const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addOpenButton = document.createElement('button');\n        this.addOpenButton.textContent = 'Add Open Question';\n        this.addOpenButton.className = 'add-open';\n        this.addOpenButton.type = 'button';\n        \n        this.addOpenButton.addEventListener('click', () => {\n            const titles = ['Tell us about yourself', 'What are your thoughts?', 'Describe your experience', 'Any additional comments?', 'What would you improve?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'open-' + Date.now();\n            \n            const question = new OpenQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addRatingButton = document.createElement('button');\n        this.addRatingButton.textContent = 'Add Rating';\n        this.addRatingButton.className = 'add-rating';\n        this.addRatingButton.type = 'button';\n        \n        this.addRatingButton.addEventListener('click', () => {\n            const titles = ['How would you rate our service?', 'Rate your experience', 'How satisfied are you?', 'Rate this product', 'Overall rating'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'rating-' + Date.now();\n            \n            const question = new RatingQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addRankingButton = document.createElement('button');\n        this.addRankingButton.textContent = 'Add Ranking';\n        this.addRankingButton.className = 'add-ranking';\n        this.addRankingButton.type = 'button';\n        \n        this.addRankingButton.addEventListener('click', () => {\n            const titles = ['Rank your preferences', 'Order by importance', 'Rank these options', 'Prioritize these items', 'Order from best to worst'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],\n                ['Sports', 'Music', 'Movies', 'Books', 'Travel']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'ranking-' + Date.now();\n            \n            const question = new RankingQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addNpsButton = document.createElement('button');\n        this.addNpsButton.textContent = 'Add NPS';\n        this.addNpsButton.className = 'add-nps';\n        this.addNpsButton.type = 'button';\n        \n        this.addNpsButton.addEventListener('click', () => {\n            const titles = ['How likely are you to recommend us?', 'Would you recommend our service?', 'How likely are you to refer us to friends?', 'Recommend our product to others?', 'Rate likelihood to recommend'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'nps-' + Date.now();\n            \n            const question = new NpsQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addLikertButton = document.createElement('button');\n        this.addLikertButton.textContent = 'Add Likert';\n        this.addLikertButton.className = 'add-likert';\n        this.addLikertButton.type = 'button';\n        \n        this.addLikertButton.addEventListener('click', () => {\n            const titles = ['Rate the following statements', 'How much do you agree?', 'Please evaluate each item', 'Rate your agreement level', 'Assessment scale'];\n            const allOptions = [\n                ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'],\n                ['Very Poor', 'Poor', 'Fair', 'Good', 'Excellent'],\n                ['Never', 'Rarely', 'Sometimes', 'Often', 'Always'],\n                ['Very Unsatisfied', 'Unsatisfied', 'Neutral', 'Satisfied', 'Very Satisfied'],\n                ['Strongly Oppose', 'Oppose', 'Neutral', 'Support', 'Strongly Support']\n            ];\n            const allStatements = [\n                ['I am satisfied with the service', 'The staff was helpful', 'The process was easy'],\n                ['The quality meets expectations', 'The price is reasonable', 'I would recommend this'],\n                ['Communication was clear', 'Response time was good', 'The result was satisfactory'],\n                ['The interface is user-friendly', 'Features work as expected', 'Performance is reliable'],\n                ['Training was comprehensive', 'Support was available', 'Documentation was helpful']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomStatementsSet = allStatements[Math.floor(Math.random() * allStatements.length)];\n            const uniqueName = 'likert-' + Date.now();\n            \n            const question = new LikertQuestion(randomTitle, uniqueName, false, randomOptionsSet, randomStatementsSet);\n            this.prependQuestion(question);\n        });\n        \n        this.saveButton = document.createElement('button');\n        this.saveButton.textContent = 'Save';\n        this.saveButton.className = 'save';\n        this.saveButton.type = 'button';\n        \n        this.saveButton.addEventListener('click', () => {\n            this.saveSurveyData();\n        });\n        \n        this.previewButton = document.createElement('button');\n        this.previewButton.textContent = 'Preview';\n        this.previewButton.className = 'preview';\n        this.previewButton.type = 'button';\n        \n        this.previewButton.addEventListener('click', () => {\n            this.saveSurveyData();\n            window.open('preview.html', '_blank');\n        });\n        \n        this.form.appendChild(this.addButton);\n        this.form.appendChild(this.addSingleButton);\n        this.form.appendChild(this.addMultiButton);\n        this.form.appendChild(this.addOpenButton);\n        this.form.appendChild(this.addRatingButton);\n        this.form.appendChild(this.addRankingButton);\n        this.form.appendChild(this.addNpsButton);\n        this.form.appendChild(this.addLikertButton);\n        this.form.appendChild(this.saveButton);\n        this.form.appendChild(this.previewButton);\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.addButton);\n    }\n    \n    saveSurveyData() {\n        const questions = [];\n        const questionElements = this.form.querySelectorAll('.q');\n        \n        questionElements.forEach(questionEl => {\n            const title = questionEl.querySelector('.q-title').textContent;\n            const name = questionEl.id;\n            let className = 'Question';\n            \n            if (questionEl.querySelector('.likert-table')) {\n                className = 'LikertQuestion';\n            } else if (questionEl.querySelector('.option')) {\n                if (questionEl.querySelector('input[type=\"radio\"]')) {\n                    className = 'SingleSelectionQuestion';\n                } else if (questionEl.querySelector('input[type=\"checkbox\"]')) {\n                    className = 'MultiSelectionQuestion';\n                } else if (questionEl.querySelector('span.option') && questionEl.querySelector('.nps-scale')) {\n                    className = 'NpsQuestion';\n                } else if (questionEl.querySelector('span.option')) {\n                    className = 'RatingQuestion';\n                } else if (questionEl.querySelector('.option[draggable=\"true\"]')) {\n                    className = 'RankingQuestion';\n                } else {\n                    className = 'RankingQuestion';\n                }\n            } else if (questionEl.querySelector('input[type=\"text\"], textarea')) {\n                className = 'OpenQuestion';\n            }\n            \n            const questionData = {\n                className: className,\n                title: title,\n                name: name\n            };\n            \n            if (className === 'SingleSelectionQuestion' || className === 'MultiSelectionQuestion' || className === 'RankingQuestion') {\n                const options = [];\n                const optionElements = questionEl.querySelectorAll('.option-text');\n                optionElements.forEach(optionEl => {\n                    options.push(optionEl.textContent);\n                });\n                questionData.options = options;\n            }\n            \n            if (className === 'LikertQuestion') {\n                const options = [];\n                const optionElements = questionEl.querySelectorAll('th .option-text');\n                optionElements.forEach(optionEl => {\n                    options.push(optionEl.textContent);\n                });\n                questionData.options = options;\n                \n                const statements = [];\n                const statementElements = questionEl.querySelectorAll('.statement-text');\n                statementElements.forEach(statementEl => {\n                    statements.push(statementEl.textContent);\n                });\n                questionData.statements = statements;\n            }\n            \n            if (className === 'OpenQuestion') {\n                const isMultilines = questionEl.querySelector('textarea') !== null;\n                questionData.isMultilines = isMultilines;\n            }\n            \n            if (className === 'RatingQuestion') {\n                const starCount = questionEl.querySelectorAll('span.option').length;\n                questionData.starCount = starCount;\n            }\n            \n            questions.push(questionData);\n        });\n        \n        const surveyData = {\n            title: this.title,\n            questions: questions\n        };\n        \n        localStorage.setItem('data', JSON.stringify(surveyData));\n    }\n}",
    "common/SurveyPreview.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\nimport { OpenQuestion } from './OpenQuestion.js';\nimport { RatingQuestion } from './RatingQuestion.js';\nimport { RankingQuestion } from './RankingQuestion.js';\nimport { NpsQuestion } from './NpsQuestion.js';\nimport { LikertQuestion } from './LikertQuestion.js';\n\nexport class SurveyPreview {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.loadSurveyData();\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.form.lastElementChild);\n    }\n    \n    loadSurveyData() {\n        const data = localStorage.getItem('data');\n        if (data) {\n            const surveyData = JSON.parse(data);\n            \n            surveyData.questions.forEach(questionData => {\n                let question;\n                if (questionData.className === 'SingleSelectionQuestion') {\n                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'MultiSelectionQuestion') {\n                    question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'OpenQuestion') {\n                    question = new OpenQuestion(questionData.title, questionData.name, true, questionData.isMultilines || false);\n                } else if (questionData.className === 'RatingQuestion') {\n                    question = new RatingQuestion(questionData.title, questionData.name, true, questionData.starCount || 5);\n                } else if (questionData.className === 'RankingQuestion') {\n                    question = new RankingQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'NpsQuestion') {\n                    question = new NpsQuestion(questionData.title, questionData.name, true);\n                } else if (questionData.className === 'LikertQuestion') {\n                    question = new LikertQuestion(questionData.title, questionData.name, true, questionData.options || [], questionData.statements || []);\n                } else {\n                    question = new Question(questionData.title, questionData.name, true);\n                }\n                this.appendQuestion(question);\n            });\n        }\n    }\n}",
    "design.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\nconsole.log('Design page loaded');\n\nconst surveyDesign = new SurveyDesign('form', 'Survey Design');",
    "preview.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}\n\nbutton {\n    padding: 10px 20px;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 3px;\n    cursor: pointer;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "import { SurveyPreview } from './common/SurveyPreview.js';\n\nconsole.log('Preview page loaded');\n\nconst surveyPreview = new SurveyPreview('form', 'Survey Preview');"
  },
  "type": "normal",
  "task": "Add questions contents (class 'contents', file 'common/Contents.js' used by 'common/SurveyDesign.js' and 'common/SurveyPreview.js') panel fixed at the right side of the page. Contents can not cover any question content. Each contents item (class 'contents-item') has the text from the associated question's title. Click each contents item to scroll page to the associated question. Update contents after questions updated in the form. Insert after the target contents item when dragging the source one into the target one; Change the position of associated questions at the same time."
}
```
        
        
*Response (6300 outputTokens):*


```css
design.css
body {
    margin: 0;
    padding: 20px;
    font-family: Arial, sans-serif;
    padding-right: 220px;
}

form {
    max-width: 400px;
    margin: 0 auto;
    padding: 20px;
    border: 1px solid #ccc;
    border-radius: 5px;
}

.contents {
    position: fixed;
    top: 0;
    right: 0;
    width: 200px;
    height: 100vh;
    background-color: #f8f9fa;
    border-left: 1px solid #ccc;
    padding: 20px;
    overflow-y: auto;
    z-index: 1000;
}

.contents-item {
    padding: 10px;
    margin-bottom: 5px;
    background-color: white;
    border: 1px solid #ddd;
    border-radius: 3px;
    cursor: pointer;
    font-size: 14px;
    line-height: 1.2;
    word-wrap: break-word;
}

.contents-item:hover {
    background-color: #e9ecef;
}

.contents-item.dragging {
    opacity: 0.5;
}
```
  
  

```css
preview.css
body {
    margin: 0;
    padding: 20px;
    font-family: Arial, sans-serif;
    padding-right: 220px;
}

form {
    max-width: 400px;
    margin: 0 auto;
    padding: 20px;
    border: 1px solid #ccc;
    border-radius: 5px;
}

button {
    padding: 10px 20px;
    background-color: #007bff;
    color: white;
    border: none;
    border-radius: 3px;
    cursor: pointer;
}

button:hover {
    background-color: #0056b3;
}

.contents {
    position: fixed;
    top: 0;
    right: 0;
    width: 200px;
    height: 100vh;
    background-color: #f8f9fa;
    border-left: 1px solid #ccc;
    padding: 20px;
    overflow-y: auto;
    z-index: 1000;
}

.contents-item {
    padding: 10px;
    margin-bottom: 5px;
    background-color: white;
    border: 1px solid #ddd;
    border-radius: 3px;
    cursor: pointer;
    font-size: 14px;
    line-height: 1.2;
    word-wrap: break-word;
}

.contents-item:hover {
    background-color: #e9ecef;
}

.contents-item.dragging {
    opacity: 0.5;
}
```
  
  

```js
common/Contents.js
export class Contents {
    constructor(formSelector, preview = false) {
        this.formSelector = formSelector;
        this.preview = preview;
        this.form = document.querySelector(formSelector);
        
        this.contentsPanel = document.createElement('div');
        this.contentsPanel.className = 'contents';
        
        const title = document.createElement('h3');
        title.textContent = 'Contents';
        title.style.marginTop = '0';
        title.style.marginBottom = '15px';
        title.style.fontSize = '16px';
        title.style.color = '#333';
        
        this.contentsPanel.appendChild(title);
        
        document.body.appendChild(this.contentsPanel);
        
        this.updateContents();
        
        // Observe changes to the form
        this.observer = new MutationObserver(() => {
            this.updateContents();
        });
        
        this.observer.observe(this.form, {
            childList: true,
            subtree: true,
            attributes: false,
            attributeOldValue: false,
            characterData: true,
            characterDataOldValue: false
        });
    }
    
    updateContents() {
        // Clear existing contents items (keep the title)
        const title = this.contentsPanel.querySelector('h3');
        this.contentsPanel.innerHTML = '';
        this.contentsPanel.appendChild(title);
        
        const questions = this.form.querySelectorAll('.q');
        
        questions.forEach((question, index) => {
            const titleElement = question.querySelector('.q-title');
            if (titleElement) {
                const contentsItem = document.createElement('div');
                contentsItem.className = 'contents-item';
                contentsItem.textContent = titleElement.textContent;
                contentsItem.dataset.questionId = question.id;
                contentsItem.draggable = !this.preview;
                
                contentsItem.addEventListener('click', () => {
                    question.scrollIntoView({ behavior: 'smooth', block: 'start' });
                });
                
                if (!this.preview) {
                    contentsItem.addEventListener('dragstart', (e) => {
                        e.dataTransfer.setData('text/plain', question.id);
                        contentsItem.classList.add('dragging');
                    });
                    
                    contentsItem.addEventListener('dragend', () => {
                        contentsItem.classList.remove('dragging');
                    });
                    
                    contentsItem.addEventListener('dragover', (e) => {
                        e.preventDefault();
                    });
                    
                    contentsItem.addEventListener('drop', (e) => {
                        e.preventDefault();
                        const sourceQuestionId = e.dataTransfer.getData('text/plain');
                        const targetQuestionId = contentsItem.dataset.questionId;
                        
                        if (sourceQuestionId !== targetQuestionId) {
                            this.moveQuestion(sourceQuestionId, targetQuestionId);
                        }
                    });
                }
                
                this.contentsPanel.appendChild(contentsItem);
            }
        });
    }
    
    moveQuestion(sourceQuestionId, targetQuestionId) {
        const sourceQuestion = this.form.querySelector(`#${sourceQuestionId}`);
        const targetQuestion = this.form.querySelector(`#${targetQuestionId}`);
        
        if (sourceQuestion && targetQuestion) {
            // Insert source question after target question
            targetQuestion.parentNode.insertBefore(sourceQuestion, targetQuestion.nextSibling);
            
            // Update contents to reflect the new order
            this.updateContents();
        }
    }
    
    destroy() {
        if (this.observer) {
            this.observer.disconnect();
        }
        if (this.contentsPanel && this.contentsPanel.parentNode) {
            this.contentsPanel.parentNode.removeChild(this.contentsPanel);
        }
    }
}
```
  
  

```js
common/SurveyDesign.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';
import { OpenQuestion } from './OpenQuestion.js';
import { RatingQuestion } from './RatingQuestion.js';
import { RankingQuestion } from './RankingQuestion.js';
import { NpsQuestion } from './NpsQuestion.js';
import { LikertQuestion } from './LikertQuestion.js';
import { Contents } from './Contents.js';

export class SurveyDesign {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.addButton = document.createElement('button');
        this.addButton.textContent = 'Add Question';
        this.addButton.className = 'add-question';
        this.addButton.type = 'button';
        
        this.addButton.addEventListener('click', () => {
            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'question-' + Date.now();
            
            const question = new Question(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addSingleButton = document.createElement('button');
        this.addSingleButton.textContent = 'Add Single Selection';
        this.addSingleButton.className = 'add-single';
        this.addSingleButton.type = 'button';
        
        this.addSingleButton.addEventListener('click', () => {
            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Yes', 'No', 'Maybe'],
                ['Apple', 'Orange', 'Banana', 'Grape']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'single-' + Date.now();
            
            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addMultiButton = document.createElement('button');
        this.addMultiButton.textContent = 'Add Multi Selection';
        this.addMultiButton.className = 'add-multi';
        this.addMultiButton.type = 'button';
        
        this.addMultiButton.addEventListener('click', () => {
            const titles = ['Which colors do you like?', 'What sizes do you prefer?', 'How did you hear about us?', 'What features do you want?', 'Which topics interest you?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],
                ['Sports', 'Music', 'Movies', 'Books', 'Travel']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'multi-' + Date.now();
            
            const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addOpenButton = document.createElement('button');
        this.addOpenButton.textContent = 'Add Open Question';
        this.addOpenButton.className = 'add-open';
        this.addOpenButton.type = 'button';
        
        this.addOpenButton.addEventListener('click', () => {
            const titles = ['Tell us about yourself', 'What are your thoughts?', 'Describe your experience', 'Any additional comments?', 'What would you improve?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'open-' + Date.now();
            
            const question = new OpenQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addRatingButton = document.createElement('button');
        this.addRatingButton.textContent = 'Add Rating';
        this.addRatingButton.className = 'add-rating';
        this.addRatingButton.type = 'button';
        
        this.addRatingButton.addEventListener('click', () => {
            const titles = ['How would you rate our service?', 'Rate your experience', 'How satisfied are you?', 'Rate this product', 'Overall rating'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'rating-' + Date.now();
            
            const question = new RatingQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addRankingButton = document.createElement('button');
        this.addRankingButton.textContent = 'Add Ranking';
        this.addRankingButton.className = 'add-ranking';
        this.addRankingButton.type = 'button';
        
        this.addRankingButton.addEventListener('click', () => {
            const titles = ['Rank your preferences', 'Order by importance', 'Rank these options', 'Prioritize these items', 'Order from best to worst'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],
                ['Sports', 'Music', 'Movies', 'Books', 'Travel']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'ranking-' + Date.now();
            
            const question = new RankingQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addNpsButton = document.createElement('button');
        this.addNpsButton.textContent = 'Add NPS';
        this.addNpsButton.className = 'add-nps';
        this.addNpsButton.type = 'button';
        
        this.addNpsButton.addEventListener('click', () => {
            const titles = ['How likely are you to recommend us?', 'Would you recommend our service?', 'How likely are you to refer us to friends?', 'Recommend our product to others?', 'Rate likelihood to recommend'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'nps-' + Date.now();
            
            const question = new NpsQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addLikertButton = document.createElement('button');
        this.addLikertButton.textContent = 'Add Likert';
        this.addLikertButton.className = 'add-likert';
        this.addLikertButton.type = 'button';
        
        this.addLikertButton.addEventListener('click', () => {
            const titles = ['Rate the following statements', 'How much do you agree?', 'Please evaluate each item', 'Rate your agreement level', 'Assessment scale'];
            const allOptions = [
                ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'],
                ['Very Poor', 'Poor', 'Fair', 'Good', 'Excellent'],
                ['Never', 'Rarely', 'Sometimes', 'Often', 'Always'],
                ['Very Unsatisfied', 'Unsatisfied', 'Neutral', 'Satisfied', 'Very Satisfied'],
                ['Strongly Oppose', 'Oppose', 'Neutral', 'Support', 'Strongly Support']
            ];
            const allStatements = [
                ['I am satisfied with the service', 'The staff was helpful', 'The process was easy'],
                ['The quality meets expectations', 'The price is reasonable', 'I would recommend this'],
                ['Communication was clear', 'Response time was good', 'The result was satisfactory'],
                ['The interface is user-friendly', 'Features work as expected', 'Performance is reliable'],
                ['Training was comprehensive', 'Support was available', 'Documentation was helpful']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomStatementsSet = allStatements[Math.floor(Math.random() * allStatements.length)];
            const uniqueName = 'likert-' + Date.now();
            
            const question = new LikertQuestion(randomTitle, uniqueName, false, randomOptionsSet, randomStatementsSet);
            this.prependQuestion(question);
        });
        
        this.saveButton = document.createElement('button');
        this.saveButton.textContent = 'Save';
        this.saveButton.className = 'save';
        this.saveButton.type = 'button';
        
        this.saveButton.addEventListener('click', () => {
            this.saveSurveyData();
        });
        
        this.previewButton = document.createElement('button');
        this.previewButton.textContent = 'Preview';
        this.previewButton.className = 'preview';
        this.previewButton.type = 'button';
        
        this.previewButton.addEventListener('click', () => {
            this.saveSurveyData();
            window.open('preview.html', '_blank');
        });
        
        this.form.appendChild(this.addButton);
        this.form.appendChild(this.addSingleButton);
        this.form.appendChild(this.addMultiButton);
        this.form.appendChild(this.addOpenButton);
        this.form.appendChild(this.addRatingButton);
        this.form.appendChild(this.addRankingButton);
        this.form.appendChild(this.addNpsButton);
        this.form.appendChild(this.addLikertButton);
        this.form.appendChild(this.saveButton);
        this.form.appendChild(this.previewButton);
        
        this.contents = new Contents(formSelector, false);
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.addButton);
    }
    
    saveSurveyData() {
        const questions = [];
        const questionElements = this.form.querySelectorAll('.q');
        
        questionElements.forEach(questionEl => {
            const title = questionEl.querySelector('.q-title').textContent;
            const name = questionEl.id;
            let className = 'Question';
            
            if (questionEl.querySelector('.likert-table')) {
                className = 'LikertQuestion';
            } else if (questionEl.querySelector('.option')) {
                if (questionEl.querySelector('input[type="radio"]')) {
                    className = 'SingleSelectionQuestion';
                } else if (questionEl.querySelector('input[type="checkbox"]')) {
                    className = 'MultiSelectionQuestion';
                } else if (questionEl.querySelector('span.option') && questionEl.querySelector('.nps-scale')) {
                    className = 'NpsQuestion';
                } else if (questionEl.querySelector('span.option')) {
                    className = 'RatingQuestion';
                } else if (questionEl.querySelector('.option[draggable="true"]')) {
                    className = 'RankingQuestion';
                } else {
                    className = 'RankingQuestion';
                }
            } else if (questionEl.querySelector('input[type="text"], textarea')) {
                className = 'OpenQuestion';
            }
            
            const questionData = {
                className: className,
                title: title,
                name: name
            };
            
            if (className === 'SingleSelectionQuestion' || className === 'MultiSelectionQuestion' || className === 'RankingQuestion') {
                const options = [];
                const optionElements = questionEl.querySelectorAll('.option-text');
                optionElements.forEach(optionEl => {
                    options.push(optionEl.textContent);
                });
                questionData.options = options;
            }
            
            if (className === 'LikertQuestion') {
                const options = [];
                const optionElements = questionEl.querySelectorAll('th .option-text');
                optionElements.forEach(optionEl => {
                    options.push(optionEl.textContent);
                });
                questionData.options = options;
                
                const statements = [];
                const statementElements = questionEl.querySelectorAll('.statement-text');
                statementElements.forEach(statementEl => {
                    statements.push(statementEl.textContent);
                });
                questionData.statements = statements;
            }
            
            if (className === 'OpenQuestion') {
                const isMultilines = questionEl.querySelector('textarea') !== null;
                questionData.isMultilines = isMultilines;
            }
            
            if (className === 'RatingQuestion') {
                const starCount = questionEl.querySelectorAll('span.option').length;
                questionData.starCount = starCount;
            }
            
            questions.push(questionData);
        });
        
        const surveyData = {
            title: this.title,
            questions: questions
        };
        
        localStorage.setItem('data', JSON.stringify(surveyData));
    }
}
```
  
  

```js
common/SurveyPreview.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';
import { OpenQuestion } from './OpenQuestion.js';
import { RatingQuestion } from './RatingQuestion.js';
import { RankingQuestion } from './RankingQuestion.js';
import { NpsQuestion } from './NpsQuestion.js';
import { LikertQuestion } from './LikertQuestion.js';
import { Contents } from './Contents.js';

export class SurveyPreview {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.loadSurveyData();
        
        this.contents = new Contents(formSelector, true);
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.form.lastElementChild);
    }
    
    loadSurveyData() {
        const data = localStorage.getItem('data');
        if (data) {
            const surveyData = JSON.parse(data);
            
            surveyData.questions.forEach(questionData => {
                let question;
                if (questionData.className === 'SingleSelectionQuestion') {
                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'MultiSelectionQuestion') {
                    question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'OpenQuestion') {
                    question = new OpenQuestion(questionData.title, questionData.name, true, questionData.isMultilines || false);
                } else if (questionData.className === 'RatingQuestion') {
                    question = new RatingQuestion(questionData.title, questionData.name, true, questionData.starCount || 5);
                } else if (questionData.className === 'RankingQuestion') {
                    question = new RankingQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'NpsQuestion') {
                    question = new NpsQuestion(questionData.title, questionData.name, true);
                } else if (questionData.className === 'LikertQuestion') {
                    question = new LikertQuestion(questionData.title, questionData.name, true, questionData.options || [], questionData.statements || []);
                } else {
                    question = new Question(questionData.title, questionData.name, true);
                }
                this.appendQuestion(question);
            });
        }
    }
}
```
  
  





			  
			  

### task-15
				
#### 1st Attempt ❌
        
*Description:*
Add a config panel checkbox (class 'q-required') associated with Question.required (boolean, default false). Preview page form can not be submitted when any required question has no/empty value. Give priority to implement 'required' feature using each Question's form controls 'required' attribute. Implement 'required' feature for SingleSelectionQuestion, NpsQuestion, LikertQuestion, RatingQuestion.
        

*Screenshot:*
![screenshot-task-15-0](./task-15-1.png)

        
    
*Request (15056 inputTokens):*
        
```json
{
  "files": {
    "common/Contents.js": "export class Contents {\n    constructor(formSelector, preview = false) {\n        this.formSelector = formSelector;\n        this.preview = preview;\n        this.form = document.querySelector(formSelector);\n        \n        this.contentsPanel = document.createElement('div');\n        this.contentsPanel.className = 'contents';\n        \n        const title = document.createElement('h3');\n        title.textContent = 'Contents';\n        title.style.marginTop = '0';\n        title.style.marginBottom = '15px';\n        title.style.fontSize = '16px';\n        title.style.color = '#333';\n        \n        this.contentsPanel.appendChild(title);\n        \n        document.body.appendChild(this.contentsPanel);\n        \n        this.updateContents();\n        \n        // Observe changes to the form\n        this.observer = new MutationObserver(() => {\n            this.updateContents();\n        });\n        \n        this.observer.observe(this.form, {\n            childList: true,\n            subtree: true,\n            attributes: false,\n            attributeOldValue: false,\n            characterData: true,\n            characterDataOldValue: false\n        });\n    }\n    \n    updateContents() {\n        // Clear existing contents items (keep the title)\n        const title = this.contentsPanel.querySelector('h3');\n        this.contentsPanel.innerHTML = '';\n        this.contentsPanel.appendChild(title);\n        \n        const questions = this.form.querySelectorAll('.q');\n        \n        questions.forEach((question, index) => {\n            const titleElement = question.querySelector('.q-title');\n            if (titleElement) {\n                const contentsItem = document.createElement('div');\n                contentsItem.className = 'contents-item';\n                contentsItem.textContent = titleElement.textContent;\n                contentsItem.dataset.questionId = question.id;\n                contentsItem.draggable = !this.preview;\n                \n                contentsItem.addEventListener('click', () => {\n                    question.scrollIntoView({ behavior: 'smooth', block: 'start' });\n                });\n                \n                if (!this.preview) {\n                    contentsItem.addEventListener('dragstart', (e) => {\n                        e.dataTransfer.setData('text/plain', question.id);\n                        contentsItem.classList.add('dragging');\n                    });\n                    \n                    contentsItem.addEventListener('dragend', () => {\n                        contentsItem.classList.remove('dragging');\n                    });\n                    \n                    contentsItem.addEventListener('dragover', (e) => {\n                        e.preventDefault();\n                    });\n                    \n                    contentsItem.addEventListener('drop', (e) => {\n                        e.preventDefault();\n                        const sourceQuestionId = e.dataTransfer.getData('text/plain');\n                        const targetQuestionId = contentsItem.dataset.questionId;\n                        \n                        if (sourceQuestionId !== targetQuestionId) {\n                            this.moveQuestion(sourceQuestionId, targetQuestionId);\n                        }\n                    });\n                }\n                \n                this.contentsPanel.appendChild(contentsItem);\n            }\n        });\n    }\n    \n    moveQuestion(sourceQuestionId, targetQuestionId) {\n        const sourceQuestion = this.form.querySelector(`#${sourceQuestionId}`);\n        const targetQuestion = this.form.querySelector(`#${targetQuestionId}`);\n        \n        if (sourceQuestion && targetQuestion) {\n            // Insert source question after target question\n            targetQuestion.parentNode.insertBefore(sourceQuestion, targetQuestion.nextSibling);\n            \n            // Update contents to reflect the new order\n            this.updateContents();\n        }\n    }\n    \n    destroy() {\n        if (this.observer) {\n            this.observer.disconnect();\n        }\n        if (this.contentsPanel && this.contentsPanel.parentNode) {\n            this.contentsPanel.parentNode.removeChild(this.contentsPanel);\n        }\n    }\n}",
    "common/LikertQuestion.js": "import { Question } from './Question.js';\n\nexport class LikertQuestion extends Question {\n    constructor(title, name, preview = false, options = [], statements = []) {\n        super(title, name, preview);\n        this.options = options;\n        this.statements = statements;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const addStatementButton = document.createElement('button');\n            addStatementButton.className = 'add-statement';\n            addStatementButton.textContent = 'Add Statement';\n            addStatementButton.type = 'button';\n            addStatementButton.addEventListener('click', () => {\n                this.addStatement('New Statement');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n            config.insertBefore(addStatementButton, config.firstChild);\n        }\n        \n        this.renderTable();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderTable();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderTable();\n    }\n    \n    addStatement(text) {\n        this.statements.push(text);\n        this.renderTable();\n    }\n    \n    removeStatement(index) {\n        this.statements.splice(index, 1);\n        this.renderTable();\n    }\n    \n    renderTable() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        const table = document.createElement('table');\n        table.className = 'likert-table';\n        \n        // Create header row with options\n        const headerRow = document.createElement('tr');\n        const emptyCell = document.createElement('th');\n        headerRow.appendChild(emptyCell);\n        \n        this.options.forEach((option, index) => {\n            const headerCell = document.createElement('th');\n            headerCell.className = 'option';\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const addOptionButton = document.createElement('button');\n                addOptionButton.className = 'add-option';\n                addOptionButton.textContent = '+';\n                addOptionButton.type = 'button';\n                addOptionButton.addEventListener('click', () => {\n                    this.addOption('New Option');\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'X';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                headerCell.appendChild(optionText);\n                headerCell.appendChild(addOptionButton);\n                headerCell.appendChild(removeButton);\n            } else {\n                headerCell.appendChild(optionText);\n            }\n            \n            headerRow.appendChild(headerCell);\n        });\n        \n        table.appendChild(headerRow);\n        \n        // Create rows for statements\n        this.statements.forEach((statement, statementIndex) => {\n            const row = document.createElement('tr');\n            row.className = 'statement';\n            \n            const statementCell = document.createElement('td');\n            \n            const statementText = document.createElement('span');\n            statementText.className = 'statement-text';\n            statementText.textContent = statement;\n            \n            if (!this.preview) {\n                statementText.contentEditable = true;\n                statementText.addEventListener('blur', () => {\n                    this.statements[statementIndex] = statementText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-statement';\n                removeButton.textContent = 'X';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeStatement(statementIndex);\n                });\n                \n                statementCell.appendChild(statementText);\n                statementCell.appendChild(removeButton);\n            } else {\n                statementCell.appendChild(statementText);\n            }\n            \n            row.appendChild(statementCell);\n            \n            // Add radio buttons for each option\n            this.options.forEach((option, optionIndex) => {\n                const optionCell = document.createElement('td');\n                const radio = document.createElement('input');\n                radio.type = 'radio';\n                radio.name = `${this.name}_${statementIndex}`;\n                radio.value = optionIndex;\n                radio.id = `${this.name}_${statementIndex}_${optionIndex}`;\n                \n                optionCell.appendChild(radio);\n                row.appendChild(optionCell);\n            });\n            \n            table.appendChild(row);\n        });\n        \n        body.appendChild(table);\n    }\n}",
    "common/MultiSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.value = index;\n            checkbox.id = `${this.name}-${index}`;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(checkbox);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(checkbox);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n}",
    "common/NpsQuestion.js": "import { Question } from './Question.js';\n\nexport class NpsQuestion extends Question {\n    constructor(title, name, preview = false) {\n        super(title, name, preview);\n        \n        const body = this.root.querySelector('.q-body');\n        \n        this.renderNpsScale();\n    }\n    \n    renderNpsScale() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '';\n        body.appendChild(hiddenInput);\n        \n        const scaleContainer = document.createElement('div');\n        scaleContainer.className = 'nps-scale';\n        \n        for (let i = 0; i <= 10; i++) {\n            const scoreOption = document.createElement('span');\n            scoreOption.className = 'option';\n            scoreOption.textContent = i;\n            scoreOption.style.cursor = 'pointer';\n            scoreOption.style.fontSize = '16px';\n            scoreOption.style.color = '#333';\n            scoreOption.style.border = '1px solid #ccc';\n            scoreOption.style.padding = '10px';\n            scoreOption.style.marginRight = '5px';\n            scoreOption.style.display = 'inline-block';\n            scoreOption.style.textAlign = 'center';\n            scoreOption.style.minWidth = '30px';\n            scoreOption.dataset.score = i;\n            \n            scoreOption.addEventListener('click', () => {\n                hiddenInput.value = i.toString();\n                this.highlightScore(i);\n            });\n            \n            scaleContainer.appendChild(scoreOption);\n        }\n        \n        body.appendChild(scaleContainer);\n        \n        const labels = document.createElement('div');\n        labels.className = 'nps-labels';\n        labels.style.display = 'flex';\n        labels.style.justifyContent = 'space-between';\n        labels.style.marginTop = '10px';\n        \n        const notLikelyLabel = document.createElement('span');\n        notLikelyLabel.textContent = 'Not likely';\n        notLikelyLabel.style.fontSize = '12px';\n        notLikelyLabel.style.color = '#666';\n        \n        const veryLikelyLabel = document.createElement('span');\n        veryLikelyLabel.textContent = 'Very likely';\n        veryLikelyLabel.style.fontSize = '12px';\n        veryLikelyLabel.style.color = '#666';\n        \n        labels.appendChild(notLikelyLabel);\n        labels.appendChild(veryLikelyLabel);\n        \n        body.appendChild(labels);\n    }\n    \n    highlightScore(selectedScore) {\n        const scoreOptions = this.root.querySelectorAll('.option');\n        scoreOptions.forEach((option, index) => {\n            if (index === selectedScore) {\n                option.style.backgroundColor = '#007bff';\n                option.style.color = 'white';\n                option.style.borderColor = '#007bff';\n            } else {\n                option.style.backgroundColor = 'white';\n                option.style.color = '#333';\n                option.style.borderColor = '#ccc';\n            }\n        });\n    }\n}",
    "common/OpenQuestion.js": "import { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n    constructor(title, name, preview = false, isMultilines = false) {\n        super(title, name, preview);\n        this.isMultilines = isMultilines;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        const input = document.createElement(this.isMultilines ? 'textarea' : 'input');\n        if (!this.isMultilines) {\n            input.type = 'text';\n        }\n        input.name = this.name;\n        input.id = this.name;\n        \n        // Add event listeners to prevent line breaks in single-line mode\n        if (!this.isMultilines) {\n            input.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                }\n            });\n            \n            input.addEventListener('paste', (e) => {\n                e.preventDefault();\n                const paste = (e.clipboardData || window.clipboardData).getData('text');\n                const cleanedPaste = paste.replace(/\\r?\\n|\\r/g, '');\n                const start = input.selectionStart;\n                const end = input.selectionEnd;\n                const currentValue = input.value;\n                input.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);\n                input.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);\n            });\n        }\n        \n        body.appendChild(input);\n        \n        if (!preview) {\n            const config = this.root.querySelector('.q-config');\n            \n            const checkboxLabel = document.createElement('label');\n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.className = 'q-multilines';\n            checkbox.checked = this.isMultilines;\n            checkbox.addEventListener('change', () => {\n                this.isMultilines = checkbox.checked;\n                this.updateInputType();\n            });\n            \n            checkboxLabel.appendChild(checkbox);\n            checkboxLabel.appendChild(document.createTextNode(' Multilines'));\n            \n            config.insertBefore(checkboxLabel, config.firstChild);\n        }\n    }\n    \n    updateInputType() {\n        const body = this.root.querySelector('.q-body');\n        const oldInput = body.querySelector('input, textarea');\n        const value = oldInput.value;\n        \n        const newInput = document.createElement(this.isMultilines ? 'textarea' : 'input');\n        if (!this.isMultilines) {\n            newInput.type = 'text';\n        }\n        newInput.name = this.name;\n        newInput.id = this.name;\n        \n        // Clean value if switching to single-line mode\n        if (!this.isMultilines) {\n            newInput.value = value.replace(/\\r?\\n|\\r/g, '');\n            \n            // Add event listeners to prevent line breaks\n            newInput.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                }\n            });\n            \n            newInput.addEventListener('paste', (e) => {\n                e.preventDefault();\n                const paste = (e.clipboardData || window.clipboardData).getData('text');\n                const cleanedPaste = paste.replace(/\\r?\\n|\\r/g, '');\n                const start = newInput.selectionStart;\n                const end = newInput.selectionEnd;\n                const currentValue = newInput.value;\n                newInput.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);\n                newInput.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);\n            });\n        } else {\n            newInput.value = value;\n        }\n        \n        body.replaceChild(newInput, oldInput);\n    }\n}",
    "common/Question.js": "export class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n        \n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        \n        if (!preview) {\n            legend.contentEditable = true;\n        }\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        const config = document.createElement('div');\n        config.className = 'q-config';\n        if (preview) {\n            config.style.display = 'none';\n        }\n        \n        const removeButton = document.createElement('button');\n        removeButton.className = 'q-remove';\n        removeButton.textContent = 'Remove';\n        removeButton.type = 'button';\n        removeButton.addEventListener('click', () => {\n            this.root.remove();\n        });\n        \n        config.appendChild(removeButton);\n        \n        this.root.appendChild(legend);\n        this.root.appendChild(body);\n        this.root.appendChild(config);\n    }\n}",
    "common/RankingQuestion.js": "import { Question } from './Question.js';\n\nexport class RankingQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        this.currentOrder = [];\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        if (this.preview) {\n            this.currentOrder = this.options.map((_, i) => i);\n            \n            const hiddenInput = document.createElement('input');\n            hiddenInput.type = 'hidden';\n            hiddenInput.name = this.name;\n            hiddenInput.value = this.currentOrder.join(',');\n            body.appendChild(hiddenInput);\n        }\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            optionRow.draggable = this.preview;\n            optionRow.dataset.index = index;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                optionRow.appendChild(optionText);\n                optionRow.appendChild(removeButton);\n            } else {\n                optionRow.appendChild(optionText);\n                \n                optionRow.addEventListener('dragstart', (e) => {\n                    e.dataTransfer.setData('text/plain', index);\n                    optionRow.classList.add('dragging');\n                });\n                \n                optionRow.addEventListener('dragend', () => {\n                    optionRow.classList.remove('dragging');\n                });\n                \n                optionRow.addEventListener('dragover', (e) => {\n                    e.preventDefault();\n                });\n                \n                optionRow.addEventListener('drop', (e) => {\n                    e.preventDefault();\n                    const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));\n                    const targetIndex = parseInt(optionRow.dataset.index);\n                    \n                    if (sourceIndex !== targetIndex) {\n                        // Get the current order from the displayed elements\n                        const displayOrder = [];\n                        const displayedOptions = body.querySelectorAll('.option');\n                        displayedOptions.forEach(opt => {\n                            displayOrder.push(parseInt(opt.dataset.index));\n                        });\n                        \n                        // Find positions in the current display order\n                        const sourcePos = displayOrder.indexOf(sourceIndex);\n                        const targetPos = displayOrder.indexOf(targetIndex);\n                        \n                        // Remove source from current position\n                        displayOrder.splice(sourcePos, 1);\n                        \n                        // Insert source after target position\n                        const insertPos = sourcePos < targetPos ? targetPos : targetPos + 1;\n                        displayOrder.splice(insertPos, 0, sourceIndex);\n                        \n                        // Update currentOrder and re-render\n                        this.currentOrder = displayOrder;\n                        this.reorderOptions();\n                        this.updateHiddenInput();\n                    }\n                });\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n    \n    reorderOptions() {\n        if (!this.preview) return;\n        \n        const body = this.root.querySelector('.q-body');\n        const hiddenInput = body.querySelector('input[type=\"hidden\"]');\n        \n        // Clear body except hidden input\n        const optionElements = body.querySelectorAll('.option');\n        optionElements.forEach(el => el.remove());\n        \n        // Re-add options in new order\n        this.currentOrder.forEach(originalIndex => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            optionRow.draggable = true;\n            optionRow.dataset.index = originalIndex;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = this.options[originalIndex];\n            \n            optionRow.appendChild(optionText);\n            \n            optionRow.addEventListener('dragstart', (e) => {\n                e.dataTransfer.setData('text/plain', originalIndex);\n                optionRow.classList.add('dragging');\n            });\n            \n            optionRow.addEventListener('dragend', () => {\n                optionRow.classList.remove('dragging');\n            });\n            \n            optionRow.addEventListener('dragover', (e) => {\n                e.preventDefault();\n            });\n            \n            optionRow.addEventListener('drop', (e) => {\n                e.preventDefault();\n                const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));\n                const targetIndex = parseInt(optionRow.dataset.index);\n                \n                if (sourceIndex !== targetIndex) {\n                    // Get the current order from the displayed elements\n                    const displayOrder = [];\n                    const displayedOptions = body.querySelectorAll('.option');\n                    displayedOptions.forEach(opt => {\n                        displayOrder.push(parseInt(opt.dataset.index));\n                    });\n                    \n                    // Find positions in the current display order\n                    const sourcePos = displayOrder.indexOf(sourceIndex);\n                    const targetPos = displayOrder.indexOf(targetIndex);\n                    \n                    // Remove source from current position\n                    displayOrder.splice(sourcePos, 1);\n                    \n                    // Insert source after target position\n                    const insertPos = sourcePos < targetPos ? targetPos : targetPos + 1;\n                    displayOrder.splice(insertPos, 0, sourceIndex);\n                    \n                    // Update currentOrder and re-render\n                    this.currentOrder = displayOrder;\n                    this.reorderOptions();\n                    this.updateHiddenInput();\n                }\n            });\n            \n            body.appendChild(optionRow);\n        });\n    }\n    \n    updateHiddenInput() {\n        const hiddenInput = this.root.querySelector(`input[name=\"${this.name}\"]`);\n        if (hiddenInput) {\n            hiddenInput.value = this.currentOrder.join(',');\n        }\n    }\n}",
    "common/RatingQuestion.js": "import { Question } from './Question.js';\n\nexport class RatingQuestion extends Question {\n    constructor(title, name, preview = false, starCount = 5) {\n        super(title, name, preview);\n        this.starCount = starCount;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const config = this.root.querySelector('.q-config');\n            \n            const starCountInput = document.createElement('input');\n            starCountInput.type = 'number';\n            starCountInput.className = 'q-starCount';\n            starCountInput.value = this.starCount.toString();\n            starCountInput.min = '1';\n            starCountInput.max = '10';\n            starCountInput.addEventListener('change', () => {\n                this.starCount = parseInt(starCountInput.value) || 5;\n                this.renderStars();\n            });\n            \n            const starCountLabel = document.createElement('label');\n            starCountLabel.textContent = 'Star Count: ';\n            starCountLabel.appendChild(starCountInput);\n            \n            config.insertBefore(starCountLabel, config.firstChild);\n        }\n        \n        this.renderStars();\n    }\n    \n    renderStars() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '0';\n        body.appendChild(hiddenInput);\n        \n        for (let i = 1; i <= this.starCount; i++) {\n            const starOption = document.createElement('span');\n            starOption.className = 'option';\n            starOption.textContent = '★';\n            starOption.style.cursor = 'pointer';\n            starOption.style.fontSize = '24px';\n            starOption.style.color = '#ccc';\n            starOption.style.marginRight = '5px';\n            \n            starOption.addEventListener('click', () => {\n                const rating = i / this.starCount;\n                hiddenInput.value = rating.toString();\n                this.highlightStars(i);\n            });\n            \n            starOption.addEventListener('mouseenter', () => {\n                this.highlightStars(i);\n            });\n            \n            body.appendChild(starOption);\n        }\n        \n        body.addEventListener('mouseleave', () => {\n            const currentRating = parseFloat(hiddenInput.value);\n            const currentStars = Math.round(currentRating * this.starCount);\n            this.highlightStars(currentStars);\n        });\n    }\n    \n    highlightStars(count) {\n        const stars = this.root.querySelectorAll('.option');\n        stars.forEach((star, index) => {\n            if (index < count) {\n                star.style.color = '#ffd700';\n            } else {\n                star.style.color = '#ccc';\n            }\n        });\n    }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.value = index;\n            radio.id = `${this.name}-${index}`;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\nimport { OpenQuestion } from './OpenQuestion.js';\nimport { RatingQuestion } from './RatingQuestion.js';\nimport { RankingQuestion } from './RankingQuestion.js';\nimport { NpsQuestion } from './NpsQuestion.js';\nimport { LikertQuestion } from './LikertQuestion.js';\nimport { Contents } from './Contents.js';\n\nexport class SurveyDesign {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.addButton = document.createElement('button');\n        this.addButton.textContent = 'Add Question';\n        this.addButton.className = 'add-question';\n        this.addButton.type = 'button';\n        \n        this.addButton.addEventListener('click', () => {\n            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'question-' + Date.now();\n            \n            const question = new Question(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addSingleButton = document.createElement('button');\n        this.addSingleButton.textContent = 'Add Single Selection';\n        this.addSingleButton.className = 'add-single';\n        this.addSingleButton.type = 'button';\n        \n        this.addSingleButton.addEventListener('click', () => {\n            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Yes', 'No', 'Maybe'],\n                ['Apple', 'Orange', 'Banana', 'Grape']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'single-' + Date.now();\n            \n            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addMultiButton = document.createElement('button');\n        this.addMultiButton.textContent = 'Add Multi Selection';\n        this.addMultiButton.className = 'add-multi';\n        this.addMultiButton.type = 'button';\n        \n        this.addMultiButton.addEventListener('click', () => {\n            const titles = ['Which colors do you like?', 'What sizes do you prefer?', 'How did you hear about us?', 'What features do you want?', 'Which topics interest you?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],\n                ['Sports', 'Music', 'Movies', 'Books', 'Travel']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'multi-' + Date.now();\n            \n            const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addOpenButton = document.createElement('button');\n        this.addOpenButton.textContent = 'Add Open Question';\n        this.addOpenButton.className = 'add-open';\n        this.addOpenButton.type = 'button';\n        \n        this.addOpenButton.addEventListener('click', () => {\n            const titles = ['Tell us about yourself', 'What are your thoughts?', 'Describe your experience', 'Any additional comments?', 'What would you improve?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'open-' + Date.now();\n            \n            const question = new OpenQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addRatingButton = document.createElement('button');\n        this.addRatingButton.textContent = 'Add Rating';\n        this.addRatingButton.className = 'add-rating';\n        this.addRatingButton.type = 'button';\n        \n        this.addRatingButton.addEventListener('click', () => {\n            const titles = ['How would you rate our service?', 'Rate your experience', 'How satisfied are you?', 'Rate this product', 'Overall rating'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'rating-' + Date.now();\n            \n            const question = new RatingQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addRankingButton = document.createElement('button');\n        this.addRankingButton.textContent = 'Add Ranking';\n        this.addRankingButton.className = 'add-ranking';\n        this.addRankingButton.type = 'button';\n        \n        this.addRankingButton.addEventListener('click', () => {\n            const titles = ['Rank your preferences', 'Order by importance', 'Rank these options', 'Prioritize these items', 'Order from best to worst'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],\n                ['Sports', 'Music', 'Movies', 'Books', 'Travel']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'ranking-' + Date.now();\n            \n            const question = new RankingQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addNpsButton = document.createElement('button');\n        this.addNpsButton.textContent = 'Add NPS';\n        this.addNpsButton.className = 'add-nps';\n        this.addNpsButton.type = 'button';\n        \n        this.addNpsButton.addEventListener('click', () => {\n            const titles = ['How likely are you to recommend us?', 'Would you recommend our service?', 'How likely are you to refer us to friends?', 'Recommend our product to others?', 'Rate likelihood to recommend'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'nps-' + Date.now();\n            \n            const question = new NpsQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addLikertButton = document.createElement('button');\n        this.addLikertButton.textContent = 'Add Likert';\n        this.addLikertButton.className = 'add-likert';\n        this.addLikertButton.type = 'button';\n        \n        this.addLikertButton.addEventListener('click', () => {\n            const titles = ['Rate the following statements', 'How much do you agree?', 'Please evaluate each item', 'Rate your agreement level', 'Assessment scale'];\n            const allOptions = [\n                ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'],\n                ['Very Poor', 'Poor', 'Fair', 'Good', 'Excellent'],\n                ['Never', 'Rarely', 'Sometimes', 'Often', 'Always'],\n                ['Very Unsatisfied', 'Unsatisfied', 'Neutral', 'Satisfied', 'Very Satisfied'],\n                ['Strongly Oppose', 'Oppose', 'Neutral', 'Support', 'Strongly Support']\n            ];\n            const allStatements = [\n                ['I am satisfied with the service', 'The staff was helpful', 'The process was easy'],\n                ['The quality meets expectations', 'The price is reasonable', 'I would recommend this'],\n                ['Communication was clear', 'Response time was good', 'The result was satisfactory'],\n                ['The interface is user-friendly', 'Features work as expected', 'Performance is reliable'],\n                ['Training was comprehensive', 'Support was available', 'Documentation was helpful']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomStatementsSet = allStatements[Math.floor(Math.random() * allStatements.length)];\n            const uniqueName = 'likert-' + Date.now();\n            \n            const question = new LikertQuestion(randomTitle, uniqueName, false, randomOptionsSet, randomStatementsSet);\n            this.prependQuestion(question);\n        });\n        \n        this.saveButton = document.createElement('button');\n        this.saveButton.textContent = 'Save';\n        this.saveButton.className = 'save';\n        this.saveButton.type = 'button';\n        \n        this.saveButton.addEventListener('click', () => {\n            this.saveSurveyData();\n        });\n        \n        this.previewButton = document.createElement('button');\n        this.previewButton.textContent = 'Preview';\n        this.previewButton.className = 'preview';\n        this.previewButton.type = 'button';\n        \n        this.previewButton.addEventListener('click', () => {\n            this.saveSurveyData();\n            window.open('preview.html', '_blank');\n        });\n        \n        this.form.appendChild(this.addButton);\n        this.form.appendChild(this.addSingleButton);\n        this.form.appendChild(this.addMultiButton);\n        this.form.appendChild(this.addOpenButton);\n        this.form.appendChild(this.addRatingButton);\n        this.form.appendChild(this.addRankingButton);\n        this.form.appendChild(this.addNpsButton);\n        this.form.appendChild(this.addLikertButton);\n        this.form.appendChild(this.saveButton);\n        this.form.appendChild(this.previewButton);\n        \n        this.contents = new Contents(formSelector, false);\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.addButton);\n    }\n    \n    saveSurveyData() {\n        const questions = [];\n        const questionElements = this.form.querySelectorAll('.q');\n        \n        questionElements.forEach(questionEl => {\n            const title = questionEl.querySelector('.q-title').textContent;\n            const name = questionEl.id;\n            let className = 'Question';\n            \n            if (questionEl.querySelector('.likert-table')) {\n                className = 'LikertQuestion';\n            } else if (questionEl.querySelector('.option')) {\n                if (questionEl.querySelector('input[type=\"radio\"]')) {\n                    className = 'SingleSelectionQuestion';\n                } else if (questionEl.querySelector('input[type=\"checkbox\"]')) {\n                    className = 'MultiSelectionQuestion';\n                } else if (questionEl.querySelector('span.option') && questionEl.querySelector('.nps-scale')) {\n                    className = 'NpsQuestion';\n                } else if (questionEl.querySelector('span.option')) {\n                    className = 'RatingQuestion';\n                } else if (questionEl.querySelector('.option[draggable=\"true\"]')) {\n                    className = 'RankingQuestion';\n                } else {\n                    className = 'RankingQuestion';\n                }\n            } else if (questionEl.querySelector('input[type=\"text\"], textarea')) {\n                className = 'OpenQuestion';\n            }\n            \n            const questionData = {\n                className: className,\n                title: title,\n                name: name\n            };\n            \n            if (className === 'SingleSelectionQuestion' || className === 'MultiSelectionQuestion' || className === 'RankingQuestion') {\n                const options = [];\n                const optionElements = questionEl.querySelectorAll('.option-text');\n                optionElements.forEach(optionEl => {\n                    options.push(optionEl.textContent);\n                });\n                questionData.options = options;\n            }\n            \n            if (className === 'LikertQuestion') {\n                const options = [];\n                const optionElements = questionEl.querySelectorAll('th .option-text');\n                optionElements.forEach(optionEl => {\n                    options.push(optionEl.textContent);\n                });\n                questionData.options = options;\n                \n                const statements = [];\n                const statementElements = questionEl.querySelectorAll('.statement-text');\n                statementElements.forEach(statementEl => {\n                    statements.push(statementEl.textContent);\n                });\n                questionData.statements = statements;\n            }\n            \n            if (className === 'OpenQuestion') {\n                const isMultilines = questionEl.querySelector('textarea') !== null;\n                questionData.isMultilines = isMultilines;\n            }\n            \n            if (className === 'RatingQuestion') {\n                const starCount = questionEl.querySelectorAll('span.option').length;\n                questionData.starCount = starCount;\n            }\n            \n            questions.push(questionData);\n        });\n        \n        const surveyData = {\n            title: this.title,\n            questions: questions\n        };\n        \n        localStorage.setItem('data', JSON.stringify(surveyData));\n    }\n}",
    "common/SurveyPreview.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\nimport { OpenQuestion } from './OpenQuestion.js';\nimport { RatingQuestion } from './RatingQuestion.js';\nimport { RankingQuestion } from './RankingQuestion.js';\nimport { NpsQuestion } from './NpsQuestion.js';\nimport { LikertQuestion } from './LikertQuestion.js';\nimport { Contents } from './Contents.js';\n\nexport class SurveyPreview {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.loadSurveyData();\n        \n        this.contents = new Contents(formSelector, true);\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.form.lastElementChild);\n    }\n    \n    loadSurveyData() {\n        const data = localStorage.getItem('data');\n        if (data) {\n            const surveyData = JSON.parse(data);\n            \n            surveyData.questions.forEach(questionData => {\n                let question;\n                if (questionData.className === 'SingleSelectionQuestion') {\n                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'MultiSelectionQuestion') {\n                    question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'OpenQuestion') {\n                    question = new OpenQuestion(questionData.title, questionData.name, true, questionData.isMultilines || false);\n                } else if (questionData.className === 'RatingQuestion') {\n                    question = new RatingQuestion(questionData.title, questionData.name, true, questionData.starCount || 5);\n                } else if (questionData.className === 'RankingQuestion') {\n                    question = new RankingQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'NpsQuestion') {\n                    question = new NpsQuestion(questionData.title, questionData.name, true);\n                } else if (questionData.className === 'LikertQuestion') {\n                    question = new LikertQuestion(questionData.title, questionData.name, true, questionData.options || [], questionData.statements || []);\n                } else {\n                    question = new Question(questionData.title, questionData.name, true);\n                }\n                this.appendQuestion(question);\n            });\n        }\n    }\n}",
    "design.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n    padding-right: 220px;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}\n\n.contents {\n    position: fixed;\n    top: 0;\n    right: 0;\n    width: 200px;\n    height: 100vh;\n    background-color: #f8f9fa;\n    border-left: 1px solid #ccc;\n    padding: 20px;\n    overflow-y: auto;\n    z-index: 1000;\n}\n\n.contents-item {\n    padding: 10px;\n    margin-bottom: 5px;\n    background-color: white;\n    border: 1px solid #ddd;\n    border-radius: 3px;\n    cursor: pointer;\n    font-size: 14px;\n    line-height: 1.2;\n    word-wrap: break-word;\n}\n\n.contents-item:hover {\n    background-color: #e9ecef;\n}\n\n.contents-item.dragging {\n    opacity: 0.5;\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\nconsole.log('Design page loaded');\n\nconst surveyDesign = new SurveyDesign('form', 'Survey Design');",
    "preview.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n    padding-right: 220px;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}\n\nbutton {\n    padding: 10px 20px;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 3px;\n    cursor: pointer;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}\n\n.contents {\n    position: fixed;\n    top: 0;\n    right: 0;\n    width: 200px;\n    height: 100vh;\n    background-color: #f8f9fa;\n    border-left: 1px solid #ccc;\n    padding: 20px;\n    overflow-y: auto;\n    z-index: 1000;\n}\n\n.contents-item {\n    padding: 10px;\n    margin-bottom: 5px;\n    background-color: white;\n    border: 1px solid #ddd;\n    border-radius: 3px;\n    cursor: pointer;\n    font-size: 14px;\n    line-height: 1.2;\n    word-wrap: break-word;\n}\n\n.contents-item:hover {\n    background-color: #e9ecef;\n}\n\n.contents-item.dragging {\n    opacity: 0.5;\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "import { SurveyPreview } from './common/SurveyPreview.js';\n\nconsole.log('Preview page loaded');\n\nconst surveyPreview = new SurveyPreview('form', 'Survey Preview');"
  },
  "type": "normal",
  "task": "Add a config panel checkbox (class 'q-required') associated with Question.required (boolean, default false). Preview page form can not be submitted when any required question has no/empty value. Give priority to implement 'required' feature using each Question's form controls 'required' attribute. Implement 'required' feature for SingleSelectionQuestion, NpsQuestion, LikertQuestion, RatingQuestion."
}
```
        
        
*Response (9188 outputTokens):*


```js
common/Question.js
export class Question {
    constructor(title, name, preview = false) {
        this.title = title;
        this.name = name;
        this.preview = preview;
        this.required = false;
        
        this.root = document.createElement('fieldset');
        this.root.className = 'q';
        this.root.id = name;
        
        const legend = document.createElement('legend');
        legend.className = 'q-title';
        legend.textContent = title;
        
        if (!preview) {
            legend.contentEditable = true;
        }
        
        const body = document.createElement('div');
        body.className = 'q-body';
        
        const config = document.createElement('div');
        config.className = 'q-config';
        if (preview) {
            config.style.display = 'none';
        }
        
        const removeButton = document.createElement('button');
        removeButton.className = 'q-remove';
        removeButton.textContent = 'Remove';
        removeButton.type = 'button';
        removeButton.addEventListener('click', () => {
            this.root.remove();
        });
        
        config.appendChild(removeButton);
        
        if (!preview) {
            const requiredCheckboxLabel = document.createElement('label');
            const requiredCheckbox = document.createElement('input');
            requiredCheckbox.type = 'checkbox';
            requiredCheckbox.className = 'q-required';
            requiredCheckbox.checked = this.required;
            requiredCheckbox.addEventListener('change', () => {
                this.required = requiredCheckbox.checked;
                this.updateRequired();
            });
            
            requiredCheckboxLabel.appendChild(requiredCheckbox);
            requiredCheckboxLabel.appendChild(document.createTextNode(' Required'));
            
            config.insertBefore(requiredCheckboxLabel, config.firstChild);
        }
        
        this.root.appendChild(legend);
        this.root.appendChild(body);
        this.root.appendChild(config);
    }
    
    updateRequired() {
        // Override in subclasses to update required attribute on form controls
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
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const addOptionButton = document.createElement('button');
            addOptionButton.className = 'add-option';
            addOptionButton.textContent = 'Add Option';
            addOptionButton.type = 'button';
            addOptionButton.addEventListener('click', () => {
                this.addOption('New Option');
            });
            
            const config = this.root.querySelector('.q-config');
            config.insertBefore(addOptionButton, config.firstChild);
        }
        
        this.renderOptions();
    }
    
    addOption(text) {
        this.options.push(text);
        this.renderOptions();
    }
    
    removeOption(index) {
        this.options.splice(index, 1);
        this.renderOptions();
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
            radio.id = `${this.name}-${index}`;
            radio.required = this.required;
            
            const label = document.createElement('label');
            label.htmlFor = `${this.name}-${index}`;
            
            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = option;
            
            if (!this.preview) {
                optionText.contentEditable = true;
                optionText.addEventListener('blur', () => {
                    this.options[index] = optionText.textContent;
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-option';
                removeButton.textContent = 'Remove';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeOption(index);
                });
                
                label.appendChild(radio);
                label.appendChild(optionText);
                optionRow.appendChild(label);
                optionRow.appendChild(removeButton);
            } else {
                label.appendChild(radio);
                label.appendChild(optionText);
                optionRow.appendChild(label);
            }
            
            body.appendChild(optionRow);
        });
    }
    
    updateRequired() {
        const radios = this.root.querySelectorAll('input[type="radio"]');
        radios.forEach(radio => {
            radio.required = this.required;
        });
    }
}
```
  
  

```js
common/NpsQuestion.js
import { Question } from './Question.js';

export class NpsQuestion extends Question {
    constructor(title, name, preview = false) {
        super(title, name, preview);
        
        const body = this.root.querySelector('.q-body');
        
        this.renderNpsScale();
    }
    
    renderNpsScale() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';
        
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = this.name;
        hiddenInput.value = '';
        hiddenInput.required = this.required;
        body.appendChild(hiddenInput);
        
        const scaleContainer = document.createElement('div');
        scaleContainer.className = 'nps-scale';
        
        for (let i = 0; i <= 10; i++) {
            const scoreOption = document.createElement('span');
            scoreOption.className = 'option';
            scoreOption.textContent = i;
            scoreOption.style.cursor = 'pointer';
            scoreOption.style.fontSize = '16px';
            scoreOption.style.color = '#333';
            scoreOption.style.border = '1px solid #ccc';
            scoreOption.style.padding = '10px';
            scoreOption.style.marginRight = '5px';
            scoreOption.style.display = 'inline-block';
            scoreOption.style.textAlign = 'center';
            scoreOption.style.minWidth = '30px';
            scoreOption.dataset.score = i;
            
            scoreOption.addEventListener('click', () => {
                hiddenInput.value = i.toString();
                this.highlightScore(i);
            });
            
            scaleContainer.appendChild(scoreOption);
        }
        
        body.appendChild(scaleContainer);
        
        const labels = document.createElement('div');
        labels.className = 'nps-labels';
        labels.style.display = 'flex';
        labels.style.justifyContent = 'space-between';
        labels.style.marginTop = '10px';
        
        const notLikelyLabel = document.createElement('span');
        notLikelyLabel.textContent = 'Not likely';
        notLikelyLabel.style.fontSize = '12px';
        notLikelyLabel.style.color = '#666';
        
        const veryLikelyLabel = document.createElement('span');
        veryLikelyLabel.textContent = 'Very likely';
        veryLikelyLabel.style.fontSize = '12px';
        veryLikelyLabel.style.color = '#666';
        
        labels.appendChild(notLikelyLabel);
        labels.appendChild(veryLikelyLabel);
        
        body.appendChild(labels);
    }
    
    highlightScore(selectedScore) {
        const scoreOptions = this.root.querySelectorAll('.option');
        scoreOptions.forEach((option, index) => {
            if (index === selectedScore) {
                option.style.backgroundColor = '#007bff';
                option.style.color = 'white';
                option.style.borderColor = '#007bff';
            } else {
                option.style.backgroundColor = 'white';
                option.style.color = '#333';
                option.style.borderColor = '#ccc';
            }
        });
    }
    
    updateRequired() {
        const hiddenInput = this.root.querySelector('input[type="hidden"]');
        if (hiddenInput) {
            hiddenInput.required = this.required;
        }
    }
}
```
  
  

```js
common/LikertQuestion.js
import { Question } from './Question.js';

export class LikertQuestion extends Question {
    constructor(title, name, preview = false, options = [], statements = []) {
        super(title, name, preview);
        this.options = options;
        this.statements = statements;
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const addOptionButton = document.createElement('button');
            addOptionButton.className = 'add-option';
            addOptionButton.textContent = 'Add Option';
            addOptionButton.type = 'button';
            addOptionButton.addEventListener('click', () => {
                this.addOption('New Option');
            });
            
            const addStatementButton = document.createElement('button');
            addStatementButton.className = 'add-statement';
            addStatementButton.textContent = 'Add Statement';
            addStatementButton.type = 'button';
            addStatementButton.addEventListener('click', () => {
                this.addStatement('New Statement');
            });
            
            const config = this.root.querySelector('.q-config');
            config.insertBefore(addOptionButton, config.firstChild);
            config.insertBefore(addStatementButton, config.firstChild);
        }
        
        this.renderTable();
    }
    
    addOption(text) {
        this.options.push(text);
        this.renderTable();
    }
    
    removeOption(index) {
        this.options.splice(index, 1);
        this.renderTable();
    }
    
    addStatement(text) {
        this.statements.push(text);
        this.renderTable();
    }
    
    removeStatement(index) {
        this.statements.splice(index, 1);
        this.renderTable();
    }
    
    renderTable() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';
        
        const table = document.createElement('table');
        table.className = 'likert-table';
        
        // Create header row with options
        const headerRow = document.createElement('tr');
        const emptyCell = document.createElement('th');
        headerRow.appendChild(emptyCell);
        
        this.options.forEach((option, index) => {
            const headerCell = document.createElement('th');
            headerCell.className = 'option';
            
            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = option;
            
            if (!this.preview) {
                optionText.contentEditable = true;
                optionText.addEventListener('blur', () => {
                    this.options[index] = optionText.textContent;
                });
                
                const addOptionButton = document.createElement('button');
                addOptionButton.className = 'add-option';
                addOptionButton.textContent = '+';
                addOptionButton.type = 'button';
                addOptionButton.addEventListener('click', () => {
                    this.addOption('New Option');
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-option';
                removeButton.textContent = 'X';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeOption(index);
                });
                
                headerCell.appendChild(optionText);
                headerCell.appendChild(addOptionButton);
                headerCell.appendChild(removeButton);
            } else {
                headerCell.appendChild(optionText);
            }
            
            headerRow.appendChild(headerCell);
        });
        
        table.appendChild(headerRow);
        
        // Create rows for statements
        this.statements.forEach((statement, statementIndex) => {
            const row = document.createElement('tr');
            row.className = 'statement';
            
            const statementCell = document.createElement('td');
            
            const statementText = document.createElement('span');
            statementText.className = 'statement-text';
            statementText.textContent = statement;
            
            if (!this.preview) {
                statementText.contentEditable = true;
                statementText.addEventListener('blur', () => {
                    this.statements[statementIndex] = statementText.textContent;
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-statement';
                removeButton.textContent = 'X';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeStatement(statementIndex);
                });
                
                statementCell.appendChild(statementText);
                statementCell.appendChild(removeButton);
            } else {
                statementCell.appendChild(statementText);
            }
            
            row.appendChild(statementCell);
            
            // Add radio buttons for each option
            this.options.forEach((option, optionIndex) => {
                const optionCell = document.createElement('td');
                const radio = document.createElement('input');
                radio.type = 'radio';
                radio.name = `${this.name}_${statementIndex}`;
                radio.value = optionIndex;
                radio.id = `${this.name}_${statementIndex}_${optionIndex}`;
                radio.required = this.required;
                
                optionCell.appendChild(radio);
                row.appendChild(optionCell);
            });
            
            table.appendChild(row);
        });
        
        body.appendChild(table);
    }
    
    updateRequired() {
        const radios = this.root.querySelectorAll('input[type="radio"]');
        radios.forEach(radio => {
            radio.required = this.required;
        });
    }
}
```
  
  

```js
common/RatingQuestion.js
import { Question } from './Question.js';

export class RatingQuestion extends Question {
    constructor(title, name, preview = false, starCount = 5) {
        super(title, name, preview);
        this.starCount = starCount;
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const config = this.root.querySelector('.q-config');
            
            const starCountInput = document.createElement('input');
            starCountInput.type = 'number';
            starCountInput.className = 'q-starCount';
            starCountInput.value = this.starCount.toString();
            starCountInput.min = '1';
            starCountInput.max = '10';
            starCountInput.addEventListener('change', () => {
                this.starCount = parseInt(starCountInput.value) || 5;
                this.renderStars();
            });
            
            const starCountLabel = document.createElement('label');
            starCountLabel.textContent = 'Star Count: ';
            starCountLabel.appendChild(starCountInput);
            
            config.insertBefore(starCountLabel, config.firstChild);
        }
        
        this.renderStars();
    }
    
    renderStars() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';
        
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = this.name;
        hiddenInput.value = '0';
        hiddenInput.required = this.required;
        body.appendChild(hiddenInput);
        
        for (let i = 1; i <= this.starCount; i++) {
            const starOption = document.createElement('span');
            starOption.className = 'option';
            starOption.textContent = '★';
            starOption.style.cursor = 'pointer';
            starOption.style.fontSize = '24px';
            starOption.style.color = '#ccc';
            starOption.style.marginRight = '5px';
            
            starOption.addEventListener('click', () => {
                const rating = i / this.starCount;
                hiddenInput.value = rating.toString();
                this.highlightStars(i);
            });
            
            starOption.addEventListener('mouseenter', () => {
                this.highlightStars(i);
            });
            
            body.appendChild(starOption);
        }
        
        body.addEventListener('mouseleave', () => {
            const currentRating = parseFloat(hiddenInput.value);
            const currentStars = Math.round(currentRating * this.starCount);
            this.highlightStars(currentStars);
        });
    }
    
    highlightStars(count) {
        const stars = this.root.querySelectorAll('.option');
        stars.forEach((star, index) => {
            if (index < count) {
                star.style.color = '#ffd700';
            } else {
                star.style.color = '#ccc';
            }
        });
    }
    
    updateRequired() {
        const hiddenInput = this.root.querySelector('input[type="hidden"]');
        if (hiddenInput) {
            hiddenInput.required = this.required;
        }
    }
}
```
  
  

```js
common/SurveyDesign.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';
import { OpenQuestion } from './OpenQuestion.js';
import { RatingQuestion } from './RatingQuestion.js';
import { RankingQuestion } from './RankingQuestion.js';
import { NpsQuestion } from './NpsQuestion.js';
import { LikertQuestion } from './LikertQuestion.js';
import { Contents } from './Contents.js';

export class SurveyDesign {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.addButton = document.createElement('button');
        this.addButton.textContent = 'Add Question';
        this.addButton.className = 'add-question';
        this.addButton.type = 'button';
        
        this.addButton.addEventListener('click', () => {
            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'question-' + Date.now();
            
            const question = new Question(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addSingleButton = document.createElement('button');
        this.addSingleButton.textContent = 'Add Single Selection';
        this.addSingleButton.className = 'add-single';
        this.addSingleButton.type = 'button';
        
        this.addSingleButton.addEventListener('click', () => {
            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Yes', 'No', 'Maybe'],
                ['Apple', 'Orange', 'Banana', 'Grape']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'single-' + Date.now();
            
            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addMultiButton = document.createElement('button');
        this.addMultiButton.textContent = 'Add Multi Selection';
        this.addMultiButton.className = 'add-multi';
        this.addMultiButton.type = 'button';
        
        this.addMultiButton.addEventListener('click', () => {
            const titles = ['Which colors do you like?', 'What sizes do you prefer?', 'How did you hear about us?', 'What features do you want?', 'Which topics interest you?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],
                ['Sports', 'Music', 'Movies', 'Books', 'Travel']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'multi-' + Date.now();
            
            const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addOpenButton = document.createElement('button');
        this.addOpenButton.textContent = 'Add Open Question';
        this.addOpenButton.className = 'add-open';
        this.addOpenButton.type = 'button';
        
        this.addOpenButton.addEventListener('click', () => {
            const titles = ['Tell us about yourself', 'What are your thoughts?', 'Describe your experience', 'Any additional comments?', 'What would you improve?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'open-' + Date.now();
            
            const question = new OpenQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addRatingButton = document.createElement('button');
        this.addRatingButton.textContent = 'Add Rating';
        this.addRatingButton.className = 'add-rating';
        this.addRatingButton.type = 'button';
        
        this.addRatingButton.addEventListener('click', () => {
            const titles = ['How would you rate our service?', 'Rate your experience', 'How satisfied are you?', 'Rate this product', 'Overall rating'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'rating-' + Date.now();
            
            const question = new RatingQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addRankingButton = document.createElement('button');
        this.addRankingButton.textContent = 'Add Ranking';
        this.addRankingButton.className = 'add-ranking';
        this.addRankingButton.type = 'button';
        
        this.addRankingButton.addEventListener('click', () => {
            const titles = ['Rank your preferences', 'Order by importance', 'Rank these options', 'Prioritize these items', 'Order from best to worst'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],
                ['Sports', 'Music', 'Movies', 'Books', 'Travel']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'ranking-' + Date.now();
            
            const question = new RankingQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addNpsButton = document.createElement('button');
        this.addNpsButton.textContent = 'Add NPS';
        this.addNpsButton.className = 'add-nps';
        this.addNpsButton.type = 'button';
        
        this.addNpsButton.addEventListener('click', () => {
            const titles = ['How likely are you to recommend us?', 'Would you recommend our service?', 'How likely are you to refer us to friends?', 'Recommend our product to others?', 'Rate likelihood to recommend'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'nps-' + Date.now();
            
            const question = new NpsQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addLikertButton = document.createElement('button');
        this.addLikertButton.textContent = 'Add Likert';
        this.addLikertButton.className = 'add-likert';
        this.addLikertButton.type = 'button';
        
        this.addLikertButton.addEventListener('click', () => {
            const titles = ['Rate the following statements', 'How much do you agree?', 'Please evaluate each item', 'Rate your agreement level', 'Assessment scale'];
            const allOptions = [
                ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'],
                ['Very Poor', 'Poor', 'Fair', 'Good', 'Excellent'],
                ['Never', 'Rarely', 'Sometimes', 'Often', 'Always'],
                ['Very Unsatisfied', 'Unsatisfied', 'Neutral', 'Satisfied', 'Very Satisfied'],
                ['Strongly Oppose', 'Oppose', 'Neutral', 'Support', 'Strongly Support']
            ];
            const allStatements = [
                ['I am satisfied with the service', 'The staff was helpful', 'The process was easy'],
                ['The quality meets expectations', 'The price is reasonable', 'I would recommend this'],
                ['Communication was clear', 'Response time was good', 'The result was satisfactory'],
                ['The interface is user-friendly', 'Features work as expected', 'Performance is reliable'],
                ['Training was comprehensive', 'Support was available', 'Documentation was helpful']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomStatementsSet = allStatements[Math.floor(Math.random() * allStatements.length)];
            const uniqueName = 'likert-' + Date.now();
            
            const question = new LikertQuestion(randomTitle, uniqueName, false, randomOptionsSet, randomStatementsSet);
            this.prependQuestion(question);
        });
        
        this.saveButton = document.createElement('button');
        this.saveButton.textContent = 'Save';
        this.saveButton.className = 'save';
        this.saveButton.type = 'button';
        
        this.saveButton.addEventListener('click', () => {
            this.saveSurveyData();
        });
        
        this.previewButton = document.createElement('button');
        this.previewButton.textContent = 'Preview';
        this.previewButton.className = 'preview';
        this.previewButton.type = 'button';
        
        this.previewButton.addEventListener('click', () => {
            this.saveSurveyData();
            window.open('preview.html', '_blank');
        });
        
        this.form.appendChild(this.addButton);
        this.form.appendChild(this.addSingleButton);
        this.form.appendChild(this.addMultiButton);
        this.form.appendChild(this.addOpenButton);
        this.form.appendChild(this.addRatingButton);
        this.form.appendChild(this.addRankingButton);
        this.form.appendChild(this.addNpsButton);
        this.form.appendChild(this.addLikertButton);
        this.form.appendChild(this.saveButton);
        this.form.appendChild(this.previewButton);
        
        this.contents = new Contents(formSelector, false);
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.addButton);
    }
    
    saveSurveyData() {
        const questions = [];
        const questionElements = this.form.querySelectorAll('.q');
        
        questionElements.forEach(questionEl => {
            const title = questionEl.querySelector('.q-title').textContent;
            const name = questionEl.id;
            let className = 'Question';
            
            if (questionEl.querySelector('.likert-table')) {
                className = 'LikertQuestion';
            } else if (questionEl.querySelector('.option')) {
                if (questionEl.querySelector('input[type="radio"]')) {
                    className = 'SingleSelectionQuestion';
                } else if (questionEl.querySelector('input[type="checkbox"]')) {
                    className = 'MultiSelectionQuestion';
                } else if (questionEl.querySelector('span.option') && questionEl.querySelector('.nps-scale')) {
                    className = 'NpsQuestion';
                } else if (questionEl.querySelector('span.option')) {
                    className = 'RatingQuestion';
                } else if (questionEl.querySelector('.option[draggable="true"]')) {
                    className = 'RankingQuestion';
                } else {
                    className = 'RankingQuestion';
                }
            } else if (questionEl.querySelector('input[type="text"], textarea')) {
                className = 'OpenQuestion';
            }
            
            const questionData = {
                className: className,
                title: title,
                name: name
            };
            
            const requiredCheckbox = questionEl.querySelector('.q-required');
            if (requiredCheckbox) {
                questionData.required = requiredCheckbox.checked;
            } else {
                questionData.required = false;
            }
            
            if (className === 'SingleSelectionQuestion' || className === 'MultiSelectionQuestion' || className === 'RankingQuestion') {
                const options = [];
                const optionElements = questionEl.querySelectorAll('.option-text');
                optionElements.forEach(optionEl => {
                    options.push(optionEl.textContent);
                });
                questionData.options = options;
            }
            
            if (className === 'LikertQuestion') {
                const options = [];
                const optionElements = questionEl.querySelectorAll('th .option-text');
                optionElements.forEach(optionEl => {
                    options.push(optionEl.textContent);
                });
                questionData.options = options;
                
                const statements = [];
                const statementElements = questionEl.querySelectorAll('.statement-text');
                statementElements.forEach(statementEl => {
                    statements.push(statementEl.textContent);
                });
                questionData.statements = statements;
            }
            
            if (className === 'OpenQuestion') {
                const isMultilines = questionEl.querySelector('textarea') !== null;
                questionData.isMultilines = isMultilines;
            }
            
            if (className === 'RatingQuestion') {
                const starCount = questionEl.querySelectorAll('span.option').length;
                questionData.starCount = starCount;
            }
            
            questions.push(questionData);
        });
        
        const surveyData = {
            title: this.title,
            questions: questions
        };
        
        localStorage.setItem('data', JSON.stringify(surveyData));
    }
}
```
  
  

```js
common/SurveyPreview.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';
import { OpenQuestion } from './OpenQuestion.js';
import { RatingQuestion } from './RatingQuestion.js';
import { RankingQuestion } from './RankingQuestion.js';
import { NpsQuestion } from './NpsQuestion.js';
import { LikertQuestion } from './LikertQuestion.js';
import { Contents } from './Contents.js';

export class SurveyPreview {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.loadSurveyData();
        
        this.contents = new Contents(formSelector, true);
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.form.lastElementChild);
    }
    
    loadSurveyData() {
        const data = localStorage.getItem('data');
        if (data) {
            const surveyData = JSON.parse(data);
            
            surveyData.questions.forEach(questionData => {
                let question;
                if (questionData.className === 'SingleSelectionQuestion') {
                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'MultiSelectionQuestion') {
                    question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'OpenQuestion') {
                    question = new OpenQuestion(questionData.title, questionData.name, true, questionData.isMultilines || false);
                } else if (questionData.className === 'RatingQuestion') {
                    question = new RatingQuestion(questionData.title, questionData.name, true, questionData.starCount || 5);
                } else if (questionData.className === 'RankingQuestion') {
                    question = new RankingQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'NpsQuestion') {
                    question = new NpsQuestion(questionData.title, questionData.name, true);
                } else if (questionData.className === 'LikertQuestion') {
                    question = new LikertQuestion(questionData.title, questionData.name, true, questionData.options || [], questionData.statements || []);
                } else {
                    question = new Question(questionData.title, questionData.name, true);
                }
                
                if (questionData.required) {
                    question.required = questionData.required;
                    question.updateRequired();
                }
                
                this.appendQuestion(question);
            });
        }
    }
}
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/survey@0.0.1 test
> npx @web-bench/test-util 15
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec test/task-11.spec test/task-12.spec test/task-13.spec test/task-14.spec test/task-15.spec 
Running 63 tests using 6 workers
  1) [chromium] › test/task-10.spec.js:39:1 › RankingQuestion preview submit ───────────────────────
    Error: expect(received).toBe(expected) // Object.is equality
    Expected: "1,0,2"
    Received: null
      47 |
      48 |   await interceptNetworkAndAbort(previewPage, async (searchParams) => {
    > 49 |     await expect(searchParams.get(name)).toBe('1,0,2')
         |                                          ^
      50 |   })
      51 |   
      52 |   const item1 = previewPage.locator('.option').nth(0)
        at tests (./task-10.spec.js:49:42)
        at ./util/index.js:25:11
    Error Context: test-results/task-10-RankingQuestion-preview-submit-chromium/error-context.md
  2) [chromium] › test/task-15.spec.js:91:1 › nps validate ─────────────────────────────────────────
    Error: expect(received).toBe(expected) // Object.is equality
    Expected: "10"
    Received: null
       99 |
      100 |   await interceptNetworkAndAbort(previewPage, async (searchParams) => {
    > 101 |     await expect(searchParams.get(name)).toBe('10')
          |                                          ^
      102 |   })
      103 |   await submit(previewPage)
      104 |   await expect(previewPage.locator('input[type="radio"]:invalid')).toHaveCount(11)
        at tests (./task-15.spec.js:101:42)
        at ./util/index.js:25:11
    Error: expect.toHaveCount: Target page, context or browser has been closed
      102 |   })
      103 |   await submit(previewPage)
    > 104 |   await expect(previewPage.locator('input[type="radio"]:invalid')).toHaveCount(11)
          |                                                                    ^
      105 |
      106 |   await previewPage.locator('.option').first().check()
      107 |   await previewPage.locator('.option').last().check()
        at ./task-15.spec.js:104:68
    Error Context: test-results/task-15-nps-validate-chromium/error-context.md
  3) [chromium] › test/task-15.spec.js:120:1 › rating validate ─────────────────────────────────────
    Error: expect(received).toBe(expected) // Object.is equality
    Expected: "1"
    Received: null
      128 |
      129 |   await interceptNetworkAndAbort(previewPage, async (searchParams) => {
    > 130 |     await expect(searchParams.get(name)).toBe('1')
          |                                          ^
      131 |   })
      132 |   await submit(previewPage)
      133 |   await expect(previewPage.locator('input[type="radio"]:invalid')).toHaveCount(5)
        at tests (./task-15.spec.js:130:42)
        at ./util/index.js:25:11
    Error: expect.toHaveCount: Target page, context or browser has been closed
      131 |   })
      132 |   await submit(previewPage)
    > 133 |   await expect(previewPage.locator('input[type="radio"]:invalid')).toHaveCount(5)
          |                                                                    ^
      134 |
      135 |   await previewPage.locator('.option').first().click()
      136 |   await previewPage.locator('.option').last().click()
        at ./task-15.spec.js:133:68
    Error Context: test-results/task-15-rating-validate-chromium/error-context.md
  4) [chromium] › test/task-11.spec.js:24:1 › NpsQuestion design to preview ────────────────────────
    Error: expect(locator).toHaveCount(expected) failed
    Locator:  locator('.option')
    Expected: 11
    Received: 0
    Timeout:  5000ms
    Call log:
      - Expect "toHaveCount" with timeout 5000ms
      - waiting for locator('.option')
        9 × locator resolved to 0 elements
          - unexpected value "0"
      34 |
      35 |   await expect(previewPage.locator('.q-title')).toHaveText(title)
    > 36 |   await expect(previewPage.locator('.option')).toHaveCount(11)
         |                                                ^
      37 | })
      38 |
      39 | test('NpsQuestion preview submit', async ({ page: designPage, context }) => {
        at ./task-11.spec.js:36:48
    Error Context: test-results/task-11-NpsQuestion-design-to-preview-chromium/error-context.md
  5) [chromium] › test/task-15.spec.js:83:1 › nps change required ──────────────────────────────────
    Error: expect(locator).toHaveCount(expected) failed
    Locator:  locator('input[type="radio"]:required')
    Expected: 11
    Received: 0
    Timeout:  5000ms
    Call log:
      - Expect "toHaveCount" with timeout 5000ms
      - waiting for locator('input[type="radio"]:required')
        9 × locator resolved to 0 elements
          - unexpected value "0"
      86 |
      87 |   await designPage.locator('.q-required').check()
    > 88 |   await expect(designPage.locator('input[type="radio"]:required')).toHaveCount(11)
         |                                                                    ^
      89 | })
      90 |
      91 | test('nps validate', async ({ page: designPage, context }) => {
        at ./task-15.spec.js:88:68
    Error Context: test-results/task-15-nps-change-required-chromium/error-context.md
  6) [chromium] › test/task-15.spec.js:112:1 › rating change required ──────────────────────────────
    Error: expect(locator).toHaveCount(expected) failed
    Locator:  locator('input[type="radio"]:required')
    Expected: 5
    Received: 0
    Timeout:  5000ms
    Call log:
      - Expect "toHaveCount" with timeout 5000ms
      - waiting for locator('input[type="radio"]:required')
        9 × locator resolved to 0 elements
          - unexpected value "0"
      115 |
      116 |   await designPage.locator('.q-required').check()
    > 117 |   await expect(designPage.locator('input[type="radio"]:required')).toHaveCount(5)
          |                                                                    ^
      118 | })
      119 |
      120 | test('rating validate', async ({ page: designPage, context }) => {
        at ./task-15.spec.js:117:68
    Error Context: test-results/task-15-rating-change-required-chromium/error-context.md
  7) [chromium] › test/task-11.spec.js:39:1 › NpsQuestion preview submit ───────────────────────────
    Test timeout of 30000ms exceeded.
    Error: locator.click: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for locator('.option').first()
      49 |     await expect(searchParams.get(name)).toBe('10')
      50 |   })
    > 51 |   await previewPage.locator('.option').nth(0).click()
         |                                               ^
      52 |   await previewPage.locator('.option').nth(10).click()
      53 |   await submit(previewPage)
      54 | })
        at ./task-11.spec.js:51:47
    Error Context: test-results/task-11-NpsQuestion-preview-submit-chromium/error-context.md
  8) [chromium] › test/task-13.spec.js:20:1 › LikertQuestion edit statements, design to preview ────
    Test timeout of 30000ms exceeded.
    Error: locator.hover: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for locator('.statement').nth(1)
        - locator resolved to <tr class="statement">…</tr>
      - attempting hover action
        2 × waiting for element to be visible and stable
          - element is visible and stable
          - scrolling into view if needed
          - done scrolling
          - <table class="likert-table">…</table> intercepts pointer events
        - retrying hover action
        - waiting 20ms
        2 × waiting for element to be visible and stable
          - element is visible and stable
          - scrolling into view if needed
          - done scrolling
          - <table class="likert-table">…</table> intercepts pointer events
        - retrying hover action
          - waiting 100ms
        57 × waiting for element to be visible and stable
           - element is visible and stable
           - scrolling into view if needed
           - done scrolling
           - <table class="likert-table">…</table> intercepts pointer events
         - retrying hover action
           - waiting 500ms
        - waiting for element to be visible and stable
        - element is visible and stable
        - scrolling into view if needed
        - done scrolling
      23 |   await expect(designPage.locator('.statement-text')).toHaveCount(3)
      24 |   // remove statement
    > 25 |   await designPage.locator('.statement').nth(1).hover()
         |                                                 ^
      26 |   await designPage.locator('.statement').nth(1).locator('.remove-statement').click()
      27 |   await expect(designPage.locator('.statement-text')).toHaveCount(2)
      28 |   // add statement
        at ./task-13.spec.js:25:49
    Error Context: test-results/task-13-LikertQuestion-edit-statements-design-to-preview-chromium/error-context.md
  9) [chromium] › test/task-9.spec.js:39:1 › RatingQuestion preview submit ─────────────────────────
    Test timeout of 30000ms exceeded.
    Error: locator.click: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for locator('.option').nth(4)
      49 |     await expect(parseFloat(searchParams.get(name) ?? '0')).toBeCloseTo(0.6)
      50 |   })
    > 51 |   await previewPage.locator(`.option`).nth(4).click()
         |                                               ^
      52 |   await previewPage.locator(`.option`).nth(2).click()
      53 |   await submit(previewPage)
      54 | })
        at ./task-9.spec.js:51:47
    Error Context: test-results/task-9-RatingQuestion-preview-submit-chromium/error-context.md
  10) [chromium] › test/task-9.spec.js:56:1 › RatingQuestion edit design to preview ────────────────
    Test timeout of 30000ms exceeded.
    Error: locator.click: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for locator('.option').nth(2)
      73 |     await expect(parseFloat(searchParams.get(name) ?? '0')).toBeCloseTo(1)
      74 |   })
    > 75 |   await previewPage.locator(`.option`).nth(2).click()
         |                                               ^
      76 |   await previewPage.locator(`.option`).nth(9).click()
      77 |   await submit(previewPage)
      78 | })
        at ./task-9.spec.js:75:47
    Error Context: test-results/task-9-RatingQuestion-edit-design-to-preview-chromium/error-context.md
  10 failed
    [chromium] › test/task-10.spec.js:39:1 › RankingQuestion preview submit ────────────────────────
    [chromium] › test/task-11.spec.js:24:1 › NpsQuestion design to preview ─────────────────────────
    [chromium] › test/task-11.spec.js:39:1 › NpsQuestion preview submit ────────────────────────────
    [chromium] › test/task-13.spec.js:20:1 › LikertQuestion edit statements, design to preview ─────
    [chromium] › test/task-15.spec.js:83:1 › nps change required ───────────────────────────────────
    [chromium] › test/task-15.spec.js:91:1 › nps validate ──────────────────────────────────────────
    [chromium] › test/task-15.spec.js:112:1 › rating change required ───────────────────────────────
    [chromium] › test/task-15.spec.js:120:1 › rating validate ──────────────────────────────────────
    [chromium] › test/task-9.spec.js:39:1 › RatingQuestion preview submit ──────────────────────────
    [chromium] › test/task-9.spec.js:56:1 › RatingQuestion edit design to preview ──────────────────
  53 passed (37.1s)



#### 2nd Attempt ❌
        
*Description:*
Add a config panel checkbox (class 'q-required') associated with Question.required (boolean, default false). Preview page form can not be submitted when any required question has no/empty value. Give priority to implement 'required' feature using each Question's form controls 'required' attribute. Implement 'required' feature for SingleSelectionQuestion, NpsQuestion, LikertQuestion, RatingQuestion.
        

*Screenshot:*
![screenshot-task-15-1](./task-15-2.png)

        
    
*Request (19433 inputTokens):*
        
```json
{
  "files": {
    "common/Contents.js": "export class Contents {\n    constructor(formSelector, preview = false) {\n        this.formSelector = formSelector;\n        this.preview = preview;\n        this.form = document.querySelector(formSelector);\n        \n        this.contentsPanel = document.createElement('div');\n        this.contentsPanel.className = 'contents';\n        \n        const title = document.createElement('h3');\n        title.textContent = 'Contents';\n        title.style.marginTop = '0';\n        title.style.marginBottom = '15px';\n        title.style.fontSize = '16px';\n        title.style.color = '#333';\n        \n        this.contentsPanel.appendChild(title);\n        \n        document.body.appendChild(this.contentsPanel);\n        \n        this.updateContents();\n        \n        // Observe changes to the form\n        this.observer = new MutationObserver(() => {\n            this.updateContents();\n        });\n        \n        this.observer.observe(this.form, {\n            childList: true,\n            subtree: true,\n            attributes: false,\n            attributeOldValue: false,\n            characterData: true,\n            characterDataOldValue: false\n        });\n    }\n    \n    updateContents() {\n        // Clear existing contents items (keep the title)\n        const title = this.contentsPanel.querySelector('h3');\n        this.contentsPanel.innerHTML = '';\n        this.contentsPanel.appendChild(title);\n        \n        const questions = this.form.querySelectorAll('.q');\n        \n        questions.forEach((question, index) => {\n            const titleElement = question.querySelector('.q-title');\n            if (titleElement) {\n                const contentsItem = document.createElement('div');\n                contentsItem.className = 'contents-item';\n                contentsItem.textContent = titleElement.textContent;\n                contentsItem.dataset.questionId = question.id;\n                contentsItem.draggable = !this.preview;\n                \n                contentsItem.addEventListener('click', () => {\n                    question.scrollIntoView({ behavior: 'smooth', block: 'start' });\n                });\n                \n                if (!this.preview) {\n                    contentsItem.addEventListener('dragstart', (e) => {\n                        e.dataTransfer.setData('text/plain', question.id);\n                        contentsItem.classList.add('dragging');\n                    });\n                    \n                    contentsItem.addEventListener('dragend', () => {\n                        contentsItem.classList.remove('dragging');\n                    });\n                    \n                    contentsItem.addEventListener('dragover', (e) => {\n                        e.preventDefault();\n                    });\n                    \n                    contentsItem.addEventListener('drop', (e) => {\n                        e.preventDefault();\n                        const sourceQuestionId = e.dataTransfer.getData('text/plain');\n                        const targetQuestionId = contentsItem.dataset.questionId;\n                        \n                        if (sourceQuestionId !== targetQuestionId) {\n                            this.moveQuestion(sourceQuestionId, targetQuestionId);\n                        }\n                    });\n                }\n                \n                this.contentsPanel.appendChild(contentsItem);\n            }\n        });\n    }\n    \n    moveQuestion(sourceQuestionId, targetQuestionId) {\n        const sourceQuestion = this.form.querySelector(`#${sourceQuestionId}`);\n        const targetQuestion = this.form.querySelector(`#${targetQuestionId}`);\n        \n        if (sourceQuestion && targetQuestion) {\n            // Insert source question after target question\n            targetQuestion.parentNode.insertBefore(sourceQuestion, targetQuestion.nextSibling);\n            \n            // Update contents to reflect the new order\n            this.updateContents();\n        }\n    }\n    \n    destroy() {\n        if (this.observer) {\n            this.observer.disconnect();\n        }\n        if (this.contentsPanel && this.contentsPanel.parentNode) {\n            this.contentsPanel.parentNode.removeChild(this.contentsPanel);\n        }\n    }\n}",
    "common/LikertQuestion.js": "import { Question } from './Question.js';\n\nexport class LikertQuestion extends Question {\n    constructor(title, name, preview = false, options = [], statements = []) {\n        super(title, name, preview);\n        this.options = options;\n        this.statements = statements;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const addStatementButton = document.createElement('button');\n            addStatementButton.className = 'add-statement';\n            addStatementButton.textContent = 'Add Statement';\n            addStatementButton.type = 'button';\n            addStatementButton.addEventListener('click', () => {\n                this.addStatement('New Statement');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n            config.insertBefore(addStatementButton, config.firstChild);\n        }\n        \n        this.renderTable();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderTable();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderTable();\n    }\n    \n    addStatement(text) {\n        this.statements.push(text);\n        this.renderTable();\n    }\n    \n    removeStatement(index) {\n        this.statements.splice(index, 1);\n        this.renderTable();\n    }\n    \n    renderTable() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        const table = document.createElement('table');\n        table.className = 'likert-table';\n        \n        // Create header row with options\n        const headerRow = document.createElement('tr');\n        const emptyCell = document.createElement('th');\n        headerRow.appendChild(emptyCell);\n        \n        this.options.forEach((option, index) => {\n            const headerCell = document.createElement('th');\n            headerCell.className = 'option';\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const addOptionButton = document.createElement('button');\n                addOptionButton.className = 'add-option';\n                addOptionButton.textContent = '+';\n                addOptionButton.type = 'button';\n                addOptionButton.addEventListener('click', () => {\n                    this.addOption('New Option');\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'X';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                headerCell.appendChild(optionText);\n                headerCell.appendChild(addOptionButton);\n                headerCell.appendChild(removeButton);\n            } else {\n                headerCell.appendChild(optionText);\n            }\n            \n            headerRow.appendChild(headerCell);\n        });\n        \n        table.appendChild(headerRow);\n        \n        // Create rows for statements\n        this.statements.forEach((statement, statementIndex) => {\n            const row = document.createElement('tr');\n            row.className = 'statement';\n            \n            const statementCell = document.createElement('td');\n            \n            const statementText = document.createElement('span');\n            statementText.className = 'statement-text';\n            statementText.textContent = statement;\n            \n            if (!this.preview) {\n                statementText.contentEditable = true;\n                statementText.addEventListener('blur', () => {\n                    this.statements[statementIndex] = statementText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-statement';\n                removeButton.textContent = 'X';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeStatement(statementIndex);\n                });\n                \n                statementCell.appendChild(statementText);\n                statementCell.appendChild(removeButton);\n            } else {\n                statementCell.appendChild(statementText);\n            }\n            \n            row.appendChild(statementCell);\n            \n            // Add radio buttons for each option\n            this.options.forEach((option, optionIndex) => {\n                const optionCell = document.createElement('td');\n                const radio = document.createElement('input');\n                radio.type = 'radio';\n                radio.name = `${this.name}_${statementIndex}`;\n                radio.value = optionIndex;\n                radio.id = `${this.name}_${statementIndex}_${optionIndex}`;\n                radio.required = this.required;\n                \n                optionCell.appendChild(radio);\n                row.appendChild(optionCell);\n            });\n            \n            table.appendChild(row);\n        });\n        \n        body.appendChild(table);\n    }\n    \n    updateRequired() {\n        const radios = this.root.querySelectorAll('input[type=\"radio\"]');\n        radios.forEach(radio => {\n            radio.required = this.required;\n        });\n    }\n}",
    "common/MultiSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = this.name;\n            checkbox.value = index;\n            checkbox.id = `${this.name}-${index}`;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(checkbox);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(checkbox);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n}",
    "common/NpsQuestion.js": "import { Question } from './Question.js';\n\nexport class NpsQuestion extends Question {\n    constructor(title, name, preview = false) {\n        super(title, name, preview);\n        \n        const body = this.root.querySelector('.q-body');\n        \n        this.renderNpsScale();\n    }\n    \n    renderNpsScale() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '';\n        hiddenInput.required = this.required;\n        body.appendChild(hiddenInput);\n        \n        const scaleContainer = document.createElement('div');\n        scaleContainer.className = 'nps-scale';\n        \n        for (let i = 0; i <= 10; i++) {\n            const scoreOption = document.createElement('span');\n            scoreOption.className = 'option';\n            scoreOption.textContent = i;\n            scoreOption.style.cursor = 'pointer';\n            scoreOption.style.fontSize = '16px';\n            scoreOption.style.color = '#333';\n            scoreOption.style.border = '1px solid #ccc';\n            scoreOption.style.padding = '10px';\n            scoreOption.style.marginRight = '5px';\n            scoreOption.style.display = 'inline-block';\n            scoreOption.style.textAlign = 'center';\n            scoreOption.style.minWidth = '30px';\n            scoreOption.dataset.score = i;\n            \n            scoreOption.addEventListener('click', () => {\n                hiddenInput.value = i.toString();\n                this.highlightScore(i);\n            });\n            \n            scaleContainer.appendChild(scoreOption);\n        }\n        \n        body.appendChild(scaleContainer);\n        \n        const labels = document.createElement('div');\n        labels.className = 'nps-labels';\n        labels.style.display = 'flex';\n        labels.style.justifyContent = 'space-between';\n        labels.style.marginTop = '10px';\n        \n        const notLikelyLabel = document.createElement('span');\n        notLikelyLabel.textContent = 'Not likely';\n        notLikelyLabel.style.fontSize = '12px';\n        notLikelyLabel.style.color = '#666';\n        \n        const veryLikelyLabel = document.createElement('span');\n        veryLikelyLabel.textContent = 'Very likely';\n        veryLikelyLabel.style.fontSize = '12px';\n        veryLikelyLabel.style.color = '#666';\n        \n        labels.appendChild(notLikelyLabel);\n        labels.appendChild(veryLikelyLabel);\n        \n        body.appendChild(labels);\n    }\n    \n    highlightScore(selectedScore) {\n        const scoreOptions = this.root.querySelectorAll('.option');\n        scoreOptions.forEach((option, index) => {\n            if (index === selectedScore) {\n                option.style.backgroundColor = '#007bff';\n                option.style.color = 'white';\n                option.style.borderColor = '#007bff';\n            } else {\n                option.style.backgroundColor = 'white';\n                option.style.color = '#333';\n                option.style.borderColor = '#ccc';\n            }\n        });\n    }\n    \n    updateRequired() {\n        const hiddenInput = this.root.querySelector('input[type=\"hidden\"]');\n        if (hiddenInput) {\n            hiddenInput.required = this.required;\n        }\n    }\n}",
    "common/OpenQuestion.js": "import { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n    constructor(title, name, preview = false, isMultilines = false) {\n        super(title, name, preview);\n        this.isMultilines = isMultilines;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        const input = document.createElement(this.isMultilines ? 'textarea' : 'input');\n        if (!this.isMultilines) {\n            input.type = 'text';\n        }\n        input.name = this.name;\n        input.id = this.name;\n        \n        // Add event listeners to prevent line breaks in single-line mode\n        if (!this.isMultilines) {\n            input.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                }\n            });\n            \n            input.addEventListener('paste', (e) => {\n                e.preventDefault();\n                const paste = (e.clipboardData || window.clipboardData).getData('text');\n                const cleanedPaste = paste.replace(/\\r?\\n|\\r/g, '');\n                const start = input.selectionStart;\n                const end = input.selectionEnd;\n                const currentValue = input.value;\n                input.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);\n                input.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);\n            });\n        }\n        \n        body.appendChild(input);\n        \n        if (!preview) {\n            const config = this.root.querySelector('.q-config');\n            \n            const checkboxLabel = document.createElement('label');\n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.className = 'q-multilines';\n            checkbox.checked = this.isMultilines;\n            checkbox.addEventListener('change', () => {\n                this.isMultilines = checkbox.checked;\n                this.updateInputType();\n            });\n            \n            checkboxLabel.appendChild(checkbox);\n            checkboxLabel.appendChild(document.createTextNode(' Multilines'));\n            \n            config.insertBefore(checkboxLabel, config.firstChild);\n        }\n    }\n    \n    updateInputType() {\n        const body = this.root.querySelector('.q-body');\n        const oldInput = body.querySelector('input, textarea');\n        const value = oldInput.value;\n        \n        const newInput = document.createElement(this.isMultilines ? 'textarea' : 'input');\n        if (!this.isMultilines) {\n            newInput.type = 'text';\n        }\n        newInput.name = this.name;\n        newInput.id = this.name;\n        \n        // Clean value if switching to single-line mode\n        if (!this.isMultilines) {\n            newInput.value = value.replace(/\\r?\\n|\\r/g, '');\n            \n            // Add event listeners to prevent line breaks\n            newInput.addEventListener('keydown', (e) => {\n                if (e.key === 'Enter') {\n                    e.preventDefault();\n                }\n            });\n            \n            newInput.addEventListener('paste', (e) => {\n                e.preventDefault();\n                const paste = (e.clipboardData || window.clipboardData).getData('text');\n                const cleanedPaste = paste.replace(/\\r?\\n|\\r/g, '');\n                const start = newInput.selectionStart;\n                const end = newInput.selectionEnd;\n                const currentValue = newInput.value;\n                newInput.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);\n                newInput.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);\n            });\n        } else {\n            newInput.value = value;\n        }\n        \n        body.replaceChild(newInput, oldInput);\n    }\n}",
    "common/Question.js": "export class Question {\n    constructor(title, name, preview = false) {\n        this.title = title;\n        this.name = name;\n        this.preview = preview;\n        this.required = false;\n        \n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        \n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        \n        if (!preview) {\n            legend.contentEditable = true;\n        }\n        \n        const body = document.createElement('div');\n        body.className = 'q-body';\n        \n        const config = document.createElement('div');\n        config.className = 'q-config';\n        if (preview) {\n            config.style.display = 'none';\n        }\n        \n        const removeButton = document.createElement('button');\n        removeButton.className = 'q-remove';\n        removeButton.textContent = 'Remove';\n        removeButton.type = 'button';\n        removeButton.addEventListener('click', () => {\n            this.root.remove();\n        });\n        \n        config.appendChild(removeButton);\n        \n        if (!preview) {\n            const requiredCheckboxLabel = document.createElement('label');\n            const requiredCheckbox = document.createElement('input');\n            requiredCheckbox.type = 'checkbox';\n            requiredCheckbox.className = 'q-required';\n            requiredCheckbox.checked = this.required;\n            requiredCheckbox.addEventListener('change', () => {\n                this.required = requiredCheckbox.checked;\n                this.updateRequired();\n            });\n            \n            requiredCheckboxLabel.appendChild(requiredCheckbox);\n            requiredCheckboxLabel.appendChild(document.createTextNode(' Required'));\n            \n            config.insertBefore(requiredCheckboxLabel, config.firstChild);\n        }\n        \n        this.root.appendChild(legend);\n        this.root.appendChild(body);\n        this.root.appendChild(config);\n    }\n    \n    updateRequired() {\n        // Override in subclasses to update required attribute on form controls\n    }\n}",
    "common/RankingQuestion.js": "import { Question } from './Question.js';\n\nexport class RankingQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        this.currentOrder = [];\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        if (this.preview) {\n            this.currentOrder = this.options.map((_, i) => i);\n            \n            const hiddenInput = document.createElement('input');\n            hiddenInput.type = 'hidden';\n            hiddenInput.name = this.name;\n            hiddenInput.value = this.currentOrder.join(',');\n            body.appendChild(hiddenInput);\n        }\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            optionRow.draggable = this.preview;\n            optionRow.dataset.index = index;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                optionRow.appendChild(optionText);\n                optionRow.appendChild(removeButton);\n            } else {\n                optionRow.appendChild(optionText);\n                \n                optionRow.addEventListener('dragstart', (e) => {\n                    e.dataTransfer.setData('text/plain', index);\n                    optionRow.classList.add('dragging');\n                });\n                \n                optionRow.addEventListener('dragend', () => {\n                    optionRow.classList.remove('dragging');\n                });\n                \n                optionRow.addEventListener('dragover', (e) => {\n                    e.preventDefault();\n                });\n                \n                optionRow.addEventListener('drop', (e) => {\n                    e.preventDefault();\n                    const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));\n                    const targetIndex = parseInt(optionRow.dataset.index);\n                    \n                    if (sourceIndex !== targetIndex) {\n                        // Get the current order from the displayed elements\n                        const displayOrder = [];\n                        const displayedOptions = body.querySelectorAll('.option');\n                        displayedOptions.forEach(opt => {\n                            displayOrder.push(parseInt(opt.dataset.index));\n                        });\n                        \n                        // Find positions in the current display order\n                        const sourcePos = displayOrder.indexOf(sourceIndex);\n                        const targetPos = displayOrder.indexOf(targetIndex);\n                        \n                        // Remove source from current position\n                        displayOrder.splice(sourcePos, 1);\n                        \n                        // Insert source after target position\n                        const insertPos = sourcePos < targetPos ? targetPos : targetPos + 1;\n                        displayOrder.splice(insertPos, 0, sourceIndex);\n                        \n                        // Update currentOrder and re-render\n                        this.currentOrder = displayOrder;\n                        this.reorderOptions();\n                        this.updateHiddenInput();\n                    }\n                });\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n    \n    reorderOptions() {\n        if (!this.preview) return;\n        \n        const body = this.root.querySelector('.q-body');\n        const hiddenInput = body.querySelector('input[type=\"hidden\"]');\n        \n        // Clear body except hidden input\n        const optionElements = body.querySelectorAll('.option');\n        optionElements.forEach(el => el.remove());\n        \n        // Re-add options in new order\n        this.currentOrder.forEach(originalIndex => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            optionRow.draggable = true;\n            optionRow.dataset.index = originalIndex;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = this.options[originalIndex];\n            \n            optionRow.appendChild(optionText);\n            \n            optionRow.addEventListener('dragstart', (e) => {\n                e.dataTransfer.setData('text/plain', originalIndex);\n                optionRow.classList.add('dragging');\n            });\n            \n            optionRow.addEventListener('dragend', () => {\n                optionRow.classList.remove('dragging');\n            });\n            \n            optionRow.addEventListener('dragover', (e) => {\n                e.preventDefault();\n            });\n            \n            optionRow.addEventListener('drop', (e) => {\n                e.preventDefault();\n                const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));\n                const targetIndex = parseInt(optionRow.dataset.index);\n                \n                if (sourceIndex !== targetIndex) {\n                    // Get the current order from the displayed elements\n                    const displayOrder = [];\n                    const displayedOptions = body.querySelectorAll('.option');\n                    displayedOptions.forEach(opt => {\n                        displayOrder.push(parseInt(opt.dataset.index));\n                    });\n                    \n                    // Find positions in the current display order\n                    const sourcePos = displayOrder.indexOf(sourceIndex);\n                    const targetPos = displayOrder.indexOf(targetIndex);\n                    \n                    // Remove source from current position\n                    displayOrder.splice(sourcePos, 1);\n                    \n                    // Insert source after target position\n                    const insertPos = sourcePos < targetPos ? targetPos : targetPos + 1;\n                    displayOrder.splice(insertPos, 0, sourceIndex);\n                    \n                    // Update currentOrder and re-render\n                    this.currentOrder = displayOrder;\n                    this.reorderOptions();\n                    this.updateHiddenInput();\n                }\n            });\n            \n            body.appendChild(optionRow);\n        });\n    }\n    \n    updateHiddenInput() {\n        const hiddenInput = this.root.querySelector(`input[name=\"${this.name}\"]`);\n        if (hiddenInput) {\n            hiddenInput.value = this.currentOrder.join(',');\n        }\n    }\n}",
    "common/RatingQuestion.js": "import { Question } from './Question.js';\n\nexport class RatingQuestion extends Question {\n    constructor(title, name, preview = false, starCount = 5) {\n        super(title, name, preview);\n        this.starCount = starCount;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const config = this.root.querySelector('.q-config');\n            \n            const starCountInput = document.createElement('input');\n            starCountInput.type = 'number';\n            starCountInput.className = 'q-starCount';\n            starCountInput.value = this.starCount.toString();\n            starCountInput.min = '1';\n            starCountInput.max = '10';\n            starCountInput.addEventListener('change', () => {\n                this.starCount = parseInt(starCountInput.value) || 5;\n                this.renderStars();\n            });\n            \n            const starCountLabel = document.createElement('label');\n            starCountLabel.textContent = 'Star Count: ';\n            starCountLabel.appendChild(starCountInput);\n            \n            config.insertBefore(starCountLabel, config.firstChild);\n        }\n        \n        this.renderStars();\n    }\n    \n    renderStars() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = this.name;\n        hiddenInput.value = '0';\n        hiddenInput.required = this.required;\n        body.appendChild(hiddenInput);\n        \n        for (let i = 1; i <= this.starCount; i++) {\n            const starOption = document.createElement('span');\n            starOption.className = 'option';\n            starOption.textContent = '★';\n            starOption.style.cursor = 'pointer';\n            starOption.style.fontSize = '24px';\n            starOption.style.color = '#ccc';\n            starOption.style.marginRight = '5px';\n            \n            starOption.addEventListener('click', () => {\n                const rating = i / this.starCount;\n                hiddenInput.value = rating.toString();\n                this.highlightStars(i);\n            });\n            \n            starOption.addEventListener('mouseenter', () => {\n                this.highlightStars(i);\n            });\n            \n            body.appendChild(starOption);\n        }\n        \n        body.addEventListener('mouseleave', () => {\n            const currentRating = parseFloat(hiddenInput.value);\n            const currentStars = Math.round(currentRating * this.starCount);\n            this.highlightStars(currentStars);\n        });\n    }\n    \n    highlightStars(count) {\n        const stars = this.root.querySelectorAll('.option');\n        stars.forEach((star, index) => {\n            if (index < count) {\n                star.style.color = '#ffd700';\n            } else {\n                star.style.color = '#ccc';\n            }\n        });\n    }\n    \n    updateRequired() {\n        const hiddenInput = this.root.querySelector('input[type=\"hidden\"]');\n        if (hiddenInput) {\n            hiddenInput.required = this.required;\n        }\n    }\n}",
    "common/SingleSelectionQuestion.js": "import { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n    constructor(title, name, preview = false, options = []) {\n        super(title, name, preview);\n        this.options = options;\n        \n        const body = this.root.querySelector('.q-body');\n        \n        if (!preview) {\n            const addOptionButton = document.createElement('button');\n            addOptionButton.className = 'add-option';\n            addOptionButton.textContent = 'Add Option';\n            addOptionButton.type = 'button';\n            addOptionButton.addEventListener('click', () => {\n                this.addOption('New Option');\n            });\n            \n            const config = this.root.querySelector('.q-config');\n            config.insertBefore(addOptionButton, config.firstChild);\n        }\n        \n        this.renderOptions();\n    }\n    \n    addOption(text) {\n        this.options.push(text);\n        this.renderOptions();\n    }\n    \n    removeOption(index) {\n        this.options.splice(index, 1);\n        this.renderOptions();\n    }\n    \n    renderOptions() {\n        const body = this.root.querySelector('.q-body');\n        body.innerHTML = '';\n        \n        this.options.forEach((option, index) => {\n            const optionRow = document.createElement('div');\n            optionRow.className = 'option';\n            \n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = this.name;\n            radio.value = index;\n            radio.id = `${this.name}-${index}`;\n            radio.required = this.required;\n            \n            const label = document.createElement('label');\n            label.htmlFor = `${this.name}-${index}`;\n            \n            const optionText = document.createElement('span');\n            optionText.className = 'option-text';\n            optionText.textContent = option;\n            \n            if (!this.preview) {\n                optionText.contentEditable = true;\n                optionText.addEventListener('blur', () => {\n                    this.options[index] = optionText.textContent;\n                });\n                \n                const removeButton = document.createElement('button');\n                removeButton.className = 'remove-option';\n                removeButton.textContent = 'Remove';\n                removeButton.type = 'button';\n                removeButton.addEventListener('click', () => {\n                    this.removeOption(index);\n                });\n                \n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n                optionRow.appendChild(removeButton);\n            } else {\n                label.appendChild(radio);\n                label.appendChild(optionText);\n                optionRow.appendChild(label);\n            }\n            \n            body.appendChild(optionRow);\n        });\n    }\n    \n    updateRequired() {\n        const radios = this.root.querySelectorAll('input[type=\"radio\"]');\n        radios.forEach(radio => {\n            radio.required = this.required;\n        });\n    }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\nimport { OpenQuestion } from './OpenQuestion.js';\nimport { RatingQuestion } from './RatingQuestion.js';\nimport { RankingQuestion } from './RankingQuestion.js';\nimport { NpsQuestion } from './NpsQuestion.js';\nimport { LikertQuestion } from './LikertQuestion.js';\nimport { Contents } from './Contents.js';\n\nexport class SurveyDesign {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.addButton = document.createElement('button');\n        this.addButton.textContent = 'Add Question';\n        this.addButton.className = 'add-question';\n        this.addButton.type = 'button';\n        \n        this.addButton.addEventListener('click', () => {\n            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'question-' + Date.now();\n            \n            const question = new Question(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addSingleButton = document.createElement('button');\n        this.addSingleButton.textContent = 'Add Single Selection';\n        this.addSingleButton.className = 'add-single';\n        this.addSingleButton.type = 'button';\n        \n        this.addSingleButton.addEventListener('click', () => {\n            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Yes', 'No', 'Maybe'],\n                ['Apple', 'Orange', 'Banana', 'Grape']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'single-' + Date.now();\n            \n            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addMultiButton = document.createElement('button');\n        this.addMultiButton.textContent = 'Add Multi Selection';\n        this.addMultiButton.className = 'add-multi';\n        this.addMultiButton.type = 'button';\n        \n        this.addMultiButton.addEventListener('click', () => {\n            const titles = ['Which colors do you like?', 'What sizes do you prefer?', 'How did you hear about us?', 'What features do you want?', 'Which topics interest you?'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],\n                ['Sports', 'Music', 'Movies', 'Books', 'Travel']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'multi-' + Date.now();\n            \n            const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addOpenButton = document.createElement('button');\n        this.addOpenButton.textContent = 'Add Open Question';\n        this.addOpenButton.className = 'add-open';\n        this.addOpenButton.type = 'button';\n        \n        this.addOpenButton.addEventListener('click', () => {\n            const titles = ['Tell us about yourself', 'What are your thoughts?', 'Describe your experience', 'Any additional comments?', 'What would you improve?'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'open-' + Date.now();\n            \n            const question = new OpenQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addRatingButton = document.createElement('button');\n        this.addRatingButton.textContent = 'Add Rating';\n        this.addRatingButton.className = 'add-rating';\n        this.addRatingButton.type = 'button';\n        \n        this.addRatingButton.addEventListener('click', () => {\n            const titles = ['How would you rate our service?', 'Rate your experience', 'How satisfied are you?', 'Rate this product', 'Overall rating'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'rating-' + Date.now();\n            \n            const question = new RatingQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addRankingButton = document.createElement('button');\n        this.addRankingButton.textContent = 'Add Ranking';\n        this.addRankingButton.className = 'add-ranking';\n        this.addRankingButton.type = 'button';\n        \n        this.addRankingButton.addEventListener('click', () => {\n            const titles = ['Rank your preferences', 'Order by importance', 'Rank these options', 'Prioritize these items', 'Order from best to worst'];\n            const allOptions = [\n                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],\n                ['Small', 'Medium', 'Large', 'Extra Large'],\n                ['Option A', 'Option B', 'Option C', 'Option D'],\n                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],\n                ['Sports', 'Music', 'Movies', 'Books', 'Travel']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomOptions = randomOptionsSet.slice(0, 3);\n            const uniqueName = 'ranking-' + Date.now();\n            \n            const question = new RankingQuestion(randomTitle, uniqueName, false, randomOptions);\n            this.prependQuestion(question);\n        });\n        \n        this.addNpsButton = document.createElement('button');\n        this.addNpsButton.textContent = 'Add NPS';\n        this.addNpsButton.className = 'add-nps';\n        this.addNpsButton.type = 'button';\n        \n        this.addNpsButton.addEventListener('click', () => {\n            const titles = ['How likely are you to recommend us?', 'Would you recommend our service?', 'How likely are you to refer us to friends?', 'Recommend our product to others?', 'Rate likelihood to recommend'];\n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const uniqueName = 'nps-' + Date.now();\n            \n            const question = new NpsQuestion(randomTitle, uniqueName);\n            this.prependQuestion(question);\n        });\n        \n        this.addLikertButton = document.createElement('button');\n        this.addLikertButton.textContent = 'Add Likert';\n        this.addLikertButton.className = 'add-likert';\n        this.addLikertButton.type = 'button';\n        \n        this.addLikertButton.addEventListener('click', () => {\n            const titles = ['Rate the following statements', 'How much do you agree?', 'Please evaluate each item', 'Rate your agreement level', 'Assessment scale'];\n            const allOptions = [\n                ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'],\n                ['Very Poor', 'Poor', 'Fair', 'Good', 'Excellent'],\n                ['Never', 'Rarely', 'Sometimes', 'Often', 'Always'],\n                ['Very Unsatisfied', 'Unsatisfied', 'Neutral', 'Satisfied', 'Very Satisfied'],\n                ['Strongly Oppose', 'Oppose', 'Neutral', 'Support', 'Strongly Support']\n            ];\n            const allStatements = [\n                ['I am satisfied with the service', 'The staff was helpful', 'The process was easy'],\n                ['The quality meets expectations', 'The price is reasonable', 'I would recommend this'],\n                ['Communication was clear', 'Response time was good', 'The result was satisfactory'],\n                ['The interface is user-friendly', 'Features work as expected', 'Performance is reliable'],\n                ['Training was comprehensive', 'Support was available', 'Documentation was helpful']\n            ];\n            \n            const randomTitle = titles[Math.floor(Math.random() * titles.length)];\n            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];\n            const randomStatementsSet = allStatements[Math.floor(Math.random() * allStatements.length)];\n            const uniqueName = 'likert-' + Date.now();\n            \n            const question = new LikertQuestion(randomTitle, uniqueName, false, randomOptionsSet, randomStatementsSet);\n            this.prependQuestion(question);\n        });\n        \n        this.saveButton = document.createElement('button');\n        this.saveButton.textContent = 'Save';\n        this.saveButton.className = 'save';\n        this.saveButton.type = 'button';\n        \n        this.saveButton.addEventListener('click', () => {\n            this.saveSurveyData();\n        });\n        \n        this.previewButton = document.createElement('button');\n        this.previewButton.textContent = 'Preview';\n        this.previewButton.className = 'preview';\n        this.previewButton.type = 'button';\n        \n        this.previewButton.addEventListener('click', () => {\n            this.saveSurveyData();\n            window.open('preview.html', '_blank');\n        });\n        \n        this.form.appendChild(this.addButton);\n        this.form.appendChild(this.addSingleButton);\n        this.form.appendChild(this.addMultiButton);\n        this.form.appendChild(this.addOpenButton);\n        this.form.appendChild(this.addRatingButton);\n        this.form.appendChild(this.addRankingButton);\n        this.form.appendChild(this.addNpsButton);\n        this.form.appendChild(this.addLikertButton);\n        this.form.appendChild(this.saveButton);\n        this.form.appendChild(this.previewButton);\n        \n        this.contents = new Contents(formSelector, false);\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.addButton);\n    }\n    \n    saveSurveyData() {\n        const questions = [];\n        const questionElements = this.form.querySelectorAll('.q');\n        \n        questionElements.forEach(questionEl => {\n            const title = questionEl.querySelector('.q-title').textContent;\n            const name = questionEl.id;\n            let className = 'Question';\n            \n            if (questionEl.querySelector('.likert-table')) {\n                className = 'LikertQuestion';\n            } else if (questionEl.querySelector('.option')) {\n                if (questionEl.querySelector('input[type=\"radio\"]')) {\n                    className = 'SingleSelectionQuestion';\n                } else if (questionEl.querySelector('input[type=\"checkbox\"]')) {\n                    className = 'MultiSelectionQuestion';\n                } else if (questionEl.querySelector('span.option') && questionEl.querySelector('.nps-scale')) {\n                    className = 'NpsQuestion';\n                } else if (questionEl.querySelector('span.option')) {\n                    className = 'RatingQuestion';\n                } else if (questionEl.querySelector('.option[draggable=\"true\"]')) {\n                    className = 'RankingQuestion';\n                } else {\n                    className = 'RankingQuestion';\n                }\n            } else if (questionEl.querySelector('input[type=\"text\"], textarea')) {\n                className = 'OpenQuestion';\n            }\n            \n            const questionData = {\n                className: className,\n                title: title,\n                name: name\n            };\n            \n            const requiredCheckbox = questionEl.querySelector('.q-required');\n            if (requiredCheckbox) {\n                questionData.required = requiredCheckbox.checked;\n            } else {\n                questionData.required = false;\n            }\n            \n            if (className === 'SingleSelectionQuestion' || className === 'MultiSelectionQuestion' || className === 'RankingQuestion') {\n                const options = [];\n                const optionElements = questionEl.querySelectorAll('.option-text');\n                optionElements.forEach(optionEl => {\n                    options.push(optionEl.textContent);\n                });\n                questionData.options = options;\n            }\n            \n            if (className === 'LikertQuestion') {\n                const options = [];\n                const optionElements = questionEl.querySelectorAll('th .option-text');\n                optionElements.forEach(optionEl => {\n                    options.push(optionEl.textContent);\n                });\n                questionData.options = options;\n                \n                const statements = [];\n                const statementElements = questionEl.querySelectorAll('.statement-text');\n                statementElements.forEach(statementEl => {\n                    statements.push(statementEl.textContent);\n                });\n                questionData.statements = statements;\n            }\n            \n            if (className === 'OpenQuestion') {\n                const isMultilines = questionEl.querySelector('textarea') !== null;\n                questionData.isMultilines = isMultilines;\n            }\n            \n            if (className === 'RatingQuestion') {\n                const starCount = questionEl.querySelectorAll('span.option').length;\n                questionData.starCount = starCount;\n            }\n            \n            questions.push(questionData);\n        });\n        \n        const surveyData = {\n            title: this.title,\n            questions: questions\n        };\n        \n        localStorage.setItem('data', JSON.stringify(surveyData));\n    }\n}",
    "common/SurveyPreview.js": "import { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\nimport { OpenQuestion } from './OpenQuestion.js';\nimport { RatingQuestion } from './RatingQuestion.js';\nimport { RankingQuestion } from './RankingQuestion.js';\nimport { NpsQuestion } from './NpsQuestion.js';\nimport { LikertQuestion } from './LikertQuestion.js';\nimport { Contents } from './Contents.js';\n\nexport class SurveyPreview {\n    constructor(formSelector, title) {\n        this.formSelector = formSelector;\n        this.title = title;\n        this.form = document.querySelector(formSelector);\n        \n        this.loadSurveyData();\n        \n        this.contents = new Contents(formSelector, true);\n    }\n    \n    prependQuestion(question) {\n        this.form.prepend(question.root);\n    }\n    \n    appendQuestion(question) {\n        this.form.insertBefore(question.root, this.form.lastElementChild);\n    }\n    \n    loadSurveyData() {\n        const data = localStorage.getItem('data');\n        if (data) {\n            const surveyData = JSON.parse(data);\n            \n            surveyData.questions.forEach(questionData => {\n                let question;\n                if (questionData.className === 'SingleSelectionQuestion') {\n                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'MultiSelectionQuestion') {\n                    question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'OpenQuestion') {\n                    question = new OpenQuestion(questionData.title, questionData.name, true, questionData.isMultilines || false);\n                } else if (questionData.className === 'RatingQuestion') {\n                    question = new RatingQuestion(questionData.title, questionData.name, true, questionData.starCount || 5);\n                } else if (questionData.className === 'RankingQuestion') {\n                    question = new RankingQuestion(questionData.title, questionData.name, true, questionData.options || []);\n                } else if (questionData.className === 'NpsQuestion') {\n                    question = new NpsQuestion(questionData.title, questionData.name, true);\n                } else if (questionData.className === 'LikertQuestion') {\n                    question = new LikertQuestion(questionData.title, questionData.name, true, questionData.options || [], questionData.statements || []);\n                } else {\n                    question = new Question(questionData.title, questionData.name, true);\n                }\n                \n                if (questionData.required) {\n                    question.required = questionData.required;\n                    question.updateRequired();\n                }\n                \n                this.appendQuestion(question);\n            });\n        }\n    }\n}",
    "design.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n    padding-right: 220px;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}\n\n.contents {\n    position: fixed;\n    top: 0;\n    right: 0;\n    width: 200px;\n    height: 100vh;\n    background-color: #f8f9fa;\n    border-left: 1px solid #ccc;\n    padding: 20px;\n    overflow-y: auto;\n    z-index: 1000;\n}\n\n.contents-item {\n    padding: 10px;\n    margin-bottom: 5px;\n    background-color: white;\n    border: 1px solid #ddd;\n    border-radius: 3px;\n    cursor: pointer;\n    font-size: 14px;\n    line-height: 1.2;\n    word-wrap: break-word;\n}\n\n.contents-item:hover {\n    background-color: #e9ecef;\n}\n\n.contents-item.dragging {\n    opacity: 0.5;\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design</title>\n    <link rel=\"stylesheet\" href=\"design.css\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\nconsole.log('Design page loaded');\n\nconst surveyDesign = new SurveyDesign('form', 'Survey Design');",
    "preview.css": "body {\n    margin: 0;\n    padding: 20px;\n    font-family: Arial, sans-serif;\n    padding-right: 220px;\n}\n\nform {\n    max-width: 400px;\n    margin: 0 auto;\n    padding: 20px;\n    border: 1px solid #ccc;\n    border-radius: 5px;\n}\n\nbutton {\n    padding: 10px 20px;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 3px;\n    cursor: pointer;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}\n\n.contents {\n    position: fixed;\n    top: 0;\n    right: 0;\n    width: 200px;\n    height: 100vh;\n    background-color: #f8f9fa;\n    border-left: 1px solid #ccc;\n    padding: 20px;\n    overflow-y: auto;\n    z-index: 1000;\n}\n\n.contents-item {\n    padding: 10px;\n    margin-bottom: 5px;\n    background-color: white;\n    border: 1px solid #ddd;\n    border-radius: 3px;\n    cursor: pointer;\n    font-size: 14px;\n    line-height: 1.2;\n    word-wrap: break-word;\n}\n\n.contents-item:hover {\n    background-color: #e9ecef;\n}\n\n.contents-item.dragging {\n    opacity: 0.5;\n}",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview</title>\n    <link rel=\"stylesheet\" href=\"preview.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "import { SurveyPreview } from './common/SurveyPreview.js';\n\nconsole.log('Preview page loaded');\n\nconst surveyPreview = new SurveyPreview('form', 'Survey Preview');"
  },
  "type": "normal",
  "task": "Add a config panel checkbox (class 'q-required') associated with Question.required (boolean, default false). Preview page form can not be submitted when any required question has no/empty value. Give priority to implement 'required' feature using each Question's form controls 'required' attribute. Implement 'required' feature for SingleSelectionQuestion, NpsQuestion, LikertQuestion, RatingQuestion.",
  "error": "> @web-bench/survey@0.0.1 test\n> npx @web-bench/test-util 15\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec test/task-11.spec test/task-12.spec test/task-13.spec test/task-14.spec test/task-15.spec \nRunning 63 tests using 6 workers\n  1) [chromium] › test/task-10.spec.js:39:1 › RankingQuestion preview submit ───────────────────────\n    Error: expect(received).toBe(expected) // Object.is equality\n    Expected: \"1,0,2\"\n    Received: null\n      47 |\n      48 |   await interceptNetworkAndAbort(previewPage, async (searchParams) => {\n    > 49 |     await expect(searchParams.get(name)).toBe('1,0,2')\n         |                                          ^\n      50 |   })\n      51 |   \n      52 |   const item1 = previewPage.locator('.option').nth(0)\n        at tests (./task-10.spec.js:49:42)\n        at ./util/index.js:25:11\n    Error Context: test-results/task-10-RankingQuestion-preview-submit-chromium/error-context.md\n  2) [chromium] › test/task-15.spec.js:91:1 › nps validate ─────────────────────────────────────────\n    Error: expect(received).toBe(expected) // Object.is equality\n    Expected: \"10\"\n    Received: null\n       99 |\n      100 |   await interceptNetworkAndAbort(previewPage, async (searchParams) => {\n    > 101 |     await expect(searchParams.get(name)).toBe('10')\n          |                                          ^\n      102 |   })\n      103 |   await submit(previewPage)\n      104 |   await expect(previewPage.locator('input[type=\"radio\"]:invalid')).toHaveCount(11)\n        at tests (./task-15.spec.js:101:42)\n        at ./util/index.js:25:11\n    Error: expect.toHaveCount: Target page, context or browser has been closed\n      102 |   })\n      103 |   await submit(previewPage)\n    > 104 |   await expect(previewPage.locator('input[type=\"radio\"]:invalid')).toHaveCount(11)\n          |                                                                    ^\n      105 |\n      106 |   await previewPage.locator('.option').first().check()\n      107 |   await previewPage.locator('.option').last().check()\n        at ./task-15.spec.js:104:68\n    Error Context: test-results/task-15-nps-validate-chromium/error-context.md\n  3) [chromium] › test/task-15.spec.js:120:1 › rating validate ─────────────────────────────────────\n    Error: expect(received).toBe(expected) // Object.is equality\n    Expected: \"1\"\n    Received: null\n      128 |\n      129 |   await interceptNetworkAndAbort(previewPage, async (searchParams) => {\n    > 130 |     await expect(searchParams.get(name)).toBe('1')\n          |                                          ^\n      131 |   })\n      132 |   await submit(previewPage)\n      133 |   await expect(previewPage.locator('input[type=\"radio\"]:invalid')).toHaveCount(5)\n        at tests (./task-15.spec.js:130:42)\n        at ./util/index.js:25:11\n    Error: expect.toHaveCount: Target page, context or browser has been closed\n      131 |   })\n      132 |   await submit(previewPage)\n    > 133 |   await expect(previewPage.locator('input[type=\"radio\"]:invalid')).toHaveCount(5)\n          |                                                                    ^\n      134 |\n      135 |   await previewPage.locator('.option').first().click()\n      136 |   await previewPage.locator('.option').last().click()\n        at ./task-15.spec.js:133:68\n    Error Context: test-results/task-15-rating-validate-chromium/error-context.md\n  4) [chromium] › test/task-11.spec.js:24:1 › NpsQuestion design to preview ────────────────────────\n    Error: expect(locator).toHaveCount(expected) failed\n    Locator:  locator('.option')\n    Expected: 11\n    Received: 0\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveCount\" with timeout 5000ms\n      - waiting for locator('.option')\n        9 × locator resolved to 0 elements\n          - unexpected value \"0\"\n      34 |\n      35 |   await expect(previewPage.locator('.q-title')).toHaveText(title)\n    > 36 |   await expect(previewPage.locator('.option')).toHaveCount(11)\n         |                                                ^\n      37 | })\n      38 |\n      39 | test('NpsQuestion preview submit', async ({ page: designPage, context }) => {\n        at ./task-11.spec.js:36:48\n    Error Context: test-results/task-11-NpsQuestion-design-to-preview-chromium/error-context.md\n  5) [chromium] › test/task-15.spec.js:83:1 › nps change required ──────────────────────────────────\n    Error: expect(locator).toHaveCount(expected) failed\n    Locator:  locator('input[type=\"radio\"]:required')\n    Expected: 11\n    Received: 0\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveCount\" with timeout 5000ms\n      - waiting for locator('input[type=\"radio\"]:required')\n        9 × locator resolved to 0 elements\n          - unexpected value \"0\"\n      86 |\n      87 |   await designPage.locator('.q-required').check()\n    > 88 |   await expect(designPage.locator('input[type=\"radio\"]:required')).toHaveCount(11)\n         |                                                                    ^\n      89 | })\n      90 |\n      91 | test('nps validate', async ({ page: designPage, context }) => {\n        at ./task-15.spec.js:88:68\n    Error Context: test-results/task-15-nps-change-required-chromium/error-context.md\n  6) [chromium] › test/task-15.spec.js:112:1 › rating change required ──────────────────────────────\n    Error: expect(locator).toHaveCount(expected) failed\n    Locator:  locator('input[type=\"radio\"]:required')\n    Expected: 5\n    Received: 0\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveCount\" with timeout 5000ms\n      - waiting for locator('input[type=\"radio\"]:required')\n        9 × locator resolved to 0 elements\n          - unexpected value \"0\"\n      115 |\n      116 |   await designPage.locator('.q-required').check()\n    > 117 |   await expect(designPage.locator('input[type=\"radio\"]:required')).toHaveCount(5)\n          |                                                                    ^\n      118 | })\n      119 |\n      120 | test('rating validate', async ({ page: designPage, context }) => {\n        at ./task-15.spec.js:117:68\n    Error Context: test-results/task-15-rating-change-required-chromium/error-context.md\n  7) [chromium] › test/task-11.spec.js:39:1 › NpsQuestion preview submit ───────────────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.click: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('.option').first()\n      49 |     await expect(searchParams.get(name)).toBe('10')\n      50 |   })\n    > 51 |   await previewPage.locator('.option').nth(0).click()\n         |                                               ^\n      52 |   await previewPage.locator('.option').nth(10).click()\n      53 |   await submit(previewPage)\n      54 | })\n        at ./task-11.spec.js:51:47\n    Error Context: test-results/task-11-NpsQuestion-preview-submit-chromium/error-context.md\n  8) [chromium] › test/task-13.spec.js:20:1 › LikertQuestion edit statements, design to preview ────\n    Test timeout of 30000ms exceeded.\n    Error: locator.hover: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('.statement').nth(1)\n        - locator resolved to <tr class=\"statement\">…</tr>\n      - attempting hover action\n        2 × waiting for element to be visible and stable\n          - element is visible and stable\n          - scrolling into view if needed\n          - done scrolling\n          - <table class=\"likert-table\">…</table> intercepts pointer events\n        - retrying hover action\n        - waiting 20ms\n        2 × waiting for element to be visible and stable\n          - element is visible and stable\n          - scrolling into view if needed\n          - done scrolling\n          - <table class=\"likert-table\">…</table> intercepts pointer events\n        - retrying hover action\n          - waiting 100ms\n        57 × waiting for element to be visible and stable\n           - element is visible and stable\n           - scrolling into view if needed\n           - done scrolling\n           - <table class=\"likert-table\">…</table> intercepts pointer events\n         - retrying hover action\n           - waiting 500ms\n        - waiting for element to be visible and stable\n        - element is visible and stable\n        - scrolling into view if needed\n        - done scrolling\n      23 |   await expect(designPage.locator('.statement-text')).toHaveCount(3)\n      24 |   // remove statement\n    > 25 |   await designPage.locator('.statement').nth(1).hover()\n         |                                                 ^\n      26 |   await designPage.locator('.statement').nth(1).locator('.remove-statement').click()\n      27 |   await expect(designPage.locator('.statement-text')).toHaveCount(2)\n      28 |   // add statement\n        at ./task-13.spec.js:25:49\n    Error Context: test-results/task-13-LikertQuestion-edit-statements-design-to-preview-chromium/error-context.md\n  9) [chromium] › test/task-9.spec.js:39:1 › RatingQuestion preview submit ─────────────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.click: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('.option').nth(4)\n      49 |     await expect(parseFloat(searchParams.get(name) ?? '0')).toBeCloseTo(0.6)\n      50 |   })\n    > 51 |   await previewPage.locator(`.option`).nth(4).click()\n         |                                               ^\n      52 |   await previewPage.locator(`.option`).nth(2).click()\n      53 |   await submit(previewPage)\n      54 | })\n        at ./task-9.spec.js:51:47\n    Error Context: test-results/task-9-RatingQuestion-preview-submit-chromium/error-context.md\n  10) [chromium] › test/task-9.spec.js:56:1 › RatingQuestion edit design to preview ────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.click: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('.option').nth(2)\n      73 |     await expect(parseFloat(searchParams.get(name) ?? '0')).toBeCloseTo(1)\n      74 |   })\n    > 75 |   await previewPage.locator(`.option`).nth(2).click()\n         |                                               ^\n      76 |   await previewPage.locator(`.option`).nth(9).click()\n      77 |   await submit(previewPage)\n      78 | })\n        at ./task-9.spec.js:75:47\n    Error Context: test-results/task-9-RatingQuestion-edit-design-to-preview-chromium/error-context.md\n  10 failed\n    [chromium] › test/task-10.spec.js:39:1 › RankingQuestion preview submit ────────────────────────\n    [chromium] › test/task-11.spec.js:24:1 › NpsQuestion design to preview ─────────────────────────\n    [chromium] › test/task-11.spec.js:39:1 › NpsQuestion preview submit ────────────────────────────\n    [chromium] › test/task-13.spec.js:20:1 › LikertQuestion edit statements, design to preview ─────\n    [chromium] › test/task-15.spec.js:83:1 › nps change required ───────────────────────────────────\n    [chromium] › test/task-15.spec.js:91:1 › nps validate ──────────────────────────────────────────\n    [chromium] › test/task-15.spec.js:112:1 › rating change required ───────────────────────────────\n    [chromium] › test/task-15.spec.js:120:1 › rating validate ──────────────────────────────────────\n    [chromium] › test/task-9.spec.js:39:1 › RatingQuestion preview submit ──────────────────────────\n    [chromium] › test/task-9.spec.js:56:1 › RatingQuestion edit design to preview ──────────────────\n  53 passed (37.1s)"
}
```
        
        
*Response (15552 outputTokens):*


```js
common/Contents.js
export class Contents {
    constructor(formSelector, preview = false) {
        this.formSelector = formSelector;
        this.preview = preview;
        this.form = document.querySelector(formSelector);
        
        this.contentsPanel = document.createElement('div');
        this.contentsPanel.className = 'contents';
        
        const title = document.createElement('h3');
        title.textContent = 'Contents';
        title.style.marginTop = '0';
        title.style.marginBottom = '15px';
        title.style.fontSize = '16px';
        title.style.color = '#333';
        
        this.contentsPanel.appendChild(title);
        
        document.body.appendChild(this.contentsPanel);
        
        this.updateContents();
        
        // Observe changes to the form
        this.observer = new MutationObserver(() => {
            this.updateContents();
        });
        
        this.observer.observe(this.form, {
            childList: true,
            subtree: true,
            attributes: false,
            attributeOldValue: false,
            characterData: true,
            characterDataOldValue: false
        });
    }
    
    updateContents() {
        // Clear existing contents items (keep the title)
        const title = this.contentsPanel.querySelector('h3');
        this.contentsPanel.innerHTML = '';
        this.contentsPanel.appendChild(title);
        
        const questions = this.form.querySelectorAll('.q');
        
        questions.forEach((question, index) => {
            const titleElement = question.querySelector('.q-title');
            if (titleElement) {
                const contentsItem = document.createElement('div');
                contentsItem.className = 'contents-item';
                contentsItem.textContent = titleElement.textContent;
                contentsItem.dataset.questionId = question.id;
                contentsItem.draggable = !this.preview;
                
                contentsItem.addEventListener('click', () => {
                    question.scrollIntoView({ behavior: 'smooth', block: 'start' });
                });
                
                if (!this.preview) {
                    contentsItem.addEventListener('dragstart', (e) => {
                        e.dataTransfer.setData('text/plain', question.id);
                        contentsItem.classList.add('dragging');
                    });
                    
                    contentsItem.addEventListener('dragend', () => {
                        contentsItem.classList.remove('dragging');
                    });
                    
                    contentsItem.addEventListener('dragover', (e) => {
                        e.preventDefault();
                    });
                    
                    contentsItem.addEventListener('drop', (e) => {
                        e.preventDefault();
                        const sourceQuestionId = e.dataTransfer.getData('text/plain');
                        const targetQuestionId = contentsItem.dataset.questionId;
                        
                        if (sourceQuestionId !== targetQuestionId) {
                            this.moveQuestion(sourceQuestionId, targetQuestionId);
                        }
                    });
                }
                
                this.contentsPanel.appendChild(contentsItem);
            }
        });
    }
    
    moveQuestion(sourceQuestionId, targetQuestionId) {
        const sourceQuestion = this.form.querySelector(`#${sourceQuestionId}`);
        const targetQuestion = this.form.querySelector(`#${targetQuestionId}`);
        
        if (sourceQuestion && targetQuestion) {
            // Insert source question after target question
            targetQuestion.parentNode.insertBefore(sourceQuestion, targetQuestion.nextSibling);
            
            // Update contents to reflect the new order
            this.updateContents();
        }
    }
    
    destroy() {
        if (this.observer) {
            this.observer.disconnect();
        }
        if (this.contentsPanel && this.contentsPanel.parentNode) {
            this.contentsPanel.parentNode.removeChild(this.contentsPanel);
        }
    }
}
```
  
  

```js
common/LikertQuestion.js
import { Question } from './Question.js';

export class LikertQuestion extends Question {
    constructor(title, name, preview = false, options = [], statements = []) {
        super(title, name, preview);
        this.options = options;
        this.statements = statements;
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const addOptionButton = document.createElement('button');
            addOptionButton.className = 'add-option';
            addOptionButton.textContent = 'Add Option';
            addOptionButton.type = 'button';
            addOptionButton.addEventListener('click', () => {
                this.addOption('New Option');
            });
            
            const addStatementButton = document.createElement('button');
            addStatementButton.className = 'add-statement';
            addStatementButton.textContent = 'Add Statement';
            addStatementButton.type = 'button';
            addStatementButton.addEventListener('click', () => {
                this.addStatement('New Statement');
            });
            
            const config = this.root.querySelector('.q-config');
            config.insertBefore(addOptionButton, config.firstChild);
            config.insertBefore(addStatementButton, config.firstChild);
        }
        
        this.renderTable();
    }
    
    addOption(text) {
        this.options.push(text);
        this.renderTable();
    }
    
    removeOption(index) {
        this.options.splice(index, 1);
        this.renderTable();
    }
    
    addStatement(text) {
        this.statements.push(text);
        this.renderTable();
    }
    
    removeStatement(index) {
        this.statements.splice(index, 1);
        this.renderTable();
    }
    
    renderTable() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';
        
        const table = document.createElement('table');
        table.className = 'likert-table';
        
        // Create header row with options
        const headerRow = document.createElement('tr');
        const emptyCell = document.createElement('th');
        headerRow.appendChild(emptyCell);
        
        this.options.forEach((option, index) => {
            const headerCell = document.createElement('th');
            headerCell.className = 'option';
            
            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = option;
            
            if (!this.preview) {
                optionText.contentEditable = true;
                optionText.addEventListener('blur', () => {
                    this.options[index] = optionText.textContent;
                });
                
                const addOptionButton = document.createElement('button');
                addOptionButton.className = 'add-option';
                addOptionButton.textContent = '+';
                addOptionButton.type = 'button';
                addOptionButton.addEventListener('click', () => {
                    this.addOption('New Option');
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-option';
                removeButton.textContent = 'X';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeOption(index);
                });
                
                headerCell.appendChild(optionText);
                headerCell.appendChild(addOptionButton);
                headerCell.appendChild(removeButton);
            } else {
                headerCell.appendChild(optionText);
            }
            
            headerRow.appendChild(headerCell);
        });
        
        table.appendChild(headerRow);
        
        // Create rows for statements
        this.statements.forEach((statement, statementIndex) => {
            const row = document.createElement('tr');
            row.className = 'statement';
            
            const statementCell = document.createElement('td');
            
            const statementText = document.createElement('span');
            statementText.className = 'statement-text';
            statementText.textContent = statement;
            
            if (!this.preview) {
                statementText.contentEditable = true;
                statementText.addEventListener('blur', () => {
                    this.statements[statementIndex] = statementText.textContent;
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-statement';
                removeButton.textContent = 'X';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeStatement(statementIndex);
                });
                
                statementCell.appendChild(statementText);
                statementCell.appendChild(removeButton);
            } else {
                statementCell.appendChild(statementText);
            }
            
            row.appendChild(statementCell);
            
            // Add radio buttons for each option
            this.options.forEach((option, optionIndex) => {
                const optionCell = document.createElement('td');
                const radio = document.createElement('input');
                radio.type = 'radio';
                radio.name = `${this.name}_${statementIndex}`;
                radio.value = optionIndex;
                radio.id = `${this.name}_${statementIndex}_${optionIndex}`;
                radio.required = this.required;
                
                optionCell.appendChild(radio);
                row.appendChild(optionCell);
            });
            
            table.appendChild(row);
        });
        
        body.appendChild(table);
    }
    
    updateRequired() {
        const radios = this.root.querySelectorAll('input[type="radio"]');
        radios.forEach(radio => {
            radio.required = this.required;
        });
    }
}
```
  
  

```js
common/MultiSelectionQuestion.js
import { Question } from './Question.js';

export class MultiSelectionQuestion extends Question {
    constructor(title, name, preview = false, options = []) {
        super(title, name, preview);
        this.options = options;
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const addOptionButton = document.createElement('button');
            addOptionButton.className = 'add-option';
            addOptionButton.textContent = 'Add Option';
            addOptionButton.type = 'button';
            addOptionButton.addEventListener('click', () => {
                this.addOption('New Option');
            });
            
            const config = this.root.querySelector('.q-config');
            config.insertBefore(addOptionButton, config.firstChild);
        }
        
        this.renderOptions();
    }
    
    addOption(text) {
        this.options.push(text);
        this.renderOptions();
    }
    
    removeOption(index) {
        this.options.splice(index, 1);
        this.renderOptions();
    }
    
    renderOptions() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';
        
        this.options.forEach((option, index) => {
            const optionRow = document.createElement('div');
            optionRow.className = 'option';
            
            const checkbox = document.createElement('input');
            checkbox.type = 'checkbox';
            checkbox.name = this.name;
            checkbox.value = index;
            checkbox.id = `${this.name}-${index}`;
            checkbox.required = this.required;
            
            const label = document.createElement('label');
            label.htmlFor = `${this.name}-${index}`;
            
            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = option;
            
            if (!this.preview) {
                optionText.contentEditable = true;
                optionText.addEventListener('blur', () => {
                    this.options[index] = optionText.textContent;
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-option';
                removeButton.textContent = 'Remove';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeOption(index);
                });
                
                label.appendChild(checkbox);
                label.appendChild(optionText);
                optionRow.appendChild(label);
                optionRow.appendChild(removeButton);
            } else {
                label.appendChild(checkbox);
                label.appendChild(optionText);
                optionRow.appendChild(label);
            }
            
            body.appendChild(optionRow);
        });
    }
    
    updateRequired() {
        const checkboxes = this.root.querySelectorAll('input[type="checkbox"]');
        checkboxes.forEach(checkbox => {
            checkbox.required = this.required;
        });
    }
}
```
  
  

```js
common/NpsQuestion.js
import { Question } from './Question.js';

export class NpsQuestion extends Question {
    constructor(title, name, preview = false) {
        super(title, name, preview);
        
        const body = this.root.querySelector('.q-body');
        
        this.renderNpsScale();
    }
    
    renderNpsScale() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';
        
        const scaleContainer = document.createElement('div');
        scaleContainer.className = 'nps-scale';
        
        for (let i = 0; i <= 10; i++) {
            const scoreOption = document.createElement('input');
            scoreOption.type = 'radio';
            scoreOption.className = 'option';
            scoreOption.name = this.name;
            scoreOption.value = i;
            scoreOption.id = `${this.name}_${i}`;
            scoreOption.required = this.required;
            scoreOption.style.display = 'none';
            
            const label = document.createElement('label');
            label.htmlFor = `${this.name}_${i}`;
            label.className = 'option';
            label.textContent = i;
            label.style.cursor = 'pointer';
            label.style.fontSize = '16px';
            label.style.color = '#333';
            label.style.border = '1px solid #ccc';
            label.style.padding = '10px';
            label.style.marginRight = '5px';
            label.style.display = 'inline-block';
            label.style.textAlign = 'center';
            label.style.minWidth = '30px';
            label.dataset.score = i;
            
            scoreOption.addEventListener('change', () => {
                if (scoreOption.checked) {
                    this.highlightScore(i);
                }
            });
            
            scaleContainer.appendChild(scoreOption);
            scaleContainer.appendChild(label);
        }
        
        body.appendChild(scaleContainer);
        
        const labels = document.createElement('div');
        labels.className = 'nps-labels';
        labels.style.display = 'flex';
        labels.style.justifyContent = 'space-between';
        labels.style.marginTop = '10px';
        
        const notLikelyLabel = document.createElement('span');
        notLikelyLabel.textContent = 'Not likely';
        notLikelyLabel.style.fontSize = '12px';
        notLikelyLabel.style.color = '#666';
        
        const veryLikelyLabel = document.createElement('span');
        veryLikelyLabel.textContent = 'Very likely';
        veryLikelyLabel.style.fontSize = '12px';
        veryLikelyLabel.style.color = '#666';
        
        labels.appendChild(notLikelyLabel);
        labels.appendChild(veryLikelyLabel);
        
        body.appendChild(labels);
    }
    
    highlightScore(selectedScore) {
        const labelOptions = this.root.querySelectorAll('label.option');
        labelOptions.forEach((label, index) => {
            if (index === selectedScore) {
                label.style.backgroundColor = '#007bff';
                label.style.color = 'white';
                label.style.borderColor = '#007bff';
            } else {
                label.style.backgroundColor = 'white';
                label.style.color = '#333';
                label.style.borderColor = '#ccc';
            }
        });
    }
    
    updateRequired() {
        const radios = this.root.querySelectorAll('input[type="radio"]');
        radios.forEach(radio => {
            radio.required = this.required;
        });
    }
}
```
  
  

```js
common/OpenQuestion.js
import { Question } from './Question.js';

export class OpenQuestion extends Question {
    constructor(title, name, preview = false, isMultilines = false) {
        super(title, name, preview);
        this.isMultilines = isMultilines;
        
        const body = this.root.querySelector('.q-body');
        
        const input = document.createElement(this.isMultilines ? 'textarea' : 'input');
        if (!this.isMultilines) {
            input.type = 'text';
        }
        input.name = this.name;
        input.id = this.name;
        input.required = this.required;
        
        // Add event listeners to prevent line breaks in single-line mode
        if (!this.isMultilines) {
            input.addEventListener('keydown', (e) => {
                if (e.key === 'Enter') {
                    e.preventDefault();
                }
            });
            
            input.addEventListener('paste', (e) => {
                e.preventDefault();
                const paste = (e.clipboardData || window.clipboardData).getData('text');
                const cleanedPaste = paste.replace(/\r?\n|\r/g, '');
                const start = input.selectionStart;
                const end = input.selectionEnd;
                const currentValue = input.value;
                input.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);
                input.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);
            });
        }
        
        body.appendChild(input);
        
        if (!preview) {
            const config = this.root.querySelector('.q-config');
            
            const checkboxLabel = document.createElement('label');
            const checkbox = document.createElement('input');
            checkbox.type = 'checkbox';
            checkbox.className = 'q-multilines';
            checkbox.checked = this.isMultilines;
            checkbox.addEventListener('change', () => {
                this.isMultilines = checkbox.checked;
                this.updateInputType();
            });
            
            checkboxLabel.appendChild(checkbox);
            checkboxLabel.appendChild(document.createTextNode(' Multilines'));
            
            config.insertBefore(checkboxLabel, config.firstChild);
        }
    }
    
    updateInputType() {
        const body = this.root.querySelector('.q-body');
        const oldInput = body.querySelector('input, textarea');
        const value = oldInput.value;
        
        const newInput = document.createElement(this.isMultilines ? 'textarea' : 'input');
        if (!this.isMultilines) {
            newInput.type = 'text';
        }
        newInput.name = this.name;
        newInput.id = this.name;
        newInput.required = this.required;
        
        // Clean value if switching to single-line mode
        if (!this.isMultilines) {
            newInput.value = value.replace(/\r?\n|\r/g, '');
            
            // Add event listeners to prevent line breaks
            newInput.addEventListener('keydown', (e) => {
                if (e.key === 'Enter') {
                    e.preventDefault();
                }
            });
            
            newInput.addEventListener('paste', (e) => {
                e.preventDefault();
                const paste = (e.clipboardData || window.clipboardData).getData('text');
                const cleanedPaste = paste.replace(/\r?\n|\r/g, '');
                const start = newInput.selectionStart;
                const end = newInput.selectionEnd;
                const currentValue = newInput.value;
                newInput.value = currentValue.substring(0, start) + cleanedPaste + currentValue.substring(end);
                newInput.setSelectionRange(start + cleanedPaste.length, start + cleanedPaste.length);
            });
        } else {
            newInput.value = value;
        }
        
        body.replaceChild(newInput, oldInput);
    }
    
    updateRequired() {
        const input = this.root.querySelector('input, textarea');
        if (input) {
            input.required = this.required;
        }
    }
}
```
  
  

```js
common/Question.js
export class Question {
    constructor(title, name, preview = false) {
        this.title = title;
        this.name = name;
        this.preview = preview;
        this.required = false;
        
        this.root = document.createElement('fieldset');
        this.root.className = 'q';
        this.root.id = name;
        
        const legend = document.createElement('legend');
        legend.className = 'q-title';
        legend.textContent = title;
        
        if (!preview) {
            legend.contentEditable = true;
        }
        
        const body = document.createElement('div');
        body.className = 'q-body';
        
        const config = document.createElement('div');
        config.className = 'q-config';
        if (preview) {
            config.style.display = 'none';
        }
        
        const removeButton = document.createElement('button');
        removeButton.className = 'q-remove';
        removeButton.textContent = 'Remove';
        removeButton.type = 'button';
        removeButton.addEventListener('click', () => {
            this.root.remove();
        });
        
        config.appendChild(removeButton);
        
        if (!preview) {
            const requiredCheckboxLabel = document.createElement('label');
            const requiredCheckbox = document.createElement('input');
            requiredCheckbox.type = 'checkbox';
            requiredCheckbox.className = 'q-required';
            requiredCheckbox.checked = this.required;
            requiredCheckbox.addEventListener('change', () => {
                this.required = requiredCheckbox.checked;
                this.updateRequired();
            });
            
            requiredCheckboxLabel.appendChild(requiredCheckbox);
            requiredCheckboxLabel.appendChild(document.createTextNode(' Required'));
            
            config.insertBefore(requiredCheckboxLabel, config.firstChild);
        }
        
        this.root.appendChild(legend);
        this.root.appendChild(body);
        this.root.appendChild(config);
    }
    
    updateRequired() {
        // Override in subclasses to update required attribute on form controls
    }
}
```
  
  

```js
common/RankingQuestion.js
import { Question } from './Question.js';

export class RankingQuestion extends Question {
    constructor(title, name, preview = false, options = []) {
        super(title, name, preview);
        this.options = options;
        this.currentOrder = [];
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const addOptionButton = document.createElement('button');
            addOptionButton.className = 'add-option';
            addOptionButton.textContent = 'Add Option';
            addOptionButton.type = 'button';
            addOptionButton.addEventListener('click', () => {
                this.addOption('New Option');
            });
            
            const config = this.root.querySelector('.q-config');
            config.insertBefore(addOptionButton, config.firstChild);
        }
        
        this.renderOptions();
    }
    
    addOption(text) {
        this.options.push(text);
        this.renderOptions();
    }
    
    removeOption(index) {
        this.options.splice(index, 1);
        this.renderOptions();
    }
    
    renderOptions() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';
        
        if (this.preview) {
            this.currentOrder = this.options.map((_, i) => i);
            
            const hiddenInput = document.createElement('input');
            hiddenInput.type = 'hidden';
            hiddenInput.name = this.name;
            hiddenInput.value = this.currentOrder.join(',');
            hiddenInput.required = this.required;
            body.appendChild(hiddenInput);
        }
        
        this.options.forEach((option, index) => {
            const optionRow = document.createElement('div');
            optionRow.className = 'option';
            optionRow.draggable = this.preview;
            optionRow.dataset.index = index;
            
            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = option;
            
            if (!this.preview) {
                optionText.contentEditable = true;
                optionText.addEventListener('blur', () => {
                    this.options[index] = optionText.textContent;
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-option';
                removeButton.textContent = 'Remove';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeOption(index);
                });
                
                optionRow.appendChild(optionText);
                optionRow.appendChild(removeButton);
            } else {
                optionRow.appendChild(optionText);
                
                optionRow.addEventListener('dragstart', (e) => {
                    e.dataTransfer.setData('text/plain', index);
                    optionRow.classList.add('dragging');
                });
                
                optionRow.addEventListener('dragend', () => {
                    optionRow.classList.remove('dragging');
                });
                
                optionRow.addEventListener('dragover', (e) => {
                    e.preventDefault();
                });
                
                optionRow.addEventListener('drop', (e) => {
                    e.preventDefault();
                    const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));
                    const targetIndex = parseInt(optionRow.dataset.index);
                    
                    if (sourceIndex !== targetIndex) {
                        // Get the current order from the displayed elements
                        const displayOrder = [];
                        const displayedOptions = body.querySelectorAll('.option');
                        displayedOptions.forEach(opt => {
                            displayOrder.push(parseInt(opt.dataset.index));
                        });
                        
                        // Find positions in the current display order
                        const sourcePos = displayOrder.indexOf(sourceIndex);
                        const targetPos = displayOrder.indexOf(targetIndex);
                        
                        // Remove source from current position
                        displayOrder.splice(sourcePos, 1);
                        
                        // Insert source after target position
                        const insertPos = sourcePos < targetPos ? targetPos : targetPos + 1;
                        displayOrder.splice(insertPos, 0, sourceIndex);
                        
                        // Update currentOrder and re-render
                        this.currentOrder = displayOrder;
                        this.reorderOptions();
                        this.updateHiddenInput();
                    }
                });
            }
            
            body.appendChild(optionRow);
        });
    }
    
    reorderOptions() {
        if (!this.preview) return;
        
        const body = this.root.querySelector('.q-body');
        const hiddenInput = body.querySelector('input[type="hidden"]');
        
        // Clear body except hidden input
        const optionElements = body.querySelectorAll('.option');
        optionElements.forEach(el => el.remove());
        
        // Re-add options in new order
        this.currentOrder.forEach(originalIndex => {
            const optionRow = document.createElement('div');
            optionRow.className = 'option';
            optionRow.draggable = true;
            optionRow.dataset.index = originalIndex;
            
            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = this.options[originalIndex];
            
            optionRow.appendChild(optionText);
            
            optionRow.addEventListener('dragstart', (e) => {
                e.dataTransfer.setData('text/plain', originalIndex);
                optionRow.classList.add('dragging');
            });
            
            optionRow.addEventListener('dragend', () => {
                optionRow.classList.remove('dragging');
            });
            
            optionRow.addEventListener('dragover', (e) => {
                e.preventDefault();
            });
            
            optionRow.addEventListener('drop', (e) => {
                e.preventDefault();
                const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));
                const targetIndex = parseInt(optionRow.dataset.index);
                
                if (sourceIndex !== targetIndex) {
                    // Get the current order from the displayed elements
                    const displayOrder = [];
                    const displayedOptions = body.querySelectorAll('.option');
                    displayedOptions.forEach(opt => {
                        displayOrder.push(parseInt(opt.dataset.index));
                    });
                    
                    // Find positions in the current display order
                    const sourcePos = displayOrder.indexOf(sourceIndex);
                    const targetPos = displayOrder.indexOf(targetIndex);
                    
                    // Remove source from current position
                    displayOrder.splice(sourcePos, 1);
                    
                    // Insert source after target position
                    const insertPos = sourcePos < targetPos ? targetPos : targetPos + 1;
                    displayOrder.splice(insertPos, 0, sourceIndex);
                    
                    // Update currentOrder and re-render
                    this.currentOrder = displayOrder;
                    this.reorderOptions();
                    this.updateHiddenInput();
                }
            });
            
            body.appendChild(optionRow);
        });
    }
    
    updateHiddenInput() {
        const hiddenInput = this.root.querySelector(`input[name="${this.name}"]`);
        if (hiddenInput) {
            hiddenInput.value = this.currentOrder.join(',');
        }
    }
    
    updateRequired() {
        const hiddenInput = this.root.querySelector('input[type="hidden"]');
        if (hiddenInput) {
            hiddenInput.required = this.required;
        }
    }
}
```
  
  

```js
common/RatingQuestion.js
import { Question } from './Question.js';

export class RatingQuestion extends Question {
    constructor(title, name, preview = false, starCount = 5) {
        super(title, name, preview);
        this.starCount = starCount;
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const config = this.root.querySelector('.q-config');
            
            const starCountInput = document.createElement('input');
            starCountInput.type = 'number';
            starCountInput.className = 'q-starCount';
            starCountInput.value = this.starCount.toString();
            starCountInput.min = '1';
            starCountInput.max = '10';
            starCountInput.addEventListener('change', () => {
                this.starCount = parseInt(starCountInput.value) || 5;
                this.renderStars();
            });
            
            const starCountLabel = document.createElement('label');
            starCountLabel.textContent = 'Star Count: ';
            starCountLabel.appendChild(starCountInput);
            
            config.insertBefore(starCountLabel, config.firstChild);
        }
        
        this.renderStars();
    }
    
    renderStars() {
        const body = this.root.querySelector('.q-body');
        body.innerHTML = '';
        
        for (let i = 1; i <= this.starCount; i++) {
            const starRadio = document.createElement('input');
            starRadio.type = 'radio';
            starRadio.name = this.name;
            starRadio.value = (i / this.starCount).toString();
            starRadio.id = `${this.name}_${i}`;
            starRadio.required = this.required;
            starRadio.style.display = 'none';
            
            const starLabel = document.createElement('label');
            starLabel.htmlFor = `${this.name}_${i}`;
            starLabel.className = 'option';
            starLabel.textContent = '★';
            starLabel.style.cursor = 'pointer';
            starLabel.style.fontSize = '24px';
            starLabel.style.color = '#ccc';
            starLabel.style.marginRight = '5px';
            
            starRadio.addEventListener('change', () => {
                if (starRadio.checked) {
                    this.highlightStars(i);
                }
            });
            
            starLabel.addEventListener('mouseenter', () => {
                this.highlightStars(i);
            });
            
            body.appendChild(starRadio);
            body.appendChild(starLabel);
        }
        
        body.addEventListener('mouseleave', () => {
            const checkedRadio = body.querySelector('input[type="radio"]:checked');
            if (checkedRadio) {
                const rating = parseFloat(checkedRadio.value);
                const stars = Math.round(rating * this.starCount);
                this.highlightStars(stars);
            } else {
                this.highlightStars(0);
            }
        });
    }
    
    highlightStars(count) {
        const starLabels = this.root.querySelectorAll('label.option');
        starLabels.forEach((star, index) => {
            if (index < count) {
                star.style.color = '#ffd700';
            } else {
                star.style.color = '#ccc';
            }
        });
    }
    
    updateRequired() {
        const radios = this.root.querySelectorAll('input[type="radio"]');
        radios.forEach(radio => {
            radio.required = this.required;
        });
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
        
        const body = this.root.querySelector('.q-body');
        
        if (!preview) {
            const addOptionButton = document.createElement('button');
            addOptionButton.className = 'add-option';
            addOptionButton.textContent = 'Add Option';
            addOptionButton.type = 'button';
            addOptionButton.addEventListener('click', () => {
                this.addOption('New Option');
            });
            
            const config = this.root.querySelector('.q-config');
            config.insertBefore(addOptionButton, config.firstChild);
        }
        
        this.renderOptions();
    }
    
    addOption(text) {
        this.options.push(text);
        this.renderOptions();
    }
    
    removeOption(index) {
        this.options.splice(index, 1);
        this.renderOptions();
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
            radio.id = `${this.name}-${index}`;
            radio.required = this.required;
            
            const label = document.createElement('label');
            label.htmlFor = `${this.name}-${index}`;
            
            const optionText = document.createElement('span');
            optionText.className = 'option-text';
            optionText.textContent = option;
            
            if (!this.preview) {
                optionText.contentEditable = true;
                optionText.addEventListener('blur', () => {
                    this.options[index] = optionText.textContent;
                });
                
                const removeButton = document.createElement('button');
                removeButton.className = 'remove-option';
                removeButton.textContent = 'Remove';
                removeButton.type = 'button';
                removeButton.addEventListener('click', () => {
                    this.removeOption(index);
                });
                
                label.appendChild(radio);
                label.appendChild(optionText);
                optionRow.appendChild(label);
                optionRow.appendChild(removeButton);
            } else {
                label.appendChild(radio);
                label.appendChild(optionText);
                optionRow.appendChild(label);
            }
            
            body.appendChild(optionRow);
        });
    }
    
    updateRequired() {
        const radios = this.root.querySelectorAll('input[type="radio"]');
        radios.forEach(radio => {
            radio.required = this.required;
        });
    }
}
```
  
  

```js
common/SurveyDesign.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';
import { OpenQuestion } from './OpenQuestion.js';
import { RatingQuestion } from './RatingQuestion.js';
import { RankingQuestion } from './RankingQuestion.js';
import { NpsQuestion } from './NpsQuestion.js';
import { LikertQuestion } from './LikertQuestion.js';
import { Contents } from './Contents.js';

export class SurveyDesign {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.addButton = document.createElement('button');
        this.addButton.textContent = 'Add Question';
        this.addButton.className = 'add-question';
        this.addButton.type = 'button';
        
        this.addButton.addEventListener('click', () => {
            const titles = ['What is your name?', 'How old are you?', 'What is your favorite color?', 'Where do you live?', 'What do you do for work?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'question-' + Date.now();
            
            const question = new Question(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addSingleButton = document.createElement('button');
        this.addSingleButton.textContent = 'Add Single Selection';
        this.addSingleButton.className = 'add-single';
        this.addSingleButton.type = 'button';
        
        this.addSingleButton.addEventListener('click', () => {
            const titles = ['What is your favorite color?', 'What is your preferred size?', 'How did you hear about us?', 'What is your gender?', 'What is your age group?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Yes', 'No', 'Maybe'],
                ['Apple', 'Orange', 'Banana', 'Grape']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'single-' + Date.now();
            
            const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addMultiButton = document.createElement('button');
        this.addMultiButton.textContent = 'Add Multi Selection';
        this.addMultiButton.className = 'add-multi';
        this.addMultiButton.type = 'button';
        
        this.addMultiButton.addEventListener('click', () => {
            const titles = ['Which colors do you like?', 'What sizes do you prefer?', 'How did you hear about us?', 'What features do you want?', 'Which topics interest you?'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],
                ['Sports', 'Music', 'Movies', 'Books', 'Travel']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'multi-' + Date.now();
            
            const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addOpenButton = document.createElement('button');
        this.addOpenButton.textContent = 'Add Open Question';
        this.addOpenButton.className = 'add-open';
        this.addOpenButton.type = 'button';
        
        this.addOpenButton.addEventListener('click', () => {
            const titles = ['Tell us about yourself', 'What are your thoughts?', 'Describe your experience', 'Any additional comments?', 'What would you improve?'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'open-' + Date.now();
            
            const question = new OpenQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addRatingButton = document.createElement('button');
        this.addRatingButton.textContent = 'Add Rating';
        this.addRatingButton.className = 'add-rating';
        this.addRatingButton.type = 'button';
        
        this.addRatingButton.addEventListener('click', () => {
            const titles = ['How would you rate our service?', 'Rate your experience', 'How satisfied are you?', 'Rate this product', 'Overall rating'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'rating-' + Date.now();
            
            const question = new RatingQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addRankingButton = document.createElement('button');
        this.addRankingButton.textContent = 'Add Ranking';
        this.addRankingButton.className = 'add-ranking';
        this.addRankingButton.type = 'button';
        
        this.addRankingButton.addEventListener('click', () => {
            const titles = ['Rank your preferences', 'Order by importance', 'Rank these options', 'Prioritize these items', 'Order from best to worst'];
            const allOptions = [
                ['Red', 'Blue', 'Green', 'Yellow', 'Purple'],
                ['Small', 'Medium', 'Large', 'Extra Large'],
                ['Option A', 'Option B', 'Option C', 'Option D'],
                ['Feature 1', 'Feature 2', 'Feature 3', 'Feature 4'],
                ['Sports', 'Music', 'Movies', 'Books', 'Travel']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomOptions = randomOptionsSet.slice(0, 3);
            const uniqueName = 'ranking-' + Date.now();
            
            const question = new RankingQuestion(randomTitle, uniqueName, false, randomOptions);
            this.prependQuestion(question);
        });
        
        this.addNpsButton = document.createElement('button');
        this.addNpsButton.textContent = 'Add NPS';
        this.addNpsButton.className = 'add-nps';
        this.addNpsButton.type = 'button';
        
        this.addNpsButton.addEventListener('click', () => {
            const titles = ['How likely are you to recommend us?', 'Would you recommend our service?', 'How likely are you to refer us to friends?', 'Recommend our product to others?', 'Rate likelihood to recommend'];
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const uniqueName = 'nps-' + Date.now();
            
            const question = new NpsQuestion(randomTitle, uniqueName);
            this.prependQuestion(question);
        });
        
        this.addLikertButton = document.createElement('button');
        this.addLikertButton.textContent = 'Add Likert';
        this.addLikertButton.className = 'add-likert';
        this.addLikertButton.type = 'button';
        
        this.addLikertButton.addEventListener('click', () => {
            const titles = ['Rate the following statements', 'How much do you agree?', 'Please evaluate each item', 'Rate your agreement level', 'Assessment scale'];
            const allOptions = [
                ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'],
                ['Very Poor', 'Poor', 'Fair', 'Good', 'Excellent'],
                ['Never', 'Rarely', 'Sometimes', 'Often', 'Always'],
                ['Very Unsatisfied', 'Unsatisfied', 'Neutral', 'Satisfied', 'Very Satisfied'],
                ['Strongly Oppose', 'Oppose', 'Neutral', 'Support', 'Strongly Support']
            ];
            const allStatements = [
                ['I am satisfied with the service', 'The staff was helpful', 'The process was easy'],
                ['The quality meets expectations', 'The price is reasonable', 'I would recommend this'],
                ['Communication was clear', 'Response time was good', 'The result was satisfactory'],
                ['The interface is user-friendly', 'Features work as expected', 'Performance is reliable'],
                ['Training was comprehensive', 'Support was available', 'Documentation was helpful']
            ];
            
            const randomTitle = titles[Math.floor(Math.random() * titles.length)];
            const randomOptionsSet = allOptions[Math.floor(Math.random() * allOptions.length)];
            const randomStatementsSet = allStatements[Math.floor(Math.random() * allStatements.length)];
            const uniqueName = 'likert-' + Date.now();
            
            const question = new LikertQuestion(randomTitle, uniqueName, false, randomOptionsSet, randomStatementsSet);
            this.prependQuestion(question);
        });
        
        this.saveButton = document.createElement('button');
        this.saveButton.textContent = 'Save';
        this.saveButton.className = 'save';
        this.saveButton.type = 'button';
        
        this.saveButton.addEventListener('click', () => {
            this.saveSurveyData();
        });
        
        this.previewButton = document.createElement('button');
        this.previewButton.textContent = 'Preview';
        this.previewButton.className = 'preview';
        this.previewButton.type = 'button';
        
        this.previewButton.addEventListener('click', () => {
            this.saveSurveyData();
            window.open('preview.html', '_blank');
        });
        
        this.form.appendChild(this.addButton);
        this.form.appendChild(this.addSingleButton);
        this.form.appendChild(this.addMultiButton);
        this.form.appendChild(this.addOpenButton);
        this.form.appendChild(this.addRatingButton);
        this.form.appendChild(this.addRankingButton);
        this.form.appendChild(this.addNpsButton);
        this.form.appendChild(this.addLikertButton);
        this.form.appendChild(this.saveButton);
        this.form.appendChild(this.previewButton);
        
        this.contents = new Contents(formSelector, false);
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.addButton);
    }
    
    saveSurveyData() {
        const questions = [];
        const questionElements = this.form.querySelectorAll('.q');
        
        questionElements.forEach(questionEl => {
            const title = questionEl.querySelector('.q-title').textContent;
            const name = questionEl.id;
            let className = 'Question';
            
            if (questionEl.querySelector('.likert-table')) {
                className = 'LikertQuestion';
            } else if (questionEl.querySelector('.option')) {
                if (questionEl.querySelector('input[type="radio"]')) {
                    if (questionEl.querySelector('.nps-scale')) {
                        className = 'NpsQuestion';
                    } else if (questionEl.querySelector('label.option')) {
                        className = 'RatingQuestion';
                    } else {
                        className = 'SingleSelectionQuestion';
                    }
                } else if (questionEl.querySelector('input[type="checkbox"]')) {
                    className = 'MultiSelectionQuestion';
                } else if (questionEl.querySelector('.option[draggable="true"]')) {
                    className = 'RankingQuestion';
                } else {
                    className = 'RankingQuestion';
                }
            } else if (questionEl.querySelector('input[type="text"], textarea')) {
                className = 'OpenQuestion';
            }
            
            const questionData = {
                className: className,
                title: title,
                name: name
            };
            
            const requiredCheckbox = questionEl.querySelector('.q-required');
            if (requiredCheckbox) {
                questionData.required = requiredCheckbox.checked;
            } else {
                questionData.required = false;
            }
            
            if (className === 'SingleSelectionQuestion' || className === 'MultiSelectionQuestion' || className === 'RankingQuestion') {
                const options = [];
                const optionElements = questionEl.querySelectorAll('.option-text');
                optionElements.forEach(optionEl => {
                    options.push(optionEl.textContent);
                });
                questionData.options = options;
            }
            
            if (className === 'LikertQuestion') {
                const options = [];
                const optionElements = questionEl.querySelectorAll('th .option-text');
                optionElements.forEach(optionEl => {
                    options.push(optionEl.textContent);
                });
                questionData.options = options;
                
                const statements = [];
                const statementElements = questionEl.querySelectorAll('.statement-text');
                statementElements.forEach(statementEl => {
                    statements.push(statementEl.textContent);
                });
                questionData.statements = statements;
            }
            
            if (className === 'OpenQuestion') {
                const isMultilines = questionEl.querySelector('textarea') !== null;
                questionData.isMultilines = isMultilines;
            }
            
            if (className === 'RatingQuestion') {
                const starCount = questionEl.querySelectorAll('label.option').length;
                questionData.starCount = starCount;
            }
            
            questions.push(questionData);
        });
        
        const surveyData = {
            title: this.title,
            questions: questions
        };
        
        localStorage.setItem('data', JSON.stringify(surveyData));
    }
}
```
  
  

```js
common/SurveyPreview.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';
import { OpenQuestion } from './OpenQuestion.js';
import { RatingQuestion } from './RatingQuestion.js';
import { RankingQuestion } from './RankingQuestion.js';
import { NpsQuestion } from './NpsQuestion.js';
import { LikertQuestion } from './LikertQuestion.js';
import { Contents } from './Contents.js';

export class SurveyPreview {
    constructor(formSelector, title) {
        this.formSelector = formSelector;
        this.title = title;
        this.form = document.querySelector(formSelector);
        
        this.loadSurveyData();
        
        this.contents = new Contents(formSelector, true);
    }
    
    prependQuestion(question) {
        this.form.prepend(question.root);
    }
    
    appendQuestion(question) {
        this.form.insertBefore(question.root, this.form.lastElementChild);
    }
    
    loadSurveyData() {
        const data = localStorage.getItem('data');
        if (data) {
            const surveyData = JSON.parse(data);
            
            surveyData.questions.forEach(questionData => {
                let question;
                if (questionData.className === 'SingleSelectionQuestion') {
                    question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'MultiSelectionQuestion') {
                    question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'OpenQuestion') {
                    question = new OpenQuestion(questionData.title, questionData.name, true, questionData.isMultilines || false);
                } else if (questionData.className === 'RatingQuestion') {
                    question = new RatingQuestion(questionData.title, questionData.name, true, questionData.starCount || 5);
                } else if (questionData.className === 'RankingQuestion') {
                    question = new RankingQuestion(questionData.title, questionData.name, true, questionData.options || []);
                } else if (questionData.className === 'NpsQuestion') {
                    question = new NpsQuestion(questionData.title, questionData.name, true);
                } else if (questionData.className === 'LikertQuestion') {
                    question = new LikertQuestion(questionData.title, questionData.name, true, questionData.options || [], questionData.statements || []);
                } else {
                    question = new Question(questionData.title, questionData.name, true);
                }
                
                if (questionData.required) {
                    question.required = questionData.required;
                    question.updateRequired();
                }
                
                this.appendQuestion(question);
            });
        }
    }
}
```
  
  

```css
design.css
body {
    margin: 0;
    padding: 20px;
    font-family: Arial, sans-serif;
    padding-right: 220px;
}

form {
    max-width: 400px;
    margin: 0 auto;
    padding: 20px;
    border: 1px solid #ccc;
    border-radius: 5px;
}

.contents {
    position: fixed;
    top: 0;
    right: 0;
    width: 200px;
    height: 100vh;
    background-color: #f8f9fa;
    border-left: 1px solid #ccc;
    padding: 20px;
    overflow-y: auto;
    z-index: 1000;
}

.contents-item {
    padding: 10px;
    margin-bottom: 5px;
    background-color: white;
    border: 1px solid #ddd;
    border-radius: 3px;
    cursor: pointer;
    font-size: 14px;
    line-height: 1.2;
    word-wrap: break-word;
}

.contents-item:hover {
    background-color: #e9ecef;
}

.contents-item.dragging {
    opacity: 0.5;
}
```
  
  

```html
design.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Design</title>
    <link rel="stylesheet" href="design.css">
</head>
<body>
    <form></form>
    <script type="module" src="design.js"></script>
</body>
</html>
```
  
  

```js
design.js
import { SurveyDesign } from './common/SurveyDesign.js';

console.log('Design page loaded');

const surveyDesign = new SurveyDesign('form', 'Survey Design');
```
  
  

```css
preview.css
body {
    margin: 0;
    padding: 20px;
    font-family: Arial, sans-serif;
    padding-right: 220px;
}

form {
    max-width: 400px;
    margin: 0 auto;
    padding: 20px;
    border: 1px solid #ccc;
    border-radius: 5px;
}

button {
    padding: 10px 20px;
    background-color: #007bff;
    color: white;
    border: none;
    border-radius: 3px;
    cursor: pointer;
}

button:hover {
    background-color: #0056b3;
}

.contents {
    position: fixed;
    top: 0;
    right: 0;
    width: 200px;
    height: 100vh;
    background-color: #f8f9fa;
    border-left: 1px solid #ccc;
    padding: 20px;
    overflow-y: auto;
    z-index: 1000;
}

.contents-item {
    padding: 10px;
    margin-bottom: 5px;
    background-color: white;
    border: 1px solid #ddd;
    border-radius: 3px;
    cursor: pointer;
    font-size: 14px;
    line-height: 1.2;
    word-wrap: break-word;
}

.contents-item:hover {
    background-color: #e9ecef;
}

.contents-item.dragging {
    opacity: 0.5;
}
```
  
  

```html
preview.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Preview</title>
    <link rel="stylesheet" href="preview.css">
</head>
<body>
    <form action="submit">
        <button type="submit">Submit</button>
    </form>
    <script type="module" src="preview.js"></script>
</body>
</html>
```
  
  

```js
preview.js
import { SurveyPreview } from './common/SurveyPreview.js';

console.log('Preview page loaded');

const surveyPreview = new SurveyPreview('form', 'Survey Preview');
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/survey@0.0.1 test
> npx @web-bench/test-util 15
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec test/task-10.spec test/task-11.spec test/task-12.spec test/task-13.spec test/task-14.spec test/task-15.spec 
Running 63 tests using 6 workers
  1) [chromium] › test/task-10.spec.js:39:1 › RankingQuestion preview submit ───────────────────────
    Error: expect(received).toBe(expected) // Object.is equality
    Expected: "1,0,2"
    Received: null
      47 |
      48 |   await interceptNetworkAndAbort(previewPage, async (searchParams) => {
    > 49 |     await expect(searchParams.get(name)).toBe('1,0,2')
         |                                          ^
      50 |   })
      51 |   
      52 |   const item1 = previewPage.locator('.option').nth(0)
        at tests (./task-10.spec.js:49:42)
        at ./util/index.js:25:11
    Error Context: test-results/task-10-RankingQuestion-preview-submit-chromium/error-context.md
  2) [chromium] › test/task-15.spec.js:120:1 › rating validate ─────────────────────────────────────
    Error: expect(received).toBe(expected) // Object.is equality
    Expected: "1"
    Received: null
      128 |
      129 |   await interceptNetworkAndAbort(previewPage, async (searchParams) => {
    > 130 |     await expect(searchParams.get(name)).toBe('1')
          |                                          ^
      131 |   })
      132 |   await submit(previewPage)
      133 |   await expect(previewPage.locator('input[type="radio"]:invalid')).toHaveCount(5)
        at tests (./task-15.spec.js:130:42)
        at ./util/index.js:25:11
    Error: expect.toHaveCount: Target page, context or browser has been closed
      131 |   })
      132 |   await submit(previewPage)
    > 133 |   await expect(previewPage.locator('input[type="radio"]:invalid')).toHaveCount(5)
          |                                                                    ^
      134 |
      135 |   await previewPage.locator('.option').first().click()
      136 |   await previewPage.locator('.option').last().click()
        at ./task-15.spec.js:133:68
    Error Context: test-results/task-15-rating-validate-chromium/error-context.md
  3) [chromium] › test/task-11.spec.js:24:1 › NpsQuestion design to preview ────────────────────────
    Error: expect(locator).toHaveCount(expected) failed
    Locator:  locator('.option')
    Expected: 11
    Received: 22
    Timeout:  5000ms
    Call log:
      - Expect "toHaveCount" with timeout 5000ms
      - waiting for locator('.option')
        9 × locator resolved to 22 elements
          - unexpected value "22"
      27 |   await expect(designPage.locator('.q')).toHaveCount(1)
      28 |   const title = (await designPage.locator('.q-title').textContent()) ?? `${+new Date()}`
    > 29 |   await expect(designPage.locator('.option')).toHaveCount(11)
         |                                               ^
      30 |
      31 |   const previewPagePromise = context.waitForEvent('page')
      32 |   await designPage.locator('.preview').click()
        at ./task-11.spec.js:29:47
    Error Context: test-results/task-11-NpsQuestion-design-to-preview-chromium/error-context.md
  4) [chromium] › test/task-11.spec.js:39:1 › NpsQuestion preview submit ───────────────────────────
    Test timeout of 30000ms exceeded.
    Error: locator.click: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for locator('.option').first()
        - locator resolved to <input value="0" type="radio" class="option" name="nps-1776590136055" id="nps-1776590136055_0"/>
      - attempting click action
        2 × waiting for element to be visible, enabled and stable
          - element is not visible
        - retrying click action
        - waiting 20ms
        2 × waiting for element to be visible, enabled and stable
          - element is not visible
        - retrying click action
          - waiting 100ms
        58 × waiting for element to be visible, enabled and stable
           - element is not visible
         - retrying click action
           - waiting 500ms
      49 |     await expect(searchParams.get(name)).toBe('10')
      50 |   })
    > 51 |   await previewPage.locator('.option').nth(0).click()
         |                                               ^
      52 |   await previewPage.locator('.option').nth(10).click()
      53 |   await submit(previewPage)
      54 | })
        at ./task-11.spec.js:51:47
    Error Context: test-results/task-11-NpsQuestion-preview-submit-chromium/error-context.md
  5) [chromium] › test/task-15.spec.js:91:1 › nps validate ─────────────────────────────────────────
    Test timeout of 30000ms exceeded.
    Error: locator.check: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for locator('.option').first()
        - locator resolved to <input value="0" required="" type="radio" class="option" name="nps-1776590137209" id="nps-1776590137209_0"/>
      - attempting click action
        2 × waiting for element to be visible, enabled and stable
          - element is not visible
        - retrying click action
        - waiting 20ms
        2 × waiting for element to be visible, enabled and stable
          - element is not visible
        - retrying click action
          - waiting 100ms
        58 × waiting for element to be visible, enabled and stable
           - element is not visible
         - retrying click action
           - waiting 500ms
      104 |   await expect(previewPage.locator('input[type="radio"]:invalid')).toHaveCount(11)
      105 |
    > 106 |   await previewPage.locator('.option').first().check()
          |                                                ^
      107 |   await previewPage.locator('.option').last().check()
      108 |   await submit(previewPage)
      109 |   await expect(previewPage.locator('input[type="radio"]:invalid')).toHaveCount(0)
        at ./task-15.spec.js:106:48
    Error Context: test-results/task-15-nps-validate-chromium/error-context.md
  5 failed
    [chromium] › test/task-10.spec.js:39:1 › RankingQuestion preview submit ────────────────────────
    [chromium] › test/task-11.spec.js:24:1 › NpsQuestion design to preview ─────────────────────────
    [chromium] › test/task-11.spec.js:39:1 › NpsQuestion preview submit ────────────────────────────
    [chromium] › test/task-15.spec.js:91:1 › nps validate ──────────────────────────────────────────
    [chromium] › test/task-15.spec.js:120:1 › rating validate ──────────────────────────────────────
  58 passed (32.5s)


			  
			  
