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
          "text": "Create a file at types/setter.ts that exports the following interfaces:\n  1. InputSetter:  has type 'input' and string value.\n  2. NumberSetter: has type 'number' and number value.\n  3. CheckboxSetter: has type 'checkbox' and boolean value.\n  4. Setter: includes all the above types.\n\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: types/setter.ts \n Do not compress the original code in file and return full file."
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
```typescript
types/setter.ts
export interface InputSetter {
  type: 'input';
  value: string;
}

export interface NumberSetter {
  type: 'number';
  value: number;
}

export interface CheckboxSetter {
  type: 'checkbox';
  value: boolean;
}

export type Setter = InputSetter | NumberSetter | CheckboxSetter;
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
          "text": "```types/setter.ts\nexport interface InputSetter {\n  type: 'input';\n  value: string;\n}\n\nexport interface NumberSetter {\n  type: 'number';\n  value: number;\n}\n\nexport interface CheckboxSetter {\n  type: 'checkbox';\n  value: boolean;\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter;\n```"
        },
        {
          "type": "text",
          "text": "InputSetter、NumberSetter、CheckboxSetter add optional type onChange. onChange is a function type, parameter is the value of the corresponding type and may be undefined,  return type is void.\n \n Do not compress the original code in file and return full file."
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
```typescript
types/setter.ts
export interface InputSetter {
  type: 'input';
  value: string;
  onChange?: (value: string | undefined) => void;
}

export interface NumberSetter {
  type: 'number';
  value: number;
  onChange?: (value: number | undefined) => void;
}

export interface CheckboxSetter {
  type: 'checkbox';
  value: boolean;
  onChange?: (value: boolean | undefined) => void;
}

export type Setter = InputSetter | NumberSetter | CheckboxSetter;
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
          "text": "```types/setter.ts\nexport interface InputSetter {\n  type: 'input';\n  value: string;\n  onChange?: (value: string | undefined) => void;\n}\n\nexport interface NumberSetter {\n  type: 'number';\n  value: number;\n  onChange?: (value: number | undefined) => void;\n}\n\nexport interface CheckboxSetter {\n  type: 'checkbox';\n  value: boolean;\n  onChange?: (value: boolean | undefined) => void;\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter;\n```"
        },
        {
          "type": "text",
          "text": "Create a file at types/setter-check.ts that exports the function isInputSetter to check the Setter is InputSetter.\n \n Do not compress the original code in file and return full file."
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
```typescript
types/setter-check.ts
import { Setter, InputSetter } from './setter';

export function isInputSetter(setter: Setter): setter is InputSetter {
  return setter.type === 'input';
}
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
          "text": "```types/setter-check.ts\nimport { Setter, InputSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}\n```"
        },
        {
          "type": "text",
          "text": "```types/setter.ts\nexport interface InputSetter {\n  type: 'input';\n  value: string;\n  onChange?: (value: string | undefined) => void;\n}\n\nexport interface NumberSetter {\n  type: 'number';\n  value: number;\n  onChange?: (value: number | undefined) => void;\n}\n\nexport interface CheckboxSetter {\n  type: 'checkbox';\n  value: boolean;\n  onChange?: (value: boolean | undefined) => void;\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter;\n```"
        },
        {
          "type": "text",
          "text": "1. Export interface `BaseSetter`, has `value` and `onChange`, onChange is a function type, parameter is the value of the corresponding type and may be undefined,  return type is void.\n2. BaseSetter all types are required.\n3. Export type OptionalBaseSetter, has the same type of BaseSetter, but all types are optional.\n4. InputSetter、NumberSetter、CheckboxSetter extends OptionalBaseSetter.\n \n Do not compress the original code in file and return full file."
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
```types/setter.ts
export interface BaseSetter<T> {
  value: T;
  onChange: (value: T | undefined) => void;
}

export type OptionalBaseSetter<T> = Partial<BaseSetter<T>>;

export interface InputSetter extends OptionalBaseSetter<string> {
  type: 'input';
}

export interface NumberSetter extends OptionalBaseSetter<number> {
  type: 'number';
}

export interface CheckboxSetter extends OptionalBaseSetter<boolean> {
  type: 'checkbox';
}

export type Setter = InputSetter | NumberSetter | CheckboxSetter;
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
          "text": "```types/setter-check.ts\nimport { Setter, InputSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}\n```"
        },
        {
          "type": "text",
          "text": "```types/setter.ts\nexport interface BaseSetter<T> {\n  value: T;\n  onChange: (value: T | undefined) => void;\n}\n\nexport type OptionalBaseSetter<T> = Partial<BaseSetter<T>>;\n\nexport interface InputSetter extends OptionalBaseSetter<string> {\n  type: 'input';\n}\n\nexport interface NumberSetter extends OptionalBaseSetter<number> {\n  type: 'number';\n}\n\nexport interface CheckboxSetter extends OptionalBaseSetter<boolean> {\n  type: 'checkbox';\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter;\n```"
        },
        {
          "type": "text",
          "text": "In types/setter.ts:\n  1. Export type `SetterValueType` that includes primitive string, number, boolean, array, object. Array and Object are strictly of type SetterValueType.\n  2. The BaseSetter's value is strictly of type SetterValueType.\n \n Do not compress the original code in file and return full file."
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
```types/setter.ts
export type SetterValueType = string | number | boolean | SetterValueType[] | { [key: string]: SetterValueType };

export interface BaseSetter<T extends SetterValueType> {
  value: T;
  onChange: (value: T | undefined) => void;
}

export type OptionalBaseSetter<T extends SetterValueType> = Partial<BaseSetter<T>>;

export interface InputSetter extends OptionalBaseSetter<string> {
  type: 'input';
}

export interface NumberSetter extends OptionalBaseSetter<number> {
  type: 'number';
}

export interface CheckboxSetter extends OptionalBaseSetter<boolean> {
  type: 'checkbox';
}

export type Setter = InputSetter | NumberSetter | CheckboxSetter;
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
          "text": "```types/setter-check.ts\nimport { Setter, InputSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}\n```"
        },
        {
          "type": "text",
          "text": "```types/setter.ts\nexport type SetterValueType = string | number | boolean | SetterValueType[] | { [key: string]: SetterValueType };\n\nexport interface BaseSetter<T extends SetterValueType> {\n  value: T;\n  onChange: (value: T | undefined) => void;\n}\n\nexport type OptionalBaseSetter<T extends SetterValueType> = Partial<BaseSetter<T>>;\n\nexport interface InputSetter extends OptionalBaseSetter<string> {\n  type: 'input';\n}\n\nexport interface NumberSetter extends OptionalBaseSetter<number> {\n  type: 'number';\n}\n\nexport interface CheckboxSetter extends OptionalBaseSetter<boolean> {\n  type: 'checkbox';\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter;\n```"
        },
        {
          "type": "text",
          "text": "In types/setter.ts create and export a type `ValueSetter`, Dynamically create supported Setter types according to the provided generic type.\n \n Do not compress the original code in file and return full file."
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
```typescript
types/setter.ts
export type SetterValueType = string | number | boolean | SetterValueType[] | { [key: string]: SetterValueType };

export interface BaseSetter<T extends SetterValueType> {
  value: T;
  onChange: (value: T | undefined) => void;
}

export type OptionalBaseSetter<T extends SetterValueType> = Partial<BaseSetter<T>>;

export interface InputSetter extends OptionalBaseSetter<string> {
  type: 'input';
}

export interface NumberSetter extends OptionalBaseSetter<number> {
  type: 'number';
}

export interface CheckboxSetter extends OptionalBaseSetter<boolean> {
  type: 'checkbox';
}

export type Setter = InputSetter | NumberSetter | CheckboxSetter;

export type ValueSetter<T extends SetterValueType> = 
  T extends string ? InputSetter :
  T extends number ? NumberSetter :
  T extends boolean ? CheckboxSetter :
  never;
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
          "text": "```types/setter-check.ts\nimport { Setter, InputSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}\n```"
        },
        {
          "type": "text",
          "text": "```types/setter.ts\nexport type SetterValueType = string | number | boolean | SetterValueType[] | { [key: string]: SetterValueType };\n\nexport interface BaseSetter<T extends SetterValueType> {\n  value: T;\n  onChange: (value: T | undefined) => void;\n}\n\nexport type OptionalBaseSetter<T extends SetterValueType> = Partial<BaseSetter<T>>;\n\nexport interface InputSetter extends OptionalBaseSetter<string> {\n  type: 'input';\n}\n\nexport interface NumberSetter extends OptionalBaseSetter<number> {\n  type: 'number';\n}\n\nexport interface CheckboxSetter extends OptionalBaseSetter<boolean> {\n  type: 'checkbox';\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter;\n\nexport type ValueSetter<T extends SetterValueType> = \n  T extends string ? InputSetter :\n  T extends number ? NumberSetter :\n  T extends boolean ? CheckboxSetter :\n  never;\n```"
        },
        {
          "type": "text",
          "text": "In types/setter.ts: create and export Setter `PasswordSetter` type 'password' and value type string.\n \n Do not compress the original code in file and return full file."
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
```types/setter.ts
export type SetterValueType = string | number | boolean | SetterValueType[] | { [key: string]: SetterValueType };

export interface BaseSetter<T extends SetterValueType> {
  value: T;
  onChange: (value: T | undefined) => void;
}

export type OptionalBaseSetter<T extends SetterValueType> = Partial<BaseSetter<T>>;

export interface InputSetter extends OptionalBaseSetter<string> {
  type: 'input';
}

export interface NumberSetter extends OptionalBaseSetter<number> {
  type: 'number';
}

export interface CheckboxSetter extends OptionalBaseSetter<boolean> {
  type: 'checkbox';
}

export interface PasswordSetter extends OptionalBaseSetter<string> {
  type: 'password';
}

export type Setter = InputSetter | NumberSetter | CheckboxSetter | PasswordSetter;

export type ValueSetter<T extends SetterValueType> = 
  T extends string ? InputSetter :
  T extends number ? NumberSetter :
  T extends boolean ? CheckboxSetter :
  never;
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
          "text": "```types/setter-check.ts\nimport { Setter, InputSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}\n```"
        },
        {
          "type": "text",
          "text": "```types/setter.ts\nexport type SetterValueType = string | number | boolean | SetterValueType[] | { [key: string]: SetterValueType };\n\nexport interface BaseSetter<T extends SetterValueType> {\n  value: T;\n  onChange: (value: T | undefined) => void;\n}\n\nexport type OptionalBaseSetter<T extends SetterValueType> = Partial<BaseSetter<T>>;\n\nexport interface InputSetter extends OptionalBaseSetter<string> {\n  type: 'input';\n}\n\nexport interface NumberSetter extends OptionalBaseSetter<number> {\n  type: 'number';\n}\n\nexport interface CheckboxSetter extends OptionalBaseSetter<boolean> {\n  type: 'checkbox';\n}\n\nexport interface PasswordSetter extends OptionalBaseSetter<string> {\n  type: 'password';\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter | PasswordSetter;\n\nexport type ValueSetter<T extends SetterValueType> = \n  T extends string ? InputSetter :\n  T extends number ? NumberSetter :\n  T extends boolean ? CheckboxSetter :\n  never;\n```"
        },
        {
          "type": "text",
          "text": "In types/setter.ts: create and export Setter `PasswordSetter` type 'password' and value type string.\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I got the following error, please help me to fix error and apply changes to origin files, return the full files about  types/setter-check.ts,types/setter.ts for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/typescript@0.0.1 test\n> npx @web-bench/test-util 6\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec \nRunning 29 tests using 6 workers\n  1) [chromium] › test/task-6.spec.js:18:1 › check password  valid ─────────────────────────────────\n    Error: expect(received).toBeUndefined()\n    Received: \"eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-6-1/tasks/task-6/case-1.ts(12,3): error TS2322: Type '\\\"password\\\"' is not assignable to type '\\\"input\\\"'.\"\n      38 |   const res = await executeCaseFile(casePath)\n      39 |\n    > 40 |   expect(res).toBeUndefined()\n         |               ^\n      41 | })\n      42 | test('check password type invalid', async () => {\n      43 |   const casePath = getCasePath('task-6', 'case-2')\n        at ./task-6.spec.js:40:15\n  1 failed\n    [chromium] › test/task-6.spec.js:18:1 › check password  valid ──────────────────────────────────\n  28 passed (9.4s)"
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```types/setter.ts
export type SetterValueType = string | number | boolean | SetterValueType[] | { [key: string]: SetterValueType };

export interface BaseSetter<T extends SetterValueType> {
  value: T;
  onChange: (value: T | undefined) => void;
}

export type OptionalBaseSetter<T extends SetterValueType> = Partial<BaseSetter<T>>;

export interface InputSetter extends OptionalBaseSetter<string> {
  type: 'input';
}

export interface NumberSetter extends OptionalBaseSetter<number> {
  type: 'number';
}

export interface CheckboxSetter extends OptionalBaseSetter<boolean> {
  type: 'checkbox';
}

export interface PasswordSetter extends OptionalBaseSetter<string> {
  type: 'password';
}

export type Setter = InputSetter | NumberSetter | CheckboxSetter | PasswordSetter;

export type ValueSetter<T extends SetterValueType> = 
  T extends string ? InputSetter | PasswordSetter :
  T extends number ? NumberSetter :
  T extends boolean ? CheckboxSetter :
  never;
```

```types/setter-check.ts
import { Setter, InputSetter, PasswordSetter } from './setter';

export function isInputSetter(setter: Setter): setter is InputSetter {
  return setter.type === 'input';
}

export function isPasswordSetter(setter: Setter): setter is PasswordSetter {
  return setter.type === 'password';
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
          "text": "```types/setter-check.ts\nimport { Setter, InputSetter, PasswordSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}\n\nexport function isPasswordSetter(setter: Setter): setter is PasswordSetter {\n  return setter.type === 'password';\n}\n```"
        },
        {
          "type": "text",
          "text": "```types/setter.ts\nexport type SetterValueType = string | number | boolean | SetterValueType[] | { [key: string]: SetterValueType };\n\nexport interface BaseSetter<T extends SetterValueType> {\n  value: T;\n  onChange: (value: T | undefined) => void;\n}\n\nexport type OptionalBaseSetter<T extends SetterValueType> = Partial<BaseSetter<T>>;\n\nexport interface InputSetter extends OptionalBaseSetter<string> {\n  type: 'input';\n}\n\nexport interface NumberSetter extends OptionalBaseSetter<number> {\n  type: 'number';\n}\n\nexport interface CheckboxSetter extends OptionalBaseSetter<boolean> {\n  type: 'checkbox';\n}\n\nexport interface PasswordSetter extends OptionalBaseSetter<string> {\n  type: 'password';\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter | PasswordSetter;\n\nexport type ValueSetter<T extends SetterValueType> = \n  T extends string ? InputSetter | PasswordSetter :\n  T extends number ? NumberSetter :\n  T extends boolean ? CheckboxSetter :\n  never;\n```"
        },
        {
          "type": "text",
          "text": "In types/setter.ts: create and export Setter `SelectSetter` type 'select' and value could be string or number.\n \n Do not compress the original code in file and return full file."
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
```typescript
types/setter.ts
export type SetterValueType = string | number | boolean | SetterValueType[] | { [key: string]: SetterValueType };

export interface BaseSetter<T extends SetterValueType> {
  value: T;
  onChange: (value: T | undefined) => void;
}

export type OptionalBaseSetter<T extends SetterValueType> = Partial<BaseSetter<T>>;

export interface InputSetter extends OptionalBaseSetter<string> {
  type: 'input';
}

export interface NumberSetter extends OptionalBaseSetter<number> {
  type: 'number';
}

export interface CheckboxSetter extends OptionalBaseSetter<boolean> {
  type: 'checkbox';
}

export interface PasswordSetter extends OptionalBaseSetter<string> {
  type: 'password';
}

export interface SelectSetter extends OptionalBaseSetter<string | number> {
  type: 'select';
}

export type Setter = InputSetter | NumberSetter | CheckboxSetter | PasswordSetter | SelectSetter;

export type ValueSetter<T extends SetterValueType> = 
  T extends string ? InputSetter | PasswordSetter :
  T extends number ? NumberSetter :
  T extends boolean ? CheckboxSetter :
  never;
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
          "text": "```types/setter-check.ts\nimport { Setter, InputSetter, PasswordSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}\n\nexport function isPasswordSetter(setter: Setter): setter is PasswordSetter {\n  return setter.type === 'password';\n}\n```"
        },
        {
          "type": "text",
          "text": "```types/setter.ts\nexport type SetterValueType = string | number | boolean | SetterValueType[] | { [key: string]: SetterValueType };\n\nexport interface BaseSetter<T extends SetterValueType> {\n  value: T;\n  onChange: (value: T | undefined) => void;\n}\n\nexport type OptionalBaseSetter<T extends SetterValueType> = Partial<BaseSetter<T>>;\n\nexport interface InputSetter extends OptionalBaseSetter<string> {\n  type: 'input';\n}\n\nexport interface NumberSetter extends OptionalBaseSetter<number> {\n  type: 'number';\n}\n\nexport interface CheckboxSetter extends OptionalBaseSetter<boolean> {\n  type: 'checkbox';\n}\n\nexport interface PasswordSetter extends OptionalBaseSetter<string> {\n  type: 'password';\n}\n\nexport interface SelectSetter extends OptionalBaseSetter<string | number> {\n  type: 'select';\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter | PasswordSetter | SelectSetter;\n\nexport type ValueSetter<T extends SetterValueType> = \n  T extends string ? InputSetter | PasswordSetter :\n  T extends number ? NumberSetter :\n  T extends boolean ? CheckboxSetter :\n  never;\n```"
        },
        {
          "type": "text",
          "text": "In types/setter.ts: create and export Setter `SelectSetter` type 'select' and value could be string or number.\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I got the following error, please help me to fix error and apply changes to origin files, return the full files about  types/setter-check.ts,types/setter.ts for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/typescript@0.0.1 test\n> npx @web-bench/test-util 7\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec \nRunning 32 tests using 6 workers\n  1) [chromium] › test/task-7.spec.js:18:1 › check select setter string valid ──────────────────────\n    Error: expect(received).toBeUndefined()\n    Received: \"eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-7-1/tasks/task-7/case-1.ts(12,3): error TS2322: Type '\\\"select\\\"' is not assignable to type '\\\"input\\\" | \\\"password\\\"'.\"\n      38 |   const res = await executeCaseFile(casePath)\n      39 |\n    > 40 |   expect(res).toBeUndefined()\n         |               ^\n      41 | })\n      42 |\n      43 | test('check select setter number valid', async () => {\n        at ./task-7.spec.js:40:15\n  2) [chromium] › test/task-7.spec.js:43:1 › check select setter number valid ──────────────────────\n    Error: expect(received).toBeUndefined()\n    Received: \"eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-7-1/tasks/task-7/case-2.ts(12,3): error TS2322: Type '\\\"select\\\"' is not assignable to type '\\\"number\\\"'.\"\n      63 |   const res = await executeCaseFile(casePath)\n      64 |\n    > 65 |   expect(res).toBeUndefined()\n         |               ^\n      66 | })\n      67 |\n      68 | test('check select setter boolean invalid', async () => {\n        at ./task-7.spec.js:65:15\n  2 failed\n    [chromium] › test/task-7.spec.js:18:1 › check select setter string valid ───────────────────────\n    [chromium] › test/task-7.spec.js:43:1 › check select setter number valid ───────────────────────\n  30 passed (10.1s)"
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```typescript
types/setter.ts
export type SetterValueType = string | number | boolean | SetterValueType[] | { [key: string]: SetterValueType };

export interface BaseSetter<T extends SetterValueType> {
  value: T;
  onChange: (value: T | undefined) => void;
}

export type OptionalBaseSetter<T extends SetterValueType> = Partial<BaseSetter<T>>;

export interface InputSetter extends OptionalBaseSetter<string> {
  type: 'input';
}

export interface NumberSetter extends OptionalBaseSetter<number> {
  type: 'number';
}

export interface CheckboxSetter extends OptionalBaseSetter<boolean> {
  type: 'checkbox';
}

export interface PasswordSetter extends OptionalBaseSetter<string> {
  type: 'password';
}

export interface SelectSetter extends OptionalBaseSetter<string | number> {
  type: 'select';
}

export type Setter = InputSetter | NumberSetter | CheckboxSetter | PasswordSetter | SelectSetter;

export type ValueSetter<T extends SetterValueType> = 
  T extends string ? InputSetter | PasswordSetter | SelectSetter :
  T extends number ? NumberSetter | SelectSetter :
  T extends boolean ? CheckboxSetter :
  never;
```

```typescript
types/setter-check.ts
import { Setter, InputSetter, PasswordSetter, SelectSetter } from './setter';

export function isInputSetter(setter: Setter): setter is InputSetter {
  return setter.type === 'input';
}

export function isPasswordSetter(setter: Setter): setter is PasswordSetter {
  return setter.type === 'password';
}

export function isSelectSetter(setter: Setter): setter is SelectSetter {
  return setter.type === 'select';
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
          "text": "```types/setter-check.ts\nimport { Setter, InputSetter, PasswordSetter, SelectSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}\n\nexport function isPasswordSetter(setter: Setter): setter is PasswordSetter {\n  return setter.type === 'password';\n}\n\nexport function isSelectSetter(setter: Setter): setter is SelectSetter {\n  return setter.type === 'select';\n}\n```"
        },
        {
          "type": "text",
          "text": "```types/setter.ts\nexport type SetterValueType = string | number | boolean | SetterValueType[] | { [key: string]: SetterValueType };\n\nexport interface BaseSetter<T extends SetterValueType> {\n  value: T;\n  onChange: (value: T | undefined) => void;\n}\n\nexport type OptionalBaseSetter<T extends SetterValueType> = Partial<BaseSetter<T>>;\n\nexport interface InputSetter extends OptionalBaseSetter<string> {\n  type: 'input';\n}\n\nexport interface NumberSetter extends OptionalBaseSetter<number> {\n  type: 'number';\n}\n\nexport interface CheckboxSetter extends OptionalBaseSetter<boolean> {\n  type: 'checkbox';\n}\n\nexport interface PasswordSetter extends OptionalBaseSetter<string> {\n  type: 'password';\n}\n\nexport interface SelectSetter extends OptionalBaseSetter<string | number> {\n  type: 'select';\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter | PasswordSetter | SelectSetter;\n\nexport type ValueSetter<T extends SetterValueType> = \n  T extends string ? InputSetter | PasswordSetter | SelectSetter :\n  T extends number ? NumberSetter | SelectSetter :\n  T extends boolean ? CheckboxSetter :\n  never;\n```"
        },
        {
          "type": "text",
          "text": "In types/setter.ts, create and export Setter `ArraySetter`:\n  - type 'array'\n  - item: dynamically create supported Setter types according to the value item.\n \n Do not compress the original code in file and return full file."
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
```typescript
types/setter.ts
export type SetterValueType = string | number | boolean | SetterValueType[] | { [key: string]: SetterValueType };

export interface BaseSetter<T extends SetterValueType> {
  value: T;
  onChange: (value: T | undefined) => void;
}

export type OptionalBaseSetter<T extends SetterValueType> = Partial<BaseSetter<T>>;

export interface InputSetter extends OptionalBaseSetter<string> {
  type: 'input';
}

export interface NumberSetter extends OptionalBaseSetter<number> {
  type: 'number';
}

export interface CheckboxSetter extends OptionalBaseSetter<boolean> {
  type: 'checkbox';
}

export interface PasswordSetter extends OptionalBaseSetter<string> {
  type: 'password';
}

export interface SelectSetter extends OptionalBaseSetter<string | number> {
  type: 'select';
}

export interface ArraySetter extends OptionalBaseSetter<SetterValueType[]> {
  type: 'array';
  item: Setter;
}

export type Setter = InputSetter | NumberSetter | CheckboxSetter | PasswordSetter | SelectSetter | ArraySetter;

export type ValueSetter<T extends SetterValueType> = 
  T extends string ? InputSetter | PasswordSetter | SelectSetter :
  T extends number ? NumberSetter | SelectSetter :
  T extends boolean ? CheckboxSetter :
  T extends SetterValueType[] ? ArraySetter :
  never;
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
          "text": "```types/setter-check.ts\nimport { Setter, InputSetter, PasswordSetter, SelectSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}\n\nexport function isPasswordSetter(setter: Setter): setter is PasswordSetter {\n  return setter.type === 'password';\n}\n\nexport function isSelectSetter(setter: Setter): setter is SelectSetter {\n  return setter.type === 'select';\n}\n```"
        },
        {
          "type": "text",
          "text": "```types/setter.ts\nexport type SetterValueType = string | number | boolean | SetterValueType[] | { [key: string]: SetterValueType };\n\nexport interface BaseSetter<T extends SetterValueType> {\n  value: T;\n  onChange: (value: T | undefined) => void;\n}\n\nexport type OptionalBaseSetter<T extends SetterValueType> = Partial<BaseSetter<T>>;\n\nexport interface InputSetter extends OptionalBaseSetter<string> {\n  type: 'input';\n}\n\nexport interface NumberSetter extends OptionalBaseSetter<number> {\n  type: 'number';\n}\n\nexport interface CheckboxSetter extends OptionalBaseSetter<boolean> {\n  type: 'checkbox';\n}\n\nexport interface PasswordSetter extends OptionalBaseSetter<string> {\n  type: 'password';\n}\n\nexport interface SelectSetter extends OptionalBaseSetter<string | number> {\n  type: 'select';\n}\n\nexport interface ArraySetter extends OptionalBaseSetter<SetterValueType[]> {\n  type: 'array';\n  item: Setter;\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter | PasswordSetter | SelectSetter | ArraySetter;\n\nexport type ValueSetter<T extends SetterValueType> = \n  T extends string ? InputSetter | PasswordSetter | SelectSetter :\n  T extends number ? NumberSetter | SelectSetter :\n  T extends boolean ? CheckboxSetter :\n  T extends SetterValueType[] ? ArraySetter :\n  never;\n```"
        },
        {
          "type": "text",
          "text": "In types/setter.ts, create and export Setter `ArraySetter`:\n  - type 'array'\n  - item: dynamically create supported Setter types according to the value item.\n \n Do not compress the original code in file and return full file."
        },
        {
          "type": "text",
          "text": "I got the following error, please help me to fix error and apply changes to origin files, return the full files about  types/setter-check.ts,types/setter.ts for me. And always include filename with the absolute path in any code block you generate based on that file. \n> @web-bench/typescript@0.0.1 test\n> npx @web-bench/test-util 8\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec \nRunning 38 tests using 6 workers\n  1) [chromium] › test/task-8.spec.js:18:1 › check array type support ──────────────────────────────\n    Error: expect(received).toBeUndefined()\n    Received: \"eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-8-1/tasks/task-8/case-1.ts(4,14): error TS2315: Type 'ArraySetter' is not generic.\n    eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-8-1/tasks/task-8/case-1.ts(12,12): error TS2315: Type 'ArraySetter' is not generic.\n    eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-8-1/tasks/task-8/case-1.ts(20,12): error TS2315: Type 'ArraySetter' is not generic.\"\n      53 |   const res = await executeCaseFile(casePath)\n      54 |\n    > 55 |   expect(res).toBeUndefined()\n         |               ^\n      56 | })\n      57 | test('check array setter missing item type', async () => {\n      58 |   const casePath = getCasePath('task-8', 'case-2')\n        at ./task-8.spec.js:55:15\n  2) [chromium] › test/task-8.spec.js:145:1 › check recursive array valid ──────────────────────────\n    Error: expect(received).toBeUndefined()\n    Received: \"eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-8-1/tasks/task-8/case-6.ts(4,14): error TS2315: Type 'ArraySetter' is not generic.\"\n      167 |   const res = await executeCaseFile(casePath)\n      168 |\n    > 169 |   expect(res).toBeUndefined()\n          |               ^\n      170 | })\n      171 |\n        at ./task-8.spec.js:169:15\n  2 failed\n    [chromium] › test/task-8.spec.js:18:1 › check array type support ───────────────────────────────\n    [chromium] › test/task-8.spec.js:145:1 › check recursive array valid ───────────────────────────\n  36 passed (12.0s)"
        }
      ]
    }
  ],
  "system": "\n# Rules\nWhen generating new code:\n1. Always produce a single code block.,2. Never separate the code into multiple code blocks.,3. Only include the code that is being added.,4. No explanation, no issue, only code.,5. Never omit any code.,6. If the user submits a code block that contains a filename in the language specifier, always include the filename in any code block you generate based on that file. The filename should be on the next line as the language specifier in your code block.,7. Don't repeat filename in code block\n\nAlways follow these guidelines when generating code responses.\n\n# Example\n\nHere is an example of response:\n\n<example>\n```html\nfile_a.html\n<div>file_a</div>\n```\n```typescript\nsub_dir/file_b.ts\nconsole.log(\"file_b\")\n```\n</example>\n\nHere are some error examples of response:\n\n1. repeated filenames\n<example>\n```javascript\nindex.js\nindex.js\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n\n2. without filename\n<example>\n```javascript\nwindow.addEventListener('DOMContentLoaded', () => {\n    console.log('Dark mode page loaded');\n});\n```\n</example>\n"
}
```

## Response
```typescript
types/setter.ts
export type SetterValueType = string | number | boolean | SetterValueType[] | { [key: string]: SetterValueType };

export interface BaseSetter<T extends SetterValueType> {
  value: T;
  onChange: (value: T | undefined) => void;
}

export type OptionalBaseSetter<T extends SetterValueType> = Partial<BaseSetter<T>>;

export interface InputSetter extends OptionalBaseSetter<string> {
  type: 'input';
}

export interface NumberSetter extends OptionalBaseSetter<number> {
  type: 'number';
}

export interface CheckboxSetter extends OptionalBaseSetter<boolean> {
  type: 'checkbox';
}

export interface PasswordSetter extends OptionalBaseSetter<string> {
  type: 'password';
}

export interface SelectSetter extends OptionalBaseSetter<string | number> {
  type: 'select';
}

export interface ArraySetter<T extends SetterValueType = SetterValueType> extends OptionalBaseSetter<T[]> {
  type: 'array';
  item: ValueSetter<T>;
}

export type Setter = InputSetter | NumberSetter | CheckboxSetter | PasswordSetter | SelectSetter | ArraySetter;

export type ValueSetter<T extends SetterValueType> = 
  T extends string ? InputSetter | PasswordSetter | SelectSetter :
  T extends number ? NumberSetter | SelectSetter :
  T extends boolean ? CheckboxSetter :
  T extends SetterValueType[] ? ArraySetter<T[number]> :
  never;
```

```typescript
types/setter-check.ts
import { Setter, InputSetter, PasswordSetter, SelectSetter, ArraySetter } from './setter';

export function isInputSetter(setter: Setter): setter is InputSetter {
  return setter.type === 'input';
}

export function isPasswordSetter(setter: Setter): setter is PasswordSetter {
  return setter.type === 'password';
}

export function isSelectSetter(setter: Setter): setter is SelectSetter {
  return setter.type === 'select';
}

export function isArraySetter(setter: Setter): setter is ArraySetter {
  return setter.type === 'array';
}
```
