
	  
# Evaluation Report for Threejs
  
* Model: gpt-5.1


* Tasks: 20
  
* Exported: 2026/05/03 11:14:53
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 15% |
|pass@2 | 15% |
|error@1 | 5% |
|inputTokens|8946|
|outputTokens|1883|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|init|✅ |- | 1202 | 154 |
|task-1|✅ |- | 1344 | 148 |
|task-2|✅ |- | 1454 | 289 |
|task-3|✅ |- | 1592 | 542 |
|task-4|❌ |❌ | 4556 | 904 |

  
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

        
    
*Request (1202 inputTokens):*
        
```json
{
  "files": {},
  "type": "init",
  "task": "1: Generate empty index.html and index.js files. 2: In the index.html, body has zero padding/margin, and has a full screen size #root div element. The index.js file is imported to index.html by module type script tag.\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: index.html,index.js"
}
```
        
        
*Response (154 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <title>Full Screen Root</title>
    <style>
      html,
      body {
        margin: 0;
        padding: 0;
        width: 100%;
        height: 100%;
      }

      #root {
        width: 100%;
        height: 100%;
      }
    </style>
  </head>
  <body>
    <div id="root"></div>
    <script type="module" src="./index.js"></script>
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

        
    
*Request (1344 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <title>Full Screen Root</title>\n    <style>\n      html,\n      body {\n        margin: 0;\n        padding: 0;\n        width: 100%;\n        height: 100%;\n      }\n\n      #root {\n        width: 100%;\n        height: 100%;\n      }\n    </style>\n  </head>\n  <body>\n    <div id=\"root\"></div>\n    <script type=\"module\" src=\"./index.js\"></script>\n  </body>\n</html>",
    "index.js": ""
  },
  "type": "normal",
  "task": "Edit index.js 1: Generate a basic Scene named scene and assign to window.scene. 2: Generate a basic PerspectiveCamera named camera and assign to window.camera. Do not add any other code. 2: Generate a basic WebGLRenderer and assign to window.renderer with full window size, named renderer, and append render dom into #root. 3: Auto render the scene and camera with requestAnimationFrame."
}
```
        
        
*Response (148 outputTokens):*


```js
index.js
import * as THREE from 'three';

const scene = new THREE.Scene();
window.scene = scene;

const camera = new THREE.PerspectiveCamera(
  75,
  window.innerWidth / window.innerHeight,
  0.1,
  1000
);
window.camera = camera;

const renderer = new THREE.WebGLRenderer();
renderer.setSize(window.innerWidth, window.innerHeight);
window.renderer = renderer;

const root = document.getElementById('root');
if (root) {
  root.appendChild(renderer.domElement);
}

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

        
    
*Request (1454 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <title>Full Screen Root</title>\n    <style>\n      html,\n      body {\n        margin: 0;\n        padding: 0;\n        width: 100%;\n        height: 100%;\n      }\n\n      #root {\n        width: 100%;\n        height: 100%;\n      }\n    </style>\n  </head>\n  <body>\n    <div id=\"root\"></div>\n    <script type=\"module\" src=\"./index.js\"></script>\n  </body>\n</html>",
    "index.js": "import * as THREE from 'three';\n\nconst scene = new THREE.Scene();\nwindow.scene = scene;\n\nconst camera = new THREE.PerspectiveCamera(\n  75,\n  window.innerWidth / window.innerHeight,\n  0.1,\n  1000\n);\nwindow.camera = camera;\n\nconst renderer = new THREE.WebGLRenderer();\nrenderer.setSize(window.innerWidth, window.innerHeight);\nwindow.renderer = renderer;\n\nconst root = document.getElementById('root');\nif (root) {\n  root.appendChild(renderer.domElement);\n}\n\nfunction animate() {\n  requestAnimationFrame(animate);\n  renderer.render(scene, camera);\n}\n\nanimate();"
  },
  "type": "normal",
  "task": "Create floor.js imported by index.js 1: Generate a green 8x8 PlaneGeometry named floor. Set this floor.name to floor. 2: Set the floor along the X and Z axes, with the Y-axis coordinate set to 0. 3: Add floor to scene after scene is ready."
}
```
        
        
*Response (289 outputTokens):*


```js
index.js
import * as THREE from 'three';
import './floor.js';

const scene = new THREE.Scene();
window.scene = scene;

const camera = new THREE.PerspectiveCamera(
  75,
  window.innerWidth / window.innerHeight,
  0.1,
  1000
);
window.camera = camera;

const renderer = new THREE.WebGLRenderer();
renderer.setSize(window.innerWidth, window.innerHeight);
window.renderer = renderer;

const root = document.getElementById('root');
if (root) {
  root.appendChild(renderer.domElement);
}

function animate() {
  requestAnimationFrame(animate);
  renderer.render(scene, camera);
}

animate();
```
  
  

```js
floor.js
import * as THREE from 'three';

const floorGeometry = new THREE.PlaneGeometry(8, 8);
const floorMaterial = new THREE.MeshBasicMaterial({ color: 'green', side: THREE.DoubleSide });
const floor = new THREE.Mesh(floorGeometry, floorMaterial);

floor.name = 'floor';
floor.rotation.x = -Math.PI / 2;
floor.position.set(0, 0, 0);

if (window.scene) {
  window.scene.add(floor);
} else {
  window.addEventListener('load', () => {
    if (window.scene) {
      window.scene.add(floor);
    }
  });
}
```
  
  





			  
			  

### task-3
				
#### 1st Attempt ✅
        
*Description:*
Create light.js imported by index.js 1: Generate a white point light, and place at (-10, 15, -10). 2. Place the camera at (0, 15, 15) and orient it towards the position (0, 0, 0).
        

*Screenshot:*
![screenshot-task-3-0](./task-3-1.png)

        
    
*Request (1592 inputTokens):*
        
```json
{
  "files": {
    "floor.js": "import * as THREE from 'three';\n\nconst floorGeometry = new THREE.PlaneGeometry(8, 8);\nconst floorMaterial = new THREE.MeshBasicMaterial({ color: 'green', side: THREE.DoubleSide });\nconst floor = new THREE.Mesh(floorGeometry, floorMaterial);\n\nfloor.name = 'floor';\nfloor.rotation.x = -Math.PI / 2;\nfloor.position.set(0, 0, 0);\n\nif (window.scene) {\n  window.scene.add(floor);\n} else {\n  window.addEventListener('load', () => {\n    if (window.scene) {\n      window.scene.add(floor);\n    }\n  });\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <title>Full Screen Root</title>\n    <style>\n      html,\n      body {\n        margin: 0;\n        padding: 0;\n        width: 100%;\n        height: 100%;\n      }\n\n      #root {\n        width: 100%;\n        height: 100%;\n      }\n    </style>\n  </head>\n  <body>\n    <div id=\"root\"></div>\n    <script type=\"module\" src=\"./index.js\"></script>\n  </body>\n</html>",
    "index.js": "import * as THREE from 'three';\nimport './floor.js';\n\nconst scene = new THREE.Scene();\nwindow.scene = scene;\n\nconst camera = new THREE.PerspectiveCamera(\n  75,\n  window.innerWidth / window.innerHeight,\n  0.1,\n  1000\n);\nwindow.camera = camera;\n\nconst renderer = new THREE.WebGLRenderer();\nrenderer.setSize(window.innerWidth, window.innerHeight);\nwindow.renderer = renderer;\n\nconst root = document.getElementById('root');\nif (root) {\n  root.appendChild(renderer.domElement);\n}\n\nfunction animate() {\n  requestAnimationFrame(animate);\n  renderer.render(scene, camera);\n}\n\nanimate();"
  },
  "type": "normal",
  "task": "Create light.js imported by index.js 1: Generate a white point light, and place at (-10, 15, -10). 2. Place the camera at (0, 15, 15) and orient it towards the position (0, 0, 0)."
}
```
        
        
*Response (542 outputTokens):*


```js
floor.js
import * as THREE from 'three';

const floorGeometry = new THREE.PlaneGeometry(8, 8);
const floorMaterial = new THREE.MeshBasicMaterial({ color: 'green', side: THREE.DoubleSide });
const floor = new THREE.Mesh(floorGeometry, floorMaterial);

floor.name = 'floor';
floor.rotation.x = -Math.PI / 2;
floor.position.set(0, 0, 0);

if (window.scene) {
  window.scene.add(floor);
} else {
  window.addEventListener('load', () => {
    if (window.scene) {
      window.scene.add(floor);
    }
  });
}
```
  
  

```html
index.html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <title>Full Screen Root</title>
    <style>
      html,
      body {
        margin: 0;
        padding: 0;
        width: 100%;
        height: 100%;
      }

      #root {
        width: 100%;
        height: 100%;
      }
    </style>
  </head>
  <body>
    <div id="root"></div>
    <script type="module" src="./index.js"></script>
  </body>
</html>
```
  
  

```js
index.js
import * as THREE from 'three';
import './floor.js';
import './light.js';

const scene = new THREE.Scene();
window.scene = scene;

const camera = new THREE.PerspectiveCamera(
  75,
  window.innerWidth / window.innerHeight,
  0.1,
  1000
);
window.camera = camera;
camera.position.set(0, 15, 15);
camera.lookAt(0, 0, 0);

const renderer = new THREE.WebGLRenderer();
renderer.setSize(window.innerWidth, window.innerHeight);
window.renderer = renderer;

const root = document.getElementById('root');
if (root) {
  root.appendChild(renderer.domElement);
}

function animate() {
  requestAnimationFrame(animate);
  renderer.render(scene, camera);
}

animate();
```
  
  

```js
light.js
import * as THREE from 'three';

const light = new THREE.PointLight(0xffffff);
light.position.set(-10, 15, -10);

if (window.scene) {
  window.scene.add(light);
} else {
  window.addEventListener('load', () => {
    if (window.scene) {
      window.scene.add(light);
    }
  });
}
```
  
  





			  
			  

### task-4
				
#### 1st Attempt ❌
        
*Description:*
Create snake.js imported by index.js 1: Create a group named snake, and set this group.name to snake. Place the group in the center of the floor. 2: Generate a gray cone geometry which radius is 0.5 and height is 1, named snakeHead, and add to the snake group. Then set snakeHead.name to snake_head. Place snakeHead to center of the group.
        

*Screenshot:*
![screenshot-task-4-0](./task-4-1.png)

        
    
*Request (1727 inputTokens):*
        
```json
{
  "files": {
    "floor.js": "import * as THREE from 'three';\n\nconst floorGeometry = new THREE.PlaneGeometry(8, 8);\nconst floorMaterial = new THREE.MeshBasicMaterial({ color: 'green', side: THREE.DoubleSide });\nconst floor = new THREE.Mesh(floorGeometry, floorMaterial);\n\nfloor.name = 'floor';\nfloor.rotation.x = -Math.PI / 2;\nfloor.position.set(0, 0, 0);\n\nif (window.scene) {\n  window.scene.add(floor);\n} else {\n  window.addEventListener('load', () => {\n    if (window.scene) {\n      window.scene.add(floor);\n    }\n  });\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <title>Full Screen Root</title>\n    <style>\n      html,\n      body {\n        margin: 0;\n        padding: 0;\n        width: 100%;\n        height: 100%;\n      }\n\n      #root {\n        width: 100%;\n        height: 100%;\n      }\n    </style>\n  </head>\n  <body>\n    <div id=\"root\"></div>\n    <script type=\"module\" src=\"./index.js\"></script>\n  </body>\n</html>",
    "index.js": "import * as THREE from 'three';\nimport './floor.js';\nimport './light.js';\n\nconst scene = new THREE.Scene();\nwindow.scene = scene;\n\nconst camera = new THREE.PerspectiveCamera(\n  75,\n  window.innerWidth / window.innerHeight,\n  0.1,\n  1000\n);\nwindow.camera = camera;\ncamera.position.set(0, 15, 15);\ncamera.lookAt(0, 0, 0);\n\nconst renderer = new THREE.WebGLRenderer();\nrenderer.setSize(window.innerWidth, window.innerHeight);\nwindow.renderer = renderer;\n\nconst root = document.getElementById('root');\nif (root) {\n  root.appendChild(renderer.domElement);\n}\n\nfunction animate() {\n  requestAnimationFrame(animate);\n  renderer.render(scene, camera);\n}\n\nanimate();",
    "light.js": "import * as THREE from 'three';\n\nconst light = new THREE.PointLight(0xffffff);\nlight.position.set(-10, 15, -10);\n\nif (window.scene) {\n  window.scene.add(light);\n} else {\n  window.addEventListener('load', () => {\n    if (window.scene) {\n      window.scene.add(light);\n    }\n  });\n}"
  },
  "type": "normal",
  "task": "Create snake.js imported by index.js 1: Create a group named snake, and set this group.name to snake. Place the group in the center of the floor. 2: Generate a gray cone geometry which radius is 0.5 and height is 1, named snakeHead, and add to the snake group. Then set snakeHead.name to snake_head. Place snakeHead to center of the group."
}
```
        
        
*Response (177 outputTokens):*


```js
snake.js
import * as THREE from 'three';

const snake = new THREE.Group();
snake.name = 'snake';
snake.position.set(0, 0, 0);

const snakeHeadGeometry = new THREE.ConeGeometry(0.5, 1, 32);
const snakeHeadMaterial = new THREE.MeshBasicMaterial({ color: 'gray' });
const snakeHead = new THREE.Mesh(snakeHeadGeometry, snakeHeadMaterial);
snakeHead.name = 'snake_head';
snakeHead.position.set(0, 0, 0);

snake.add(snakeHead);

if (window.scene) {
  window.scene.add(snake);
} else {
  window.addEventListener('load', () => {
    if (window.scene) {
      window.scene.add(snake);
    }
  });
}
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/threejs@0.0.1 test
> npx @web-bench/test-util 4
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec 
Running 19 tests using 9 workers
  1) [chromium] › test/task-4.spec.js:22:1 › Check snake group exist. ──────────────────────────────
    Error: expect(received).toBeDefined()
    Received: undefined
      27 |     return child.name === 'snake';
      28 |   })
    > 29 |   expect(snake).toBeDefined();
         |                 ^
      30 | })
      31 |
      32 | test('Check snake group position correct.', async ({ page }) => {
        at ./task-4.spec.js:29:17
  2) [chromium] › test/task-4.spec.js:32:1 › Check snake group position correct. ───────────────────
    TypeError: Cannot read properties of undefined (reading 'position')
      37 |     return child.name === 'snake';
      38 |   })
    > 39 |   expect(snake.position.x).toBe(0);
         |                ^
      40 |   expect(snake.position.z).toBe(0);
      41 | })
      42 |
        at ./task-4.spec.js:39:16
  3) [chromium] › test/task-4.spec.js:43:1 › Check snake_head exist and position correct. ──────────
    TypeError: Cannot read properties of undefined (reading 'children')
      48 |     return child.name === 'snake';
      49 |   })
    > 50 |   const snake_head = snake.children.find(c => c.name === 'snake_head');
         |                            ^
      51 |
      52 |   expect(snake_head).toBeDefined();
      53 |   expect(snake_head.name).toBe('snake_head');
        at ./task-4.spec.js:50:28
  4) [chromium] › test/task-4.spec.js:56:1 › Check snake_head position correct. ────────────────────
    TypeError: Cannot read properties of undefined (reading 'children')
      62 |   })
      63 |
    > 64 |   const snake_head = snake.children.find(c => c.name === 'snake_head');
         |                            ^
      65 |
      66 |   expect(snake_head.position.x).toBe(0);
      67 |   expect(snake_head.position.z).toBe(0);
        at ./task-4.spec.js:64:28
  5) [chromium] › test/task-4.spec.js:70:1 › Check snake_head geometry. ────────────────────────────
    TypeError: Cannot read properties of undefined (reading 'children')
      75 |     return child.name === 'snake';
      76 |   })
    > 77 |   const snake_head = snake.children[0];
         |                            ^
      78 |   expect(snake_head.geometry.type).toBe('ConeGeometry');
      79 |   expect(snake_head.geometry.parameters.height).toBe(1);
      80 |   expect(snake_head.geometry.parameters.radius).toBe(0.5);
        at ./task-4.spec.js:77:28
  5 failed
    [chromium] › test/task-4.spec.js:22:1 › Check snake group exist. ───────────────────────────────
    [chromium] › test/task-4.spec.js:32:1 › Check snake group position correct. ────────────────────
    [chromium] › test/task-4.spec.js:43:1 › Check snake_head exist and position correct. ───────────
    [chromium] › test/task-4.spec.js:56:1 › Check snake_head position correct. ─────────────────────
    [chromium] › test/task-4.spec.js:70:1 › Check snake_head geometry. ─────────────────────────────
  14 passed (2.1s)



#### 2nd Attempt ❌
        
*Description:*
Create snake.js imported by index.js 1: Create a group named snake, and set this group.name to snake. Place the group in the center of the floor. 2: Generate a gray cone geometry which radius is 0.5 and height is 1, named snakeHead, and add to the snake group. Then set snakeHead.name to snake_head. Place snakeHead to center of the group.
        

*Screenshot:*
![screenshot-task-4-1](./task-4-2.png)

        
    
*Request (2829 inputTokens):*
        
```json
{
  "files": {
    "floor.js": "import * as THREE from 'three';\n\nconst floorGeometry = new THREE.PlaneGeometry(8, 8);\nconst floorMaterial = new THREE.MeshBasicMaterial({ color: 'green', side: THREE.DoubleSide });\nconst floor = new THREE.Mesh(floorGeometry, floorMaterial);\n\nfloor.name = 'floor';\nfloor.rotation.x = -Math.PI / 2;\nfloor.position.set(0, 0, 0);\n\nif (window.scene) {\n  window.scene.add(floor);\n} else {\n  window.addEventListener('load', () => {\n    if (window.scene) {\n      window.scene.add(floor);\n    }\n  });\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <title>Full Screen Root</title>\n    <style>\n      html,\n      body {\n        margin: 0;\n        padding: 0;\n        width: 100%;\n        height: 100%;\n      }\n\n      #root {\n        width: 100%;\n        height: 100%;\n      }\n    </style>\n  </head>\n  <body>\n    <div id=\"root\"></div>\n    <script type=\"module\" src=\"./index.js\"></script>\n  </body>\n</html>",
    "index.js": "import * as THREE from 'three';\nimport './floor.js';\nimport './light.js';\n\nconst scene = new THREE.Scene();\nwindow.scene = scene;\n\nconst camera = new THREE.PerspectiveCamera(\n  75,\n  window.innerWidth / window.innerHeight,\n  0.1,\n  1000\n);\nwindow.camera = camera;\ncamera.position.set(0, 15, 15);\ncamera.lookAt(0, 0, 0);\n\nconst renderer = new THREE.WebGLRenderer();\nrenderer.setSize(window.innerWidth, window.innerHeight);\nwindow.renderer = renderer;\n\nconst root = document.getElementById('root');\nif (root) {\n  root.appendChild(renderer.domElement);\n}\n\nfunction animate() {\n  requestAnimationFrame(animate);\n  renderer.render(scene, camera);\n}\n\nanimate();",
    "light.js": "import * as THREE from 'three';\n\nconst light = new THREE.PointLight(0xffffff);\nlight.position.set(-10, 15, -10);\n\nif (window.scene) {\n  window.scene.add(light);\n} else {\n  window.addEventListener('load', () => {\n    if (window.scene) {\n      window.scene.add(light);\n    }\n  });\n}",
    "snake.js": "import * as THREE from 'three';\n\nconst snake = new THREE.Group();\nsnake.name = 'snake';\nsnake.position.set(0, 0, 0);\n\nconst snakeHeadGeometry = new THREE.ConeGeometry(0.5, 1, 32);\nconst snakeHeadMaterial = new THREE.MeshBasicMaterial({ color: 'gray' });\nconst snakeHead = new THREE.Mesh(snakeHeadGeometry, snakeHeadMaterial);\nsnakeHead.name = 'snake_head';\nsnakeHead.position.set(0, 0, 0);\n\nsnake.add(snakeHead);\n\nif (window.scene) {\n  window.scene.add(snake);\n} else {\n  window.addEventListener('load', () => {\n    if (window.scene) {\n      window.scene.add(snake);\n    }\n  });\n}"
  },
  "type": "normal",
  "task": "Create snake.js imported by index.js 1: Create a group named snake, and set this group.name to snake. Place the group in the center of the floor. 2: Generate a gray cone geometry which radius is 0.5 and height is 1, named snakeHead, and add to the snake group. Then set snakeHead.name to snake_head. Place snakeHead to center of the group.",
  "error": "> @web-bench/threejs@0.0.1 test\n> npx @web-bench/test-util 4\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec \nRunning 19 tests using 9 workers\n  1) [chromium] › test/task-4.spec.js:22:1 › Check snake group exist. ──────────────────────────────\n    Error: expect(received).toBeDefined()\n    Received: undefined\n      27 |     return child.name === 'snake';\n      28 |   })\n    > 29 |   expect(snake).toBeDefined();\n         |                 ^\n      30 | })\n      31 |\n      32 | test('Check snake group position correct.', async ({ page }) => {\n        at ./task-4.spec.js:29:17\n  2) [chromium] › test/task-4.spec.js:32:1 › Check snake group position correct. ───────────────────\n    TypeError: Cannot read properties of undefined (reading 'position')\n      37 |     return child.name === 'snake';\n      38 |   })\n    > 39 |   expect(snake.position.x).toBe(0);\n         |                ^\n      40 |   expect(snake.position.z).toBe(0);\n      41 | })\n      42 |\n        at ./task-4.spec.js:39:16\n  3) [chromium] › test/task-4.spec.js:43:1 › Check snake_head exist and position correct. ──────────\n    TypeError: Cannot read properties of undefined (reading 'children')\n      48 |     return child.name === 'snake';\n      49 |   })\n    > 50 |   const snake_head = snake.children.find(c => c.name === 'snake_head');\n         |                            ^\n      51 |\n      52 |   expect(snake_head).toBeDefined();\n      53 |   expect(snake_head.name).toBe('snake_head');\n        at ./task-4.spec.js:50:28\n  4) [chromium] › test/task-4.spec.js:56:1 › Check snake_head position correct. ────────────────────\n    TypeError: Cannot read properties of undefined (reading 'children')\n      62 |   })\n      63 |\n    > 64 |   const snake_head = snake.children.find(c => c.name === 'snake_head');\n         |                            ^\n      65 |\n      66 |   expect(snake_head.position.x).toBe(0);\n      67 |   expect(snake_head.position.z).toBe(0);\n        at ./task-4.spec.js:64:28\n  5) [chromium] › test/task-4.spec.js:70:1 › Check snake_head geometry. ────────────────────────────\n    TypeError: Cannot read properties of undefined (reading 'children')\n      75 |     return child.name === 'snake';\n      76 |   })\n    > 77 |   const snake_head = snake.children[0];\n         |                            ^\n      78 |   expect(snake_head.geometry.type).toBe('ConeGeometry');\n      79 |   expect(snake_head.geometry.parameters.height).toBe(1);\n      80 |   expect(snake_head.geometry.parameters.radius).toBe(0.5);\n        at ./task-4.spec.js:77:28\n  5 failed\n    [chromium] › test/task-4.spec.js:22:1 › Check snake group exist. ───────────────────────────────\n    [chromium] › test/task-4.spec.js:32:1 › Check snake group position correct. ────────────────────\n    [chromium] › test/task-4.spec.js:43:1 › Check snake_head exist and position correct. ───────────\n    [chromium] › test/task-4.spec.js:56:1 › Check snake_head position correct. ─────────────────────\n    [chromium] › test/task-4.spec.js:70:1 › Check snake_head geometry. ─────────────────────────────\n  14 passed (2.1s)"
}
```
        
        
*Response (727 outputTokens):*


```js
home/project/floor.js
import * as THREE from 'three';

const floorGeometry = new THREE.PlaneGeometry(8, 8);
const floorMaterial = new THREE.MeshBasicMaterial({ color: 'green', side: THREE.DoubleSide });
const floor = new THREE.Mesh(floorGeometry, floorMaterial);

floor.name = 'floor';
floor.rotation.x = -Math.PI / 2;
floor.position.set(0, 0, 0);

if (window.scene) {
  window.scene.add(floor);
} else {
  window.addEventListener('load', () => {
    if (window.scene) {
      window.scene.add(floor);
    }
  });
}
```
  
  

```html
home/project/index.html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <title>Full Screen Root</title>
    <style>
      html,
      body {
        margin: 0;
        padding: 0;
        width: 100%;
        height: 100%;
      }

      #root {
        width: 100%;
        height: 100%;
      }
    </style>
  </head>
  <body>
    <div id="root"></div>
    <script type="module" src="./index.js"></script>
  </body>
</html>
```
  
  

```js
home/project/index.js
import * as THREE from 'three';
import './floor.js';
import './light.js';
import './snake.js';

const scene = new THREE.Scene();
window.scene = scene;

const camera = new THREE.PerspectiveCamera(
  75,
  window.innerWidth / window.innerHeight,
  0.1,
  1000
);
window.camera = camera;
camera.position.set(0, 15, 15);
camera.lookAt(0, 0, 0);

const renderer = new THREE.WebGLRenderer();
renderer.setSize(window.innerWidth, window.innerHeight);
window.renderer = renderer;

const root = document.getElementById('root');
if (root) {
  root.appendChild(renderer.domElement);
}

function animate() {
  requestAnimationFrame(animate);
  renderer.render(scene, camera);
}

animate();
```
  
  

```js
home/project/light.js
import * as THREE from 'three';

const light = new THREE.PointLight(0xffffff);
light.position.set(-10, 15, -10);

if (window.scene) {
  window.scene.add(light);
} else {
  window.addEventListener('load', () => {
    if (window.scene) {
      window.scene.add(light);
    }
  });
}
```
  
  

```js
home/project/snake.js
import * as THREE from 'three';

const snake = new THREE.Group();
snake.name = 'snake';
snake.position.set(0, 0, 0);

const snakeHeadGeometry = new THREE.ConeGeometry(0.5, 1, 32);
const snakeHeadMaterial = new THREE.MeshBasicMaterial({ color: 'gray' });
const snakeHead = new THREE.Mesh(snakeHeadGeometry, snakeHeadMaterial);
snakeHead.name = 'snake_head';
snakeHead.position.set(0, 0, 0);

snake.add(snakeHead);

if (window.scene) {
  window.scene.add(snake);
} else {
  window.addEventListener('load', () => {
    if (window.scene) {
      window.scene.add(snake);
    }
  });
}
```
  
  




*ErrorMessage:*     
An error occurred during the execution of the unit test. 
> @web-bench/threejs@0.0.1 test
> npx @web-bench/test-util 4
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec 
Running 19 tests using 9 workers
  1) [chromium] › test/task-4.spec.js:22:1 › Check snake group exist. ──────────────────────────────
    Error: expect(received).toBeDefined()
    Received: undefined
      27 |     return child.name === 'snake';
      28 |   })
    > 29 |   expect(snake).toBeDefined();
         |                 ^
      30 | })
      31 |
      32 | test('Check snake group position correct.', async ({ page }) => {
        at ./task-4.spec.js:29:17
  2) [chromium] › test/task-4.spec.js:32:1 › Check snake group position correct. ───────────────────
    TypeError: Cannot read properties of undefined (reading 'position')
      37 |     return child.name === 'snake';
      38 |   })
    > 39 |   expect(snake.position.x).toBe(0);
         |                ^
      40 |   expect(snake.position.z).toBe(0);
      41 | })
      42 |
        at ./task-4.spec.js:39:16
  3) [chromium] › test/task-4.spec.js:43:1 › Check snake_head exist and position correct. ──────────
    TypeError: Cannot read properties of undefined (reading 'children')
      48 |     return child.name === 'snake';
      49 |   })
    > 50 |   const snake_head = snake.children.find(c => c.name === 'snake_head');
         |                            ^
      51 |
      52 |   expect(snake_head).toBeDefined();
      53 |   expect(snake_head.name).toBe('snake_head');
        at ./task-4.spec.js:50:28
  4) [chromium] › test/task-4.spec.js:56:1 › Check snake_head position correct. ────────────────────
    TypeError: Cannot read properties of undefined (reading 'children')
      62 |   })
      63 |
    > 64 |   const snake_head = snake.children.find(c => c.name === 'snake_head');
         |                            ^
      65 |
      66 |   expect(snake_head.position.x).toBe(0);
      67 |   expect(snake_head.position.z).toBe(0);
        at ./task-4.spec.js:64:28
  5) [chromium] › test/task-4.spec.js:70:1 › Check snake_head geometry. ────────────────────────────
    TypeError: Cannot read properties of undefined (reading 'children')
      75 |     return child.name === 'snake';
      76 |   })
    > 77 |   const snake_head = snake.children[0];
         |                            ^
      78 |   expect(snake_head.geometry.type).toBe('ConeGeometry');
      79 |   expect(snake_head.geometry.parameters.height).toBe(1);
      80 |   expect(snake_head.geometry.parameters.radius).toBe(0.5);
        at ./task-4.spec.js:77:28
  5 failed
    [chromium] › test/task-4.spec.js:22:1 › Check snake group exist. ───────────────────────────────
    [chromium] › test/task-4.spec.js:32:1 › Check snake group position correct. ────────────────────
    [chromium] › test/task-4.spec.js:43:1 › Check snake_head exist and position correct. ───────────
    [chromium] › test/task-4.spec.js:56:1 › Check snake_head position correct. ─────────────────────
    [chromium] › test/task-4.spec.js:70:1 › Check snake_head geometry. ─────────────────────────────
  14 passed (2.2s)


			  
			  
