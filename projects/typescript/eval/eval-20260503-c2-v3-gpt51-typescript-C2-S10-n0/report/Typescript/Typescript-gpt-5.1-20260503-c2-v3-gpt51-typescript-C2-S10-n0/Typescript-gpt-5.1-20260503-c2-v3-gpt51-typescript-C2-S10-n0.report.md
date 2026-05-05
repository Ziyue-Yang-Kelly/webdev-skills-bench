
	  
# Evaluation Report for Typescript
  
* Model: gpt-5.1


* Tasks: 20
  
* Exported: 2026/05/03 14:29:14
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 10% |
|pass@2 | 10% |
|error@1 | 5% |
|inputTokens|7480|
|outputTokens|617|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|init|✅ |- | 1691 | 83 |
|task-1|✅ |- | 1696 | 125 |
|task-2|✅ |- | 1722 | 56 |
|task-3|❌ |❌ | 4062 | 436 |

  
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
        

        
    
*Request (1691 inputTokens):*
        
```json
{
  "files": {},
  "type": "init",
  "task": "Create a file at types/setter.ts that exports the following interfaces:\n  1. InputSetter:  has type 'input' and string value.\n  2. NumberSetter: has type 'number' and number value.\n  3. CheckboxSetter: has type 'checkbox' and boolean value.\n  4. Setter: includes all the above types.\n\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: types/setter.ts"
}
```
        
        
*Response (83 outputTokens):*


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

        

        
    
*Request (1696 inputTokens):*
        
```json
{
  "files": {
    "types/setter.ts": "export interface InputSetter {\n  type: 'input';\n  value: string;\n}\n\nexport interface NumberSetter {\n  type: 'number';\n  value: number;\n}\n\nexport interface CheckboxSetter {\n  type: 'checkbox';\n  value: boolean;\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter;"
  },
  "type": "normal",
  "task": "InputSetter、NumberSetter、CheckboxSetter add optional type onChange. onChange is a function type, parameter is the value of the corresponding type and may be undefined,  return type is void.\n"
}
```
        
        
*Response (125 outputTokens):*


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

        

        
    
*Request (1722 inputTokens):*
        
```json
{
  "files": {
    "types/setter.ts": "export interface InputSetter {\n  type: 'input';\n  value: string;\n  onChange?: (value: string | undefined) => void;\n}\n\nexport interface NumberSetter {\n  type: 'number';\n  value: number;\n  onChange?: (value: number | undefined) => void;\n}\n\nexport interface CheckboxSetter {\n  type: 'checkbox';\n  value: boolean;\n  onChange?: (value: boolean | undefined) => void;\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter;"
  },
  "type": "normal",
  "task": "Create a file at types/setter-check.ts that exports the function isInputSetter to check the Setter is InputSetter.\n"
}
```
        
        
*Response (56 outputTokens):*


```ts
types/setter-check.ts
import type { Setter, InputSetter } from './setter';

export function isInputSetter(setter: Setter): setter is InputSetter {
  return setter.type === 'input';
}
```
  
  





			  
			  

### task-3
				
#### 1st Attempt ❌
        
*Description:*
1. Export interface `BaseSetter`, has `value` and `onChange`, onChange is a function type, parameter is the value of the corresponding type and may be undefined,  return type is void.
2. BaseSetter all types are required.
3. Export type OptionalBaseSetter, has the same type of BaseSetter, but all types are optional.
4. InputSetter、NumberSetter、CheckboxSetter extends OptionalBaseSetter.

        

        
    
*Request (1832 inputTokens):*
        
```json
{
  "files": {
    "types/setter-check.ts": "import type { Setter, InputSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}",
    "types/setter.ts": "export interface InputSetter {\n  type: 'input';\n  value: string;\n  onChange?: (value: string | undefined) => void;\n}\n\nexport interface NumberSetter {\n  type: 'number';\n  value: number;\n  onChange?: (value: number | undefined) => void;\n}\n\nexport interface CheckboxSetter {\n  type: 'checkbox';\n  value: boolean;\n  onChange?: (value: boolean | undefined) => void;\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter;"
  },
  "type": "normal",
  "task": "1. Export interface `BaseSetter`, has `value` and `onChange`, onChange is a function type, parameter is the value of the corresponding type and may be undefined,  return type is void.\n2. BaseSetter all types are required.\n3. Export type OptionalBaseSetter, has the same type of BaseSetter, but all types are optional.\n4. InputSetter、NumberSetter、CheckboxSetter extends OptionalBaseSetter.\n"
}
```
        
        
*Response (246 outputTokens):*


```ts
types/setter-check.ts
import type { Setter, InputSetter } from './setter';

export function isInputSetter(setter: Setter): setter is InputSetter {
  return setter.type === 'input';
}
```
  
  

```ts
types/setter.ts
export interface BaseSetter<T> {
  value: T;
  onChange: (value: T | undefined) => void;
}

export type OptionalBaseSetter<T> = {
  value?: T;
  onChange?: (value: T | undefined) => void;
};

export interface InputSetter extends OptionalBaseSetter<string> {
  type: 'input';
  value: string;
  onChange?: (value: string | undefined) => void;
}

export interface NumberSetter extends OptionalBaseSetter<number> {
  type: 'number';
  value: number;
  onChange?: (value: number | undefined) => void;
}

export interface CheckboxSetter extends OptionalBaseSetter<boolean> {
  type: 'checkbox';
  value: boolean;
  onChange?: (value: boolean | undefined) => void;
}

export type Setter = InputSetter | NumberSetter | CheckboxSetter;
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/typescript@0.0.1 test
> npx @web-bench/test-util 3
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec 
Running 19 tests using 9 workers
  1) [chromium] › test/task-3.spec.js:193:1 › check value is optional ──────────────────────────────
    Error: expect(received).toBeUndefined()
    Received: "eval/eval-20260503-c2-v3-gpt51-typescript-C2-S10-n0/gpt-5.1/task-3-1/tasks/task-3/case-10.ts(4,7): error TS2741: Property 'value' is missing in type '{ type: \"input\"; }' but required in type 'InputSetter'."
      206 |   const res = await executeCaseFile(casePath)
      207 |
    > 208 |   expect(res).toBeUndefined()
          |               ^
      209 | })
      210 |
        at ./task-3.spec.js:208:15
  1 failed
    [chromium] › test/task-3.spec.js:193:1 › check value is optional ───────────────────────────────
  18 passed (5.6s)



#### 2nd Attempt ❌
        
*Description:*
1. Export interface `BaseSetter`, has `value` and `onChange`, onChange is a function type, parameter is the value of the corresponding type and may be undefined,  return type is void.
2. BaseSetter all types are required.
3. Export type OptionalBaseSetter, has the same type of BaseSetter, but all types are optional.
4. InputSetter、NumberSetter、CheckboxSetter extends OptionalBaseSetter.

        

        
    
*Request (2230 inputTokens):*
        
```json
{
  "files": {
    "types/setter-check.ts": "import type { Setter, InputSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}",
    "types/setter.ts": "export interface BaseSetter<T> {\n  value: T;\n  onChange: (value: T | undefined) => void;\n}\n\nexport type OptionalBaseSetter<T> = {\n  value?: T;\n  onChange?: (value: T | undefined) => void;\n};\n\nexport interface InputSetter extends OptionalBaseSetter<string> {\n  type: 'input';\n  value: string;\n  onChange?: (value: string | undefined) => void;\n}\n\nexport interface NumberSetter extends OptionalBaseSetter<number> {\n  type: 'number';\n  value: number;\n  onChange?: (value: number | undefined) => void;\n}\n\nexport interface CheckboxSetter extends OptionalBaseSetter<boolean> {\n  type: 'checkbox';\n  value: boolean;\n  onChange?: (value: boolean | undefined) => void;\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter;"
  },
  "type": "normal",
  "task": "1. Export interface `BaseSetter`, has `value` and `onChange`, onChange is a function type, parameter is the value of the corresponding type and may be undefined,  return type is void.\n2. BaseSetter all types are required.\n3. Export type OptionalBaseSetter, has the same type of BaseSetter, but all types are optional.\n4. InputSetter、NumberSetter、CheckboxSetter extends OptionalBaseSetter.\n",
  "error": "> @web-bench/typescript@0.0.1 test\n> npx @web-bench/test-util 3\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec \nRunning 19 tests using 9 workers\n  1) [chromium] › test/task-3.spec.js:193:1 › check value is optional ──────────────────────────────\n    Error: expect(received).toBeUndefined()\n    Received: \"eval/eval-20260503-c2-v3-gpt51-typescript-C2-S10-n0/gpt-5.1/task-3-1/tasks/task-3/case-10.ts(4,7): error TS2741: Property 'value' is missing in type '{ type: \\\"input\\\"; }' but required in type 'InputSetter'.\"\n      206 |   const res = await executeCaseFile(casePath)\n      207 |\n    > 208 |   expect(res).toBeUndefined()\n          |               ^\n      209 | })\n      210 |\n        at ./task-3.spec.js:208:15\n  1 failed\n    [chromium] › test/task-3.spec.js:193:1 › check value is optional ───────────────────────────────\n  18 passed (5.6s)"
}
```
        
        
*Response (190 outputTokens):*


```ts
task-3/types/setter-check.ts
import type { Setter, InputSetter } from './setter';

export function isInputSetter(setter: Setter): setter is InputSetter {
  return setter.type === 'input';
}

/task-3/types/setter.ts
export interface BaseSetter<T> {
  value: T;
  onChange: (value: T | undefined) => void;
}

export type OptionalBaseSetter<T> = {
  value?: T;
  onChange?: (value: T | undefined) => void;
};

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
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/typescript@0.0.1 test
> npx @web-bench/test-util 3
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec 
Running 19 tests using 9 workers
  1) [chromium] › test/task-3.spec.js:193:1 › check value is optional ──────────────────────────────
    Error: expect(received).toBeUndefined()
    Received: "eval/eval-20260503-c2-v3-gpt51-typescript-C2-S10-n0/gpt-5.1/task-3-2/tasks/task-3/case-10.ts(4,7): error TS2741: Property 'value' is missing in type '{ type: \"input\"; }' but required in type 'InputSetter'."
      206 |   const res = await executeCaseFile(casePath)
      207 |
    > 208 |   expect(res).toBeUndefined()
          |               ^
      209 | })
      210 |
        at ./task-3.spec.js:208:15
  1 failed
    [chromium] › test/task-3.spec.js:193:1 › check value is optional ───────────────────────────────
  18 passed (5.5s)


			  
			  
