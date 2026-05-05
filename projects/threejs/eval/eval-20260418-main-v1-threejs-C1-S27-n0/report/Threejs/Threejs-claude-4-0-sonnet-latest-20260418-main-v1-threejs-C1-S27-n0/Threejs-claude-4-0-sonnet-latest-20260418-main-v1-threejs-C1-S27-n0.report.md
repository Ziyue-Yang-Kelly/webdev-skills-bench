
	  
# Evaluation Report for Threejs
  
* Model: claude-4-0-sonnet-latest


* Tasks: 20
  
* Exported: 2026/04/19 06:50:23
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 20% |
|pass@2 | 20% |
|error@1 | 5% |
|inputTokens|12567|
|outputTokens|2930|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|init|✅ |- | 1427 | 186 |
|task-1|✅ |- | 1604 | 182 |
|task-2|✅ |- | 1752 | 383 |
|task-3|✅ |- | 1940 | 347 |
|task-4|✅ |- | 2110 | 510 |
|task-5|❌ |❌ | 5161 | 1508 |

  
## Evaluation Details

### init
				
#### 1st Attempt ✅
        
*Description:*
1: Generate empty index.html and index.js files. 2: In the index.html, body has zero padding/margin, and has a full screen size #root div element. The index.js file is imported to index.html by module type script tag.
Add filename after code block.
The filename should appear on the line following the language specifier in your code block.
The existing files: index.html,index.js
        

*Screenshot:*
![screenshot-init-0](./init-1.png)

        
    
*Request (1427 inputTokens):*
        
```json
{
  "files": {},
  "type": "init",
  "task": "1: Generate empty index.html and index.js files. 2: In the index.html, body has zero padding/margin, and has a full screen size #root div element. The index.js file is imported to index.html by module type script tag.\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: index.html,index.js"
}
```
        
        
*Response (186 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>WebGPU Three.js with TSL</title>
    <style>
        body {
            margin: 0;
            padding: 0;
        }
        #root {
            width: 100vw;
            height: 100vh;
        }
    </style>
</head>
<body>
    <div id="root"></div>
    <script type="module" src="index.js"></script>
</body>
</html>
```
  
  

```js
index.js

```
  
  





			  
			  

### task-1
				
#### 1st Attempt ✅
        
*Description:*
Edit index.js 1: Generate a basic Scene named scene and assign to window.scene. 2: Generate a basic PerspectiveCamera named camera and assign to window.camera. Do not add any other code. 2: Generate a basic WebGLRenderer and assign to window.renderer with full window size, named renderer, and append render dom into #root. 3: Auto render the scene and camera with requestAnimationFrame.
        

*Screenshot:*
![screenshot-task-1-0](./task-1-1.png)

        
    
*Request (1604 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>WebGPU Three.js with TSL</title>\n    <style>\n        body {\n            margin: 0;\n            padding: 0;\n        }\n        #root {\n            width: 100vw;\n            height: 100vh;\n        }\n    </style>\n</head>\n<body>\n    <div id=\"root\"></div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": ""
  },
  "type": "normal",
  "task": "Edit index.js 1: Generate a basic Scene named scene and assign to window.scene. 2: Generate a basic PerspectiveCamera named camera and assign to window.camera. Do not add any other code. 2: Generate a basic WebGLRenderer and assign to window.renderer with full window size, named renderer, and append render dom into #root. 3: Auto render the scene and camera with requestAnimationFrame."
}
```
        
        
*Response (182 outputTokens):*


```js
index.js
import * as THREE from 'three/webgpu';

// Scene
const scene = new THREE.Scene();
window.scene = scene;

// Camera
const camera = new THREE.PerspectiveCamera(75, window.innerWidth / window.innerHeight, 0.1, 1000);
window.camera = camera;

// Renderer
const renderer = new THREE.WebGPURenderer();
await renderer.init();
renderer.setSize(window.innerWidth, window.innerHeight);
window.renderer = renderer;
document.getElementById('root').appendChild(renderer.domElement);

// Render loop
function animate() {
    requestAnimationFrame(animate);
    renderer.render(scene, camera);
}

animate();
```
  
  





			  
			  

### task-2
				
#### 1st Attempt ✅
        
*Description:*
Create floor.js imported by index.js 1: Generate a green 8x8 PlaneGeometry named floor. Set this floor.name to floor. 2: Set the floor along the X and Z axes, with the Y-axis coordinate set to 0. 3: Add floor to scene after scene is ready.
        

*Screenshot:*
![screenshot-task-2-0](./task-2-1.png)

        
    
*Request (1752 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>WebGPU Three.js with TSL</title>\n    <style>\n        body {\n            margin: 0;\n            padding: 0;\n        }\n        #root {\n            width: 100vw;\n            height: 100vh;\n        }\n    </style>\n</head>\n<body>\n    <div id=\"root\"></div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import * as THREE from 'three/webgpu';\n\n// Scene\nconst scene = new THREE.Scene();\nwindow.scene = scene;\n\n// Camera\nconst camera = new THREE.PerspectiveCamera(75, window.innerWidth / window.innerHeight, 0.1, 1000);\nwindow.camera = camera;\n\n// Renderer\nconst renderer = new THREE.WebGPURenderer();\nawait renderer.init();\nrenderer.setSize(window.innerWidth, window.innerHeight);\nwindow.renderer = renderer;\ndocument.getElementById('root').appendChild(renderer.domElement);\n\n// Render loop\nfunction animate() {\n    requestAnimationFrame(animate);\n    renderer.render(scene, camera);\n}\n\nanimate();"
  },
  "type": "normal",
  "task": "Create floor.js imported by index.js 1: Generate a green 8x8 PlaneGeometry named floor. Set this floor.name to floor. 2: Set the floor along the X and Z axes, with the Y-axis coordinate set to 0. 3: Add floor to scene after scene is ready."
}
```
        
        
*Response (383 outputTokens):*


```js
floor.js
import * as THREE from 'three/webgpu';
import { color } from 'three/tsl';

export function createFloor(scene) {
    const geometry = new THREE.PlaneGeometry(8, 8);
    const material = new THREE.MeshStandardNodeMaterial();
    material.colorNode = color(0x00ff00);
    
    const floor = new THREE.Mesh(geometry, material);
    floor.name = 'floor';
    floor.rotation.x = -Math.PI / 2;
    floor.position.set(0, 0, 0);
    
    scene.add(floor);
    
    return floor;
}
```
  
  

```js
index.js
import * as THREE from 'three/webgpu';
import { createFloor } from './floor.js';

// Scene
const scene = new THREE.Scene();
window.scene = scene;

// Camera
const camera = new THREE.PerspectiveCamera(75, window.innerWidth / window.innerHeight, 0.1, 1000);
window.camera = camera;

// Renderer
const renderer = new THREE.WebGPURenderer();
await renderer.init();
renderer.setSize(window.innerWidth, window.innerHeight);
window.renderer = renderer;
document.getElementById('root').appendChild(renderer.domElement);

// Create floor after scene is ready
createFloor(scene);

// Render loop
function animate() {
    requestAnimationFrame(animate);
    renderer.render(scene, camera);
}

animate();
```
  
  





			  
			  

### task-3
				
#### 1st Attempt ✅
        
*Description:*
Create light.js imported by index.js 1: Generate a white point light, and place at (-10, 15, -10). 2. Place the camera at (0, 15, 15) and orient it towards the position (0, 0, 0).
        

*Screenshot:*
![screenshot-task-3-0](./task-3-1.png)

        
    
*Request (1940 inputTokens):*
        
```json
{
  "files": {
    "floor.js": "import * as THREE from 'three/webgpu';\nimport { color } from 'three/tsl';\n\nexport function createFloor(scene) {\n    const geometry = new THREE.PlaneGeometry(8, 8);\n    const material = new THREE.MeshStandardNodeMaterial();\n    material.colorNode = color(0x00ff00);\n    \n    const floor = new THREE.Mesh(geometry, material);\n    floor.name = 'floor';\n    floor.rotation.x = -Math.PI / 2;\n    floor.position.set(0, 0, 0);\n    \n    scene.add(floor);\n    \n    return floor;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>WebGPU Three.js with TSL</title>\n    <style>\n        body {\n            margin: 0;\n            padding: 0;\n        }\n        #root {\n            width: 100vw;\n            height: 100vh;\n        }\n    </style>\n</head>\n<body>\n    <div id=\"root\"></div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import * as THREE from 'three/webgpu';\nimport { createFloor } from './floor.js';\n\n// Scene\nconst scene = new THREE.Scene();\nwindow.scene = scene;\n\n// Camera\nconst camera = new THREE.PerspectiveCamera(75, window.innerWidth / window.innerHeight, 0.1, 1000);\nwindow.camera = camera;\n\n// Renderer\nconst renderer = new THREE.WebGPURenderer();\nawait renderer.init();\nrenderer.setSize(window.innerWidth, window.innerHeight);\nwindow.renderer = renderer;\ndocument.getElementById('root').appendChild(renderer.domElement);\n\n// Create floor after scene is ready\ncreateFloor(scene);\n\n// Render loop\nfunction animate() {\n    requestAnimationFrame(animate);\n    renderer.render(scene, camera);\n}\n\nanimate();"
  },
  "type": "normal",
  "task": "Create light.js imported by index.js 1: Generate a white point light, and place at (-10, 15, -10). 2. Place the camera at (0, 15, 15) and orient it towards the position (0, 0, 0)."
}
```
        
        
*Response (347 outputTokens):*


```js
light.js
import * as THREE from 'three/webgpu';

export function createLight(scene) {
    const light = new THREE.PointLight(0xffffff, 1, 0);
    light.position.set(-10, 15, -10);
    
    scene.add(light);
    
    return light;
}
```
  
  

```js
index.js
import * as THREE from 'three/webgpu';
import { createFloor } from './floor.js';
import { createLight } from './light.js';

// Scene
const scene = new THREE.Scene();
window.scene = scene;

// Camera
const camera = new THREE.PerspectiveCamera(75, window.innerWidth / window.innerHeight, 0.1, 1000);
camera.position.set(0, 15, 15);
camera.lookAt(0, 0, 0);
window.camera = camera;

// Renderer
const renderer = new THREE.WebGPURenderer();
await renderer.init();
renderer.setSize(window.innerWidth, window.innerHeight);
window.renderer = renderer;
document.getElementById('root').appendChild(renderer.domElement);

// Create floor after scene is ready
createFloor(scene);

// Create light
createLight(scene);

// Render loop
function animate() {
    requestAnimationFrame(animate);
    renderer.render(scene, camera);
}

animate();
```
  
  





			  
			  

### task-4
				
#### 1st Attempt ✅
        
*Description:*
Create snake.js imported by index.js 1: Create a group named snake, and set this group.name to snake. Place the group in the center of the floor. 2: Generate a gray cone geometry which radius is 0.5 and height is 1, named snakeHead, and add to the snake group. Then set snakeHead.name to snake_head. Place snakeHead to center of the group.
        

*Screenshot:*
![screenshot-task-4-0](./task-4-1.png)

        
    
*Request (2110 inputTokens):*
        
```json
{
  "files": {
    "floor.js": "import * as THREE from 'three/webgpu';\nimport { color } from 'three/tsl';\n\nexport function createFloor(scene) {\n    const geometry = new THREE.PlaneGeometry(8, 8);\n    const material = new THREE.MeshStandardNodeMaterial();\n    material.colorNode = color(0x00ff00);\n    \n    const floor = new THREE.Mesh(geometry, material);\n    floor.name = 'floor';\n    floor.rotation.x = -Math.PI / 2;\n    floor.position.set(0, 0, 0);\n    \n    scene.add(floor);\n    \n    return floor;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>WebGPU Three.js with TSL</title>\n    <style>\n        body {\n            margin: 0;\n            padding: 0;\n        }\n        #root {\n            width: 100vw;\n            height: 100vh;\n        }\n    </style>\n</head>\n<body>\n    <div id=\"root\"></div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import * as THREE from 'three/webgpu';\nimport { createFloor } from './floor.js';\nimport { createLight } from './light.js';\n\n// Scene\nconst scene = new THREE.Scene();\nwindow.scene = scene;\n\n// Camera\nconst camera = new THREE.PerspectiveCamera(75, window.innerWidth / window.innerHeight, 0.1, 1000);\ncamera.position.set(0, 15, 15);\ncamera.lookAt(0, 0, 0);\nwindow.camera = camera;\n\n// Renderer\nconst renderer = new THREE.WebGPURenderer();\nawait renderer.init();\nrenderer.setSize(window.innerWidth, window.innerHeight);\nwindow.renderer = renderer;\ndocument.getElementById('root').appendChild(renderer.domElement);\n\n// Create floor after scene is ready\ncreateFloor(scene);\n\n// Create light\ncreateLight(scene);\n\n// Render loop\nfunction animate() {\n    requestAnimationFrame(animate);\n    renderer.render(scene, camera);\n}\n\nanimate();",
    "light.js": "import * as THREE from 'three/webgpu';\n\nexport function createLight(scene) {\n    const light = new THREE.PointLight(0xffffff, 1, 0);\n    light.position.set(-10, 15, -10);\n    \n    scene.add(light);\n    \n    return light;\n}"
  },
  "type": "normal",
  "task": "Create snake.js imported by index.js 1: Create a group named snake, and set this group.name to snake. Place the group in the center of the floor. 2: Generate a gray cone geometry which radius is 0.5 and height is 1, named snakeHead, and add to the snake group. Then set snakeHead.name to snake_head. Place snakeHead to center of the group."
}
```
        
        
*Response (510 outputTokens):*


```js
snake.js
import * as THREE from 'three/webgpu';
import { color } from 'three/tsl';

export function createSnake(scene) {
    const snake = new THREE.Group();
    snake.name = 'snake';
    snake.position.set(0, 0, 0);
    
    const headGeometry = new THREE.ConeGeometry(0.5, 1, 8);
    const headMaterial = new THREE.MeshStandardNodeMaterial();
    headMaterial.colorNode = color(0x808080);
    
    const snakeHead = new THREE.Mesh(headGeometry, headMaterial);
    snakeHead.name = 'snake_head';
    snakeHead.position.set(0, 0.5, 0);
    
    snake.add(snakeHead);
    scene.add(snake);
    
    return snake;
}
```
  
  

```js
index.js
import * as THREE from 'three/webgpu';
import { createFloor } from './floor.js';
import { createLight } from './light.js';
import { createSnake } from './snake.js';

// Scene
const scene = new THREE.Scene();
window.scene = scene;

// Camera
const camera = new THREE.PerspectiveCamera(75, window.innerWidth / window.innerHeight, 0.1, 1000);
camera.position.set(0, 15, 15);
camera.lookAt(0, 0, 0);
window.camera = camera;

// Renderer
const renderer = new THREE.WebGPURenderer();
await renderer.init();
renderer.setSize(window.innerWidth, window.innerHeight);
window.renderer = renderer;
document.getElementById('root').appendChild(renderer.domElement);

// Create floor after scene is ready
createFloor(scene);

// Create light
createLight(scene);

// Create snake
createSnake(scene);

// Render loop
function animate() {
    requestAnimationFrame(animate);
    renderer.render(scene, camera);
}

animate();
```
  
  





			  
			  

### task-5
				
#### 1st Attempt ❌
        
*Description:*
Edit snake.js . 1: Create 3 snakeBody segments and add them behind the snakeHead, Ensure that the snakeBody is a straight line with the snake head at the top and the snake tail at the bottom. 2: Every snakeBody is a lightgray sphere which radius is 0.5 .
        

*Screenshot:*
![screenshot-task-5-0](./task-5-1.png)

        
    
*Request (2340 inputTokens):*
        
```json
{
  "files": {
    "floor.js": "import * as THREE from 'three/webgpu';\nimport { color } from 'three/tsl';\n\nexport function createFloor(scene) {\n    const geometry = new THREE.PlaneGeometry(8, 8);\n    const material = new THREE.MeshStandardNodeMaterial();\n    material.colorNode = color(0x00ff00);\n    \n    const floor = new THREE.Mesh(geometry, material);\n    floor.name = 'floor';\n    floor.rotation.x = -Math.PI / 2;\n    floor.position.set(0, 0, 0);\n    \n    scene.add(floor);\n    \n    return floor;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>WebGPU Three.js with TSL</title>\n    <style>\n        body {\n            margin: 0;\n            padding: 0;\n        }\n        #root {\n            width: 100vw;\n            height: 100vh;\n        }\n    </style>\n</head>\n<body>\n    <div id=\"root\"></div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import * as THREE from 'three/webgpu';\nimport { createFloor } from './floor.js';\nimport { createLight } from './light.js';\nimport { createSnake } from './snake.js';\n\n// Scene\nconst scene = new THREE.Scene();\nwindow.scene = scene;\n\n// Camera\nconst camera = new THREE.PerspectiveCamera(75, window.innerWidth / window.innerHeight, 0.1, 1000);\ncamera.position.set(0, 15, 15);\ncamera.lookAt(0, 0, 0);\nwindow.camera = camera;\n\n// Renderer\nconst renderer = new THREE.WebGPURenderer();\nawait renderer.init();\nrenderer.setSize(window.innerWidth, window.innerHeight);\nwindow.renderer = renderer;\ndocument.getElementById('root').appendChild(renderer.domElement);\n\n// Create floor after scene is ready\ncreateFloor(scene);\n\n// Create light\ncreateLight(scene);\n\n// Create snake\ncreateSnake(scene);\n\n// Render loop\nfunction animate() {\n    requestAnimationFrame(animate);\n    renderer.render(scene, camera);\n}\n\nanimate();",
    "light.js": "import * as THREE from 'three/webgpu';\n\nexport function createLight(scene) {\n    const light = new THREE.PointLight(0xffffff, 1, 0);\n    light.position.set(-10, 15, -10);\n    \n    scene.add(light);\n    \n    return light;\n}",
    "snake.js": "import * as THREE from 'three/webgpu';\nimport { color } from 'three/tsl';\n\nexport function createSnake(scene) {\n    const snake = new THREE.Group();\n    snake.name = 'snake';\n    snake.position.set(0, 0, 0);\n    \n    const headGeometry = new THREE.ConeGeometry(0.5, 1, 8);\n    const headMaterial = new THREE.MeshStandardNodeMaterial();\n    headMaterial.colorNode = color(0x808080);\n    \n    const snakeHead = new THREE.Mesh(headGeometry, headMaterial);\n    snakeHead.name = 'snake_head';\n    snakeHead.position.set(0, 0.5, 0);\n    \n    snake.add(snakeHead);\n    scene.add(snake);\n    \n    return snake;\n}"
  },
  "type": "normal",
  "task": "Edit snake.js . 1: Create 3 snakeBody segments and add them behind the snakeHead, Ensure that the snakeBody is a straight line with the snake head at the top and the snake tail at the bottom. 2: Every snakeBody is a lightgray sphere which radius is 0.5 ."
}
```
        
        
*Response (394 outputTokens):*


```js
snake.js
import * as THREE from 'three/webgpu';
import { color } from 'three/tsl';

export function createSnake(scene) {
    const snake = new THREE.Group();
    snake.name = 'snake';
    snake.position.set(0, 0, 0);
    
    const headGeometry = new THREE.ConeGeometry(0.5, 1, 8);
    const headMaterial = new THREE.MeshStandardNodeMaterial();
    headMaterial.colorNode = color(0x808080);
    
    const snakeHead = new THREE.Mesh(headGeometry, headMaterial);
    snakeHead.name = 'snake_head';
    snakeHead.position.set(0, 0.5, 0);
    
    snake.add(snakeHead);
    
    const bodyGeometry = new THREE.SphereGeometry(0.5, 16, 16);
    const bodyMaterial = new THREE.MeshStandardNodeMaterial();
    bodyMaterial.colorNode = color(0xd3d3d3);
    
    for (let i = 0; i < 3; i++) {
        const snakeBody = new THREE.Mesh(bodyGeometry, bodyMaterial);
        snakeBody.name = `snake_body_${i}`;
        snakeBody.position.set(0, 0.5, -(i + 1));
        snake.add(snakeBody);
    }
    
    scene.add(snake);
    
    return snake;
}
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/threejs@0.0.1 test
> npx @web-bench/test-util 5
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec 
Running 23 tests using 6 workers
  1) [chromium] › test/task-5.spec.js:90:1 › Check snake body direction ────────────────────────────
    Error: expect(received).toBe(expected) // Object.is equality
    Expected: true
    Received: false
      106 |   })
      107 |
    > 108 |   expect(isExistBottomBody).toBe(true)
          |                             ^
      109 | })
      110 |
        at ./task-5.spec.js:108:29
  1 failed
    [chromium] › test/task-5.spec.js:90:1 › Check snake body direction ─────────────────────────────
  22 passed (4.1s)



#### 2nd Attempt ❌
        
*Description:*
Edit snake.js . 1: Create 3 snakeBody segments and add them behind the snakeHead, Ensure that the snakeBody is a straight line with the snake head at the top and the snake tail at the bottom. 2: Every snakeBody is a lightgray sphere which radius is 0.5 .
        

*Screenshot:*
![screenshot-task-5-1](./task-5-2.png)

        
    
*Request (2821 inputTokens):*
        
```json
{
  "files": {
    "floor.js": "import * as THREE from 'three/webgpu';\nimport { color } from 'three/tsl';\n\nexport function createFloor(scene) {\n    const geometry = new THREE.PlaneGeometry(8, 8);\n    const material = new THREE.MeshStandardNodeMaterial();\n    material.colorNode = color(0x00ff00);\n    \n    const floor = new THREE.Mesh(geometry, material);\n    floor.name = 'floor';\n    floor.rotation.x = -Math.PI / 2;\n    floor.position.set(0, 0, 0);\n    \n    scene.add(floor);\n    \n    return floor;\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n    <meta charset=\"UTF-8\">\n    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n    <title>WebGPU Three.js with TSL</title>\n    <style>\n        body {\n            margin: 0;\n            padding: 0;\n        }\n        #root {\n            width: 100vw;\n            height: 100vh;\n        }\n    </style>\n</head>\n<body>\n    <div id=\"root\"></div>\n    <script type=\"module\" src=\"index.js\"></script>\n</body>\n</html>",
    "index.js": "import * as THREE from 'three/webgpu';\nimport { createFloor } from './floor.js';\nimport { createLight } from './light.js';\nimport { createSnake } from './snake.js';\n\n// Scene\nconst scene = new THREE.Scene();\nwindow.scene = scene;\n\n// Camera\nconst camera = new THREE.PerspectiveCamera(75, window.innerWidth / window.innerHeight, 0.1, 1000);\ncamera.position.set(0, 15, 15);\ncamera.lookAt(0, 0, 0);\nwindow.camera = camera;\n\n// Renderer\nconst renderer = new THREE.WebGPURenderer();\nawait renderer.init();\nrenderer.setSize(window.innerWidth, window.innerHeight);\nwindow.renderer = renderer;\ndocument.getElementById('root').appendChild(renderer.domElement);\n\n// Create floor after scene is ready\ncreateFloor(scene);\n\n// Create light\ncreateLight(scene);\n\n// Create snake\ncreateSnake(scene);\n\n// Render loop\nfunction animate() {\n    requestAnimationFrame(animate);\n    renderer.render(scene, camera);\n}\n\nanimate();",
    "light.js": "import * as THREE from 'three/webgpu';\n\nexport function createLight(scene) {\n    const light = new THREE.PointLight(0xffffff, 1, 0);\n    light.position.set(-10, 15, -10);\n    \n    scene.add(light);\n    \n    return light;\n}",
    "snake.js": "import * as THREE from 'three/webgpu';\nimport { color } from 'three/tsl';\n\nexport function createSnake(scene) {\n    const snake = new THREE.Group();\n    snake.name = 'snake';\n    snake.position.set(0, 0, 0);\n    \n    const headGeometry = new THREE.ConeGeometry(0.5, 1, 8);\n    const headMaterial = new THREE.MeshStandardNodeMaterial();\n    headMaterial.colorNode = color(0x808080);\n    \n    const snakeHead = new THREE.Mesh(headGeometry, headMaterial);\n    snakeHead.name = 'snake_head';\n    snakeHead.position.set(0, 0.5, 0);\n    \n    snake.add(snakeHead);\n    \n    const bodyGeometry = new THREE.SphereGeometry(0.5, 16, 16);\n    const bodyMaterial = new THREE.MeshStandardNodeMaterial();\n    bodyMaterial.colorNode = color(0xd3d3d3);\n    \n    for (let i = 0; i < 3; i++) {\n        const snakeBody = new THREE.Mesh(bodyGeometry, bodyMaterial);\n        snakeBody.name = `snake_body_${i}`;\n        snakeBody.position.set(0, 0.5, -(i + 1));\n        snake.add(snakeBody);\n    }\n    \n    scene.add(snake);\n    \n    return snake;\n}"
  },
  "type": "normal",
  "task": "Edit snake.js . 1: Create 3 snakeBody segments and add them behind the snakeHead, Ensure that the snakeBody is a straight line with the snake head at the top and the snake tail at the bottom. 2: Every snakeBody is a lightgray sphere which radius is 0.5 .",
  "error": "> @web-bench/threejs@0.0.1 test\n> npx @web-bench/test-util 5\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec \nRunning 23 tests using 6 workers\n  1) [chromium] › test/task-5.spec.js:90:1 › Check snake body direction ────────────────────────────\n    Error: expect(received).toBe(expected) // Object.is equality\n    Expected: true\n    Received: false\n      106 |   })\n      107 |\n    > 108 |   expect(isExistBottomBody).toBe(true)\n          |                             ^\n      109 | })\n      110 |\n        at ./task-5.spec.js:108:29\n  1 failed\n    [chromium] › test/task-5.spec.js:90:1 › Check snake body direction ─────────────────────────────\n  22 passed (4.1s)"
}
```
        
        
*Response (1114 outputTokens):*


```js
floor.js
import * as THREE from 'three/webgpu';
import { color } from 'three/tsl';

export function createFloor(scene) {
    const geometry = new THREE.PlaneGeometry(8, 8);
    const material = new THREE.MeshStandardNodeMaterial();
    material.colorNode = color(0x00ff00);
    
    const floor = new THREE.Mesh(geometry, material);
    floor.name = 'floor';
    floor.rotation.x = -Math.PI / 2;
    floor.position.set(0, 0, 0);
    
    scene.add(floor);
    
    return floor;
}
```
  
  

```html
index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>WebGPU Three.js with TSL</title>
    <style>
        body {
            margin: 0;
            padding: 0;
        }
        #root {
            width: 100vw;
            height: 100vh;
        }
    </style>
</head>
<body>
    <div id="root"></div>
    <script type="module" src="index.js"></script>
</body>
</html>
```
  
  

```js
index.js
import * as THREE from 'three/webgpu';
import { createFloor } from './floor.js';
import { createLight } from './light.js';
import { createSnake } from './snake.js';

// Scene
const scene = new THREE.Scene();
window.scene = scene;

// Camera
const camera = new THREE.PerspectiveCamera(75, window.innerWidth / window.innerHeight, 0.1, 1000);
camera.position.set(0, 15, 15);
camera.lookAt(0, 0, 0);
window.camera = camera;

// Renderer
const renderer = new THREE.WebGPURenderer();
await renderer.init();
renderer.setSize(window.innerWidth, window.innerHeight);
window.renderer = renderer;
document.getElementById('root').appendChild(renderer.domElement);

// Create floor after scene is ready
createFloor(scene);

// Create light
createLight(scene);

// Create snake
createSnake(scene);

// Render loop
function animate() {
    requestAnimationFrame(animate);
    renderer.render(scene, camera);
}

animate();
```
  
  

```js
light.js
import * as THREE from 'three/webgpu';

export function createLight(scene) {
    const light = new THREE.PointLight(0xffffff, 1, 0);
    light.position.set(-10, 15, -10);
    
    scene.add(light);
    
    return light;
}
```
  
  

```js
snake.js
import * as THREE from 'three/webgpu';
import { color } from 'three/tsl';

export function createSnake(scene) {
    const snake = new THREE.Group();
    snake.name = 'snake';
    snake.position.set(0, 0, 0);
    
    const headGeometry = new THREE.ConeGeometry(0.5, 1, 8);
    const headMaterial = new THREE.MeshStandardNodeMaterial();
    headMaterial.colorNode = color(0x808080);
    
    const snakeHead = new THREE.Mesh(headGeometry, headMaterial);
    snakeHead.name = 'snake_head';
    snakeHead.position.set(0, 2, 0);
    
    snake.add(snakeHead);
    
    const bodyGeometry = new THREE.SphereGeometry(0.5, 16, 16);
    const bodyMaterial = new THREE.MeshStandardNodeMaterial();
    bodyMaterial.colorNode = color(0xd3d3d3);
    
    for (let i = 0; i < 3; i++) {
        const snakeBody = new THREE.Mesh(bodyGeometry, bodyMaterial);
        snakeBody.name = `snake_body_${i}`;
        snakeBody.position.set(0, 2 - (i + 1), 0);
        snake.add(snakeBody);
    }
    
    scene.add(snake);
    
    return snake;
}
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/threejs@0.0.1 test
> npx @web-bench/test-util 5
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec 
Running 23 tests using 6 workers
  1) [chromium] › test/task-5.spec.js:57:1 › Check snake body is one by one ────────────────────────
    Error: expect(received).toBe(expected) // Object.is equality
    Expected: true
    Received: false
      82 |   )
      83 |
    > 84 |   expect(isLine).toBe(true)
         |                  ^
      85 | })
      86 |
      87 | /**
        at ./task-5.spec.js:84:18
  2) [chromium] › test/task-5.spec.js:90:1 › Check snake body direction ────────────────────────────
    Error: expect(received).toBe(expected) // Object.is equality
    Expected: true
    Received: false
      106 |   })
      107 |
    > 108 |   expect(isExistBottomBody).toBe(true)
          |                             ^
      109 | })
      110 |
        at ./task-5.spec.js:108:29
  2 failed
    [chromium] › test/task-5.spec.js:57:1 › Check snake body is one by one ─────────────────────────
    [chromium] › test/task-5.spec.js:90:1 › Check snake body direction ─────────────────────────────
  21 passed (4.0s)


			  
			  
