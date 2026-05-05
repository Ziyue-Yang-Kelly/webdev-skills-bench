
	  
# Evaluation Report for Less
  
* Model: gpt-5.1


* Tasks: 20
  
* Exported: 2026/05/03 15:34:50
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 20% |
|pass@2 | 20% |
|error@1 | 5% |
|inputTokens|34465|
|outputTokens|8810|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|init|✅ |- | 3761 | 680 |
|task-1|✅ |- | 4442 | 1251 |
|task-2|✅ |- | 5011 | 1651 |
|task-3|✅ |- | 5608 | 2071 |
|task-4|✅ |- | 5822 | 722 |
|task-5|❌ |❌ | 13582 | 3115 |

  
## Evaluation Details

### init
				
#### 1st Attempt ✅
        
*Description:*
Generate 2 pages with HTML/Less/JS (ES module) files. 'design.js' and 'common.less' are used by 'design.html' containing an empty form. 'preview.js' and 'common.less' are used by 'preview.html' containing a form (action 'submit') with a submit button. Do not add more elements to the forms.
Add filename after code block.
The filename should appear on the line following the language specifier in your code block.
The existing files: common.less,design.html,design.js,preview.html,preview.js
        

*Screenshot:*
![screenshot-init-0](./init-1.png)

        
    
*Request (3761 inputTokens):*
        
```json
{
  "files": {},
  "type": "init",
  "task": "Generate 2 pages with HTML/Less/JS (ES module) files. 'design.js' and 'common.less' are used by 'design.html' containing an empty form. 'preview.js' and 'common.less' are used by 'preview.html' containing a form (action 'submit') with a submit button. Do not add more elements to the forms.\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: common.less,design.html,design.js,preview.html,preview.js"
}
```
        
        
*Response (680 outputTokens):*


```html
design.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Design</title>
  <link rel="stylesheet/less" type="text/css" href="common.less">
  <script src="https://cdn.jsdelivr.net/npm/less@4.2.0"></script>
</head>
<body>
  <form>
  </form>
  <script type="module" src="design.js"></script>
</body>
</html>
```
  
  

```js
design.js
document.addEventListener('DOMContentLoaded', () => {
  const form = document.querySelector('form');
  if (!form) return;

  form.addEventListener('submit', event => {
    event.preventDefault();
  });
});
```
  
  

```html
preview.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Preview</title>
  <link rel="stylesheet/less" type="text/css" href="common.less">
  <script src="https://cdn.jsdelivr.net/npm/less@4.2.0"></script>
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
document.addEventListener('DOMContentLoaded', () => {
  const form = document.querySelector('form');
  if (!form) return;

  form.addEventListener('submit', event => {
    event.preventDefault();
    console.log('Form submitted for preview');
  });
});
```
  
  

```less
common.less
@base-font: Arial, sans-serif;
@primary-color: #2c3e50;
@accent-color: #3498db;
@border-radius: 4px;

* {
  box-sizing: border-box;
}

body {
  margin: 0;
  padding: 0;
  font-family: @base-font;
  background: #f5f6fa;
  color: @primary-color;
}

form {
  margin: 40px auto;
  padding: 20px;
  max-width: 480px;
  background: #ffffff;
  border: 1px solid lighten(@primary-color, 45%);
  border-radius: @border-radius;
  box-shadow: 0 2px 4px fade(@primary-color, 10%);
}

button[type='submit'] {
  display: inline-block;
  padding: 8px 16px;
  font-family: @base-font;
  font-size: 14px;
  color: #ffffff;
  background-color: @accent-color;
  border: none;
  border-radius: @border-radius;
  cursor: pointer;
  transition: background-color 0.2s ease-in-out;

  &:hover {
    background-color: darken(@accent-color, 8%);
  }

  &:active {
    background-color: darken(@accent-color, 12%);
  }

  &:disabled {
    background-color: lighten(@accent-color, 20%);
    cursor: not-allowed;
  }
}
```
  
  





			  
			  

### task-1
				
#### 1st Attempt ✅
        
*Description:*
JS class Question constructor params are: title (string), name (string), preview (boolean, default false), and has a member 'root'. 'Question.root' is a fieldset (class 'q', id is param 'name',) containing a title legend (class 'q-title') and a body container (class 'q-body'). Save codes as es-module file 'common/Question.js'. Add a button 'Add Question' (class 'add-question') in 'design.js', and click it to create a Question (random title and unique name) whose root is prepended to the form. Save styles to 'common/Question.less' imported by 'common.less'.
        

*Screenshot:*
![screenshot-task-1-0](./task-1-1.png)

        
    
*Request (4442 inputTokens):*
        
```json
{
  "files": {
    "common.less": "@base-font: Arial, sans-serif;\n@primary-color: #2c3e50;\n@accent-color: #3498db;\n@border-radius: 4px;\n\n* {\n  box-sizing: border-box;\n}\n\nbody {\n  margin: 0;\n  padding: 0;\n  font-family: @base-font;\n  background: #f5f6fa;\n  color: @primary-color;\n}\n\nform {\n  margin: 40px auto;\n  padding: 20px;\n  max-width: 480px;\n  background: #ffffff;\n  border: 1px solid lighten(@primary-color, 45%);\n  border-radius: @border-radius;\n  box-shadow: 0 2px 4px fade(@primary-color, 10%);\n}\n\nbutton[type='submit'] {\n  display: inline-block;\n  padding: 8px 16px;\n  font-family: @base-font;\n  font-size: 14px;\n  color: #ffffff;\n  background-color: @accent-color;\n  border: none;\n  border-radius: @border-radius;\n  cursor: pointer;\n  transition: background-color 0.2s ease-in-out;\n\n  &:hover {\n    background-color: darken(@accent-color, 8%);\n  }\n\n  &:active {\n    background-color: darken(@accent-color, 12%);\n  }\n\n  &:disabled {\n    background-color: lighten(@accent-color, 20%);\n    cursor: not-allowed;\n  }\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Design</title>\n  <link rel=\"stylesheet/less\" type=\"text/css\" href=\"common.less\">\n  <script src=\"https://cdn.jsdelivr.net/npm/less@4.2.0\"></script>\n</head>\n<body>\n  <form>\n  </form>\n  <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "document.addEventListener('DOMContentLoaded', () => {\n  const form = document.querySelector('form');\n  if (!form) return;\n\n  form.addEventListener('submit', event => {\n    event.preventDefault();\n  });\n});",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Preview</title>\n  <link rel=\"stylesheet/less\" type=\"text/css\" href=\"common.less\">\n  <script src=\"https://cdn.jsdelivr.net/npm/less@4.2.0\"></script>\n</head>\n<body>\n  <form action=\"submit\">\n    <button type=\"submit\">Submit</button>\n  </form>\n  <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "document.addEventListener('DOMContentLoaded', () => {\n  const form = document.querySelector('form');\n  if (!form) return;\n\n  form.addEventListener('submit', event => {\n    event.preventDefault();\n    console.log('Form submitted for preview');\n  });\n});"
  },
  "type": "normal",
  "task": "JS class Question constructor params are: title (string), name (string), preview (boolean, default false), and has a member 'root'. 'Question.root' is a fieldset (class 'q', id is param 'name',) containing a title legend (class 'q-title') and a body container (class 'q-body'). Save codes as es-module file 'common/Question.js'. Add a button 'Add Question' (class 'add-question') in 'design.js', and click it to create a Question (random title and unique name) whose root is prepended to the form. Save styles to 'common/Question.less' imported by 'common.less'."
}
```
        
        
*Response (1251 outputTokens):*


```less
common.less
@base-font: Arial, sans-serif;
@primary-color: #2c3e50;
@accent-color: #3498db;
@border-radius: 4px;

@import "common/Question.less";

* {
  box-sizing: border-box;
}

body {
  margin: 0;
  padding: 0;
  font-family: @base-font;
  background: #f5f6fa;
  color: @primary-color;
}

form {
  margin: 40px auto;
  padding: 20px;
  max-width: 480px;
  background: #ffffff;
  border: 1px solid lighten(@primary-color, 45%);
  border-radius: @border-radius;
  box-shadow: 0 2px 4px fade(@primary-color, 10%);
}

button[type='submit'] {
  display: inline-block;
  padding: 8px 16px;
  font-family: @base-font;
  font-size: 14px;
  color: #ffffff;
  background-color: @accent-color;
  border: none;
  border-radius: @border-radius;
  cursor: pointer;
  transition: background-color 0.2s ease-in-out;

  &:hover {
    background-color: darken(@accent-color, 8%);
  }

  &:active {
    background-color: darken(@accent-color, 12%);
  }

  &:disabled {
    background-color: lighten(@accent-color, 20%);
    cursor: not-allowed;
  }
}
```
  
  

```less
common/Question.less
.q {
  margin-bottom: 16px;
  padding: 12px 16px;
  border: 1px solid lighten(@primary-color, 40%);
  border-radius: @border-radius;
  background-color: #ffffff;

  .q-title {
    font-weight: bold;
    margin-bottom: 8px;
  }

  .q-body {
    font-size: 14px;
  }
}

.add-question {
  display: inline-block;
  margin-bottom: 16px;
  margin-right: 8px;
  padding: 8px 16px;
  font-family: @base-font;
  font-size: 14px;
  color: #ffffff;
  background-color: @accent-color;
  border: none;
  border-radius: @border-radius;
  cursor: pointer;
  transition: background-color 0.2s ease-in-out;

  &:hover {
    background-color: darken(@accent-color, 8%);
  }

  &:active {
    background-color: darken(@accent-color, 12%);
  }

  &:disabled {
    background-color: lighten(@accent-color, 20%);
    cursor: not-allowed;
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

    const fieldset = document.createElement('fieldset');
    fieldset.classList.add('q');
    fieldset.id = this.name;

    const legend = document.createElement('legend');
    legend.classList.add('q-title');
    legend.textContent = this.title;

    const body = document.createElement('div');
    body.classList.add('q-body');

    fieldset.appendChild(legend);
    fieldset.appendChild(body);

    this.root = fieldset;
  }
}
```
  
  

```html
design.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Design</title>
  <link rel="stylesheet/less" type="text/css" href="common.less">
  <script src="https://cdn.jsdelivr.net/npm/less@4.2.0"></script>
</head>
<body>
  <form>
  </form>
  <script type="module" src="design.js"></script>
</body>
</html>
```
  
  

```js
design.js
import { Question } from './common/Question.js';

let questionCounter = 0;

function createRandomQuestion() {
  questionCounter += 1;
  const randomId = Math.random().toString(36).slice(2, 8);
  const title = `Question ${questionCounter}`;
  const name = `q_${questionCounter}_${randomId}`;
  return new Question(title, name);
}

document.addEventListener('DOMContentLoaded', () => {
  const form = document.querySelector('form');
  if (!form) return;

  const addButton = document.createElement('button');
  addButton.type = 'button';
  addButton.classList.add('add-question');
  addButton.textContent = 'Add Question';
  form.prepend(addButton);

  addButton.addEventListener('click', () => {
    const question = createRandomQuestion();
    form.insertBefore(question.root, addButton.nextSibling);
  });

  form.addEventListener('submit', event => {
    event.preventDefault();
  });
});
```
  
  

```html
preview.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Preview</title>
  <link rel="stylesheet/less" type="text/css" href="common.less">
  <script src="https://cdn.jsdelivr.net/npm/less@4.2.0"></script>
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
document.addEventListener('DOMContentLoaded', () => {
  const form = document.querySelector('form');
  if (!form) return;

  form.addEventListener('submit', event => {
    event.preventDefault();
    console.log('Form submitted for preview');
  });
});
```
  
  





			  
			  

### task-2
				
#### 1st Attempt ✅
        
*Description:*
In design page, a Question title is clicked to edit (contenteditable=true) in place. In preview page, title can not be edited. Append 'Question.root' with a config panel (class 'q-config') containing a button (class 'q-remove') clicked to remove the question from the form. Config panel should be hidden in preview page. Extract all colors to LESS map variable '@color', all padding/margin value to LESS variables (using computed value) and all border properties to mixins. Use LESS functions to handle similar colors, e.g. lighter or darker colors. Save these variables and mixins to 'common/config.less' which should be imported by 'common.less'.
        

*Screenshot:*
![screenshot-task-2-0](./task-2-1.png)

        
    
*Request (5011 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n\n    const fieldset = document.createElement('fieldset');\n    fieldset.classList.add('q');\n    fieldset.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.classList.add('q-title');\n    legend.textContent = this.title;\n\n    const body = document.createElement('div');\n    body.classList.add('q-body');\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n\n    this.root = fieldset;\n  }\n}",
    "common/Question.less": ".q {\n  margin-bottom: 16px;\n  padding: 12px 16px;\n  border: 1px solid lighten(@primary-color, 40%);\n  border-radius: @border-radius;\n  background-color: #ffffff;\n\n  .q-title {\n    font-weight: bold;\n    margin-bottom: 8px;\n  }\n\n  .q-body {\n    font-size: 14px;\n  }\n}\n\n.add-question {\n  display: inline-block;\n  margin-bottom: 16px;\n  margin-right: 8px;\n  padding: 8px 16px;\n  font-family: @base-font;\n  font-size: 14px;\n  color: #ffffff;\n  background-color: @accent-color;\n  border: none;\n  border-radius: @border-radius;\n  cursor: pointer;\n  transition: background-color 0.2s ease-in-out;\n\n  &:hover {\n    background-color: darken(@accent-color, 8%);\n  }\n\n  &:active {\n    background-color: darken(@accent-color, 12%);\n  }\n\n  &:disabled {\n    background-color: lighten(@accent-color, 20%);\n    cursor: not-allowed;\n  }\n}",
    "common.less": "@base-font: Arial, sans-serif;\n@primary-color: #2c3e50;\n@accent-color: #3498db;\n@border-radius: 4px;\n\n@import \"common/Question.less\";\n\n* {\n  box-sizing: border-box;\n}\n\nbody {\n  margin: 0;\n  padding: 0;\n  font-family: @base-font;\n  background: #f5f6fa;\n  color: @primary-color;\n}\n\nform {\n  margin: 40px auto;\n  padding: 20px;\n  max-width: 480px;\n  background: #ffffff;\n  border: 1px solid lighten(@primary-color, 45%);\n  border-radius: @border-radius;\n  box-shadow: 0 2px 4px fade(@primary-color, 10%);\n}\n\nbutton[type='submit'] {\n  display: inline-block;\n  padding: 8px 16px;\n  font-family: @base-font;\n  font-size: 14px;\n  color: #ffffff;\n  background-color: @accent-color;\n  border: none;\n  border-radius: @border-radius;\n  cursor: pointer;\n  transition: background-color 0.2s ease-in-out;\n\n  &:hover {\n    background-color: darken(@accent-color, 8%);\n  }\n\n  &:active {\n    background-color: darken(@accent-color, 12%);\n  }\n\n  &:disabled {\n    background-color: lighten(@accent-color, 20%);\n    cursor: not-allowed;\n  }\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Design</title>\n  <link rel=\"stylesheet/less\" type=\"text/css\" href=\"common.less\">\n  <script src=\"https://cdn.jsdelivr.net/npm/less@4.2.0\"></script>\n</head>\n<body>\n  <form>\n  </form>\n  <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { Question } from './common/Question.js';\n\nlet questionCounter = 0;\n\nfunction createRandomQuestion() {\n  questionCounter += 1;\n  const randomId = Math.random().toString(36).slice(2, 8);\n  const title = `Question ${questionCounter}`;\n  const name = `q_${questionCounter}_${randomId}`;\n  return new Question(title, name);\n}\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const form = document.querySelector('form');\n  if (!form) return;\n\n  const addButton = document.createElement('button');\n  addButton.type = 'button';\n  addButton.classList.add('add-question');\n  addButton.textContent = 'Add Question';\n  form.prepend(addButton);\n\n  addButton.addEventListener('click', () => {\n    const question = createRandomQuestion();\n    form.insertBefore(question.root, addButton.nextSibling);\n  });\n\n  form.addEventListener('submit', event => {\n    event.preventDefault();\n  });\n});",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Preview</title>\n  <link rel=\"stylesheet/less\" type=\"text/css\" href=\"common.less\">\n  <script src=\"https://cdn.jsdelivr.net/npm/less@4.2.0\"></script>\n</head>\n<body>\n  <form action=\"submit\">\n    <button type=\"submit\">Submit</button>\n  </form>\n  <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "document.addEventListener('DOMContentLoaded', () => {\n  const form = document.querySelector('form');\n  if (!form) return;\n\n  form.addEventListener('submit', event => {\n    event.preventDefault();\n    console.log('Form submitted for preview');\n  });\n});"
  },
  "type": "normal",
  "task": "In design page, a Question title is clicked to edit (contenteditable=true) in place. In preview page, title can not be edited. Append 'Question.root' with a config panel (class 'q-config') containing a button (class 'q-remove') clicked to remove the question from the form. Config panel should be hidden in preview page. Extract all colors to LESS map variable '@color', all padding/margin value to LESS variables (using computed value) and all border properties to mixins. Use LESS functions to handle similar colors, e.g. lighter or darker colors. Save these variables and mixins to 'common/config.less' which should be imported by 'common.less'."
}
```
        
        
*Response (1651 outputTokens):*


```js
common/Question.js
export class Question {
  constructor(title, name, preview = false) {
    this.title = title;
    this.name = name;
    this.preview = preview;

    const fieldset = document.createElement('fieldset');
    fieldset.classList.add('q');
    fieldset.id = this.name;

    const legend = document.createElement('legend');
    legend.classList.add('q-title');
    legend.textContent = this.title;

    if (!this.preview) {
      legend.contentEditable = 'true';
    }

    const body = document.createElement('div');
    body.classList.add('q-body');

    const config = document.createElement('div');
    config.classList.add('q-config');

    if (this.preview) {
      config.classList.add('q-config-hidden');
    }

    const removeButton = document.createElement('button');
    removeButton.type = 'button';
    removeButton.classList.add('q-remove');
    removeButton.textContent = 'Remove';

    removeButton.addEventListener('click', () => {
      const form = fieldset.closest('form');
      if (form) {
        form.removeChild(fieldset);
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
  
  

```less
common/Question.less
.q {
  margin-bottom: @spacing-lg;
  padding: @spacing-sm @spacing-md;
  .border-base();
  border-color: @primary-border-color;
  border-radius: @border-radius;
  background-color: @color[white];

  .q-title {
    font-weight: bold;
    margin-bottom: @spacing-xs;
  }

  .q-body {
    font-size: 14px;
  }

  .q-config {
    margin-top: @spacing-sm;
    text-align: right;

    .q-remove {
      display: inline-block;
      padding: @spacing-xs @spacing-sm;
      font-family: @base-font;
      font-size: 12px;
      color: @color[white];
      background-color: @accent-color;
      border: none;
      border-radius: @border-radius;
      cursor: pointer;
      transition: background-color 0.2s ease-in-out;

      &:hover {
        background-color: @accent-color-hover;
      }

      &:active {
        background-color: @accent-color-active;
      }

      &:disabled {
        background-color: @accent-color-disabled;
        cursor: not-allowed;
      }
    }
  }

  .q-config-hidden {
    display: none;
  }
}

.add-question {
  display: inline-block;
  margin-bottom: @spacing-lg;
  margin-right: @spacing-xs;
  padding: @spacing-xs @spacing-sm;
  font-family: @base-font;
  font-size: 14px;
  color: @color[white];
  background-color: @accent-color;
  border: none;
  border-radius: @border-radius;
  cursor: pointer;
  transition: background-color 0.2s ease-in-out;

  &:hover {
    background-color: @accent-color-hover;
  }

  &:active {
    background-color: @accent-color-active;
  }

  &:disabled {
    background-color: @accent-color-disabled;
    cursor: not-allowed;
  }
}
```
  
  

```less
common/config.less
@color: {
  primary: #2c3e50;
  accent: #3498db;
  background: #f5f6fa;
  form-background: #ffffff;
  white: #ffffff;
};

@base-font: Arial, sans-serif;
@border-radius: 4px;

@spacing-xs: 8px;
@spacing-sm: 12px;
@spacing-md: 16px;
@spacing-lg: 16px;
@spacing-xl: 20px;
@spacing-xxl: 40px;

@primary-color: @color[primary];
@accent-color: @color[accent];
@background-color: @color[background];
@form-background-color: @color[form-background];

@primary-border-color: lighten(@primary-color, 40%);
@form-border-color: lighten(@primary-color, 45%);

@accent-color-hover: darken(@accent-color, 8%);
@accent-color-active: darken(@accent-color, 12%);
@accent-color-disabled: lighten(@accent-color, 20%);

.border-base() {
  border: 1px solid @form-border-color;
}

.border-primary() {
  border: 1px solid @primary-border-color;
}
```
  
  

```less
common.less
@import "common/config.less";
@import "common/Question.less";

* {
  box-sizing: border-box;
}

body {
  margin: 0;
  padding: 0;
  font-family: @base-font;
  background: @background-color;
  color: @primary-color;
}

form {
  margin: @spacing-xxl auto;
  padding: @spacing-xl;
  max-width: 480px;
  background: @form-background-color;
  .border-base();
  border-radius: @border-radius;
  box-shadow: 0 2px 4px fade(@primary-color, 10%);
}

button[type='submit'] {
  display: inline-block;
  padding: @spacing-xs @spacing-sm;
  font-family: @base-font;
  font-size: 14px;
  color: @color[white];
  background-color: @accent-color;
  border: none;
  border-radius: @border-radius;
  cursor: pointer;
  transition: background-color 0.2s ease-in-out;

  &:hover {
    background-color: @accent-color-hover;
  }

  &:active {
    background-color: @accent-color-active;
  }

  &:disabled {
    background-color: @accent-color-disabled;
    cursor: not-allowed;
  }
}
```
  
  

```js
design.js
import { Question } from './common/Question.js';

let questionCounter = 0;

function createRandomQuestion() {
  questionCounter += 1;
  const randomId = Math.random().toString(36).slice(2, 8);
  const title = `Question ${questionCounter}`;
  const name = `q_${questionCounter}_${randomId}`;
  return new Question(title, name, false);
}

document.addEventListener('DOMContentLoaded', () => {
  const form = document.querySelector('form');
  if (!form) return;

  const addButton = document.createElement('button');
  addButton.type = 'button';
  addButton.classList.add('add-question');
  addButton.textContent = 'Add Question';
  form.prepend(addButton);

  addButton.addEventListener('click', () => {
    const question = createRandomQuestion();
    form.insertBefore(question.root, addButton.nextSibling);
  });

  form.addEventListener('submit', event => {
    event.preventDefault();
  });
});
```
  
  

```js
preview.js
import { Question } from './common/Question.js';

let questionCounter = 0;

function createRandomQuestionPreview() {
  questionCounter += 1;
  const randomId = Math.random().toString(36).slice(2, 8);
  const title = `Question ${questionCounter}`;
  const name = `q_${questionCounter}_${randomId}`;
  return new Question(title, name, true);
}

document.addEventListener('DOMContentLoaded', () => {
  const form = document.querySelector('form');
  if (!form) return;

  const question = createRandomQuestionPreview();
  form.insertBefore(question.root, form.firstChild);

  form.addEventListener('submit', event => {
    event.preventDefault();
    console.log('Form submitted for preview');
  });
});
```
  
  





			  
			  

### task-3
				
#### 1st Attempt ✅
        
*Description:*
Class SurveyDesign constructor params are: formSelector (string), title (string). Method 'prependQuestion(question)' and 'appendQuestion(question)' are used to prepend/append a 'question.root' to the form (got by param 'formSelector'). Save codes to 'common/SurveyDesign.js' imported by 'design.js'. Move '.add-question' button codes to 'common/SurveyDesign.js' which should import './Question.js'. Save styles to 'common/SurveyDesign.less' imported by 'common.less'.
        

*Screenshot:*
![screenshot-task-3-0](./task-3-1.png)

        
    
*Request (5608 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n\n    const fieldset = document.createElement('fieldset');\n    fieldset.classList.add('q');\n    fieldset.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.classList.add('q-title');\n    legend.textContent = this.title;\n\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.classList.add('q-body');\n\n    const config = document.createElement('div');\n    config.classList.add('q-config');\n\n    if (this.preview) {\n      config.classList.add('q-config-hidden');\n    }\n\n    const removeButton = document.createElement('button');\n    removeButton.type = 'button';\n    removeButton.classList.add('q-remove');\n    removeButton.textContent = 'Remove';\n\n    removeButton.addEventListener('click', () => {\n      const form = fieldset.closest('form');\n      if (form) {\n        form.removeChild(fieldset);\n      }\n    });\n\n    config.appendChild(removeButton);\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n    fieldset.appendChild(config);\n\n    this.root = fieldset;\n  }\n}",
    "common/Question.less": ".q {\n  margin-bottom: @spacing-lg;\n  padding: @spacing-sm @spacing-md;\n  .border-base();\n  border-color: @primary-border-color;\n  border-radius: @border-radius;\n  background-color: @color[white];\n\n  .q-title {\n    font-weight: bold;\n    margin-bottom: @spacing-xs;\n  }\n\n  .q-body {\n    font-size: 14px;\n  }\n\n  .q-config {\n    margin-top: @spacing-sm;\n    text-align: right;\n\n    .q-remove {\n      display: inline-block;\n      padding: @spacing-xs @spacing-sm;\n      font-family: @base-font;\n      font-size: 12px;\n      color: @color[white];\n      background-color: @accent-color;\n      border: none;\n      border-radius: @border-radius;\n      cursor: pointer;\n      transition: background-color 0.2s ease-in-out;\n\n      &:hover {\n        background-color: @accent-color-hover;\n      }\n\n      &:active {\n        background-color: @accent-color-active;\n      }\n\n      &:disabled {\n        background-color: @accent-color-disabled;\n        cursor: not-allowed;\n      }\n    }\n  }\n\n  .q-config-hidden {\n    display: none;\n  }\n}\n\n.add-question {\n  display: inline-block;\n  margin-bottom: @spacing-lg;\n  margin-right: @spacing-xs;\n  padding: @spacing-xs @spacing-sm;\n  font-family: @base-font;\n  font-size: 14px;\n  color: @color[white];\n  background-color: @accent-color;\n  border: none;\n  border-radius: @border-radius;\n  cursor: pointer;\n  transition: background-color 0.2s ease-in-out;\n\n  &:hover {\n    background-color: @accent-color-hover;\n  }\n\n  &:active {\n    background-color: @accent-color-active;\n  }\n\n  &:disabled {\n    background-color: @accent-color-disabled;\n    cursor: not-allowed;\n  }\n}",
    "common/config.less": "@color: {\n  primary: #2c3e50;\n  accent: #3498db;\n  background: #f5f6fa;\n  form-background: #ffffff;\n  white: #ffffff;\n};\n\n@base-font: Arial, sans-serif;\n@border-radius: 4px;\n\n@spacing-xs: 8px;\n@spacing-sm: 12px;\n@spacing-md: 16px;\n@spacing-lg: 16px;\n@spacing-xl: 20px;\n@spacing-xxl: 40px;\n\n@primary-color: @color[primary];\n@accent-color: @color[accent];\n@background-color: @color[background];\n@form-background-color: @color[form-background];\n\n@primary-border-color: lighten(@primary-color, 40%);\n@form-border-color: lighten(@primary-color, 45%);\n\n@accent-color-hover: darken(@accent-color, 8%);\n@accent-color-active: darken(@accent-color, 12%);\n@accent-color-disabled: lighten(@accent-color, 20%);\n\n.border-base() {\n  border: 1px solid @form-border-color;\n}\n\n.border-primary() {\n  border: 1px solid @primary-border-color;\n}",
    "common.less": "@import \"common/config.less\";\n@import \"common/Question.less\";\n\n* {\n  box-sizing: border-box;\n}\n\nbody {\n  margin: 0;\n  padding: 0;\n  font-family: @base-font;\n  background: @background-color;\n  color: @primary-color;\n}\n\nform {\n  margin: @spacing-xxl auto;\n  padding: @spacing-xl;\n  max-width: 480px;\n  background: @form-background-color;\n  .border-base();\n  border-radius: @border-radius;\n  box-shadow: 0 2px 4px fade(@primary-color, 10%);\n}\n\nbutton[type='submit'] {\n  display: inline-block;\n  padding: @spacing-xs @spacing-sm;\n  font-family: @base-font;\n  font-size: 14px;\n  color: @color[white];\n  background-color: @accent-color;\n  border: none;\n  border-radius: @border-radius;\n  cursor: pointer;\n  transition: background-color 0.2s ease-in-out;\n\n  &:hover {\n    background-color: @accent-color-hover;\n  }\n\n  &:active {\n    background-color: @accent-color-active;\n  }\n\n  &:disabled {\n    background-color: @accent-color-disabled;\n    cursor: not-allowed;\n  }\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Design</title>\n  <link rel=\"stylesheet/less\" type=\"text/css\" href=\"common.less\">\n  <script src=\"https://cdn.jsdelivr.net/npm/less@4.2.0\"></script>\n</head>\n<body>\n  <form>\n  </form>\n  <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { Question } from './common/Question.js';\n\nlet questionCounter = 0;\n\nfunction createRandomQuestion() {\n  questionCounter += 1;\n  const randomId = Math.random().toString(36).slice(2, 8);\n  const title = `Question ${questionCounter}`;\n  const name = `q_${questionCounter}_${randomId}`;\n  return new Question(title, name, false);\n}\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const form = document.querySelector('form');\n  if (!form) return;\n\n  const addButton = document.createElement('button');\n  addButton.type = 'button';\n  addButton.classList.add('add-question');\n  addButton.textContent = 'Add Question';\n  form.prepend(addButton);\n\n  addButton.addEventListener('click', () => {\n    const question = createRandomQuestion();\n    form.insertBefore(question.root, addButton.nextSibling);\n  });\n\n  form.addEventListener('submit', event => {\n    event.preventDefault();\n  });\n});",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Preview</title>\n  <link rel=\"stylesheet/less\" type=\"text/css\" href=\"common.less\">\n  <script src=\"https://cdn.jsdelivr.net/npm/less@4.2.0\"></script>\n</head>\n<body>\n  <form action=\"submit\">\n    <button type=\"submit\">Submit</button>\n  </form>\n  <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "import { Question } from './common/Question.js';\n\nlet questionCounter = 0;\n\nfunction createRandomQuestionPreview() {\n  questionCounter += 1;\n  const randomId = Math.random().toString(36).slice(2, 8);\n  const title = `Question ${questionCounter}`;\n  const name = `q_${questionCounter}_${randomId}`;\n  return new Question(title, name, true);\n}\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const form = document.querySelector('form');\n  if (!form) return;\n\n  const question = createRandomQuestionPreview();\n  form.insertBefore(question.root, form.firstChild);\n\n  form.addEventListener('submit', event => {\n    event.preventDefault();\n    console.log('Form submitted for preview');\n  });\n});"
  },
  "type": "normal",
  "task": "Class SurveyDesign constructor params are: formSelector (string), title (string). Method 'prependQuestion(question)' and 'appendQuestion(question)' are used to prepend/append a 'question.root' to the form (got by param 'formSelector'). Save codes to 'common/SurveyDesign.js' imported by 'design.js'. Move '.add-question' button codes to 'common/SurveyDesign.js' which should import './Question.js'. Save styles to 'common/SurveyDesign.less' imported by 'common.less'."
}
```
        
        
*Response (2071 outputTokens):*


```js
common/SurveyDesign.js
import { Question } from './Question.js';

export class SurveyDesign {
  constructor(formSelector, title) {
    this.form = document.querySelector(formSelector);
    this.title = title;
    this.questionCounter = 0;

    if (!this.form) return;

    const addButton = document.createElement('button');
    addButton.type = 'button';
    addButton.classList.add('add-question');
    addButton.textContent = 'Add Question';
    this.form.prepend(addButton);

    addButton.addEventListener('click', () => {
      const question = this.createRandomQuestion();
      this.appendQuestion(question);
    });

    this.form.addEventListener('submit', event => {
      event.preventDefault();
    });
  }

  createRandomQuestion() {
    this.questionCounter += 1;
    const randomId = Math.random().toString(36).slice(2, 8);
    const title = `Question ${this.questionCounter}`;
    const name = `q_${this.questionCounter}_${randomId}`;
    return new Question(title, name, false);
  }

  prependQuestion(question) {
    if (!this.form || !question || !question.root) return;
    this.form.insertBefore(question.root, this.form.firstChild.nextSibling);
  }

  appendQuestion(question) {
    if (!this.form || !question || !question.root) return;
    const addButton = this.form.querySelector('.add-question');
    if (addButton) {
      this.form.insertBefore(question.root, addButton.nextSibling);
    } else {
      this.form.appendChild(question.root);
    }
  }
}
```
  
  

```less
common/SurveyDesign.less
.add-question {
  display: inline-block;
  margin-bottom: @spacing-lg;
  margin-right: @spacing-xs;
  padding: @spacing-xs @spacing-sm;
  font-family: @base-font;
  font-size: 14px;
  color: @color[white];
  background-color: @accent-color;
  border: none;
  border-radius: @border-radius;
  cursor: pointer;
  transition: background-color 0.2s ease-in-out;

  &:hover {
    background-color: @accent-color-hover;
  }

  &:active {
    background-color: @accent-color-active;
  }

  &:disabled {
    background-color: @accent-color-disabled;
    cursor: not-allowed;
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

    const fieldset = document.createElement('fieldset');
    fieldset.classList.add('q');
    fieldset.id = this.name;

    const legend = document.createElement('legend');
    legend.classList.add('q-title');
    legend.textContent = this.title;

    if (!this.preview) {
      legend.contentEditable = 'true';
    }

    const body = document.createElement('div');
    body.classList.add('q-body');

    const config = document.createElement('div');
    config.classList.add('q-config');

    if (this.preview) {
      config.classList.add('q-config-hidden');
    }

    const removeButton = document.createElement('button');
    removeButton.type = 'button';
    removeButton.classList.add('q-remove');
    removeButton.textContent = 'Remove';

    removeButton.addEventListener('click', () => {
      const form = fieldset.closest('form');
      if (form) {
        form.removeChild(fieldset);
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
  
  

```less
common/Question.less
.q {
  margin-bottom: @spacing-lg;
  padding: @spacing-sm @spacing-md;
  .border-base();
  border-color: @primary-border-color;
  border-radius: @border-radius;
  background-color: @color[white];

  .q-title {
    font-weight: bold;
    margin-bottom: @spacing-xs;
  }

  .q-body {
    font-size: 14px;
  }

  .q-config {
    margin-top: @spacing-sm;
    text-align: right;

    .q-remove {
      display: inline-block;
      padding: @spacing-xs @spacing-sm;
      font-family: @base-font;
      font-size: 12px;
      color: @color[white];
      background-color: @accent-color;
      border: none;
      border-radius: @border-radius;
      cursor: pointer;
      transition: background-color 0.2s ease-in-out;

      &:hover {
        background-color: @accent-color-hover;
      }

      &:active {
        background-color: @accent-color-active;
      }

      &:disabled {
        background-color: @accent-color-disabled;
        cursor: not-allowed;
      }
    }
  }

  .q-config-hidden {
    display: none;
  }
}
```
  
  

```less
common/config.less
@color: {
  primary: #2c3e50;
  accent: #3498db;
  background: #f5f6fa;
  form-background: #ffffff;
  white: #ffffff;
};

@base-font: Arial, sans-serif;
@border-radius: 4px;

@spacing-xs: 8px;
@spacing-sm: 12px;
@spacing-md: 16px;
@spacing-lg: 16px;
@spacing-xl: 20px;
@spacing-xxl: 40px;

@primary-color: @color[primary];
@accent-color: @color[accent];
@background-color: @color[background];
@form-background-color: @color[form-background];

@primary-border-color: lighten(@primary-color, 40%);
@form-border-color: lighten(@primary-color, 45%);

@accent-color-hover: darken(@accent-color, 8%);
@accent-color-active: darken(@accent-color, 12%);
@accent-color-disabled: lighten(@accent-color, 20%);

.border-base() {
  border: 1px solid @form-border-color;
}

.border-primary() {
  border: 1px solid @primary-border-color;
}
```
  
  

```less
common.less
@import "common/config.less";
@import "common/Question.less";
@import "common/SurveyDesign.less";

* {
  box-sizing: border-box;
}

body {
  margin: 0;
  padding: 0;
  font-family: @base-font;
  background: @background-color;
  color: @primary-color;
}

form {
  margin: @spacing-xxl auto;
  padding: @spacing-xl;
  max-width: 480px;
  background: @form-background-color;
  .border-base();
  border-radius: @border-radius;
  box-shadow: 0 2px 4px fade(@primary-color, 10%);
}

button[type='submit'] {
  display: inline-block;
  padding: @spacing-xs @spacing-sm;
  font-family: @base-font;
  font-size: 14px;
  color: @color[white];
  background-color: @accent-color;
  border: none;
  border-radius: @border-radius;
  cursor: pointer;
  transition: background-color 0.2s ease-in-out;

  &:hover {
    background-color: @accent-color-hover;
  }

  &:active {
    background-color: @accent-color-active;
  }

  &:disabled {
    background-color: @accent-color-disabled;
    cursor: not-allowed;
  }
}
```
  
  

```html
design.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Design</title>
  <link rel="stylesheet/less" type="text/css" href="common.less">
  <script src="https://cdn.jsdelivr.net/npm/less@4.2.0"></script>
</head>
<body>
  <form>
  </form>
  <script type="module" src="design.js"></script>
</body>
</html>
```
  
  

```js
design.js
import { SurveyDesign } from './common/SurveyDesign.js';

document.addEventListener('DOMContentLoaded', () => {
  new SurveyDesign('form', 'Survey Design');
});
```
  
  

```html
preview.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Preview</title>
  <link rel="stylesheet/less" type="text/css" href="common.less">
  <script src="https://cdn.jsdelivr.net/npm/less@4.2.0"></script>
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
import { Question } from './common/Question.js';

let questionCounter = 0;

function createRandomQuestionPreview() {
  questionCounter += 1;
  const randomId = Math.random().toString(36).slice(2, 8);
  const title = `Question ${questionCounter}`;
  const name = `q_${questionCounter}_${randomId}`;
  return new Question(title, name, true);
}

document.addEventListener('DOMContentLoaded', () => {
  const form = document.querySelector('form');
  if (!form) return;

  const question = createRandomQuestionPreview();
  form.insertBefore(question.root, form.firstChild);

  form.addEventListener('submit', event => {
    event.preventDefault();
    console.log('Form submitted for preview');
  });
});
```
  
  





			  
			  

### task-4
				
#### 1st Attempt ✅
        
*Description:*
Add 'Save' button (class 'save') and 'Preview' button (class 'preview') in 'common/SurveyDesign.js'. Click 'Save' button to save Survey data to 'localStorage.data'. Survey data format is like `{title:'survey title', questions:[{className:'Question', title:'title 1', name:'question1'}, {className:'Question', title:'title2', name:'question2'}]}`. Each type of question's JSON data should contain all properties from constructor params and configs. Click 'Preview' button to save Survey data and open preview page in new window. Save codes to 'common/SurveyDesign.js'.
        

*Screenshot:*
![screenshot-task-4-0](./task-4-1.png)

        
    
*Request (5822 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n\n    const fieldset = document.createElement('fieldset');\n    fieldset.classList.add('q');\n    fieldset.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.classList.add('q-title');\n    legend.textContent = this.title;\n\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.classList.add('q-body');\n\n    const config = document.createElement('div');\n    config.classList.add('q-config');\n\n    if (this.preview) {\n      config.classList.add('q-config-hidden');\n    }\n\n    const removeButton = document.createElement('button');\n    removeButton.type = 'button';\n    removeButton.classList.add('q-remove');\n    removeButton.textContent = 'Remove';\n\n    removeButton.addEventListener('click', () => {\n      const form = fieldset.closest('form');\n      if (form) {\n        form.removeChild(fieldset);\n      }\n    });\n\n    config.appendChild(removeButton);\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n    fieldset.appendChild(config);\n\n    this.root = fieldset;\n  }\n}",
    "common/Question.less": ".q {\n  margin-bottom: @spacing-lg;\n  padding: @spacing-sm @spacing-md;\n  .border-base();\n  border-color: @primary-border-color;\n  border-radius: @border-radius;\n  background-color: @color[white];\n\n  .q-title {\n    font-weight: bold;\n    margin-bottom: @spacing-xs;\n  }\n\n  .q-body {\n    font-size: 14px;\n  }\n\n  .q-config {\n    margin-top: @spacing-sm;\n    text-align: right;\n\n    .q-remove {\n      display: inline-block;\n      padding: @spacing-xs @spacing-sm;\n      font-family: @base-font;\n      font-size: 12px;\n      color: @color[white];\n      background-color: @accent-color;\n      border: none;\n      border-radius: @border-radius;\n      cursor: pointer;\n      transition: background-color 0.2s ease-in-out;\n\n      &:hover {\n        background-color: @accent-color-hover;\n      }\n\n      &:active {\n        background-color: @accent-color-active;\n      }\n\n      &:disabled {\n        background-color: @accent-color-disabled;\n        cursor: not-allowed;\n      }\n    }\n  }\n\n  .q-config-hidden {\n    display: none;\n  }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\n\nexport class SurveyDesign {\n  constructor(formSelector, title) {\n    this.form = document.querySelector(formSelector);\n    this.title = title;\n    this.questionCounter = 0;\n\n    if (!this.form) return;\n\n    const addButton = document.createElement('button');\n    addButton.type = 'button';\n    addButton.classList.add('add-question');\n    addButton.textContent = 'Add Question';\n    this.form.prepend(addButton);\n\n    addButton.addEventListener('click', () => {\n      const question = this.createRandomQuestion();\n      this.appendQuestion(question);\n    });\n\n    this.form.addEventListener('submit', event => {\n      event.preventDefault();\n    });\n  }\n\n  createRandomQuestion() {\n    this.questionCounter += 1;\n    const randomId = Math.random().toString(36).slice(2, 8);\n    const title = `Question ${this.questionCounter}`;\n    const name = `q_${this.questionCounter}_${randomId}`;\n    return new Question(title, name, false);\n  }\n\n  prependQuestion(question) {\n    if (!this.form || !question || !question.root) return;\n    this.form.insertBefore(question.root, this.form.firstChild.nextSibling);\n  }\n\n  appendQuestion(question) {\n    if (!this.form || !question || !question.root) return;\n    const addButton = this.form.querySelector('.add-question');\n    if (addButton) {\n      this.form.insertBefore(question.root, addButton.nextSibling);\n    } else {\n      this.form.appendChild(question.root);\n    }\n  }\n}",
    "common/SurveyDesign.less": ".add-question {\n  display: inline-block;\n  margin-bottom: @spacing-lg;\n  margin-right: @spacing-xs;\n  padding: @spacing-xs @spacing-sm;\n  font-family: @base-font;\n  font-size: 14px;\n  color: @color[white];\n  background-color: @accent-color;\n  border: none;\n  border-radius: @border-radius;\n  cursor: pointer;\n  transition: background-color 0.2s ease-in-out;\n\n  &:hover {\n    background-color: @accent-color-hover;\n  }\n\n  &:active {\n    background-color: @accent-color-active;\n  }\n\n  &:disabled {\n    background-color: @accent-color-disabled;\n    cursor: not-allowed;\n  }\n}",
    "common/config.less": "@color: {\n  primary: #2c3e50;\n  accent: #3498db;\n  background: #f5f6fa;\n  form-background: #ffffff;\n  white: #ffffff;\n};\n\n@base-font: Arial, sans-serif;\n@border-radius: 4px;\n\n@spacing-xs: 8px;\n@spacing-sm: 12px;\n@spacing-md: 16px;\n@spacing-lg: 16px;\n@spacing-xl: 20px;\n@spacing-xxl: 40px;\n\n@primary-color: @color[primary];\n@accent-color: @color[accent];\n@background-color: @color[background];\n@form-background-color: @color[form-background];\n\n@primary-border-color: lighten(@primary-color, 40%);\n@form-border-color: lighten(@primary-color, 45%);\n\n@accent-color-hover: darken(@accent-color, 8%);\n@accent-color-active: darken(@accent-color, 12%);\n@accent-color-disabled: lighten(@accent-color, 20%);\n\n.border-base() {\n  border: 1px solid @form-border-color;\n}\n\n.border-primary() {\n  border: 1px solid @primary-border-color;\n}",
    "common.less": "@import \"common/config.less\";\n@import \"common/Question.less\";\n@import \"common/SurveyDesign.less\";\n\n* {\n  box-sizing: border-box;\n}\n\nbody {\n  margin: 0;\n  padding: 0;\n  font-family: @base-font;\n  background: @background-color;\n  color: @primary-color;\n}\n\nform {\n  margin: @spacing-xxl auto;\n  padding: @spacing-xl;\n  max-width: 480px;\n  background: @form-background-color;\n  .border-base();\n  border-radius: @border-radius;\n  box-shadow: 0 2px 4px fade(@primary-color, 10%);\n}\n\nbutton[type='submit'] {\n  display: inline-block;\n  padding: @spacing-xs @spacing-sm;\n  font-family: @base-font;\n  font-size: 14px;\n  color: @color[white];\n  background-color: @accent-color;\n  border: none;\n  border-radius: @border-radius;\n  cursor: pointer;\n  transition: background-color 0.2s ease-in-out;\n\n  &:hover {\n    background-color: @accent-color-hover;\n  }\n\n  &:active {\n    background-color: @accent-color-active;\n  }\n\n  &:disabled {\n    background-color: @accent-color-disabled;\n    cursor: not-allowed;\n  }\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Design</title>\n  <link rel=\"stylesheet/less\" type=\"text/css\" href=\"common.less\">\n  <script src=\"https://cdn.jsdelivr.net/npm/less@4.2.0\"></script>\n</head>\n<body>\n  <form>\n  </form>\n  <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  new SurveyDesign('form', 'Survey Design');\n});",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Preview</title>\n  <link rel=\"stylesheet/less\" type=\"text/css\" href=\"common.less\">\n  <script src=\"https://cdn.jsdelivr.net/npm/less@4.2.0\"></script>\n</head>\n<body>\n  <form action=\"submit\">\n    <button type=\"submit\">Submit</button>\n  </form>\n  <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "import { Question } from './common/Question.js';\n\nlet questionCounter = 0;\n\nfunction createRandomQuestionPreview() {\n  questionCounter += 1;\n  const randomId = Math.random().toString(36).slice(2, 8);\n  const title = `Question ${questionCounter}`;\n  const name = `q_${questionCounter}_${randomId}`;\n  return new Question(title, name, true);\n}\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const form = document.querySelector('form');\n  if (!form) return;\n\n  const question = createRandomQuestionPreview();\n  form.insertBefore(question.root, form.firstChild);\n\n  form.addEventListener('submit', event => {\n    event.preventDefault();\n    console.log('Form submitted for preview');\n  });\n});"
  },
  "type": "normal",
  "task": "Add 'Save' button (class 'save') and 'Preview' button (class 'preview') in 'common/SurveyDesign.js'. Click 'Save' button to save Survey data to 'localStorage.data'. Survey data format is like `{title:'survey title', questions:[{className:'Question', title:'title 1', name:'question1'}, {className:'Question', title:'title2', name:'question2'}]}`. Each type of question's JSON data should contain all properties from constructor params and configs. Click 'Preview' button to save Survey data and open preview page in new window. Save codes to 'common/SurveyDesign.js'."
}
```
        
        
*Response (722 outputTokens):*


```js
common/SurveyDesign.js
import { Question } from './Question.js';

export class SurveyDesign {
  constructor(formSelector, title) {
    this.form = document.querySelector(formSelector);
    this.title = title;
    this.questionCounter = 0;

    if (!this.form) return;

    const controlsWrapper = document.createElement('div');
    controlsWrapper.classList.add('survey-controls');

    const addButton = document.createElement('button');
    addButton.type = 'button';
    addButton.classList.add('add-question');
    addButton.textContent = 'Add Question';

    const saveButton = document.createElement('button');
    saveButton.type = 'button';
    saveButton.classList.add('save');
    saveButton.textContent = 'Save';

    const previewButton = document.createElement('button');
    previewButton.type = 'button';
    previewButton.classList.add('preview');
    previewButton.textContent = 'Preview';

    controlsWrapper.appendChild(addButton);
    controlsWrapper.appendChild(saveButton);
    controlsWrapper.appendChild(previewButton);

    this.form.prepend(controlsWrapper);

    addButton.addEventListener('click', () => {
      const question = this.createRandomQuestion();
      this.appendQuestion(question);
    });

    saveButton.addEventListener('click', () => {
      this.saveSurvey();
    });

    previewButton.addEventListener('click', () => {
      this.saveSurvey();
      window.open('preview.html', '_blank');
    });

    this.form.addEventListener('submit', event => {
      event.preventDefault();
    });
  }

  createRandomQuestion() {
    this.questionCounter += 1;
    const randomId = Math.random().toString(36).slice(2, 8);
    const title = `Question ${this.questionCounter}`;
    const name = `q_${this.questionCounter}_${randomId}`;
    return new Question(title, name, false);
  }

  prependQuestion(question) {
    if (!this.form || !question || !question.root) return;
    const controlsWrapper = this.form.querySelector('.survey-controls');
    if (controlsWrapper && controlsWrapper.nextSibling) {
      this.form.insertBefore(question.root, controlsWrapper.nextSibling);
    } else if (controlsWrapper) {
      this.form.appendChild(question.root);
    } else {
      this.form.insertBefore(question.root, this.form.firstChild);
    }
  }

  appendQuestion(question) {
    if (!this.form || !question || !question.root) return;
    const controlsWrapper = this.form.querySelector('.survey-controls');
    if (controlsWrapper) {
      this.form.insertBefore(question.root, controlsWrapper.nextSibling);
    } else {
      this.form.appendChild(question.root);
    }
  }

  saveSurvey() {
    if (!this.form) return;

    const fieldsets = Array.from(this.form.querySelectorAll('fieldset.q'));
    const questions = fieldsets.map(fieldset => {
      const titleEl = fieldset.querySelector('.q-title');
      const title = titleEl ? titleEl.textContent : '';
      const name = fieldset.id || '';
      return {
        className: 'Question',
        title,
        name
      };
    });

    const data = {
      title: this.title,
      questions
    };

    try {
      localStorage.setItem('data', JSON.stringify(data));
    } catch (e) {
      // Ignore storage errors
    }
  }
}
```
  
  





			  
			  

### task-5
				
#### 1st Attempt ❌
        
*Description:*
Class SurveyPreview (file 'common/SurveyPreview.js', used by 'preview.js') constructor params are: formSelector (string), title (string). Method 'prependQuestion(question)' and 'appendQuestion(question)' are used to prepend/append a 'question.root' to the form (got by param 'formSelector'). Create a SurveyPreview instance with data parsed from 'localStorage.data' and all questions should use preview mode in which config panel should be hidden and question can not be editable. Save styles to 'common/SurveyPreview.less' imported by 'common.less'.
        

*Screenshot:*
![screenshot-task-5-0](./task-5-1.png)

        
    
*Request (6173 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n\n    const fieldset = document.createElement('fieldset');\n    fieldset.classList.add('q');\n    fieldset.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.classList.add('q-title');\n    legend.textContent = this.title;\n\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.classList.add('q-body');\n\n    const config = document.createElement('div');\n    config.classList.add('q-config');\n\n    if (this.preview) {\n      config.classList.add('q-config-hidden');\n    }\n\n    const removeButton = document.createElement('button');\n    removeButton.type = 'button';\n    removeButton.classList.add('q-remove');\n    removeButton.textContent = 'Remove';\n\n    removeButton.addEventListener('click', () => {\n      const form = fieldset.closest('form');\n      if (form) {\n        form.removeChild(fieldset);\n      }\n    });\n\n    config.appendChild(removeButton);\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n    fieldset.appendChild(config);\n\n    this.root = fieldset;\n  }\n}",
    "common/Question.less": ".q {\n  margin-bottom: @spacing-lg;\n  padding: @spacing-sm @spacing-md;\n  .border-base();\n  border-color: @primary-border-color;\n  border-radius: @border-radius;\n  background-color: @color[white];\n\n  .q-title {\n    font-weight: bold;\n    margin-bottom: @spacing-xs;\n  }\n\n  .q-body {\n    font-size: 14px;\n  }\n\n  .q-config {\n    margin-top: @spacing-sm;\n    text-align: right;\n\n    .q-remove {\n      display: inline-block;\n      padding: @spacing-xs @spacing-sm;\n      font-family: @base-font;\n      font-size: 12px;\n      color: @color[white];\n      background-color: @accent-color;\n      border: none;\n      border-radius: @border-radius;\n      cursor: pointer;\n      transition: background-color 0.2s ease-in-out;\n\n      &:hover {\n        background-color: @accent-color-hover;\n      }\n\n      &:active {\n        background-color: @accent-color-active;\n      }\n\n      &:disabled {\n        background-color: @accent-color-disabled;\n        cursor: not-allowed;\n      }\n    }\n  }\n\n  .q-config-hidden {\n    display: none;\n  }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\n\nexport class SurveyDesign {\n  constructor(formSelector, title) {\n    this.form = document.querySelector(formSelector);\n    this.title = title;\n    this.questionCounter = 0;\n\n    if (!this.form) return;\n\n    const controlsWrapper = document.createElement('div');\n    controlsWrapper.classList.add('survey-controls');\n\n    const addButton = document.createElement('button');\n    addButton.type = 'button';\n    addButton.classList.add('add-question');\n    addButton.textContent = 'Add Question';\n\n    const saveButton = document.createElement('button');\n    saveButton.type = 'button';\n    saveButton.classList.add('save');\n    saveButton.textContent = 'Save';\n\n    const previewButton = document.createElement('button');\n    previewButton.type = 'button';\n    previewButton.classList.add('preview');\n    previewButton.textContent = 'Preview';\n\n    controlsWrapper.appendChild(addButton);\n    controlsWrapper.appendChild(saveButton);\n    controlsWrapper.appendChild(previewButton);\n\n    this.form.prepend(controlsWrapper);\n\n    addButton.addEventListener('click', () => {\n      const question = this.createRandomQuestion();\n      this.appendQuestion(question);\n    });\n\n    saveButton.addEventListener('click', () => {\n      this.saveSurvey();\n    });\n\n    previewButton.addEventListener('click', () => {\n      this.saveSurvey();\n      window.open('preview.html', '_blank');\n    });\n\n    this.form.addEventListener('submit', event => {\n      event.preventDefault();\n    });\n  }\n\n  createRandomQuestion() {\n    this.questionCounter += 1;\n    const randomId = Math.random().toString(36).slice(2, 8);\n    const title = `Question ${this.questionCounter}`;\n    const name = `q_${this.questionCounter}_${randomId}`;\n    return new Question(title, name, false);\n  }\n\n  prependQuestion(question) {\n    if (!this.form || !question || !question.root) return;\n    const controlsWrapper = this.form.querySelector('.survey-controls');\n    if (controlsWrapper && controlsWrapper.nextSibling) {\n      this.form.insertBefore(question.root, controlsWrapper.nextSibling);\n    } else if (controlsWrapper) {\n      this.form.appendChild(question.root);\n    } else {\n      this.form.insertBefore(question.root, this.form.firstChild);\n    }\n  }\n\n  appendQuestion(question) {\n    if (!this.form || !question || !question.root) return;\n    const controlsWrapper = this.form.querySelector('.survey-controls');\n    if (controlsWrapper) {\n      this.form.insertBefore(question.root, controlsWrapper.nextSibling);\n    } else {\n      this.form.appendChild(question.root);\n    }\n  }\n\n  saveSurvey() {\n    if (!this.form) return;\n\n    const fieldsets = Array.from(this.form.querySelectorAll('fieldset.q'));\n    const questions = fieldsets.map(fieldset => {\n      const titleEl = fieldset.querySelector('.q-title');\n      const title = titleEl ? titleEl.textContent : '';\n      const name = fieldset.id || '';\n      return {\n        className: 'Question',\n        title,\n        name\n      };\n    });\n\n    const data = {\n      title: this.title,\n      questions\n    };\n\n    try {\n      localStorage.setItem('data', JSON.stringify(data));\n    } catch (e) {\n      // Ignore storage errors\n    }\n  }\n}",
    "common/SurveyDesign.less": ".add-question {\n  display: inline-block;\n  margin-bottom: @spacing-lg;\n  margin-right: @spacing-xs;\n  padding: @spacing-xs @spacing-sm;\n  font-family: @base-font;\n  font-size: 14px;\n  color: @color[white];\n  background-color: @accent-color;\n  border: none;\n  border-radius: @border-radius;\n  cursor: pointer;\n  transition: background-color 0.2s ease-in-out;\n\n  &:hover {\n    background-color: @accent-color-hover;\n  }\n\n  &:active {\n    background-color: @accent-color-active;\n  }\n\n  &:disabled {\n    background-color: @accent-color-disabled;\n    cursor: not-allowed;\n  }\n}",
    "common/config.less": "@color: {\n  primary: #2c3e50;\n  accent: #3498db;\n  background: #f5f6fa;\n  form-background: #ffffff;\n  white: #ffffff;\n};\n\n@base-font: Arial, sans-serif;\n@border-radius: 4px;\n\n@spacing-xs: 8px;\n@spacing-sm: 12px;\n@spacing-md: 16px;\n@spacing-lg: 16px;\n@spacing-xl: 20px;\n@spacing-xxl: 40px;\n\n@primary-color: @color[primary];\n@accent-color: @color[accent];\n@background-color: @color[background];\n@form-background-color: @color[form-background];\n\n@primary-border-color: lighten(@primary-color, 40%);\n@form-border-color: lighten(@primary-color, 45%);\n\n@accent-color-hover: darken(@accent-color, 8%);\n@accent-color-active: darken(@accent-color, 12%);\n@accent-color-disabled: lighten(@accent-color, 20%);\n\n.border-base() {\n  border: 1px solid @form-border-color;\n}\n\n.border-primary() {\n  border: 1px solid @primary-border-color;\n}",
    "common.less": "@import \"common/config.less\";\n@import \"common/Question.less\";\n@import \"common/SurveyDesign.less\";\n\n* {\n  box-sizing: border-box;\n}\n\nbody {\n  margin: 0;\n  padding: 0;\n  font-family: @base-font;\n  background: @background-color;\n  color: @primary-color;\n}\n\nform {\n  margin: @spacing-xxl auto;\n  padding: @spacing-xl;\n  max-width: 480px;\n  background: @form-background-color;\n  .border-base();\n  border-radius: @border-radius;\n  box-shadow: 0 2px 4px fade(@primary-color, 10%);\n}\n\nbutton[type='submit'] {\n  display: inline-block;\n  padding: @spacing-xs @spacing-sm;\n  font-family: @base-font;\n  font-size: 14px;\n  color: @color[white];\n  background-color: @accent-color;\n  border: none;\n  border-radius: @border-radius;\n  cursor: pointer;\n  transition: background-color 0.2s ease-in-out;\n\n  &:hover {\n    background-color: @accent-color-hover;\n  }\n\n  &:active {\n    background-color: @accent-color-active;\n  }\n\n  &:disabled {\n    background-color: @accent-color-disabled;\n    cursor: not-allowed;\n  }\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Design</title>\n  <link rel=\"stylesheet/less\" type=\"text/css\" href=\"common.less\">\n  <script src=\"https://cdn.jsdelivr.net/npm/less@4.2.0\"></script>\n</head>\n<body>\n  <form>\n  </form>\n  <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  new SurveyDesign('form', 'Survey Design');\n});",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Preview</title>\n  <link rel=\"stylesheet/less\" type=\"text/css\" href=\"common.less\">\n  <script src=\"https://cdn.jsdelivr.net/npm/less@4.2.0\"></script>\n</head>\n<body>\n  <form action=\"submit\">\n    <button type=\"submit\">Submit</button>\n  </form>\n  <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "import { Question } from './common/Question.js';\n\nlet questionCounter = 0;\n\nfunction createRandomQuestionPreview() {\n  questionCounter += 1;\n  const randomId = Math.random().toString(36).slice(2, 8);\n  const title = `Question ${questionCounter}`;\n  const name = `q_${questionCounter}_${randomId}`;\n  return new Question(title, name, true);\n}\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const form = document.querySelector('form');\n  if (!form) return;\n\n  const question = createRandomQuestionPreview();\n  form.insertBefore(question.root, form.firstChild);\n\n  form.addEventListener('submit', event => {\n    event.preventDefault();\n    console.log('Form submitted for preview');\n  });\n});"
  },
  "type": "normal",
  "task": "Class SurveyPreview (file 'common/SurveyPreview.js', used by 'preview.js') constructor params are: formSelector (string), title (string). Method 'prependQuestion(question)' and 'appendQuestion(question)' are used to prepend/append a 'question.root' to the form (got by param 'formSelector'). Create a SurveyPreview instance with data parsed from 'localStorage.data' and all questions should use preview mode in which config panel should be hidden and question can not be editable. Save styles to 'common/SurveyPreview.less' imported by 'common.less'."
}
```
        
        
*Response (380 outputTokens):*


```js
common/SurveyPreview.js
import { Question } from './Question.js';

export class SurveyPreview {
  constructor(formSelector, title) {
    this.form = document.querySelector(formSelector);
    this.title = title;

    if (!this.form) return;

    this.form.addEventListener('submit', event => {
      event.preventDefault();
      console.log('Form submitted for preview');
    });

    this.loadSurveyFromStorage();
  }

  loadSurveyFromStorage() {
    let data = null;

    try {
      const raw = localStorage.getItem('data');
      if (!raw) return;
      data = JSON.parse(raw);
    } catch (e) {
      return;
    }

    if (!data || !Array.isArray(data.questions)) return;

    data.questions.forEach(q => {
      const title = typeof q.title === 'string' ? q.title : '';
      const name = typeof q.name === 'string' ? q.name : '';
      const question = new Question(title, name, true);
      this.appendQuestion(question);
    });
  }

  prependQuestion(question) {
    if (!this.form || !question || !question.root) return;
    const submitButton = this.form.querySelector('button[type="submit"]');
    if (submitButton) {
      this.form.insertBefore(question.root, submitButton);
    } else {
      this.form.insertBefore(question.root, this.form.firstChild);
    }
  }

  appendQuestion(question) {
    if (!this.form || !question || !question.root) return;
    const submitButton = this.form.querySelector('button[type="submit"]');
    if (submitButton) {
      this.form.insertBefore(question.root, submitButton);
    } else {
      this.form.appendChild(question.root);
    }
  }
}
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/less@0.0.1 test
> npx @web-bench/test-util 5
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec 
Running 19 tests using 9 workers
  1) [chromium] › test/task-5.spec.js:19:1 › SurveyPreview files ───────────────────────────────────
    Error: expect(received).toBeTruthy()
    Received: false
      19 | test('SurveyPreview files', async ({ page }) => {
      20 |   await expect(isExisted('common/SurveyPreview.js', path.join(__dirname, '../src'))).toBeTruthy()
    > 21 |   await expect(isExisted('common/SurveyPreview.less', path.join(__dirname, '../src'))).toBeTruthy()
         |                                                                                        ^
      22 | })
      23 |
      24 | test('preview 0 question', async ({ page }) => {
        at ./task-5.spec.js:21:88
  2) [chromium] › test/task-5.spec.js:24:1 › preview 0 question ────────────────────────────────────
    Error: expect(locator).toHaveCount(expected) failed
    Locator:  locator('fieldset.q')
    Expected: 0
    Received: 1
    Timeout:  5000ms
    Call log:
      - Expect "toHaveCount" with timeout 5000ms
      - waiting for locator('fieldset.q')
        9 × locator resolved to 1 element
          - unexpected value "1"
      24 | test('preview 0 question', async ({ page }) => {
      25 |   await page.goto('/preview.html')
    > 26 |   await expect(page.locator('fieldset.q')).toHaveCount(0)
         |                                            ^
      27 | })
      28 |
      29 | test('preview questions', async ({ page, context }) => {
        at ./task-5.spec.js:26:44
    Error Context: test-results/task-5-preview-0-question-chromium/error-context.md
  3) [chromium] › test/task-5.spec.js:29:1 › preview questions ─────────────────────────────────────
    Error: expect(locator).toHaveCount(expected) failed
    Locator:  locator('fieldset.q')
    Expected: 2
    Received: 1
    Timeout:  5000ms
    Call log:
      - Expect "toHaveCount" with timeout 5000ms
      - waiting for locator('fieldset.q')
        9 × locator resolved to 1 element
          - unexpected value "1"
      36 |
      37 |   const previewPage = await previewPagePromise
    > 38 |   await expect(previewPage.locator('fieldset.q')).toHaveCount(2)
         |                                                   ^
      39 | })
      40 |
      41 | test('preview question, readonly title, no config', async ({ page: designPage, context }) => {
        at ./task-5.spec.js:38:51
    Error Context: test-results/task-5-preview-questions-chromium/error-context.md
  3 failed
    [chromium] › test/task-5.spec.js:19:1 › SurveyPreview files ────────────────────────────────────
    [chromium] › test/task-5.spec.js:24:1 › preview 0 question ─────────────────────────────────────
    [chromium] › test/task-5.spec.js:29:1 › preview questions ──────────────────────────────────────
  16 passed (8.3s)



#### 2nd Attempt ❌
        
*Description:*
Class SurveyPreview (file 'common/SurveyPreview.js', used by 'preview.js') constructor params are: formSelector (string), title (string). Method 'prependQuestion(question)' and 'appendQuestion(question)' are used to prepend/append a 'question.root' to the form (got by param 'formSelector'). Create a SurveyPreview instance with data parsed from 'localStorage.data' and all questions should use preview mode in which config panel should be hidden and question can not be editable. Save styles to 'common/SurveyPreview.less' imported by 'common.less'.
        

*Screenshot:*
![screenshot-task-5-1](./task-5-2.png)

        
    
*Request (7409 inputTokens):*
        
```json
{
  "files": {
    "common/Question.js": "export class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n\n    const fieldset = document.createElement('fieldset');\n    fieldset.classList.add('q');\n    fieldset.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.classList.add('q-title');\n    legend.textContent = this.title;\n\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.classList.add('q-body');\n\n    const config = document.createElement('div');\n    config.classList.add('q-config');\n\n    if (this.preview) {\n      config.classList.add('q-config-hidden');\n    }\n\n    const removeButton = document.createElement('button');\n    removeButton.type = 'button';\n    removeButton.classList.add('q-remove');\n    removeButton.textContent = 'Remove';\n\n    removeButton.addEventListener('click', () => {\n      const form = fieldset.closest('form');\n      if (form) {\n        form.removeChild(fieldset);\n      }\n    });\n\n    config.appendChild(removeButton);\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n    fieldset.appendChild(config);\n\n    this.root = fieldset;\n  }\n}",
    "common/Question.less": ".q {\n  margin-bottom: @spacing-lg;\n  padding: @spacing-sm @spacing-md;\n  .border-base();\n  border-color: @primary-border-color;\n  border-radius: @border-radius;\n  background-color: @color[white];\n\n  .q-title {\n    font-weight: bold;\n    margin-bottom: @spacing-xs;\n  }\n\n  .q-body {\n    font-size: 14px;\n  }\n\n  .q-config {\n    margin-top: @spacing-sm;\n    text-align: right;\n\n    .q-remove {\n      display: inline-block;\n      padding: @spacing-xs @spacing-sm;\n      font-family: @base-font;\n      font-size: 12px;\n      color: @color[white];\n      background-color: @accent-color;\n      border: none;\n      border-radius: @border-radius;\n      cursor: pointer;\n      transition: background-color 0.2s ease-in-out;\n\n      &:hover {\n        background-color: @accent-color-hover;\n      }\n\n      &:active {\n        background-color: @accent-color-active;\n      }\n\n      &:disabled {\n        background-color: @accent-color-disabled;\n        cursor: not-allowed;\n      }\n    }\n  }\n\n  .q-config-hidden {\n    display: none;\n  }\n}",
    "common/SurveyDesign.js": "import { Question } from './Question.js';\n\nexport class SurveyDesign {\n  constructor(formSelector, title) {\n    this.form = document.querySelector(formSelector);\n    this.title = title;\n    this.questionCounter = 0;\n\n    if (!this.form) return;\n\n    const controlsWrapper = document.createElement('div');\n    controlsWrapper.classList.add('survey-controls');\n\n    const addButton = document.createElement('button');\n    addButton.type = 'button';\n    addButton.classList.add('add-question');\n    addButton.textContent = 'Add Question';\n\n    const saveButton = document.createElement('button');\n    saveButton.type = 'button';\n    saveButton.classList.add('save');\n    saveButton.textContent = 'Save';\n\n    const previewButton = document.createElement('button');\n    previewButton.type = 'button';\n    previewButton.classList.add('preview');\n    previewButton.textContent = 'Preview';\n\n    controlsWrapper.appendChild(addButton);\n    controlsWrapper.appendChild(saveButton);\n    controlsWrapper.appendChild(previewButton);\n\n    this.form.prepend(controlsWrapper);\n\n    addButton.addEventListener('click', () => {\n      const question = this.createRandomQuestion();\n      this.appendQuestion(question);\n    });\n\n    saveButton.addEventListener('click', () => {\n      this.saveSurvey();\n    });\n\n    previewButton.addEventListener('click', () => {\n      this.saveSurvey();\n      window.open('preview.html', '_blank');\n    });\n\n    this.form.addEventListener('submit', event => {\n      event.preventDefault();\n    });\n  }\n\n  createRandomQuestion() {\n    this.questionCounter += 1;\n    const randomId = Math.random().toString(36).slice(2, 8);\n    const title = `Question ${this.questionCounter}`;\n    const name = `q_${this.questionCounter}_${randomId}`;\n    return new Question(title, name, false);\n  }\n\n  prependQuestion(question) {\n    if (!this.form || !question || !question.root) return;\n    const controlsWrapper = this.form.querySelector('.survey-controls');\n    if (controlsWrapper && controlsWrapper.nextSibling) {\n      this.form.insertBefore(question.root, controlsWrapper.nextSibling);\n    } else if (controlsWrapper) {\n      this.form.appendChild(question.root);\n    } else {\n      this.form.insertBefore(question.root, this.form.firstChild);\n    }\n  }\n\n  appendQuestion(question) {\n    if (!this.form || !question || !question.root) return;\n    const controlsWrapper = this.form.querySelector('.survey-controls');\n    if (controlsWrapper) {\n      this.form.insertBefore(question.root, controlsWrapper.nextSibling);\n    } else {\n      this.form.appendChild(question.root);\n    }\n  }\n\n  saveSurvey() {\n    if (!this.form) return;\n\n    const fieldsets = Array.from(this.form.querySelectorAll('fieldset.q'));\n    const questions = fieldsets.map(fieldset => {\n      const titleEl = fieldset.querySelector('.q-title');\n      const title = titleEl ? titleEl.textContent : '';\n      const name = fieldset.id || '';\n      return {\n        className: 'Question',\n        title,\n        name\n      };\n    });\n\n    const data = {\n      title: this.title,\n      questions\n    };\n\n    try {\n      localStorage.setItem('data', JSON.stringify(data));\n    } catch (e) {\n      // Ignore storage errors\n    }\n  }\n}",
    "common/SurveyDesign.less": ".add-question {\n  display: inline-block;\n  margin-bottom: @spacing-lg;\n  margin-right: @spacing-xs;\n  padding: @spacing-xs @spacing-sm;\n  font-family: @base-font;\n  font-size: 14px;\n  color: @color[white];\n  background-color: @accent-color;\n  border: none;\n  border-radius: @border-radius;\n  cursor: pointer;\n  transition: background-color 0.2s ease-in-out;\n\n  &:hover {\n    background-color: @accent-color-hover;\n  }\n\n  &:active {\n    background-color: @accent-color-active;\n  }\n\n  &:disabled {\n    background-color: @accent-color-disabled;\n    cursor: not-allowed;\n  }\n}",
    "common/SurveyPreview.js": "import { Question } from './Question.js';\n\nexport class SurveyPreview {\n  constructor(formSelector, title) {\n    this.form = document.querySelector(formSelector);\n    this.title = title;\n\n    if (!this.form) return;\n\n    this.form.addEventListener('submit', event => {\n      event.preventDefault();\n      console.log('Form submitted for preview');\n    });\n\n    this.loadSurveyFromStorage();\n  }\n\n  loadSurveyFromStorage() {\n    let data = null;\n\n    try {\n      const raw = localStorage.getItem('data');\n      if (!raw) return;\n      data = JSON.parse(raw);\n    } catch (e) {\n      return;\n    }\n\n    if (!data || !Array.isArray(data.questions)) return;\n\n    data.questions.forEach(q => {\n      const title = typeof q.title === 'string' ? q.title : '';\n      const name = typeof q.name === 'string' ? q.name : '';\n      const question = new Question(title, name, true);\n      this.appendQuestion(question);\n    });\n  }\n\n  prependQuestion(question) {\n    if (!this.form || !question || !question.root) return;\n    const submitButton = this.form.querySelector('button[type=\"submit\"]');\n    if (submitButton) {\n      this.form.insertBefore(question.root, submitButton);\n    } else {\n      this.form.insertBefore(question.root, this.form.firstChild);\n    }\n  }\n\n  appendQuestion(question) {\n    if (!this.form || !question || !question.root) return;\n    const submitButton = this.form.querySelector('button[type=\"submit\"]');\n    if (submitButton) {\n      this.form.insertBefore(question.root, submitButton);\n    } else {\n      this.form.appendChild(question.root);\n    }\n  }\n}",
    "common/config.less": "@color: {\n  primary: #2c3e50;\n  accent: #3498db;\n  background: #f5f6fa;\n  form-background: #ffffff;\n  white: #ffffff;\n};\n\n@base-font: Arial, sans-serif;\n@border-radius: 4px;\n\n@spacing-xs: 8px;\n@spacing-sm: 12px;\n@spacing-md: 16px;\n@spacing-lg: 16px;\n@spacing-xl: 20px;\n@spacing-xxl: 40px;\n\n@primary-color: @color[primary];\n@accent-color: @color[accent];\n@background-color: @color[background];\n@form-background-color: @color[form-background];\n\n@primary-border-color: lighten(@primary-color, 40%);\n@form-border-color: lighten(@primary-color, 45%);\n\n@accent-color-hover: darken(@accent-color, 8%);\n@accent-color-active: darken(@accent-color, 12%);\n@accent-color-disabled: lighten(@accent-color, 20%);\n\n.border-base() {\n  border: 1px solid @form-border-color;\n}\n\n.border-primary() {\n  border: 1px solid @primary-border-color;\n}",
    "common.less": "@import \"common/config.less\";\n@import \"common/Question.less\";\n@import \"common/SurveyDesign.less\";\n\n* {\n  box-sizing: border-box;\n}\n\nbody {\n  margin: 0;\n  padding: 0;\n  font-family: @base-font;\n  background: @background-color;\n  color: @primary-color;\n}\n\nform {\n  margin: @spacing-xxl auto;\n  padding: @spacing-xl;\n  max-width: 480px;\n  background: @form-background-color;\n  .border-base();\n  border-radius: @border-radius;\n  box-shadow: 0 2px 4px fade(@primary-color, 10%);\n}\n\nbutton[type='submit'] {\n  display: inline-block;\n  padding: @spacing-xs @spacing-sm;\n  font-family: @base-font;\n  font-size: 14px;\n  color: @color[white];\n  background-color: @accent-color;\n  border: none;\n  border-radius: @border-radius;\n  cursor: pointer;\n  transition: background-color 0.2s ease-in-out;\n\n  &:hover {\n    background-color: @accent-color-hover;\n  }\n\n  &:active {\n    background-color: @accent-color-active;\n  }\n\n  &:disabled {\n    background-color: @accent-color-disabled;\n    cursor: not-allowed;\n  }\n}",
    "design.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Design</title>\n  <link rel=\"stylesheet/less\" type=\"text/css\" href=\"common.less\">\n  <script src=\"https://cdn.jsdelivr.net/npm/less@4.2.0\"></script>\n</head>\n<body>\n  <form>\n  </form>\n  <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>",
    "design.js": "import { SurveyDesign } from './common/SurveyDesign.js';\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  new SurveyDesign('form', 'Survey Design');\n});",
    "preview.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <title>Preview</title>\n  <link rel=\"stylesheet/less\" type=\"text/css\" href=\"common.less\">\n  <script src=\"https://cdn.jsdelivr.net/npm/less@4.2.0\"></script>\n</head>\n<body>\n  <form action=\"submit\">\n    <button type=\"submit\">Submit</button>\n  </form>\n  <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>",
    "preview.js": "import { Question } from './common/Question.js';\n\nlet questionCounter = 0;\n\nfunction createRandomQuestionPreview() {\n  questionCounter += 1;\n  const randomId = Math.random().toString(36).slice(2, 8);\n  const title = `Question ${questionCounter}`;\n  const name = `q_${questionCounter}_${randomId}`;\n  return new Question(title, name, true);\n}\n\ndocument.addEventListener('DOMContentLoaded', () => {\n  const form = document.querySelector('form');\n  if (!form) return;\n\n  const question = createRandomQuestionPreview();\n  form.insertBefore(question.root, form.firstChild);\n\n  form.addEventListener('submit', event => {\n    event.preventDefault();\n    console.log('Form submitted for preview');\n  });\n});"
  },
  "type": "normal",
  "task": "Class SurveyPreview (file 'common/SurveyPreview.js', used by 'preview.js') constructor params are: formSelector (string), title (string). Method 'prependQuestion(question)' and 'appendQuestion(question)' are used to prepend/append a 'question.root' to the form (got by param 'formSelector'). Create a SurveyPreview instance with data parsed from 'localStorage.data' and all questions should use preview mode in which config panel should be hidden and question can not be editable. Save styles to 'common/SurveyPreview.less' imported by 'common.less'.",
  "error": "> @web-bench/less@0.0.1 test\n> npx @web-bench/test-util 5\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec \nRunning 19 tests using 9 workers\n  1) [chromium] › test/task-5.spec.js:19:1 › SurveyPreview files ───────────────────────────────────\n    Error: expect(received).toBeTruthy()\n    Received: false\n      19 | test('SurveyPreview files', async ({ page }) => {\n      20 |   await expect(isExisted('common/SurveyPreview.js', path.join(__dirname, '../src'))).toBeTruthy()\n    > 21 |   await expect(isExisted('common/SurveyPreview.less', path.join(__dirname, '../src'))).toBeTruthy()\n         |                                                                                        ^\n      22 | })\n      23 |\n      24 | test('preview 0 question', async ({ page }) => {\n        at ./task-5.spec.js:21:88\n  2) [chromium] › test/task-5.spec.js:24:1 › preview 0 question ────────────────────────────────────\n    Error: expect(locator).toHaveCount(expected) failed\n    Locator:  locator('fieldset.q')\n    Expected: 0\n    Received: 1\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveCount\" with timeout 5000ms\n      - waiting for locator('fieldset.q')\n        9 × locator resolved to 1 element\n          - unexpected value \"1\"\n      24 | test('preview 0 question', async ({ page }) => {\n      25 |   await page.goto('/preview.html')\n    > 26 |   await expect(page.locator('fieldset.q')).toHaveCount(0)\n         |                                            ^\n      27 | })\n      28 |\n      29 | test('preview questions', async ({ page, context }) => {\n        at ./task-5.spec.js:26:44\n    Error Context: test-results/task-5-preview-0-question-chromium/error-context.md\n  3) [chromium] › test/task-5.spec.js:29:1 › preview questions ─────────────────────────────────────\n    Error: expect(locator).toHaveCount(expected) failed\n    Locator:  locator('fieldset.q')\n    Expected: 2\n    Received: 1\n    Timeout:  5000ms\n    Call log:\n      - Expect \"toHaveCount\" with timeout 5000ms\n      - waiting for locator('fieldset.q')\n        9 × locator resolved to 1 element\n          - unexpected value \"1\"\n      36 |\n      37 |   const previewPage = await previewPagePromise\n    > 38 |   await expect(previewPage.locator('fieldset.q')).toHaveCount(2)\n         |                                                   ^\n      39 | })\n      40 |\n      41 | test('preview question, readonly title, no config', async ({ page: designPage, context }) => {\n        at ./task-5.spec.js:38:51\n    Error Context: test-results/task-5-preview-questions-chromium/error-context.md\n  3 failed\n    [chromium] › test/task-5.spec.js:19:1 › SurveyPreview files ────────────────────────────────────\n    [chromium] › test/task-5.spec.js:24:1 › preview 0 question ─────────────────────────────────────\n    [chromium] › test/task-5.spec.js:29:1 › preview questions ──────────────────────────────────────\n  16 passed (8.3s)"
}
```
        
        
*Response (2735 outputTokens):*


```js
src/common/Question.js
export class Question {
  constructor(title, name, preview = false) {
    this.title = title;
    this.name = name;
    this.preview = preview;

    const fieldset = document.createElement('fieldset');
    fieldset.classList.add('q');
    fieldset.id = this.name;

    const legend = document.createElement('legend');
    legend.classList.add('q-title');
    legend.textContent = this.title;

    if (!this.preview) {
      legend.contentEditable = 'true';
    }

    const body = document.createElement('div');
    body.classList.add('q-body');

    const config = document.createElement('div');
    config.classList.add('q-config');

    if (this.preview) {
      config.classList.add('q-config-hidden');
    }

    const removeButton = document.createElement('button');
    removeButton.type = 'button';
    removeButton.classList.add('q-remove');
    removeButton.textContent = 'Remove';

    removeButton.addEventListener('click', () => {
      const form = fieldset.closest('form');
      if (form) {
        form.removeChild(fieldset);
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
  
  

```less
src/common/Question.less
.q {
  margin-bottom: @spacing-lg;
  padding: @spacing-sm @spacing-md;
  .border-base();
  border-color: @primary-border-color;
  border-radius: @border-radius;
  background-color: @color[white];

  .q-title {
    font-weight: bold;
    margin-bottom: @spacing-xs;
  }

  .q-body {
    font-size: 14px;
  }

  .q-config {
    margin-top: @spacing-sm;
    text-align: right;

    .q-remove {
      display: inline-block;
      padding: @spacing-xs @spacing-sm;
      font-family: @base-font;
      font-size: 12px;
      color: @color[white];
      background-color: @accent-color;
      border: none;
      border-radius: @border-radius;
      cursor: pointer;
      transition: background-color 0.2s ease-in-out;

      &:hover {
        background-color: @accent-color-hover;
      }

      &:active {
        background-color: @accent-color-active;
      }

      &:disabled {
        background-color: @accent-color-disabled;
        cursor: not-allowed;
      }
    }
  }

  .q-config-hidden {
    display: none;
  }
}
```
  
  

```js
src/common/SurveyDesign.js
import { Question } from './Question.js';

export class SurveyDesign {
  constructor(formSelector, title) {
    this.form = document.querySelector(formSelector);
    this.title = title;
    this.questionCounter = 0;

    if (!this.form) return;

    const controlsWrapper = document.createElement('div');
    controlsWrapper.classList.add('survey-controls');

    const addButton = document.createElement('button');
    addButton.type = 'button';
    addButton.classList.add('add-question');
    addButton.textContent = 'Add Question';

    const saveButton = document.createElement('button');
    saveButton.type = 'button';
    saveButton.classList.add('save');
    saveButton.textContent = 'Save';

    const previewButton = document.createElement('button');
    previewButton.type = 'button';
    previewButton.classList.add('preview');
    previewButton.textContent = 'Preview';

    controlsWrapper.appendChild(addButton);
    controlsWrapper.appendChild(saveButton);
    controlsWrapper.appendChild(previewButton);

    this.form.prepend(controlsWrapper);

    addButton.addEventListener('click', () => {
      const question = this.createRandomQuestion();
      this.appendQuestion(question);
    });

    saveButton.addEventListener('click', () => {
      this.saveSurvey();
    });

    previewButton.addEventListener('click', () => {
      this.saveSurvey();
      window.open('preview.html', '_blank');
    });

    this.form.addEventListener('submit', event => {
      event.preventDefault();
    });
  }

  createRandomQuestion() {
    this.questionCounter += 1;
    const randomId = Math.random().toString(36).slice(2, 8);
    const title = `Question ${this.questionCounter}`;
    const name = `q_${this.questionCounter}_${randomId}`;
    return new Question(title, name, false);
  }

  prependQuestion(question) {
    if (!this.form || !question || !question.root) return;
    const controlsWrapper = this.form.querySelector('.survey-controls');
    if (controlsWrapper && controlsWrapper.nextSibling) {
      this.form.insertBefore(question.root, controlsWrapper.nextSibling);
    } else if (controlsWrapper) {
      this.form.appendChild(question.root);
    } else {
      this.form.insertBefore(question.root, this.form.firstChild);
    }
  }

  appendQuestion(question) {
    if (!this.form || !question || !question.root) return;
    const controlsWrapper = this.form.querySelector('.survey-controls');
    if (controlsWrapper) {
      this.form.insertBefore(question.root, controlsWrapper.nextSibling);
    } else {
      this.form.appendChild(question.root);
    }
  }

  saveSurvey() {
    if (!this.form) return;

    const fieldsets = Array.from(this.form.querySelectorAll('fieldset.q'));
    const questions = fieldsets.map(fieldset => {
      const titleEl = fieldset.querySelector('.q-title');
      const title = titleEl ? titleEl.textContent : '';
      const name = fieldset.id || '';
      return {
        className: 'Question',
        title,
        name
      };
    });

    const data = {
      title: this.title,
      questions
    };

    try {
      localStorage.setItem('data', JSON.stringify(data));
    } catch (e) {
      // Ignore storage errors
    }
  }
}
```
  
  

```less
src/common/SurveyDesign.less
.add-question {
  display: inline-block;
  margin-bottom: @spacing-lg;
  margin-right: @spacing-xs;
  padding: @spacing-xs @spacing-sm;
  font-family: @base-font;
  font-size: 14px;
  color: @color[white];
  background-color: @accent-color;
  border: none;
  border-radius: @border-radius;
  cursor: pointer;
  transition: background-color 0.2s ease-in-out;

  &:hover {
    background-color: @accent-color-hover;
  }

  &:active {
    background-color: @accent-color-active;
  }

  &:disabled {
    background-color: @accent-color-disabled;
    cursor: not-allowed;
  }
}
```
  
  

```js
src/common/SurveyPreview.js
import { Question } from './Question.js';

export class SurveyPreview {
  constructor(formSelector, title) {
    this.form = document.querySelector(formSelector);
    this.title = title;

    if (!this.form) return;

    this.form.addEventListener('submit', event => {
      event.preventDefault();
      console.log('Form submitted for preview');
    });

    this.loadSurveyFromStorage();
  }

  loadSurveyFromStorage() {
    let data = null;

    try {
      const raw = localStorage.getItem('data');
      if (!raw) return;
      data = JSON.parse(raw);
    } catch (e) {
      return;
    }

    if (!data || !Array.isArray(data.questions)) return;

    data.questions.forEach(q => {
      const title = typeof q.title === 'string' ? q.title : '';
      const name = typeof q.name === 'string' ? q.name : '';
      const question = new Question(title, name, true);
      this.appendQuestion(question);
    });
  }

  prependQuestion(question) {
    if (!this.form || !question || !question.root) return;
    const submitButton = this.form.querySelector('button[type="submit"]');
    if (submitButton) {
      this.form.insertBefore(question.root, submitButton);
    } else {
      this.form.insertBefore(question.root, this.form.firstChild);
    }
  }

  appendQuestion(question) {
    if (!this.form || !question || !question.root) return;
    const submitButton = this.form.querySelector('button[type="submit"]');
    if (submitButton) {
      this.form.insertBefore(question.root, submitButton);
    } else {
      this.form.appendChild(question.root);
    }
  }
}
```
  
  

```less
src/common/SurveyPreview.less
/* Styles specific to survey preview (kept minimal for now) */
```
  
  

```less
src/common/config.less
@color: {
  primary: #2c3e50;
  accent: #3498db;
  background: #f5f6fa;
  form-background: #ffffff;
  white: #ffffff;
};

@base-font: Arial, sans-serif;
@border-radius: 4px;

@spacing-xs: 8px;
@spacing-sm: 12px;
@spacing-md: 16px;
@spacing-lg: 16px;
@spacing-xl: 20px;
@spacing-xxl: 40px;

@primary-color: @color[primary];
@accent-color: @color[accent];
@background-color: @color[background];
@form-background-color: @color[form-background];

@primary-border-color: lighten(@primary-color, 40%);
@form-border-color: lighten(@primary-color, 45%);

@accent-color-hover: darken(@accent-color, 8%);
@accent-color-active: darken(@accent-color, 12%);
@accent-color-disabled: lighten(@accent-color, 20%);

.border-base() {
  border: 1px solid @form-border-color;
}

.border-primary() {
  border: 1px solid @primary-border-color;
}
```
  
  

```less
src/common.less
@import "common/config.less";
@import "common/Question.less";
@import "common/SurveyDesign.less";
@import "common/SurveyPreview.less";

* {
  box-sizing: border-box;
}

body {
  margin: 0;
  padding: 0;
  font-family: @base-font;
  background: @background-color;
  color: @primary-color;
}

form {
  margin: @spacing-xxl auto;
  padding: @spacing-xl;
  max-width: 480px;
  background: @form-background-color;
  .border-base();
  border-radius: @border-radius;
  box-shadow: 0 2px 4px fade(@primary-color, 10%);
}

button[type='submit'] {
  display: inline-block;
  padding: @spacing-xs @spacing-sm;
  font-family: @base-font;
  font-size: 14px;
  color: @color[white];
  background-color: @accent-color;
  border: none;
  border-radius: @border-radius;
  cursor: pointer;
  transition: background-color 0.2s ease-in-out;

  &:hover {
    background-color: @accent-color-hover;
  }

  &:active {
    background-color: @accent-color-active;
  }

  &:disabled {
    background-color: @accent-color-disabled;
    cursor: not-allowed;
  }
}
```
  
  

```html
src/design.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Design</title>
  <link rel="stylesheet/less" type="text/css" href="common.less">
  <script src="https://cdn.jsdelivr.net/npm/less@4.2.0"></script>
</head>
<body>
  <form>
  </form>
  <script type="module" src="design.js"></script>
</body>
</html>
```
  
  

```js
src/design.js
import { SurveyDesign } from './common/SurveyDesign.js';

document.addEventListener('DOMContentLoaded', () => {
  new SurveyDesign('form', 'Survey Design');
});
```
  
  

```html
src/preview.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Preview</title>
  <link rel="stylesheet/less" type="text/css" href="common.less">
  <script src="https://cdn.jsdelivr.net/npm/less@4.2.0"></script>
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
src/preview.js
import { SurveyPreview } from './common/SurveyPreview.js';

document.addEventListener('DOMContentLoaded', () => {
  new SurveyPreview('form', 'Survey Preview');
});
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/less@0.0.1 test
> npx @web-bench/test-util 5
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec 
Running 19 tests using 9 workers
  1) [chromium] › test/task-5.spec.js:19:1 › SurveyPreview files ───────────────────────────────────
    Error: expect(received).toBeTruthy()
    Received: false
      19 | test('SurveyPreview files', async ({ page }) => {
      20 |   await expect(isExisted('common/SurveyPreview.js', path.join(__dirname, '../src'))).toBeTruthy()
    > 21 |   await expect(isExisted('common/SurveyPreview.less', path.join(__dirname, '../src'))).toBeTruthy()
         |                                                                                        ^
      22 | })
      23 |
      24 | test('preview 0 question', async ({ page }) => {
        at ./task-5.spec.js:21:88
  2) [chromium] › test/task-5.spec.js:24:1 › preview 0 question ────────────────────────────────────
    Error: expect(locator).toHaveCount(expected) failed
    Locator:  locator('fieldset.q')
    Expected: 0
    Received: 1
    Timeout:  5000ms
    Call log:
      - Expect "toHaveCount" with timeout 5000ms
      - waiting for locator('fieldset.q')
        9 × locator resolved to 1 element
          - unexpected value "1"
      24 | test('preview 0 question', async ({ page }) => {
      25 |   await page.goto('/preview.html')
    > 26 |   await expect(page.locator('fieldset.q')).toHaveCount(0)
         |                                            ^
      27 | })
      28 |
      29 | test('preview questions', async ({ page, context }) => {
        at ./task-5.spec.js:26:44
    Error Context: test-results/task-5-preview-0-question-chromium/error-context.md
  3) [chromium] › test/task-5.spec.js:29:1 › preview questions ─────────────────────────────────────
    Error: expect(locator).toHaveCount(expected) failed
    Locator:  locator('fieldset.q')
    Expected: 2
    Received: 1
    Timeout:  5000ms
    Call log:
      - Expect "toHaveCount" with timeout 5000ms
      - waiting for locator('fieldset.q')
        9 × locator resolved to 1 element
          - unexpected value "1"
      36 |
      37 |   const previewPage = await previewPagePromise
    > 38 |   await expect(previewPage.locator('fieldset.q')).toHaveCount(2)
         |                                                   ^
      39 | })
      40 |
      41 | test('preview question, readonly title, no config', async ({ page: designPage, context }) => {
        at ./task-5.spec.js:38:51
    Error Context: test-results/task-5-preview-questions-chromium/error-context.md
  3 failed
    [chromium] › test/task-5.spec.js:19:1 › SurveyPreview files ────────────────────────────────────
    [chromium] › test/task-5.spec.js:24:1 › preview 0 question ─────────────────────────────────────
    [chromium] › test/task-5.spec.js:29:1 › preview questions ──────────────────────────────────────
  16 passed (8.1s)


			  
			  
