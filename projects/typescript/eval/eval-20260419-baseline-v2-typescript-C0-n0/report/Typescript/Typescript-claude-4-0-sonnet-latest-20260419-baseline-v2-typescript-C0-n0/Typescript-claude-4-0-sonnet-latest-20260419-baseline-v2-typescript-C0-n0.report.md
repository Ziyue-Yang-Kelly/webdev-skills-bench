
	  
# Evaluation Report for Typescript
  
* Model: claude-4-0-sonnet-latest


* Tasks: 20
  
* Exported: 2026/04/20 05:16:53
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 25% |
|pass@2 | 25% |
|error@1 | 5% |
|inputTokens|4712|
|outputTokens|1509|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|init|✅ |- | 461 | 102 |
|task-1|✅ |- | 482 | 144 |
|task-2|✅ |- | 511 | 61 |
|task-3|✅ |- | 639 | 163 |
|task-4|✅ |- | 622 | 204 |
|task-5|✅ |- | 631 | 258 |
|task-6|❌ |❌ | 1827 | 679 |

  
## Evaluation Details

### init
				
#### 1st Attempt ✅
        
*Description:*
Create a file at types/setter.ts that exports the following interfaces:
  1. InputSetter:  has type 'input' and string value.
  2. NumberSetter: has type 'number' and number value.
  3. CheckboxSetter: has type 'checkbox' and boolean value.
  4. Setter: includes all the above types.

Add filename after code block.
The filename should appear on the line following the language specifier in your code block.
The existing files: types/setter.ts
        

        
    
*Request (461 inputTokens):*
        
```json
{
  "files": {},
  "type": "init",
  "task": "Create a file at types/setter.ts that exports the following interfaces:\n  1. InputSetter:  has type 'input' and string value.\n  2. NumberSetter: has type 'number' and number value.\n  3. CheckboxSetter: has type 'checkbox' and boolean value.\n  4. Setter: includes all the above types.\n\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: types/setter.ts"
}
```
        
        
*Response (102 outputTokens):*


```ts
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
  
  





			  
			  

### task-1
				
#### 1st Attempt ✅
        
*Description:*
InputSetter、NumberSetter、CheckboxSetter add optional type onChange. onChange is a function type, parameter is the value of the corresponding type and may be undefined,  return type is void.

        

        
    
*Request (482 inputTokens):*
        
```json
{
  "files": {
    "types/setter.ts": "export interface InputSetter {\n  type: 'input';\n  value: string;\n}\n\nexport interface NumberSetter {\n  type: 'number';\n  value: number;\n}\n\nexport interface CheckboxSetter {\n  type: 'checkbox';\n  value: boolean;\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter;"
  },
  "type": "normal",
  "task": "InputSetter、NumberSetter、CheckboxSetter add optional type onChange. onChange is a function type, parameter is the value of the corresponding type and may be undefined,  return type is void.\n"
}
```
        
        
*Response (144 outputTokens):*


```ts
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
  
  





			  
			  

### task-2
				
#### 1st Attempt ✅
        
*Description:*
Create a file at types/setter-check.ts that exports the function isInputSetter to check the Setter is InputSetter.

        

        
    
*Request (511 inputTokens):*
        
```json
{
  "files": {
    "types/setter.ts": "export interface InputSetter {\n  type: 'input';\n  value: string;\n  onChange?: (value: string | undefined) => void;\n}\n\nexport interface NumberSetter {\n  type: 'number';\n  value: number;\n  onChange?: (value: number | undefined) => void;\n}\n\nexport interface CheckboxSetter {\n  type: 'checkbox';\n  value: boolean;\n  onChange?: (value: boolean | undefined) => void;\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter;"
  },
  "type": "normal",
  "task": "Create a file at types/setter-check.ts that exports the function isInputSetter to check the Setter is InputSetter.\n"
}
```
        
        
*Response (61 outputTokens):*


```ts
types/setter-check.ts
import { Setter, InputSetter } from './setter';

export function isInputSetter(setter: Setter): setter is InputSetter {
  return setter.type === 'input';
}
```
  
  





			  
			  

### task-3
				
#### 1st Attempt ✅
        
*Description:*
1. Export interface `BaseSetter`, has `value` and `onChange`, onChange is a function type, parameter is the value of the corresponding type and may be undefined,  return type is void.
2. BaseSetter all types are required.
3. Export type OptionalBaseSetter, has the same type of BaseSetter, but all types are optional.
4. InputSetter、NumberSetter、CheckboxSetter extends OptionalBaseSetter.

        

        
    
*Request (639 inputTokens):*
        
```json
{
  "files": {
    "types/setter-check.ts": "import { Setter, InputSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}",
    "types/setter.ts": "export interface InputSetter {\n  type: 'input';\n  value: string;\n  onChange?: (value: string | undefined) => void;\n}\n\nexport interface NumberSetter {\n  type: 'number';\n  value: number;\n  onChange?: (value: number | undefined) => void;\n}\n\nexport interface CheckboxSetter {\n  type: 'checkbox';\n  value: boolean;\n  onChange?: (value: boolean | undefined) => void;\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter;"
  },
  "type": "normal",
  "task": "1. Export interface `BaseSetter`, has `value` and `onChange`, onChange is a function type, parameter is the value of the corresponding type and may be undefined,  return type is void.\n2. BaseSetter all types are required.\n3. Export type OptionalBaseSetter, has the same type of BaseSetter, but all types are optional.\n4. InputSetter、NumberSetter、CheckboxSetter extends OptionalBaseSetter.\n"
}
```
        
        
*Response (163 outputTokens):*


```ts
types/setter.ts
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
  
  





			  
			  

### task-4
				
#### 1st Attempt ✅
        
*Description:*
In types/setter.ts:
  1. Export type `SetterValueType` that includes primitive string, number, boolean, array, object. Array and Object are strictly of type SetterValueType.
  2. The BaseSetter's value is strictly of type SetterValueType.

        

        
    
*Request (622 inputTokens):*
        
```json
{
  "files": {
    "types/setter-check.ts": "import { Setter, InputSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}",
    "types/setter.ts": "export interface BaseSetter<T> {\n  value: T;\n  onChange: (value: T | undefined) => void;\n}\n\nexport type OptionalBaseSetter<T> = Partial<BaseSetter<T>>;\n\nexport interface InputSetter extends OptionalBaseSetter<string> {\n  type: 'input';\n}\n\nexport interface NumberSetter extends OptionalBaseSetter<number> {\n  type: 'number';\n}\n\nexport interface CheckboxSetter extends OptionalBaseSetter<boolean> {\n  type: 'checkbox';\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter;"
  },
  "type": "normal",
  "task": "In types/setter.ts:\n  1. Export type `SetterValueType` that includes primitive string, number, boolean, array, object. Array and Object are strictly of type SetterValueType.\n  2. The BaseSetter's value is strictly of type SetterValueType.\n"
}
```
        
        
*Response (204 outputTokens):*


```ts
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
```
  
  





			  
			  

### task-5
				
#### 1st Attempt ✅
        
*Description:*
In types/setter.ts create and export a type `ValueSetter`, Dynamically create supported Setter types according to the provided generic type.

        

        
    
*Request (631 inputTokens):*
        
```json
{
  "files": {
    "types/setter-check.ts": "import { Setter, InputSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}",
    "types/setter.ts": "export type SetterValueType = string | number | boolean | SetterValueType[] | { [key: string]: SetterValueType };\n\nexport interface BaseSetter<T extends SetterValueType> {\n  value: T;\n  onChange: (value: T | undefined) => void;\n}\n\nexport type OptionalBaseSetter<T extends SetterValueType> = Partial<BaseSetter<T>>;\n\nexport interface InputSetter extends OptionalBaseSetter<string> {\n  type: 'input';\n}\n\nexport interface NumberSetter extends OptionalBaseSetter<number> {\n  type: 'number';\n}\n\nexport interface CheckboxSetter extends OptionalBaseSetter<boolean> {\n  type: 'checkbox';\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter;"
  },
  "type": "normal",
  "task": "In types/setter.ts create and export a type `ValueSetter`, Dynamically create supported Setter types according to the provided generic type.\n"
}
```
        
        
*Response (258 outputTokens):*


```ts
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

export type ValueSetter<T extends SetterValueType> = T extends string
  ? InputSetter
  : T extends number
  ? NumberSetter
  : T extends boolean
  ? CheckboxSetter
  : never;
```
  
  





			  
			  

### task-6
				
#### 1st Attempt ❌
        
*Description:*
In types/setter.ts: create and export Setter `PasswordSetter` type 'password' and value type string.

        

        
    
*Request (682 inputTokens):*
        
```json
{
  "files": {
    "types/setter-check.ts": "import { Setter, InputSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}",
    "types/setter.ts": "export type SetterValueType = string | number | boolean | SetterValueType[] | { [key: string]: SetterValueType };\n\nexport interface BaseSetter<T extends SetterValueType> {\n  value: T;\n  onChange: (value: T | undefined) => void;\n}\n\nexport type OptionalBaseSetter<T extends SetterValueType> = Partial<BaseSetter<T>>;\n\nexport interface InputSetter extends OptionalBaseSetter<string> {\n  type: 'input';\n}\n\nexport interface NumberSetter extends OptionalBaseSetter<number> {\n  type: 'number';\n}\n\nexport interface CheckboxSetter extends OptionalBaseSetter<boolean> {\n  type: 'checkbox';\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter;\n\nexport type ValueSetter<T extends SetterValueType> = T extends string\n  ? InputSetter\n  : T extends number\n  ? NumberSetter\n  : T extends boolean\n  ? CheckboxSetter\n  : never;"
  },
  "type": "normal",
  "task": "In types/setter.ts: create and export Setter `PasswordSetter` type 'password' and value type string.\n"
}
```
        
        
*Response (290 outputTokens):*


```ts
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

export type Setter = InputSetter | NumberSetter | CheckboxSetter | PasswordSetter;

export type ValueSetter<T extends SetterValueType> = T extends string
  ? InputSetter
  : T extends number
  ? NumberSetter
  : T extends boolean
  ? CheckboxSetter
  : never;
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/typescript@0.0.1 test
> npx @web-bench/test-util 6
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec 
Running 29 tests using 9 workers
  1) [chromium] › test/task-6.spec.js:18:1 › check password  valid ─────────────────────────────────
    Error: expect(received).toBeUndefined()
    Received: "eval/eval-20260419-baseline-v2-typescript-C0-n0/claude-4-0-sonnet-latest/task-6-1/tasks/task-6/case-1.ts(12,3): error TS2322: Type '\"password\"' is not assignable to type '\"input\"'."
      38 |   const res = await executeCaseFile(casePath)
      39 |
    > 40 |   expect(res).toBeUndefined()
         |               ^
      41 | })
      42 | test('check password type invalid', async () => {
      43 |   const casePath = getCasePath('task-6', 'case-2')
        at ./task-6.spec.js:40:15
  1 failed
    [chromium] › test/task-6.spec.js:18:1 › check password  valid ──────────────────────────────────
  28 passed (10.0s)



#### 2nd Attempt ❌
        
*Description:*
In types/setter.ts: create and export Setter `PasswordSetter` type 'password' and value type string.

        

        
    
*Request (1145 inputTokens):*
        
```json
{
  "files": {
    "types/setter-check.ts": "import { Setter, InputSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}",
    "types/setter.ts": "export type SetterValueType = string | number | boolean | SetterValueType[] | { [key: string]: SetterValueType };\n\nexport interface BaseSetter<T extends SetterValueType> {\n  value: T;\n  onChange: (value: T | undefined) => void;\n}\n\nexport type OptionalBaseSetter<T extends SetterValueType> = Partial<BaseSetter<T>>;\n\nexport interface InputSetter extends OptionalBaseSetter<string> {\n  type: 'input';\n}\n\nexport interface NumberSetter extends OptionalBaseSetter<number> {\n  type: 'number';\n}\n\nexport interface CheckboxSetter extends OptionalBaseSetter<boolean> {\n  type: 'checkbox';\n}\n\nexport interface PasswordSetter extends OptionalBaseSetter<string> {\n  type: 'password';\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter | PasswordSetter;\n\nexport type ValueSetter<T extends SetterValueType> = T extends string\n  ? InputSetter\n  : T extends number\n  ? NumberSetter\n  : T extends boolean\n  ? CheckboxSetter\n  : never;"
  },
  "type": "normal",
  "task": "In types/setter.ts: create and export Setter `PasswordSetter` type 'password' and value type string.\n",
  "error": "> @web-bench/typescript@0.0.1 test\n> npx @web-bench/test-util 6\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec \nRunning 29 tests using 9 workers\n  1) [chromium] › test/task-6.spec.js:18:1 › check password  valid ─────────────────────────────────\n    Error: expect(received).toBeUndefined()\n    Received: \"eval/eval-20260419-baseline-v2-typescript-C0-n0/claude-4-0-sonnet-latest/task-6-1/tasks/task-6/case-1.ts(12,3): error TS2322: Type '\\\"password\\\"' is not assignable to type '\\\"input\\\"'.\"\n      38 |   const res = await executeCaseFile(casePath)\n      39 |\n    > 40 |   expect(res).toBeUndefined()\n         |               ^\n      41 | })\n      42 | test('check password type invalid', async () => {\n      43 |   const casePath = getCasePath('task-6', 'case-2')\n        at ./task-6.spec.js:40:15\n  1 failed\n    [chromium] › test/task-6.spec.js:18:1 › check password  valid ──────────────────────────────────\n  28 passed (10.0s)"
}
```
        
        
*Response (389 outputTokens):*


```ts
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

export type Setter = InputSetter | NumberSetter | CheckboxSetter | PasswordSetter;

export type ValueSetter<T extends SetterValueType> = T extends string
  ? InputSetter
  : T extends number
  ? NumberSetter
  : T extends boolean
  ? CheckboxSetter
  : never;
```
  
  

```ts
types/setter-check.ts
import { Setter, InputSetter, PasswordSetter } from './setter';

export function isInputSetter(setter: Setter): setter is InputSetter {
  return setter.type === 'input';
}

export function isPasswordSetter(setter: Setter): setter is PasswordSetter {
  return setter.type === 'password';
}
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/typescript@0.0.1 test
> npx @web-bench/test-util 6
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec 
Running 29 tests using 9 workers
  1) [chromium] › test/task-6.spec.js:18:1 › check password  valid ─────────────────────────────────
    Error: expect(received).toBeUndefined()
    Received: "eval/eval-20260419-baseline-v2-typescript-C0-n0/claude-4-0-sonnet-latest/task-6-2/tasks/task-6/case-1.ts(12,3): error TS2322: Type '\"password\"' is not assignable to type '\"input\"'."
      38 |   const res = await executeCaseFile(casePath)
      39 |
    > 40 |   expect(res).toBeUndefined()
         |               ^
      41 | })
      42 | test('check password type invalid', async () => {
      43 |   const casePath = getCasePath('task-6', 'case-2')
        at ./task-6.spec.js:40:15
  1 failed
    [chromium] › test/task-6.spec.js:18:1 › check password  valid ──────────────────────────────────
  28 passed (11.1s)


			  
			  
