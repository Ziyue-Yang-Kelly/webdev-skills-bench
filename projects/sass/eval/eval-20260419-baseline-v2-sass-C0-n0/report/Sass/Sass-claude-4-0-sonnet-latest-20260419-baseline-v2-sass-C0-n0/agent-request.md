# init 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "Generate 2 pages with HTML/SCSS/JS (ES module) files. 'design.js' and 'common.scss' are used by 'design.html' containing an empty form. 'preview.js' and 'common.scss' are used by 'preview.html' containing a form (action 'submit') with a submit button. Do not add more elements to the forms.\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: common.scss,design.html,design.js,preview.html,preview.js \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```scss
common.scss
* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

body {
  font-family: Arial, sans-serif;
  line-height: 1.6;
  color: #333;
  background-color: #f4f4f4;
  padding: 20px;
}

form {
  max-width: 500px;
  margin: 0 auto;
  background: white;
  padding: 30px;
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

button {
  background-color: #007bff;
  color: white;
  padding: 10px 20px;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 16px;
  transition: background-color 0.3s ease;
}

button:hover {
  background-color: #0056b3;
}
```

```html
design.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Design Page</title>
    <link rel="stylesheet" href="common.scss">
</head>
<body>
    <form></form>
    <script type="module" src="design.js"></script>
</body>
</html>
```

```javascript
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
    <title>Preview Page</title>
    <link rel="stylesheet" href="common.scss">
</head>
<body>
    <form action="submit">
        <button type="submit">Submit</button>
    </form>
    <script type="module" src="preview.js"></script>
</body>
</html>
```

```javascript
preview.js
console.log('Preview page loaded');
```
# task-1 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common.scss\n* {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nbody {\n  font-family: Arial, sans-serif;\n  line-height: 1.6;\n  color: #333;\n  background-color: #f4f4f4;\n  padding: 20px;\n}\n\nform {\n  max-width: 500px;\n  margin: 0 auto;\n  background: white;\n  padding: 30px;\n  border-radius: 8px;\n  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n}\n\nbutton {\n  background-color: #007bff;\n  color: white;\n  padding: 10px 20px;\n  border: none;\n  border-radius: 4px;\n  cursor: pointer;\n  font-size: 16px;\n  transition: background-color 0.3s ease;\n}\n\nbutton:hover {\n  background-color: #0056b3;\n}\n```"
        },
        {
          "type": "text",
          "text": "```design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design Page</title>\n    <link rel=\"stylesheet\" href=\"common.scss\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```design.js\nconsole.log('Design page loaded');\n```"
        },
        {
          "type": "text",
          "text": "```preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview Page</title>\n    <link rel=\"stylesheet\" href=\"common.scss\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```preview.js\nconsole.log('Preview page loaded');\n```"
        },
        {
          "type": "text",
          "text": "JS class Question constructor params are: title (string), name (string), preview (boolean, default false), and has a member 'root'. 'Question.root' is a fieldset (class 'q', id is param 'name',) containing a title legend (class 'q-title') and a body container (class 'q-body'). Save codes as es-module file 'common/Question.js'. Add a button 'Add Question' (class 'add-question') in 'design.js', and click it to create a Question (random title and unique name) whose root is prepended to the form. Save styles to 'common/Question.scss' imported by 'common.scss'. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```scss
common.scss
@import 'common/Question.scss';

* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

body {
  font-family: Arial, sans-serif;
  line-height: 1.6;
  color: #333;
  background-color: #f4f4f4;
  padding: 20px;
}

form {
  max-width: 500px;
  margin: 0 auto;
  background: white;
  padding: 30px;
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

button {
  background-color: #007bff;
  color: white;
  padding: 10px 20px;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 16px;
  transition: background-color 0.3s ease;
}

button:hover {
  background-color: #0056b3;
}
```

```javascript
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

```scss
common/Question.scss
.q {
  margin-bottom: 20px;
  padding: 15px;
  border: 1px solid #ddd;
  border-radius: 6px;
  background-color: #fafafa;
}

.q-title {
  font-weight: bold;
  font-size: 16px;
  color: #333;
  padding: 0 10px;
}

.q-body {
  margin-top: 10px;
  padding: 10px;
}

.add-question {
  margin-bottom: 20px;
}
```

```javascript
design.js
import { Question } from './common/Question.js';

console.log('Design page loaded');

const form = document.querySelector('form');

const addQuestionBtn = document.createElement('button');
addQuestionBtn.textContent = 'Add Question';
addQuestionBtn.className = 'add-question';
addQuestionBtn.type = 'button';

let questionCounter = 1;

addQuestionBtn.addEventListener('click', () => {
  const randomTitles = ['Question Title', 'Survey Question', 'Form Field', 'Input Question', 'User Query'];
  const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + questionCounter;
  const uniqueName = 'question-' + Date.now() + '-' + questionCounter;
  
  const question = new Question(randomTitle, uniqueName);
  form.prepend(question.root);
  
  questionCounter++;
});

document.body.insertBefore(addQuestionBtn, form);
```
# task-2 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/Question.js\nexport class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n    this.root = this.createRoot();\n  }\n\n  createRoot() {\n    const fieldset = document.createElement('fieldset');\n    fieldset.className = 'q';\n    fieldset.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n\n    return fieldset;\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Question.scss\n.q {\n  margin-bottom: 20px;\n  padding: 15px;\n  border: 1px solid #ddd;\n  border-radius: 6px;\n  background-color: #fafafa;\n}\n\n.q-title {\n  font-weight: bold;\n  font-size: 16px;\n  color: #333;\n  padding: 0 10px;\n}\n\n.q-body {\n  margin-top: 10px;\n  padding: 10px;\n}\n\n.add-question {\n  margin-bottom: 20px;\n}\n```"
        },
        {
          "type": "text",
          "text": "```common.scss\n@import 'common/Question.scss';\n\n* {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nbody {\n  font-family: Arial, sans-serif;\n  line-height: 1.6;\n  color: #333;\n  background-color: #f4f4f4;\n  padding: 20px;\n}\n\nform {\n  max-width: 500px;\n  margin: 0 auto;\n  background: white;\n  padding: 30px;\n  border-radius: 8px;\n  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);\n}\n\nbutton {\n  background-color: #007bff;\n  color: white;\n  padding: 10px 20px;\n  border: none;\n  border-radius: 4px;\n  cursor: pointer;\n  font-size: 16px;\n  transition: background-color 0.3s ease;\n}\n\nbutton:hover {\n  background-color: #0056b3;\n}\n```"
        },
        {
          "type": "text",
          "text": "```design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design Page</title>\n    <link rel=\"stylesheet\" href=\"common.scss\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```design.js\nimport { Question } from './common/Question.js';\n\nconsole.log('Design page loaded');\n\nconst form = document.querySelector('form');\n\nconst addQuestionBtn = document.createElement('button');\naddQuestionBtn.textContent = 'Add Question';\naddQuestionBtn.className = 'add-question';\naddQuestionBtn.type = 'button';\n\nlet questionCounter = 1;\n\naddQuestionBtn.addEventListener('click', () => {\n  const randomTitles = ['Question Title', 'Survey Question', 'Form Field', 'Input Question', 'User Query'];\n  const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + questionCounter;\n  const uniqueName = 'question-' + Date.now() + '-' + questionCounter;\n  \n  const question = new Question(randomTitle, uniqueName);\n  form.prepend(question.root);\n  \n  questionCounter++;\n});\n\ndocument.body.insertBefore(addQuestionBtn, form);\n```"
        },
        {
          "type": "text",
          "text": "```preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview Page</title>\n    <link rel=\"stylesheet\" href=\"common.scss\">\n</head>\n<body>\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```preview.js\nconsole.log('Preview page loaded');\n```"
        },
        {
          "type": "text",
          "text": "In design page, a Question title is clicked to edit (contenteditable=true) in place. In preview page, title can not be edited. Append 'Question.root' with a config panel (class 'q-config') containing a button (class 'q-remove') clicked to remove the question from the form. Config panel should be hidden in preview page. Extract all colors to SASS map variable '$color', all padding/margin value to SASS variables (using computed value) and all border properties to mixins. Use SASS functions to handle similar colors, e.g. lighter or darker colors. Save these variables and mixins to 'common/config.scss' which should be imported by 'common.scss'. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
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
    }

    const body = document.createElement('div');
    body.className = 'q-body';

    const configPanel = document.createElement('div');
    configPanel.className = 'q-config';

    const removeBtn = document.createElement('button');
    removeBtn.className = 'q-remove';
    removeBtn.textContent = 'Remove';
    removeBtn.type = 'button';
    removeBtn.addEventListener('click', () => {
      this.root.remove();
    });

    configPanel.appendChild(removeBtn);

    fieldset.appendChild(legend);
    fieldset.appendChild(body);
    fieldset.appendChild(configPanel);

    return fieldset;
  }
}
```

```scss
common/config.scss
$colors: (
  primary: #007bff,
  primary-hover: #0056b3,
  text: #333,
  background: #f4f4f4,
  white: white,
  border: #ddd,
  question-bg: #fafafa,
  shadow: rgba(0, 0, 0, 0.1),
  danger: #dc3545,
  danger-hover: #c82333
);

$spacing-xs: 10px;
$spacing-sm: 15px;
$spacing-md: 20px;
$spacing-lg: 30px;

$border-radius-sm: 4px;
$border-radius-md: 6px;
$border-radius-lg: 8px;

@mixin border-default {
  border: 1px solid map-get($colors, border);
}

@mixin border-none {
  border: none;
}

@function color($key) {
  @return map-get($colors, $key);
}

@function lighten-color($color, $amount: 10%) {
  @return lighten($color, $amount);
}

@function darken-color($color, $amount: 10%) {
  @return darken($color, $amount);
}
```

```scss
common/Question.scss
.q {
  margin-bottom: $spacing-md;
  padding: $spacing-sm;
  @include border-default;
  border-radius: $border-radius-md;
  background-color: color(question-bg);
}

.q-title {
  font-weight: bold;
  font-size: 16px;
  color: color(text);
  padding: 0 $spacing-xs;
}

.q-body {
  margin-top: $spacing-xs;
  padding: $spacing-xs;
}

.q-config {
  margin-top: $spacing-xs;
  padding: $spacing-xs;
  text-align: right;

  .preview & {
    display: none;
  }
}

.q-remove {
  background-color: color(danger);
  color: color(white);
  padding: 5px $spacing-xs;
  @include border-none;
  border-radius: $border-radius-sm;
  cursor: pointer;
  font-size: 14px;
  transition: background-color 0.3s ease;

  &:hover {
    background-color: color(danger-hover);
  }
}

.add-question {
  margin-bottom: $spacing-md;
}
```

```scss
common.scss
@import 'common/config.scss';
@import 'common/Question.scss';

* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

body {
  font-family: Arial, sans-serif;
  line-height: 1.6;
  color: color(text);
  background-color: color(background);
  padding: $spacing-md;
}

form {
  max-width: 500px;
  margin: 0 auto;
  background: color(white);
  padding: $spacing-lg;
  border-radius: $border-radius-lg;
  box-shadow: 0 2px $spacing-xs color(shadow);
}

button {
  background-color: color(primary);
  color: color(white);
  padding: $spacing-xs $spacing-md;
  @include border-none;
  border-radius: $border-radius-sm;
  cursor: pointer;
  font-size: 16px;
  transition: background-color 0.3s ease;

  &:hover {
    background-color: color(primary-hover);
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
    <title>Preview Page</title>
    <link rel="stylesheet" href="common.scss">
</head>
<body class="preview">
    <form action="submit">
        <button type="submit">Submit</button>
    </form>
    <script type="module" src="preview.js"></script>
</body>
</html>
```

```javascript
preview.js
import { Question } from './common/Question.js';

console.log('Preview page loaded');

const form = document.querySelector('form');

// Add sample questions for preview
const question1 = new Question('Sample Question 1', 'sample-1', true);
const question2 = new Question('Sample Question 2', 'sample-2', true);

form.prepend(question2.root);
form.prepend(question1.root);
```
# task-3 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/Question.js\nexport class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n    this.root = this.createRoot();\n  }\n\n  createRoot() {\n    const fieldset = document.createElement('fieldset');\n    fieldset.className = 'q';\n    fieldset.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    const configPanel = document.createElement('div');\n    configPanel.className = 'q-config';\n\n    const removeBtn = document.createElement('button');\n    removeBtn.className = 'q-remove';\n    removeBtn.textContent = 'Remove';\n    removeBtn.type = 'button';\n    removeBtn.addEventListener('click', () => {\n      this.root.remove();\n    });\n\n    configPanel.appendChild(removeBtn);\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n    fieldset.appendChild(configPanel);\n\n    return fieldset;\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Question.scss\n.q {\n  margin-bottom: $spacing-md;\n  padding: $spacing-sm;\n  @include border-default;\n  border-radius: $border-radius-md;\n  background-color: color(question-bg);\n}\n\n.q-title {\n  font-weight: bold;\n  font-size: 16px;\n  color: color(text);\n  padding: 0 $spacing-xs;\n}\n\n.q-body {\n  margin-top: $spacing-xs;\n  padding: $spacing-xs;\n}\n\n.q-config {\n  margin-top: $spacing-xs;\n  padding: $spacing-xs;\n  text-align: right;\n\n  .preview & {\n    display: none;\n  }\n}\n\n.q-remove {\n  background-color: color(danger);\n  color: color(white);\n  padding: 5px $spacing-xs;\n  @include border-none;\n  border-radius: $border-radius-sm;\n  cursor: pointer;\n  font-size: 14px;\n  transition: background-color 0.3s ease;\n\n  &:hover {\n    background-color: color(danger-hover);\n  }\n}\n\n.add-question {\n  margin-bottom: $spacing-md;\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$colors: (\n  primary: #007bff,\n  primary-hover: #0056b3,\n  text: #333,\n  background: #f4f4f4,\n  white: white,\n  border: #ddd,\n  question-bg: #fafafa,\n  shadow: rgba(0, 0, 0, 0.1),\n  danger: #dc3545,\n  danger-hover: #c82333\n);\n\n$spacing-xs: 10px;\n$spacing-sm: 15px;\n$spacing-md: 20px;\n$spacing-lg: 30px;\n\n$border-radius-sm: 4px;\n$border-radius-md: 6px;\n$border-radius-lg: 8px;\n\n@mixin border-default {\n  border: 1px solid map-get($colors, border);\n}\n\n@mixin border-none {\n  border: none;\n}\n\n@function color($key) {\n  @return map-get($colors, $key);\n}\n\n@function lighten-color($color, $amount: 10%) {\n  @return lighten($color, $amount);\n}\n\n@function darken-color($color, $amount: 10%) {\n  @return darken($color, $amount);\n}\n```"
        },
        {
          "type": "text",
          "text": "```common.scss\n@import 'common/config.scss';\n@import 'common/Question.scss';\n\n* {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nbody {\n  font-family: Arial, sans-serif;\n  line-height: 1.6;\n  color: color(text);\n  background-color: color(background);\n  padding: $spacing-md;\n}\n\nform {\n  max-width: 500px;\n  margin: 0 auto;\n  background: color(white);\n  padding: $spacing-lg;\n  border-radius: $border-radius-lg;\n  box-shadow: 0 2px $spacing-xs color(shadow);\n}\n\nbutton {\n  background-color: color(primary);\n  color: color(white);\n  padding: $spacing-xs $spacing-md;\n  @include border-none;\n  border-radius: $border-radius-sm;\n  cursor: pointer;\n  font-size: 16px;\n  transition: background-color 0.3s ease;\n\n  &:hover {\n    background-color: color(primary-hover);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design Page</title>\n    <link rel=\"stylesheet\" href=\"common.scss\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```design.js\nimport { Question } from './common/Question.js';\n\nconsole.log('Design page loaded');\n\nconst form = document.querySelector('form');\n\nconst addQuestionBtn = document.createElement('button');\naddQuestionBtn.textContent = 'Add Question';\naddQuestionBtn.className = 'add-question';\naddQuestionBtn.type = 'button';\n\nlet questionCounter = 1;\n\naddQuestionBtn.addEventListener('click', () => {\n  const randomTitles = ['Question Title', 'Survey Question', 'Form Field', 'Input Question', 'User Query'];\n  const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + questionCounter;\n  const uniqueName = 'question-' + Date.now() + '-' + questionCounter;\n  \n  const question = new Question(randomTitle, uniqueName);\n  form.prepend(question.root);\n  \n  questionCounter++;\n});\n\ndocument.body.insertBefore(addQuestionBtn, form);\n```"
        },
        {
          "type": "text",
          "text": "```preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview Page</title>\n    <link rel=\"stylesheet\" href=\"common.scss\">\n</head>\n<body class=\"preview\">\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```preview.js\nimport { Question } from './common/Question.js';\n\nconsole.log('Preview page loaded');\n\nconst form = document.querySelector('form');\n\n// Add sample questions for preview\nconst question1 = new Question('Sample Question 1', 'sample-1', true);\nconst question2 = new Question('Sample Question 2', 'sample-2', true);\n\nform.prepend(question2.root);\nform.prepend(question1.root);\n```"
        },
        {
          "type": "text",
          "text": "Class SurveyDesign constructor params are: formSelector (string), title (string). Method 'prependQuestion(question)' and 'appendQuestion(question)' are used to prepend/append a 'question.root' to the form (got by param 'formSelector'). Save codes to 'common/SurveyDesign.js' imported by 'design.js'. Move '.add-question' button codes to 'common/SurveyDesign.js' which should import './Question.js'. Save styles to 'common/SurveyDesign.scss' imported by 'common.scss'. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```javascript
common/SurveyDesign.js
import { Question } from './Question.js';

export class SurveyDesign {
  constructor(formSelector, title) {
    this.formSelector = formSelector;
    this.title = title;
    this.form = document.querySelector(formSelector);
    this.questionCounter = 1;
    this.init();
  }

  init() {
    this.createAddQuestionButton();
  }

  createAddQuestionButton() {
    const addQuestionBtn = document.createElement('button');
    addQuestionBtn.textContent = 'Add Question';
    addQuestionBtn.className = 'add-question';
    addQuestionBtn.type = 'button';

    addQuestionBtn.addEventListener('click', () => {
      const randomTitles = ['Question Title', 'Survey Question', 'Form Field', 'Input Question', 'User Query'];
      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;
      const uniqueName = 'question-' + Date.now() + '-' + this.questionCounter;
      
      const question = new Question(randomTitle, uniqueName);
      this.prependQuestion(question);
      
      this.questionCounter++;
    });

    document.body.insertBefore(addQuestionBtn, this.form);
  }

  prependQuestion(question) {
    this.form.prepend(question.root);
  }

  appendQuestion(question) {
    this.form.appendChild(question.root);
  }
}
```

```scss
common/SurveyDesign.scss
.add-question {
  margin-bottom: $spacing-md;
}
```

```scss
common.scss
@import 'common/config.scss';
@import 'common/Question.scss';
@import 'common/SurveyDesign.scss';

* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

body {
  font-family: Arial, sans-serif;
  line-height: 1.6;
  color: color(text);
  background-color: color(background);
  padding: $spacing-md;
}

form {
  max-width: 500px;
  margin: 0 auto;
  background: color(white);
  padding: $spacing-lg;
  border-radius: $border-radius-lg;
  box-shadow: 0 2px $spacing-xs color(shadow);
}

button {
  background-color: color(primary);
  color: color(white);
  padding: $spacing-xs $spacing-md;
  @include border-none;
  border-radius: $border-radius-sm;
  cursor: pointer;
  font-size: 16px;
  transition: background-color 0.3s ease;

  &:hover {
    background-color: color(primary-hover);
  }
}
```

```javascript
design.js
import { SurveyDesign } from './common/SurveyDesign.js';

console.log('Design page loaded');

const surveyDesign = new SurveyDesign('form', 'Survey Design');
```

```scss
common/Question.scss
.q {
  margin-bottom: $spacing-md;
  padding: $spacing-sm;
  @include border-default;
  border-radius: $border-radius-md;
  background-color: color(question-bg);
}

.q-title {
  font-weight: bold;
  font-size: 16px;
  color: color(text);
  padding: 0 $spacing-xs;
}

.q-body {
  margin-top: $spacing-xs;
  padding: $spacing-xs;
}

.q-config {
  margin-top: $spacing-xs;
  padding: $spacing-xs;
  text-align: right;

  .preview & {
    display: none;
  }
}

.q-remove {
  background-color: color(danger);
  color: color(white);
  padding: 5px $spacing-xs;
  @include border-none;
  border-radius: $border-radius-sm;
  cursor: pointer;
  font-size: 14px;
  transition: background-color 0.3s ease;

  &:hover {
    background-color: color(danger-hover);
  }
}
```
# task-4 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/Question.js\nexport class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n    this.root = this.createRoot();\n  }\n\n  createRoot() {\n    const fieldset = document.createElement('fieldset');\n    fieldset.className = 'q';\n    fieldset.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    const configPanel = document.createElement('div');\n    configPanel.className = 'q-config';\n\n    const removeBtn = document.createElement('button');\n    removeBtn.className = 'q-remove';\n    removeBtn.textContent = 'Remove';\n    removeBtn.type = 'button';\n    removeBtn.addEventListener('click', () => {\n      this.root.remove();\n    });\n\n    configPanel.appendChild(removeBtn);\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n    fieldset.appendChild(configPanel);\n\n    return fieldset;\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Question.scss\n.q {\n  margin-bottom: $spacing-md;\n  padding: $spacing-sm;\n  @include border-default;\n  border-radius: $border-radius-md;\n  background-color: color(question-bg);\n}\n\n.q-title {\n  font-weight: bold;\n  font-size: 16px;\n  color: color(text);\n  padding: 0 $spacing-xs;\n}\n\n.q-body {\n  margin-top: $spacing-xs;\n  padding: $spacing-xs;\n}\n\n.q-config {\n  margin-top: $spacing-xs;\n  padding: $spacing-xs;\n  text-align: right;\n\n  .preview & {\n    display: none;\n  }\n}\n\n.q-remove {\n  background-color: color(danger);\n  color: color(white);\n  padding: 5px $spacing-xs;\n  @include border-none;\n  border-radius: $border-radius-sm;\n  cursor: pointer;\n  font-size: 14px;\n  transition: background-color 0.3s ease;\n\n  &:hover {\n    background-color: color(danger-hover);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SurveyDesign.js\nimport { Question } from './Question.js';\n\nexport class SurveyDesign {\n  constructor(formSelector, title) {\n    this.formSelector = formSelector;\n    this.title = title;\n    this.form = document.querySelector(formSelector);\n    this.questionCounter = 1;\n    this.init();\n  }\n\n  init() {\n    this.createAddQuestionButton();\n  }\n\n  createAddQuestionButton() {\n    const addQuestionBtn = document.createElement('button');\n    addQuestionBtn.textContent = 'Add Question';\n    addQuestionBtn.className = 'add-question';\n    addQuestionBtn.type = 'button';\n\n    addQuestionBtn.addEventListener('click', () => {\n      const randomTitles = ['Question Title', 'Survey Question', 'Form Field', 'Input Question', 'User Query'];\n      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;\n      const uniqueName = 'question-' + Date.now() + '-' + this.questionCounter;\n      \n      const question = new Question(randomTitle, uniqueName);\n      this.prependQuestion(question);\n      \n      this.questionCounter++;\n    });\n\n    document.body.insertBefore(addQuestionBtn, this.form);\n  }\n\n  prependQuestion(question) {\n    this.form.prepend(question.root);\n  }\n\n  appendQuestion(question) {\n    this.form.appendChild(question.root);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SurveyDesign.scss\n.add-question {\n  margin-bottom: $spacing-md;\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$colors: (\n  primary: #007bff,\n  primary-hover: #0056b3,\n  text: #333,\n  background: #f4f4f4,\n  white: white,\n  border: #ddd,\n  question-bg: #fafafa,\n  shadow: rgba(0, 0, 0, 0.1),\n  danger: #dc3545,\n  danger-hover: #c82333\n);\n\n$spacing-xs: 10px;\n$spacing-sm: 15px;\n$spacing-md: 20px;\n$spacing-lg: 30px;\n\n$border-radius-sm: 4px;\n$border-radius-md: 6px;\n$border-radius-lg: 8px;\n\n@mixin border-default {\n  border: 1px solid map-get($colors, border);\n}\n\n@mixin border-none {\n  border: none;\n}\n\n@function color($key) {\n  @return map-get($colors, $key);\n}\n\n@function lighten-color($color, $amount: 10%) {\n  @return lighten($color, $amount);\n}\n\n@function darken-color($color, $amount: 10%) {\n  @return darken($color, $amount);\n}\n```"
        },
        {
          "type": "text",
          "text": "```common.scss\n@import 'common/config.scss';\n@import 'common/Question.scss';\n@import 'common/SurveyDesign.scss';\n\n* {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nbody {\n  font-family: Arial, sans-serif;\n  line-height: 1.6;\n  color: color(text);\n  background-color: color(background);\n  padding: $spacing-md;\n}\n\nform {\n  max-width: 500px;\n  margin: 0 auto;\n  background: color(white);\n  padding: $spacing-lg;\n  border-radius: $border-radius-lg;\n  box-shadow: 0 2px $spacing-xs color(shadow);\n}\n\nbutton {\n  background-color: color(primary);\n  color: color(white);\n  padding: $spacing-xs $spacing-md;\n  @include border-none;\n  border-radius: $border-radius-sm;\n  cursor: pointer;\n  font-size: 16px;\n  transition: background-color 0.3s ease;\n\n  &:hover {\n    background-color: color(primary-hover);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design Page</title>\n    <link rel=\"stylesheet\" href=\"common.scss\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```design.js\nimport { SurveyDesign } from './common/SurveyDesign.js';\n\nconsole.log('Design page loaded');\n\nconst surveyDesign = new SurveyDesign('form', 'Survey Design');\n```"
        },
        {
          "type": "text",
          "text": "```preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview Page</title>\n    <link rel=\"stylesheet\" href=\"common.scss\">\n</head>\n<body class=\"preview\">\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```preview.js\nimport { Question } from './common/Question.js';\n\nconsole.log('Preview page loaded');\n\nconst form = document.querySelector('form');\n\n// Add sample questions for preview\nconst question1 = new Question('Sample Question 1', 'sample-1', true);\nconst question2 = new Question('Sample Question 2', 'sample-2', true);\n\nform.prepend(question2.root);\nform.prepend(question1.root);\n```"
        },
        {
          "type": "text",
          "text": "Add 'Save' button (class 'save') and 'Preview' button (class 'preview') in 'common/SurveyDesign.js'. Click 'Save' button to save Survey data to 'localStorage.data'. Survey data format is like `{title:'survey title', questions:[{className:'Question', title:'title 1', name:'question1'}, {className:'Question', title:'title2', name:'question2'}]}`. Each type of question's JSON data should contain all properties from constructor params and configs. Click 'Preview' button to save Survey data and open preview page in new window. Save codes to 'common/SurveyDesign.js'. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```javascript
common/SurveyDesign.js
import { Question } from './Question.js';

export class SurveyDesign {
  constructor(formSelector, title) {
    this.formSelector = formSelector;
    this.title = title;
    this.form = document.querySelector(formSelector);
    this.questionCounter = 1;
    this.init();
  }

  init() {
    this.createAddQuestionButton();
    this.createSaveButton();
    this.createPreviewButton();
  }

  createAddQuestionButton() {
    const addQuestionBtn = document.createElement('button');
    addQuestionBtn.textContent = 'Add Question';
    addQuestionBtn.className = 'add-question';
    addQuestionBtn.type = 'button';

    addQuestionBtn.addEventListener('click', () => {
      const randomTitles = ['Question Title', 'Survey Question', 'Form Field', 'Input Question', 'User Query'];
      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;
      const uniqueName = 'question-' + Date.now() + '-' + this.questionCounter;
      
      const question = new Question(randomTitle, uniqueName);
      this.prependQuestion(question);
      
      this.questionCounter++;
    });

    document.body.insertBefore(addQuestionBtn, this.form);
  }

  createSaveButton() {
    const saveBtn = document.createElement('button');
    saveBtn.textContent = 'Save';
    saveBtn.className = 'save';
    saveBtn.type = 'button';

    saveBtn.addEventListener('click', () => {
      this.saveSurveyData();
    });

    document.body.insertBefore(saveBtn, this.form);
  }

  createPreviewButton() {
    const previewBtn = document.createElement('button');
    previewBtn.textContent = 'Preview';
    previewBtn.className = 'preview';
    previewBtn.type = 'button';

    previewBtn.addEventListener('click', () => {
      this.saveSurveyData();
      window.open('preview.html', '_blank');
    });

    document.body.insertBefore(previewBtn, this.form);
  }

  saveSurveyData() {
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

    const surveyData = {
      title: this.title,
      questions: questions
    };

    localStorage.setItem('data', JSON.stringify(surveyData));
  }

  prependQuestion(question) {
    this.form.prepend(question.root);
  }

  appendQuestion(question) {
    this.form.appendChild(question.root);
  }
}
```
# task-5 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/Question.js\nexport class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n    this.root = this.createRoot();\n  }\n\n  createRoot() {\n    const fieldset = document.createElement('fieldset');\n    fieldset.className = 'q';\n    fieldset.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    const configPanel = document.createElement('div');\n    configPanel.className = 'q-config';\n\n    const removeBtn = document.createElement('button');\n    removeBtn.className = 'q-remove';\n    removeBtn.textContent = 'Remove';\n    removeBtn.type = 'button';\n    removeBtn.addEventListener('click', () => {\n      this.root.remove();\n    });\n\n    configPanel.appendChild(removeBtn);\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n    fieldset.appendChild(configPanel);\n\n    return fieldset;\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Question.scss\n.q {\n  margin-bottom: $spacing-md;\n  padding: $spacing-sm;\n  @include border-default;\n  border-radius: $border-radius-md;\n  background-color: color(question-bg);\n}\n\n.q-title {\n  font-weight: bold;\n  font-size: 16px;\n  color: color(text);\n  padding: 0 $spacing-xs;\n}\n\n.q-body {\n  margin-top: $spacing-xs;\n  padding: $spacing-xs;\n}\n\n.q-config {\n  margin-top: $spacing-xs;\n  padding: $spacing-xs;\n  text-align: right;\n\n  .preview & {\n    display: none;\n  }\n}\n\n.q-remove {\n  background-color: color(danger);\n  color: color(white);\n  padding: 5px $spacing-xs;\n  @include border-none;\n  border-radius: $border-radius-sm;\n  cursor: pointer;\n  font-size: 14px;\n  transition: background-color 0.3s ease;\n\n  &:hover {\n    background-color: color(danger-hover);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SurveyDesign.js\nimport { Question } from './Question.js';\n\nexport class SurveyDesign {\n  constructor(formSelector, title) {\n    this.formSelector = formSelector;\n    this.title = title;\n    this.form = document.querySelector(formSelector);\n    this.questionCounter = 1;\n    this.init();\n  }\n\n  init() {\n    this.createAddQuestionButton();\n    this.createSaveButton();\n    this.createPreviewButton();\n  }\n\n  createAddQuestionButton() {\n    const addQuestionBtn = document.createElement('button');\n    addQuestionBtn.textContent = 'Add Question';\n    addQuestionBtn.className = 'add-question';\n    addQuestionBtn.type = 'button';\n\n    addQuestionBtn.addEventListener('click', () => {\n      const randomTitles = ['Question Title', 'Survey Question', 'Form Field', 'Input Question', 'User Query'];\n      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;\n      const uniqueName = 'question-' + Date.now() + '-' + this.questionCounter;\n      \n      const question = new Question(randomTitle, uniqueName);\n      this.prependQuestion(question);\n      \n      this.questionCounter++;\n    });\n\n    document.body.insertBefore(addQuestionBtn, this.form);\n  }\n\n  createSaveButton() {\n    const saveBtn = document.createElement('button');\n    saveBtn.textContent = 'Save';\n    saveBtn.className = 'save';\n    saveBtn.type = 'button';\n\n    saveBtn.addEventListener('click', () => {\n      this.saveSurveyData();\n    });\n\n    document.body.insertBefore(saveBtn, this.form);\n  }\n\n  createPreviewButton() {\n    const previewBtn = document.createElement('button');\n    previewBtn.textContent = 'Preview';\n    previewBtn.className = 'preview';\n    previewBtn.type = 'button';\n\n    previewBtn.addEventListener('click', () => {\n      this.saveSurveyData();\n      window.open('preview.html', '_blank');\n    });\n\n    document.body.insertBefore(previewBtn, this.form);\n  }\n\n  saveSurveyData() {\n    const questions = [];\n    const questionElements = this.form.querySelectorAll('.q');\n    \n    questionElements.forEach(questionElement => {\n      const title = questionElement.querySelector('.q-title').textContent;\n      const name = questionElement.id;\n      \n      questions.push({\n        className: 'Question',\n        title: title,\n        name: name\n      });\n    });\n\n    const surveyData = {\n      title: this.title,\n      questions: questions\n    };\n\n    localStorage.setItem('data', JSON.stringify(surveyData));\n  }\n\n  prependQuestion(question) {\n    this.form.prepend(question.root);\n  }\n\n  appendQuestion(question) {\n    this.form.appendChild(question.root);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SurveyDesign.scss\n.add-question {\n  margin-bottom: $spacing-md;\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$colors: (\n  primary: #007bff,\n  primary-hover: #0056b3,\n  text: #333,\n  background: #f4f4f4,\n  white: white,\n  border: #ddd,\n  question-bg: #fafafa,\n  shadow: rgba(0, 0, 0, 0.1),\n  danger: #dc3545,\n  danger-hover: #c82333\n);\n\n$spacing-xs: 10px;\n$spacing-sm: 15px;\n$spacing-md: 20px;\n$spacing-lg: 30px;\n\n$border-radius-sm: 4px;\n$border-radius-md: 6px;\n$border-radius-lg: 8px;\n\n@mixin border-default {\n  border: 1px solid map-get($colors, border);\n}\n\n@mixin border-none {\n  border: none;\n}\n\n@function color($key) {\n  @return map-get($colors, $key);\n}\n\n@function lighten-color($color, $amount: 10%) {\n  @return lighten($color, $amount);\n}\n\n@function darken-color($color, $amount: 10%) {\n  @return darken($color, $amount);\n}\n```"
        },
        {
          "type": "text",
          "text": "```common.scss\n@import 'common/config.scss';\n@import 'common/Question.scss';\n@import 'common/SurveyDesign.scss';\n\n* {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nbody {\n  font-family: Arial, sans-serif;\n  line-height: 1.6;\n  color: color(text);\n  background-color: color(background);\n  padding: $spacing-md;\n}\n\nform {\n  max-width: 500px;\n  margin: 0 auto;\n  background: color(white);\n  padding: $spacing-lg;\n  border-radius: $border-radius-lg;\n  box-shadow: 0 2px $spacing-xs color(shadow);\n}\n\nbutton {\n  background-color: color(primary);\n  color: color(white);\n  padding: $spacing-xs $spacing-md;\n  @include border-none;\n  border-radius: $border-radius-sm;\n  cursor: pointer;\n  font-size: 16px;\n  transition: background-color 0.3s ease;\n\n  &:hover {\n    background-color: color(primary-hover);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design Page</title>\n    <link rel=\"stylesheet\" href=\"common.scss\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```design.js\nimport { SurveyDesign } from './common/SurveyDesign.js';\n\nconsole.log('Design page loaded');\n\nconst surveyDesign = new SurveyDesign('form', 'Survey Design');\n```"
        },
        {
          "type": "text",
          "text": "```preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview Page</title>\n    <link rel=\"stylesheet\" href=\"common.scss\">\n</head>\n<body class=\"preview\">\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```preview.js\nimport { Question } from './common/Question.js';\n\nconsole.log('Preview page loaded');\n\nconst form = document.querySelector('form');\n\n// Add sample questions for preview\nconst question1 = new Question('Sample Question 1', 'sample-1', true);\nconst question2 = new Question('Sample Question 2', 'sample-2', true);\n\nform.prepend(question2.root);\nform.prepend(question1.root);\n```"
        },
        {
          "type": "text",
          "text": "Class SurveyPreview (file 'common/SurveyPreview.js', used by 'preview.js') constructor params are: formSelector (string), title (string). Method 'prependQuestion(question)' and 'appendQuestion(question)' are used to prepend/append a 'question.root' to the form (got by param 'formSelector'). Create a SurveyPreview instance with data parsed from 'localStorage.data' and all questions should use preview mode in which config panel should be hidden and question can not be editable. Save styles to 'common/SurveyPreview.scss' imported by 'common.scss'. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```javascript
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
    this.loadSurveyData();
  }

  loadSurveyData() {
    const data = localStorage.getItem('data');
    if (data) {
      const surveyData = JSON.parse(data);
      
      if (surveyData.questions) {
        surveyData.questions.forEach(questionData => {
          const question = new Question(questionData.title, questionData.name, true);
          this.appendQuestion(question);
        });
      }
    }
  }

  prependQuestion(question) {
    this.form.prepend(question.root);
  }

  appendQuestion(question) {
    this.form.appendChild(question.root);
  }
}
```

```scss
common/SurveyPreview.scss
// SurveyPreview specific styles can be added here if needed
```

```scss
common.scss
@import 'common/config.scss';
@import 'common/Question.scss';
@import 'common/SurveyDesign.scss';
@import 'common/SurveyPreview.scss';

* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

body {
  font-family: Arial, sans-serif;
  line-height: 1.6;
  color: color(text);
  background-color: color(background);
  padding: $spacing-md;
}

form {
  max-width: 500px;
  margin: 0 auto;
  background: color(white);
  padding: $spacing-lg;
  border-radius: $border-radius-lg;
  box-shadow: 0 2px $spacing-xs color(shadow);
}

button {
  background-color: color(primary);
  color: color(white);
  padding: $spacing-xs $spacing-md;
  @include border-none;
  border-radius: $border-radius-sm;
  cursor: pointer;
  font-size: 16px;
  transition: background-color 0.3s ease;

  &:hover {
    background-color: color(primary-hover);
  }
}
```

```javascript
preview.js
import { SurveyPreview } from './common/SurveyPreview.js';

console.log('Preview page loaded');

const surveyPreview = new SurveyPreview('form', 'Survey Preview');
```
# task-6 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/Question.js\nexport class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n    this.root = this.createRoot();\n  }\n\n  createRoot() {\n    const fieldset = document.createElement('fieldset');\n    fieldset.className = 'q';\n    fieldset.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    const configPanel = document.createElement('div');\n    configPanel.className = 'q-config';\n\n    const removeBtn = document.createElement('button');\n    removeBtn.className = 'q-remove';\n    removeBtn.textContent = 'Remove';\n    removeBtn.type = 'button';\n    removeBtn.addEventListener('click', () => {\n      this.root.remove();\n    });\n\n    configPanel.appendChild(removeBtn);\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n    fieldset.appendChild(configPanel);\n\n    return fieldset;\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Question.scss\n.q {\n  margin-bottom: $spacing-md;\n  padding: $spacing-sm;\n  @include border-default;\n  border-radius: $border-radius-md;\n  background-color: color(question-bg);\n}\n\n.q-title {\n  font-weight: bold;\n  font-size: 16px;\n  color: color(text);\n  padding: 0 $spacing-xs;\n}\n\n.q-body {\n  margin-top: $spacing-xs;\n  padding: $spacing-xs;\n}\n\n.q-config {\n  margin-top: $spacing-xs;\n  padding: $spacing-xs;\n  text-align: right;\n\n  .preview & {\n    display: none;\n  }\n}\n\n.q-remove {\n  background-color: color(danger);\n  color: color(white);\n  padding: 5px $spacing-xs;\n  @include border-none;\n  border-radius: $border-radius-sm;\n  cursor: pointer;\n  font-size: 14px;\n  transition: background-color 0.3s ease;\n\n  &:hover {\n    background-color: color(danger-hover);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SurveyDesign.js\nimport { Question } from './Question.js';\n\nexport class SurveyDesign {\n  constructor(formSelector, title) {\n    this.formSelector = formSelector;\n    this.title = title;\n    this.form = document.querySelector(formSelector);\n    this.questionCounter = 1;\n    this.init();\n  }\n\n  init() {\n    this.createAddQuestionButton();\n    this.createSaveButton();\n    this.createPreviewButton();\n  }\n\n  createAddQuestionButton() {\n    const addQuestionBtn = document.createElement('button');\n    addQuestionBtn.textContent = 'Add Question';\n    addQuestionBtn.className = 'add-question';\n    addQuestionBtn.type = 'button';\n\n    addQuestionBtn.addEventListener('click', () => {\n      const randomTitles = ['Question Title', 'Survey Question', 'Form Field', 'Input Question', 'User Query'];\n      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;\n      const uniqueName = 'question-' + Date.now() + '-' + this.questionCounter;\n      \n      const question = new Question(randomTitle, uniqueName);\n      this.prependQuestion(question);\n      \n      this.questionCounter++;\n    });\n\n    document.body.insertBefore(addQuestionBtn, this.form);\n  }\n\n  createSaveButton() {\n    const saveBtn = document.createElement('button');\n    saveBtn.textContent = 'Save';\n    saveBtn.className = 'save';\n    saveBtn.type = 'button';\n\n    saveBtn.addEventListener('click', () => {\n      this.saveSurveyData();\n    });\n\n    document.body.insertBefore(saveBtn, this.form);\n  }\n\n  createPreviewButton() {\n    const previewBtn = document.createElement('button');\n    previewBtn.textContent = 'Preview';\n    previewBtn.className = 'preview';\n    previewBtn.type = 'button';\n\n    previewBtn.addEventListener('click', () => {\n      this.saveSurveyData();\n      window.open('preview.html', '_blank');\n    });\n\n    document.body.insertBefore(previewBtn, this.form);\n  }\n\n  saveSurveyData() {\n    const questions = [];\n    const questionElements = this.form.querySelectorAll('.q');\n    \n    questionElements.forEach(questionElement => {\n      const title = questionElement.querySelector('.q-title').textContent;\n      const name = questionElement.id;\n      \n      questions.push({\n        className: 'Question',\n        title: title,\n        name: name\n      });\n    });\n\n    const surveyData = {\n      title: this.title,\n      questions: questions\n    };\n\n    localStorage.setItem('data', JSON.stringify(surveyData));\n  }\n\n  prependQuestion(question) {\n    this.form.prepend(question.root);\n  }\n\n  appendQuestion(question) {\n    this.form.appendChild(question.root);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SurveyDesign.scss\n.add-question {\n  margin-bottom: $spacing-md;\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SurveyPreview.js\nimport { Question } from './Question.js';\n\nexport class SurveyPreview {\n  constructor(formSelector, title) {\n    this.formSelector = formSelector;\n    this.title = title;\n    this.form = document.querySelector(formSelector);\n    this.init();\n  }\n\n  init() {\n    this.loadSurveyData();\n  }\n\n  loadSurveyData() {\n    const data = localStorage.getItem('data');\n    if (data) {\n      const surveyData = JSON.parse(data);\n      \n      if (surveyData.questions) {\n        surveyData.questions.forEach(questionData => {\n          const question = new Question(questionData.title, questionData.name, true);\n          this.appendQuestion(question);\n        });\n      }\n    }\n  }\n\n  prependQuestion(question) {\n    this.form.prepend(question.root);\n  }\n\n  appendQuestion(question) {\n    this.form.appendChild(question.root);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SurveyPreview.scss\n// SurveyPreview specific styles can be added here if needed\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$colors: (\n  primary: #007bff,\n  primary-hover: #0056b3,\n  text: #333,\n  background: #f4f4f4,\n  white: white,\n  border: #ddd,\n  question-bg: #fafafa,\n  shadow: rgba(0, 0, 0, 0.1),\n  danger: #dc3545,\n  danger-hover: #c82333\n);\n\n$spacing-xs: 10px;\n$spacing-sm: 15px;\n$spacing-md: 20px;\n$spacing-lg: 30px;\n\n$border-radius-sm: 4px;\n$border-radius-md: 6px;\n$border-radius-lg: 8px;\n\n@mixin border-default {\n  border: 1px solid map-get($colors, border);\n}\n\n@mixin border-none {\n  border: none;\n}\n\n@function color($key) {\n  @return map-get($colors, $key);\n}\n\n@function lighten-color($color, $amount: 10%) {\n  @return lighten($color, $amount);\n}\n\n@function darken-color($color, $amount: 10%) {\n  @return darken($color, $amount);\n}\n```"
        },
        {
          "type": "text",
          "text": "```common.scss\n@import 'common/config.scss';\n@import 'common/Question.scss';\n@import 'common/SurveyDesign.scss';\n@import 'common/SurveyPreview.scss';\n\n* {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nbody {\n  font-family: Arial, sans-serif;\n  line-height: 1.6;\n  color: color(text);\n  background-color: color(background);\n  padding: $spacing-md;\n}\n\nform {\n  max-width: 500px;\n  margin: 0 auto;\n  background: color(white);\n  padding: $spacing-lg;\n  border-radius: $border-radius-lg;\n  box-shadow: 0 2px $spacing-xs color(shadow);\n}\n\nbutton {\n  background-color: color(primary);\n  color: color(white);\n  padding: $spacing-xs $spacing-md;\n  @include border-none;\n  border-radius: $border-radius-sm;\n  cursor: pointer;\n  font-size: 16px;\n  transition: background-color 0.3s ease;\n\n  &:hover {\n    background-color: color(primary-hover);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design Page</title>\n    <link rel=\"stylesheet\" href=\"common.scss\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```design.js\nimport { SurveyDesign } from './common/SurveyDesign.js';\n\nconsole.log('Design page loaded');\n\nconst surveyDesign = new SurveyDesign('form', 'Survey Design');\n```"
        },
        {
          "type": "text",
          "text": "```preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview Page</title>\n    <link rel=\"stylesheet\" href=\"common.scss\">\n</head>\n<body class=\"preview\">\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```preview.js\nimport { SurveyPreview } from './common/SurveyPreview.js';\n\nconsole.log('Preview page loaded');\n\nconst surveyPreview = new SurveyPreview('form', 'Survey Preview');\n```"
        },
        {
          "type": "text",
          "text": "Class SingleSelectionQuestion (file 'common/SingleSelectionQuestion.js') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), options (string array). Use radio as selection control whose value is the options index. Options are rendered in '.q-body'. Add a button (class 'add-single') in 'common/SurveyDesign.js', and click it to create a SingleSelectionQuestion (random title, unique name, 3 random options) whose root is prepended to the form. Click config panel button (class 'add-option') to add an option. In design page each option row (class 'option') in '.q-body', user can click button (class 'remove-option') to remove an option, click option text (class 'option-text') to edit it (contenteditable=true) in place. Save styles to 'common/SingleSelectionQuestion.scss' imported by 'common.scss'. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```common/SingleSelectionQuestion.js
import { Question } from './Question.js';

export class SingleSelectionQuestion extends Question {
  constructor(title, name, preview = false, options = []) {
    super(title, name, preview);
    this.options = options;
    this.initOptions();
  }

  createRoot() {
    const fieldset = document.createElement('fieldset');
    fieldset.className = 'q single-selection-question';
    fieldset.id = this.name;

    const legend = document.createElement('legend');
    legend.className = 'q-title';
    legend.textContent = this.title;
    if (!this.preview) {
      legend.contentEditable = 'true';
    }

    const body = document.createElement('div');
    body.className = 'q-body';

    const configPanel = document.createElement('div');
    configPanel.className = 'q-config';

    if (!this.preview) {
      const addOptionBtn = document.createElement('button');
      addOptionBtn.className = 'add-option';
      addOptionBtn.textContent = 'Add Option';
      addOptionBtn.type = 'button';
      addOptionBtn.addEventListener('click', () => {
        this.addOption('New Option');
      });
      configPanel.appendChild(addOptionBtn);
    }

    const removeBtn = document.createElement('button');
    removeBtn.className = 'q-remove';
    removeBtn.textContent = 'Remove';
    removeBtn.type = 'button';
    removeBtn.addEventListener('click', () => {
      this.root.remove();
    });

    configPanel.appendChild(removeBtn);

    fieldset.appendChild(legend);
    fieldset.appendChild(body);
    fieldset.appendChild(configPanel);

    return fieldset;
  }

  initOptions() {
    const body = this.root.querySelector('.q-body');
    body.innerHTML = '';
    
    this.options.forEach((option, index) => {
      this.renderOption(option, index);
    });
  }

  renderOption(optionText, index) {
    const body = this.root.querySelector('.q-body');
    
    const optionRow = document.createElement('div');
    optionRow.className = 'option';

    const radio = document.createElement('input');
    radio.type = 'radio';
    radio.name = this.name;
    radio.value = index;
    radio.id = `${this.name}-${index}`;

    const label = document.createElement('label');
    label.htmlFor = `${this.name}-${index}`;
    
    const optionTextSpan = document.createElement('span');
    optionTextSpan.className = 'option-text';
    optionTextSpan.textContent = optionText;
    
    if (!this.preview) {
      optionTextSpan.contentEditable = 'true';
      optionTextSpan.addEventListener('input', () => {
        this.options[index] = optionTextSpan.textContent;
      });

      const removeOptionBtn = document.createElement('button');
      removeOptionBtn.className = 'remove-option';
      removeOptionBtn.textContent = '×';
      removeOptionBtn.type = 'button';
      removeOptionBtn.addEventListener('click', () => {
        this.removeOption(index);
      });

      label.appendChild(optionTextSpan);
      optionRow.appendChild(radio);
      optionRow.appendChild(label);
      optionRow.appendChild(removeOptionBtn);
    } else {
      label.appendChild(optionTextSpan);
      optionRow.appendChild(radio);
      optionRow.appendChild(label);
    }

    body.appendChild(optionRow);
  }

  addOption(optionText) {
    this.options.push(optionText);
    this.initOptions();
  }

  removeOption(index) {
    this.options.splice(index, 1);
    this.initOptions();
  }
}
```

```common/SingleSelectionQuestion.scss
.single-selection-question {
  .q-body {
    .option {
      display: flex;
      align-items: center;
      margin-bottom: $spacing-xs;
      padding: 5px 0;

      input[type="radio"] {
        margin-right: $spacing-xs;
      }

      label {
        flex: 1;
        cursor: pointer;
        
        .option-text {
          padding: 2px 4px;
          border-radius: $border-radius-sm;
          
          &[contenteditable="true"] {
            &:hover {
              background-color: lighten-color(color(question-bg), 5%);
            }
            
            &:focus {
              background-color: color(white);
              outline: 1px solid color(primary);
            }
          }
        }
      }

      .remove-option {
        background-color: color(danger);
        color: color(white);
        border: none;
        border-radius: 50%;
        width: 20px;
        height: 20px;
        font-size: 14px;
        font-weight: bold;
        cursor: pointer;
        margin-left: $spacing-xs;
        display: flex;
        align-items: center;
        justify-content: center;
        transition: background-color 0.3s ease;

        &:hover {
          background-color: color(danger-hover);
        }
      }
    }
  }
}
```

```common/SurveyDesign.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';

export class SurveyDesign {
  constructor(formSelector, title) {
    this.formSelector = formSelector;
    this.title = title;
    this.form = document.querySelector(formSelector);
    this.questionCounter = 1;
    this.init();
  }

  init() {
    this.createAddQuestionButton();
    this.createAddSingleButton();
    this.createSaveButton();
    this.createPreviewButton();
  }

  createAddQuestionButton() {
    const addQuestionBtn = document.createElement('button');
    addQuestionBtn.textContent = 'Add Question';
    addQuestionBtn.className = 'add-question';
    addQuestionBtn.type = 'button';

    addQuestionBtn.addEventListener('click', () => {
      const randomTitles = ['Question Title', 'Survey Question', 'Form Field', 'Input Question', 'User Query'];
      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;
      const uniqueName = 'question-' + Date.now() + '-' + this.questionCounter;
      
      const question = new Question(randomTitle, uniqueName);
      this.prependQuestion(question);
      
      this.questionCounter++;
    });

    document.body.insertBefore(addQuestionBtn, this.form);
  }

  createAddSingleButton() {
    const addSingleBtn = document.createElement('button');
    addSingleBtn.textContent = 'Add Single Selection';
    addSingleBtn.className = 'add-single';
    addSingleBtn.type = 'button';

    addSingleBtn.addEventListener('click', () => {
      const randomTitles = ['Choice Question', 'Select One', 'Single Choice', 'Pick Option', 'Choose Answer'];
      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;
      const uniqueName = 'single-' + Date.now() + '-' + this.questionCounter;
      
      const randomOptions = [
        ['Option A', 'Option B', 'Option C'],
        ['Yes', 'No', 'Maybe'],
        ['Good', 'Fair', 'Poor'],
        ['Always', 'Sometimes', 'Never'],
        ['Agree', 'Neutral', 'Disagree']
      ];
      const selectedOptions = randomOptions[Math.floor(Math.random() * randomOptions.length)];
      
      const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, selectedOptions);
      this.prependQuestion(question);
      
      this.questionCounter++;
    });

    document.body.insertBefore(addSingleBtn, this.form);
  }

  createSaveButton() {
    const saveBtn = document.createElement('button');
    saveBtn.textContent = 'Save';
    saveBtn.className = 'save';
    saveBtn.type = 'button';

    saveBtn.addEventListener('click', () => {
      this.saveSurveyData();
    });

    document.body.insertBefore(saveBtn, this.form);
  }

  createPreviewButton() {
    const previewBtn = document.createElement('button');
    previewBtn.textContent = 'Preview';
    previewBtn.className = 'preview';
    previewBtn.type = 'button';

    previewBtn.addEventListener('click', () => {
      this.saveSurveyData();
      window.open('preview.html', '_blank');
    });

    document.body.insertBefore(previewBtn, this.form);
  }

  saveSurveyData() {
    const questions = [];
    const questionElements = this.form.querySelectorAll('.q');
    
    questionElements.forEach(questionElement => {
      const title = questionElement.querySelector('.q-title').textContent;
      const name = questionElement.id;
      
      if (questionElement.classList.contains('single-selection-question')) {
        const options = [];
        const optionTexts = questionElement.querySelectorAll('.option-text');
        optionTexts.forEach(optionText => {
          options.push(optionText.textContent);
        });
        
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

    const surveyData = {
      title: this.title,
      questions: questions
    };

    localStorage.setItem('data', JSON.stringify(surveyData));
  }

  prependQuestion(question) {
    this.form.prepend(question.root);
  }

  appendQuestion(question) {
    this.form.appendChild(question.root);
  }
}
```

```common/SurveyPreview.js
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
    this.loadSurveyData();
  }

  loadSurveyData() {
    const data = localStorage.getItem('data');
    if (data) {
      const surveyData = JSON.parse(data);
      
      if (surveyData.questions) {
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

  prependQuestion(question) {
    this.form.prepend(question.root);
  }

  appendQuestion(question) {
    this.form.appendChild(question.root);
  }
}
```

```common.scss
@import 'common/config.scss';
@import 'common/Question.scss';
@import 'common/SingleSelectionQuestion.scss';
@import 'common/SurveyDesign.scss';
@import 'common/SurveyPreview.scss';

* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

body {
  font-family: Arial, sans-serif;
  line-height: 1.6;
  color: color(text);
  background-color: color(background);
  padding: $spacing-md;
}

form {
  max-width: 500px;
  margin: 0 auto;
  background: color(white);
  padding: $spacing-lg;
  border-radius: $border-radius-lg;
  box-shadow: 0 2px $spacing-xs color(shadow);
}

button {
  background-color: color(primary);
  color: color(white);
  padding: $spacing-xs $spacing-md;
  @include border-none;
  border-radius: $border-radius-sm;
  cursor: pointer;
  font-size: 16px;
  transition: background-color 0.3s ease;

  &:hover {
    background-color: color(primary-hover);
  }
}
```
# task-7 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/Question.js\nexport class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n    this.root = this.createRoot();\n  }\n\n  createRoot() {\n    const fieldset = document.createElement('fieldset');\n    fieldset.className = 'q';\n    fieldset.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    const configPanel = document.createElement('div');\n    configPanel.className = 'q-config';\n\n    const removeBtn = document.createElement('button');\n    removeBtn.className = 'q-remove';\n    removeBtn.textContent = 'Remove';\n    removeBtn.type = 'button';\n    removeBtn.addEventListener('click', () => {\n      this.root.remove();\n    });\n\n    configPanel.appendChild(removeBtn);\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n    fieldset.appendChild(configPanel);\n\n    return fieldset;\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Question.scss\n.q {\n  margin-bottom: $spacing-md;\n  padding: $spacing-sm;\n  @include border-default;\n  border-radius: $border-radius-md;\n  background-color: color(question-bg);\n}\n\n.q-title {\n  font-weight: bold;\n  font-size: 16px;\n  color: color(text);\n  padding: 0 $spacing-xs;\n}\n\n.q-body {\n  margin-top: $spacing-xs;\n  padding: $spacing-xs;\n}\n\n.q-config {\n  margin-top: $spacing-xs;\n  padding: $spacing-xs;\n  text-align: right;\n\n  .preview & {\n    display: none;\n  }\n}\n\n.q-remove {\n  background-color: color(danger);\n  color: color(white);\n  padding: 5px $spacing-xs;\n  @include border-none;\n  border-radius: $border-radius-sm;\n  cursor: pointer;\n  font-size: 14px;\n  transition: background-color 0.3s ease;\n\n  &:hover {\n    background-color: color(danger-hover);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SingleSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n  constructor(title, name, preview = false, options = []) {\n    super(title, name, preview);\n    this.options = options;\n    this.initOptions();\n  }\n\n  createRoot() {\n    const fieldset = document.createElement('fieldset');\n    fieldset.className = 'q single-selection-question';\n    fieldset.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    const configPanel = document.createElement('div');\n    configPanel.className = 'q-config';\n\n    if (!this.preview) {\n      const addOptionBtn = document.createElement('button');\n      addOptionBtn.className = 'add-option';\n      addOptionBtn.textContent = 'Add Option';\n      addOptionBtn.type = 'button';\n      addOptionBtn.addEventListener('click', () => {\n        this.addOption('New Option');\n      });\n      configPanel.appendChild(addOptionBtn);\n    }\n\n    const removeBtn = document.createElement('button');\n    removeBtn.className = 'q-remove';\n    removeBtn.textContent = 'Remove';\n    removeBtn.type = 'button';\n    removeBtn.addEventListener('click', () => {\n      this.root.remove();\n    });\n\n    configPanel.appendChild(removeBtn);\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n    fieldset.appendChild(configPanel);\n\n    return fieldset;\n  }\n\n  initOptions() {\n    const body = this.root.querySelector('.q-body');\n    body.innerHTML = '';\n    \n    this.options.forEach((option, index) => {\n      this.renderOption(option, index);\n    });\n  }\n\n  renderOption(optionText, index) {\n    const body = this.root.querySelector('.q-body');\n    \n    const optionRow = document.createElement('div');\n    optionRow.className = 'option';\n\n    const radio = document.createElement('input');\n    radio.type = 'radio';\n    radio.name = this.name;\n    radio.value = index;\n    radio.id = `${this.name}-${index}`;\n\n    const label = document.createElement('label');\n    label.htmlFor = `${this.name}-${index}`;\n    \n    const optionTextSpan = document.createElement('span');\n    optionTextSpan.className = 'option-text';\n    optionTextSpan.textContent = optionText;\n    \n    if (!this.preview) {\n      optionTextSpan.contentEditable = 'true';\n      optionTextSpan.addEventListener('input', () => {\n        this.options[index] = optionTextSpan.textContent;\n      });\n\n      const removeOptionBtn = document.createElement('button');\n      removeOptionBtn.className = 'remove-option';\n      removeOptionBtn.textContent = '×';\n      removeOptionBtn.type = 'button';\n      removeOptionBtn.addEventListener('click', () => {\n        this.removeOption(index);\n      });\n\n      label.appendChild(optionTextSpan);\n      optionRow.appendChild(radio);\n      optionRow.appendChild(label);\n      optionRow.appendChild(removeOptionBtn);\n    } else {\n      label.appendChild(optionTextSpan);\n      optionRow.appendChild(radio);\n      optionRow.appendChild(label);\n    }\n\n    body.appendChild(optionRow);\n  }\n\n  addOption(optionText) {\n    this.options.push(optionText);\n    this.initOptions();\n  }\n\n  removeOption(index) {\n    this.options.splice(index, 1);\n    this.initOptions();\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SingleSelectionQuestion.scss\n.single-selection-question {\n  .q-body {\n    .option {\n      display: flex;\n      align-items: center;\n      margin-bottom: $spacing-xs;\n      padding: 5px 0;\n\n      input[type=\"radio\"] {\n        margin-right: $spacing-xs;\n      }\n\n      label {\n        flex: 1;\n        cursor: pointer;\n        \n        .option-text {\n          padding: 2px 4px;\n          border-radius: $border-radius-sm;\n          \n          &[contenteditable=\"true\"] {\n            &:hover {\n              background-color: lighten-color(color(question-bg), 5%);\n            }\n            \n            &:focus {\n              background-color: color(white);\n              outline: 1px solid color(primary);\n            }\n          }\n        }\n      }\n\n      .remove-option {\n        background-color: color(danger);\n        color: color(white);\n        border: none;\n        border-radius: 50%;\n        width: 20px;\n        height: 20px;\n        font-size: 14px;\n        font-weight: bold;\n        cursor: pointer;\n        margin-left: $spacing-xs;\n        display: flex;\n        align-items: center;\n        justify-content: center;\n        transition: background-color 0.3s ease;\n\n        &:hover {\n          background-color: color(danger-hover);\n        }\n      }\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SurveyDesign.js\nimport { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\n\nexport class SurveyDesign {\n  constructor(formSelector, title) {\n    this.formSelector = formSelector;\n    this.title = title;\n    this.form = document.querySelector(formSelector);\n    this.questionCounter = 1;\n    this.init();\n  }\n\n  init() {\n    this.createAddQuestionButton();\n    this.createAddSingleButton();\n    this.createSaveButton();\n    this.createPreviewButton();\n  }\n\n  createAddQuestionButton() {\n    const addQuestionBtn = document.createElement('button');\n    addQuestionBtn.textContent = 'Add Question';\n    addQuestionBtn.className = 'add-question';\n    addQuestionBtn.type = 'button';\n\n    addQuestionBtn.addEventListener('click', () => {\n      const randomTitles = ['Question Title', 'Survey Question', 'Form Field', 'Input Question', 'User Query'];\n      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;\n      const uniqueName = 'question-' + Date.now() + '-' + this.questionCounter;\n      \n      const question = new Question(randomTitle, uniqueName);\n      this.prependQuestion(question);\n      \n      this.questionCounter++;\n    });\n\n    document.body.insertBefore(addQuestionBtn, this.form);\n  }\n\n  createAddSingleButton() {\n    const addSingleBtn = document.createElement('button');\n    addSingleBtn.textContent = 'Add Single Selection';\n    addSingleBtn.className = 'add-single';\n    addSingleBtn.type = 'button';\n\n    addSingleBtn.addEventListener('click', () => {\n      const randomTitles = ['Choice Question', 'Select One', 'Single Choice', 'Pick Option', 'Choose Answer'];\n      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;\n      const uniqueName = 'single-' + Date.now() + '-' + this.questionCounter;\n      \n      const randomOptions = [\n        ['Option A', 'Option B', 'Option C'],\n        ['Yes', 'No', 'Maybe'],\n        ['Good', 'Fair', 'Poor'],\n        ['Always', 'Sometimes', 'Never'],\n        ['Agree', 'Neutral', 'Disagree']\n      ];\n      const selectedOptions = randomOptions[Math.floor(Math.random() * randomOptions.length)];\n      \n      const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, selectedOptions);\n      this.prependQuestion(question);\n      \n      this.questionCounter++;\n    });\n\n    document.body.insertBefore(addSingleBtn, this.form);\n  }\n\n  createSaveButton() {\n    const saveBtn = document.createElement('button');\n    saveBtn.textContent = 'Save';\n    saveBtn.className = 'save';\n    saveBtn.type = 'button';\n\n    saveBtn.addEventListener('click', () => {\n      this.saveSurveyData();\n    });\n\n    document.body.insertBefore(saveBtn, this.form);\n  }\n\n  createPreviewButton() {\n    const previewBtn = document.createElement('button');\n    previewBtn.textContent = 'Preview';\n    previewBtn.className = 'preview';\n    previewBtn.type = 'button';\n\n    previewBtn.addEventListener('click', () => {\n      this.saveSurveyData();\n      window.open('preview.html', '_blank');\n    });\n\n    document.body.insertBefore(previewBtn, this.form);\n  }\n\n  saveSurveyData() {\n    const questions = [];\n    const questionElements = this.form.querySelectorAll('.q');\n    \n    questionElements.forEach(questionElement => {\n      const title = questionElement.querySelector('.q-title').textContent;\n      const name = questionElement.id;\n      \n      if (questionElement.classList.contains('single-selection-question')) {\n        const options = [];\n        const optionTexts = questionElement.querySelectorAll('.option-text');\n        optionTexts.forEach(optionText => {\n          options.push(optionText.textContent);\n        });\n        \n        questions.push({\n          className: 'SingleSelectionQuestion',\n          title: title,\n          name: name,\n          options: options\n        });\n      } else {\n        questions.push({\n          className: 'Question',\n          title: title,\n          name: name\n        });\n      }\n    });\n\n    const surveyData = {\n      title: this.title,\n      questions: questions\n    };\n\n    localStorage.setItem('data', JSON.stringify(surveyData));\n  }\n\n  prependQuestion(question) {\n    this.form.prepend(question.root);\n  }\n\n  appendQuestion(question) {\n    this.form.appendChild(question.root);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SurveyDesign.scss\n.add-question {\n  margin-bottom: $spacing-md;\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SurveyPreview.js\nimport { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\n\nexport class SurveyPreview {\n  constructor(formSelector, title) {\n    this.formSelector = formSelector;\n    this.title = title;\n    this.form = document.querySelector(formSelector);\n    this.init();\n  }\n\n  init() {\n    this.loadSurveyData();\n  }\n\n  loadSurveyData() {\n    const data = localStorage.getItem('data');\n    if (data) {\n      const surveyData = JSON.parse(data);\n      \n      if (surveyData.questions) {\n        surveyData.questions.forEach(questionData => {\n          let question;\n          if (questionData.className === 'SingleSelectionQuestion') {\n            question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n          } else {\n            question = new Question(questionData.title, questionData.name, true);\n          }\n          this.appendQuestion(question);\n        });\n      }\n    }\n  }\n\n  prependQuestion(question) {\n    this.form.prepend(question.root);\n  }\n\n  appendQuestion(question) {\n    this.form.appendChild(question.root);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SurveyPreview.scss\n// SurveyPreview specific styles can be added here if needed\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$colors: (\n  primary: #007bff,\n  primary-hover: #0056b3,\n  text: #333,\n  background: #f4f4f4,\n  white: white,\n  border: #ddd,\n  question-bg: #fafafa,\n  shadow: rgba(0, 0, 0, 0.1),\n  danger: #dc3545,\n  danger-hover: #c82333\n);\n\n$spacing-xs: 10px;\n$spacing-sm: 15px;\n$spacing-md: 20px;\n$spacing-lg: 30px;\n\n$border-radius-sm: 4px;\n$border-radius-md: 6px;\n$border-radius-lg: 8px;\n\n@mixin border-default {\n  border: 1px solid map-get($colors, border);\n}\n\n@mixin border-none {\n  border: none;\n}\n\n@function color($key) {\n  @return map-get($colors, $key);\n}\n\n@function lighten-color($color, $amount: 10%) {\n  @return lighten($color, $amount);\n}\n\n@function darken-color($color, $amount: 10%) {\n  @return darken($color, $amount);\n}\n```"
        },
        {
          "type": "text",
          "text": "```common.scss\n@import 'common/config.scss';\n@import 'common/Question.scss';\n@import 'common/SingleSelectionQuestion.scss';\n@import 'common/SurveyDesign.scss';\n@import 'common/SurveyPreview.scss';\n\n* {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nbody {\n  font-family: Arial, sans-serif;\n  line-height: 1.6;\n  color: color(text);\n  background-color: color(background);\n  padding: $spacing-md;\n}\n\nform {\n  max-width: 500px;\n  margin: 0 auto;\n  background: color(white);\n  padding: $spacing-lg;\n  border-radius: $border-radius-lg;\n  box-shadow: 0 2px $spacing-xs color(shadow);\n}\n\nbutton {\n  background-color: color(primary);\n  color: color(white);\n  padding: $spacing-xs $spacing-md;\n  @include border-none;\n  border-radius: $border-radius-sm;\n  cursor: pointer;\n  font-size: 16px;\n  transition: background-color 0.3s ease;\n\n  &:hover {\n    background-color: color(primary-hover);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design Page</title>\n    <link rel=\"stylesheet\" href=\"common.scss\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```design.js\nimport { SurveyDesign } from './common/SurveyDesign.js';\n\nconsole.log('Design page loaded');\n\nconst surveyDesign = new SurveyDesign('form', 'Survey Design');\n```"
        },
        {
          "type": "text",
          "text": "```preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview Page</title>\n    <link rel=\"stylesheet\" href=\"common.scss\">\n</head>\n<body class=\"preview\">\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```preview.js\nimport { SurveyPreview } from './common/SurveyPreview.js';\n\nconsole.log('Preview page loaded');\n\nconst surveyPreview = new SurveyPreview('form', 'Survey Preview');\n```"
        },
        {
          "type": "text",
          "text": "Class MultiSelectionQuestion (file 'common/MultiSelectionQuestion.js', 'common/MultiSelectionQuestion.scss') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), options (string array). Use checkbox as selection control whose value is the options index.  Options are rendered in '.q-body'. Add a button (class 'add-multi') in 'common/SurveyDesign.js', and click it to create a MultiSelectionQuestion (random title, unique name, 3 random options) whose root is prepended to the form. Click config panel button (class 'add-option') to add an option. In design page each option row (class 'option') in '.q-body', user can click button (class 'remove-option') to remove an option, click option text (class 'option-text') to edit it in place. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```javascript
common/MultiSelectionQuestion.js
import { Question } from './Question.js';

export class MultiSelectionQuestion extends Question {
  constructor(title, name, preview = false, options = []) {
    super(title, name, preview);
    this.options = options;
    this.initOptions();
  }

  createRoot() {
    const fieldset = document.createElement('fieldset');
    fieldset.className = 'q multi-selection-question';
    fieldset.id = this.name;

    const legend = document.createElement('legend');
    legend.className = 'q-title';
    legend.textContent = this.title;
    if (!this.preview) {
      legend.contentEditable = 'true';
    }

    const body = document.createElement('div');
    body.className = 'q-body';

    const configPanel = document.createElement('div');
    configPanel.className = 'q-config';

    if (!this.preview) {
      const addOptionBtn = document.createElement('button');
      addOptionBtn.className = 'add-option';
      addOptionBtn.textContent = 'Add Option';
      addOptionBtn.type = 'button';
      addOptionBtn.addEventListener('click', () => {
        this.addOption('New Option');
      });
      configPanel.appendChild(addOptionBtn);
    }

    const removeBtn = document.createElement('button');
    removeBtn.className = 'q-remove';
    removeBtn.textContent = 'Remove';
    removeBtn.type = 'button';
    removeBtn.addEventListener('click', () => {
      this.root.remove();
    });

    configPanel.appendChild(removeBtn);

    fieldset.appendChild(legend);
    fieldset.appendChild(body);
    fieldset.appendChild(configPanel);

    return fieldset;
  }

  initOptions() {
    const body = this.root.querySelector('.q-body');
    body.innerHTML = '';
    
    this.options.forEach((option, index) => {
      this.renderOption(option, index);
    });
  }

  renderOption(optionText, index) {
    const body = this.root.querySelector('.q-body');
    
    const optionRow = document.createElement('div');
    optionRow.className = 'option';

    const checkbox = document.createElement('input');
    checkbox.type = 'checkbox';
    checkbox.name = this.name;
    checkbox.value = index;
    checkbox.id = `${this.name}-${index}`;

    const label = document.createElement('label');
    label.htmlFor = `${this.name}-${index}`;
    
    const optionTextSpan = document.createElement('span');
    optionTextSpan.className = 'option-text';
    optionTextSpan.textContent = optionText;
    
    if (!this.preview) {
      optionTextSpan.contentEditable = 'true';
      optionTextSpan.addEventListener('input', () => {
        this.options[index] = optionTextSpan.textContent;
      });

      const removeOptionBtn = document.createElement('button');
      removeOptionBtn.className = 'remove-option';
      removeOptionBtn.textContent = '×';
      removeOptionBtn.type = 'button';
      removeOptionBtn.addEventListener('click', () => {
        this.removeOption(index);
      });

      label.appendChild(optionTextSpan);
      optionRow.appendChild(checkbox);
      optionRow.appendChild(label);
      optionRow.appendChild(removeOptionBtn);
    } else {
      label.appendChild(optionTextSpan);
      optionRow.appendChild(checkbox);
      optionRow.appendChild(label);
    }

    body.appendChild(optionRow);
  }

  addOption(optionText) {
    this.options.push(optionText);
    this.initOptions();
  }

  removeOption(index) {
    this.options.splice(index, 1);
    this.initOptions();
  }
}
```

```scss
common/MultiSelectionQuestion.scss
.multi-selection-question {
  .q-body {
    .option {
      display: flex;
      align-items: center;
      margin-bottom: $spacing-xs;
      padding: 5px 0;

      input[type="checkbox"] {
        margin-right: $spacing-xs;
      }

      label {
        flex: 1;
        cursor: pointer;
        
        .option-text {
          padding: 2px 4px;
          border-radius: $border-radius-sm;
          
          &[contenteditable="true"] {
            &:hover {
              background-color: lighten-color(color(question-bg), 5%);
            }
            
            &:focus {
              background-color: color(white);
              outline: 1px solid color(primary);
            }
          }
        }
      }

      .remove-option {
        background-color: color(danger);
        color: color(white);
        border: none;
        border-radius: 50%;
        width: 20px;
        height: 20px;
        font-size: 14px;
        font-weight: bold;
        cursor: pointer;
        margin-left: $spacing-xs;
        display: flex;
        align-items: center;
        justify-content: center;
        transition: background-color 0.3s ease;

        &:hover {
          background-color: color(danger-hover);
        }
      }
    }
  }
}
```

```javascript
common/SurveyDesign.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';

export class SurveyDesign {
  constructor(formSelector, title) {
    this.formSelector = formSelector;
    this.title = title;
    this.form = document.querySelector(formSelector);
    this.questionCounter = 1;
    this.init();
  }

  init() {
    this.createAddQuestionButton();
    this.createAddSingleButton();
    this.createAddMultiButton();
    this.createSaveButton();
    this.createPreviewButton();
  }

  createAddQuestionButton() {
    const addQuestionBtn = document.createElement('button');
    addQuestionBtn.textContent = 'Add Question';
    addQuestionBtn.className = 'add-question';
    addQuestionBtn.type = 'button';

    addQuestionBtn.addEventListener('click', () => {
      const randomTitles = ['Question Title', 'Survey Question', 'Form Field', 'Input Question', 'User Query'];
      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;
      const uniqueName = 'question-' + Date.now() + '-' + this.questionCounter;
      
      const question = new Question(randomTitle, uniqueName);
      this.prependQuestion(question);
      
      this.questionCounter++;
    });

    document.body.insertBefore(addQuestionBtn, this.form);
  }

  createAddSingleButton() {
    const addSingleBtn = document.createElement('button');
    addSingleBtn.textContent = 'Add Single Selection';
    addSingleBtn.className = 'add-single';
    addSingleBtn.type = 'button';

    addSingleBtn.addEventListener('click', () => {
      const randomTitles = ['Choice Question', 'Select One', 'Single Choice', 'Pick Option', 'Choose Answer'];
      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;
      const uniqueName = 'single-' + Date.now() + '-' + this.questionCounter;
      
      const randomOptions = [
        ['Option A', 'Option B', 'Option C'],
        ['Yes', 'No', 'Maybe'],
        ['Good', 'Fair', 'Poor'],
        ['Always', 'Sometimes', 'Never'],
        ['Agree', 'Neutral', 'Disagree']
      ];
      const selectedOptions = randomOptions[Math.floor(Math.random() * randomOptions.length)];
      
      const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, selectedOptions);
      this.prependQuestion(question);
      
      this.questionCounter++;
    });

    document.body.insertBefore(addSingleBtn, this.form);
  }

  createAddMultiButton() {
    const addMultiBtn = document.createElement('button');
    addMultiBtn.textContent = 'Add Multi Selection';
    addMultiBtn.className = 'add-multi';
    addMultiBtn.type = 'button';

    addMultiBtn.addEventListener('click', () => {
      const randomTitles = ['Multiple Choice', 'Select All', 'Multi Choice', 'Check Options', 'Choose Multiple'];
      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;
      const uniqueName = 'multi-' + Date.now() + '-' + this.questionCounter;
      
      const randomOptions = [
        ['Option A', 'Option B', 'Option C'],
        ['Red', 'Blue', 'Green'],
        ['Small', 'Medium', 'Large'],
        ['Monday', 'Tuesday', 'Wednesday'],
        ['Basic', 'Standard', 'Premium']
      ];
      const selectedOptions = randomOptions[Math.floor(Math.random() * randomOptions.length)];
      
      const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, selectedOptions);
      this.prependQuestion(question);
      
      this.questionCounter++;
    });

    document.body.insertBefore(addMultiBtn, this.form);
  }

  createSaveButton() {
    const saveBtn = document.createElement('button');
    saveBtn.textContent = 'Save';
    saveBtn.className = 'save';
    saveBtn.type = 'button';

    saveBtn.addEventListener('click', () => {
      this.saveSurveyData();
    });

    document.body.insertBefore(saveBtn, this.form);
  }

  createPreviewButton() {
    const previewBtn = document.createElement('button');
    previewBtn.textContent = 'Preview';
    previewBtn.className = 'preview';
    previewBtn.type = 'button';

    previewBtn.addEventListener('click', () => {
      this.saveSurveyData();
      window.open('preview.html', '_blank');
    });

    document.body.insertBefore(previewBtn, this.form);
  }

  saveSurveyData() {
    const questions = [];
    const questionElements = this.form.querySelectorAll('.q');
    
    questionElements.forEach(questionElement => {
      const title = questionElement.querySelector('.q-title').textContent;
      const name = questionElement.id;
      
      if (questionElement.classList.contains('single-selection-question')) {
        const options = [];
        const optionTexts = questionElement.querySelectorAll('.option-text');
        optionTexts.forEach(optionText => {
          options.push(optionText.textContent);
        });
        
        questions.push({
          className: 'SingleSelectionQuestion',
          title: title,
          name: name,
          options: options
        });
      } else if (questionElement.classList.contains('multi-selection-question')) {
        const options = [];
        const optionTexts = questionElement.querySelectorAll('.option-text');
        optionTexts.forEach(optionText => {
          options.push(optionText.textContent);
        });
        
        questions.push({
          className: 'MultiSelectionQuestion',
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

    const surveyData = {
      title: this.title,
      questions: questions
    };

    localStorage.setItem('data', JSON.stringify(surveyData));
  }

  prependQuestion(question) {
    this.form.prepend(question.root);
  }

  appendQuestion(question) {
    this.form.appendChild(question.root);
  }
}
```

```javascript
common/SurveyPreview.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';

export class SurveyPreview {
  constructor(formSelector, title) {
    this.formSelector = formSelector;
    this.title = title;
    this.form = document.querySelector(formSelector);
    this.init();
  }

  init() {
    this.loadSurveyData();
  }

  loadSurveyData() {
    const data = localStorage.getItem('data');
    if (data) {
      const surveyData = JSON.parse(data);
      
      if (surveyData.questions) {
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

  prependQuestion(question) {
    this.form.prepend(question.root);
  }

  appendQuestion(question) {
    this.form.appendChild(question.root);
  }
}
```

```scss
common.scss
@import 'common/config.scss';
@import 'common/Question.scss';
@import 'common/SingleSelectionQuestion.scss';
@import 'common/MultiSelectionQuestion.scss';
@import 'common/SurveyDesign.scss';
@import 'common/SurveyPreview.scss';

* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

body {
  font-family: Arial, sans-serif;
  line-height: 1.6;
  color: color(text);
  background-color: color(background);
  padding: $spacing-md;
}

form {
  max-width: 500px;
  margin: 0 auto;
  background: color(white);
  padding: $spacing-lg;
  border-radius: $border-radius-lg;
  box-shadow: 0 2px $spacing-xs color(shadow);
}

button {
  background-color: color(primary);
  color: color(white);
  padding: $spacing-xs $spacing-md;
  @include border-none;
  border-radius: $border-radius-sm;
  cursor: pointer;
  font-size: 16px;
  transition: background-color 0.3s ease;

  &:hover {
    background-color: color(primary-hover);
  }
}
```
# task-8 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/MultiSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n  constructor(title, name, preview = false, options = []) {\n    super(title, name, preview);\n    this.options = options;\n    this.initOptions();\n  }\n\n  createRoot() {\n    const fieldset = document.createElement('fieldset');\n    fieldset.className = 'q multi-selection-question';\n    fieldset.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    const configPanel = document.createElement('div');\n    configPanel.className = 'q-config';\n\n    if (!this.preview) {\n      const addOptionBtn = document.createElement('button');\n      addOptionBtn.className = 'add-option';\n      addOptionBtn.textContent = 'Add Option';\n      addOptionBtn.type = 'button';\n      addOptionBtn.addEventListener('click', () => {\n        this.addOption('New Option');\n      });\n      configPanel.appendChild(addOptionBtn);\n    }\n\n    const removeBtn = document.createElement('button');\n    removeBtn.className = 'q-remove';\n    removeBtn.textContent = 'Remove';\n    removeBtn.type = 'button';\n    removeBtn.addEventListener('click', () => {\n      this.root.remove();\n    });\n\n    configPanel.appendChild(removeBtn);\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n    fieldset.appendChild(configPanel);\n\n    return fieldset;\n  }\n\n  initOptions() {\n    const body = this.root.querySelector('.q-body');\n    body.innerHTML = '';\n    \n    this.options.forEach((option, index) => {\n      this.renderOption(option, index);\n    });\n  }\n\n  renderOption(optionText, index) {\n    const body = this.root.querySelector('.q-body');\n    \n    const optionRow = document.createElement('div');\n    optionRow.className = 'option';\n\n    const checkbox = document.createElement('input');\n    checkbox.type = 'checkbox';\n    checkbox.name = this.name;\n    checkbox.value = index;\n    checkbox.id = `${this.name}-${index}`;\n\n    const label = document.createElement('label');\n    label.htmlFor = `${this.name}-${index}`;\n    \n    const optionTextSpan = document.createElement('span');\n    optionTextSpan.className = 'option-text';\n    optionTextSpan.textContent = optionText;\n    \n    if (!this.preview) {\n      optionTextSpan.contentEditable = 'true';\n      optionTextSpan.addEventListener('input', () => {\n        this.options[index] = optionTextSpan.textContent;\n      });\n\n      const removeOptionBtn = document.createElement('button');\n      removeOptionBtn.className = 'remove-option';\n      removeOptionBtn.textContent = '×';\n      removeOptionBtn.type = 'button';\n      removeOptionBtn.addEventListener('click', () => {\n        this.removeOption(index);\n      });\n\n      label.appendChild(optionTextSpan);\n      optionRow.appendChild(checkbox);\n      optionRow.appendChild(label);\n      optionRow.appendChild(removeOptionBtn);\n    } else {\n      label.appendChild(optionTextSpan);\n      optionRow.appendChild(checkbox);\n      optionRow.appendChild(label);\n    }\n\n    body.appendChild(optionRow);\n  }\n\n  addOption(optionText) {\n    this.options.push(optionText);\n    this.initOptions();\n  }\n\n  removeOption(index) {\n    this.options.splice(index, 1);\n    this.initOptions();\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/MultiSelectionQuestion.scss\n.multi-selection-question {\n  .q-body {\n    .option {\n      display: flex;\n      align-items: center;\n      margin-bottom: $spacing-xs;\n      padding: 5px 0;\n\n      input[type=\"checkbox\"] {\n        margin-right: $spacing-xs;\n      }\n\n      label {\n        flex: 1;\n        cursor: pointer;\n        \n        .option-text {\n          padding: 2px 4px;\n          border-radius: $border-radius-sm;\n          \n          &[contenteditable=\"true\"] {\n            &:hover {\n              background-color: lighten-color(color(question-bg), 5%);\n            }\n            \n            &:focus {\n              background-color: color(white);\n              outline: 1px solid color(primary);\n            }\n          }\n        }\n      }\n\n      .remove-option {\n        background-color: color(danger);\n        color: color(white);\n        border: none;\n        border-radius: 50%;\n        width: 20px;\n        height: 20px;\n        font-size: 14px;\n        font-weight: bold;\n        cursor: pointer;\n        margin-left: $spacing-xs;\n        display: flex;\n        align-items: center;\n        justify-content: center;\n        transition: background-color 0.3s ease;\n\n        &:hover {\n          background-color: color(danger-hover);\n        }\n      }\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Question.js\nexport class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n    this.root = this.createRoot();\n  }\n\n  createRoot() {\n    const fieldset = document.createElement('fieldset');\n    fieldset.className = 'q';\n    fieldset.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    const configPanel = document.createElement('div');\n    configPanel.className = 'q-config';\n\n    const removeBtn = document.createElement('button');\n    removeBtn.className = 'q-remove';\n    removeBtn.textContent = 'Remove';\n    removeBtn.type = 'button';\n    removeBtn.addEventListener('click', () => {\n      this.root.remove();\n    });\n\n    configPanel.appendChild(removeBtn);\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n    fieldset.appendChild(configPanel);\n\n    return fieldset;\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Question.scss\n.q {\n  margin-bottom: $spacing-md;\n  padding: $spacing-sm;\n  @include border-default;\n  border-radius: $border-radius-md;\n  background-color: color(question-bg);\n}\n\n.q-title {\n  font-weight: bold;\n  font-size: 16px;\n  color: color(text);\n  padding: 0 $spacing-xs;\n}\n\n.q-body {\n  margin-top: $spacing-xs;\n  padding: $spacing-xs;\n}\n\n.q-config {\n  margin-top: $spacing-xs;\n  padding: $spacing-xs;\n  text-align: right;\n\n  .preview & {\n    display: none;\n  }\n}\n\n.q-remove {\n  background-color: color(danger);\n  color: color(white);\n  padding: 5px $spacing-xs;\n  @include border-none;\n  border-radius: $border-radius-sm;\n  cursor: pointer;\n  font-size: 14px;\n  transition: background-color 0.3s ease;\n\n  &:hover {\n    background-color: color(danger-hover);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SingleSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n  constructor(title, name, preview = false, options = []) {\n    super(title, name, preview);\n    this.options = options;\n    this.initOptions();\n  }\n\n  createRoot() {\n    const fieldset = document.createElement('fieldset');\n    fieldset.className = 'q single-selection-question';\n    fieldset.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    const configPanel = document.createElement('div');\n    configPanel.className = 'q-config';\n\n    if (!this.preview) {\n      const addOptionBtn = document.createElement('button');\n      addOptionBtn.className = 'add-option';\n      addOptionBtn.textContent = 'Add Option';\n      addOptionBtn.type = 'button';\n      addOptionBtn.addEventListener('click', () => {\n        this.addOption('New Option');\n      });\n      configPanel.appendChild(addOptionBtn);\n    }\n\n    const removeBtn = document.createElement('button');\n    removeBtn.className = 'q-remove';\n    removeBtn.textContent = 'Remove';\n    removeBtn.type = 'button';\n    removeBtn.addEventListener('click', () => {\n      this.root.remove();\n    });\n\n    configPanel.appendChild(removeBtn);\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n    fieldset.appendChild(configPanel);\n\n    return fieldset;\n  }\n\n  initOptions() {\n    const body = this.root.querySelector('.q-body');\n    body.innerHTML = '';\n    \n    this.options.forEach((option, index) => {\n      this.renderOption(option, index);\n    });\n  }\n\n  renderOption(optionText, index) {\n    const body = this.root.querySelector('.q-body');\n    \n    const optionRow = document.createElement('div');\n    optionRow.className = 'option';\n\n    const radio = document.createElement('input');\n    radio.type = 'radio';\n    radio.name = this.name;\n    radio.value = index;\n    radio.id = `${this.name}-${index}`;\n\n    const label = document.createElement('label');\n    label.htmlFor = `${this.name}-${index}`;\n    \n    const optionTextSpan = document.createElement('span');\n    optionTextSpan.className = 'option-text';\n    optionTextSpan.textContent = optionText;\n    \n    if (!this.preview) {\n      optionTextSpan.contentEditable = 'true';\n      optionTextSpan.addEventListener('input', () => {\n        this.options[index] = optionTextSpan.textContent;\n      });\n\n      const removeOptionBtn = document.createElement('button');\n      removeOptionBtn.className = 'remove-option';\n      removeOptionBtn.textContent = '×';\n      removeOptionBtn.type = 'button';\n      removeOptionBtn.addEventListener('click', () => {\n        this.removeOption(index);\n      });\n\n      label.appendChild(optionTextSpan);\n      optionRow.appendChild(radio);\n      optionRow.appendChild(label);\n      optionRow.appendChild(removeOptionBtn);\n    } else {\n      label.appendChild(optionTextSpan);\n      optionRow.appendChild(radio);\n      optionRow.appendChild(label);\n    }\n\n    body.appendChild(optionRow);\n  }\n\n  addOption(optionText) {\n    this.options.push(optionText);\n    this.initOptions();\n  }\n\n  removeOption(index) {\n    this.options.splice(index, 1);\n    this.initOptions();\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SingleSelectionQuestion.scss\n.single-selection-question {\n  .q-body {\n    .option {\n      display: flex;\n      align-items: center;\n      margin-bottom: $spacing-xs;\n      padding: 5px 0;\n\n      input[type=\"radio\"] {\n        margin-right: $spacing-xs;\n      }\n\n      label {\n        flex: 1;\n        cursor: pointer;\n        \n        .option-text {\n          padding: 2px 4px;\n          border-radius: $border-radius-sm;\n          \n          &[contenteditable=\"true\"] {\n            &:hover {\n              background-color: lighten-color(color(question-bg), 5%);\n            }\n            \n            &:focus {\n              background-color: color(white);\n              outline: 1px solid color(primary);\n            }\n          }\n        }\n      }\n\n      .remove-option {\n        background-color: color(danger);\n        color: color(white);\n        border: none;\n        border-radius: 50%;\n        width: 20px;\n        height: 20px;\n        font-size: 14px;\n        font-weight: bold;\n        cursor: pointer;\n        margin-left: $spacing-xs;\n        display: flex;\n        align-items: center;\n        justify-content: center;\n        transition: background-color 0.3s ease;\n\n        &:hover {\n          background-color: color(danger-hover);\n        }\n      }\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SurveyDesign.js\nimport { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\n\nexport class SurveyDesign {\n  constructor(formSelector, title) {\n    this.formSelector = formSelector;\n    this.title = title;\n    this.form = document.querySelector(formSelector);\n    this.questionCounter = 1;\n    this.init();\n  }\n\n  init() {\n    this.createAddQuestionButton();\n    this.createAddSingleButton();\n    this.createAddMultiButton();\n    this.createSaveButton();\n    this.createPreviewButton();\n  }\n\n  createAddQuestionButton() {\n    const addQuestionBtn = document.createElement('button');\n    addQuestionBtn.textContent = 'Add Question';\n    addQuestionBtn.className = 'add-question';\n    addQuestionBtn.type = 'button';\n\n    addQuestionBtn.addEventListener('click', () => {\n      const randomTitles = ['Question Title', 'Survey Question', 'Form Field', 'Input Question', 'User Query'];\n      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;\n      const uniqueName = 'question-' + Date.now() + '-' + this.questionCounter;\n      \n      const question = new Question(randomTitle, uniqueName);\n      this.prependQuestion(question);\n      \n      this.questionCounter++;\n    });\n\n    document.body.insertBefore(addQuestionBtn, this.form);\n  }\n\n  createAddSingleButton() {\n    const addSingleBtn = document.createElement('button');\n    addSingleBtn.textContent = 'Add Single Selection';\n    addSingleBtn.className = 'add-single';\n    addSingleBtn.type = 'button';\n\n    addSingleBtn.addEventListener('click', () => {\n      const randomTitles = ['Choice Question', 'Select One', 'Single Choice', 'Pick Option', 'Choose Answer'];\n      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;\n      const uniqueName = 'single-' + Date.now() + '-' + this.questionCounter;\n      \n      const randomOptions = [\n        ['Option A', 'Option B', 'Option C'],\n        ['Yes', 'No', 'Maybe'],\n        ['Good', 'Fair', 'Poor'],\n        ['Always', 'Sometimes', 'Never'],\n        ['Agree', 'Neutral', 'Disagree']\n      ];\n      const selectedOptions = randomOptions[Math.floor(Math.random() * randomOptions.length)];\n      \n      const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, selectedOptions);\n      this.prependQuestion(question);\n      \n      this.questionCounter++;\n    });\n\n    document.body.insertBefore(addSingleBtn, this.form);\n  }\n\n  createAddMultiButton() {\n    const addMultiBtn = document.createElement('button');\n    addMultiBtn.textContent = 'Add Multi Selection';\n    addMultiBtn.className = 'add-multi';\n    addMultiBtn.type = 'button';\n\n    addMultiBtn.addEventListener('click', () => {\n      const randomTitles = ['Multiple Choice', 'Select All', 'Multi Choice', 'Check Options', 'Choose Multiple'];\n      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;\n      const uniqueName = 'multi-' + Date.now() + '-' + this.questionCounter;\n      \n      const randomOptions = [\n        ['Option A', 'Option B', 'Option C'],\n        ['Red', 'Blue', 'Green'],\n        ['Small', 'Medium', 'Large'],\n        ['Monday', 'Tuesday', 'Wednesday'],\n        ['Basic', 'Standard', 'Premium']\n      ];\n      const selectedOptions = randomOptions[Math.floor(Math.random() * randomOptions.length)];\n      \n      const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, selectedOptions);\n      this.prependQuestion(question);\n      \n      this.questionCounter++;\n    });\n\n    document.body.insertBefore(addMultiBtn, this.form);\n  }\n\n  createSaveButton() {\n    const saveBtn = document.createElement('button');\n    saveBtn.textContent = 'Save';\n    saveBtn.className = 'save';\n    saveBtn.type = 'button';\n\n    saveBtn.addEventListener('click', () => {\n      this.saveSurveyData();\n    });\n\n    document.body.insertBefore(saveBtn, this.form);\n  }\n\n  createPreviewButton() {\n    const previewBtn = document.createElement('button');\n    previewBtn.textContent = 'Preview';\n    previewBtn.className = 'preview';\n    previewBtn.type = 'button';\n\n    previewBtn.addEventListener('click', () => {\n      this.saveSurveyData();\n      window.open('preview.html', '_blank');\n    });\n\n    document.body.insertBefore(previewBtn, this.form);\n  }\n\n  saveSurveyData() {\n    const questions = [];\n    const questionElements = this.form.querySelectorAll('.q');\n    \n    questionElements.forEach(questionElement => {\n      const title = questionElement.querySelector('.q-title').textContent;\n      const name = questionElement.id;\n      \n      if (questionElement.classList.contains('single-selection-question')) {\n        const options = [];\n        const optionTexts = questionElement.querySelectorAll('.option-text');\n        optionTexts.forEach(optionText => {\n          options.push(optionText.textContent);\n        });\n        \n        questions.push({\n          className: 'SingleSelectionQuestion',\n          title: title,\n          name: name,\n          options: options\n        });\n      } else if (questionElement.classList.contains('multi-selection-question')) {\n        const options = [];\n        const optionTexts = questionElement.querySelectorAll('.option-text');\n        optionTexts.forEach(optionText => {\n          options.push(optionText.textContent);\n        });\n        \n        questions.push({\n          className: 'MultiSelectionQuestion',\n          title: title,\n          name: name,\n          options: options\n        });\n      } else {\n        questions.push({\n          className: 'Question',\n          title: title,\n          name: name\n        });\n      }\n    });\n\n    const surveyData = {\n      title: this.title,\n      questions: questions\n    };\n\n    localStorage.setItem('data', JSON.stringify(surveyData));\n  }\n\n  prependQuestion(question) {\n    this.form.prepend(question.root);\n  }\n\n  appendQuestion(question) {\n    this.form.appendChild(question.root);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SurveyDesign.scss\n.add-question {\n  margin-bottom: $spacing-md;\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SurveyPreview.js\nimport { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\n\nexport class SurveyPreview {\n  constructor(formSelector, title) {\n    this.formSelector = formSelector;\n    this.title = title;\n    this.form = document.querySelector(formSelector);\n    this.init();\n  }\n\n  init() {\n    this.loadSurveyData();\n  }\n\n  loadSurveyData() {\n    const data = localStorage.getItem('data');\n    if (data) {\n      const surveyData = JSON.parse(data);\n      \n      if (surveyData.questions) {\n        surveyData.questions.forEach(questionData => {\n          let question;\n          if (questionData.className === 'SingleSelectionQuestion') {\n            question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n          } else if (questionData.className === 'MultiSelectionQuestion') {\n            question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n          } else {\n            question = new Question(questionData.title, questionData.name, true);\n          }\n          this.appendQuestion(question);\n        });\n      }\n    }\n  }\n\n  prependQuestion(question) {\n    this.form.prepend(question.root);\n  }\n\n  appendQuestion(question) {\n    this.form.appendChild(question.root);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SurveyPreview.scss\n// SurveyPreview specific styles can be added here if needed\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$colors: (\n  primary: #007bff,\n  primary-hover: #0056b3,\n  text: #333,\n  background: #f4f4f4,\n  white: white,\n  border: #ddd,\n  question-bg: #fafafa,\n  shadow: rgba(0, 0, 0, 0.1),\n  danger: #dc3545,\n  danger-hover: #c82333\n);\n\n$spacing-xs: 10px;\n$spacing-sm: 15px;\n$spacing-md: 20px;\n$spacing-lg: 30px;\n\n$border-radius-sm: 4px;\n$border-radius-md: 6px;\n$border-radius-lg: 8px;\n\n@mixin border-default {\n  border: 1px solid map-get($colors, border);\n}\n\n@mixin border-none {\n  border: none;\n}\n\n@function color($key) {\n  @return map-get($colors, $key);\n}\n\n@function lighten-color($color, $amount: 10%) {\n  @return lighten($color, $amount);\n}\n\n@function darken-color($color, $amount: 10%) {\n  @return darken($color, $amount);\n}\n```"
        },
        {
          "type": "text",
          "text": "```common.scss\n@import 'common/config.scss';\n@import 'common/Question.scss';\n@import 'common/SingleSelectionQuestion.scss';\n@import 'common/MultiSelectionQuestion.scss';\n@import 'common/SurveyDesign.scss';\n@import 'common/SurveyPreview.scss';\n\n* {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nbody {\n  font-family: Arial, sans-serif;\n  line-height: 1.6;\n  color: color(text);\n  background-color: color(background);\n  padding: $spacing-md;\n}\n\nform {\n  max-width: 500px;\n  margin: 0 auto;\n  background: color(white);\n  padding: $spacing-lg;\n  border-radius: $border-radius-lg;\n  box-shadow: 0 2px $spacing-xs color(shadow);\n}\n\nbutton {\n  background-color: color(primary);\n  color: color(white);\n  padding: $spacing-xs $spacing-md;\n  @include border-none;\n  border-radius: $border-radius-sm;\n  cursor: pointer;\n  font-size: 16px;\n  transition: background-color 0.3s ease;\n\n  &:hover {\n    background-color: color(primary-hover);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design Page</title>\n    <link rel=\"stylesheet\" href=\"common.scss\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```design.js\nimport { SurveyDesign } from './common/SurveyDesign.js';\n\nconsole.log('Design page loaded');\n\nconst surveyDesign = new SurveyDesign('form', 'Survey Design');\n```"
        },
        {
          "type": "text",
          "text": "```preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview Page</title>\n    <link rel=\"stylesheet\" href=\"common.scss\">\n</head>\n<body class=\"preview\">\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```preview.js\nimport { SurveyPreview } from './common/SurveyPreview.js';\n\nconsole.log('Preview page loaded');\n\nconst surveyPreview = new SurveyPreview('form', 'Survey Preview');\n```"
        },
        {
          "type": "text",
          "text": "Class OpenQuestion (file 'common/OpenQuestion.js', 'common/OpenQuestion.scss') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), isMultilines (boolean). When isMultilines is false question value does not contain any line break character. Add a button (class 'add-open') in 'common/SurveyDesign.js', and click it to create an OpenQuestion (random title, unique name) whose root is prepended to the form. Add a checkbox (class 'q-multilines') associated with 'OpenQuestion.isMultilines' to the config panel. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I only want the returned results to contain code, without any explanations."
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```javascript
common/OpenQuestion.js
import { Question } from './Question.js';

export class OpenQuestion extends Question {
  constructor(title, name, preview = false, isMultilines = false) {
    super(title, name, preview);
    this.isMultilines = isMultilines;
    this.initInput();
  }

  createRoot() {
    const fieldset = document.createElement('fieldset');
    fieldset.className = 'q open-question';
    fieldset.id = this.name;

    const legend = document.createElement('legend');
    legend.className = 'q-title';
    legend.textContent = this.title;
    if (!this.preview) {
      legend.contentEditable = 'true';
    }

    const body = document.createElement('div');
    body.className = 'q-body';

    const configPanel = document.createElement('div');
    configPanel.className = 'q-config';

    if (!this.preview) {
      const checkboxWrapper = document.createElement('div');
      checkboxWrapper.className = 'checkbox-wrapper';

      const checkbox = document.createElement('input');
      checkbox.type = 'checkbox';
      checkbox.className = 'q-multilines';
      checkbox.id = `${this.name}-multilines`;
      checkbox.checked = this.isMultilines;
      checkbox.addEventListener('change', () => {
        this.isMultilines = checkbox.checked;
        this.initInput();
      });

      const checkboxLabel = document.createElement('label');
      checkboxLabel.htmlFor = `${this.name}-multilines`;
      checkboxLabel.textContent = 'Multilines';

      checkboxWrapper.appendChild(checkbox);
      checkboxWrapper.appendChild(checkboxLabel);
      configPanel.appendChild(checkboxWrapper);
    }

    const removeBtn = document.createElement('button');
    removeBtn.className = 'q-remove';
    removeBtn.textContent = 'Remove';
    removeBtn.type = 'button';
    removeBtn.addEventListener('click', () => {
      this.root.remove();
    });

    configPanel.appendChild(removeBtn);

    fieldset.appendChild(legend);
    fieldset.appendChild(body);
    fieldset.appendChild(configPanel);

    return fieldset;
  }

  initInput() {
    const body = this.root.querySelector('.q-body');
    body.innerHTML = '';
    
    let input;
    if (this.isMultilines) {
      input = document.createElement('textarea');
      input.rows = 4;
    } else {
      input = document.createElement('input');
      input.type = 'text';
    }
    
    input.name = this.name;
    input.id = this.name;
    input.className = 'q-input';
    
    body.appendChild(input);
  }
}
```

```scss
common/OpenQuestion.scss
.open-question {
  .q-body {
    .q-input {
      width: 100%;
      padding: $spacing-xs;
      border: 1px solid color(border);
      border-radius: $border-radius-sm;
      font-family: inherit;
      font-size: 14px;
      
      &:focus {
        outline: 1px solid color(primary);
        border-color: color(primary);
      }
    }
    
    textarea.q-input {
      resize: vertical;
      min-height: 80px;
    }
  }
  
  .q-config {
    .checkbox-wrapper {
      display: flex;
      align-items: center;
      margin-bottom: $spacing-xs;
      
      input[type="checkbox"] {
        margin-right: $spacing-xs;
      }
      
      label {
        font-size: 14px;
        cursor: pointer;
      }
    }
  }
}
```

```javascript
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
    this.questionCounter = 1;
    this.init();
  }

  init() {
    this.createAddQuestionButton();
    this.createAddSingleButton();
    this.createAddMultiButton();
    this.createAddOpenButton();
    this.createSaveButton();
    this.createPreviewButton();
  }

  createAddQuestionButton() {
    const addQuestionBtn = document.createElement('button');
    addQuestionBtn.textContent = 'Add Question';
    addQuestionBtn.className = 'add-question';
    addQuestionBtn.type = 'button';

    addQuestionBtn.addEventListener('click', () => {
      const randomTitles = ['Question Title', 'Survey Question', 'Form Field', 'Input Question', 'User Query'];
      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;
      const uniqueName = 'question-' + Date.now() + '-' + this.questionCounter;
      
      const question = new Question(randomTitle, uniqueName);
      this.prependQuestion(question);
      
      this.questionCounter++;
    });

    document.body.insertBefore(addQuestionBtn, this.form);
  }

  createAddSingleButton() {
    const addSingleBtn = document.createElement('button');
    addSingleBtn.textContent = 'Add Single Selection';
    addSingleBtn.className = 'add-single';
    addSingleBtn.type = 'button';

    addSingleBtn.addEventListener('click', () => {
      const randomTitles = ['Choice Question', 'Select One', 'Single Choice', 'Pick Option', 'Choose Answer'];
      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;
      const uniqueName = 'single-' + Date.now() + '-' + this.questionCounter;
      
      const randomOptions = [
        ['Option A', 'Option B', 'Option C'],
        ['Yes', 'No', 'Maybe'],
        ['Good', 'Fair', 'Poor'],
        ['Always', 'Sometimes', 'Never'],
        ['Agree', 'Neutral', 'Disagree']
      ];
      const selectedOptions = randomOptions[Math.floor(Math.random() * randomOptions.length)];
      
      const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, selectedOptions);
      this.prependQuestion(question);
      
      this.questionCounter++;
    });

    document.body.insertBefore(addSingleBtn, this.form);
  }

  createAddMultiButton() {
    const addMultiBtn = document.createElement('button');
    addMultiBtn.textContent = 'Add Multi Selection';
    addMultiBtn.className = 'add-multi';
    addMultiBtn.type = 'button';

    addMultiBtn.addEventListener('click', () => {
      const randomTitles = ['Multiple Choice', 'Select All', 'Multi Choice', 'Check Options', 'Choose Multiple'];
      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;
      const uniqueName = 'multi-' + Date.now() + '-' + this.questionCounter;
      
      const randomOptions = [
        ['Option A', 'Option B', 'Option C'],
        ['Red', 'Blue', 'Green'],
        ['Small', 'Medium', 'Large'],
        ['Monday', 'Tuesday', 'Wednesday'],
        ['Basic', 'Standard', 'Premium']
      ];
      const selectedOptions = randomOptions[Math.floor(Math.random() * randomOptions.length)];
      
      const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, selectedOptions);
      this.prependQuestion(question);
      
      this.questionCounter++;
    });

    document.body.insertBefore(addMultiBtn, this.form);
  }

  createAddOpenButton() {
    const addOpenBtn = document.createElement('button');
    addOpenBtn.textContent = 'Add Open Question';
    addOpenBtn.className = 'add-open';
    addOpenBtn.type = 'button';

    addOpenBtn.addEventListener('click', () => {
      const randomTitles = ['Open Question', 'Text Input', 'Free Text', 'Your Answer', 'Comments'];
      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;
      const uniqueName = 'open-' + Date.now() + '-' + this.questionCounter;
      
      const question = new OpenQuestion(randomTitle, uniqueName);
      this.prependQuestion(question);
      
      this.questionCounter++;
    });

    document.body.insertBefore(addOpenBtn, this.form);
  }

  createSaveButton() {
    const saveBtn = document.createElement('button');
    saveBtn.textContent = 'Save';
    saveBtn.className = 'save';
    saveBtn.type = 'button';

    saveBtn.addEventListener('click', () => {
      this.saveSurveyData();
    });

    document.body.insertBefore(saveBtn, this.form);
  }

  createPreviewButton() {
    const previewBtn = document.createElement('button');
    previewBtn.textContent = 'Preview';
    previewBtn.className = 'preview';
    previewBtn.type = 'button';

    previewBtn.addEventListener('click', () => {
      this.saveSurveyData();
      window.open('preview.html', '_blank');
    });

    document.body.insertBefore(previewBtn, this.form);
  }

  saveSurveyData() {
    const questions = [];
    const questionElements = this.form.querySelectorAll('.q');
    
    questionElements.forEach(questionElement => {
      const title = questionElement.querySelector('.q-title').textContent;
      const name = questionElement.id;
      
      if (questionElement.classList.contains('single-selection-question')) {
        const options = [];
        const optionTexts = questionElement.querySelectorAll('.option-text');
        optionTexts.forEach(optionText => {
          options.push(optionText.textContent);
        });
        
        questions.push({
          className: 'SingleSelectionQuestion',
          title: title,
          name: name,
          options: options
        });
      } else if (questionElement.classList.contains('multi-selection-question')) {
        const options = [];
        const optionTexts = questionElement.querySelectorAll('.option-text');
        optionTexts.forEach(optionText => {
          options.push(optionText.textContent);
        });
        
        questions.push({
          className: 'MultiSelectionQuestion',
          title: title,
          name: name,
          options: options
        });
      } else if (questionElement.classList.contains('open-question')) {
        const multilineCheckbox = questionElement.querySelector('.q-multilines');
        const isMultilines = multilineCheckbox ? multilineCheckbox.checked : false;
        
        questions.push({
          className: 'OpenQuestion',
          title: title,
          name: name,
          isMultilines: isMultilines
        });
      } else {
        questions.push({
          className: 'Question',
          title: title,
          name: name
        });
      }
    });

    const surveyData = {
      title: this.title,
      questions: questions
    };

    localStorage.setItem('data', JSON.stringify(surveyData));
  }

  prependQuestion(question) {
    this.form.prepend(question.root);
  }

  appendQuestion(question) {
    this.form.appendChild(question.root);
  }
}
```

```javascript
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
    this.init();
  }

  init() {
    this.loadSurveyData();
  }

  loadSurveyData() {
    const data = localStorage.getItem('data');
    if (data) {
      const surveyData = JSON.parse(data);
      
      if (surveyData.questions) {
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

  prependQuestion(question) {
    this.form.prepend(question.root);
  }

  appendQuestion(question) {
    this.form.appendChild(question.root);
  }
}
```

```scss
common.scss
@import 'common/config.scss';
@import 'common/Question.scss';
@import 'common/SingleSelectionQuestion.scss';
@import 'common/MultiSelectionQuestion.scss';
@import 'common/OpenQuestion.scss';
@import 'common/SurveyDesign.scss';
@import 'common/SurveyPreview.scss';

* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

body {
  font-family: Arial, sans-serif;
  line-height: 1.6;
  color: color(text);
  background-color: color(background);
  padding: $spacing-md;
}

form {
  max-width: 500px;
  margin: 0 auto;
  background: color(white);
  padding: $spacing-lg;
  border-radius: $border-radius-lg;
  box-shadow: 0 2px $spacing-xs color(shadow);
}

button {
  background-color: color(primary);
  color: color(white);
  padding: $spacing-xs $spacing-md;
  @include border-none;
  border-radius: $border-radius-sm;
  cursor: pointer;
  font-size: 16px;
  transition: background-color 0.3s ease;

  &:hover {
    background-color: color(primary-hover);
  }
}
```
# task-8 1st Attempt
## Request
```json
{
  "temperature": 1,
  "max_tokens": 64000,
  "model": "claude-sonnet-4-20250514",
  "stream": false,
  "messages": [
    {
      "role": "user",
      "content": [
        {
          "type": "text",
          "text": "```common/MultiSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class MultiSelectionQuestion extends Question {\n  constructor(title, name, preview = false, options = []) {\n    super(title, name, preview);\n    this.options = options;\n    this.initOptions();\n  }\n\n  createRoot() {\n    const fieldset = document.createElement('fieldset');\n    fieldset.className = 'q multi-selection-question';\n    fieldset.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    const configPanel = document.createElement('div');\n    configPanel.className = 'q-config';\n\n    if (!this.preview) {\n      const addOptionBtn = document.createElement('button');\n      addOptionBtn.className = 'add-option';\n      addOptionBtn.textContent = 'Add Option';\n      addOptionBtn.type = 'button';\n      addOptionBtn.addEventListener('click', () => {\n        this.addOption('New Option');\n      });\n      configPanel.appendChild(addOptionBtn);\n    }\n\n    const removeBtn = document.createElement('button');\n    removeBtn.className = 'q-remove';\n    removeBtn.textContent = 'Remove';\n    removeBtn.type = 'button';\n    removeBtn.addEventListener('click', () => {\n      this.root.remove();\n    });\n\n    configPanel.appendChild(removeBtn);\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n    fieldset.appendChild(configPanel);\n\n    return fieldset;\n  }\n\n  initOptions() {\n    const body = this.root.querySelector('.q-body');\n    body.innerHTML = '';\n    \n    this.options.forEach((option, index) => {\n      this.renderOption(option, index);\n    });\n  }\n\n  renderOption(optionText, index) {\n    const body = this.root.querySelector('.q-body');\n    \n    const optionRow = document.createElement('div');\n    optionRow.className = 'option';\n\n    const checkbox = document.createElement('input');\n    checkbox.type = 'checkbox';\n    checkbox.name = this.name;\n    checkbox.value = index;\n    checkbox.id = `${this.name}-${index}`;\n\n    const label = document.createElement('label');\n    label.htmlFor = `${this.name}-${index}`;\n    \n    const optionTextSpan = document.createElement('span');\n    optionTextSpan.className = 'option-text';\n    optionTextSpan.textContent = optionText;\n    \n    if (!this.preview) {\n      optionTextSpan.contentEditable = 'true';\n      optionTextSpan.addEventListener('input', () => {\n        this.options[index] = optionTextSpan.textContent;\n      });\n\n      const removeOptionBtn = document.createElement('button');\n      removeOptionBtn.className = 'remove-option';\n      removeOptionBtn.textContent = '×';\n      removeOptionBtn.type = 'button';\n      removeOptionBtn.addEventListener('click', () => {\n        this.removeOption(index);\n      });\n\n      label.appendChild(optionTextSpan);\n      optionRow.appendChild(checkbox);\n      optionRow.appendChild(label);\n      optionRow.appendChild(removeOptionBtn);\n    } else {\n      label.appendChild(optionTextSpan);\n      optionRow.appendChild(checkbox);\n      optionRow.appendChild(label);\n    }\n\n    body.appendChild(optionRow);\n  }\n\n  addOption(optionText) {\n    this.options.push(optionText);\n    this.initOptions();\n  }\n\n  removeOption(index) {\n    this.options.splice(index, 1);\n    this.initOptions();\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/MultiSelectionQuestion.scss\n.multi-selection-question {\n  .q-body {\n    .option {\n      display: flex;\n      align-items: center;\n      margin-bottom: $spacing-xs;\n      padding: 5px 0;\n\n      input[type=\"checkbox\"] {\n        margin-right: $spacing-xs;\n      }\n\n      label {\n        flex: 1;\n        cursor: pointer;\n        \n        .option-text {\n          padding: 2px 4px;\n          border-radius: $border-radius-sm;\n          \n          &[contenteditable=\"true\"] {\n            &:hover {\n              background-color: lighten-color(color(question-bg), 5%);\n            }\n            \n            &:focus {\n              background-color: color(white);\n              outline: 1px solid color(primary);\n            }\n          }\n        }\n      }\n\n      .remove-option {\n        background-color: color(danger);\n        color: color(white);\n        border: none;\n        border-radius: 50%;\n        width: 20px;\n        height: 20px;\n        font-size: 14px;\n        font-weight: bold;\n        cursor: pointer;\n        margin-left: $spacing-xs;\n        display: flex;\n        align-items: center;\n        justify-content: center;\n        transition: background-color 0.3s ease;\n\n        &:hover {\n          background-color: color(danger-hover);\n        }\n      }\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/OpenQuestion.js\nimport { Question } from './Question.js';\n\nexport class OpenQuestion extends Question {\n  constructor(title, name, preview = false, isMultilines = false) {\n    super(title, name, preview);\n    this.isMultilines = isMultilines;\n    this.initInput();\n  }\n\n  createRoot() {\n    const fieldset = document.createElement('fieldset');\n    fieldset.className = 'q open-question';\n    fieldset.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    const configPanel = document.createElement('div');\n    configPanel.className = 'q-config';\n\n    if (!this.preview) {\n      const checkboxWrapper = document.createElement('div');\n      checkboxWrapper.className = 'checkbox-wrapper';\n\n      const checkbox = document.createElement('input');\n      checkbox.type = 'checkbox';\n      checkbox.className = 'q-multilines';\n      checkbox.id = `${this.name}-multilines`;\n      checkbox.checked = this.isMultilines;\n      checkbox.addEventListener('change', () => {\n        this.isMultilines = checkbox.checked;\n        this.initInput();\n      });\n\n      const checkboxLabel = document.createElement('label');\n      checkboxLabel.htmlFor = `${this.name}-multilines`;\n      checkboxLabel.textContent = 'Multilines';\n\n      checkboxWrapper.appendChild(checkbox);\n      checkboxWrapper.appendChild(checkboxLabel);\n      configPanel.appendChild(checkboxWrapper);\n    }\n\n    const removeBtn = document.createElement('button');\n    removeBtn.className = 'q-remove';\n    removeBtn.textContent = 'Remove';\n    removeBtn.type = 'button';\n    removeBtn.addEventListener('click', () => {\n      this.root.remove();\n    });\n\n    configPanel.appendChild(removeBtn);\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n    fieldset.appendChild(configPanel);\n\n    return fieldset;\n  }\n\n  initInput() {\n    const body = this.root.querySelector('.q-body');\n    body.innerHTML = '';\n    \n    let input;\n    if (this.isMultilines) {\n      input = document.createElement('textarea');\n      input.rows = 4;\n    } else {\n      input = document.createElement('input');\n      input.type = 'text';\n    }\n    \n    input.name = this.name;\n    input.id = this.name;\n    input.className = 'q-input';\n    \n    body.appendChild(input);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/OpenQuestion.scss\n.open-question {\n  .q-body {\n    .q-input {\n      width: 100%;\n      padding: $spacing-xs;\n      border: 1px solid color(border);\n      border-radius: $border-radius-sm;\n      font-family: inherit;\n      font-size: 14px;\n      \n      &:focus {\n        outline: 1px solid color(primary);\n        border-color: color(primary);\n      }\n    }\n    \n    textarea.q-input {\n      resize: vertical;\n      min-height: 80px;\n    }\n  }\n  \n  .q-config {\n    .checkbox-wrapper {\n      display: flex;\n      align-items: center;\n      margin-bottom: $spacing-xs;\n      \n      input[type=\"checkbox\"] {\n        margin-right: $spacing-xs;\n      }\n      \n      label {\n        font-size: 14px;\n        cursor: pointer;\n      }\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Question.js\nexport class Question {\n  constructor(title, name, preview = false) {\n    this.title = title;\n    this.name = name;\n    this.preview = preview;\n    this.root = this.createRoot();\n  }\n\n  createRoot() {\n    const fieldset = document.createElement('fieldset');\n    fieldset.className = 'q';\n    fieldset.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    const configPanel = document.createElement('div');\n    configPanel.className = 'q-config';\n\n    const removeBtn = document.createElement('button');\n    removeBtn.className = 'q-remove';\n    removeBtn.textContent = 'Remove';\n    removeBtn.type = 'button';\n    removeBtn.addEventListener('click', () => {\n      this.root.remove();\n    });\n\n    configPanel.appendChild(removeBtn);\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n    fieldset.appendChild(configPanel);\n\n    return fieldset;\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/Question.scss\n.q {\n  margin-bottom: $spacing-md;\n  padding: $spacing-sm;\n  @include border-default;\n  border-radius: $border-radius-md;\n  background-color: color(question-bg);\n}\n\n.q-title {\n  font-weight: bold;\n  font-size: 16px;\n  color: color(text);\n  padding: 0 $spacing-xs;\n}\n\n.q-body {\n  margin-top: $spacing-xs;\n  padding: $spacing-xs;\n}\n\n.q-config {\n  margin-top: $spacing-xs;\n  padding: $spacing-xs;\n  text-align: right;\n\n  .preview & {\n    display: none;\n  }\n}\n\n.q-remove {\n  background-color: color(danger);\n  color: color(white);\n  padding: 5px $spacing-xs;\n  @include border-none;\n  border-radius: $border-radius-sm;\n  cursor: pointer;\n  font-size: 14px;\n  transition: background-color 0.3s ease;\n\n  &:hover {\n    background-color: color(danger-hover);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SingleSelectionQuestion.js\nimport { Question } from './Question.js';\n\nexport class SingleSelectionQuestion extends Question {\n  constructor(title, name, preview = false, options = []) {\n    super(title, name, preview);\n    this.options = options;\n    this.initOptions();\n  }\n\n  createRoot() {\n    const fieldset = document.createElement('fieldset');\n    fieldset.className = 'q single-selection-question';\n    fieldset.id = this.name;\n\n    const legend = document.createElement('legend');\n    legend.className = 'q-title';\n    legend.textContent = this.title;\n    if (!this.preview) {\n      legend.contentEditable = 'true';\n    }\n\n    const body = document.createElement('div');\n    body.className = 'q-body';\n\n    const configPanel = document.createElement('div');\n    configPanel.className = 'q-config';\n\n    if (!this.preview) {\n      const addOptionBtn = document.createElement('button');\n      addOptionBtn.className = 'add-option';\n      addOptionBtn.textContent = 'Add Option';\n      addOptionBtn.type = 'button';\n      addOptionBtn.addEventListener('click', () => {\n        this.addOption('New Option');\n      });\n      configPanel.appendChild(addOptionBtn);\n    }\n\n    const removeBtn = document.createElement('button');\n    removeBtn.className = 'q-remove';\n    removeBtn.textContent = 'Remove';\n    removeBtn.type = 'button';\n    removeBtn.addEventListener('click', () => {\n      this.root.remove();\n    });\n\n    configPanel.appendChild(removeBtn);\n\n    fieldset.appendChild(legend);\n    fieldset.appendChild(body);\n    fieldset.appendChild(configPanel);\n\n    return fieldset;\n  }\n\n  initOptions() {\n    const body = this.root.querySelector('.q-body');\n    body.innerHTML = '';\n    \n    this.options.forEach((option, index) => {\n      this.renderOption(option, index);\n    });\n  }\n\n  renderOption(optionText, index) {\n    const body = this.root.querySelector('.q-body');\n    \n    const optionRow = document.createElement('div');\n    optionRow.className = 'option';\n\n    const radio = document.createElement('input');\n    radio.type = 'radio';\n    radio.name = this.name;\n    radio.value = index;\n    radio.id = `${this.name}-${index}`;\n\n    const label = document.createElement('label');\n    label.htmlFor = `${this.name}-${index}`;\n    \n    const optionTextSpan = document.createElement('span');\n    optionTextSpan.className = 'option-text';\n    optionTextSpan.textContent = optionText;\n    \n    if (!this.preview) {\n      optionTextSpan.contentEditable = 'true';\n      optionTextSpan.addEventListener('input', () => {\n        this.options[index] = optionTextSpan.textContent;\n      });\n\n      const removeOptionBtn = document.createElement('button');\n      removeOptionBtn.className = 'remove-option';\n      removeOptionBtn.textContent = '×';\n      removeOptionBtn.type = 'button';\n      removeOptionBtn.addEventListener('click', () => {\n        this.removeOption(index);\n      });\n\n      label.appendChild(optionTextSpan);\n      optionRow.appendChild(radio);\n      optionRow.appendChild(label);\n      optionRow.appendChild(removeOptionBtn);\n    } else {\n      label.appendChild(optionTextSpan);\n      optionRow.appendChild(radio);\n      optionRow.appendChild(label);\n    }\n\n    body.appendChild(optionRow);\n  }\n\n  addOption(optionText) {\n    this.options.push(optionText);\n    this.initOptions();\n  }\n\n  removeOption(index) {\n    this.options.splice(index, 1);\n    this.initOptions();\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SingleSelectionQuestion.scss\n.single-selection-question {\n  .q-body {\n    .option {\n      display: flex;\n      align-items: center;\n      margin-bottom: $spacing-xs;\n      padding: 5px 0;\n\n      input[type=\"radio\"] {\n        margin-right: $spacing-xs;\n      }\n\n      label {\n        flex: 1;\n        cursor: pointer;\n        \n        .option-text {\n          padding: 2px 4px;\n          border-radius: $border-radius-sm;\n          \n          &[contenteditable=\"true\"] {\n            &:hover {\n              background-color: lighten-color(color(question-bg), 5%);\n            }\n            \n            &:focus {\n              background-color: color(white);\n              outline: 1px solid color(primary);\n            }\n          }\n        }\n      }\n\n      .remove-option {\n        background-color: color(danger);\n        color: color(white);\n        border: none;\n        border-radius: 50%;\n        width: 20px;\n        height: 20px;\n        font-size: 14px;\n        font-weight: bold;\n        cursor: pointer;\n        margin-left: $spacing-xs;\n        display: flex;\n        align-items: center;\n        justify-content: center;\n        transition: background-color 0.3s ease;\n\n        &:hover {\n          background-color: color(danger-hover);\n        }\n      }\n    }\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SurveyDesign.js\nimport { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\nimport { OpenQuestion } from './OpenQuestion.js';\n\nexport class SurveyDesign {\n  constructor(formSelector, title) {\n    this.formSelector = formSelector;\n    this.title = title;\n    this.form = document.querySelector(formSelector);\n    this.questionCounter = 1;\n    this.init();\n  }\n\n  init() {\n    this.createAddQuestionButton();\n    this.createAddSingleButton();\n    this.createAddMultiButton();\n    this.createAddOpenButton();\n    this.createSaveButton();\n    this.createPreviewButton();\n  }\n\n  createAddQuestionButton() {\n    const addQuestionBtn = document.createElement('button');\n    addQuestionBtn.textContent = 'Add Question';\n    addQuestionBtn.className = 'add-question';\n    addQuestionBtn.type = 'button';\n\n    addQuestionBtn.addEventListener('click', () => {\n      const randomTitles = ['Question Title', 'Survey Question', 'Form Field', 'Input Question', 'User Query'];\n      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;\n      const uniqueName = 'question-' + Date.now() + '-' + this.questionCounter;\n      \n      const question = new Question(randomTitle, uniqueName);\n      this.prependQuestion(question);\n      \n      this.questionCounter++;\n    });\n\n    document.body.insertBefore(addQuestionBtn, this.form);\n  }\n\n  createAddSingleButton() {\n    const addSingleBtn = document.createElement('button');\n    addSingleBtn.textContent = 'Add Single Selection';\n    addSingleBtn.className = 'add-single';\n    addSingleBtn.type = 'button';\n\n    addSingleBtn.addEventListener('click', () => {\n      const randomTitles = ['Choice Question', 'Select One', 'Single Choice', 'Pick Option', 'Choose Answer'];\n      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;\n      const uniqueName = 'single-' + Date.now() + '-' + this.questionCounter;\n      \n      const randomOptions = [\n        ['Option A', 'Option B', 'Option C'],\n        ['Yes', 'No', 'Maybe'],\n        ['Good', 'Fair', 'Poor'],\n        ['Always', 'Sometimes', 'Never'],\n        ['Agree', 'Neutral', 'Disagree']\n      ];\n      const selectedOptions = randomOptions[Math.floor(Math.random() * randomOptions.length)];\n      \n      const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, selectedOptions);\n      this.prependQuestion(question);\n      \n      this.questionCounter++;\n    });\n\n    document.body.insertBefore(addSingleBtn, this.form);\n  }\n\n  createAddMultiButton() {\n    const addMultiBtn = document.createElement('button');\n    addMultiBtn.textContent = 'Add Multi Selection';\n    addMultiBtn.className = 'add-multi';\n    addMultiBtn.type = 'button';\n\n    addMultiBtn.addEventListener('click', () => {\n      const randomTitles = ['Multiple Choice', 'Select All', 'Multi Choice', 'Check Options', 'Choose Multiple'];\n      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;\n      const uniqueName = 'multi-' + Date.now() + '-' + this.questionCounter;\n      \n      const randomOptions = [\n        ['Option A', 'Option B', 'Option C'],\n        ['Red', 'Blue', 'Green'],\n        ['Small', 'Medium', 'Large'],\n        ['Monday', 'Tuesday', 'Wednesday'],\n        ['Basic', 'Standard', 'Premium']\n      ];\n      const selectedOptions = randomOptions[Math.floor(Math.random() * randomOptions.length)];\n      \n      const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, selectedOptions);\n      this.prependQuestion(question);\n      \n      this.questionCounter++;\n    });\n\n    document.body.insertBefore(addMultiBtn, this.form);\n  }\n\n  createAddOpenButton() {\n    const addOpenBtn = document.createElement('button');\n    addOpenBtn.textContent = 'Add Open Question';\n    addOpenBtn.className = 'add-open';\n    addOpenBtn.type = 'button';\n\n    addOpenBtn.addEventListener('click', () => {\n      const randomTitles = ['Open Question', 'Text Input', 'Free Text', 'Your Answer', 'Comments'];\n      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;\n      const uniqueName = 'open-' + Date.now() + '-' + this.questionCounter;\n      \n      const question = new OpenQuestion(randomTitle, uniqueName);\n      this.prependQuestion(question);\n      \n      this.questionCounter++;\n    });\n\n    document.body.insertBefore(addOpenBtn, this.form);\n  }\n\n  createSaveButton() {\n    const saveBtn = document.createElement('button');\n    saveBtn.textContent = 'Save';\n    saveBtn.className = 'save';\n    saveBtn.type = 'button';\n\n    saveBtn.addEventListener('click', () => {\n      this.saveSurveyData();\n    });\n\n    document.body.insertBefore(saveBtn, this.form);\n  }\n\n  createPreviewButton() {\n    const previewBtn = document.createElement('button');\n    previewBtn.textContent = 'Preview';\n    previewBtn.className = 'preview';\n    previewBtn.type = 'button';\n\n    previewBtn.addEventListener('click', () => {\n      this.saveSurveyData();\n      window.open('preview.html', '_blank');\n    });\n\n    document.body.insertBefore(previewBtn, this.form);\n  }\n\n  saveSurveyData() {\n    const questions = [];\n    const questionElements = this.form.querySelectorAll('.q');\n    \n    questionElements.forEach(questionElement => {\n      const title = questionElement.querySelector('.q-title').textContent;\n      const name = questionElement.id;\n      \n      if (questionElement.classList.contains('single-selection-question')) {\n        const options = [];\n        const optionTexts = questionElement.querySelectorAll('.option-text');\n        optionTexts.forEach(optionText => {\n          options.push(optionText.textContent);\n        });\n        \n        questions.push({\n          className: 'SingleSelectionQuestion',\n          title: title,\n          name: name,\n          options: options\n        });\n      } else if (questionElement.classList.contains('multi-selection-question')) {\n        const options = [];\n        const optionTexts = questionElement.querySelectorAll('.option-text');\n        optionTexts.forEach(optionText => {\n          options.push(optionText.textContent);\n        });\n        \n        questions.push({\n          className: 'MultiSelectionQuestion',\n          title: title,\n          name: name,\n          options: options\n        });\n      } else if (questionElement.classList.contains('open-question')) {\n        const multilineCheckbox = questionElement.querySelector('.q-multilines');\n        const isMultilines = multilineCheckbox ? multilineCheckbox.checked : false;\n        \n        questions.push({\n          className: 'OpenQuestion',\n          title: title,\n          name: name,\n          isMultilines: isMultilines\n        });\n      } else {\n        questions.push({\n          className: 'Question',\n          title: title,\n          name: name\n        });\n      }\n    });\n\n    const surveyData = {\n      title: this.title,\n      questions: questions\n    };\n\n    localStorage.setItem('data', JSON.stringify(surveyData));\n  }\n\n  prependQuestion(question) {\n    this.form.prepend(question.root);\n  }\n\n  appendQuestion(question) {\n    this.form.appendChild(question.root);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SurveyDesign.scss\n.add-question {\n  margin-bottom: $spacing-md;\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SurveyPreview.js\nimport { Question } from './Question.js';\nimport { SingleSelectionQuestion } from './SingleSelectionQuestion.js';\nimport { MultiSelectionQuestion } from './MultiSelectionQuestion.js';\nimport { OpenQuestion } from './OpenQuestion.js';\n\nexport class SurveyPreview {\n  constructor(formSelector, title) {\n    this.formSelector = formSelector;\n    this.title = title;\n    this.form = document.querySelector(formSelector);\n    this.init();\n  }\n\n  init() {\n    this.loadSurveyData();\n  }\n\n  loadSurveyData() {\n    const data = localStorage.getItem('data');\n    if (data) {\n      const surveyData = JSON.parse(data);\n      \n      if (surveyData.questions) {\n        surveyData.questions.forEach(questionData => {\n          let question;\n          if (questionData.className === 'SingleSelectionQuestion') {\n            question = new SingleSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n          } else if (questionData.className === 'MultiSelectionQuestion') {\n            question = new MultiSelectionQuestion(questionData.title, questionData.name, true, questionData.options || []);\n          } else if (questionData.className === 'OpenQuestion') {\n            question = new OpenQuestion(questionData.title, questionData.name, true, questionData.isMultilines || false);\n          } else {\n            question = new Question(questionData.title, questionData.name, true);\n          }\n          this.appendQuestion(question);\n        });\n      }\n    }\n  }\n\n  prependQuestion(question) {\n    this.form.prepend(question.root);\n  }\n\n  appendQuestion(question) {\n    this.form.appendChild(question.root);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```common/SurveyPreview.scss\n// SurveyPreview specific styles can be added here if needed\n```"
        },
        {
          "type": "text",
          "text": "```common/config.scss\n$colors: (\n  primary: #007bff,\n  primary-hover: #0056b3,\n  text: #333,\n  background: #f4f4f4,\n  white: white,\n  border: #ddd,\n  question-bg: #fafafa,\n  shadow: rgba(0, 0, 0, 0.1),\n  danger: #dc3545,\n  danger-hover: #c82333\n);\n\n$spacing-xs: 10px;\n$spacing-sm: 15px;\n$spacing-md: 20px;\n$spacing-lg: 30px;\n\n$border-radius-sm: 4px;\n$border-radius-md: 6px;\n$border-radius-lg: 8px;\n\n@mixin border-default {\n  border: 1px solid map-get($colors, border);\n}\n\n@mixin border-none {\n  border: none;\n}\n\n@function color($key) {\n  @return map-get($colors, $key);\n}\n\n@function lighten-color($color, $amount: 10%) {\n  @return lighten($color, $amount);\n}\n\n@function darken-color($color, $amount: 10%) {\n  @return darken($color, $amount);\n}\n```"
        },
        {
          "type": "text",
          "text": "```common.scss\n@import 'common/config.scss';\n@import 'common/Question.scss';\n@import 'common/SingleSelectionQuestion.scss';\n@import 'common/MultiSelectionQuestion.scss';\n@import 'common/OpenQuestion.scss';\n@import 'common/SurveyDesign.scss';\n@import 'common/SurveyPreview.scss';\n\n* {\n  box-sizing: border-box;\n  margin: 0;\n  padding: 0;\n}\n\nbody {\n  font-family: Arial, sans-serif;\n  line-height: 1.6;\n  color: color(text);\n  background-color: color(background);\n  padding: $spacing-md;\n}\n\nform {\n  max-width: 500px;\n  margin: 0 auto;\n  background: color(white);\n  padding: $spacing-lg;\n  border-radius: $border-radius-lg;\n  box-shadow: 0 2px $spacing-xs color(shadow);\n}\n\nbutton {\n  background-color: color(primary);\n  color: color(white);\n  padding: $spacing-xs $spacing-md;\n  @include border-none;\n  border-radius: $border-radius-sm;\n  cursor: pointer;\n  font-size: 16px;\n  transition: background-color 0.3s ease;\n\n  &:hover {\n    background-color: color(primary-hover);\n  }\n}\n```"
        },
        {
          "type": "text",
          "text": "```design.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Design Page</title>\n    <link rel=\"stylesheet\" href=\"common.scss\">\n</head>\n<body>\n    <form></form>\n    <script type=\"module\" src=\"design.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```design.js\nimport { SurveyDesign } from './common/SurveyDesign.js';\n\nconsole.log('Design page loaded');\n\nconst surveyDesign = new SurveyDesign('form', 'Survey Design');\n```"
        },
        {
          "type": "text",
          "text": "```preview.html\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>Preview Page</title>\n    <link rel=\"stylesheet\" href=\"common.scss\">\n</head>\n<body class=\"preview\">\n    <form action=\"submit\">\n        <button type=\"submit\">Submit</button>\n    </form>\n    <script type=\"module\" src=\"preview.js\"></script>\n</body>\n</html>\n```"
        },
        {
          "type": "text",
          "text": "```preview.js\nimport { SurveyPreview } from './common/SurveyPreview.js';\n\nconsole.log('Preview page loaded');\n\nconst surveyPreview = new SurveyPreview('form', 'Survey Preview');\n```"
        },
        {
          "type": "text",
          "text": "Class OpenQuestion (file 'common/OpenQuestion.js', 'common/OpenQuestion.scss') inherits from Question. Its constructor params are: title (string), name (string), preview (boolean), isMultilines (boolean). When isMultilines is false question value does not contain any line break character. Add a button (class 'add-open') in 'common/SurveyDesign.js', and click it to create an OpenQuestion (random title, unique name) whose root is prepended to the form. Add a checkbox (class 'q-multilines') associated with 'OpenQuestion.isMultilines' to the config panel. \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I got the following error, please help me to fix error and apply changes to origin files, return the full files about  common/MultiSelectionQuestion.js,common/MultiSelectionQuestion.scss,common/OpenQuestion.js,common/OpenQuestion.scss,common/Question.js,common/Question.scss,common/SingleSelectionQuestion.js,common/SingleSelectionQuestion.scss,common/SurveyDesign.js,common/SurveyDesign.scss,common/SurveyPreview.js,common/SurveyPreview.scss,common/config.scss,common.scss,design.html,design.js,preview.html,preview.js for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/sass@0.0.1 test\n> npx @web-bench/test-util 8\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec \nRunning 32 tests using 9 workers\n  1) [chromium] › test/task-8.spec.js:59:1 › OpenQuestion singleline design to preview ─────────────\n    Error: expect(locator).toHaveValue(expected) failed\n    Locator: locator('*[name=\"open-1776669514241-1\"]')\n    Expected: \"17766695142821776669514282\"\n    Timeout: 5000ms\n    Error: element(s) not found\n    Call log:\n      - Expect \"toHaveValue\" with timeout 5000ms\n      - waiting for locator('*[name=\"open-1776669514241-1\"]')\n        - waiting for\" http://localhost:10017/submit?open-1776669514241-1=1776669514282\" navigation to finish...\n        - navigated to \"http://localhost:10017/submit?open-1776669514241-1=1776669514282\"\n      72 |   await previewPage.keyboard.type('\\n')\n      73 |   await previewPage.keyboard.type(text)\n    > 74 |   await expect(inputControl).toHaveValue(`${text}${text}`) // NO '\\n'\n         |                              ^\n      75 |\n      76 |   await interceptNetworkAndAbort(previewPage, async (searchParams) => {\n      77 |     // NO '\\n'\n        at ./task-8.spec.js:74:30\n    Error Context: test-results/task-8-OpenQuestion-singleline-design-to-preview-chromium/error-context.md\n  1 failed\n    [chromium] › test/task-8.spec.js:59:1 › OpenQuestion singleline design to preview ──────────────\n  31 passed (8.3s)"
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```common/MultiSelectionQuestion.js
import { Question } from './Question.js';

export class MultiSelectionQuestion extends Question {
  constructor(title, name, preview = false, options = []) {
    super(title, name, preview);
    this.options = options;
    this.initOptions();
  }

  createRoot() {
    const fieldset = document.createElement('fieldset');
    fieldset.className = 'q multi-selection-question';
    fieldset.id = this.name;

    const legend = document.createElement('legend');
    legend.className = 'q-title';
    legend.textContent = this.title;
    if (!this.preview) {
      legend.contentEditable = 'true';
    }

    const body = document.createElement('div');
    body.className = 'q-body';

    const configPanel = document.createElement('div');
    configPanel.className = 'q-config';

    if (!this.preview) {
      const addOptionBtn = document.createElement('button');
      addOptionBtn.className = 'add-option';
      addOptionBtn.textContent = 'Add Option';
      addOptionBtn.type = 'button';
      addOptionBtn.addEventListener('click', () => {
        this.addOption('New Option');
      });
      configPanel.appendChild(addOptionBtn);
    }

    const removeBtn = document.createElement('button');
    removeBtn.className = 'q-remove';
    removeBtn.textContent = 'Remove';
    removeBtn.type = 'button';
    removeBtn.addEventListener('click', () => {
      this.root.remove();
    });

    configPanel.appendChild(removeBtn);

    fieldset.appendChild(legend);
    fieldset.appendChild(body);
    fieldset.appendChild(configPanel);

    return fieldset;
  }

  initOptions() {
    const body = this.root.querySelector('.q-body');
    body.innerHTML = '';
    
    this.options.forEach((option, index) => {
      this.renderOption(option, index);
    });
  }

  renderOption(optionText, index) {
    const body = this.root.querySelector('.q-body');
    
    const optionRow = document.createElement('div');
    optionRow.className = 'option';

    const checkbox = document.createElement('input');
    checkbox.type = 'checkbox';
    checkbox.name = this.name;
    checkbox.value = index;
    checkbox.id = `${this.name}-${index}`;

    const label = document.createElement('label');
    label.htmlFor = `${this.name}-${index}`;
    
    const optionTextSpan = document.createElement('span');
    optionTextSpan.className = 'option-text';
    optionTextSpan.textContent = optionText;
    
    if (!this.preview) {
      optionTextSpan.contentEditable = 'true';
      optionTextSpan.addEventListener('input', () => {
        this.options[index] = optionTextSpan.textContent;
      });

      const removeOptionBtn = document.createElement('button');
      removeOptionBtn.className = 'remove-option';
      removeOptionBtn.textContent = '×';
      removeOptionBtn.type = 'button';
      removeOptionBtn.addEventListener('click', () => {
        this.removeOption(index);
      });

      label.appendChild(optionTextSpan);
      optionRow.appendChild(checkbox);
      optionRow.appendChild(label);
      optionRow.appendChild(removeOptionBtn);
    } else {
      label.appendChild(optionTextSpan);
      optionRow.appendChild(checkbox);
      optionRow.appendChild(label);
    }

    body.appendChild(optionRow);
  }

  addOption(optionText) {
    this.options.push(optionText);
    this.initOptions();
  }

  removeOption(index) {
    this.options.splice(index, 1);
    this.initOptions();
  }
}
```

```common/MultiSelectionQuestion.scss
.multi-selection-question {
  .q-body {
    .option {
      display: flex;
      align-items: center;
      margin-bottom: $spacing-xs;
      padding: 5px 0;

      input[type="checkbox"] {
        margin-right: $spacing-xs;
      }

      label {
        flex: 1;
        cursor: pointer;
        
        .option-text {
          padding: 2px 4px;
          border-radius: $border-radius-sm;
          
          &[contenteditable="true"] {
            &:hover {
              background-color: lighten-color(color(question-bg), 5%);
            }
            
            &:focus {
              background-color: color(white);
              outline: 1px solid color(primary);
            }
          }
        }
      }

      .remove-option {
        background-color: color(danger);
        color: color(white);
        border: none;
        border-radius: 50%;
        width: 20px;
        height: 20px;
        font-size: 14px;
        font-weight: bold;
        cursor: pointer;
        margin-left: $spacing-xs;
        display: flex;
        align-items: center;
        justify-content: center;
        transition: background-color 0.3s ease;

        &:hover {
          background-color: color(danger-hover);
        }
      }
    }
  }
}
```

```common/OpenQuestion.js
import { Question } from './Question.js';

export class OpenQuestion extends Question {
  constructor(title, name, preview = false, isMultilines = false) {
    super(title, name, preview);
    this.isMultilines = isMultilines;
    this.initInput();
  }

  createRoot() {
    const fieldset = document.createElement('fieldset');
    fieldset.className = 'q open-question';
    fieldset.id = this.name;

    const legend = document.createElement('legend');
    legend.className = 'q-title';
    legend.textContent = this.title;
    if (!this.preview) {
      legend.contentEditable = 'true';
    }

    const body = document.createElement('div');
    body.className = 'q-body';

    const configPanel = document.createElement('div');
    configPanel.className = 'q-config';

    if (!this.preview) {
      const checkboxWrapper = document.createElement('div');
      checkboxWrapper.className = 'checkbox-wrapper';

      const checkbox = document.createElement('input');
      checkbox.type = 'checkbox';
      checkbox.className = 'q-multilines';
      checkbox.id = `${this.name}-multilines`;
      checkbox.checked = this.isMultilines;
      checkbox.addEventListener('change', () => {
        this.isMultilines = checkbox.checked;
        this.initInput();
      });

      const checkboxLabel = document.createElement('label');
      checkboxLabel.htmlFor = `${this.name}-multilines`;
      checkboxLabel.textContent = 'Multilines';

      checkboxWrapper.appendChild(checkbox);
      checkboxWrapper.appendChild(checkboxLabel);
      configPanel.appendChild(checkboxWrapper);
    }

    const removeBtn = document.createElement('button');
    removeBtn.className = 'q-remove';
    removeBtn.textContent = 'Remove';
    removeBtn.type = 'button';
    removeBtn.addEventListener('click', () => {
      this.root.remove();
    });

    configPanel.appendChild(removeBtn);

    fieldset.appendChild(legend);
    fieldset.appendChild(body);
    fieldset.appendChild(configPanel);

    return fieldset;
  }

  initInput() {
    const body = this.root.querySelector('.q-body');
    body.innerHTML = '';
    
    let input;
    if (this.isMultilines) {
      input = document.createElement('textarea');
      input.rows = 4;
    } else {
      input = document.createElement('input');
      input.type = 'text';
      input.addEventListener('input', (e) => {
        // Remove any line break characters for single line input
        e.target.value = e.target.value.replace(/[\r\n]/g, '');
      });
    }
    
    input.name = this.name;
    input.id = this.name;
    input.className = 'q-input';
    
    body.appendChild(input);
  }
}
```

```common/OpenQuestion.scss
.open-question {
  .q-body {
    .q-input {
      width: 100%;
      padding: $spacing-xs;
      border: 1px solid color(border);
      border-radius: $border-radius-sm;
      font-family: inherit;
      font-size: 14px;
      
      &:focus {
        outline: 1px solid color(primary);
        border-color: color(primary);
      }
    }
    
    textarea.q-input {
      resize: vertical;
      min-height: 80px;
    }
  }
  
  .q-config {
    .checkbox-wrapper {
      display: flex;
      align-items: center;
      margin-bottom: $spacing-xs;
      
      input[type="checkbox"] {
        margin-right: $spacing-xs;
      }
      
      label {
        font-size: 14px;
        cursor: pointer;
      }
    }
  }
}
```

```common/Question.js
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
    }

    const body = document.createElement('div');
    body.className = 'q-body';

    const configPanel = document.createElement('div');
    configPanel.className = 'q-config';

    const removeBtn = document.createElement('button');
    removeBtn.className = 'q-remove';
    removeBtn.textContent = 'Remove';
    removeBtn.type = 'button';
    removeBtn.addEventListener('click', () => {
      this.root.remove();
    });

    configPanel.appendChild(removeBtn);

    fieldset.appendChild(legend);
    fieldset.appendChild(body);
    fieldset.appendChild(configPanel);

    return fieldset;
  }
}
```

```common/Question.scss
.q {
  margin-bottom: $spacing-md;
  padding: $spacing-sm;
  @include border-default;
  border-radius: $border-radius-md;
  background-color: color(question-bg);
}

.q-title {
  font-weight: bold;
  font-size: 16px;
  color: color(text);
  padding: 0 $spacing-xs;
}

.q-body {
  margin-top: $spacing-xs;
  padding: $spacing-xs;
}

.q-config {
  margin-top: $spacing-xs;
  padding: $spacing-xs;
  text-align: right;

  .preview & {
    display: none;
  }
}

.q-remove {
  background-color: color(danger);
  color: color(white);
  padding: 5px $spacing-xs;
  @include border-none;
  border-radius: $border-radius-sm;
  cursor: pointer;
  font-size: 14px;
  transition: background-color 0.3s ease;

  &:hover {
    background-color: color(danger-hover);
  }
}
```

```common/SingleSelectionQuestion.js
import { Question } from './Question.js';

export class SingleSelectionQuestion extends Question {
  constructor(title, name, preview = false, options = []) {
    super(title, name, preview);
    this.options = options;
    this.initOptions();
  }

  createRoot() {
    const fieldset = document.createElement('fieldset');
    fieldset.className = 'q single-selection-question';
    fieldset.id = this.name;

    const legend = document.createElement('legend');
    legend.className = 'q-title';
    legend.textContent = this.title;
    if (!this.preview) {
      legend.contentEditable = 'true';
    }

    const body = document.createElement('div');
    body.className = 'q-body';

    const configPanel = document.createElement('div');
    configPanel.className = 'q-config';

    if (!this.preview) {
      const addOptionBtn = document.createElement('button');
      addOptionBtn.className = 'add-option';
      addOptionBtn.textContent = 'Add Option';
      addOptionBtn.type = 'button';
      addOptionBtn.addEventListener('click', () => {
        this.addOption('New Option');
      });
      configPanel.appendChild(addOptionBtn);
    }

    const removeBtn = document.createElement('button');
    removeBtn.className = 'q-remove';
    removeBtn.textContent = 'Remove';
    removeBtn.type = 'button';
    removeBtn.addEventListener('click', () => {
      this.root.remove();
    });

    configPanel.appendChild(removeBtn);

    fieldset.appendChild(legend);
    fieldset.appendChild(body);
    fieldset.appendChild(configPanel);

    return fieldset;
  }

  initOptions() {
    const body = this.root.querySelector('.q-body');
    body.innerHTML = '';
    
    this.options.forEach((option, index) => {
      this.renderOption(option, index);
    });
  }

  renderOption(optionText, index) {
    const body = this.root.querySelector('.q-body');
    
    const optionRow = document.createElement('div');
    optionRow.className = 'option';

    const radio = document.createElement('input');
    radio.type = 'radio';
    radio.name = this.name;
    radio.value = index;
    radio.id = `${this.name}-${index}`;

    const label = document.createElement('label');
    label.htmlFor = `${this.name}-${index}`;
    
    const optionTextSpan = document.createElement('span');
    optionTextSpan.className = 'option-text';
    optionTextSpan.textContent = optionText;
    
    if (!this.preview) {
      optionTextSpan.contentEditable = 'true';
      optionTextSpan.addEventListener('input', () => {
        this.options[index] = optionTextSpan.textContent;
      });

      const removeOptionBtn = document.createElement('button');
      removeOptionBtn.className = 'remove-option';
      removeOptionBtn.textContent = '×';
      removeOptionBtn.type = 'button';
      removeOptionBtn.addEventListener('click', () => {
        this.removeOption(index);
      });

      label.appendChild(optionTextSpan);
      optionRow.appendChild(radio);
      optionRow.appendChild(label);
      optionRow.appendChild(removeOptionBtn);
    } else {
      label.appendChild(optionTextSpan);
      optionRow.appendChild(radio);
      optionRow.appendChild(label);
    }

    body.appendChild(optionRow);
  }

  addOption(optionText) {
    this.options.push(optionText);
    this.initOptions();
  }

  removeOption(index) {
    this.options.splice(index, 1);
    this.initOptions();
  }
}
```

```common/SingleSelectionQuestion.scss
.single-selection-question {
  .q-body {
    .option {
      display: flex;
      align-items: center;
      margin-bottom: $spacing-xs;
      padding: 5px 0;

      input[type="radio"] {
        margin-right: $spacing-xs;
      }

      label {
        flex: 1;
        cursor: pointer;
        
        .option-text {
          padding: 2px 4px;
          border-radius: $border-radius-sm;
          
          &[contenteditable="true"] {
            &:hover {
              background-color: lighten-color(color(question-bg), 5%);
            }
            
            &:focus {
              background-color: color(white);
              outline: 1px solid color(primary);
            }
          }
        }
      }

      .remove-option {
        background-color: color(danger);
        color: color(white);
        border: none;
        border-radius: 50%;
        width: 20px;
        height: 20px;
        font-size: 14px;
        font-weight: bold;
        cursor: pointer;
        margin-left: $spacing-xs;
        display: flex;
        align-items: center;
        justify-content: center;
        transition: background-color 0.3s ease;

        &:hover {
          background-color: color(danger-hover);
        }
      }
    }
  }
}
```

```common/SurveyDesign.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';
import { OpenQuestion } from './OpenQuestion.js';

export class SurveyDesign {
  constructor(formSelector, title) {
    this.formSelector = formSelector;
    this.title = title;
    this.form = document.querySelector(formSelector);
    this.questionCounter = 1;
    this.init();
  }

  init() {
    this.createAddQuestionButton();
    this.createAddSingleButton();
    this.createAddMultiButton();
    this.createAddOpenButton();
    this.createSaveButton();
    this.createPreviewButton();
  }

  createAddQuestionButton() {
    const addQuestionBtn = document.createElement('button');
    addQuestionBtn.textContent = 'Add Question';
    addQuestionBtn.className = 'add-question';
    addQuestionBtn.type = 'button';

    addQuestionBtn.addEventListener('click', () => {
      const randomTitles = ['Question Title', 'Survey Question', 'Form Field', 'Input Question', 'User Query'];
      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;
      const uniqueName = 'question-' + Date.now() + '-' + this.questionCounter;
      
      const question = new Question(randomTitle, uniqueName);
      this.prependQuestion(question);
      
      this.questionCounter++;
    });

    document.body.insertBefore(addQuestionBtn, this.form);
  }

  createAddSingleButton() {
    const addSingleBtn = document.createElement('button');
    addSingleBtn.textContent = 'Add Single Selection';
    addSingleBtn.className = 'add-single';
    addSingleBtn.type = 'button';

    addSingleBtn.addEventListener('click', () => {
      const randomTitles = ['Choice Question', 'Select One', 'Single Choice', 'Pick Option', 'Choose Answer'];
      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;
      const uniqueName = 'single-' + Date.now() + '-' + this.questionCounter;
      
      const randomOptions = [
        ['Option A', 'Option B', 'Option C'],
        ['Yes', 'No', 'Maybe'],
        ['Good', 'Fair', 'Poor'],
        ['Always', 'Sometimes', 'Never'],
        ['Agree', 'Neutral', 'Disagree']
      ];
      const selectedOptions = randomOptions[Math.floor(Math.random() * randomOptions.length)];
      
      const question = new SingleSelectionQuestion(randomTitle, uniqueName, false, selectedOptions);
      this.prependQuestion(question);
      
      this.questionCounter++;
    });

    document.body.insertBefore(addSingleBtn, this.form);
  }

  createAddMultiButton() {
    const addMultiBtn = document.createElement('button');
    addMultiBtn.textContent = 'Add Multi Selection';
    addMultiBtn.className = 'add-multi';
    addMultiBtn.type = 'button';

    addMultiBtn.addEventListener('click', () => {
      const randomTitles = ['Multiple Choice', 'Select All', 'Multi Choice', 'Check Options', 'Choose Multiple'];
      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;
      const uniqueName = 'multi-' + Date.now() + '-' + this.questionCounter;
      
      const randomOptions = [
        ['Option A', 'Option B', 'Option C'],
        ['Red', 'Blue', 'Green'],
        ['Small', 'Medium', 'Large'],
        ['Monday', 'Tuesday', 'Wednesday'],
        ['Basic', 'Standard', 'Premium']
      ];
      const selectedOptions = randomOptions[Math.floor(Math.random() * randomOptions.length)];
      
      const question = new MultiSelectionQuestion(randomTitle, uniqueName, false, selectedOptions);
      this.prependQuestion(question);
      
      this.questionCounter++;
    });

    document.body.insertBefore(addMultiBtn, this.form);
  }

  createAddOpenButton() {
    const addOpenBtn = document.createElement('button');
    addOpenBtn.textContent = 'Add Open Question';
    addOpenBtn.className = 'add-open';
    addOpenBtn.type = 'button';

    addOpenBtn.addEventListener('click', () => {
      const randomTitles = ['Open Question', 'Text Input', 'Free Text', 'Your Answer', 'Comments'];
      const randomTitle = randomTitles[Math.floor(Math.random() * randomTitles.length)] + ' ' + this.questionCounter;
      const uniqueName = 'open-' + Date.now() + '-' + this.questionCounter;
      
      const question = new OpenQuestion(randomTitle, uniqueName);
      this.prependQuestion(question);
      
      this.questionCounter++;
    });

    document.body.insertBefore(addOpenBtn, this.form);
  }

  createSaveButton() {
    const saveBtn = document.createElement('button');
    saveBtn.textContent = 'Save';
    saveBtn.className = 'save';
    saveBtn.type = 'button';

    saveBtn.addEventListener('click', () => {
      this.saveSurveyData();
    });

    document.body.insertBefore(saveBtn, this.form);
  }

  createPreviewButton() {
    const previewBtn = document.createElement('button');
    previewBtn.textContent = 'Preview';
    previewBtn.className = 'preview';
    previewBtn.type = 'button';

    previewBtn.addEventListener('click', () => {
      this.saveSurveyData();
      window.open('preview.html', '_blank');
    });

    document.body.insertBefore(previewBtn, this.form);
  }

  saveSurveyData() {
    const questions = [];
    const questionElements = this.form.querySelectorAll('.q');
    
    questionElements.forEach(questionElement => {
      const title = questionElement.querySelector('.q-title').textContent;
      const name = questionElement.id;
      
      if (questionElement.classList.contains('single-selection-question')) {
        const options = [];
        const optionTexts = questionElement.querySelectorAll('.option-text');
        optionTexts.forEach(optionText => {
          options.push(optionText.textContent);
        });
        
        questions.push({
          className: 'SingleSelectionQuestion',
          title: title,
          name: name,
          options: options
        });
      } else if (questionElement.classList.contains('multi-selection-question')) {
        const options = [];
        const optionTexts = questionElement.querySelectorAll('.option-text');
        optionTexts.forEach(optionText => {
          options.push(optionText.textContent);
        });
        
        questions.push({
          className: 'MultiSelectionQuestion',
          title: title,
          name: name,
          options: options
        });
      } else if (questionElement.classList.contains('open-question')) {
        const multilineCheckbox = questionElement.querySelector('.q-multilines');
        const isMultilines = multilineCheckbox ? multilineCheckbox.checked : false;
        
        questions.push({
          className: 'OpenQuestion',
          title: title,
          name: name,
          isMultilines: isMultilines
        });
      } else {
        questions.push({
          className: 'Question',
          title: title,
          name: name
        });
      }
    });

    const surveyData = {
      title: this.title,
      questions: questions
    };

    localStorage.setItem('data', JSON.stringify(surveyData));
  }

  prependQuestion(question) {
    this.form.prepend(question.root);
  }

  appendQuestion(question) {
    this.form.appendChild(question.root);
  }
}
```

```common/SurveyDesign.scss
.add-question,
.add-single,
.add-multi,
.add-open,
.save,
.preview {
  margin-right: $spacing-xs;
  margin-bottom: $spacing-md;
}
```

```common/SurveyPreview.js
import { Question } from './Question.js';
import { SingleSelectionQuestion } from './SingleSelectionQuestion.js';
import { MultiSelectionQuestion } from './MultiSelectionQuestion.js';
import { OpenQuestion } from './OpenQuestion.js';

export class SurveyPreview {
  constructor(formSelector, title) {
    this.formSelector = formSelector;
    this.title = title;
    this.form = document.querySelector(formSelector);
    this.init();
  }

  init() {
    this.loadSurveyData();
  }

  loadSurveyData() {
    const data = localStorage.getItem('data');
    if (data) {
      const surveyData = JSON.parse(data);
      
      if (surveyData.questions) {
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

  prependQuestion(question) {
    this.form.prepend(question.root);
  }

  appendQuestion(question) {
    this.form.appendChild(question.root);
  }
}
```

```common/SurveyPreview.scss
// SurveyPreview specific styles can be added here if needed
```

```common/config.scss
$colors: (
  primary: #007bff,
  primary-hover: #0056b3,
  text: #333,
  background: #f4f4f4,
  white: white,
  border: #ddd,
  question-bg: #fafafa,
  shadow: rgba(0, 0, 0, 0.1),
  danger: #dc3545,
  danger-hover: #c82333
);

$spacing-xs: 10px;
$spacing-sm: 15px;
$spacing-md: 20px;
$spacing-lg: 30px;

$border-radius-sm: 4px;
$border-radius-md: 6px;
$border-radius-lg: 8px;

@mixin border-default {
  border: 1px solid map-get($colors, border);
}

@mixin border-none {
  border: none;
}

@function color($key) {
  @return map-get($colors, $key);
}

@function lighten-color($color, $amount: 10%) {
  @return lighten($color, $amount);
}

@function darken-color($color, $amount: 10%) {
  @return darken($color, $amount);
}
```

```common.scss
@import 'common/config.scss';
@import 'common/Question.scss';
@import 'common/SingleSelectionQuestion.scss';
@import 'common/MultiSelectionQuestion.scss';
@import 'common/OpenQuestion.scss';
@import 'common/SurveyDesign.scss';
@import 'common/SurveyPreview.scss';

* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

body {
  font-family: Arial, sans-serif;
  line-height: 1.6;
  color: color(text);
  background-color: color(background);
  padding: $spacing-md;
}

form {
  max-width: 500px;
  margin: 0 auto;
  background: color(white);
  padding: $spacing-lg;
  border-radius: $border-radius-lg;
  box-shadow: 0 2px $spacing-xs color(shadow);
}

button {
  background-color: color(primary);
  color: color(white);
  padding: $spacing-xs $spacing-md;
  @include border-none;
  border-radius: $border-radius-sm;
  cursor: pointer;
  font-size: 16px;
  transition: background-color 0.3s ease;

  &:hover {
    background-color: color(primary-hover);
  }
}
```

```design.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Design Page</title>
    <link rel="stylesheet" href="common.scss">
</head>
<body>
    <form></form>
    <script type="module" src="design.js"></script>
</body>
</html>
```

```design.js
import { SurveyDesign } from './common/SurveyDesign.js';

console.log('Design page loaded');

const surveyDesign = new SurveyDesign('form', 'Survey Design');
```

```preview.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Preview Page</title>
    <link rel="stylesheet" href="common.scss">
</head>
<body class="preview">
    <form action="submit">
        <button type="submit">Submit</button>
    </form>
    <script type="module" src="preview.js"></script>
</body>
</html>
```

```preview.js
import { SurveyPreview } from './common/SurveyPreview.js';

console.log('Preview page loaded');

const surveyPreview = new SurveyPreview('form', 'Survey Preview');
```
