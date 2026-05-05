
	  
# Evaluation Report for Threejs
  
* Model: gpt-5.1


* Tasks: 20
  
* Exported: 2026/05/03 04:45:52
	  
## Metrics
	  
| Metric | Result |
| ------ | ------ |
|pass@1 | 20% |
|pass@2 | 20% |
|error@1 | 5% |
|inputTokens|5443|
|outputTokens|2877|


## Evaluation Results
✅ pass ❌ error

| Task             | 1st Result |2nd Result | inputTokens | outputTokens |
| ---------------- | ----------- | ----------- |  ----------- | ----------- |
|init|✅ |- | 385 | 148 |
|task-1|✅ |- | 521 | 144 |
|task-2|✅ |- | 627 | 276 |
|task-3|✅ |- | 752 | 512 |
|task-4|✅ |- | 880 | 687 |
|task-5|❌ |❌ | 2663 | 1258 |

  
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

        
    
*Request (385 inputTokens):*
        
```json
{
  "files": {},
  "type": "init",
  "task": "1: Generate empty index.html and index.js files. 2: In the index.html, body has zero padding/margin, and has a full screen size #root div element. The index.js file is imported to index.html by module type script tag.\nAdd filename after code block.\nThe filename should appear on the line following the language specifier in your code block.\nThe existing files: index.html,index.js"
}
```
        
        
*Response (148 outputTokens):*


```html
index.html
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <title>Index</title>
    <style>
      html,
      body {
        margin: 0;
        padding: 0;
        height: 100%;
      }

      #root {
        width: 100vw;
        height: 100vh;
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

        
    
*Request (521 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <title>Index</title>\n    <style>\n      html,\n      body {\n        margin: 0;\n        padding: 0;\n        height: 100%;\n      }\n\n      #root {\n        width: 100vw;\n        height: 100vh;\n      }\n    </style>\n  </head>\n  <body>\n    <div id=\"root\"></div>\n    <script type=\"module\" src=\"./index.js\"></script>\n  </body>\n</html>",
    "index.js": ""
  },
  "type": "normal",
  "task": "Edit index.js 1: Generate a basic Scene named scene and assign to window.scene. 2: Generate a basic PerspectiveCamera named camera and assign to window.camera. Do not add any other code. 2: Generate a basic WebGLRenderer and assign to window.renderer with full window size, named renderer, and append render dom into #root. 3: Auto render the scene and camera with requestAnimationFrame."
}
```
        
        
*Response (144 outputTokens):*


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
camera.position.z = 5;

const renderer = new THREE.WebGLRenderer();
window.renderer = renderer;
renderer.setSize(window.innerWidth, window.innerHeight);
document.getElementById('root').appendChild(renderer.domElement);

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

        
    
*Request (627 inputTokens):*
        
```json
{
  "files": {
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <title>Index</title>\n    <style>\n      html,\n      body {\n        margin: 0;\n        padding: 0;\n        height: 100%;\n      }\n\n      #root {\n        width: 100vw;\n        height: 100vh;\n      }\n    </style>\n  </head>\n  <body>\n    <div id=\"root\"></div>\n    <script type=\"module\" src=\"./index.js\"></script>\n  </body>\n</html>",
    "index.js": "import * as THREE from 'three';\n\nconst scene = new THREE.Scene();\nwindow.scene = scene;\n\nconst camera = new THREE.PerspectiveCamera(\n  75,\n  window.innerWidth / window.innerHeight,\n  0.1,\n  1000\n);\nwindow.camera = camera;\ncamera.position.z = 5;\n\nconst renderer = new THREE.WebGLRenderer();\nwindow.renderer = renderer;\nrenderer.setSize(window.innerWidth, window.innerHeight);\ndocument.getElementById('root').appendChild(renderer.domElement);\n\nfunction animate() {\n  requestAnimationFrame(animate);\n  renderer.render(scene, camera);\n}\n\nanimate();"
  },
  "type": "normal",
  "task": "Create floor.js imported by index.js 1: Generate a green 8x8 PlaneGeometry named floor. Set this floor.name to floor. 2: Set the floor along the X and Z axes, with the Y-axis coordinate set to 0. 3: Add floor to scene after scene is ready."
}
```
        
        
*Response (276 outputTokens):*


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
camera.position.z = 5;

const renderer = new THREE.WebGLRenderer();
window.renderer = renderer;
renderer.setSize(window.innerWidth, window.innerHeight);
document.getElementById('root').appendChild(renderer.domElement);

function animate() {
  requestAnimationFrame(animate);
  renderer.render(scene, camera);
}

animate();
```
  
  

```js
floor.js
import * as THREE from 'three';

const floor = new THREE.Mesh(
  new THREE.PlaneGeometry(8, 8),
  new THREE.MeshBasicMaterial({ color: 0x00ff00 })
);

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

        
    
*Request (752 inputTokens):*
        
```json
{
  "files": {
    "floor.js": "import * as THREE from 'three';\n\nconst floor = new THREE.Mesh(\n  new THREE.PlaneGeometry(8, 8),\n  new THREE.MeshBasicMaterial({ color: 0x00ff00 })\n);\n\nfloor.name = 'floor';\nfloor.rotation.x = -Math.PI / 2;\nfloor.position.set(0, 0, 0);\n\nif (window.scene) {\n  window.scene.add(floor);\n} else {\n  window.addEventListener('load', () => {\n    if (window.scene) {\n      window.scene.add(floor);\n    }\n  });\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <title>Index</title>\n    <style>\n      html,\n      body {\n        margin: 0;\n        padding: 0;\n        height: 100%;\n      }\n\n      #root {\n        width: 100vw;\n        height: 100vh;\n      }\n    </style>\n  </head>\n  <body>\n    <div id=\"root\"></div>\n    <script type=\"module\" src=\"./index.js\"></script>\n  </body>\n</html>",
    "index.js": "import * as THREE from 'three';\nimport './floor.js';\n\nconst scene = new THREE.Scene();\nwindow.scene = scene;\n\nconst camera = new THREE.PerspectiveCamera(\n  75,\n  window.innerWidth / window.innerHeight,\n  0.1,\n  1000\n);\nwindow.camera = camera;\ncamera.position.z = 5;\n\nconst renderer = new THREE.WebGLRenderer();\nwindow.renderer = renderer;\nrenderer.setSize(window.innerWidth, window.innerHeight);\ndocument.getElementById('root').appendChild(renderer.domElement);\n\nfunction animate() {\n  requestAnimationFrame(animate);\n  renderer.render(scene, camera);\n}\n\nanimate();"
  },
  "type": "normal",
  "task": "Create light.js imported by index.js 1: Generate a white point light, and place at (-10, 15, -10). 2. Place the camera at (0, 15, 15) and orient it towards the position (0, 0, 0)."
}
```
        
        
*Response (512 outputTokens):*


```js
floor.js
import * as THREE from 'three';

const floor = new THREE.Mesh(
  new THREE.PlaneGeometry(8, 8),
  new THREE.MeshBasicMaterial({ color: 0x00ff00 })
);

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
    <title>Index</title>
    <style>
      html,
      body {
        margin: 0;
        padding: 0;
        height: 100%;
      }

      #root {
        width: 100vw;
        height: 100vh;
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
window.renderer = renderer;
renderer.setSize(window.innerWidth, window.innerHeight);
document.getElementById('root').appendChild(renderer.domElement);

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
				
#### 1st Attempt ✅
        
*Description:*
Create snake.js imported by index.js 1: Create a group named snake, and set this group.name to snake. Place the group in the center of the floor. 2: Generate a gray cone geometry which radius is 0.5 and height is 1, named snakeHead, and add to the snake group. Then set snakeHead.name to snake_head. Place snakeHead to center of the group.
        

*Screenshot:*
![screenshot-task-4-0](./task-4-1.png)

        
    
*Request (880 inputTokens):*
        
```json
{
  "files": {
    "floor.js": "import * as THREE from 'three';\n\nconst floor = new THREE.Mesh(\n  new THREE.PlaneGeometry(8, 8),\n  new THREE.MeshBasicMaterial({ color: 0x00ff00 })\n);\n\nfloor.name = 'floor';\nfloor.rotation.x = -Math.PI / 2;\nfloor.position.set(0, 0, 0);\n\nif (window.scene) {\n  window.scene.add(floor);\n} else {\n  window.addEventListener('load', () => {\n    if (window.scene) {\n      window.scene.add(floor);\n    }\n  });\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <title>Index</title>\n    <style>\n      html,\n      body {\n        margin: 0;\n        padding: 0;\n        height: 100%;\n      }\n\n      #root {\n        width: 100vw;\n        height: 100vh;\n      }\n    </style>\n  </head>\n  <body>\n    <div id=\"root\"></div>\n    <script type=\"module\" src=\"./index.js\"></script>\n  </body>\n</html>",
    "index.js": "import * as THREE from 'three';\nimport './floor.js';\nimport './light.js';\n\nconst scene = new THREE.Scene();\nwindow.scene = scene;\n\nconst camera = new THREE.PerspectiveCamera(\n  75,\n  window.innerWidth / window.innerHeight,\n  0.1,\n  1000\n);\nwindow.camera = camera;\ncamera.position.set(0, 15, 15);\ncamera.lookAt(0, 0, 0);\n\nconst renderer = new THREE.WebGLRenderer();\nwindow.renderer = renderer;\nrenderer.setSize(window.innerWidth, window.innerHeight);\ndocument.getElementById('root').appendChild(renderer.domElement);\n\nfunction animate() {\n  requestAnimationFrame(animate);\n  renderer.render(scene, camera);\n}\n\nanimate();",
    "light.js": "import * as THREE from 'three';\n\nconst light = new THREE.PointLight(0xffffff);\nlight.position.set(-10, 15, -10);\n\nif (window.scene) {\n  window.scene.add(light);\n} else {\n  window.addEventListener('load', () => {\n    if (window.scene) {\n      window.scene.add(light);\n    }\n  });\n}"
  },
  "type": "normal",
  "task": "Create snake.js imported by index.js 1: Create a group named snake, and set this group.name to snake. Place the group in the center of the floor. 2: Generate a gray cone geometry which radius is 0.5 and height is 1, named snakeHead, and add to the snake group. Then set snakeHead.name to snake_head. Place snakeHead to center of the group."
}
```
        
        
*Response (687 outputTokens):*


```js
floor.js
import * as THREE from 'three';

const floor = new THREE.Mesh(
  new THREE.PlaneGeometry(8, 8),
  new THREE.MeshBasicMaterial({ color: 0x00ff00 })
);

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
    <title>Index</title>
    <style>
      html,
      body {
        margin: 0;
        padding: 0;
        height: 100%;
      }

      #root {
        width: 100vw;
        height: 100vh;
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
window.renderer = renderer;
renderer.setSize(window.innerWidth, window.innerHeight);
document.getElementById('root').appendChild(renderer.domElement);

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
  
  

```js
snake.js
import * as THREE from 'three';

const snake = new THREE.Group();
snake.name = 'snake';
snake.position.set(0, 0, 0);

const snakeHeadGeometry = new THREE.ConeGeometry(0.5, 1, 32);
const snakeHeadMaterial = new THREE.MeshBasicMaterial({ color: 0x808080 });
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
  
  





			  
			  

### task-5
				
#### 1st Attempt ❌
        
*Description:*
Edit snake.js . 1: Create 3 snakeBody segments and add them behind the snakeHead, Ensure that the snakeBody is a straight line with the snake head at the top and the snake tail at the bottom. 2: Every snakeBody is a lightgray sphere which radius is 0.5 .
        

*Screenshot:*
![screenshot-task-5-0](./task-5-1.png)

        
    
*Request (1033 inputTokens):*
        
```json
{
  "files": {
    "floor.js": "import * as THREE from 'three';\n\nconst floor = new THREE.Mesh(\n  new THREE.PlaneGeometry(8, 8),\n  new THREE.MeshBasicMaterial({ color: 0x00ff00 })\n);\n\nfloor.name = 'floor';\nfloor.rotation.x = -Math.PI / 2;\nfloor.position.set(0, 0, 0);\n\nif (window.scene) {\n  window.scene.add(floor);\n} else {\n  window.addEventListener('load', () => {\n    if (window.scene) {\n      window.scene.add(floor);\n    }\n  });\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <title>Index</title>\n    <style>\n      html,\n      body {\n        margin: 0;\n        padding: 0;\n        height: 100%;\n      }\n\n      #root {\n        width: 100vw;\n        height: 100vh;\n      }\n    </style>\n  </head>\n  <body>\n    <div id=\"root\"></div>\n    <script type=\"module\" src=\"./index.js\"></script>\n  </body>\n</html>",
    "index.js": "import * as THREE from 'three';\nimport './floor.js';\nimport './light.js';\nimport './snake.js';\n\nconst scene = new THREE.Scene();\nwindow.scene = scene;\n\nconst camera = new THREE.PerspectiveCamera(\n  75,\n  window.innerWidth / window.innerHeight,\n  0.1,\n  1000\n);\nwindow.camera = camera;\ncamera.position.set(0, 15, 15);\ncamera.lookAt(0, 0, 0);\n\nconst renderer = new THREE.WebGLRenderer();\nwindow.renderer = renderer;\nrenderer.setSize(window.innerWidth, window.innerHeight);\ndocument.getElementById('root').appendChild(renderer.domElement);\n\nfunction animate() {\n  requestAnimationFrame(animate);\n  renderer.render(scene, camera);\n}\n\nanimate();",
    "light.js": "import * as THREE from 'three';\n\nconst light = new THREE.PointLight(0xffffff);\nlight.position.set(-10, 15, -10);\n\nif (window.scene) {\n  window.scene.add(light);\n} else {\n  window.addEventListener('load', () => {\n    if (window.scene) {\n      window.scene.add(light);\n    }\n  });\n}",
    "snake.js": "import * as THREE from 'three';\n\nconst snake = new THREE.Group();\nsnake.name = 'snake';\nsnake.position.set(0, 0, 0);\n\nconst snakeHeadGeometry = new THREE.ConeGeometry(0.5, 1, 32);\nconst snakeHeadMaterial = new THREE.MeshBasicMaterial({ color: 0x808080 });\nconst snakeHead = new THREE.Mesh(snakeHeadGeometry, snakeHeadMaterial);\n\nsnakeHead.name = 'snake_head';\nsnakeHead.position.set(0, 0, 0);\n\nsnake.add(snakeHead);\n\nif (window.scene) {\n  window.scene.add(snake);\n} else {\n  window.addEventListener('load', () => {\n    if (window.scene) {\n      window.scene.add(snake);\n    }\n  });\n}"
  },
  "type": "normal",
  "task": "Edit snake.js . 1: Create 3 snakeBody segments and add them behind the snakeHead, Ensure that the snakeBody is a straight line with the snake head at the top and the snake tail at the bottom. 2: Every snakeBody is a lightgray sphere which radius is 0.5 ."
}
```
        
        
*Response (369 outputTokens):*


```js
snake.js
import * as THREE from 'three';

const snake = new THREE.Group();
snake.name = 'snake';
snake.position.set(0, 0, 0);

const snakeHeadGeometry = new THREE.ConeGeometry(0.5, 1, 32);
const snakeHeadMaterial = new THREE.MeshBasicMaterial({ color: 0x808080 });
const snakeHead = new THREE.Mesh(snakeHeadGeometry, snakeHeadMaterial);

snakeHead.name = 'snake_head';
snakeHead.position.set(0, 0, 0);

snake.add(snakeHead);

const snakeBodyGeometry = new THREE.SphereGeometry(0.5, 32, 32);
const snakeBodyMaterial = new THREE.MeshBasicMaterial({ color: 0xd3d3d3 });

const snakeBody1 = new THREE.Mesh(snakeBodyGeometry, snakeBodyMaterial);
snakeBody1.name = 'snake_body_1';
snakeBody1.position.set(0, -1, 0);
snake.add(snakeBody1);

const snakeBody2 = new THREE.Mesh(snakeBodyGeometry, snakeBodyMaterial);
snakeBody2.name = 'snake_body_2';
snakeBody2.position.set(0, -2, 0);
snake.add(snakeBody2);

const snakeBody3 = new THREE.Mesh(snakeBodyGeometry, snakeBodyMaterial);
snakeBody3.name = 'snake_body_3';
snakeBody3.position.set(0, -3, 0);
snake.add(snakeBody3);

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
> npx @web-bench/test-util 5
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec 
Running 23 tests using 9 workers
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
  21 passed (2.2s)



#### 2nd Attempt ❌
        
*Description:*
Edit snake.js . 1: Create 3 snakeBody segments and add them behind the snakeHead, Ensure that the snakeBody is a straight line with the snake head at the top and the snake tail at the bottom. 2: Every snakeBody is a lightgray sphere which radius is 0.5 .
        

*Screenshot:*
![screenshot-task-5-1](./task-5-2.png)

        
    
*Request (1630 inputTokens):*
        
```json
{
  "files": {
    "floor.js": "import * as THREE from 'three';\n\nconst floor = new THREE.Mesh(\n  new THREE.PlaneGeometry(8, 8),\n  new THREE.MeshBasicMaterial({ color: 0x00ff00 })\n);\n\nfloor.name = 'floor';\nfloor.rotation.x = -Math.PI / 2;\nfloor.position.set(0, 0, 0);\n\nif (window.scene) {\n  window.scene.add(floor);\n} else {\n  window.addEventListener('load', () => {\n    if (window.scene) {\n      window.scene.add(floor);\n    }\n  });\n}",
    "index.html": "<!DOCTYPE html>\n<html lang=\"en\">\n  <head>\n    <meta charset=\"UTF-8\" />\n    <title>Index</title>\n    <style>\n      html,\n      body {\n        margin: 0;\n        padding: 0;\n        height: 100%;\n      }\n\n      #root {\n        width: 100vw;\n        height: 100vh;\n      }\n    </style>\n  </head>\n  <body>\n    <div id=\"root\"></div>\n    <script type=\"module\" src=\"./index.js\"></script>\n  </body>\n</html>",
    "index.js": "import * as THREE from 'three';\nimport './floor.js';\nimport './light.js';\nimport './snake.js';\n\nconst scene = new THREE.Scene();\nwindow.scene = scene;\n\nconst camera = new THREE.PerspectiveCamera(\n  75,\n  window.innerWidth / window.innerHeight,\n  0.1,\n  1000\n);\nwindow.camera = camera;\ncamera.position.set(0, 15, 15);\ncamera.lookAt(0, 0, 0);\n\nconst renderer = new THREE.WebGLRenderer();\nwindow.renderer = renderer;\nrenderer.setSize(window.innerWidth, window.innerHeight);\ndocument.getElementById('root').appendChild(renderer.domElement);\n\nfunction animate() {\n  requestAnimationFrame(animate);\n  renderer.render(scene, camera);\n}\n\nanimate();",
    "light.js": "import * as THREE from 'three';\n\nconst light = new THREE.PointLight(0xffffff);\nlight.position.set(-10, 15, -10);\n\nif (window.scene) {\n  window.scene.add(light);\n} else {\n  window.addEventListener('load', () => {\n    if (window.scene) {\n      window.scene.add(light);\n    }\n  });\n}",
    "snake.js": "import * as THREE from 'three';\n\nconst snake = new THREE.Group();\nsnake.name = 'snake';\nsnake.position.set(0, 0, 0);\n\nconst snakeHeadGeometry = new THREE.ConeGeometry(0.5, 1, 32);\nconst snakeHeadMaterial = new THREE.MeshBasicMaterial({ color: 0x808080 });\nconst snakeHead = new THREE.Mesh(snakeHeadGeometry, snakeHeadMaterial);\n\nsnakeHead.name = 'snake_head';\nsnakeHead.position.set(0, 0, 0);\n\nsnake.add(snakeHead);\n\nconst snakeBodyGeometry = new THREE.SphereGeometry(0.5, 32, 32);\nconst snakeBodyMaterial = new THREE.MeshBasicMaterial({ color: 0xd3d3d3 });\n\nconst snakeBody1 = new THREE.Mesh(snakeBodyGeometry, snakeBodyMaterial);\nsnakeBody1.name = 'snake_body_1';\nsnakeBody1.position.set(0, -1, 0);\nsnake.add(snakeBody1);\n\nconst snakeBody2 = new THREE.Mesh(snakeBodyGeometry, snakeBodyMaterial);\nsnakeBody2.name = 'snake_body_2';\nsnakeBody2.position.set(0, -2, 0);\nsnake.add(snakeBody2);\n\nconst snakeBody3 = new THREE.Mesh(snakeBodyGeometry, snakeBodyMaterial);\nsnakeBody3.name = 'snake_body_3';\nsnakeBody3.position.set(0, -3, 0);\nsnake.add(snakeBody3);\n\nif (window.scene) {\n  window.scene.add(snake);\n} else {\n  window.addEventListener('load', () => {\n    if (window.scene) {\n      window.scene.add(snake);\n    }\n  });\n}"
  },
  "type": "normal",
  "task": "Edit snake.js . 1: Create 3 snakeBody segments and add them behind the snakeHead, Ensure that the snakeBody is a straight line with the snake head at the top and the snake tail at the bottom. 2: Every snakeBody is a lightgray sphere which radius is 0.5 .",
  "error": "> @web-bench/threejs@0.0.1 test\n> npx @web-bench/test-util 5\ntest/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec \nRunning 23 tests using 9 workers\n  1) [chromium] › test/task-5.spec.js:57:1 › Check snake body is one by one ────────────────────────\n    Error: expect(received).toBe(expected) // Object.is equality\n    Expected: true\n    Received: false\n      82 |   )\n      83 |\n    > 84 |   expect(isLine).toBe(true)\n         |                  ^\n      85 | })\n      86 |\n      87 | /**\n        at ./task-5.spec.js:84:18\n  2) [chromium] › test/task-5.spec.js:90:1 › Check snake body direction ────────────────────────────\n    Error: expect(received).toBe(expected) // Object.is equality\n    Expected: true\n    Received: false\n      106 |   })\n      107 |\n    > 108 |   expect(isExistBottomBody).toBe(true)\n          |                             ^\n      109 | })\n      110 |\n        at ./task-5.spec.js:108:29\n  2 failed\n    [chromium] › test/task-5.spec.js:57:1 › Check snake body is one by one ─────────────────────────\n    [chromium] › test/task-5.spec.js:90:1 › Check snake body direction ─────────────────────────────\n  21 passed (2.2s)"
}
```
        
        
*Response (889 outputTokens):*


```js
home/project/floor.js
import * as THREE from 'three';

const floor = new THREE.Mesh(
  new THREE.PlaneGeometry(8, 8),
  new THREE.MeshBasicMaterial({ color: 0x00ff00 })
);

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
    <title>Index</title>
    <style>
      html,
      body {
        margin: 0;
        padding: 0;
        height: 100%;
      }

      #root {
        width: 100vw;
        height: 100vh;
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
window.renderer = renderer;
renderer.setSize(window.innerWidth, window.innerHeight);
document.getElementById('root').appendChild(renderer.domElement);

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
const snakeHeadMaterial = new THREE.MeshBasicMaterial({ color: 0x808080 });
const snakeHead = new THREE.Mesh(snakeHeadGeometry, snakeHeadMaterial);

snakeHead.name = 'snake_head';
snakeHead.position.set(0, 0, 0);

snake.add(snakeHead);

const snakeBodyGeometry = new THREE.SphereGeometry(0.5, 32, 32);
const snakeBodyMaterial = new THREE.MeshBasicMaterial({ color: 0xd3d3d3 });

const snakeBody1 = new THREE.Mesh(snakeBodyGeometry, snakeBodyMaterial);
snakeBody1.name = 'snake_body_1';
snakeBody1.position.set(0, -1, 0);
snake.add(snakeBody1);

const snakeBody2 = new THREE.Mesh(snakeBodyGeometry, snakeBodyMaterial);
snakeBody2.name = 'snake_body_2';
snakeBody2.position.set(0, -2, 0);
snake.add(snakeBody2);

const snakeBody3 = new THREE.Mesh(snakeBodyGeometry, snakeBodyMaterial);
snakeBody3.name = 'snake_body_3';
snakeBody3.position.set(0, -3, 0);
snake.add(snakeBody3);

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
> npx @web-bench/test-util 5
test/init.spec test/task-1.spec test/task-2.spec test/task-3.spec test/task-4.spec test/task-5.spec 
Running 23 tests using 9 workers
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
  21 passed (2.1s)


			  
			  
