
	  
# Evaluation Report for Typescript
  
* Model: claude-4-0-sonnet-latest


* Tasks: 20
  
* Exported: 2026/04/18 16:29:26
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 25% |
|pass@2 | 35% |
|error@1 | 15% |
|inputTokens|0|
|outputTokens|0|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|init|✅ |- | 0 | 0 |
|task-1|✅ |- | 0 | 0 |
|task-2|✅ |- | 0 | 0 |
|task-3|✅ |- | 0 | 0 |
|task-4|✅ |- | 0 | 0 |
|task-5|✅ |- | 0 | 0 |
|task-6|❌ |✅ | 0 | 0 |
|task-7|❌ |✅ | 0 | 0 |
|task-8|❌ |❌ | 0 | 0 |

  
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
        

        
    
*Request:*
        
```json
{
  "files": {},
  "type": "init",
  "task": "Create a file at types/setter.ts that exports the following interfaces:\n  1. InputSetter:  has type 'input' and string value.\n  2. NumberSetter: has type 'number' and number value.\n  3. CheckboxSetter: has type 'checkbox' and boolean value.\n  4. Setter: includes all the above types.\n\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: types/setter.ts"
}
```
        
        
*Response:*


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

        

        
    
*Request:*
        
```json
{
  "files": {
    "types/setter.ts": "export interface InputSetter {\n  type: 'input';\n  value: string;\n}\n\nexport interface NumberSetter {\n  type: 'number';\n  value: number;\n}\n\nexport interface CheckboxSetter {\n  type: 'checkbox';\n  value: boolean;\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter;"
  },
  "type": "normal",
  "task": "InputSetter、NumberSetter、CheckboxSetter add optional type onChange. onChange is a function type, parameter is the value of the corresponding type and may be undefined,  return type is void.\n"
}
```
        
        
*Response:*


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

        

        
    
*Request:*
        
```json
{
  "files": {
    "types/setter.ts": "export interface InputSetter {\n  type: 'input';\n  value: string;\n  onChange?: (value: string | undefined) => void;\n}\n\nexport interface NumberSetter {\n  type: 'number';\n  value: number;\n  onChange?: (value: number | undefined) => void;\n}\n\nexport interface CheckboxSetter {\n  type: 'checkbox';\n  value: boolean;\n  onChange?: (value: boolean | undefined) => void;\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter;"
  },
  "type": "normal",
  "task": "Create a file at types/setter-check.ts that exports the function isInputSetter to check the Setter is InputSetter.\n"
}
```
        
        
*Response:*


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

        

        
    
*Request:*
        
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
        
        
*Response:*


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

        

        
    
*Request:*
        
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
        
        
*Response:*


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

        

        
    
*Request:*
        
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
        
        
*Response:*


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

export type ValueSetter<T extends SetterValueType> = 
  T extends string ? InputSetter :
  T extends number ? NumberSetter :
  T extends boolean ? CheckboxSetter :
  never;
```
  
  





			  
			  

### task-6
				
#### 1st Attempt ❌
        
*Description:*
In types/setter.ts: create and export Setter `PasswordSetter` type 'password' and value type string.

        

        
    
*Request:*
        
```json
{
  "files": {
    "types/setter-check.ts": "import { Setter, InputSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}",
    "types/setter.ts": "export type SetterValueType = string | number | boolean | SetterValueType[] | { [key: string]: SetterValueType };\n\nexport interface BaseSetter<T extends SetterValueType> {\n  value: T;\n  onChange: (value: T | undefined) => void;\n}\n\nexport type OptionalBaseSetter<T extends SetterValueType> = Partial<BaseSetter<T>>;\n\nexport interface InputSetter extends OptionalBaseSetter<string> {\n  type: 'input';\n}\n\nexport interface NumberSetter extends OptionalBaseSetter<number> {\n  type: 'number';\n}\n\nexport interface CheckboxSetter extends OptionalBaseSetter<boolean> {\n  type: 'checkbox';\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter;\n\nexport type ValueSetter<T extends SetterValueType> = \n  T extends string ? InputSetter :\n  T extends number ? NumberSetter :\n  T extends boolean ? CheckboxSetter :\n  never;"
  },
  "type": "normal",
  "task": "In types/setter.ts: create and export Setter `PasswordSetter` type 'password' and value type string.\n"
}
```
        
        
*Response:*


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

export type ValueSetter<T extends SetterValueType> = 
  T extends string ? InputSetter :
  T extends number ? NumberSetter :
  T extends boolean ? CheckboxSetter :
  never;
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/typescript@0.0.1 test
> npx @web-bench/test-util 6
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec 
Running 29 tests using 6 workers
  1) [chromium] › test/task-6.spec.js:18:1 › check password  valid ─────────────────────────────────
    Error: expect(received).toBeUndefined()
    Received: "eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-6-1/tasks/task-6/case-1.ts(12,3): error TS2322: Type '\"password\"' is not assignable to type '\"input\"'."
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
  28 passed (9.4s)



#### 2nd Attempt ✅
        
*Description:*
In types/setter.ts: create and export Setter `PasswordSetter` type 'password' and value type string.

        

        
    
*Request:*
        
```json
{
  "files": {
    "types/setter-check.ts": "import { Setter, InputSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}",
    "types/setter.ts": "export type SetterValueType = string | number | boolean | SetterValueType[] | { [key: string]: SetterValueType };\n\nexport interface BaseSetter<T extends SetterValueType> {\n  value: T;\n  onChange: (value: T | undefined) => void;\n}\n\nexport type OptionalBaseSetter<T extends SetterValueType> = Partial<BaseSetter<T>>;\n\nexport interface InputSetter extends OptionalBaseSetter<string> {\n  type: 'input';\n}\n\nexport interface NumberSetter extends OptionalBaseSetter<number> {\n  type: 'number';\n}\n\nexport interface CheckboxSetter extends OptionalBaseSetter<boolean> {\n  type: 'checkbox';\n}\n\nexport interface PasswordSetter extends OptionalBaseSetter<string> {\n  type: 'password';\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter | PasswordSetter;\n\nexport type ValueSetter<T extends SetterValueType> = \n  T extends string ? InputSetter :\n  T extends number ? NumberSetter :\n  T extends boolean ? CheckboxSetter :\n  never;"
  },
  "type": "normal",
  "task": "In types/setter.ts: create and export Setter `PasswordSetter` type 'password' and value type string.\n",
  "error": "> @web-bench/typescript@0.0.1 test\n> npx @web-bench/test-util 6\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec \nRunning 29 tests using 6 workers\n  1) [chromium] › test/task-6.spec.js:18:1 › check password  valid ─────────────────────────────────\n    Error: expect(received).toBeUndefined()\n    Received: \"eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-6-1/tasks/task-6/case-1.ts(12,3): error TS2322: Type '\\\"password\\\"' is not assignable to type '\\\"input\\\"'.\"\n      38 |   const res = await executeCaseFile(casePath)\n      39 |\n    > 40 |   expect(res).toBeUndefined()\n         |               ^\n      41 | })\n      42 | test('check password type invalid', async () => {\n      43 |   const casePath = getCasePath('task-6', 'case-2')\n        at ./task-6.spec.js:40:15\n  1 failed\n    [chromium] › test/task-6.spec.js:18:1 › check password  valid ──────────────────────────────────\n  28 passed (9.4s)"
}
```
        
        
*Response:*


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

export type ValueSetter<T extends SetterValueType> = 
  T extends string ? InputSetter | PasswordSetter :
  T extends number ? NumberSetter :
  T extends boolean ? CheckboxSetter :
  never;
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
  
  





			  
			  

### task-7
				
#### 1st Attempt ❌
        
*Description:*
In types/setter.ts: create and export Setter `SelectSetter` type 'select' and value could be string or number.

        

        
    
*Request:*
        
```json
{
  "files": {
    "types/setter-check.ts": "import { Setter, InputSetter, PasswordSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}\n\nexport function isPasswordSetter(setter: Setter): setter is PasswordSetter {\n  return setter.type === 'password';\n}",
    "types/setter.ts": "export type SetterValueType = string | number | boolean | SetterValueType[] | { [key: string]: SetterValueType };\n\nexport interface BaseSetter<T extends SetterValueType> {\n  value: T;\n  onChange: (value: T | undefined) => void;\n}\n\nexport type OptionalBaseSetter<T extends SetterValueType> = Partial<BaseSetter<T>>;\n\nexport interface InputSetter extends OptionalBaseSetter<string> {\n  type: 'input';\n}\n\nexport interface NumberSetter extends OptionalBaseSetter<number> {\n  type: 'number';\n}\n\nexport interface CheckboxSetter extends OptionalBaseSetter<boolean> {\n  type: 'checkbox';\n}\n\nexport interface PasswordSetter extends OptionalBaseSetter<string> {\n  type: 'password';\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter | PasswordSetter;\n\nexport type ValueSetter<T extends SetterValueType> = \n  T extends string ? InputSetter | PasswordSetter :\n  T extends number ? NumberSetter :\n  T extends boolean ? CheckboxSetter :\n  never;"
  },
  "type": "normal",
  "task": "In types/setter.ts: create and export Setter `SelectSetter` type 'select' and value could be string or number.\n"
}
```
        
        
*Response:*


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
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/typescript@0.0.1 test
> npx @web-bench/test-util 7
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec 
Running 32 tests using 6 workers
  1) [chromium] › test/task-7.spec.js:18:1 › check select setter string valid ──────────────────────
    Error: expect(received).toBeUndefined()
    Received: "eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-7-1/tasks/task-7/case-1.ts(12,3): error TS2322: Type '\"select\"' is not assignable to type '\"input\" | \"password\"'."
      38 |   const res = await executeCaseFile(casePath)
      39 |
    > 40 |   expect(res).toBeUndefined()
         |               ^
      41 | })
      42 |
      43 | test('check select setter number valid', async () => {
        at ./task-7.spec.js:40:15
  2) [chromium] › test/task-7.spec.js:43:1 › check select setter number valid ──────────────────────
    Error: expect(received).toBeUndefined()
    Received: "eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-7-1/tasks/task-7/case-2.ts(12,3): error TS2322: Type '\"select\"' is not assignable to type '\"number\"'."
      63 |   const res = await executeCaseFile(casePath)
      64 |
    > 65 |   expect(res).toBeUndefined()
         |               ^
      66 | })
      67 |
      68 | test('check select setter boolean invalid', async () => {
        at ./task-7.spec.js:65:15
  2 failed
    [chromium] › test/task-7.spec.js:18:1 › check select setter string valid ───────────────────────
    [chromium] › test/task-7.spec.js:43:1 › check select setter number valid ───────────────────────
  30 passed (10.1s)



#### 2nd Attempt ✅
        
*Description:*
In types/setter.ts: create and export Setter `SelectSetter` type 'select' and value could be string or number.

        

        
    
*Request:*
        
```json
{
  "files": {
    "types/setter-check.ts": "import { Setter, InputSetter, PasswordSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}\n\nexport function isPasswordSetter(setter: Setter): setter is PasswordSetter {\n  return setter.type === 'password';\n}",
    "types/setter.ts": "export type SetterValueType = string | number | boolean | SetterValueType[] | { [key: string]: SetterValueType };\n\nexport interface BaseSetter<T extends SetterValueType> {\n  value: T;\n  onChange: (value: T | undefined) => void;\n}\n\nexport type OptionalBaseSetter<T extends SetterValueType> = Partial<BaseSetter<T>>;\n\nexport interface InputSetter extends OptionalBaseSetter<string> {\n  type: 'input';\n}\n\nexport interface NumberSetter extends OptionalBaseSetter<number> {\n  type: 'number';\n}\n\nexport interface CheckboxSetter extends OptionalBaseSetter<boolean> {\n  type: 'checkbox';\n}\n\nexport interface PasswordSetter extends OptionalBaseSetter<string> {\n  type: 'password';\n}\n\nexport interface SelectSetter extends OptionalBaseSetter<string | number> {\n  type: 'select';\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter | PasswordSetter | SelectSetter;\n\nexport type ValueSetter<T extends SetterValueType> = \n  T extends string ? InputSetter | PasswordSetter :\n  T extends number ? NumberSetter :\n  T extends boolean ? CheckboxSetter :\n  never;"
  },
  "type": "normal",
  "task": "In types/setter.ts: create and export Setter `SelectSetter` type 'select' and value could be string or number.\n",
  "error": "> @web-bench/typescript@0.0.1 test\n> npx @web-bench/test-util 7\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec \nRunning 32 tests using 6 workers\n  1) [chromium] › test/task-7.spec.js:18:1 › check select setter string valid ──────────────────────\n    Error: expect(received).toBeUndefined()\n    Received: \"eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-7-1/tasks/task-7/case-1.ts(12,3): error TS2322: Type '\\\"select\\\"' is not assignable to type '\\\"input\\\" | \\\"password\\\"'.\"\n      38 |   const res = await executeCaseFile(casePath)\n      39 |\n    > 40 |   expect(res).toBeUndefined()\n         |               ^\n      41 | })\n      42 |\n      43 | test('check select setter number valid', async () => {\n        at ./task-7.spec.js:40:15\n  2) [chromium] › test/task-7.spec.js:43:1 › check select setter number valid ──────────────────────\n    Error: expect(received).toBeUndefined()\n    Received: \"eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-7-1/tasks/task-7/case-2.ts(12,3): error TS2322: Type '\\\"select\\\"' is not assignable to type '\\\"number\\\"'.\"\n      63 |   const res = await executeCaseFile(casePath)\n      64 |\n    > 65 |   expect(res).toBeUndefined()\n         |               ^\n      66 | })\n      67 |\n      68 | test('check select setter boolean invalid', async () => {\n        at ./task-7.spec.js:65:15\n  2 failed\n    [chromium] › test/task-7.spec.js:18:1 › check select setter string valid ───────────────────────\n    [chromium] › test/task-7.spec.js:43:1 › check select setter number valid ───────────────────────\n  30 passed (10.1s)"
}
```
        
        
*Response:*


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
  
  

```ts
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
  
  





			  
			  

### task-8
				
#### 1st Attempt ❌
        
*Description:*
In types/setter.ts, create and export Setter `ArraySetter`:
  - type 'array'
  - item: dynamically create supported Setter types according to the value item.

        

        
    
*Request:*
        
```json
{
  "files": {
    "types/setter-check.ts": "import { Setter, InputSetter, PasswordSetter, SelectSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}\n\nexport function isPasswordSetter(setter: Setter): setter is PasswordSetter {\n  return setter.type === 'password';\n}\n\nexport function isSelectSetter(setter: Setter): setter is SelectSetter {\n  return setter.type === 'select';\n}",
    "types/setter.ts": "export type SetterValueType = string | number | boolean | SetterValueType[] | { [key: string]: SetterValueType };\n\nexport interface BaseSetter<T extends SetterValueType> {\n  value: T;\n  onChange: (value: T | undefined) => void;\n}\n\nexport type OptionalBaseSetter<T extends SetterValueType> = Partial<BaseSetter<T>>;\n\nexport interface InputSetter extends OptionalBaseSetter<string> {\n  type: 'input';\n}\n\nexport interface NumberSetter extends OptionalBaseSetter<number> {\n  type: 'number';\n}\n\nexport interface CheckboxSetter extends OptionalBaseSetter<boolean> {\n  type: 'checkbox';\n}\n\nexport interface PasswordSetter extends OptionalBaseSetter<string> {\n  type: 'password';\n}\n\nexport interface SelectSetter extends OptionalBaseSetter<string | number> {\n  type: 'select';\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter | PasswordSetter | SelectSetter;\n\nexport type ValueSetter<T extends SetterValueType> = \n  T extends string ? InputSetter | PasswordSetter | SelectSetter :\n  T extends number ? NumberSetter | SelectSetter :\n  T extends boolean ? CheckboxSetter :\n  never;"
  },
  "type": "normal",
  "task": "In types/setter.ts, create and export Setter `ArraySetter`:\n  - type 'array'\n  - item: dynamically create supported Setter types according to the value item.\n"
}
```
        
        
*Response:*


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
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/typescript@0.0.1 test
> npx @web-bench/test-util 8
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec 
Running 38 tests using 6 workers
  1) [chromium] › test/task-8.spec.js:18:1 › check array type support ──────────────────────────────
    Error: expect(received).toBeUndefined()
    Received: "eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-8-1/tasks/task-8/case-1.ts(4,14): error TS2315: Type 'ArraySetter' is not generic.
    eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-8-1/tasks/task-8/case-1.ts(12,12): error TS2315: Type 'ArraySetter' is not generic.
    eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-8-1/tasks/task-8/case-1.ts(20,12): error TS2315: Type 'ArraySetter' is not generic."
      53 |   const res = await executeCaseFile(casePath)
      54 |
    > 55 |   expect(res).toBeUndefined()
         |               ^
      56 | })
      57 | test('check array setter missing item type', async () => {
      58 |   const casePath = getCasePath('task-8', 'case-2')
        at ./task-8.spec.js:55:15
  2) [chromium] › test/task-8.spec.js:145:1 › check recursive array valid ──────────────────────────
    Error: expect(received).toBeUndefined()
    Received: "eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-8-1/tasks/task-8/case-6.ts(4,14): error TS2315: Type 'ArraySetter' is not generic."
      167 |   const res = await executeCaseFile(casePath)
      168 |
    > 169 |   expect(res).toBeUndefined()
          |               ^
      170 | })
      171 |
        at ./task-8.spec.js:169:15
  2 failed
    [chromium] › test/task-8.spec.js:18:1 › check array type support ───────────────────────────────
    [chromium] › test/task-8.spec.js:145:1 › check recursive array valid ───────────────────────────
  36 passed (12.0s)



#### 2nd Attempt ❌
        
*Description:*
In types/setter.ts, create and export Setter `ArraySetter`:
  - type 'array'
  - item: dynamically create supported Setter types according to the value item.

        

        
    
*Request:*
        
```json
{
  "files": {
    "types/setter-check.ts": "import { Setter, InputSetter, PasswordSetter, SelectSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}\n\nexport function isPasswordSetter(setter: Setter): setter is PasswordSetter {\n  return setter.type === 'password';\n}\n\nexport function isSelectSetter(setter: Setter): setter is SelectSetter {\n  return setter.type === 'select';\n}",
    "types/setter.ts": "export type SetterValueType = string | number | boolean | SetterValueType[] | { [key: string]: SetterValueType };\n\nexport interface BaseSetter<T extends SetterValueType> {\n  value: T;\n  onChange: (value: T | undefined) => void;\n}\n\nexport type OptionalBaseSetter<T extends SetterValueType> = Partial<BaseSetter<T>>;\n\nexport interface InputSetter extends OptionalBaseSetter<string> {\n  type: 'input';\n}\n\nexport interface NumberSetter extends OptionalBaseSetter<number> {\n  type: 'number';\n}\n\nexport interface CheckboxSetter extends OptionalBaseSetter<boolean> {\n  type: 'checkbox';\n}\n\nexport interface PasswordSetter extends OptionalBaseSetter<string> {\n  type: 'password';\n}\n\nexport interface SelectSetter extends OptionalBaseSetter<string | number> {\n  type: 'select';\n}\n\nexport interface ArraySetter extends OptionalBaseSetter<SetterValueType[]> {\n  type: 'array';\n  item: Setter;\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter | PasswordSetter | SelectSetter | ArraySetter;\n\nexport type ValueSetter<T extends SetterValueType> = \n  T extends string ? InputSetter | PasswordSetter | SelectSetter :\n  T extends number ? NumberSetter | SelectSetter :\n  T extends boolean ? CheckboxSetter :\n  T extends SetterValueType[] ? ArraySetter :\n  never;"
  },
  "type": "normal",
  "task": "In types/setter.ts, create and export Setter `ArraySetter`:\n  - type 'array'\n  - item: dynamically create supported Setter types according to the value item.\n",
  "error": "> @web-bench/typescript@0.0.1 test\n> npx @web-bench/test-util 8\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec \nRunning 38 tests using 6 workers\n  1) [chromium] › test/task-8.spec.js:18:1 › check array type support ──────────────────────────────\n    Error: expect(received).toBeUndefined()\n    Received: \"eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-8-1/tasks/task-8/case-1.ts(4,14): error TS2315: Type 'ArraySetter' is not generic.\n    eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-8-1/tasks/task-8/case-1.ts(12,12): error TS2315: Type 'ArraySetter' is not generic.\n    eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-8-1/tasks/task-8/case-1.ts(20,12): error TS2315: Type 'ArraySetter' is not generic.\"\n      53 |   const res = await executeCaseFile(casePath)\n      54 |\n    > 55 |   expect(res).toBeUndefined()\n         |               ^\n      56 | })\n      57 | test('check array setter missing item type', async () => {\n      58 |   const casePath = getCasePath('task-8', 'case-2')\n        at ./task-8.spec.js:55:15\n  2) [chromium] › test/task-8.spec.js:145:1 › check recursive array valid ──────────────────────────\n    Error: expect(received).toBeUndefined()\n    Received: \"eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-8-1/tasks/task-8/case-6.ts(4,14): error TS2315: Type 'ArraySetter' is not generic.\"\n      167 |   const res = await executeCaseFile(casePath)\n      168 |\n    > 169 |   expect(res).toBeUndefined()\n          |               ^\n      170 | })\n      171 |\n        at ./task-8.spec.js:169:15\n  2 failed\n    [chromium] › test/task-8.spec.js:18:1 › check array type support ───────────────────────────────\n    [chromium] › test/task-8.spec.js:145:1 › check recursive array valid ───────────────────────────\n  36 passed (12.0s)"
}
```
        
        
*Response:*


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
  
  

```ts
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
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/typescript@0.0.1 test
> npx @web-bench/test-util 8
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec 
Running 38 tests using 6 workers
  1) [chromium] › test/task-8.spec.js:18:1 › check array type support ──────────────────────────────
    Error: expect(received).toBeUndefined()
    Received: "eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-8-2/tasks/task-8/case-1.ts(7,5): error TS2322: Type '\"input\"' is not assignable to type '\"array\"'.
    eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-8-2/tasks/task-8/case-1.ts(9,11): error TS2322: Type 'string' is not assignable to type 'string[]'.
    eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-8-2/tasks/task-8/case-1.ts(15,5): error TS2322: Type '\"number\"' is not assignable to type '\"array\"'.
    eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-8-2/tasks/task-8/case-1.ts(17,11): error TS2322: Type 'number' is not assignable to type 'number[]'.
    eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-8-2/tasks/task-8/case-1.ts(17,16): error TS2322: Type 'number' is not assignable to type 'number[]'.
    eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-8-2/tasks/task-8/case-1.ts(23,5): error TS2322: Type '\"checkbox\"' is not assignable to type '\"array\"'.
    eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-8-2/tasks/task-8/case-1.ts(25,11): error TS2322: Type 'boolean' is not assignable to type 'boolean[]'."
      53 |   const res = await executeCaseFile(casePath)
      54 |
    > 55 |   expect(res).toBeUndefined()
         |               ^
      56 | })
      57 | test('check array setter missing item type', async () => {
      58 |   const casePath = getCasePath('task-8', 'case-2')
        at ./task-8.spec.js:55:15
  2) [chromium] › test/task-8.spec.js:145:1 › check recursive array valid ──────────────────────────
    Error: expect(received).toBeUndefined()
    Received: "eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-8-2/tasks/task-8/case-6.ts(9,7): error TS2322: Type '\"input\"' is not assignable to type '\"array\"'.
    eval/eval-20260418-baseline-v1-typescript-C0-n0/claude-4-0-sonnet-latest/task-8-2/tasks/task-8/case-6.ts(12,12): error TS2322: Type 'string' is not assignable to type 'string[]'."
      167 |   const res = await executeCaseFile(casePath)
      168 |
    > 169 |   expect(res).toBeUndefined()
          |               ^
      170 | })
      171 |
        at ./task-8.spec.js:169:15
  2 failed
    [chromium] › test/task-8.spec.js:18:1 › check array type support ───────────────────────────────
    [chromium] › test/task-8.spec.js:145:1 › check recursive array valid ───────────────────────────
  36 passed (11.8s)


			  
			  
