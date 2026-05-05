
	  
# Evaluation Report for Typescript
  
* Model: gpt-5.1


* Tasks: 20
  
* Exported: 2026/05/03 04:47:38
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 35% |
|pass@2 | 35% |
|error@1 | 5% |
|inputTokens|5992|
|outputTokens|2031|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|init|✅ |- | 408 | 83 |
|task-1|✅ |- | 413 | 123 |
|task-2|✅ |- | 439 | 56 |
|task-3|✅ |- | 549 | 189 |
|task-4|✅ |- | 535 | 186 |
|task-5|✅ |- | 548 | 224 |
|task-6|✅ |- | 582 | 246 |
|task-7|✅ |- | 609 | 277 |
|task-8|❌ |❌ | 2317 | 730 |

  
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
        

        
    
*Request (408 inputTokens):*
        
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

        

        
    
*Request (413 inputTokens):*
        
```json
{
  "files": {
    "types/setter.ts": "export interface InputSetter {\n  type: 'input';\n  value: string;\n}\n\nexport interface NumberSetter {\n  type: 'number';\n  value: number;\n}\n\nexport interface CheckboxSetter {\n  type: 'checkbox';\n  value: boolean;\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter;"
  },
  "type": "normal",
  "task": "InputSetter、NumberSetter、CheckboxSetter add optional type onChange. onChange is a function type, parameter is the value of the corresponding type and may be undefined,  return type is void.\n"
}
```
        
        
*Response (123 outputTokens):*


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

        

        
    
*Request (439 inputTokens):*
        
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
				
#### 1st Attempt ✅
        
*Description:*
1. Export interface `BaseSetter`, has `value` and `onChange`, onChange is a function type, parameter is the value of the corresponding type and may be undefined,  return type is void.
2. BaseSetter all types are required.
3. Export type OptionalBaseSetter, has the same type of BaseSetter, but all types are optional.
4. InputSetter、NumberSetter、CheckboxSetter extends OptionalBaseSetter.

        

        
    
*Request (549 inputTokens):*
        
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
        
        
*Response (189 outputTokens):*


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

        

        
    
*Request (535 inputTokens):*
        
```json
{
  "files": {
    "types/setter-check.ts": "import type { Setter, InputSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}",
    "types/setter.ts": "export interface BaseSetter<T> {\n  value: T;\n  onChange: (value: T | undefined) => void;\n}\n\nexport type OptionalBaseSetter<T> = {\n  value?: T;\n  onChange?: (value: T | undefined) => void;\n};\n\nexport interface InputSetter extends OptionalBaseSetter<string> {\n  type: 'input';\n}\n\nexport interface NumberSetter extends OptionalBaseSetter<number> {\n  type: 'number';\n}\n\nexport interface CheckboxSetter extends OptionalBaseSetter<boolean> {\n  type: 'checkbox';\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter;"
  },
  "type": "normal",
  "task": "In types/setter.ts:\n  1. Export type `SetterValueType` that includes primitive string, number, boolean, array, object. Array and Object are strictly of type SetterValueType.\n  2. The BaseSetter's value is strictly of type SetterValueType.\n"
}
```
        
        
*Response (186 outputTokens):*


```ts
types/setter.ts
export type SetterValueType =
  | string
  | number
  | boolean
  | SetterValueType[]
  | { [key: string]: SetterValueType };

export interface BaseSetter<T extends SetterValueType> {
  value: T;
  onChange: (value: T | undefined) => void;
}

export type OptionalBaseSetter<T extends SetterValueType> = {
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
  
  





			  
			  

### task-5
				
#### 1st Attempt ✅
        
*Description:*
In types/setter.ts create and export a type `ValueSetter`, Dynamically create supported Setter types according to the provided generic type.

        

        
    
*Request (548 inputTokens):*
        
```json
{
  "files": {
    "types/setter-check.ts": "import type { Setter, InputSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}",
    "types/setter.ts": "export type SetterValueType =\n  | string\n  | number\n  | boolean\n  | SetterValueType[]\n  | { [key: string]: SetterValueType };\n\nexport interface BaseSetter<T extends SetterValueType> {\n  value: T;\n  onChange: (value: T | undefined) => void;\n}\n\nexport type OptionalBaseSetter<T extends SetterValueType> = {\n  value?: T;\n  onChange?: (value: T | undefined) => void;\n};\n\nexport interface InputSetter extends OptionalBaseSetter<string> {\n  type: 'input';\n}\n\nexport interface NumberSetter extends OptionalBaseSetter<number> {\n  type: 'number';\n}\n\nexport interface CheckboxSetter extends OptionalBaseSetter<boolean> {\n  type: 'checkbox';\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter;"
  },
  "type": "normal",
  "task": "In types/setter.ts create and export a type `ValueSetter`, Dynamically create supported Setter types according to the provided generic type.\n"
}
```
        
        
*Response (224 outputTokens):*


```ts
types/setter.ts
export type SetterValueType =
  | string
  | number
  | boolean
  | SetterValueType[]
  | { [key: string]: SetterValueType };

export interface BaseSetter<T extends SetterValueType> {
  value: T;
  onChange: (value: T | undefined) => void;
}

export type OptionalBaseSetter<T extends SetterValueType> = {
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

export type ValueSetter<T extends SetterValueType> =
  T extends string ? InputSetter :
  T extends number ? NumberSetter :
  T extends boolean ? CheckboxSetter :
  never;
```
  
  





			  
			  

### task-6
				
#### 1st Attempt ✅
        
*Description:*
In types/setter.ts: create and export Setter `PasswordSetter` type 'password' and value type string.

        

        
    
*Request (582 inputTokens):*
        
```json
{
  "files": {
    "types/setter-check.ts": "import type { Setter, InputSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}",
    "types/setter.ts": "export type SetterValueType =\n  | string\n  | number\n  | boolean\n  | SetterValueType[]\n  | { [key: string]: SetterValueType };\n\nexport interface BaseSetter<T extends SetterValueType> {\n  value: T;\n  onChange: (value: T | undefined) => void;\n}\n\nexport type OptionalBaseSetter<T extends SetterValueType> = {\n  value?: T;\n  onChange?: (value: T | undefined) => void;\n};\n\nexport interface InputSetter extends OptionalBaseSetter<string> {\n  type: 'input';\n}\n\nexport interface NumberSetter extends OptionalBaseSetter<number> {\n  type: 'number';\n}\n\nexport interface CheckboxSetter extends OptionalBaseSetter<boolean> {\n  type: 'checkbox';\n}\n\nexport type Setter = InputSetter | NumberSetter | CheckboxSetter;\n\nexport type ValueSetter<T extends SetterValueType> =\n  T extends string ? InputSetter :\n  T extends number ? NumberSetter :\n  T extends boolean ? CheckboxSetter :\n  never;"
  },
  "type": "normal",
  "task": "In types/setter.ts: create and export Setter `PasswordSetter` type 'password' and value type string.\n"
}
```
        
        
*Response (246 outputTokens):*


```ts
types/setter.ts
export type SetterValueType =
  | string
  | number
  | boolean
  | SetterValueType[]
  | { [key: string]: SetterValueType };

export interface BaseSetter<T extends SetterValueType> {
  value: T;
  onChange: (value: T | undefined) => void;
}

export type OptionalBaseSetter<T extends SetterValueType> = {
  value?: T;
  onChange?: (value: T | undefined) => void;
};

export interface InputSetter extends OptionalBaseSetter<string> {
  type: 'input';
}

export interface PasswordSetter extends OptionalBaseSetter<string> {
  type: 'password';
}

export interface NumberSetter extends OptionalBaseSetter<number> {
  type: 'number';
}

export interface CheckboxSetter extends OptionalBaseSetter<boolean> {
  type: 'checkbox';
}

export type Setter = InputSetter | PasswordSetter | NumberSetter | CheckboxSetter;

export type ValueSetter<T extends SetterValueType> =
  T extends string ? InputSetter | PasswordSetter :
  T extends number ? NumberSetter :
  T extends boolean ? CheckboxSetter :
  never;
```
  
  





			  
			  

### task-7
				
#### 1st Attempt ✅
        
*Description:*
In types/setter.ts: create and export Setter `SelectSetter` type 'select' and value could be string or number.

        

        
    
*Request (609 inputTokens):*
        
```json
{
  "files": {
    "types/setter-check.ts": "import type { Setter, InputSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}",
    "types/setter.ts": "export type SetterValueType =\n  | string\n  | number\n  | boolean\n  | SetterValueType[]\n  | { [key: string]: SetterValueType };\n\nexport interface BaseSetter<T extends SetterValueType> {\n  value: T;\n  onChange: (value: T | undefined) => void;\n}\n\nexport type OptionalBaseSetter<T extends SetterValueType> = {\n  value?: T;\n  onChange?: (value: T | undefined) => void;\n};\n\nexport interface InputSetter extends OptionalBaseSetter<string> {\n  type: 'input';\n}\n\nexport interface PasswordSetter extends OptionalBaseSetter<string> {\n  type: 'password';\n}\n\nexport interface NumberSetter extends OptionalBaseSetter<number> {\n  type: 'number';\n}\n\nexport interface CheckboxSetter extends OptionalBaseSetter<boolean> {\n  type: 'checkbox';\n}\n\nexport type Setter = InputSetter | PasswordSetter | NumberSetter | CheckboxSetter;\n\nexport type ValueSetter<T extends SetterValueType> =\n  T extends string ? InputSetter | PasswordSetter :\n  T extends number ? NumberSetter :\n  T extends boolean ? CheckboxSetter :\n  never;"
  },
  "type": "normal",
  "task": "In types/setter.ts: create and export Setter `SelectSetter` type 'select' and value could be string or number.\n"
}
```
        
        
*Response (277 outputTokens):*


```ts
types/setter.ts
export type SetterValueType =
  | string
  | number
  | boolean
  | SetterValueType[]
  | { [key: string]: SetterValueType };

export interface BaseSetter<T extends SetterValueType> {
  value: T;
  onChange: (value: T | undefined) => void;
}

export type OptionalBaseSetter<T extends SetterValueType> = {
  value?: T;
  onChange?: (value: T | undefined) => void;
};

export interface InputSetter extends OptionalBaseSetter<string> {
  type: 'input';
}

export interface PasswordSetter extends OptionalBaseSetter<string> {
  type: 'password';
}

export interface NumberSetter extends OptionalBaseSetter<number> {
  type: 'number';
}

export interface CheckboxSetter extends OptionalBaseSetter<boolean> {
  type: 'checkbox';
}

export interface SelectSetter extends OptionalBaseSetter<string | number> {
  type: 'select';
}

export type Setter = InputSetter | PasswordSetter | NumberSetter | CheckboxSetter | SelectSetter;

export type ValueSetter<T extends SetterValueType> =
  T extends string ? InputSetter | PasswordSetter | SelectSetter :
  T extends number ? NumberSetter | SelectSetter :
  T extends boolean ? CheckboxSetter :
  never;
```
  
  





			  
			  

### task-8
				
#### 1st Attempt ❌
        
*Description:*
In types/setter.ts, create and export Setter `ArraySetter`:
  - type 'array'
  - item: dynamically create supported Setter types according to the value item.

        

        
    
*Request (648 inputTokens):*
        
```json
{
  "files": {
    "types/setter-check.ts": "import type { Setter, InputSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}",
    "types/setter.ts": "export type SetterValueType =\n  | string\n  | number\n  | boolean\n  | SetterValueType[]\n  | { [key: string]: SetterValueType };\n\nexport interface BaseSetter<T extends SetterValueType> {\n  value: T;\n  onChange: (value: T | undefined) => void;\n}\n\nexport type OptionalBaseSetter<T extends SetterValueType> = {\n  value?: T;\n  onChange?: (value: T | undefined) => void;\n};\n\nexport interface InputSetter extends OptionalBaseSetter<string> {\n  type: 'input';\n}\n\nexport interface PasswordSetter extends OptionalBaseSetter<string> {\n  type: 'password';\n}\n\nexport interface NumberSetter extends OptionalBaseSetter<number> {\n  type: 'number';\n}\n\nexport interface CheckboxSetter extends OptionalBaseSetter<boolean> {\n  type: 'checkbox';\n}\n\nexport interface SelectSetter extends OptionalBaseSetter<string | number> {\n  type: 'select';\n}\n\nexport type Setter = InputSetter | PasswordSetter | NumberSetter | CheckboxSetter | SelectSetter;\n\nexport type ValueSetter<T extends SetterValueType> =\n  T extends string ? InputSetter | PasswordSetter | SelectSetter :\n  T extends number ? NumberSetter | SelectSetter :\n  T extends boolean ? CheckboxSetter :\n  never;"
  },
  "type": "normal",
  "task": "In types/setter.ts, create and export Setter `ArraySetter`:\n  - type 'array'\n  - item: dynamically create supported Setter types according to the value item.\n"
}
```
        
        
*Response (331 outputTokens):*


```ts
types/setter.ts
export type SetterValueType =
  | string
  | number
  | boolean
  | SetterValueType[]
  | { [key: string]: SetterValueType };

export interface BaseSetter<T extends SetterValueType> {
  value: T;
  onChange: (value: T | undefined) => void;
}

export type OptionalBaseSetter<T extends SetterValueType> = {
  value?: T;
  onChange?: (value: T | undefined) => void;
};

export interface InputSetter extends OptionalBaseSetter<string> {
  type: 'input';
}

export interface PasswordSetter extends OptionalBaseSetter<string> {
  type: 'password';
}

export interface NumberSetter extends OptionalBaseSetter<number> {
  type: 'number';
}

export interface CheckboxSetter extends OptionalBaseSetter<boolean> {
  type: 'checkbox';
}

export interface SelectSetter extends OptionalBaseSetter<string | number> {
  type: 'select';
}

export interface ArraySetter<T extends SetterValueType = SetterValueType> extends OptionalBaseSetter<T[]> {
  type: 'array';
  item: ValueSetter<T>;
}

export type Setter = InputSetter | PasswordSetter | NumberSetter | CheckboxSetter | SelectSetter | ArraySetter;

export type ValueSetter<T extends SetterValueType> =
  T extends string ? InputSetter | PasswordSetter | SelectSetter :
  T extends number ? NumberSetter | SelectSetter :
  T extends boolean ? CheckboxSetter :
  T extends (infer U)[] ? ArraySetter<U & SetterValueType> :
  never;
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/typescript@0.0.1 test
> npx @web-bench/test-util 8
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec 
Running 38 tests using 9 workers
  1) [chromium] › test/task-8.spec.js:18:1 › check array type support ──────────────────────────────
    Error: expect(received).toBeUndefined()
    Received: "eval/eval-20260503-baseline-v3-gpt51-typescript-C0-n0/gpt-5.1/task-8-1/tasks/task-8/case-1.ts(7,5): error TS2322: Type '\"input\"' is not assignable to type '\"array\"'.
    eval/eval-20260503-baseline-v3-gpt51-typescript-C0-n0/gpt-5.1/task-8-1/tasks/task-8/case-1.ts(9,11): error TS2322: Type 'string' is not assignable to type 'string[]'.
    eval/eval-20260503-baseline-v3-gpt51-typescript-C0-n0/gpt-5.1/task-8-1/tasks/task-8/case-1.ts(15,5): error TS2322: Type '\"number\"' is not assignable to type '\"array\"'.
    eval/eval-20260503-baseline-v3-gpt51-typescript-C0-n0/gpt-5.1/task-8-1/tasks/task-8/case-1.ts(17,11): error TS2322: Type 'number' is not assignable to type 'number[]'.
    eval/eval-20260503-baseline-v3-gpt51-typescript-C0-n0/gpt-5.1/task-8-1/tasks/task-8/case-1.ts(17,16): error TS2322: Type 'number' is not assignable to type 'number[]'.
    eval/eval-20260503-baseline-v3-gpt51-typescript-C0-n0/gpt-5.1/task-8-1/tasks/task-8/case-1.ts(23,5): error TS2322: Type '\"checkbox\"' is not assignable to type '\"array\"'.
    eval/eval-20260503-baseline-v3-gpt51-typescript-C0-n0/gpt-5.1/task-8-1/tasks/task-8/case-1.ts(25,11): error TS2322: Type 'boolean' is not assignable to type 'boolean[]'."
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
    Received: "eval/eval-20260503-baseline-v3-gpt51-typescript-C0-n0/gpt-5.1/task-8-1/tasks/task-8/case-6.ts(12,12): error TS2322: Type 'string' is not assignable to type 'string[]'."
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
  36 passed (10.1s)



#### 2nd Attempt ❌
        
*Description:*
In types/setter.ts, create and export Setter `ArraySetter`:
  - type 'array'
  - item: dynamically create supported Setter types according to the value item.

        

        
    
*Request (1669 inputTokens):*
        
```json
{
  "files": {
    "types/setter-check.ts": "import type { Setter, InputSetter } from './setter';\n\nexport function isInputSetter(setter: Setter): setter is InputSetter {\n  return setter.type === 'input';\n}",
    "types/setter.ts": "export type SetterValueType =\n  | string\n  | number\n  | boolean\n  | SetterValueType[]\n  | { [key: string]: SetterValueType };\n\nexport interface BaseSetter<T extends SetterValueType> {\n  value: T;\n  onChange: (value: T | undefined) => void;\n}\n\nexport type OptionalBaseSetter<T extends SetterValueType> = {\n  value?: T;\n  onChange?: (value: T | undefined) => void;\n};\n\nexport interface InputSetter extends OptionalBaseSetter<string> {\n  type: 'input';\n}\n\nexport interface PasswordSetter extends OptionalBaseSetter<string> {\n  type: 'password';\n}\n\nexport interface NumberSetter extends OptionalBaseSetter<number> {\n  type: 'number';\n}\n\nexport interface CheckboxSetter extends OptionalBaseSetter<boolean> {\n  type: 'checkbox';\n}\n\nexport interface SelectSetter extends OptionalBaseSetter<string | number> {\n  type: 'select';\n}\n\nexport interface ArraySetter<T extends SetterValueType = SetterValueType> extends OptionalBaseSetter<T[]> {\n  type: 'array';\n  item: ValueSetter<T>;\n}\n\nexport type Setter = InputSetter | PasswordSetter | NumberSetter | CheckboxSetter | SelectSetter | ArraySetter;\n\nexport type ValueSetter<T extends SetterValueType> =\n  T extends string ? InputSetter | PasswordSetter | SelectSetter :\n  T extends number ? NumberSetter | SelectSetter :\n  T extends boolean ? CheckboxSetter :\n  T extends (infer U)[] ? ArraySetter<U & SetterValueType> :\n  never;"
  },
  "type": "normal",
  "task": "In types/setter.ts, create and export Setter `ArraySetter`:\n  - type 'array'\n  - item: dynamically create supported Setter types according to the value item.\n",
  "error": "> @web-bench/typescript@0.0.1 test\n> npx @web-bench/test-util 8\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec \nRunning 38 tests using 9 workers\n  1) [chromium] › test/task-8.spec.js:18:1 › check array type support ──────────────────────────────\n    Error: expect(received).toBeUndefined()\n    Received: \"eval/eval-20260503-baseline-v3-gpt51-typescript-C0-n0/gpt-5.1/task-8-1/tasks/task-8/case-1.ts(7,5): error TS2322: Type '\\\"input\\\"' is not assignable to type '\\\"array\\\"'.\n    eval/eval-20260503-baseline-v3-gpt51-typescript-C0-n0/gpt-5.1/task-8-1/tasks/task-8/case-1.ts(9,11): error TS2322: Type 'string' is not assignable to type 'string[]'.\n    eval/eval-20260503-baseline-v3-gpt51-typescript-C0-n0/gpt-5.1/task-8-1/tasks/task-8/case-1.ts(15,5): error TS2322: Type '\\\"number\\\"' is not assignable to type '\\\"array\\\"'.\n    eval/eval-20260503-baseline-v3-gpt51-typescript-C0-n0/gpt-5.1/task-8-1/tasks/task-8/case-1.ts(17,11): error TS2322: Type 'number' is not assignable to type 'number[]'.\n    eval/eval-20260503-baseline-v3-gpt51-typescript-C0-n0/gpt-5.1/task-8-1/tasks/task-8/case-1.ts(17,16): error TS2322: Type 'number' is not assignable to type 'number[]'.\n    eval/eval-20260503-baseline-v3-gpt51-typescript-C0-n0/gpt-5.1/task-8-1/tasks/task-8/case-1.ts(23,5): error TS2322: Type '\\\"checkbox\\\"' is not assignable to type '\\\"array\\\"'.\n    eval/eval-20260503-baseline-v3-gpt51-typescript-C0-n0/gpt-5.1/task-8-1/tasks/task-8/case-1.ts(25,11): error TS2322: Type 'boolean' is not assignable to type 'boolean[]'.\"\n      53 |   const res = await executeCaseFile(casePath)\n      54 |\n    > 55 |   expect(res).toBeUndefined()\n         |               ^\n      56 | })\n      57 | test('check array setter missing item type', async () => {\n      58 |   const casePath = getCasePath('task-8', 'case-2')\n        at ./task-8.spec.js:55:15\n  2) [chromium] › test/task-8.spec.js:145:1 › check recursive array valid ──────────────────────────\n    Error: expect(received).toBeUndefined()\n    Received: \"eval/eval-20260503-baseline-v3-gpt51-typescript-C0-n0/gpt-5.1/task-8-1/tasks/task-8/case-6.ts(12,12): error TS2322: Type 'string' is not assignable to type 'string[]'.\"\n      167 |   const res = await executeCaseFile(casePath)\n      168 |\n    > 169 |   expect(res).toBeUndefined()\n          |               ^\n      170 | })\n      171 |\n        at ./task-8.spec.js:169:15\n  2 failed\n    [chromium] › test/task-8.spec.js:18:1 › check array type support ───────────────────────────────\n    [chromium] › test/task-8.spec.js:145:1 › check recursive array valid ───────────────────────────\n  36 passed (10.1s)"
}
```
        
        
*Response (399 outputTokens):*


```ts
home/project/types/setter-check.ts
import type { Setter, InputSetter } from './setter';

export function isInputSetter(setter: Setter): setter is InputSetter {
  return setter.type === 'input';
}
```
  
  

```ts
home/project/types/setter.ts
export type SetterValueType =
  | string
  | number
  | boolean
  | SetterValueType[]
  | { [key: string]: SetterValueType };

export interface BaseSetter<T extends SetterValueType> {
  value: T;
  onChange: (value: T | undefined) => void;
}

export type OptionalBaseSetter<T extends SetterValueType> = {
  value?: T;
  onChange?: (value: T | undefined) => void;
};

export interface InputSetter extends OptionalBaseSetter<string> {
  type: 'input';
}

export interface PasswordSetter extends OptionalBaseSetter<string> {
  type: 'password';
}

export interface NumberSetter extends OptionalBaseSetter<number> {
  type: 'number';
}

export interface CheckboxSetter extends OptionalBaseSetter<boolean> {
  type: 'checkbox';
}

export interface SelectSetter extends OptionalBaseSetter<string | number> {
  type: 'select';
}

export interface ArraySetter<T extends SetterValueType = SetterValueType> extends OptionalBaseSetter<T[]> {
  type: 'array';
  item: ValueSetter<T>;
}

export type Setter = InputSetter | PasswordSetter | NumberSetter | CheckboxSetter | SelectSetter | ArraySetter;

export type ValueSetter<T extends SetterValueType> =
  T extends string ? InputSetter | PasswordSetter | SelectSetter | ArraySetter<string> :
  T extends number ? NumberSetter | SelectSetter | ArraySetter<number> :
  T extends boolean ? CheckboxSetter | ArraySetter<boolean> :
  T extends (infer U)[] ? ArraySetter<U & SetterValueType> :
  never;
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/typescript@0.0.1 test
> npx @web-bench/test-util 8
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec test/task-6.spec test/task-7.spec test/task-8.spec 
Running 38 tests using 9 workers
  1) [chromium] › test/task-8.spec.js:18:1 › check array type support ──────────────────────────────
    Error: expect(received).toBeUndefined()
    Received: "eval/eval-20260503-baseline-v3-gpt51-typescript-C0-n0/gpt-5.1/task-8-2/tasks/task-8/case-1.ts(7,5): error TS2322: Type '\"input\"' is not assignable to type '\"array\"'.
    eval/eval-20260503-baseline-v3-gpt51-typescript-C0-n0/gpt-5.1/task-8-2/tasks/task-8/case-1.ts(9,11): error TS2322: Type 'string' is not assignable to type 'string[]'.
    eval/eval-20260503-baseline-v3-gpt51-typescript-C0-n0/gpt-5.1/task-8-2/tasks/task-8/case-1.ts(15,5): error TS2322: Type '\"number\"' is not assignable to type '\"array\"'.
    eval/eval-20260503-baseline-v3-gpt51-typescript-C0-n0/gpt-5.1/task-8-2/tasks/task-8/case-1.ts(17,11): error TS2322: Type 'number' is not assignable to type 'number[]'.
    eval/eval-20260503-baseline-v3-gpt51-typescript-C0-n0/gpt-5.1/task-8-2/tasks/task-8/case-1.ts(17,16): error TS2322: Type 'number' is not assignable to type 'number[]'.
    eval/eval-20260503-baseline-v3-gpt51-typescript-C0-n0/gpt-5.1/task-8-2/tasks/task-8/case-1.ts(23,5): error TS2322: Type '\"checkbox\"' is not assignable to type '\"array\"'.
    eval/eval-20260503-baseline-v3-gpt51-typescript-C0-n0/gpt-5.1/task-8-2/tasks/task-8/case-1.ts(25,11): error TS2322: Type 'boolean' is not assignable to type 'boolean[]'."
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
    Received: "eval/eval-20260503-baseline-v3-gpt51-typescript-C0-n0/gpt-5.1/task-8-2/tasks/task-8/case-6.ts(12,12): error TS2322: Type 'string' is not assignable to type 'string[]'."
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
  36 passed (10.1s)


			  
			  
