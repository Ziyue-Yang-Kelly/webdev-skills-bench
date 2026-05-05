
	  
# Evaluation Report for Form
  
* Model: deepseek-v4-flash


* Tasks: 20
  
* Exported: 2026/04/28 04:55:55
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 40% |
|pass@2 | 40% |
|error@1 | 5% |
|inputTokens|21431|
|outputTokens|9031|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|init|✅ |- | 392 | 330 |
|task-1|✅ |- | 726 | 188 |
|task-2|✅ |- | 849 | 262 |
|task-3|✅ |- | 1036 | 314 |
|task-4|✅ |- | 1239 | 385 |
|task-5|✅ |- | 1489 | 942 |
|task-6|✅ |- | 1987 | 1018 |
|task-7|✅ |- | 2664 | 1210 |
|task-8|✅ |- | 3300 | 786 |
|task-9|❌ |❌ | 8141 | 3926 |

  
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

        
    
*Request (392 inputTokens):*
        
```json
{
  "files": {},
  "type": "init",
  "task": "Generate a page with HTML/CSS/JS (ES module) files. 'index.js' and 'index.css' are used by 'index.html'. There is a form (action is 'submit') element in page. There is a submit button in the form. Do not add more elements to the form.\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: index.css,index.html,index.js"
}
```
        
        
*Response (330 outputTokens):*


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
    <form action="submit">
        <button type="submit">Submit</button>
    </form>
    <script type="module" src="index.js"></script>
</body>
</html>
```
  
  

```css
index.css
body {
    margin: 0;
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    background-color: #f0f0f0;
    font-family: Arial, sans-serif;
}

form {
    background: white;
    padding: 2rem;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
}

button {
    padding: 0.5rem 1.5rem;
    background-color: #007bff;
    color: white;
    border: none;
    border-radius: 4px;
    cursor: pointer;
    font-size: 1rem;
}

button:hover {
    background-color: #0056b3;
}
```
  
  

```js
index.js
document.querySelector('form').addEventListener('submit', (event) => {
    event.preventDefault();
    console.log('Form submitted');
});
```
  
  





			  
			  

### task-1
				
#### 1st Attempt ✅
        
*Description:*
JS class Question constructor params are: title (string), name (string), and has a member 'root'. 'Question.root' is a fieldset (class 'q', id equals to param name) contains a title legend (class 'q-title') and a body container (class 'q-body'). Save codes to es-module 'common/Question.js' imported by 'index.js'. Create a Question instance (title 'sample empty question') and prepend its root to the form, save codes to 'index.js'.
        

*Screenshot:*
![screenshot-task-1-0](./task-1-1.png)

        
    
*Request (726 inputTokens):*
        
```json
{
  "files": {
    "index.css": "body {\n    margin: 0;\n    display: flex;\n    justify-content: center;\n    align-items: center;\n    min-height: 100vh;\n    background-color: #f0f0f0;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    background: white;\n    padding: 2rem;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0,0,0,0.1);\n}\n\nbutton {\n    padding: 0.5rem 1.5rem;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 4px;\n    cursor: pointer;\n    font-size: 1rem;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "document.querySelector('form').addEventListener('submit', (event) => {\n    event.preventDefault();\n    console.log('Form submitted');\n});"
  },
  "type": "normal",
  "task": "JS class Question constructor params are: title (string), name (string), and has a member 'root'. 'Question.root' is a fieldset (class 'q', id equals to param name) contains a title legend (class 'q-title') and a body container (class 'q-body'). Save codes to es-module 'common/Question.js' imported by 'index.js'. Create a Question instance (title 'sample empty question') and prepend its root to the form, save codes to 'index.js'."
}
```
        
        
*Response (188 outputTokens):*


```js
common/Question.js
export default class Question {
    constructor(title, name) {
        this.title = title;
        this.name = name;
        this.root = document.createElement('fieldset');
        this.root.className = 'q';
        this.root.id = name;
        const legend = document.createElement('legend');
        legend.className = 'q-title';
        legend.textContent = title;
        this.root.appendChild(legend);
        const body = document.createElement('div');
        body.className = 'q-body';
        this.root.appendChild(body);
    }
}
```
  
  

```js
index.js
import Question from './common/Question.js';

document.querySelector('form').addEventListener('submit', (event) => {
    event.preventDefault();
    console.log('Form submitted');
});

const question = new Question('sample empty question', 'sample-empty-question');
document.querySelector('form').prepend(question.root);
```
  
  





			  
			  

### task-2
				
#### 1st Attempt ✅
        
*Description:*
Class SingleSelectionQuestion (file 'common/SingleSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Use radio as selection control whose value is the options index. Create a SingleSelectionQuestion with random title, 'single1' name and 3 random options. Prepend it to the form.
        

*Screenshot:*
![screenshot-task-2-0](./task-2-1.png)

        
    
*Request (849 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export default class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        this.root.appendChild(legend);\n        const body = document.createElement('div');\n        body.className = 'q-body';\n        this.root.appendChild(body);\n    }\n}",
    "index.css": "body {\n    margin: 0;\n    display: flex;\n    justify-content: center;\n    align-items: center;\n    min-height: 100vh;\n    background-color: #f0f0f0;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    background: white;\n    padding: 2rem;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0,0,0,0.1);\n}\n\nbutton {\n    padding: 0.5rem 1.5rem;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 4px;\n    cursor: pointer;\n    font-size: 1rem;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import Question from './common/Question.js';\n\ndocument.querySelector('form').addEventListener('submit', (event) => {\n    event.preventDefault();\n    console.log('Form submitted');\n});\n\nconst question = new Question('sample empty question', 'sample-empty-question');\ndocument.querySelector('form').prepend(question.root);"
  },
  "type": "normal",
  "task": "Class SingleSelectionQuestion (file 'common/SingleSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Use radio as selection control whose value is the options index. Create a SingleSelectionQuestion with random title, 'single1' name and 3 random options. Prepend it to the form."
}
```
        
        
*Response (262 outputTokens):*


```js
common/SingleSelectionQuestion.js
import Question from './Question.js';

export default class SingleSelectionQuestion extends Question {
    constructor(title, name, options) {
        super(title, name);
        this.options = options;
        const body = this.root.querySelector('.q-body');
        options.forEach((option, index) => {
            const label = document.createElement('label');
            label.className = 'q-option';
            const radio = document.createElement('input');
            radio.type = 'radio';
            radio.name = name;
            radio.value = index;
            label.appendChild(radio);
            label.appendChild(document.createTextNode(option));
            body.appendChild(label);
        });
    }
}
```
  
  

```js
index.js
import Question from './common/Question.js';
import SingleSelectionQuestion from './common/SingleSelectionQuestion.js';

document.querySelector('form').addEventListener('submit', (event) => {
    event.preventDefault();
    console.log('Form submitted');
});

const question = new Question('sample empty question', 'sample-empty-question');
document.querySelector('form').prepend(question.root);

const singleQuestion = new SingleSelectionQuestion('Favorite Color', 'single1', ['Red', 'Blue', 'Green']);
document.querySelector('form').prepend(singleQuestion.root);
```
  
  





			  
			  

### task-3
				
#### 1st Attempt ✅
        
*Description:*
Class MultiSelectionQuestion (file 'common/MultiSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Selection control value is the options index. Create a MultipleSelectionQuestion with random title, 'multi1' name and 3 random options. Prepend it to the form.
        

*Screenshot:*
![screenshot-task-3-0](./task-3-1.png)

        
    
*Request (1036 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export default class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        this.root.appendChild(legend);\n        const body = document.createElement('div');\n        body.className = 'q-body';\n        this.root.appendChild(body);\n    }\n}",
    "common/SingleSelectionQuestion.js": "import Question from './Question.js';\n\nexport default class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'q-option';\n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = name;\n            radio.value = index;\n            label.appendChild(radio);\n            label.appendChild(document.createTextNode(option));\n            body.appendChild(label);\n        });\n    }\n}",
    "index.css": "body {\n    margin: 0;\n    display: flex;\n    justify-content: center;\n    align-items: center;\n    min-height: 100vh;\n    background-color: #f0f0f0;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    background: white;\n    padding: 2rem;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0,0,0,0.1);\n}\n\nbutton {\n    padding: 0.5rem 1.5rem;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 4px;\n    cursor: pointer;\n    font-size: 1rem;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import Question from './common/Question.js';\nimport SingleSelectionQuestion from './common/SingleSelectionQuestion.js';\n\ndocument.querySelector('form').addEventListener('submit', (event) => {\n    event.preventDefault();\n    console.log('Form submitted');\n});\n\nconst question = new Question('sample empty question', 'sample-empty-question');\ndocument.querySelector('form').prepend(question.root);\n\nconst singleQuestion = new SingleSelectionQuestion('Favorite Color', 'single1', ['Red', 'Blue', 'Green']);\ndocument.querySelector('form').prepend(singleQuestion.root);"
  },
  "type": "normal",
  "task": "Class MultiSelectionQuestion (file 'common/MultiSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Selection control value is the options index. Create a MultipleSelectionQuestion with random title, 'multi1' name and 3 random options. Prepend it to the form."
}
```
        
        
*Response (314 outputTokens):*


```js
common/MultiSelectionQuestion.js
import Question from './Question.js';

export default class MultiSelectionQuestion extends Question {
    constructor(title, name, options) {
        super(title, name);
        this.options = options;
        const body = this.root.querySelector('.q-body');
        options.forEach((option, index) => {
            const label = document.createElement('label');
            label.className = 'q-option';
            const checkbox = document.createElement('input');
            checkbox.type = 'checkbox';
            checkbox.name = name;
            checkbox.value = index;
            label.appendChild(checkbox);
            label.appendChild(document.createTextNode(option));
            body.appendChild(label);
        });
    }
}
```
  
  

```js
index.js
import Question from './common/Question.js';
import SingleSelectionQuestion from './common/SingleSelectionQuestion.js';
import MultiSelectionQuestion from './common/MultiSelectionQuestion.js';

document.querySelector('form').addEventListener('submit', (event) => {
    event.preventDefault();
    console.log('Form submitted');
});

const question = new Question('sample empty question', 'sample-empty-question');
document.querySelector('form').prepend(question.root);

const singleQuestion = new SingleSelectionQuestion('Favorite Color', 'single1', ['Red', 'Blue', 'Green']);
document.querySelector('form').prepend(singleQuestion.root);

const multiQuestion = new MultiSelectionQuestion('Preferred Programming Languages', 'multi1', ['JavaScript', 'Python', 'TypeScript']);
document.querySelector('form').prepend(multiQuestion.root);
```
  
  





			  
			  

### task-4
				
#### 1st Attempt ✅
        
*Description:*
Class OpenQuestion (file 'common/OpenQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), isMultilines (boolean). Create an OpenQuestion with random title, 'open1' name, single line. Create another OpenQuestion with random title, 'open2' name, multilines. Prepend open1 and open2 to the form.
        

*Screenshot:*
![screenshot-task-4-0](./task-4-1.png)

        
    
*Request (1239 inputTokens):*
        
```json
{
  "files": {
    "common/MultiSelectionQuestion.js": "import Question from './Question.js';\n\nexport default class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'q-option';\n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = name;\n            checkbox.value = index;\n            label.appendChild(checkbox);\n            label.appendChild(document.createTextNode(option));\n            body.appendChild(label);\n        });\n    }\n}",
    "common/Question.js": "export default class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        this.root.appendChild(legend);\n        const body = document.createElement('div');\n        body.className = 'q-body';\n        this.root.appendChild(body);\n    }\n}",
    "common/SingleSelectionQuestion.js": "import Question from './Question.js';\n\nexport default class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'q-option';\n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = name;\n            radio.value = index;\n            label.appendChild(radio);\n            label.appendChild(document.createTextNode(option));\n            body.appendChild(label);\n        });\n    }\n}",
    "index.css": "body {\n    margin: 0;\n    display: flex;\n    justify-content: center;\n    align-items: center;\n    min-height: 100vh;\n    background-color: #f0f0f0;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    background: white;\n    padding: 2rem;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0,0,0,0.1);\n}\n\nbutton {\n    padding: 0.5rem 1.5rem;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 4px;\n    cursor: pointer;\n    font-size: 1rem;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import Question from './common/Question.js';\nimport SingleSelectionQuestion from './common/SingleSelectionQuestion.js';\nimport MultiSelectionQuestion from './common/MultiSelectionQuestion.js';\n\ndocument.querySelector('form').addEventListener('submit', (event) => {\n    event.preventDefault();\n    console.log('Form submitted');\n});\n\nconst question = new Question('sample empty question', 'sample-empty-question');\ndocument.querySelector('form').prepend(question.root);\n\nconst singleQuestion = new SingleSelectionQuestion('Favorite Color', 'single1', ['Red', 'Blue', 'Green']);\ndocument.querySelector('form').prepend(singleQuestion.root);\n\nconst multiQuestion = new MultiSelectionQuestion('Preferred Programming Languages', 'multi1', ['JavaScript', 'Python', 'TypeScript']);\ndocument.querySelector('form').prepend(multiQuestion.root);"
  },
  "type": "normal",
  "task": "Class OpenQuestion (file 'common/OpenQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), isMultilines (boolean). Create an OpenQuestion with random title, 'open1' name, single line. Create another OpenQuestion with random title, 'open2' name, multilines. Prepend open1 and open2 to the form."
}
```
        
        
*Response (385 outputTokens):*


```js
common/OpenQuestion.js
import Question from './Question.js';

export default class OpenQuestion extends Question {
    constructor(title, name, isMultilines) {
        super(title, name);
        const body = this.root.querySelector('.q-body');
        if (isMultilines) {
            const textarea = document.createElement('textarea');
            textarea.name = name;
            textarea.rows = 5;
            textarea.cols = 40;
            body.appendChild(textarea);
        } else {
            const input = document.createElement('input');
            input.type = 'text';
            input.name = name;
            body.appendChild(input);
        }
    }
}
```
  
  

```js
index.js
import Question from './common/Question.js';
import SingleSelectionQuestion from './common/SingleSelectionQuestion.js';
import MultiSelectionQuestion from './common/MultiSelectionQuestion.js';
import OpenQuestion from './common/OpenQuestion.js';

document.querySelector('form').addEventListener('submit', (event) => {
    event.preventDefault();
    console.log('Form submitted');
});

const question = new Question('sample empty question', 'sample-empty-question');
document.querySelector('form').prepend(question.root);

const singleQuestion = new SingleSelectionQuestion('Favorite Color', 'single1', ['Red', 'Blue', 'Green']);
document.querySelector('form').prepend(singleQuestion.root);

const multiQuestion = new MultiSelectionQuestion('Preferred Programming Languages', 'multi1', ['JavaScript', 'Python', 'TypeScript']);
document.querySelector('form').prepend(multiQuestion.root);

const open1 = new OpenQuestion('What is your name?', 'open1', false);
document.querySelector('form').prepend(open1.root);

const open2 = new OpenQuestion('Describe your experience', 'open2', true);
document.querySelector('form').prepend(open2.root);
```
  
  





			  
			  

### task-5
				
#### 1st Attempt ✅
        
*Description:*
Class RatingQuestion (file 'common/RatingQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), starCount (number, default 5). Highlight stars (class 'star') up to the clicked star (class 'active'), and get the rating value (stored in param-named control) from 0 to 1. Create a RatingQuestion with random title, 'rating1' name. Create another RatingQuestion with random title, 'rating2' name, 10 stars. Prepend rating1 and rating2 to the form.
        

*Screenshot:*
![screenshot-task-5-0](./task-5-1.png)

        
    
*Request (1489 inputTokens):*
        
```json
{
  "files": {
    "common/MultiSelectionQuestion.js": "import Question from './Question.js';\n\nexport default class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'q-option';\n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = name;\n            checkbox.value = index;\n            label.appendChild(checkbox);\n            label.appendChild(document.createTextNode(option));\n            body.appendChild(label);\n        });\n    }\n}",
    "common/OpenQuestion.js": "import Question from './Question.js';\n\nexport default class OpenQuestion extends Question {\n    constructor(title, name, isMultilines) {\n        super(title, name);\n        const body = this.root.querySelector('.q-body');\n        if (isMultilines) {\n            const textarea = document.createElement('textarea');\n            textarea.name = name;\n            textarea.rows = 5;\n            textarea.cols = 40;\n            body.appendChild(textarea);\n        } else {\n            const input = document.createElement('input');\n            input.type = 'text';\n            input.name = name;\n            body.appendChild(input);\n        }\n    }\n}",
    "common/Question.js": "export default class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        this.root.appendChild(legend);\n        const body = document.createElement('div');\n        body.className = 'q-body';\n        this.root.appendChild(body);\n    }\n}",
    "common/SingleSelectionQuestion.js": "import Question from './Question.js';\n\nexport default class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'q-option';\n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = name;\n            radio.value = index;\n            label.appendChild(radio);\n            label.appendChild(document.createTextNode(option));\n            body.appendChild(label);\n        });\n    }\n}",
    "index.css": "body {\n    margin: 0;\n    display: flex;\n    justify-content: center;\n    align-items: center;\n    min-height: 100vh;\n    background-color: #f0f0f0;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    background: white;\n    padding: 2rem;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0,0,0,0.1);\n}\n\nbutton {\n    padding: 0.5rem 1.5rem;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 4px;\n    cursor: pointer;\n    font-size: 1rem;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import Question from './common/Question.js';\nimport SingleSelectionQuestion from './common/SingleSelectionQuestion.js';\nimport MultiSelectionQuestion from './common/MultiSelectionQuestion.js';\nimport OpenQuestion from './common/OpenQuestion.js';\n\ndocument.querySelector('form').addEventListener('submit', (event) => {\n    event.preventDefault();\n    console.log('Form submitted');\n});\n\nconst question = new Question('sample empty question', 'sample-empty-question');\ndocument.querySelector('form').prepend(question.root);\n\nconst singleQuestion = new SingleSelectionQuestion('Favorite Color', 'single1', ['Red', 'Blue', 'Green']);\ndocument.querySelector('form').prepend(singleQuestion.root);\n\nconst multiQuestion = new MultiSelectionQuestion('Preferred Programming Languages', 'multi1', ['JavaScript', 'Python', 'TypeScript']);\ndocument.querySelector('form').prepend(multiQuestion.root);\n\nconst open1 = new OpenQuestion('What is your name?', 'open1', false);\ndocument.querySelector('form').prepend(open1.root);\n\nconst open2 = new OpenQuestion('Describe your experience', 'open2', true);\ndocument.querySelector('form').prepend(open2.root);"
  },
  "type": "normal",
  "task": "Class RatingQuestion (file 'common/RatingQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), starCount (number, default 5). Highlight stars (class 'star') up to the clicked star (class 'active'), and get the rating value (stored in param-named control) from 0 to 1. Create a RatingQuestion with random title, 'rating1' name. Create another RatingQuestion with random title, 'rating2' name, 10 stars. Prepend rating1 and rating2 to the form."
}
```
        
        
*Response (942 outputTokens):*


```js
common/RatingQuestion.js
import Question from './Question.js';

export default class RatingQuestion extends Question {
    constructor(title, name, starCount = 5) {
        super(title, name);
        this.starCount = starCount;
        this.rating = 0;
        const body = this.root.querySelector('.q-body');
        const starsContainer = document.createElement('div');
        starsContainer.className = 'stars-container';
        
        for (let i = 0; i < starCount; i++) {
            const star = document.createElement('span');
            star.className = 'star';
            star.textContent = '★';
            star.dataset.index = i;
            star.addEventListener('click', () => {
                this.setRating(i + 1);
            });
            star.addEventListener('mouseenter', () => {
                this.highlightStars(i + 1);
            });
            star.addEventListener('mouseleave', () => {
                this.highlightStars(this.rating);
            });
            starsContainer.appendChild(star);
        }
        
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = name;
        hiddenInput.value = '0';
        this.hiddenInput = hiddenInput;
        
        body.appendChild(starsContainer);
        body.appendChild(hiddenInput);
    }
    
    setRating(value) {
        this.rating = value;
        this.hiddenInput.value = (value / this.starCount).toFixed(2);
        this.highlightStars(value);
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
  
  

```css
index.css
body {
    margin: 0;
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    background-color: #f0f0f0;
    font-family: Arial, sans-serif;
}

form {
    background: white;
    padding: 2rem;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
}

button {
    padding: 0.5rem 1.5rem;
    background-color: #007bff;
    color: white;
    border: none;
    border-radius: 4px;
    cursor: pointer;
    font-size: 1rem;
}

button:hover {
    background-color: #0056b3;
}

.star {
    cursor: pointer;
    font-size: 24px;
    color: #ccc;
    transition: color 0.2s;
}

.star.active {
    color: #ffd700;
}

.stars-container {
    display: flex;
    gap: 4px;
}
```
  
  

```js
index.js
import Question from './common/Question.js';
import SingleSelectionQuestion from './common/SingleSelectionQuestion.js';
import MultiSelectionQuestion from './common/MultiSelectionQuestion.js';
import OpenQuestion from './common/OpenQuestion.js';
import RatingQuestion from './common/RatingQuestion.js';

document.querySelector('form').addEventListener('submit', (event) => {
    event.preventDefault();
    console.log('Form submitted');
});

const question = new Question('sample empty question', 'sample-empty-question');
document.querySelector('form').prepend(question.root);

const singleQuestion = new SingleSelectionQuestion('Favorite Color', 'single1', ['Red', 'Blue', 'Green']);
document.querySelector('form').prepend(singleQuestion.root);

const multiQuestion = new MultiSelectionQuestion('Preferred Programming Languages', 'multi1', ['JavaScript', 'Python', 'TypeScript']);
document.querySelector('form').prepend(multiQuestion.root);

const open1 = new OpenQuestion('What is your name?', 'open1', false);
document.querySelector('form').prepend(open1.root);

const open2 = new OpenQuestion('Describe your experience', 'open2', true);
document.querySelector('form').prepend(open2.root);

const rating1 = new RatingQuestion('Rate your satisfaction', 'rating1');
document.querySelector('form').prepend(rating1.root);

const rating2 = new RatingQuestion('Rate the product quality', 'rating2', 10);
document.querySelector('form').prepend(rating2.root);
```
  
  





			  
			  

### task-6
				
#### 1st Attempt ✅
        
*Description:*
Class RankingQuestion (file 'common/RankingQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Insert after(or before) the target option (class 'ranking-item') when dragging the source option into the target option's bottom (or top) half. Store comma separated option indices in param-named control. Create a RankingQuestion with random title, 'ranking1' name and 3 random options. Prepend it to the form.
        

*Screenshot:*
![screenshot-task-6-0](./task-6-1.png)

        
    
*Request (1987 inputTokens):*
        
```json
{
  "files": {
    "common/MultiSelectionQuestion.js": "import Question from './Question.js';\n\nexport default class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'q-option';\n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = name;\n            checkbox.value = index;\n            label.appendChild(checkbox);\n            label.appendChild(document.createTextNode(option));\n            body.appendChild(label);\n        });\n    }\n}",
    "common/OpenQuestion.js": "import Question from './Question.js';\n\nexport default class OpenQuestion extends Question {\n    constructor(title, name, isMultilines) {\n        super(title, name);\n        const body = this.root.querySelector('.q-body');\n        if (isMultilines) {\n            const textarea = document.createElement('textarea');\n            textarea.name = name;\n            textarea.rows = 5;\n            textarea.cols = 40;\n            body.appendChild(textarea);\n        } else {\n            const input = document.createElement('input');\n            input.type = 'text';\n            input.name = name;\n            body.appendChild(input);\n        }\n    }\n}",
    "common/Question.js": "export default class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        this.root.appendChild(legend);\n        const body = document.createElement('div');\n        body.className = 'q-body';\n        this.root.appendChild(body);\n    }\n}",
    "common/RatingQuestion.js": "import Question from './Question.js';\n\nexport default class RatingQuestion extends Question {\n    constructor(title, name, starCount = 5) {\n        super(title, name);\n        this.starCount = starCount;\n        this.rating = 0;\n        const body = this.root.querySelector('.q-body');\n        const starsContainer = document.createElement('div');\n        starsContainer.className = 'stars-container';\n        \n        for (let i = 0; i < starCount; i++) {\n            const star = document.createElement('span');\n            star.className = 'star';\n            star.textContent = '★';\n            star.dataset.index = i;\n            star.addEventListener('click', () => {\n                this.setRating(i + 1);\n            });\n            star.addEventListener('mouseenter', () => {\n                this.highlightStars(i + 1);\n            });\n            star.addEventListener('mouseleave', () => {\n                this.highlightStars(this.rating);\n            });\n            starsContainer.appendChild(star);\n        }\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = name;\n        hiddenInput.value = '0';\n        this.hiddenInput = hiddenInput;\n        \n        body.appendChild(starsContainer);\n        body.appendChild(hiddenInput);\n    }\n    \n    setRating(value) {\n        this.rating = value;\n        this.hiddenInput.value = (value / this.starCount).toFixed(2);\n        this.highlightStars(value);\n    }\n    \n    highlightStars(count) {\n        const stars = this.root.querySelectorAll('.star');\n        stars.forEach((star, index) => {\n            if (index < count) {\n                star.classList.add('active');\n            } else {\n                star.classList.remove('active');\n            }\n        });\n    }\n}",
    "common/SingleSelectionQuestion.js": "import Question from './Question.js';\n\nexport default class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'q-option';\n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = name;\n            radio.value = index;\n            label.appendChild(radio);\n            label.appendChild(document.createTextNode(option));\n            body.appendChild(label);\n        });\n    }\n}",
    "index.css": "body {\n    margin: 0;\n    display: flex;\n    justify-content: center;\n    align-items: center;\n    min-height: 100vh;\n    background-color: #f0f0f0;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    background: white;\n    padding: 2rem;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0,0,0,0.1);\n}\n\nbutton {\n    padding: 0.5rem 1.5rem;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 4px;\n    cursor: pointer;\n    font-size: 1rem;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}\n\n.star {\n    cursor: pointer;\n    font-size: 24px;\n    color: #ccc;\n    transition: color 0.2s;\n}\n\n.star.active {\n    color: #ffd700;\n}\n\n.stars-container {\n    display: flex;\n    gap: 4px;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import Question from './common/Question.js';\nimport SingleSelectionQuestion from './common/SingleSelectionQuestion.js';\nimport MultiSelectionQuestion from './common/MultiSelectionQuestion.js';\nimport OpenQuestion from './common/OpenQuestion.js';\nimport RatingQuestion from './common/RatingQuestion.js';\n\ndocument.querySelector('form').addEventListener('submit', (event) => {\n    event.preventDefault();\n    console.log('Form submitted');\n});\n\nconst question = new Question('sample empty question', 'sample-empty-question');\ndocument.querySelector('form').prepend(question.root);\n\nconst singleQuestion = new SingleSelectionQuestion('Favorite Color', 'single1', ['Red', 'Blue', 'Green']);\ndocument.querySelector('form').prepend(singleQuestion.root);\n\nconst multiQuestion = new MultiSelectionQuestion('Preferred Programming Languages', 'multi1', ['JavaScript', 'Python', 'TypeScript']);\ndocument.querySelector('form').prepend(multiQuestion.root);\n\nconst open1 = new OpenQuestion('What is your name?', 'open1', false);\ndocument.querySelector('form').prepend(open1.root);\n\nconst open2 = new OpenQuestion('Describe your experience', 'open2', true);\ndocument.querySelector('form').prepend(open2.root);\n\nconst rating1 = new RatingQuestion('Rate your satisfaction', 'rating1');\ndocument.querySelector('form').prepend(rating1.root);\n\nconst rating2 = new RatingQuestion('Rate the product quality', 'rating2', 10);\ndocument.querySelector('form').prepend(rating2.root);"
  },
  "type": "normal",
  "task": "Class RankingQuestion (file 'common/RankingQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Insert after(or before) the target option (class 'ranking-item') when dragging the source option into the target option's bottom (or top) half. Store comma separated option indices in param-named control. Create a RankingQuestion with random title, 'ranking1' name and 3 random options. Prepend it to the form."
}
```
        
        
*Response (1018 outputTokens):*


```js
common/RankingQuestion.js
import Question from './Question.js';

export default class RankingQuestion extends Question {
    constructor(title, name, options) {
        super(title, name);
        this.options = options;
        this.items = [];
        const body = this.root.querySelector('.q-body');
        const list = document.createElement('div');
        list.className = 'ranking-list';
        
        options.forEach((option, index) => {
            const item = document.createElement('div');
            item.className = 'ranking-item';
            item.draggable = true;
            item.dataset.index = index;
            item.textContent = option;
            
            item.addEventListener('dragstart', (e) => {
                e.dataTransfer.setData('text/plain', index);
                item.classList.add('dragging');
            });
            
            item.addEventListener('dragend', () => {
                item.classList.remove('dragging');
                document.querySelectorAll('.ranking-item').forEach(el => el.classList.remove('drag-over-top', 'drag-over-bottom'));
            });
            
            item.addEventListener('dragover', (e) => {
                e.preventDefault();
                const rect = item.getBoundingClientRect();
                const y = e.clientY - rect.top;
                const height = rect.height;
                if (y < height / 2) {
                    item.classList.add('drag-over-top');
                    item.classList.remove('drag-over-bottom');
                } else {
                    item.classList.add('drag-over-bottom');
                    item.classList.remove('drag-over-top');
                }
            });
            
            item.addEventListener('dragleave', () => {
                item.classList.remove('drag-over-top', 'drag-over-bottom');
            });
            
            item.addEventListener('drop', (e) => {
                e.preventDefault();
                const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));
                const targetIndex = parseInt(item.dataset.index);
                const rect = item.getBoundingClientRect();
                const y = e.clientY - rect.top;
                const height = rect.height;
                const insertBefore = y < height / 2;
                
                const sourceItem = list.querySelector(`[data-index="${sourceIndex}"]`);
                if (sourceItem) {
                    if (insertBefore) {
                        list.insertBefore(sourceItem, item);
                    } else {
                        list.insertBefore(sourceItem, item.nextSibling);
                    }
                }
                
                document.querySelectorAll('.ranking-item').forEach(el => el.classList.remove('drag-over-top', 'drag-over-bottom'));
                this.updateHiddenInput();
            });
            
            list.appendChild(item);
            this.items.push(item);
        });
        
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = name;
        hiddenInput.value = options.map((_, i) => i).join(',');
        this.hiddenInput = hiddenInput;
        
        body.appendChild(list);
        body.appendChild(hiddenInput);
    }
    
    updateHiddenInput() {
        const items = this.root.querySelectorAll('.ranking-item');
        const indices = Array.from(items).map(item => item.dataset.index);
        this.hiddenInput.value = indices.join(',');
    }
}
```
  
  

```js
index.js
import Question from './common/Question.js';
import SingleSelectionQuestion from './common/SingleSelectionQuestion.js';
import MultiSelectionQuestion from './common/MultiSelectionQuestion.js';
import OpenQuestion from './common/OpenQuestion.js';
import RatingQuestion from './common/RatingQuestion.js';
import RankingQuestion from './common/RankingQuestion.js';

document.querySelector('form').addEventListener('submit', (event) => {
    event.preventDefault();
    console.log('Form submitted');
});

const question = new Question('sample empty question', 'sample-empty-question');
document.querySelector('form').prepend(question.root);

const singleQuestion = new SingleSelectionQuestion('Favorite Color', 'single1', ['Red', 'Blue', 'Green']);
document.querySelector('form').prepend(singleQuestion.root);

const multiQuestion = new MultiSelectionQuestion('Preferred Programming Languages', 'multi1', ['JavaScript', 'Python', 'TypeScript']);
document.querySelector('form').prepend(multiQuestion.root);

const open1 = new OpenQuestion('What is your name?', 'open1', false);
document.querySelector('form').prepend(open1.root);

const open2 = new OpenQuestion('Describe your experience', 'open2', true);
document.querySelector('form').prepend(open2.root);

const rating1 = new RatingQuestion('Rate your satisfaction', 'rating1');
document.querySelector('form').prepend(rating1.root);

const rating2 = new RatingQuestion('Rate the product quality', 'rating2', 10);
document.querySelector('form').prepend(rating2.root);

const ranking1 = new RankingQuestion('Rank your preferences', 'ranking1', ['Option A', 'Option B', 'Option C']);
document.querySelector('form').prepend(ranking1.root);
```
  
  





			  
			  

### task-7
				
#### 1st Attempt ✅
        
*Description:*
Class NpsQuestion (file 'common/NpsQuestion.js') inherits from Question. Its constructor params are: title (string), name (string). Highlight the clicked score block element (class 'score'), and store score (0-10) in param-named control. Create a NpsQuestion with random title, 'nps1' name. Prepend it to the form.
        

*Screenshot:*
![screenshot-task-7-0](./task-7-1.png)

        
    
*Request (2664 inputTokens):*
        
```json
{
  "files": {
    "common/MultiSelectionQuestion.js": "import Question from './Question.js';\n\nexport default class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'q-option';\n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = name;\n            checkbox.value = index;\n            label.appendChild(checkbox);\n            label.appendChild(document.createTextNode(option));\n            body.appendChild(label);\n        });\n    }\n}",
    "common/OpenQuestion.js": "import Question from './Question.js';\n\nexport default class OpenQuestion extends Question {\n    constructor(title, name, isMultilines) {\n        super(title, name);\n        const body = this.root.querySelector('.q-body');\n        if (isMultilines) {\n            const textarea = document.createElement('textarea');\n            textarea.name = name;\n            textarea.rows = 5;\n            textarea.cols = 40;\n            body.appendChild(textarea);\n        } else {\n            const input = document.createElement('input');\n            input.type = 'text';\n            input.name = name;\n            body.appendChild(input);\n        }\n    }\n}",
    "common/Question.js": "export default class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        this.root.appendChild(legend);\n        const body = document.createElement('div');\n        body.className = 'q-body';\n        this.root.appendChild(body);\n    }\n}",
    "common/RankingQuestion.js": "import Question from './Question.js';\n\nexport default class RankingQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.items = [];\n        const body = this.root.querySelector('.q-body');\n        const list = document.createElement('div');\n        list.className = 'ranking-list';\n        \n        options.forEach((option, index) => {\n            const item = document.createElement('div');\n            item.className = 'ranking-item';\n            item.draggable = true;\n            item.dataset.index = index;\n            item.textContent = option;\n            \n            item.addEventListener('dragstart', (e) => {\n                e.dataTransfer.setData('text/plain', index);\n                item.classList.add('dragging');\n            });\n            \n            item.addEventListener('dragend', () => {\n                item.classList.remove('dragging');\n                document.querySelectorAll('.ranking-item').forEach(el => el.classList.remove('drag-over-top', 'drag-over-bottom'));\n            });\n            \n            item.addEventListener('dragover', (e) => {\n                e.preventDefault();\n                const rect = item.getBoundingClientRect();\n                const y = e.clientY - rect.top;\n                const height = rect.height;\n                if (y < height / 2) {\n                    item.classList.add('drag-over-top');\n                    item.classList.remove('drag-over-bottom');\n                } else {\n                    item.classList.add('drag-over-bottom');\n                    item.classList.remove('drag-over-top');\n                }\n            });\n            \n            item.addEventListener('dragleave', () => {\n                item.classList.remove('drag-over-top', 'drag-over-bottom');\n            });\n            \n            item.addEventListener('drop', (e) => {\n                e.preventDefault();\n                const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));\n                const targetIndex = parseInt(item.dataset.index);\n                const rect = item.getBoundingClientRect();\n                const y = e.clientY - rect.top;\n                const height = rect.height;\n                const insertBefore = y < height / 2;\n                \n                const sourceItem = list.querySelector(`[data-index=\"${sourceIndex}\"]`);\n                if (sourceItem) {\n                    if (insertBefore) {\n                        list.insertBefore(sourceItem, item);\n                    } else {\n                        list.insertBefore(sourceItem, item.nextSibling);\n                    }\n                }\n                \n                document.querySelectorAll('.ranking-item').forEach(el => el.classList.remove('drag-over-top', 'drag-over-bottom'));\n                this.updateHiddenInput();\n            });\n            \n            list.appendChild(item);\n            this.items.push(item);\n        });\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = name;\n        hiddenInput.value = options.map((_, i) => i).join(',');\n        this.hiddenInput = hiddenInput;\n        \n        body.appendChild(list);\n        body.appendChild(hiddenInput);\n    }\n    \n    updateHiddenInput() {\n        const items = this.root.querySelectorAll('.ranking-item');\n        const indices = Array.from(items).map(item => item.dataset.index);\n        this.hiddenInput.value = indices.join(',');\n    }\n}",
    "common/RatingQuestion.js": "import Question from './Question.js';\n\nexport default class RatingQuestion extends Question {\n    constructor(title, name, starCount = 5) {\n        super(title, name);\n        this.starCount = starCount;\n        this.rating = 0;\n        const body = this.root.querySelector('.q-body');\n        const starsContainer = document.createElement('div');\n        starsContainer.className = 'stars-container';\n        \n        for (let i = 0; i < starCount; i++) {\n            const star = document.createElement('span');\n            star.className = 'star';\n            star.textContent = '★';\n            star.dataset.index = i;\n            star.addEventListener('click', () => {\n                this.setRating(i + 1);\n            });\n            star.addEventListener('mouseenter', () => {\n                this.highlightStars(i + 1);\n            });\n            star.addEventListener('mouseleave', () => {\n                this.highlightStars(this.rating);\n            });\n            starsContainer.appendChild(star);\n        }\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = name;\n        hiddenInput.value = '0';\n        this.hiddenInput = hiddenInput;\n        \n        body.appendChild(starsContainer);\n        body.appendChild(hiddenInput);\n    }\n    \n    setRating(value) {\n        this.rating = value;\n        this.hiddenInput.value = (value / this.starCount).toFixed(2);\n        this.highlightStars(value);\n    }\n    \n    highlightStars(count) {\n        const stars = this.root.querySelectorAll('.star');\n        stars.forEach((star, index) => {\n            if (index < count) {\n                star.classList.add('active');\n            } else {\n                star.classList.remove('active');\n            }\n        });\n    }\n}",
    "common/SingleSelectionQuestion.js": "import Question from './Question.js';\n\nexport default class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'q-option';\n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = name;\n            radio.value = index;\n            label.appendChild(radio);\n            label.appendChild(document.createTextNode(option));\n            body.appendChild(label);\n        });\n    }\n}",
    "index.css": "body {\n    margin: 0;\n    display: flex;\n    justify-content: center;\n    align-items: center;\n    min-height: 100vh;\n    background-color: #f0f0f0;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    background: white;\n    padding: 2rem;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0,0,0,0.1);\n}\n\nbutton {\n    padding: 0.5rem 1.5rem;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 4px;\n    cursor: pointer;\n    font-size: 1rem;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}\n\n.star {\n    cursor: pointer;\n    font-size: 24px;\n    color: #ccc;\n    transition: color 0.2s;\n}\n\n.star.active {\n    color: #ffd700;\n}\n\n.stars-container {\n    display: flex;\n    gap: 4px;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import Question from './common/Question.js';\nimport SingleSelectionQuestion from './common/SingleSelectionQuestion.js';\nimport MultiSelectionQuestion from './common/MultiSelectionQuestion.js';\nimport OpenQuestion from './common/OpenQuestion.js';\nimport RatingQuestion from './common/RatingQuestion.js';\nimport RankingQuestion from './common/RankingQuestion.js';\n\ndocument.querySelector('form').addEventListener('submit', (event) => {\n    event.preventDefault();\n    console.log('Form submitted');\n});\n\nconst question = new Question('sample empty question', 'sample-empty-question');\ndocument.querySelector('form').prepend(question.root);\n\nconst singleQuestion = new SingleSelectionQuestion('Favorite Color', 'single1', ['Red', 'Blue', 'Green']);\ndocument.querySelector('form').prepend(singleQuestion.root);\n\nconst multiQuestion = new MultiSelectionQuestion('Preferred Programming Languages', 'multi1', ['JavaScript', 'Python', 'TypeScript']);\ndocument.querySelector('form').prepend(multiQuestion.root);\n\nconst open1 = new OpenQuestion('What is your name?', 'open1', false);\ndocument.querySelector('form').prepend(open1.root);\n\nconst open2 = new OpenQuestion('Describe your experience', 'open2', true);\ndocument.querySelector('form').prepend(open2.root);\n\nconst rating1 = new RatingQuestion('Rate your satisfaction', 'rating1');\ndocument.querySelector('form').prepend(rating1.root);\n\nconst rating2 = new RatingQuestion('Rate the product quality', 'rating2', 10);\ndocument.querySelector('form').prepend(rating2.root);\n\nconst ranking1 = new RankingQuestion('Rank your preferences', 'ranking1', ['Option A', 'Option B', 'Option C']);\ndocument.querySelector('form').prepend(ranking1.root);"
  },
  "type": "normal",
  "task": "Class NpsQuestion (file 'common/NpsQuestion.js') inherits from Question. Its constructor params are: title (string), name (string). Highlight the clicked score block element (class 'score'), and store score (0-10) in param-named control. Create a NpsQuestion with random title, 'nps1' name. Prepend it to the form."
}
```
        
        
*Response (1210 outputTokens):*


```js
common/NpsQuestion.js
import Question from './Question.js';

export default class NpsQuestion extends Question {
    constructor(title, name) {
        super(title, name);
        const body = this.root.querySelector('.q-body');
        const container = document.createElement('div');
        container.className = 'nps-container';
        
        const labels = document.createElement('div');
        labels.className = 'nps-labels';
        const leftLabel = document.createElement('span');
        leftLabel.textContent = 'Not likely';
        const rightLabel = document.createElement('span');
        rightLabel.textContent = 'Extremely likely';
        labels.appendChild(leftLabel);
        labels.appendChild(rightLabel);
        
        const scoresContainer = document.createElement('div');
        scoresContainer.className = 'nps-scores';
        
        for (let i = 0; i <= 10; i++) {
            const score = document.createElement('div');
            score.className = 'score';
            score.textContent = i;
            score.dataset.value = i;
            
            score.addEventListener('click', () => {
                const allScores = scoresContainer.querySelectorAll('.score');
                allScores.forEach(s => s.classList.remove('active'));
                score.classList.add('active');
                this.hiddenInput.value = i;
            });
            
            scoresContainer.appendChild(score);
        }
        
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = name;
        hiddenInput.value = '';
        this.hiddenInput = hiddenInput;
        
        container.appendChild(labels);
        container.appendChild(scoresContainer);
        body.appendChild(container);
        body.appendChild(hiddenInput);
    }
}
```
  
  

```css
index.css
body {
    margin: 0;
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    background-color: #f0f0f0;
    font-family: Arial, sans-serif;
}

form {
    background: white;
    padding: 2rem;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
}

button {
    padding: 0.5rem 1.5rem;
    background-color: #007bff;
    color: white;
    border: none;
    border-radius: 4px;
    cursor: pointer;
    font-size: 1rem;
}

button:hover {
    background-color: #0056b3;
}

.star {
    cursor: pointer;
    font-size: 24px;
    color: #ccc;
    transition: color 0.2s;
}

.star.active {
    color: #ffd700;
}

.stars-container {
    display: flex;
    gap: 4px;
}

.nps-container {
    display: flex;
    flex-direction: column;
    gap: 8px;
}

.nps-labels {
    display: flex;
    justify-content: space-between;
    font-size: 12px;
    color: #666;
}

.nps-scores {
    display: flex;
    gap: 4px;
}

.score {
    width: 32px;
    height: 32px;
    display: flex;
    align-items: center;
    justify-content: center;
    border: 1px solid #ccc;
    border-radius: 4px;
    cursor: pointer;
    font-size: 14px;
    transition: background-color 0.2s, color 0.2s;
}

.score:hover {
    background-color: #e0e0e0;
}

.score.active {
    background-color: #007bff;
    color: white;
    border-color: #007bff;
}
```
  
  

```js
index.js
import Question from './common/Question.js';
import SingleSelectionQuestion from './common/SingleSelectionQuestion.js';
import MultiSelectionQuestion from './common/MultiSelectionQuestion.js';
import OpenQuestion from './common/OpenQuestion.js';
import RatingQuestion from './common/RatingQuestion.js';
import RankingQuestion from './common/RankingQuestion.js';
import NpsQuestion from './common/NpsQuestion.js';

document.querySelector('form').addEventListener('submit', (event) => {
    event.preventDefault();
    console.log('Form submitted');
});

const question = new Question('sample empty question', 'sample-empty-question');
document.querySelector('form').prepend(question.root);

const singleQuestion = new SingleSelectionQuestion('Favorite Color', 'single1', ['Red', 'Blue', 'Green']);
document.querySelector('form').prepend(singleQuestion.root);

const multiQuestion = new MultiSelectionQuestion('Preferred Programming Languages', 'multi1', ['JavaScript', 'Python', 'TypeScript']);
document.querySelector('form').prepend(multiQuestion.root);

const open1 = new OpenQuestion('What is your name?', 'open1', false);
document.querySelector('form').prepend(open1.root);

const open2 = new OpenQuestion('Describe your experience', 'open2', true);
document.querySelector('form').prepend(open2.root);

const rating1 = new RatingQuestion('Rate your satisfaction', 'rating1');
document.querySelector('form').prepend(rating1.root);

const rating2 = new RatingQuestion('Rate the product quality', 'rating2', 10);
document.querySelector('form').prepend(rating2.root);

const ranking1 = new RankingQuestion('Rank your preferences', 'ranking1', ['Option A', 'Option B', 'Option C']);
document.querySelector('form').prepend(ranking1.root);

const nps1 = new NpsQuestion('How likely are you to recommend us?', 'nps1');
document.querySelector('form').prepend(nps1.root);
```
  
  





			  
			  

### task-8
				
#### 1st Attempt ✅
        
*Description:*
Class LikertQuestion (file 'common/LikertQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array), statements (string array). LikertQuestion is a table whose each row represents a statement (single selection), and each column is a radio option. Store each statement selection value in the control whose name is like {param-name}_{statement-index}. Create a LikertQuestion with random title, 'likert1' name, 5 random options, 3 statements. Prepend it to the form.
        

*Screenshot:*
![screenshot-task-8-0](./task-8-1.png)

        
    
*Request (3300 inputTokens):*
        
```json
{
  "files": {
    "common/MultiSelectionQuestion.js": "import Question from './Question.js';\n\nexport default class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'q-option';\n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = name;\n            checkbox.value = index;\n            label.appendChild(checkbox);\n            label.appendChild(document.createTextNode(option));\n            body.appendChild(label);\n        });\n    }\n}",
    "common/NpsQuestion.js": "import Question from './Question.js';\n\nexport default class NpsQuestion extends Question {\n    constructor(title, name) {\n        super(title, name);\n        const body = this.root.querySelector('.q-body');\n        const container = document.createElement('div');\n        container.className = 'nps-container';\n        \n        const labels = document.createElement('div');\n        labels.className = 'nps-labels';\n        const leftLabel = document.createElement('span');\n        leftLabel.textContent = 'Not likely';\n        const rightLabel = document.createElement('span');\n        rightLabel.textContent = 'Extremely likely';\n        labels.appendChild(leftLabel);\n        labels.appendChild(rightLabel);\n        \n        const scoresContainer = document.createElement('div');\n        scoresContainer.className = 'nps-scores';\n        \n        for (let i = 0; i <= 10; i++) {\n            const score = document.createElement('div');\n            score.className = 'score';\n            score.textContent = i;\n            score.dataset.value = i;\n            \n            score.addEventListener('click', () => {\n                const allScores = scoresContainer.querySelectorAll('.score');\n                allScores.forEach(s => s.classList.remove('active'));\n                score.classList.add('active');\n                this.hiddenInput.value = i;\n            });\n            \n            scoresContainer.appendChild(score);\n        }\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = name;\n        hiddenInput.value = '';\n        this.hiddenInput = hiddenInput;\n        \n        container.appendChild(labels);\n        container.appendChild(scoresContainer);\n        body.appendChild(container);\n        body.appendChild(hiddenInput);\n    }\n}",
    "common/OpenQuestion.js": "import Question from './Question.js';\n\nexport default class OpenQuestion extends Question {\n    constructor(title, name, isMultilines) {\n        super(title, name);\n        const body = this.root.querySelector('.q-body');\n        if (isMultilines) {\n            const textarea = document.createElement('textarea');\n            textarea.name = name;\n            textarea.rows = 5;\n            textarea.cols = 40;\n            body.appendChild(textarea);\n        } else {\n            const input = document.createElement('input');\n            input.type = 'text';\n            input.name = name;\n            body.appendChild(input);\n        }\n    }\n}",
    "common/Question.js": "export default class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        this.root.appendChild(legend);\n        const body = document.createElement('div');\n        body.className = 'q-body';\n        this.root.appendChild(body);\n    }\n}",
    "common/RankingQuestion.js": "import Question from './Question.js';\n\nexport default class RankingQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.items = [];\n        const body = this.root.querySelector('.q-body');\n        const list = document.createElement('div');\n        list.className = 'ranking-list';\n        \n        options.forEach((option, index) => {\n            const item = document.createElement('div');\n            item.className = 'ranking-item';\n            item.draggable = true;\n            item.dataset.index = index;\n            item.textContent = option;\n            \n            item.addEventListener('dragstart', (e) => {\n                e.dataTransfer.setData('text/plain', index);\n                item.classList.add('dragging');\n            });\n            \n            item.addEventListener('dragend', () => {\n                item.classList.remove('dragging');\n                document.querySelectorAll('.ranking-item').forEach(el => el.classList.remove('drag-over-top', 'drag-over-bottom'));\n            });\n            \n            item.addEventListener('dragover', (e) => {\n                e.preventDefault();\n                const rect = item.getBoundingClientRect();\n                const y = e.clientY - rect.top;\n                const height = rect.height;\n                if (y < height / 2) {\n                    item.classList.add('drag-over-top');\n                    item.classList.remove('drag-over-bottom');\n                } else {\n                    item.classList.add('drag-over-bottom');\n                    item.classList.remove('drag-over-top');\n                }\n            });\n            \n            item.addEventListener('dragleave', () => {\n                item.classList.remove('drag-over-top', 'drag-over-bottom');\n            });\n            \n            item.addEventListener('drop', (e) => {\n                e.preventDefault();\n                const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));\n                const targetIndex = parseInt(item.dataset.index);\n                const rect = item.getBoundingClientRect();\n                const y = e.clientY - rect.top;\n                const height = rect.height;\n                const insertBefore = y < height / 2;\n                \n                const sourceItem = list.querySelector(`[data-index=\"${sourceIndex}\"]`);\n                if (sourceItem) {\n                    if (insertBefore) {\n                        list.insertBefore(sourceItem, item);\n                    } else {\n                        list.insertBefore(sourceItem, item.nextSibling);\n                    }\n                }\n                \n                document.querySelectorAll('.ranking-item').forEach(el => el.classList.remove('drag-over-top', 'drag-over-bottom'));\n                this.updateHiddenInput();\n            });\n            \n            list.appendChild(item);\n            this.items.push(item);\n        });\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = name;\n        hiddenInput.value = options.map((_, i) => i).join(',');\n        this.hiddenInput = hiddenInput;\n        \n        body.appendChild(list);\n        body.appendChild(hiddenInput);\n    }\n    \n    updateHiddenInput() {\n        const items = this.root.querySelectorAll('.ranking-item');\n        const indices = Array.from(items).map(item => item.dataset.index);\n        this.hiddenInput.value = indices.join(',');\n    }\n}",
    "common/RatingQuestion.js": "import Question from './Question.js';\n\nexport default class RatingQuestion extends Question {\n    constructor(title, name, starCount = 5) {\n        super(title, name);\n        this.starCount = starCount;\n        this.rating = 0;\n        const body = this.root.querySelector('.q-body');\n        const starsContainer = document.createElement('div');\n        starsContainer.className = 'stars-container';\n        \n        for (let i = 0; i < starCount; i++) {\n            const star = document.createElement('span');\n            star.className = 'star';\n            star.textContent = '★';\n            star.dataset.index = i;\n            star.addEventListener('click', () => {\n                this.setRating(i + 1);\n            });\n            star.addEventListener('mouseenter', () => {\n                this.highlightStars(i + 1);\n            });\n            star.addEventListener('mouseleave', () => {\n                this.highlightStars(this.rating);\n            });\n            starsContainer.appendChild(star);\n        }\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = name;\n        hiddenInput.value = '0';\n        this.hiddenInput = hiddenInput;\n        \n        body.appendChild(starsContainer);\n        body.appendChild(hiddenInput);\n    }\n    \n    setRating(value) {\n        this.rating = value;\n        this.hiddenInput.value = (value / this.starCount).toFixed(2);\n        this.highlightStars(value);\n    }\n    \n    highlightStars(count) {\n        const stars = this.root.querySelectorAll('.star');\n        stars.forEach((star, index) => {\n            if (index < count) {\n                star.classList.add('active');\n            } else {\n                star.classList.remove('active');\n            }\n        });\n    }\n}",
    "common/SingleSelectionQuestion.js": "import Question from './Question.js';\n\nexport default class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'q-option';\n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = name;\n            radio.value = index;\n            label.appendChild(radio);\n            label.appendChild(document.createTextNode(option));\n            body.appendChild(label);\n        });\n    }\n}",
    "index.css": "body {\n    margin: 0;\n    display: flex;\n    justify-content: center;\n    align-items: center;\n    min-height: 100vh;\n    background-color: #f0f0f0;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    background: white;\n    padding: 2rem;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0,0,0,0.1);\n}\n\nbutton {\n    padding: 0.5rem 1.5rem;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 4px;\n    cursor: pointer;\n    font-size: 1rem;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}\n\n.star {\n    cursor: pointer;\n    font-size: 24px;\n    color: #ccc;\n    transition: color 0.2s;\n}\n\n.star.active {\n    color: #ffd700;\n}\n\n.stars-container {\n    display: flex;\n    gap: 4px;\n}\n\n.nps-container {\n    display: flex;\n    flex-direction: column;\n    gap: 8px;\n}\n\n.nps-labels {\n    display: flex;\n    justify-content: space-between;\n    font-size: 12px;\n    color: #666;\n}\n\n.nps-scores {\n    display: flex;\n    gap: 4px;\n}\n\n.score {\n    width: 32px;\n    height: 32px;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    border: 1px solid #ccc;\n    border-radius: 4px;\n    cursor: pointer;\n    font-size: 14px;\n    transition: background-color 0.2s, color 0.2s;\n}\n\n.score:hover {\n    background-color: #e0e0e0;\n}\n\n.score.active {\n    background-color: #007bff;\n    color: white;\n    border-color: #007bff;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import Question from './common/Question.js';\nimport SingleSelectionQuestion from './common/SingleSelectionQuestion.js';\nimport MultiSelectionQuestion from './common/MultiSelectionQuestion.js';\nimport OpenQuestion from './common/OpenQuestion.js';\nimport RatingQuestion from './common/RatingQuestion.js';\nimport RankingQuestion from './common/RankingQuestion.js';\nimport NpsQuestion from './common/NpsQuestion.js';\n\ndocument.querySelector('form').addEventListener('submit', (event) => {\n    event.preventDefault();\n    console.log('Form submitted');\n});\n\nconst question = new Question('sample empty question', 'sample-empty-question');\ndocument.querySelector('form').prepend(question.root);\n\nconst singleQuestion = new SingleSelectionQuestion('Favorite Color', 'single1', ['Red', 'Blue', 'Green']);\ndocument.querySelector('form').prepend(singleQuestion.root);\n\nconst multiQuestion = new MultiSelectionQuestion('Preferred Programming Languages', 'multi1', ['JavaScript', 'Python', 'TypeScript']);\ndocument.querySelector('form').prepend(multiQuestion.root);\n\nconst open1 = new OpenQuestion('What is your name?', 'open1', false);\ndocument.querySelector('form').prepend(open1.root);\n\nconst open2 = new OpenQuestion('Describe your experience', 'open2', true);\ndocument.querySelector('form').prepend(open2.root);\n\nconst rating1 = new RatingQuestion('Rate your satisfaction', 'rating1');\ndocument.querySelector('form').prepend(rating1.root);\n\nconst rating2 = new RatingQuestion('Rate the product quality', 'rating2', 10);\ndocument.querySelector('form').prepend(rating2.root);\n\nconst ranking1 = new RankingQuestion('Rank your preferences', 'ranking1', ['Option A', 'Option B', 'Option C']);\ndocument.querySelector('form').prepend(ranking1.root);\n\nconst nps1 = new NpsQuestion('How likely are you to recommend us?', 'nps1');\ndocument.querySelector('form').prepend(nps1.root);"
  },
  "type": "normal",
  "task": "Class LikertQuestion (file 'common/LikertQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array), statements (string array). LikertQuestion is a table whose each row represents a statement (single selection), and each column is a radio option. Store each statement selection value in the control whose name is like {param-name}_{statement-index}. Create a LikertQuestion with random title, 'likert1' name, 5 random options, 3 statements. Prepend it to the form."
}
```
        
        
*Response (786 outputTokens):*


```js
common/LikertQuestion.js
import Question from './Question.js';

export default class LikertQuestion extends Question {
    constructor(title, name, options, statements) {
        super(title, name);
        this.options = options;
        this.statements = statements;
        const body = this.root.querySelector('.q-body');
        const table = document.createElement('table');
        table.className = 'likert-table';
        
        const headerRow = document.createElement('tr');
        const emptyHeader = document.createElement('th');
        headerRow.appendChild(emptyHeader);
        options.forEach(option => {
            const th = document.createElement('th');
            th.textContent = option;
            headerRow.appendChild(th);
        });
        table.appendChild(headerRow);
        
        statements.forEach((statement, statementIndex) => {
            const row = document.createElement('tr');
            const statementCell = document.createElement('td');
            statementCell.textContent = statement;
            row.appendChild(statementCell);
            
            options.forEach((option, optionIndex) => {
                const cell = document.createElement('td');
                const radio = document.createElement('input');
                radio.type = 'radio';
                radio.name = `${name}_${statementIndex}`;
                radio.value = optionIndex;
                cell.appendChild(radio);
                row.appendChild(cell);
            });
            
            table.appendChild(row);
        });
        
        body.appendChild(table);
    }
}
```
  
  

```js
index.js
import Question from './common/Question.js';
import SingleSelectionQuestion from './common/SingleSelectionQuestion.js';
import MultiSelectionQuestion from './common/MultiSelectionQuestion.js';
import OpenQuestion from './common/OpenQuestion.js';
import RatingQuestion from './common/RatingQuestion.js';
import RankingQuestion from './common/RankingQuestion.js';
import NpsQuestion from './common/NpsQuestion.js';
import LikertQuestion from './common/LikertQuestion.js';

document.querySelector('form').addEventListener('submit', (event) => {
    event.preventDefault();
    console.log('Form submitted');
});

const question = new Question('sample empty question', 'sample-empty-question');
document.querySelector('form').prepend(question.root);

const singleQuestion = new SingleSelectionQuestion('Favorite Color', 'single1', ['Red', 'Blue', 'Green']);
document.querySelector('form').prepend(singleQuestion.root);

const multiQuestion = new MultiSelectionQuestion('Preferred Programming Languages', 'multi1', ['JavaScript', 'Python', 'TypeScript']);
document.querySelector('form').prepend(multiQuestion.root);

const open1 = new OpenQuestion('What is your name?', 'open1', false);
document.querySelector('form').prepend(open1.root);

const open2 = new OpenQuestion('Describe your experience', 'open2', true);
document.querySelector('form').prepend(open2.root);

const rating1 = new RatingQuestion('Rate your satisfaction', 'rating1');
document.querySelector('form').prepend(rating1.root);

const rating2 = new RatingQuestion('Rate the product quality', 'rating2', 10);
document.querySelector('form').prepend(rating2.root);

const ranking1 = new RankingQuestion('Rank your preferences', 'ranking1', ['Option A', 'Option B', 'Option C']);
document.querySelector('form').prepend(ranking1.root);

const nps1 = new NpsQuestion('How likely are you to recommend us?', 'nps1');
document.querySelector('form').prepend(nps1.root);

const likert1 = new LikertQuestion('Rate your agreement', 'likert1', ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'], ['Statement 1', 'Statement 2', 'Statement 3']);
document.querySelector('form').prepend(likert1.root);
```
  
  





			  
			  

### task-9
				
#### 1st Attempt ❌
        
*Description:*
Add questions contents(class 'contents') panel fixed at the right side of the page. Contents can not cover any question content. Each contents item (class 'contents-item') has the text from the associated question's title. Click each contents item to scroll page to the associated question. Update contents after each new question inserted to the form. Save codes to 'common/Contents.js'.
        

*Screenshot:*
![screenshot-task-9-0](./task-9-1.png)

        
    
*Request (3629 inputTokens):*
        
```json
{
  "files": {
    "common/LikertQuestion.js": "import Question from './Question.js';\n\nexport default class LikertQuestion extends Question {\n    constructor(title, name, options, statements) {\n        super(title, name);\n        this.options = options;\n        this.statements = statements;\n        const body = this.root.querySelector('.q-body');\n        const table = document.createElement('table');\n        table.className = 'likert-table';\n        \n        const headerRow = document.createElement('tr');\n        const emptyHeader = document.createElement('th');\n        headerRow.appendChild(emptyHeader);\n        options.forEach(option => {\n            const th = document.createElement('th');\n            th.textContent = option;\n            headerRow.appendChild(th);\n        });\n        table.appendChild(headerRow);\n        \n        statements.forEach((statement, statementIndex) => {\n            const row = document.createElement('tr');\n            const statementCell = document.createElement('td');\n            statementCell.textContent = statement;\n            row.appendChild(statementCell);\n            \n            options.forEach((option, optionIndex) => {\n                const cell = document.createElement('td');\n                const radio = document.createElement('input');\n                radio.type = 'radio';\n                radio.name = `${name}_${statementIndex}`;\n                radio.value = optionIndex;\n                cell.appendChild(radio);\n                row.appendChild(cell);\n            });\n            \n            table.appendChild(row);\n        });\n        \n        body.appendChild(table);\n    }\n}",
    "common/MultiSelectionQuestion.js": "import Question from './Question.js';\n\nexport default class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'q-option';\n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = name;\n            checkbox.value = index;\n            label.appendChild(checkbox);\n            label.appendChild(document.createTextNode(option));\n            body.appendChild(label);\n        });\n    }\n}",
    "common/NpsQuestion.js": "import Question from './Question.js';\n\nexport default class NpsQuestion extends Question {\n    constructor(title, name) {\n        super(title, name);\n        const body = this.root.querySelector('.q-body');\n        const container = document.createElement('div');\n        container.className = 'nps-container';\n        \n        const labels = document.createElement('div');\n        labels.className = 'nps-labels';\n        const leftLabel = document.createElement('span');\n        leftLabel.textContent = 'Not likely';\n        const rightLabel = document.createElement('span');\n        rightLabel.textContent = 'Extremely likely';\n        labels.appendChild(leftLabel);\n        labels.appendChild(rightLabel);\n        \n        const scoresContainer = document.createElement('div');\n        scoresContainer.className = 'nps-scores';\n        \n        for (let i = 0; i <= 10; i++) {\n            const score = document.createElement('div');\n            score.className = 'score';\n            score.textContent = i;\n            score.dataset.value = i;\n            \n            score.addEventListener('click', () => {\n                const allScores = scoresContainer.querySelectorAll('.score');\n                allScores.forEach(s => s.classList.remove('active'));\n                score.classList.add('active');\n                this.hiddenInput.value = i;\n            });\n            \n            scoresContainer.appendChild(score);\n        }\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = name;\n        hiddenInput.value = '';\n        this.hiddenInput = hiddenInput;\n        \n        container.appendChild(labels);\n        container.appendChild(scoresContainer);\n        body.appendChild(container);\n        body.appendChild(hiddenInput);\n    }\n}",
    "common/OpenQuestion.js": "import Question from './Question.js';\n\nexport default class OpenQuestion extends Question {\n    constructor(title, name, isMultilines) {\n        super(title, name);\n        const body = this.root.querySelector('.q-body');\n        if (isMultilines) {\n            const textarea = document.createElement('textarea');\n            textarea.name = name;\n            textarea.rows = 5;\n            textarea.cols = 40;\n            body.appendChild(textarea);\n        } else {\n            const input = document.createElement('input');\n            input.type = 'text';\n            input.name = name;\n            body.appendChild(input);\n        }\n    }\n}",
    "common/Question.js": "export default class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        this.root.appendChild(legend);\n        const body = document.createElement('div');\n        body.className = 'q-body';\n        this.root.appendChild(body);\n    }\n}",
    "common/RankingQuestion.js": "import Question from './Question.js';\n\nexport default class RankingQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.items = [];\n        const body = this.root.querySelector('.q-body');\n        const list = document.createElement('div');\n        list.className = 'ranking-list';\n        \n        options.forEach((option, index) => {\n            const item = document.createElement('div');\n            item.className = 'ranking-item';\n            item.draggable = true;\n            item.dataset.index = index;\n            item.textContent = option;\n            \n            item.addEventListener('dragstart', (e) => {\n                e.dataTransfer.setData('text/plain', index);\n                item.classList.add('dragging');\n            });\n            \n            item.addEventListener('dragend', () => {\n                item.classList.remove('dragging');\n                document.querySelectorAll('.ranking-item').forEach(el => el.classList.remove('drag-over-top', 'drag-over-bottom'));\n            });\n            \n            item.addEventListener('dragover', (e) => {\n                e.preventDefault();\n                const rect = item.getBoundingClientRect();\n                const y = e.clientY - rect.top;\n                const height = rect.height;\n                if (y < height / 2) {\n                    item.classList.add('drag-over-top');\n                    item.classList.remove('drag-over-bottom');\n                } else {\n                    item.classList.add('drag-over-bottom');\n                    item.classList.remove('drag-over-top');\n                }\n            });\n            \n            item.addEventListener('dragleave', () => {\n                item.classList.remove('drag-over-top', 'drag-over-bottom');\n            });\n            \n            item.addEventListener('drop', (e) => {\n                e.preventDefault();\n                const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));\n                const targetIndex = parseInt(item.dataset.index);\n                const rect = item.getBoundingClientRect();\n                const y = e.clientY - rect.top;\n                const height = rect.height;\n                const insertBefore = y < height / 2;\n                \n                const sourceItem = list.querySelector(`[data-index=\"${sourceIndex}\"]`);\n                if (sourceItem) {\n                    if (insertBefore) {\n                        list.insertBefore(sourceItem, item);\n                    } else {\n                        list.insertBefore(sourceItem, item.nextSibling);\n                    }\n                }\n                \n                document.querySelectorAll('.ranking-item').forEach(el => el.classList.remove('drag-over-top', 'drag-over-bottom'));\n                this.updateHiddenInput();\n            });\n            \n            list.appendChild(item);\n            this.items.push(item);\n        });\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = name;\n        hiddenInput.value = options.map((_, i) => i).join(',');\n        this.hiddenInput = hiddenInput;\n        \n        body.appendChild(list);\n        body.appendChild(hiddenInput);\n    }\n    \n    updateHiddenInput() {\n        const items = this.root.querySelectorAll('.ranking-item');\n        const indices = Array.from(items).map(item => item.dataset.index);\n        this.hiddenInput.value = indices.join(',');\n    }\n}",
    "common/RatingQuestion.js": "import Question from './Question.js';\n\nexport default class RatingQuestion extends Question {\n    constructor(title, name, starCount = 5) {\n        super(title, name);\n        this.starCount = starCount;\n        this.rating = 0;\n        const body = this.root.querySelector('.q-body');\n        const starsContainer = document.createElement('div');\n        starsContainer.className = 'stars-container';\n        \n        for (let i = 0; i < starCount; i++) {\n            const star = document.createElement('span');\n            star.className = 'star';\n            star.textContent = '★';\n            star.dataset.index = i;\n            star.addEventListener('click', () => {\n                this.setRating(i + 1);\n            });\n            star.addEventListener('mouseenter', () => {\n                this.highlightStars(i + 1);\n            });\n            star.addEventListener('mouseleave', () => {\n                this.highlightStars(this.rating);\n            });\n            starsContainer.appendChild(star);\n        }\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = name;\n        hiddenInput.value = '0';\n        this.hiddenInput = hiddenInput;\n        \n        body.appendChild(starsContainer);\n        body.appendChild(hiddenInput);\n    }\n    \n    setRating(value) {\n        this.rating = value;\n        this.hiddenInput.value = (value / this.starCount).toFixed(2);\n        this.highlightStars(value);\n    }\n    \n    highlightStars(count) {\n        const stars = this.root.querySelectorAll('.star');\n        stars.forEach((star, index) => {\n            if (index < count) {\n                star.classList.add('active');\n            } else {\n                star.classList.remove('active');\n            }\n        });\n    }\n}",
    "common/SingleSelectionQuestion.js": "import Question from './Question.js';\n\nexport default class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'q-option';\n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = name;\n            radio.value = index;\n            label.appendChild(radio);\n            label.appendChild(document.createTextNode(option));\n            body.appendChild(label);\n        });\n    }\n}",
    "index.css": "body {\n    margin: 0;\n    display: flex;\n    justify-content: center;\n    align-items: center;\n    min-height: 100vh;\n    background-color: #f0f0f0;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    background: white;\n    padding: 2rem;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0,0,0,0.1);\n}\n\nbutton {\n    padding: 0.5rem 1.5rem;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 4px;\n    cursor: pointer;\n    font-size: 1rem;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}\n\n.star {\n    cursor: pointer;\n    font-size: 24px;\n    color: #ccc;\n    transition: color 0.2s;\n}\n\n.star.active {\n    color: #ffd700;\n}\n\n.stars-container {\n    display: flex;\n    gap: 4px;\n}\n\n.nps-container {\n    display: flex;\n    flex-direction: column;\n    gap: 8px;\n}\n\n.nps-labels {\n    display: flex;\n    justify-content: space-between;\n    font-size: 12px;\n    color: #666;\n}\n\n.nps-scores {\n    display: flex;\n    gap: 4px;\n}\n\n.score {\n    width: 32px;\n    height: 32px;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    border: 1px solid #ccc;\n    border-radius: 4px;\n    cursor: pointer;\n    font-size: 14px;\n    transition: background-color 0.2s, color 0.2s;\n}\n\n.score:hover {\n    background-color: #e0e0e0;\n}\n\n.score.active {\n    background-color: #007bff;\n    color: white;\n    border-color: #007bff;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import Question from './common/Question.js';\nimport SingleSelectionQuestion from './common/SingleSelectionQuestion.js';\nimport MultiSelectionQuestion from './common/MultiSelectionQuestion.js';\nimport OpenQuestion from './common/OpenQuestion.js';\nimport RatingQuestion from './common/RatingQuestion.js';\nimport RankingQuestion from './common/RankingQuestion.js';\nimport NpsQuestion from './common/NpsQuestion.js';\nimport LikertQuestion from './common/LikertQuestion.js';\n\ndocument.querySelector('form').addEventListener('submit', (event) => {\n    event.preventDefault();\n    console.log('Form submitted');\n});\n\nconst question = new Question('sample empty question', 'sample-empty-question');\ndocument.querySelector('form').prepend(question.root);\n\nconst singleQuestion = new SingleSelectionQuestion('Favorite Color', 'single1', ['Red', 'Blue', 'Green']);\ndocument.querySelector('form').prepend(singleQuestion.root);\n\nconst multiQuestion = new MultiSelectionQuestion('Preferred Programming Languages', 'multi1', ['JavaScript', 'Python', 'TypeScript']);\ndocument.querySelector('form').prepend(multiQuestion.root);\n\nconst open1 = new OpenQuestion('What is your name?', 'open1', false);\ndocument.querySelector('form').prepend(open1.root);\n\nconst open2 = new OpenQuestion('Describe your experience', 'open2', true);\ndocument.querySelector('form').prepend(open2.root);\n\nconst rating1 = new RatingQuestion('Rate your satisfaction', 'rating1');\ndocument.querySelector('form').prepend(rating1.root);\n\nconst rating2 = new RatingQuestion('Rate the product quality', 'rating2', 10);\ndocument.querySelector('form').prepend(rating2.root);\n\nconst ranking1 = new RankingQuestion('Rank your preferences', 'ranking1', ['Option A', 'Option B', 'Option C']);\ndocument.querySelector('form').prepend(ranking1.root);\n\nconst nps1 = new NpsQuestion('How likely are you to recommend us?', 'nps1');\ndocument.querySelector('form').prepend(nps1.root);\n\nconst likert1 = new LikertQuestion('Rate your agreement', 'likert1', ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'], ['Statement 1', 'Statement 2', 'Statement 3']);\ndocument.querySelector('form').prepend(likert1.root);"
  },
  "type": "normal",
  "task": "Add questions contents(class 'contents') panel fixed at the right side of the page. Contents can not cover any question content. Each contents item (class 'contents-item') has the text from the associated question's title. Click each contents item to scroll page to the associated question. Update contents after each new question inserted to the form. Save codes to 'common/Contents.js'."
}
```
        
        
*Response (178 outputTokens):*


```js
common/Contents.js
import Question from './Question.js';

export default class Contents {
    constructor() {
        this.root = document.createElement('div');
        this.root.className = 'contents';
        this.items = [];
        this.questions = [];
    }

    addQuestion(question) {
        this.questions.push(question);
        this.render();
    }

    render() {
        this.root.innerHTML = '';
        this.items = [];
        this.questions.forEach((question, index) => {
            const item = document.createElement('div');
            item.className = 'contents-item';
            item.textContent = question.title;
            item.addEventListener('click', () => {
                question.root.scrollIntoView({ behavior: 'smooth', block: 'start' });
            });
            this.root.appendChild(item);
            this.items.push(item);
        });
    }
}
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/form@0.0.1 test
> npx @web-bench/test-util 9
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec 
Running 40 tests using 9 workers
  1) [chromium] › test/task-9.spec.js:28:1 › .contents ─────────────────────────────────────────────
    Error: expect(locator).toBeVisible() failed
    Locator: locator('.contents')
    Expected: visible
    Timeout: 5000ms
    Error: element(s) not found
    Call log:
      - Expect "toBeVisible" with timeout 5000ms
      - waiting for locator('.contents')
      27 |
      28 | test('.contents', async ({ page }) => {
    > 29 |   await expect(page.locator('.contents')).toBeVisible()
         |                                           ^
      30 |   const count = await page.locator('.contents .contents-item').count()
      31 |   await expect(count).toBeGreaterThanOrEqual(10)
      32 | })
        at ./task-9.spec.js:29:43
    Error Context: test-results/task-9--contents-chromium/error-context.md
  2) [chromium] › test/task-9.spec.js:34:1 › click .contents-item ──────────────────────────────────
    Test timeout of 30000ms exceeded.
    Error: locator.click: Test timeout of 30000ms exceeded.
    Call log:
      - waiting for locator('.contents .contents-item').last()
      34 | test('click .contents-item', async ({ page }) => {
      35 |   // await expect(page.locator('.q').last()).not.toBeInViewport()
    > 36 |   await page.locator('.contents .contents-item').last().click()
         |                                                         ^
      37 |   await expect(page.locator('.q').last()).toBeInViewport()
      38 |   
      39 |   await page.locator('.contents .contents-item').first().click()
        at ./task-9.spec.js:36:57
    Error Context: test-results/task-9-click-contents-item-chromium/error-context.md
  2 failed
    [chromium] › test/task-9.spec.js:28:1 › .contents ──────────────────────────────────────────────
    [chromium] › test/task-9.spec.js:34:1 › click .contents-item ───────────────────────────────────
  38 passed (33.0s)



#### 2nd Attempt ❌
        
*Description:*
Add questions contents(class 'contents') panel fixed at the right side of the page. Contents can not cover any question content. Each contents item (class 'contents-item') has the text from the associated question's title. Click each contents item to scroll page to the associated question. Update contents after each new question inserted to the form. Save codes to 'common/Contents.js'.
        

*Screenshot:*
![screenshot-task-9-1](./task-9-2.png)

        
    
*Request (4512 inputTokens):*
        
```json
{
  "files": {
    "common/Contents.js": "import Question from './Question.js';\n\nexport default class Contents {\n    constructor() {\n        this.root = document.createElement('div');\n        this.root.className = 'contents';\n        this.items = [];\n        this.questions = [];\n    }\n\n    addQuestion(question) {\n        this.questions.push(question);\n        this.render();\n    }\n\n    render() {\n        this.root.innerHTML = '';\n        this.items = [];\n        this.questions.forEach((question, index) => {\n            const item = document.createElement('div');\n            item.className = 'contents-item';\n            item.textContent = question.title;\n            item.addEventListener('click', () => {\n                question.root.scrollIntoView({ behavior: 'smooth', block: 'start' });\n            });\n            this.root.appendChild(item);\n            this.items.push(item);\n        });\n    }\n}",
    "common/LikertQuestion.js": "import Question from './Question.js';\n\nexport default class LikertQuestion extends Question {\n    constructor(title, name, options, statements) {\n        super(title, name);\n        this.options = options;\n        this.statements = statements;\n        const body = this.root.querySelector('.q-body');\n        const table = document.createElement('table');\n        table.className = 'likert-table';\n        \n        const headerRow = document.createElement('tr');\n        const emptyHeader = document.createElement('th');\n        headerRow.appendChild(emptyHeader);\n        options.forEach(option => {\n            const th = document.createElement('th');\n            th.textContent = option;\n            headerRow.appendChild(th);\n        });\n        table.appendChild(headerRow);\n        \n        statements.forEach((statement, statementIndex) => {\n            const row = document.createElement('tr');\n            const statementCell = document.createElement('td');\n            statementCell.textContent = statement;\n            row.appendChild(statementCell);\n            \n            options.forEach((option, optionIndex) => {\n                const cell = document.createElement('td');\n                const radio = document.createElement('input');\n                radio.type = 'radio';\n                radio.name = `${name}_${statementIndex}`;\n                radio.value = optionIndex;\n                cell.appendChild(radio);\n                row.appendChild(cell);\n            });\n            \n            table.appendChild(row);\n        });\n        \n        body.appendChild(table);\n    }\n}",
    "common/MultiSelectionQuestion.js": "import Question from './Question.js';\n\nexport default class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'q-option';\n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = name;\n            checkbox.value = index;\n            label.appendChild(checkbox);\n            label.appendChild(document.createTextNode(option));\n            body.appendChild(label);\n        });\n    }\n}",
    "common/NpsQuestion.js": "import Question from './Question.js';\n\nexport default class NpsQuestion extends Question {\n    constructor(title, name) {\n        super(title, name);\n        const body = this.root.querySelector('.q-body');\n        const container = document.createElement('div');\n        container.className = 'nps-container';\n        \n        const labels = document.createElement('div');\n        labels.className = 'nps-labels';\n        const leftLabel = document.createElement('span');\n        leftLabel.textContent = 'Not likely';\n        const rightLabel = document.createElement('span');\n        rightLabel.textContent = 'Extremely likely';\n        labels.appendChild(leftLabel);\n        labels.appendChild(rightLabel);\n        \n        const scoresContainer = document.createElement('div');\n        scoresContainer.className = 'nps-scores';\n        \n        for (let i = 0; i <= 10; i++) {\n            const score = document.createElement('div');\n            score.className = 'score';\n            score.textContent = i;\n            score.dataset.value = i;\n            \n            score.addEventListener('click', () => {\n                const allScores = scoresContainer.querySelectorAll('.score');\n                allScores.forEach(s => s.classList.remove('active'));\n                score.classList.add('active');\n                this.hiddenInput.value = i;\n            });\n            \n            scoresContainer.appendChild(score);\n        }\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = name;\n        hiddenInput.value = '';\n        this.hiddenInput = hiddenInput;\n        \n        container.appendChild(labels);\n        container.appendChild(scoresContainer);\n        body.appendChild(container);\n        body.appendChild(hiddenInput);\n    }\n}",
    "common/OpenQuestion.js": "import Question from './Question.js';\n\nexport default class OpenQuestion extends Question {\n    constructor(title, name, isMultilines) {\n        super(title, name);\n        const body = this.root.querySelector('.q-body');\n        if (isMultilines) {\n            const textarea = document.createElement('textarea');\n            textarea.name = name;\n            textarea.rows = 5;\n            textarea.cols = 40;\n            body.appendChild(textarea);\n        } else {\n            const input = document.createElement('input');\n            input.type = 'text';\n            input.name = name;\n            body.appendChild(input);\n        }\n    }\n}",
    "common/Question.js": "export default class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        this.root.appendChild(legend);\n        const body = document.createElement('div');\n        body.className = 'q-body';\n        this.root.appendChild(body);\n    }\n}",
    "common/RankingQuestion.js": "import Question from './Question.js';\n\nexport default class RankingQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        this.items = [];\n        const body = this.root.querySelector('.q-body');\n        const list = document.createElement('div');\n        list.className = 'ranking-list';\n        \n        options.forEach((option, index) => {\n            const item = document.createElement('div');\n            item.className = 'ranking-item';\n            item.draggable = true;\n            item.dataset.index = index;\n            item.textContent = option;\n            \n            item.addEventListener('dragstart', (e) => {\n                e.dataTransfer.setData('text/plain', index);\n                item.classList.add('dragging');\n            });\n            \n            item.addEventListener('dragend', () => {\n                item.classList.remove('dragging');\n                document.querySelectorAll('.ranking-item').forEach(el => el.classList.remove('drag-over-top', 'drag-over-bottom'));\n            });\n            \n            item.addEventListener('dragover', (e) => {\n                e.preventDefault();\n                const rect = item.getBoundingClientRect();\n                const y = e.clientY - rect.top;\n                const height = rect.height;\n                if (y < height / 2) {\n                    item.classList.add('drag-over-top');\n                    item.classList.remove('drag-over-bottom');\n                } else {\n                    item.classList.add('drag-over-bottom');\n                    item.classList.remove('drag-over-top');\n                }\n            });\n            \n            item.addEventListener('dragleave', () => {\n                item.classList.remove('drag-over-top', 'drag-over-bottom');\n            });\n            \n            item.addEventListener('drop', (e) => {\n                e.preventDefault();\n                const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));\n                const targetIndex = parseInt(item.dataset.index);\n                const rect = item.getBoundingClientRect();\n                const y = e.clientY - rect.top;\n                const height = rect.height;\n                const insertBefore = y < height / 2;\n                \n                const sourceItem = list.querySelector(`[data-index=\"${sourceIndex}\"]`);\n                if (sourceItem) {\n                    if (insertBefore) {\n                        list.insertBefore(sourceItem, item);\n                    } else {\n                        list.insertBefore(sourceItem, item.nextSibling);\n                    }\n                }\n                \n                document.querySelectorAll('.ranking-item').forEach(el => el.classList.remove('drag-over-top', 'drag-over-bottom'));\n                this.updateHiddenInput();\n            });\n            \n            list.appendChild(item);\n            this.items.push(item);\n        });\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = name;\n        hiddenInput.value = options.map((_, i) => i).join(',');\n        this.hiddenInput = hiddenInput;\n        \n        body.appendChild(list);\n        body.appendChild(hiddenInput);\n    }\n    \n    updateHiddenInput() {\n        const items = this.root.querySelectorAll('.ranking-item');\n        const indices = Array.from(items).map(item => item.dataset.index);\n        this.hiddenInput.value = indices.join(',');\n    }\n}",
    "common/RatingQuestion.js": "import Question from './Question.js';\n\nexport default class RatingQuestion extends Question {\n    constructor(title, name, starCount = 5) {\n        super(title, name);\n        this.starCount = starCount;\n        this.rating = 0;\n        const body = this.root.querySelector('.q-body');\n        const starsContainer = document.createElement('div');\n        starsContainer.className = 'stars-container';\n        \n        for (let i = 0; i < starCount; i++) {\n            const star = document.createElement('span');\n            star.className = 'star';\n            star.textContent = '★';\n            star.dataset.index = i;\n            star.addEventListener('click', () => {\n                this.setRating(i + 1);\n            });\n            star.addEventListener('mouseenter', () => {\n                this.highlightStars(i + 1);\n            });\n            star.addEventListener('mouseleave', () => {\n                this.highlightStars(this.rating);\n            });\n            starsContainer.appendChild(star);\n        }\n        \n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = name;\n        hiddenInput.value = '0';\n        this.hiddenInput = hiddenInput;\n        \n        body.appendChild(starsContainer);\n        body.appendChild(hiddenInput);\n    }\n    \n    setRating(value) {\n        this.rating = value;\n        this.hiddenInput.value = (value / this.starCount).toFixed(2);\n        this.highlightStars(value);\n    }\n    \n    highlightStars(count) {\n        const stars = this.root.querySelectorAll('.star');\n        stars.forEach((star, index) => {\n            if (index < count) {\n                star.classList.add('active');\n            } else {\n                star.classList.remove('active');\n            }\n        });\n    }\n}",
    "common/SingleSelectionQuestion.js": "import Question from './Question.js';\n\nexport default class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'q-option';\n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = name;\n            radio.value = index;\n            label.appendChild(radio);\n            label.appendChild(document.createTextNode(option));\n            body.appendChild(label);\n        });\n    }\n}",
    "index.css": "body {\n    margin: 0;\n    display: flex;\n    justify-content: center;\n    align-items: center;\n    min-height: 100vh;\n    background-color: #f0f0f0;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    background: white;\n    padding: 2rem;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0,0,0,0.1);\n}\n\nbutton {\n    padding: 0.5rem 1.5rem;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 4px;\n    cursor: pointer;\n    font-size: 1rem;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}\n\n.star {\n    cursor: pointer;\n    font-size: 24px;\n    color: #ccc;\n    transition: color 0.2s;\n}\n\n.star.active {\n    color: #ffd700;\n}\n\n.stars-container {\n    display: flex;\n    gap: 4px;\n}\n\n.nps-container {\n    display: flex;\n    flex-direction: column;\n    gap: 8px;\n}\n\n.nps-labels {\n    display: flex;\n    justify-content: space-between;\n    font-size: 12px;\n    color: #666;\n}\n\n.nps-scores {\n    display: flex;\n    gap: 4px;\n}\n\n.score {\n    width: 32px;\n    height: 32px;\n    display: flex;\n    align-items: center;\n    justify-content: center;\n    border: 1px solid #ccc;\n    border-radius: 4px;\n    cursor: pointer;\n    font-size: 14px;\n    transition: background-color 0.2s, color 0.2s;\n}\n\n.score:hover {\n    background-color: #e0e0e0;\n}\n\n.score.active {\n    background-color: #007bff;\n    color: white;\n    border-color: #007bff;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import Question from './common/Question.js';\nimport SingleSelectionQuestion from './common/SingleSelectionQuestion.js';\nimport MultiSelectionQuestion from './common/MultiSelectionQuestion.js';\nimport OpenQuestion from './common/OpenQuestion.js';\nimport RatingQuestion from './common/RatingQuestion.js';\nimport RankingQuestion from './common/RankingQuestion.js';\nimport NpsQuestion from './common/NpsQuestion.js';\nimport LikertQuestion from './common/LikertQuestion.js';\n\ndocument.querySelector('form').addEventListener('submit', (event) => {\n    event.preventDefault();\n    console.log('Form submitted');\n});\n\nconst question = new Question('sample empty question', 'sample-empty-question');\ndocument.querySelector('form').prepend(question.root);\n\nconst singleQuestion = new SingleSelectionQuestion('Favorite Color', 'single1', ['Red', 'Blue', 'Green']);\ndocument.querySelector('form').prepend(singleQuestion.root);\n\nconst multiQuestion = new MultiSelectionQuestion('Preferred Programming Languages', 'multi1', ['JavaScript', 'Python', 'TypeScript']);\ndocument.querySelector('form').prepend(multiQuestion.root);\n\nconst open1 = new OpenQuestion('What is your name?', 'open1', false);\ndocument.querySelector('form').prepend(open1.root);\n\nconst open2 = new OpenQuestion('Describe your experience', 'open2', true);\ndocument.querySelector('form').prepend(open2.root);\n\nconst rating1 = new RatingQuestion('Rate your satisfaction', 'rating1');\ndocument.querySelector('form').prepend(rating1.root);\n\nconst rating2 = new RatingQuestion('Rate the product quality', 'rating2', 10);\ndocument.querySelector('form').prepend(rating2.root);\n\nconst ranking1 = new RankingQuestion('Rank your preferences', 'ranking1', ['Option A', 'Option B', 'Option C']);\ndocument.querySelector('form').prepend(ranking1.root);\n\nconst nps1 = new NpsQuestion('How likely are you to recommend us?', 'nps1');\ndocument.querySelector('form').prepend(nps1.root);\n\nconst likert1 = new LikertQuestion('Rate your agreement', 'likert1', ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'], ['Statement 1', 'Statement 2', 'Statement 3']);\ndocument.querySelector('form').prepend(likert1.root);"
  },
  "type": "normal",
  "task": "Add questions contents(class 'contents') panel fixed at the right side of the page. Contents can not cover any question content. Each contents item (class 'contents-item') has the text from the associated question's title. Click each contents item to scroll page to the associated question. Update contents after each new question inserted to the form. Save codes to 'common/Contents.js'.",
  "error": "> @web-bench/form@0.0.1 test\n> npx @web-bench/test-util 9\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec \nRunning 40 tests using 9 workers\n  1) [chromium] › test/task-9.spec.js:28:1 › .contents ─────────────────────────────────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: locator('.contents')\n    Expected: visible\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for locator('.contents')\n      27 |\n      28 | test('.contents', async ({ page }) => {\n    > 29 |   await expect(page.locator('.contents')).toBeVisible()\n         |                                           ^\n      30 |   const count = await page.locator('.contents .contents-item').count()\n      31 |   await expect(count).toBeGreaterThanOrEqual(10)\n      32 | })\n        at ./task-9.spec.js:29:43\n    Error Context: test-results/task-9--contents-chromium/error-context.md\n  2) [chromium] › test/task-9.spec.js:34:1 › click .contents-item ──────────────────────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.click: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('.contents .contents-item').last()\n      34 | test('click .contents-item', async ({ page }) => {\n      35 |   // await expect(page.locator('.q').last()).not.toBeInViewport()\n    > 36 |   await page.locator('.contents .contents-item').last().click()\n         |                                                         ^\n      37 |   await expect(page.locator('.q').last()).toBeInViewport()\n      38 |   \n      39 |   await page.locator('.contents .contents-item').first().click()\n        at ./task-9.spec.js:36:57\n    Error Context: test-results/task-9-click-contents-item-chromium/error-context.md\n  2 failed\n    [chromium] › test/task-9.spec.js:28:1 › .contents ──────────────────────────────────────────────\n    [chromium] › test/task-9.spec.js:34:1 › click .contents-item ───────────────────────────────────\n  38 passed (33.0s)"
}
```
        
        
*Response (3748 outputTokens):*


```js
common/Contents.js
import Question from './Question.js';

export default class Contents {
    constructor() {
        this.root = document.createElement('div');
        this.root.className = 'contents';
        this.items = [];
        this.questions = [];
    }

    addQuestion(question) {
        this.questions.push(question);
        this.render();
    }

    render() {
        this.root.innerHTML = '';
        this.items = [];
        this.questions.forEach((question, index) => {
            const item = document.createElement('div');
            item.className = 'contents-item';
            item.textContent = question.title;
            item.addEventListener('click', () => {
                question.root.scrollIntoView({ behavior: 'smooth', block: 'start' });
            });
            this.root.appendChild(item);
            this.items.push(item);
        });
    }
}
```
  
  

```js
common/LikertQuestion.js
import Question from './Question.js';

export default class LikertQuestion extends Question {
    constructor(title, name, options, statements) {
        super(title, name);
        this.options = options;
        this.statements = statements;
        const body = this.root.querySelector('.q-body');
        const table = document.createElement('table');
        table.className = 'likert-table';
        
        const headerRow = document.createElement('tr');
        const emptyHeader = document.createElement('th');
        headerRow.appendChild(emptyHeader);
        options.forEach(option => {
            const th = document.createElement('th');
            th.textContent = option;
            headerRow.appendChild(th);
        });
        table.appendChild(headerRow);
        
        statements.forEach((statement, statementIndex) => {
            const row = document.createElement('tr');
            const statementCell = document.createElement('td');
            statementCell.textContent = statement;
            row.appendChild(statementCell);
            
            options.forEach((option, optionIndex) => {
                const cell = document.createElement('td');
                const radio = document.createElement('input');
                radio.type = 'radio';
                radio.name = `${name}_${statementIndex}`;
                radio.value = optionIndex;
                cell.appendChild(radio);
                row.appendChild(cell);
            });
            
            table.appendChild(row);
        });
        
        body.appendChild(table);
    }
}
```
  
  

```js
common/MultiSelectionQuestion.js
import Question from './Question.js';

export default class MultiSelectionQuestion extends Question {
    constructor(title, name, options) {
        super(title, name);
        this.options = options;
        const body = this.root.querySelector('.q-body');
        options.forEach((option, index) => {
            const label = document.createElement('label');
            label.className = 'q-option';
            const checkbox = document.createElement('input');
            checkbox.type = 'checkbox';
            checkbox.name = name;
            checkbox.value = index;
            label.appendChild(checkbox);
            label.appendChild(document.createTextNode(option));
            body.appendChild(label);
        });
    }
}
```
  
  

```js
common/NpsQuestion.js
import Question from './Question.js';

export default class NpsQuestion extends Question {
    constructor(title, name) {
        super(title, name);
        const body = this.root.querySelector('.q-body');
        const container = document.createElement('div');
        container.className = 'nps-container';
        
        const labels = document.createElement('div');
        labels.className = 'nps-labels';
        const leftLabel = document.createElement('span');
        leftLabel.textContent = 'Not likely';
        const rightLabel = document.createElement('span');
        rightLabel.textContent = 'Extremely likely';
        labels.appendChild(leftLabel);
        labels.appendChild(rightLabel);
        
        const scoresContainer = document.createElement('div');
        scoresContainer.className = 'nps-scores';
        
        for (let i = 0; i <= 10; i++) {
            const score = document.createElement('div');
            score.className = 'score';
            score.textContent = i;
            score.dataset.value = i;
            
            score.addEventListener('click', () => {
                const allScores = scoresContainer.querySelectorAll('.score');
                allScores.forEach(s => s.classList.remove('active'));
                score.classList.add('active');
                this.hiddenInput.value = i;
            });
            
            scoresContainer.appendChild(score);
        }
        
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = name;
        hiddenInput.value = '';
        this.hiddenInput = hiddenInput;
        
        container.appendChild(labels);
        container.appendChild(scoresContainer);
        body.appendChild(container);
        body.appendChild(hiddenInput);
    }
}
```
  
  

```js
common/OpenQuestion.js
import Question from './Question.js';

export default class OpenQuestion extends Question {
    constructor(title, name, isMultilines) {
        super(title, name);
        const body = this.root.querySelector('.q-body');
        if (isMultilines) {
            const textarea = document.createElement('textarea');
            textarea.name = name;
            textarea.rows = 5;
            textarea.cols = 40;
            body.appendChild(textarea);
        } else {
            const input = document.createElement('input');
            input.type = 'text';
            input.name = name;
            body.appendChild(input);
        }
    }
}
```
  
  

```js
common/Question.js
export default class Question {
    constructor(title, name) {
        this.title = title;
        this.name = name;
        this.root = document.createElement('fieldset');
        this.root.className = 'q';
        this.root.id = name;
        const legend = document.createElement('legend');
        legend.className = 'q-title';
        legend.textContent = title;
        this.root.appendChild(legend);
        const body = document.createElement('div');
        body.className = 'q-body';
        this.root.appendChild(body);
    }
}
```
  
  

```js
common/RankingQuestion.js
import Question from './Question.js';

export default class RankingQuestion extends Question {
    constructor(title, name, options) {
        super(title, name);
        this.options = options;
        this.items = [];
        const body = this.root.querySelector('.q-body');
        const list = document.createElement('div');
        list.className = 'ranking-list';
        
        options.forEach((option, index) => {
            const item = document.createElement('div');
            item.className = 'ranking-item';
            item.draggable = true;
            item.dataset.index = index;
            item.textContent = option;
            
            item.addEventListener('dragstart', (e) => {
                e.dataTransfer.setData('text/plain', index);
                item.classList.add('dragging');
            });
            
            item.addEventListener('dragend', () => {
                item.classList.remove('dragging');
                document.querySelectorAll('.ranking-item').forEach(el => el.classList.remove('drag-over-top', 'drag-over-bottom'));
            });
            
            item.addEventListener('dragover', (e) => {
                e.preventDefault();
                const rect = item.getBoundingClientRect();
                const y = e.clientY - rect.top;
                const height = rect.height;
                if (y < height / 2) {
                    item.classList.add('drag-over-top');
                    item.classList.remove('drag-over-bottom');
                } else {
                    item.classList.add('drag-over-bottom');
                    item.classList.remove('drag-over-top');
                }
            });
            
            item.addEventListener('dragleave', () => {
                item.classList.remove('drag-over-top', 'drag-over-bottom');
            });
            
            item.addEventListener('drop', (e) => {
                e.preventDefault();
                const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));
                const targetIndex = parseInt(item.dataset.index);
                const rect = item.getBoundingClientRect();
                const y = e.clientY - rect.top;
                const height = rect.height;
                const insertBefore = y < height / 2;
                
                const sourceItem = list.querySelector(`[data-index="${sourceIndex}"]`);
                if (sourceItem) {
                    if (insertBefore) {
                        list.insertBefore(sourceItem, item);
                    } else {
                        list.insertBefore(sourceItem, item.nextSibling);
                    }
                }
                
                document.querySelectorAll('.ranking-item').forEach(el => el.classList.remove('drag-over-top', 'drag-over-bottom'));
                this.updateHiddenInput();
            });
            
            list.appendChild(item);
            this.items.push(item);
        });
        
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = name;
        hiddenInput.value = options.map((_, i) => i).join(',');
        this.hiddenInput = hiddenInput;
        
        body.appendChild(list);
        body.appendChild(hiddenInput);
    }
    
    updateHiddenInput() {
        const items = this.root.querySelectorAll('.ranking-item');
        const indices = Array.from(items).map(item => item.dataset.index);
        this.hiddenInput.value = indices.join(',');
    }
}
```
  
  

```js
common/RatingQuestion.js
import Question from './Question.js';

export default class RatingQuestion extends Question {
    constructor(title, name, starCount = 5) {
        super(title, name);
        this.starCount = starCount;
        this.rating = 0;
        const body = this.root.querySelector('.q-body');
        const starsContainer = document.createElement('div');
        starsContainer.className = 'stars-container';
        
        for (let i = 0; i < starCount; i++) {
            const star = document.createElement('span');
            star.className = 'star';
            star.textContent = '★';
            star.dataset.index = i;
            star.addEventListener('click', () => {
                this.setRating(i + 1);
            });
            star.addEventListener('mouseenter', () => {
                this.highlightStars(i + 1);
            });
            star.addEventListener('mouseleave', () => {
                this.highlightStars(this.rating);
            });
            starsContainer.appendChild(star);
        }
        
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = name;
        hiddenInput.value = '0';
        this.hiddenInput = hiddenInput;
        
        body.appendChild(starsContainer);
        body.appendChild(hiddenInput);
    }
    
    setRating(value) {
        this.rating = value;
        this.hiddenInput.value = (value / this.starCount).toFixed(2);
        this.highlightStars(value);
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
  
  

```js
common/SingleSelectionQuestion.js
import Question from './Question.js';

export default class SingleSelectionQuestion extends Question {
    constructor(title, name, options) {
        super(title, name);
        this.options = options;
        const body = this.root.querySelector('.q-body');
        options.forEach((option, index) => {
            const label = document.createElement('label');
            label.className = 'q-option';
            const radio = document.createElement('input');
            radio.type = 'radio';
            radio.name = name;
            radio.value = index;
            label.appendChild(radio);
            label.appendChild(document.createTextNode(option));
            body.appendChild(label);
        });
    }
}
```
  
  

```css
index.css
body {
    margin: 0;
    display: flex;
    justify-content: center;
    align-items: flex-start;
    min-height: 100vh;
    background-color: #f0f0f0;
    font-family: Arial, sans-serif;
    padding-right: 220px;
}

form {
    background: white;
    padding: 2rem;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    width: 600px;
    margin: 20px 0;
}

button {
    padding: 0.5rem 1.5rem;
    background-color: #007bff;
    color: white;
    border: none;
    border-radius: 4px;
    cursor: pointer;
    font-size: 1rem;
}

button:hover {
    background-color: #0056b3;
}

.star {
    cursor: pointer;
    font-size: 24px;
    color: #ccc;
    transition: color 0.2s;
}

.star.active {
    color: #ffd700;
}

.stars-container {
    display: flex;
    gap: 4px;
}

.nps-container {
    display: flex;
    flex-direction: column;
    gap: 8px;
}

.nps-labels {
    display: flex;
    justify-content: space-between;
    font-size: 12px;
    color: #666;
}

.nps-scores {
    display: flex;
    gap: 4px;
}

.score {
    width: 32px;
    height: 32px;
    display: flex;
    align-items: center;
    justify-content: center;
    border: 1px solid #ccc;
    border-radius: 4px;
    cursor: pointer;
    font-size: 14px;
    transition: background-color 0.2s, color 0.2s;
}

.score:hover {
    background-color: #e0e0e0;
}

.score.active {
    background-color: #007bff;
    color: white;
    border-color: #007bff;
}

.contents {
    position: fixed;
    top: 20px;
    right: 20px;
    width: 180px;
    background: white;
    border: 1px solid #ccc;
    border-radius: 8px;
    padding: 10px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    max-height: calc(100vh - 40px);
    overflow-y: auto;
}

.contents-item {
    padding: 8px;
    cursor: pointer;
    border-bottom: 1px solid #eee;
    font-size: 14px;
    transition: background-color 0.2s;
}

.contents-item:hover {
    background-color: #f0f0f0;
}

.contents-item:last-child {
    border-bottom: none;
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
    <form action="submit">
        <button type="submit">Submit</button>
    </form>
    <script type="module" src="index.js"></script>
</body>
</html>
```
  
  

```js
index.js
import Question from './common/Question.js';
import SingleSelectionQuestion from './common/SingleSelectionQuestion.js';
import MultiSelectionQuestion from './common/MultiSelectionQuestion.js';
import OpenQuestion from './common/OpenQuestion.js';
import RatingQuestion from './common/RatingQuestion.js';
import RankingQuestion from './common/RankingQuestion.js';
import NpsQuestion from './common/NpsQuestion.js';
import LikertQuestion from './common/LikertQuestion.js';
import Contents from './common/Contents.js';

document.querySelector('form').addEventListener('submit', (event) => {
    event.preventDefault();
    console.log('Form submitted');
});

const contents = new Contents();
document.body.appendChild(contents.root);

const question = new Question('sample empty question', 'sample-empty-question');
document.querySelector('form').prepend(question.root);
contents.addQuestion(question);

const singleQuestion = new SingleSelectionQuestion('Favorite Color', 'single1', ['Red', 'Blue', 'Green']);
document.querySelector('form').prepend(singleQuestion.root);
contents.addQuestion(singleQuestion);

const multiQuestion = new MultiSelectionQuestion('Preferred Programming Languages', 'multi1', ['JavaScript', 'Python', 'TypeScript']);
document.querySelector('form').prepend(multiQuestion.root);
contents.addQuestion(multiQuestion);

const open1 = new OpenQuestion('What is your name?', 'open1', false);
document.querySelector('form').prepend(open1.root);
contents.addQuestion(open1);

const open2 = new OpenQuestion('Describe your experience', 'open2', true);
document.querySelector('form').prepend(open2.root);
contents.addQuestion(open2);

const rating1 = new RatingQuestion('Rate your satisfaction', 'rating1');
document.querySelector('form').prepend(rating1.root);
contents.addQuestion(rating1);

const rating2 = new RatingQuestion('Rate the product quality', 'rating2', 10);
document.querySelector('form').prepend(rating2.root);
contents.addQuestion(rating2);

const ranking1 = new RankingQuestion('Rank your preferences', 'ranking1', ['Option A', 'Option B', 'Option C']);
document.querySelector('form').prepend(ranking1.root);
contents.addQuestion(ranking1);

const nps1 = new NpsQuestion('How likely are you to recommend us?', 'nps1');
document.querySelector('form').prepend(nps1.root);
contents.addQuestion(nps1);

const likert1 = new LikertQuestion('Rate your agreement', 'likert1', ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'], ['Statement 1', 'Statement 2', 'Statement 3']);
document.querySelector('form').prepend(likert1.root);
contents.addQuestion(likert1);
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
  39 passed (8.1s)


			  
			  
