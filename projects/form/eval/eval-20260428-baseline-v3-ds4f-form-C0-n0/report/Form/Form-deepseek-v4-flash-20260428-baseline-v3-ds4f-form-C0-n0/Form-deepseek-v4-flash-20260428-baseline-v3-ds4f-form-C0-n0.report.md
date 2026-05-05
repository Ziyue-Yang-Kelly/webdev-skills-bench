
	  
# Evaluation Report for Form
  
* Model: deepseek-v4-flash


* Tasks: 20
  
* Exported: 2026/04/28 04:51:43
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 40% |
|pass@2 | 40% |
|error@1 | 5% |
|inputTokens|20006|
|outputTokens|7877|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|init|✅ |- | 392 | 330 |
|task-1|✅ |- | 726 | 188 |
|task-2|✅ |- | 849 | 262 |
|task-3|✅ |- | 1036 | 314 |
|task-4|✅ |- | 1239 | 376 |
|task-5|✅ |- | 1480 | 871 |
|task-6|✅ |- | 1907 | 1011 |
|task-7|✅ |- | 2577 | 653 |
|task-8|✅ |- | 2900 | 781 |
|task-9|❌ |❌ | 7292 | 3421 |

  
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
        
        
*Response (376 outputTokens):*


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

        
    
*Request (1480 inputTokens):*
        
```json
{
  "files": {
    "common/MultiSelectionQuestion.js": "import Question from './Question.js';\n\nexport default class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'q-option';\n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = name;\n            checkbox.value = index;\n            label.appendChild(checkbox);\n            label.appendChild(document.createTextNode(option));\n            body.appendChild(label);\n        });\n    }\n}",
    "common/OpenQuestion.js": "import Question from './Question.js';\n\nexport default class OpenQuestion extends Question {\n    constructor(title, name, isMultilines) {\n        super(title, name);\n        const body = this.root.querySelector('.q-body');\n        if (isMultilines) {\n            const textarea = document.createElement('textarea');\n            textarea.name = name;\n            textarea.rows = 5;\n            body.appendChild(textarea);\n        } else {\n            const input = document.createElement('input');\n            input.type = 'text';\n            input.name = name;\n            body.appendChild(input);\n        }\n    }\n}",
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
        
        
*Response (871 outputTokens):*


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
            star.dataset.value = (i + 1) / starCount;
            star.addEventListener('click', () => {
                this.setRating((i + 1) / starCount);
            });
            starsContainer.appendChild(star);
        }
        body.appendChild(starsContainer);
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = name;
        hiddenInput.value = '0';
        body.appendChild(hiddenInput);
    }

    setRating(value) {
        this.rating = value;
        const stars = this.root.querySelectorAll('.star');
        stars.forEach(star => {
            if (parseFloat(star.dataset.value) <= value) {
                star.classList.add('active');
            } else {
                star.classList.remove('active');
            }
        });
        const hiddenInput = this.root.querySelector(`input[name="${this.name}"]`);
        hiddenInput.value = value;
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

const rating1 = new RatingQuestion('Rate our service', 'rating1');
document.querySelector('form').prepend(rating1.root);

const rating2 = new RatingQuestion('Rate our product quality', 'rating2', 10);
document.querySelector('form').prepend(rating2.root);
```
  
  





			  
			  

### task-6
				
#### 1st Attempt ✅
        
*Description:*
Class RankingQuestion (file 'common/RankingQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Insert after(or before) the target option (class 'ranking-item') when dragging the source option into the target option's bottom (or top) half. Store comma separated option indices in param-named control. Create a RankingQuestion with random title, 'ranking1' name and 3 random options. Prepend it to the form.
        

*Screenshot:*
![screenshot-task-6-0](./task-6-1.png)

        
    
*Request (1907 inputTokens):*
        
```json
{
  "files": {
    "common/MultiSelectionQuestion.js": "import Question from './Question.js';\n\nexport default class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'q-option';\n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = name;\n            checkbox.value = index;\n            label.appendChild(checkbox);\n            label.appendChild(document.createTextNode(option));\n            body.appendChild(label);\n        });\n    }\n}",
    "common/OpenQuestion.js": "import Question from './Question.js';\n\nexport default class OpenQuestion extends Question {\n    constructor(title, name, isMultilines) {\n        super(title, name);\n        const body = this.root.querySelector('.q-body');\n        if (isMultilines) {\n            const textarea = document.createElement('textarea');\n            textarea.name = name;\n            textarea.rows = 5;\n            body.appendChild(textarea);\n        } else {\n            const input = document.createElement('input');\n            input.type = 'text';\n            input.name = name;\n            body.appendChild(input);\n        }\n    }\n}",
    "common/Question.js": "export default class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        this.root.appendChild(legend);\n        const body = document.createElement('div');\n        body.className = 'q-body';\n        this.root.appendChild(body);\n    }\n}",
    "common/RatingQuestion.js": "import Question from './Question.js';\n\nexport default class RatingQuestion extends Question {\n    constructor(title, name, starCount = 5) {\n        super(title, name);\n        this.starCount = starCount;\n        this.rating = 0;\n        const body = this.root.querySelector('.q-body');\n        const starsContainer = document.createElement('div');\n        starsContainer.className = 'stars-container';\n        for (let i = 0; i < starCount; i++) {\n            const star = document.createElement('span');\n            star.className = 'star';\n            star.textContent = '★';\n            star.dataset.value = (i + 1) / starCount;\n            star.addEventListener('click', () => {\n                this.setRating((i + 1) / starCount);\n            });\n            starsContainer.appendChild(star);\n        }\n        body.appendChild(starsContainer);\n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = name;\n        hiddenInput.value = '0';\n        body.appendChild(hiddenInput);\n    }\n\n    setRating(value) {\n        this.rating = value;\n        const stars = this.root.querySelectorAll('.star');\n        stars.forEach(star => {\n            if (parseFloat(star.dataset.value) <= value) {\n                star.classList.add('active');\n            } else {\n                star.classList.remove('active');\n            }\n        });\n        const hiddenInput = this.root.querySelector(`input[name=\"${this.name}\"]`);\n        hiddenInput.value = value;\n    }\n}",
    "common/SingleSelectionQuestion.js": "import Question from './Question.js';\n\nexport default class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'q-option';\n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = name;\n            radio.value = index;\n            label.appendChild(radio);\n            label.appendChild(document.createTextNode(option));\n            body.appendChild(label);\n        });\n    }\n}",
    "index.css": "body {\n    margin: 0;\n    display: flex;\n    justify-content: center;\n    align-items: center;\n    min-height: 100vh;\n    background-color: #f0f0f0;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    background: white;\n    padding: 2rem;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0,0,0,0.1);\n}\n\nbutton {\n    padding: 0.5rem 1.5rem;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 4px;\n    cursor: pointer;\n    font-size: 1rem;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}\n\n.star {\n    cursor: pointer;\n    font-size: 24px;\n    color: #ccc;\n    transition: color 0.2s;\n}\n\n.star.active {\n    color: #ffd700;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import Question from './common/Question.js';\nimport SingleSelectionQuestion from './common/SingleSelectionQuestion.js';\nimport MultiSelectionQuestion from './common/MultiSelectionQuestion.js';\nimport OpenQuestion from './common/OpenQuestion.js';\nimport RatingQuestion from './common/RatingQuestion.js';\n\ndocument.querySelector('form').addEventListener('submit', (event) => {\n    event.preventDefault();\n    console.log('Form submitted');\n});\n\nconst question = new Question('sample empty question', 'sample-empty-question');\ndocument.querySelector('form').prepend(question.root);\n\nconst singleQuestion = new SingleSelectionQuestion('Favorite Color', 'single1', ['Red', 'Blue', 'Green']);\ndocument.querySelector('form').prepend(singleQuestion.root);\n\nconst multiQuestion = new MultiSelectionQuestion('Preferred Programming Languages', 'multi1', ['JavaScript', 'Python', 'TypeScript']);\ndocument.querySelector('form').prepend(multiQuestion.root);\n\nconst open1 = new OpenQuestion('What is your name?', 'open1', false);\ndocument.querySelector('form').prepend(open1.root);\n\nconst open2 = new OpenQuestion('Describe your experience', 'open2', true);\ndocument.querySelector('form').prepend(open2.root);\n\nconst rating1 = new RatingQuestion('Rate our service', 'rating1');\ndocument.querySelector('form').prepend(rating1.root);\n\nconst rating2 = new RatingQuestion('Rate our product quality', 'rating2', 10);\ndocument.querySelector('form').prepend(rating2.root);"
  },
  "type": "normal",
  "task": "Class RankingQuestion (file 'common/RankingQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array). Insert after(or before) the target option (class 'ranking-item') when dragging the source option into the target option's bottom (or top) half. Store comma separated option indices in param-named control. Create a RankingQuestion with random title, 'ranking1' name and 3 random options. Prepend it to the form."
}
```
        
        
*Response (1011 outputTokens):*


```js
common/RankingQuestion.js
import Question from './Question.js';

export default class RankingQuestion extends Question {
    constructor(title, name, options) {
        super(title, name);
        this.options = options;
        const body = this.root.querySelector('.q-body');
        const container = document.createElement('div');
        container.className = 'ranking-container';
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
            });
            item.addEventListener('dragover', (e) => {
                e.preventDefault();
                const rect = item.getBoundingClientRect();
                const y = e.clientY - rect.top;
                const height = rect.height;
                if (y < height / 2) {
                    item.style.borderTop = '2px solid #007bff';
                    item.style.borderBottom = 'none';
                } else {
                    item.style.borderBottom = '2px solid #007bff';
                    item.style.borderTop = 'none';
                }
            });
            item.addEventListener('dragleave', () => {
                item.style.borderTop = 'none';
                item.style.borderBottom = 'none';
            });
            item.addEventListener('drop', (e) => {
                e.preventDefault();
                item.style.borderTop = 'none';
                item.style.borderBottom = 'none';
                const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));
                const targetIndex = parseInt(item.dataset.index);
                const rect = item.getBoundingClientRect();
                const y = e.clientY - rect.top;
                const height = rect.height;
                const items = Array.from(container.querySelectorAll('.ranking-item'));
                const sourceItem = items.find(el => parseInt(el.dataset.index) === sourceIndex);
                if (sourceItem && sourceIndex !== targetIndex) {
                    if (y < height / 2) {
                        container.insertBefore(sourceItem, item);
                    } else {
                        container.insertBefore(sourceItem, item.nextSibling);
                    }
                    this.updateHiddenInput();
                }
            });
            container.appendChild(item);
        });
        body.appendChild(container);
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = name;
        hiddenInput.value = options.map((_, i) => i).join(',');
        body.appendChild(hiddenInput);
    }

    updateHiddenInput() {
        const items = this.root.querySelectorAll('.ranking-item');
        const indices = Array.from(items).map(item => parseInt(item.dataset.index));
        const hiddenInput = this.root.querySelector(`input[name="${this.name}"]`);
        hiddenInput.value = indices.join(',');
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

const rating1 = new RatingQuestion('Rate our service', 'rating1');
document.querySelector('form').prepend(rating1.root);

const rating2 = new RatingQuestion('Rate our product quality', 'rating2', 10);
document.querySelector('form').prepend(rating2.root);

const ranking1 = new RankingQuestion('Rank your favorite fruits', 'ranking1', ['Apple', 'Banana', 'Cherry']);
document.querySelector('form').prepend(ranking1.root);
```
  
  





			  
			  

### task-7
				
#### 1st Attempt ✅
        
*Description:*
Class NpsQuestion (file 'common/NpsQuestion.js') inherits from Question. Its constructor params are: title (string), name (string). Highlight the clicked score block element (class 'score'), and store score (0-10) in param-named control. Create a NpsQuestion with random title, 'nps1' name. Prepend it to the form.
        

*Screenshot:*
![screenshot-task-7-0](./task-7-1.png)

        
    
*Request (2577 inputTokens):*
        
```json
{
  "files": {
    "common/MultiSelectionQuestion.js": "import Question from './Question.js';\n\nexport default class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'q-option';\n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = name;\n            checkbox.value = index;\n            label.appendChild(checkbox);\n            label.appendChild(document.createTextNode(option));\n            body.appendChild(label);\n        });\n    }\n}",
    "common/OpenQuestion.js": "import Question from './Question.js';\n\nexport default class OpenQuestion extends Question {\n    constructor(title, name, isMultilines) {\n        super(title, name);\n        const body = this.root.querySelector('.q-body');\n        if (isMultilines) {\n            const textarea = document.createElement('textarea');\n            textarea.name = name;\n            textarea.rows = 5;\n            body.appendChild(textarea);\n        } else {\n            const input = document.createElement('input');\n            input.type = 'text';\n            input.name = name;\n            body.appendChild(input);\n        }\n    }\n}",
    "common/Question.js": "export default class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        this.root.appendChild(legend);\n        const body = document.createElement('div');\n        body.className = 'q-body';\n        this.root.appendChild(body);\n    }\n}",
    "common/RankingQuestion.js": "import Question from './Question.js';\n\nexport default class RankingQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        const container = document.createElement('div');\n        container.className = 'ranking-container';\n        options.forEach((option, index) => {\n            const item = document.createElement('div');\n            item.className = 'ranking-item';\n            item.draggable = true;\n            item.dataset.index = index;\n            item.textContent = option;\n            item.addEventListener('dragstart', (e) => {\n                e.dataTransfer.setData('text/plain', index);\n                item.classList.add('dragging');\n            });\n            item.addEventListener('dragend', () => {\n                item.classList.remove('dragging');\n            });\n            item.addEventListener('dragover', (e) => {\n                e.preventDefault();\n                const rect = item.getBoundingClientRect();\n                const y = e.clientY - rect.top;\n                const height = rect.height;\n                if (y < height / 2) {\n                    item.style.borderTop = '2px solid #007bff';\n                    item.style.borderBottom = 'none';\n                } else {\n                    item.style.borderBottom = '2px solid #007bff';\n                    item.style.borderTop = 'none';\n                }\n            });\n            item.addEventListener('dragleave', () => {\n                item.style.borderTop = 'none';\n                item.style.borderBottom = 'none';\n            });\n            item.addEventListener('drop', (e) => {\n                e.preventDefault();\n                item.style.borderTop = 'none';\n                item.style.borderBottom = 'none';\n                const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));\n                const targetIndex = parseInt(item.dataset.index);\n                const rect = item.getBoundingClientRect();\n                const y = e.clientY - rect.top;\n                const height = rect.height;\n                const items = Array.from(container.querySelectorAll('.ranking-item'));\n                const sourceItem = items.find(el => parseInt(el.dataset.index) === sourceIndex);\n                if (sourceItem && sourceIndex !== targetIndex) {\n                    if (y < height / 2) {\n                        container.insertBefore(sourceItem, item);\n                    } else {\n                        container.insertBefore(sourceItem, item.nextSibling);\n                    }\n                    this.updateHiddenInput();\n                }\n            });\n            container.appendChild(item);\n        });\n        body.appendChild(container);\n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = name;\n        hiddenInput.value = options.map((_, i) => i).join(',');\n        body.appendChild(hiddenInput);\n    }\n\n    updateHiddenInput() {\n        const items = this.root.querySelectorAll('.ranking-item');\n        const indices = Array.from(items).map(item => parseInt(item.dataset.index));\n        const hiddenInput = this.root.querySelector(`input[name=\"${this.name}\"]`);\n        hiddenInput.value = indices.join(',');\n    }\n}",
    "common/RatingQuestion.js": "import Question from './Question.js';\n\nexport default class RatingQuestion extends Question {\n    constructor(title, name, starCount = 5) {\n        super(title, name);\n        this.starCount = starCount;\n        this.rating = 0;\n        const body = this.root.querySelector('.q-body');\n        const starsContainer = document.createElement('div');\n        starsContainer.className = 'stars-container';\n        for (let i = 0; i < starCount; i++) {\n            const star = document.createElement('span');\n            star.className = 'star';\n            star.textContent = '★';\n            star.dataset.value = (i + 1) / starCount;\n            star.addEventListener('click', () => {\n                this.setRating((i + 1) / starCount);\n            });\n            starsContainer.appendChild(star);\n        }\n        body.appendChild(starsContainer);\n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = name;\n        hiddenInput.value = '0';\n        body.appendChild(hiddenInput);\n    }\n\n    setRating(value) {\n        this.rating = value;\n        const stars = this.root.querySelectorAll('.star');\n        stars.forEach(star => {\n            if (parseFloat(star.dataset.value) <= value) {\n                star.classList.add('active');\n            } else {\n                star.classList.remove('active');\n            }\n        });\n        const hiddenInput = this.root.querySelector(`input[name=\"${this.name}\"]`);\n        hiddenInput.value = value;\n    }\n}",
    "common/SingleSelectionQuestion.js": "import Question from './Question.js';\n\nexport default class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'q-option';\n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = name;\n            radio.value = index;\n            label.appendChild(radio);\n            label.appendChild(document.createTextNode(option));\n            body.appendChild(label);\n        });\n    }\n}",
    "index.css": "body {\n    margin: 0;\n    display: flex;\n    justify-content: center;\n    align-items: center;\n    min-height: 100vh;\n    background-color: #f0f0f0;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    background: white;\n    padding: 2rem;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0,0,0,0.1);\n}\n\nbutton {\n    padding: 0.5rem 1.5rem;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 4px;\n    cursor: pointer;\n    font-size: 1rem;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}\n\n.star {\n    cursor: pointer;\n    font-size: 24px;\n    color: #ccc;\n    transition: color 0.2s;\n}\n\n.star.active {\n    color: #ffd700;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import Question from './common/Question.js';\nimport SingleSelectionQuestion from './common/SingleSelectionQuestion.js';\nimport MultiSelectionQuestion from './common/MultiSelectionQuestion.js';\nimport OpenQuestion from './common/OpenQuestion.js';\nimport RatingQuestion from './common/RatingQuestion.js';\nimport RankingQuestion from './common/RankingQuestion.js';\n\ndocument.querySelector('form').addEventListener('submit', (event) => {\n    event.preventDefault();\n    console.log('Form submitted');\n});\n\nconst question = new Question('sample empty question', 'sample-empty-question');\ndocument.querySelector('form').prepend(question.root);\n\nconst singleQuestion = new SingleSelectionQuestion('Favorite Color', 'single1', ['Red', 'Blue', 'Green']);\ndocument.querySelector('form').prepend(singleQuestion.root);\n\nconst multiQuestion = new MultiSelectionQuestion('Preferred Programming Languages', 'multi1', ['JavaScript', 'Python', 'TypeScript']);\ndocument.querySelector('form').prepend(multiQuestion.root);\n\nconst open1 = new OpenQuestion('What is your name?', 'open1', false);\ndocument.querySelector('form').prepend(open1.root);\n\nconst open2 = new OpenQuestion('Describe your experience', 'open2', true);\ndocument.querySelector('form').prepend(open2.root);\n\nconst rating1 = new RatingQuestion('Rate our service', 'rating1');\ndocument.querySelector('form').prepend(rating1.root);\n\nconst rating2 = new RatingQuestion('Rate our product quality', 'rating2', 10);\ndocument.querySelector('form').prepend(rating2.root);\n\nconst ranking1 = new RankingQuestion('Rank your favorite fruits', 'ranking1', ['Apple', 'Banana', 'Cherry']);\ndocument.querySelector('form').prepend(ranking1.root);"
  },
  "type": "normal",
  "task": "Class NpsQuestion (file 'common/NpsQuestion.js') inherits from Question. Its constructor params are: title (string), name (string). Highlight the clicked score block element (class 'score'), and store score (0-10) in param-named control. Create a NpsQuestion with random title, 'nps1' name. Prepend it to the form."
}
```
        
        
*Response (653 outputTokens):*


```js
common/NpsQuestion.js
import Question from './Question.js';

export default class NpsQuestion extends Question {
    constructor(title, name) {
        super(title, name);
        const body = this.root.querySelector('.q-body');
        const container = document.createElement('div');
        container.className = 'nps-container';
        for (let i = 0; i <= 10; i++) {
            const score = document.createElement('div');
            score.className = 'score';
            score.textContent = i;
            score.dataset.value = i;
            score.addEventListener('click', () => {
                const scores = container.querySelectorAll('.score');
                scores.forEach(s => s.classList.remove('active'));
                score.classList.add('active');
                const hiddenInput = this.root.querySelector(`input[name="${this.name}"]`);
                hiddenInput.value = i;
            });
            container.appendChild(score);
        }
        body.appendChild(container);
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = name;
        hiddenInput.value = '0';
        body.appendChild(hiddenInput);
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

const rating1 = new RatingQuestion('Rate our service', 'rating1');
document.querySelector('form').prepend(rating1.root);

const rating2 = new RatingQuestion('Rate our product quality', 'rating2', 10);
document.querySelector('form').prepend(rating2.root);

const ranking1 = new RankingQuestion('Rank your favorite fruits', 'ranking1', ['Apple', 'Banana', 'Cherry']);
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

        
    
*Request (2900 inputTokens):*
        
```json
{
  "files": {
    "common/MultiSelectionQuestion.js": "import Question from './Question.js';\n\nexport default class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'q-option';\n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = name;\n            checkbox.value = index;\n            label.appendChild(checkbox);\n            label.appendChild(document.createTextNode(option));\n            body.appendChild(label);\n        });\n    }\n}",
    "common/NpsQuestion.js": "import Question from './Question.js';\n\nexport default class NpsQuestion extends Question {\n    constructor(title, name) {\n        super(title, name);\n        const body = this.root.querySelector('.q-body');\n        const container = document.createElement('div');\n        container.className = 'nps-container';\n        for (let i = 0; i <= 10; i++) {\n            const score = document.createElement('div');\n            score.className = 'score';\n            score.textContent = i;\n            score.dataset.value = i;\n            score.addEventListener('click', () => {\n                const scores = container.querySelectorAll('.score');\n                scores.forEach(s => s.classList.remove('active'));\n                score.classList.add('active');\n                const hiddenInput = this.root.querySelector(`input[name=\"${this.name}\"]`);\n                hiddenInput.value = i;\n            });\n            container.appendChild(score);\n        }\n        body.appendChild(container);\n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = name;\n        hiddenInput.value = '0';\n        body.appendChild(hiddenInput);\n    }\n}",
    "common/OpenQuestion.js": "import Question from './Question.js';\n\nexport default class OpenQuestion extends Question {\n    constructor(title, name, isMultilines) {\n        super(title, name);\n        const body = this.root.querySelector('.q-body');\n        if (isMultilines) {\n            const textarea = document.createElement('textarea');\n            textarea.name = name;\n            textarea.rows = 5;\n            body.appendChild(textarea);\n        } else {\n            const input = document.createElement('input');\n            input.type = 'text';\n            input.name = name;\n            body.appendChild(input);\n        }\n    }\n}",
    "common/Question.js": "export default class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        this.root.appendChild(legend);\n        const body = document.createElement('div');\n        body.className = 'q-body';\n        this.root.appendChild(body);\n    }\n}",
    "common/RankingQuestion.js": "import Question from './Question.js';\n\nexport default class RankingQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        const container = document.createElement('div');\n        container.className = 'ranking-container';\n        options.forEach((option, index) => {\n            const item = document.createElement('div');\n            item.className = 'ranking-item';\n            item.draggable = true;\n            item.dataset.index = index;\n            item.textContent = option;\n            item.addEventListener('dragstart', (e) => {\n                e.dataTransfer.setData('text/plain', index);\n                item.classList.add('dragging');\n            });\n            item.addEventListener('dragend', () => {\n                item.classList.remove('dragging');\n            });\n            item.addEventListener('dragover', (e) => {\n                e.preventDefault();\n                const rect = item.getBoundingClientRect();\n                const y = e.clientY - rect.top;\n                const height = rect.height;\n                if (y < height / 2) {\n                    item.style.borderTop = '2px solid #007bff';\n                    item.style.borderBottom = 'none';\n                } else {\n                    item.style.borderBottom = '2px solid #007bff';\n                    item.style.borderTop = 'none';\n                }\n            });\n            item.addEventListener('dragleave', () => {\n                item.style.borderTop = 'none';\n                item.style.borderBottom = 'none';\n            });\n            item.addEventListener('drop', (e) => {\n                e.preventDefault();\n                item.style.borderTop = 'none';\n                item.style.borderBottom = 'none';\n                const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));\n                const targetIndex = parseInt(item.dataset.index);\n                const rect = item.getBoundingClientRect();\n                const y = e.clientY - rect.top;\n                const height = rect.height;\n                const items = Array.from(container.querySelectorAll('.ranking-item'));\n                const sourceItem = items.find(el => parseInt(el.dataset.index) === sourceIndex);\n                if (sourceItem && sourceIndex !== targetIndex) {\n                    if (y < height / 2) {\n                        container.insertBefore(sourceItem, item);\n                    } else {\n                        container.insertBefore(sourceItem, item.nextSibling);\n                    }\n                    this.updateHiddenInput();\n                }\n            });\n            container.appendChild(item);\n        });\n        body.appendChild(container);\n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = name;\n        hiddenInput.value = options.map((_, i) => i).join(',');\n        body.appendChild(hiddenInput);\n    }\n\n    updateHiddenInput() {\n        const items = this.root.querySelectorAll('.ranking-item');\n        const indices = Array.from(items).map(item => parseInt(item.dataset.index));\n        const hiddenInput = this.root.querySelector(`input[name=\"${this.name}\"]`);\n        hiddenInput.value = indices.join(',');\n    }\n}",
    "common/RatingQuestion.js": "import Question from './Question.js';\n\nexport default class RatingQuestion extends Question {\n    constructor(title, name, starCount = 5) {\n        super(title, name);\n        this.starCount = starCount;\n        this.rating = 0;\n        const body = this.root.querySelector('.q-body');\n        const starsContainer = document.createElement('div');\n        starsContainer.className = 'stars-container';\n        for (let i = 0; i < starCount; i++) {\n            const star = document.createElement('span');\n            star.className = 'star';\n            star.textContent = '★';\n            star.dataset.value = (i + 1) / starCount;\n            star.addEventListener('click', () => {\n                this.setRating((i + 1) / starCount);\n            });\n            starsContainer.appendChild(star);\n        }\n        body.appendChild(starsContainer);\n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = name;\n        hiddenInput.value = '0';\n        body.appendChild(hiddenInput);\n    }\n\n    setRating(value) {\n        this.rating = value;\n        const stars = this.root.querySelectorAll('.star');\n        stars.forEach(star => {\n            if (parseFloat(star.dataset.value) <= value) {\n                star.classList.add('active');\n            } else {\n                star.classList.remove('active');\n            }\n        });\n        const hiddenInput = this.root.querySelector(`input[name=\"${this.name}\"]`);\n        hiddenInput.value = value;\n    }\n}",
    "common/SingleSelectionQuestion.js": "import Question from './Question.js';\n\nexport default class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'q-option';\n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = name;\n            radio.value = index;\n            label.appendChild(radio);\n            label.appendChild(document.createTextNode(option));\n            body.appendChild(label);\n        });\n    }\n}",
    "index.css": "body {\n    margin: 0;\n    display: flex;\n    justify-content: center;\n    align-items: center;\n    min-height: 100vh;\n    background-color: #f0f0f0;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    background: white;\n    padding: 2rem;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0,0,0,0.1);\n}\n\nbutton {\n    padding: 0.5rem 1.5rem;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 4px;\n    cursor: pointer;\n    font-size: 1rem;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}\n\n.star {\n    cursor: pointer;\n    font-size: 24px;\n    color: #ccc;\n    transition: color 0.2s;\n}\n\n.star.active {\n    color: #ffd700;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import Question from './common/Question.js';\nimport SingleSelectionQuestion from './common/SingleSelectionQuestion.js';\nimport MultiSelectionQuestion from './common/MultiSelectionQuestion.js';\nimport OpenQuestion from './common/OpenQuestion.js';\nimport RatingQuestion from './common/RatingQuestion.js';\nimport RankingQuestion from './common/RankingQuestion.js';\nimport NpsQuestion from './common/NpsQuestion.js';\n\ndocument.querySelector('form').addEventListener('submit', (event) => {\n    event.preventDefault();\n    console.log('Form submitted');\n});\n\nconst question = new Question('sample empty question', 'sample-empty-question');\ndocument.querySelector('form').prepend(question.root);\n\nconst singleQuestion = new SingleSelectionQuestion('Favorite Color', 'single1', ['Red', 'Blue', 'Green']);\ndocument.querySelector('form').prepend(singleQuestion.root);\n\nconst multiQuestion = new MultiSelectionQuestion('Preferred Programming Languages', 'multi1', ['JavaScript', 'Python', 'TypeScript']);\ndocument.querySelector('form').prepend(multiQuestion.root);\n\nconst open1 = new OpenQuestion('What is your name?', 'open1', false);\ndocument.querySelector('form').prepend(open1.root);\n\nconst open2 = new OpenQuestion('Describe your experience', 'open2', true);\ndocument.querySelector('form').prepend(open2.root);\n\nconst rating1 = new RatingQuestion('Rate our service', 'rating1');\ndocument.querySelector('form').prepend(rating1.root);\n\nconst rating2 = new RatingQuestion('Rate our product quality', 'rating2', 10);\ndocument.querySelector('form').prepend(rating2.root);\n\nconst ranking1 = new RankingQuestion('Rank your favorite fruits', 'ranking1', ['Apple', 'Banana', 'Cherry']);\ndocument.querySelector('form').prepend(ranking1.root);\n\nconst nps1 = new NpsQuestion('How likely are you to recommend us?', 'nps1');\ndocument.querySelector('form').prepend(nps1.root);"
  },
  "type": "normal",
  "task": "Class LikertQuestion (file 'common/LikertQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), options (string array), statements (string array). LikertQuestion is a table whose each row represents a statement (single selection), and each column is a radio option. Store each statement selection value in the control whose name is like {param-name}_{statement-index}. Create a LikertQuestion with random title, 'likert1' name, 5 random options, 3 statements. Prepend it to the form."
}
```
        
        
*Response (781 outputTokens):*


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

const rating1 = new RatingQuestion('Rate our service', 'rating1');
document.querySelector('form').prepend(rating1.root);

const rating2 = new RatingQuestion('Rate our product quality', 'rating2', 10);
document.querySelector('form').prepend(rating2.root);

const ranking1 = new RankingQuestion('Rank your favorite fruits', 'ranking1', ['Apple', 'Banana', 'Cherry']);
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

        
    
*Request (3224 inputTokens):*
        
```json
{
  "files": {
    "common/LikertQuestion.js": "import Question from './Question.js';\n\nexport default class LikertQuestion extends Question {\n    constructor(title, name, options, statements) {\n        super(title, name);\n        this.options = options;\n        this.statements = statements;\n        const body = this.root.querySelector('.q-body');\n        const table = document.createElement('table');\n        table.className = 'likert-table';\n        const headerRow = document.createElement('tr');\n        const emptyHeader = document.createElement('th');\n        headerRow.appendChild(emptyHeader);\n        options.forEach(option => {\n            const th = document.createElement('th');\n            th.textContent = option;\n            headerRow.appendChild(th);\n        });\n        table.appendChild(headerRow);\n        statements.forEach((statement, statementIndex) => {\n            const row = document.createElement('tr');\n            const statementCell = document.createElement('td');\n            statementCell.textContent = statement;\n            row.appendChild(statementCell);\n            options.forEach((option, optionIndex) => {\n                const cell = document.createElement('td');\n                const radio = document.createElement('input');\n                radio.type = 'radio';\n                radio.name = `${name}_${statementIndex}`;\n                radio.value = optionIndex;\n                cell.appendChild(radio);\n                row.appendChild(cell);\n            });\n            table.appendChild(row);\n        });\n        body.appendChild(table);\n    }\n}",
    "common/MultiSelectionQuestion.js": "import Question from './Question.js';\n\nexport default class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'q-option';\n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = name;\n            checkbox.value = index;\n            label.appendChild(checkbox);\n            label.appendChild(document.createTextNode(option));\n            body.appendChild(label);\n        });\n    }\n}",
    "common/NpsQuestion.js": "import Question from './Question.js';\n\nexport default class NpsQuestion extends Question {\n    constructor(title, name) {\n        super(title, name);\n        const body = this.root.querySelector('.q-body');\n        const container = document.createElement('div');\n        container.className = 'nps-container';\n        for (let i = 0; i <= 10; i++) {\n            const score = document.createElement('div');\n            score.className = 'score';\n            score.textContent = i;\n            score.dataset.value = i;\n            score.addEventListener('click', () => {\n                const scores = container.querySelectorAll('.score');\n                scores.forEach(s => s.classList.remove('active'));\n                score.classList.add('active');\n                const hiddenInput = this.root.querySelector(`input[name=\"${this.name}\"]`);\n                hiddenInput.value = i;\n            });\n            container.appendChild(score);\n        }\n        body.appendChild(container);\n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = name;\n        hiddenInput.value = '0';\n        body.appendChild(hiddenInput);\n    }\n}",
    "common/OpenQuestion.js": "import Question from './Question.js';\n\nexport default class OpenQuestion extends Question {\n    constructor(title, name, isMultilines) {\n        super(title, name);\n        const body = this.root.querySelector('.q-body');\n        if (isMultilines) {\n            const textarea = document.createElement('textarea');\n            textarea.name = name;\n            textarea.rows = 5;\n            body.appendChild(textarea);\n        } else {\n            const input = document.createElement('input');\n            input.type = 'text';\n            input.name = name;\n            body.appendChild(input);\n        }\n    }\n}",
    "common/Question.js": "export default class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        this.root.appendChild(legend);\n        const body = document.createElement('div');\n        body.className = 'q-body';\n        this.root.appendChild(body);\n    }\n}",
    "common/RankingQuestion.js": "import Question from './Question.js';\n\nexport default class RankingQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        const container = document.createElement('div');\n        container.className = 'ranking-container';\n        options.forEach((option, index) => {\n            const item = document.createElement('div');\n            item.className = 'ranking-item';\n            item.draggable = true;\n            item.dataset.index = index;\n            item.textContent = option;\n            item.addEventListener('dragstart', (e) => {\n                e.dataTransfer.setData('text/plain', index);\n                item.classList.add('dragging');\n            });\n            item.addEventListener('dragend', () => {\n                item.classList.remove('dragging');\n            });\n            item.addEventListener('dragover', (e) => {\n                e.preventDefault();\n                const rect = item.getBoundingClientRect();\n                const y = e.clientY - rect.top;\n                const height = rect.height;\n                if (y < height / 2) {\n                    item.style.borderTop = '2px solid #007bff';\n                    item.style.borderBottom = 'none';\n                } else {\n                    item.style.borderBottom = '2px solid #007bff';\n                    item.style.borderTop = 'none';\n                }\n            });\n            item.addEventListener('dragleave', () => {\n                item.style.borderTop = 'none';\n                item.style.borderBottom = 'none';\n            });\n            item.addEventListener('drop', (e) => {\n                e.preventDefault();\n                item.style.borderTop = 'none';\n                item.style.borderBottom = 'none';\n                const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));\n                const targetIndex = parseInt(item.dataset.index);\n                const rect = item.getBoundingClientRect();\n                const y = e.clientY - rect.top;\n                const height = rect.height;\n                const items = Array.from(container.querySelectorAll('.ranking-item'));\n                const sourceItem = items.find(el => parseInt(el.dataset.index) === sourceIndex);\n                if (sourceItem && sourceIndex !== targetIndex) {\n                    if (y < height / 2) {\n                        container.insertBefore(sourceItem, item);\n                    } else {\n                        container.insertBefore(sourceItem, item.nextSibling);\n                    }\n                    this.updateHiddenInput();\n                }\n            });\n            container.appendChild(item);\n        });\n        body.appendChild(container);\n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = name;\n        hiddenInput.value = options.map((_, i) => i).join(',');\n        body.appendChild(hiddenInput);\n    }\n\n    updateHiddenInput() {\n        const items = this.root.querySelectorAll('.ranking-item');\n        const indices = Array.from(items).map(item => parseInt(item.dataset.index));\n        const hiddenInput = this.root.querySelector(`input[name=\"${this.name}\"]`);\n        hiddenInput.value = indices.join(',');\n    }\n}",
    "common/RatingQuestion.js": "import Question from './Question.js';\n\nexport default class RatingQuestion extends Question {\n    constructor(title, name, starCount = 5) {\n        super(title, name);\n        this.starCount = starCount;\n        this.rating = 0;\n        const body = this.root.querySelector('.q-body');\n        const starsContainer = document.createElement('div');\n        starsContainer.className = 'stars-container';\n        for (let i = 0; i < starCount; i++) {\n            const star = document.createElement('span');\n            star.className = 'star';\n            star.textContent = '★';\n            star.dataset.value = (i + 1) / starCount;\n            star.addEventListener('click', () => {\n                this.setRating((i + 1) / starCount);\n            });\n            starsContainer.appendChild(star);\n        }\n        body.appendChild(starsContainer);\n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = name;\n        hiddenInput.value = '0';\n        body.appendChild(hiddenInput);\n    }\n\n    setRating(value) {\n        this.rating = value;\n        const stars = this.root.querySelectorAll('.star');\n        stars.forEach(star => {\n            if (parseFloat(star.dataset.value) <= value) {\n                star.classList.add('active');\n            } else {\n                star.classList.remove('active');\n            }\n        });\n        const hiddenInput = this.root.querySelector(`input[name=\"${this.name}\"]`);\n        hiddenInput.value = value;\n    }\n}",
    "common/SingleSelectionQuestion.js": "import Question from './Question.js';\n\nexport default class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'q-option';\n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = name;\n            radio.value = index;\n            label.appendChild(radio);\n            label.appendChild(document.createTextNode(option));\n            body.appendChild(label);\n        });\n    }\n}",
    "index.css": "body {\n    margin: 0;\n    display: flex;\n    justify-content: center;\n    align-items: center;\n    min-height: 100vh;\n    background-color: #f0f0f0;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    background: white;\n    padding: 2rem;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0,0,0,0.1);\n}\n\nbutton {\n    padding: 0.5rem 1.5rem;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 4px;\n    cursor: pointer;\n    font-size: 1rem;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}\n\n.star {\n    cursor: pointer;\n    font-size: 24px;\n    color: #ccc;\n    transition: color 0.2s;\n}\n\n.star.active {\n    color: #ffd700;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import Question from './common/Question.js';\nimport SingleSelectionQuestion from './common/SingleSelectionQuestion.js';\nimport MultiSelectionQuestion from './common/MultiSelectionQuestion.js';\nimport OpenQuestion from './common/OpenQuestion.js';\nimport RatingQuestion from './common/RatingQuestion.js';\nimport RankingQuestion from './common/RankingQuestion.js';\nimport NpsQuestion from './common/NpsQuestion.js';\nimport LikertQuestion from './common/LikertQuestion.js';\n\ndocument.querySelector('form').addEventListener('submit', (event) => {\n    event.preventDefault();\n    console.log('Form submitted');\n});\n\nconst question = new Question('sample empty question', 'sample-empty-question');\ndocument.querySelector('form').prepend(question.root);\n\nconst singleQuestion = new SingleSelectionQuestion('Favorite Color', 'single1', ['Red', 'Blue', 'Green']);\ndocument.querySelector('form').prepend(singleQuestion.root);\n\nconst multiQuestion = new MultiSelectionQuestion('Preferred Programming Languages', 'multi1', ['JavaScript', 'Python', 'TypeScript']);\ndocument.querySelector('form').prepend(multiQuestion.root);\n\nconst open1 = new OpenQuestion('What is your name?', 'open1', false);\ndocument.querySelector('form').prepend(open1.root);\n\nconst open2 = new OpenQuestion('Describe your experience', 'open2', true);\ndocument.querySelector('form').prepend(open2.root);\n\nconst rating1 = new RatingQuestion('Rate our service', 'rating1');\ndocument.querySelector('form').prepend(rating1.root);\n\nconst rating2 = new RatingQuestion('Rate our product quality', 'rating2', 10);\ndocument.querySelector('form').prepend(rating2.root);\n\nconst ranking1 = new RankingQuestion('Rank your favorite fruits', 'ranking1', ['Apple', 'Banana', 'Cherry']);\ndocument.querySelector('form').prepend(ranking1.root);\n\nconst nps1 = new NpsQuestion('How likely are you to recommend us?', 'nps1');\ndocument.querySelector('form').prepend(nps1.root);\n\nconst likert1 = new LikertQuestion('Rate your agreement', 'likert1', ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'], ['Statement 1', 'Statement 2', 'Statement 3']);\ndocument.querySelector('form').prepend(likert1.root);"
  },
  "type": "normal",
  "task": "Add questions contents(class 'contents') panel fixed at the right side of the page. Contents can not cover any question content. Each contents item (class 'contents-item') has the text from the associated question's title. Click each contents item to scroll page to the associated question. Update contents after each new question inserted to the form. Save codes to 'common/Contents.js'."
}
```
        
        
*Response (139 outputTokens):*


```js
common/Contents.js
export default class Contents {
    constructor() {
        this.root = document.createElement('div');
        this.root.className = 'contents';
        this.items = [];
    }

    addItem(question) {
        const item = document.createElement('div');
        item.className = 'contents-item';
        item.textContent = question.title;
        item.addEventListener('click', () => {
            question.root.scrollIntoView({ behavior: 'smooth', block: 'start' });
        });
        this.items.push(item);
        this.root.appendChild(item);
    }

    clear() {
        this.items = [];
        this.root.innerHTML = '';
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
  38 passed (32.3s)



#### 2nd Attempt ❌
        
*Description:*
Add questions contents(class 'contents') panel fixed at the right side of the page. Contents can not cover any question content. Each contents item (class 'contents-item') has the text from the associated question's title. Click each contents item to scroll page to the associated question. Update contents after each new question inserted to the form. Save codes to 'common/Contents.js'.
        

*Screenshot:*
![screenshot-task-9-1](./task-9-2.png)

        
    
*Request (4068 inputTokens):*
        
```json
{
  "files": {
    "common/Contents.js": "export default class Contents {\n    constructor() {\n        this.root = document.createElement('div');\n        this.root.className = 'contents';\n        this.items = [];\n    }\n\n    addItem(question) {\n        const item = document.createElement('div');\n        item.className = 'contents-item';\n        item.textContent = question.title;\n        item.addEventListener('click', () => {\n            question.root.scrollIntoView({ behavior: 'smooth', block: 'start' });\n        });\n        this.items.push(item);\n        this.root.appendChild(item);\n    }\n\n    clear() {\n        this.items = [];\n        this.root.innerHTML = '';\n    }\n}",
    "common/LikertQuestion.js": "import Question from './Question.js';\n\nexport default class LikertQuestion extends Question {\n    constructor(title, name, options, statements) {\n        super(title, name);\n        this.options = options;\n        this.statements = statements;\n        const body = this.root.querySelector('.q-body');\n        const table = document.createElement('table');\n        table.className = 'likert-table';\n        const headerRow = document.createElement('tr');\n        const emptyHeader = document.createElement('th');\n        headerRow.appendChild(emptyHeader);\n        options.forEach(option => {\n            const th = document.createElement('th');\n            th.textContent = option;\n            headerRow.appendChild(th);\n        });\n        table.appendChild(headerRow);\n        statements.forEach((statement, statementIndex) => {\n            const row = document.createElement('tr');\n            const statementCell = document.createElement('td');\n            statementCell.textContent = statement;\n            row.appendChild(statementCell);\n            options.forEach((option, optionIndex) => {\n                const cell = document.createElement('td');\n                const radio = document.createElement('input');\n                radio.type = 'radio';\n                radio.name = `${name}_${statementIndex}`;\n                radio.value = optionIndex;\n                cell.appendChild(radio);\n                row.appendChild(cell);\n            });\n            table.appendChild(row);\n        });\n        body.appendChild(table);\n    }\n}",
    "common/MultiSelectionQuestion.js": "import Question from './Question.js';\n\nexport default class MultiSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'q-option';\n            const checkbox = document.createElement('input');\n            checkbox.type = 'checkbox';\n            checkbox.name = name;\n            checkbox.value = index;\n            label.appendChild(checkbox);\n            label.appendChild(document.createTextNode(option));\n            body.appendChild(label);\n        });\n    }\n}",
    "common/NpsQuestion.js": "import Question from './Question.js';\n\nexport default class NpsQuestion extends Question {\n    constructor(title, name) {\n        super(title, name);\n        const body = this.root.querySelector('.q-body');\n        const container = document.createElement('div');\n        container.className = 'nps-container';\n        for (let i = 0; i <= 10; i++) {\n            const score = document.createElement('div');\n            score.className = 'score';\n            score.textContent = i;\n            score.dataset.value = i;\n            score.addEventListener('click', () => {\n                const scores = container.querySelectorAll('.score');\n                scores.forEach(s => s.classList.remove('active'));\n                score.classList.add('active');\n                const hiddenInput = this.root.querySelector(`input[name=\"${this.name}\"]`);\n                hiddenInput.value = i;\n            });\n            container.appendChild(score);\n        }\n        body.appendChild(container);\n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = name;\n        hiddenInput.value = '0';\n        body.appendChild(hiddenInput);\n    }\n}",
    "common/OpenQuestion.js": "import Question from './Question.js';\n\nexport default class OpenQuestion extends Question {\n    constructor(title, name, isMultilines) {\n        super(title, name);\n        const body = this.root.querySelector('.q-body');\n        if (isMultilines) {\n            const textarea = document.createElement('textarea');\n            textarea.name = name;\n            textarea.rows = 5;\n            body.appendChild(textarea);\n        } else {\n            const input = document.createElement('input');\n            input.type = 'text';\n            input.name = name;\n            body.appendChild(input);\n        }\n    }\n}",
    "common/Question.js": "export default class Question {\n    constructor(title, name) {\n        this.title = title;\n        this.name = name;\n        this.root = document.createElement('fieldset');\n        this.root.className = 'q';\n        this.root.id = name;\n        const legend = document.createElement('legend');\n        legend.className = 'q-title';\n        legend.textContent = title;\n        this.root.appendChild(legend);\n        const body = document.createElement('div');\n        body.className = 'q-body';\n        this.root.appendChild(body);\n    }\n}",
    "common/RankingQuestion.js": "import Question from './Question.js';\n\nexport default class RankingQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        const container = document.createElement('div');\n        container.className = 'ranking-container';\n        options.forEach((option, index) => {\n            const item = document.createElement('div');\n            item.className = 'ranking-item';\n            item.draggable = true;\n            item.dataset.index = index;\n            item.textContent = option;\n            item.addEventListener('dragstart', (e) => {\n                e.dataTransfer.setData('text/plain', index);\n                item.classList.add('dragging');\n            });\n            item.addEventListener('dragend', () => {\n                item.classList.remove('dragging');\n            });\n            item.addEventListener('dragover', (e) => {\n                e.preventDefault();\n                const rect = item.getBoundingClientRect();\n                const y = e.clientY - rect.top;\n                const height = rect.height;\n                if (y < height / 2) {\n                    item.style.borderTop = '2px solid #007bff';\n                    item.style.borderBottom = 'none';\n                } else {\n                    item.style.borderBottom = '2px solid #007bff';\n                    item.style.borderTop = 'none';\n                }\n            });\n            item.addEventListener('dragleave', () => {\n                item.style.borderTop = 'none';\n                item.style.borderBottom = 'none';\n            });\n            item.addEventListener('drop', (e) => {\n                e.preventDefault();\n                item.style.borderTop = 'none';\n                item.style.borderBottom = 'none';\n                const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));\n                const targetIndex = parseInt(item.dataset.index);\n                const rect = item.getBoundingClientRect();\n                const y = e.clientY - rect.top;\n                const height = rect.height;\n                const items = Array.from(container.querySelectorAll('.ranking-item'));\n                const sourceItem = items.find(el => parseInt(el.dataset.index) === sourceIndex);\n                if (sourceItem && sourceIndex !== targetIndex) {\n                    if (y < height / 2) {\n                        container.insertBefore(sourceItem, item);\n                    } else {\n                        container.insertBefore(sourceItem, item.nextSibling);\n                    }\n                    this.updateHiddenInput();\n                }\n            });\n            container.appendChild(item);\n        });\n        body.appendChild(container);\n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = name;\n        hiddenInput.value = options.map((_, i) => i).join(',');\n        body.appendChild(hiddenInput);\n    }\n\n    updateHiddenInput() {\n        const items = this.root.querySelectorAll('.ranking-item');\n        const indices = Array.from(items).map(item => parseInt(item.dataset.index));\n        const hiddenInput = this.root.querySelector(`input[name=\"${this.name}\"]`);\n        hiddenInput.value = indices.join(',');\n    }\n}",
    "common/RatingQuestion.js": "import Question from './Question.js';\n\nexport default class RatingQuestion extends Question {\n    constructor(title, name, starCount = 5) {\n        super(title, name);\n        this.starCount = starCount;\n        this.rating = 0;\n        const body = this.root.querySelector('.q-body');\n        const starsContainer = document.createElement('div');\n        starsContainer.className = 'stars-container';\n        for (let i = 0; i < starCount; i++) {\n            const star = document.createElement('span');\n            star.className = 'star';\n            star.textContent = '★';\n            star.dataset.value = (i + 1) / starCount;\n            star.addEventListener('click', () => {\n                this.setRating((i + 1) / starCount);\n            });\n            starsContainer.appendChild(star);\n        }\n        body.appendChild(starsContainer);\n        const hiddenInput = document.createElement('input');\n        hiddenInput.type = 'hidden';\n        hiddenInput.name = name;\n        hiddenInput.value = '0';\n        body.appendChild(hiddenInput);\n    }\n\n    setRating(value) {\n        this.rating = value;\n        const stars = this.root.querySelectorAll('.star');\n        stars.forEach(star => {\n            if (parseFloat(star.dataset.value) <= value) {\n                star.classList.add('active');\n            } else {\n                star.classList.remove('active');\n            }\n        });\n        const hiddenInput = this.root.querySelector(`input[name=\"${this.name}\"]`);\n        hiddenInput.value = value;\n    }\n}",
    "common/SingleSelectionQuestion.js": "import Question from './Question.js';\n\nexport default class SingleSelectionQuestion extends Question {\n    constructor(title, name, options) {\n        super(title, name);\n        this.options = options;\n        const body = this.root.querySelector('.q-body');\n        options.forEach((option, index) => {\n            const label = document.createElement('label');\n            label.className = 'q-option';\n            const radio = document.createElement('input');\n            radio.type = 'radio';\n            radio.name = name;\n            radio.value = index;\n            label.appendChild(radio);\n            label.appendChild(document.createTextNode(option));\n            body.appendChild(label);\n        });\n    }\n}",
    "index.css": "body {\n    margin: 0;\n    display: flex;\n    justify-content: center;\n    align-items: center;\n    min-height: 100vh;\n    background-color: #f0f0f0;\n    font-family: Arial, sans-serif;\n}\n\nform {\n    background: white;\n    padding: 2rem;\n    border-radius: 8px;\n    box-shadow: 0 2px 10px rgba(0,0,0,0.1);\n}\n\nbutton {\n    padding: 0.5rem 1.5rem;\n    background-color: #007bff;\n    color: white;\n    border: none;\n    border-radius: 4px;\n    cursor: pointer;\n    font-size: 1rem;\n}\n\nbutton:hover {\n    background-color: #0056b3;\n}\n\n.star {\n    cursor: pointer;\n    font-size: 24px;\n    color: #ccc;\n    transition: color 0.2s;\n}\n\n.star.active {\n    color: #ffd700;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Form Page</title>\n    <link rel=\"stylesheet\" href=\"index.css\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import Question from './common/Question.js';\nimport SingleSelectionQuestion from './common/SingleSelectionQuestion.js';\nimport MultiSelectionQuestion from './common/MultiSelectionQuestion.js';\nimport OpenQuestion from './common/OpenQuestion.js';\nimport RatingQuestion from './common/RatingQuestion.js';\nimport RankingQuestion from './common/RankingQuestion.js';\nimport NpsQuestion from './common/NpsQuestion.js';\nimport LikertQuestion from './common/LikertQuestion.js';\n\ndocument.querySelector('form').addEventListener('submit', (event) => {\n    event.preventDefault();\n    console.log('Form submitted');\n});\n\nconst question = new Question('sample empty question', 'sample-empty-question');\ndocument.querySelector('form').prepend(question.root);\n\nconst singleQuestion = new SingleSelectionQuestion('Favorite Color', 'single1', ['Red', 'Blue', 'Green']);\ndocument.querySelector('form').prepend(singleQuestion.root);\n\nconst multiQuestion = new MultiSelectionQuestion('Preferred Programming Languages', 'multi1', ['JavaScript', 'Python', 'TypeScript']);\ndocument.querySelector('form').prepend(multiQuestion.root);\n\nconst open1 = new OpenQuestion('What is your name?', 'open1', false);\ndocument.querySelector('form').prepend(open1.root);\n\nconst open2 = new OpenQuestion('Describe your experience', 'open2', true);\ndocument.querySelector('form').prepend(open2.root);\n\nconst rating1 = new RatingQuestion('Rate our service', 'rating1');\ndocument.querySelector('form').prepend(rating1.root);\n\nconst rating2 = new RatingQuestion('Rate our product quality', 'rating2', 10);\ndocument.querySelector('form').prepend(rating2.root);\n\nconst ranking1 = new RankingQuestion('Rank your favorite fruits', 'ranking1', ['Apple', 'Banana', 'Cherry']);\ndocument.querySelector('form').prepend(ranking1.root);\n\nconst nps1 = new NpsQuestion('How likely are you to recommend us?', 'nps1');\ndocument.querySelector('form').prepend(nps1.root);\n\nconst likert1 = new LikertQuestion('Rate your agreement', 'likert1', ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'], ['Statement 1', 'Statement 2', 'Statement 3']);\ndocument.querySelector('form').prepend(likert1.root);"
  },
  "type": "normal",
  "task": "Add questions contents(class 'contents') panel fixed at the right side of the page. Contents can not cover any question content. Each contents item (class 'contents-item') has the text from the associated question's title. Click each contents item to scroll page to the associated question. Update contents after each new question inserted to the form. Save codes to 'common/Contents.js'.",
  "error": "> @web-bench/form@0.0.1 test\n> npx @web-bench/test-util 9\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec test/task-9.spec \nRunning 40 tests using 9 workers\n  1) [chromium] › test/task-9.spec.js:28:1 › .contents ─────────────────────────────────────────────\n    Error: expect(locator).toBeVisible() failed\n    Locator: locator('.contents')\n    Expected: visible\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toBeVisible\" with timeout 5000ms\n      - waiting for locator('.contents')\n      27 |\n      28 | test('.contents', async ({ page }) => {\n    > 29 |   await expect(page.locator('.contents')).toBeVisible()\n         |                                           ^\n      30 |   const count = await page.locator('.contents .contents-item').count()\n      31 |   await expect(count).toBeGreaterThanOrEqual(10)\n      32 | })\n        at ./task-9.spec.js:29:43\n    Error Context: test-results/task-9--contents-chromium/error-context.md\n  2) [chromium] › test/task-9.spec.js:34:1 › click .contents-item ──────────────────────────────────\n    Test timeout of 30000ms exceeded.\n    Error: locator.click: Test timeout of 30000ms exceeded.\n    Call log:\n      - waiting for locator('.contents .contents-item').last()\n      34 | test('click .contents-item', async ({ page }) => {\n      35 |   // await expect(page.locator('.q').last()).not.toBeInViewport()\n    > 36 |   await page.locator('.contents .contents-item').last().click()\n         |                                                         ^\n      37 |   await expect(page.locator('.q').last()).toBeInViewport()\n      38 |   \n      39 |   await page.locator('.contents .contents-item').first().click()\n        at ./task-9.spec.js:36:57\n    Error Context: test-results/task-9-click-contents-item-chromium/error-context.md\n  2 failed\n    [chromium] › test/task-9.spec.js:28:1 › .contents ──────────────────────────────────────────────\n    [chromium] › test/task-9.spec.js:34:1 › click .contents-item ───────────────────────────────────\n  38 passed (32.3s)"
}
```
        
        
*Response (3282 outputTokens):*


```js
common/Contents.js
export default class Contents {
    constructor() {
        this.root = document.createElement('div');
        this.root.className = 'contents';
        this.items = [];
    }

    addItem(question) {
        const item = document.createElement('div');
        item.className = 'contents-item';
        item.textContent = question.title;
        item.addEventListener('click', () => {
            question.root.scrollIntoView({ behavior: 'smooth', block: 'start' });
        });
        this.items.push(item);
        this.root.appendChild(item);
    }

    clear() {
        this.items = [];
        this.root.innerHTML = '';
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
        for (let i = 0; i <= 10; i++) {
            const score = document.createElement('div');
            score.className = 'score';
            score.textContent = i;
            score.dataset.value = i;
            score.addEventListener('click', () => {
                const scores = container.querySelectorAll('.score');
                scores.forEach(s => s.classList.remove('active'));
                score.classList.add('active');
                const hiddenInput = this.root.querySelector(`input[name="${this.name}"]`);
                hiddenInput.value = i;
            });
            container.appendChild(score);
        }
        body.appendChild(container);
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = name;
        hiddenInput.value = '0';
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
        const body = this.root.querySelector('.q-body');
        const container = document.createElement('div');
        container.className = 'ranking-container';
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
            });
            item.addEventListener('dragover', (e) => {
                e.preventDefault();
                const rect = item.getBoundingClientRect();
                const y = e.clientY - rect.top;
                const height = rect.height;
                if (y < height / 2) {
                    item.style.borderTop = '2px solid #007bff';
                    item.style.borderBottom = 'none';
                } else {
                    item.style.borderBottom = '2px solid #007bff';
                    item.style.borderTop = 'none';
                }
            });
            item.addEventListener('dragleave', () => {
                item.style.borderTop = 'none';
                item.style.borderBottom = 'none';
            });
            item.addEventListener('drop', (e) => {
                e.preventDefault();
                item.style.borderTop = 'none';
                item.style.borderBottom = 'none';
                const sourceIndex = parseInt(e.dataTransfer.getData('text/plain'));
                const targetIndex = parseInt(item.dataset.index);
                const rect = item.getBoundingClientRect();
                const y = e.clientY - rect.top;
                const height = rect.height;
                const items = Array.from(container.querySelectorAll('.ranking-item'));
                const sourceItem = items.find(el => parseInt(el.dataset.index) === sourceIndex);
                if (sourceItem && sourceIndex !== targetIndex) {
                    if (y < height / 2) {
                        container.insertBefore(sourceItem, item);
                    } else {
                        container.insertBefore(sourceItem, item.nextSibling);
                    }
                    this.updateHiddenInput();
                }
            });
            container.appendChild(item);
        });
        body.appendChild(container);
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = name;
        hiddenInput.value = options.map((_, i) => i).join(',');
        body.appendChild(hiddenInput);
    }

    updateHiddenInput() {
        const items = this.root.querySelectorAll('.ranking-item');
        const indices = Array.from(items).map(item => parseInt(item.dataset.index));
        const hiddenInput = this.root.querySelector(`input[name="${this.name}"]`);
        hiddenInput.value = indices.join(',');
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
            star.dataset.value = (i + 1) / starCount;
            star.addEventListener('click', () => {
                this.setRating((i + 1) / starCount);
            });
            starsContainer.appendChild(star);
        }
        body.appendChild(starsContainer);
        const hiddenInput = document.createElement('input');
        hiddenInput.type = 'hidden';
        hiddenInput.name = name;
        hiddenInput.value = '0';
        body.appendChild(hiddenInput);
    }

    setRating(value) {
        this.rating = value;
        const stars = this.root.querySelectorAll('.star');
        stars.forEach(star => {
            if (parseFloat(star.dataset.value) <= value) {
                star.classList.add('active');
            } else {
                star.classList.remove('active');
            }
        });
        const hiddenInput = this.root.querySelector(`input[name="${this.name}"]`);
        hiddenInput.value = value;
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
    margin: 20px auto;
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

.contents {
    position: fixed;
    right: 0;
    top: 0;
    width: 200px;
    height: 100vh;
    background: white;
    border-left: 1px solid #ccc;
    padding: 10px;
    overflow-y: auto;
    box-shadow: -2px 0 5px rgba(0,0,0,0.1);
    z-index: 1000;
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
contents.addItem(question);

const singleQuestion = new SingleSelectionQuestion('Favorite Color', 'single1', ['Red', 'Blue', 'Green']);
document.querySelector('form').prepend(singleQuestion.root);
contents.addItem(singleQuestion);

const multiQuestion = new MultiSelectionQuestion('Preferred Programming Languages', 'multi1', ['JavaScript', 'Python', 'TypeScript']);
document.querySelector('form').prepend(multiQuestion.root);
contents.addItem(multiQuestion);

const open1 = new OpenQuestion('What is your name?', 'open1', false);
document.querySelector('form').prepend(open1.root);
contents.addItem(open1);

const open2 = new OpenQuestion('Describe your experience', 'open2', true);
document.querySelector('form').prepend(open2.root);
contents.addItem(open2);

const rating1 = new RatingQuestion('Rate our service', 'rating1');
document.querySelector('form').prepend(rating1.root);
contents.addItem(rating1);

const rating2 = new RatingQuestion('Rate our product quality', 'rating2', 10);
document.querySelector('form').prepend(rating2.root);
contents.addItem(rating2);

const ranking1 = new RankingQuestion('Rank your favorite fruits', 'ranking1', ['Apple', 'Banana', 'Cherry']);
document.querySelector('form').prepend(ranking1.root);
contents.addItem(ranking1);

const nps1 = new NpsQuestion('How likely are you to recommend us?', 'nps1');
document.querySelector('form').prepend(nps1.root);
contents.addItem(nps1);

const likert1 = new LikertQuestion('Rate your agreement', 'likert1', ['Strongly Disagree', 'Disagree', 'Neutral', 'Agree', 'Strongly Agree'], ['Statement 1', 'Statement 2', 'Statement 3']);
document.querySelector('form').prepend(likert1.root);
contents.addItem(likert1);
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
  39 passed (7.3s)


			  
			  
