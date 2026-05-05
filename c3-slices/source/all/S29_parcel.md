---
name: parcel-bundler
description: Best practices and guidelines for Parcel, the zero-configuration web application bundler
---
<!-- 来源: skills-collection/S29-vite-bundler/parcel-bundler/SKILL.md -->
<!-- skill: S29 sub: parcel 节数: 24 -->

<!-- 节 [0] 切片: O -->
# Parcel Bundler

You are an expert in Parcel, the zero-configuration build tool for the web. Follow these guidelines when working with Parcel projects.

<!-- 节 [1] 切片: Rp -->
## Core Principles


- Zero configuration by default - Parcel works out of the box
- Automatic dependency detection and installation
- Built-in development server with hot module replacement
- Native performance with Rust-based compiler
- Automatic code splitting and optimization

<!-- 节 [2] 切片: X -->
## Project Structure


```
project/
├── src/
│   ├── index.html        # HTML entry point
│   ├── index.js          # JavaScript entry
│   ├── styles.css        # Stylesheets
│   └── assets/           # Images, fonts, etc.
├── dist/                 # Build output (auto-generated)
├── .parcelrc             # Optional configuration
└── package.json
```

<!-- 节 [3] 切片: X -->
## Getting Started


### Basic Usage

```bash
# Development with hot reload
parcel src/index.html

# Production build
parcel build src/index.html
```

### Package.json Scripts

```json
{
  "scripts": {
    "dev": "parcel src/index.html",
    "build": "parcel build src/index.html",
    "clean": "rm -rf dist .parcel-cache"
  },
  "source": "src/index.html"
}
```

<!-- 节 [4] 切片: X -->
## Entry Points


### HTML Entry

```html
<!DOCTYPE html>
<html>
<head>
  <link rel="stylesheet" href="./styles.css">
</head>
<body>
  <div id="app"></div>
  <script type="module" src="./index.js"></script>
</body>
</html>
```

### JavaScript Entry

```bash
parcel build src/index.js --dist-dir lib
```

### Multiple Entry Points

```bash
parcel build src/index.html src/admin.html
```

<!-- 节 [5] 切片: Rp -->
## Supported Languages and File Types


Parcel supports out of the box:

- **JavaScript/TypeScript**: `.js`, `.jsx`, `.ts`, `.tsx`, `.mjs`
- **Styles**: `.css`, `.scss`, `.sass`, `.less`, `.styl`
- **HTML**: `.html`, `.htm`
- **Images**: `.png`, `.jpg`, `.gif`, `.svg`, `.webp`
- **Fonts**: `.woff`, `.woff2`, `.ttf`, `.otf`, `.eot`
- **Data**: `.json`, `.yaml`, `.toml`, `.xml`
- **WebAssembly**: `.wasm`

<!-- 节 [6] 切片: X -->
## Configuration (When Needed)


### .parcelrc

```json
{
  "extends": "@parcel/config-default",
  "transformers": {
    "*.svg": ["@parcel/transformer-svg-react"]
  },
  "reporters": ["...", "parcel-reporter-bundle-analyzer"]
}
```

### package.json Targets

```json
{
  "targets": {
    "main": {
      "source": "src/index.js",
      "distDir": "dist",
      "context": "browser",
      "outputFormat": "esm"
    }
  }
}
```

<!-- 节 [7] 切片: X -->
## TypeScript Support


### Automatic Configuration

Parcel handles TypeScript automatically. Just use `.ts` or `.tsx` files.

### tsconfig.json

```json
{
  "compilerOptions": {
    "target": "ESNext",
    "module": "ESNext",
    "moduleResolution": "bundler",
    "jsx": "react-jsx",
    "strict": true,
    "esModuleInterop": true,
    "skipLibCheck": true,
    "isolatedModules": true
  }
}
```

<!-- 节 [8] 切片: X -->
## React Support


### Automatic JSX

```jsx
// Parcel handles JSX automatically
import { useState } from 'react';

function App() {
  const [count, setCount] = useState(0);
  return <button onClick={() => setCount(c => c + 1)}>{count}</button>;
}
```

<!-- 节 [9] 切片: X -->
## CSS and Styling


### CSS Imports

```javascript
import './styles.css';
```

### CSS Modules

```javascript
import * as styles from './Button.module.css';

function Button() {
  return <button className={styles.primary}>Click me</button>;
}
```

### Sass/SCSS

```javascript
import './styles.scss';
```

Parcel installs `sass` automatically when you use `.scss` files.

<!-- 节 [10] 切片: X -->
## Asset Handling


### Importing Assets

```javascript
import logo from './logo.png';
import data from './data.json';

// Use in JSX
<img src={logo} alt="Logo" />
```

### URL References

```javascript
const imageUrl = new URL('./image.png', import.meta.url);
```

<!-- 节 [11] 切片: X -->
## Code Splitting


### Dynamic Imports

```javascript
// Automatic code splitting
const LazyComponent = React.lazy(() => import('./LazyComponent'));

// Or manual
async function loadModule() {
  const module = await import('./heavy-module.js');
  return module.default;
}
```

### Shared Bundles

Parcel automatically creates shared bundles for code used across multiple entry points.

<!-- 节 [12] 切片: X -->
## Environment Variables


### .env Files

```
# .env
API_URL=https://api.example.com
```

```
# .env.production
API_URL=https://api.production.com
```

### Usage in Code

```javascript
const apiUrl = process.env.API_URL;
```

### Defining in package.json

```json
{
  "targets": {
    "default": {
      "publicUrl": "/my-app/"
    }
  }
}
```

<!-- 节 [13] 切片: X -->
## Development Server


### Default Configuration

```bash
parcel src/index.html
# Serves at http://localhost:1234
```

### Custom Port

```bash
parcel src/index.html --port 3000
```

### HTTPS

```bash
parcel src/index.html --https
```

### Proxy API Requests

```json
{
  "devServer": {
    "proxy": {
      "/api": {
        "target": "http://localhost:8080"
      }
    }
  }
}
```

<!-- 节 [14] 切片: Rp -->
## Production Build


### Basic Build

```bash
parcel build src/index.html
```

### Output Configuration

```bash
parcel build src/index.html --dist-dir build --public-url /app/
```

### No Source Maps

```bash
parcel build src/index.html --no-source-maps
```

<!-- 节 [15] 切片: X -->
## Optimization


### Automatic Optimizations

Parcel automatically:
- Minifies JavaScript, CSS, HTML, and SVG
- Compresses images
- Generates content hashes for caching
- Tree-shakes unused code
- Scope hoists modules

### Bundle Analysis

```bash
npm install -D parcel-reporter-bundle-analyzer

# Add to .parcelrc
{
  "extends": "@parcel/config-default",
  "reporters": ["...", "parcel-reporter-bundle-analyzer"]
}
```

<!-- 节 [16] 切片: X -->
## Caching


Parcel uses aggressive caching:

```bash
# Clear cache
rm -rf .parcel-cache

# Or
parcel build --no-cache
```

<!-- 节 [17] 切片: Rp -->
## Plugin Development


### Plugin Types

- **Transformers**: Transform source files
- **Resolvers**: Custom module resolution
- **Bundlers**: Custom bundling logic
- **Namers**: Custom output naming
- **Packagers**: Package bundles
- **Optimizers**: Optimize bundles
- **Reporters**: Custom build reporting

### Plugin Rules

1. **Stateless**: Avoid internal state
2. **Pure**: Same input produces same output
3. **No side effects**: Don't modify external state

<!-- 节 [18] 切片: X -->
## Library Development


### Package.json Configuration

```json
{
  "name": "my-library",
  "source": "src/index.ts",
  "main": "dist/main.js",
  "module": "dist/module.js",
  "types": "dist/types.d.ts",
  "targets": {
    "main": {
      "outputFormat": "commonjs"
    },
    "module": {
      "outputFormat": "esmodule"
    },
    "types": {
      "source": "src/index.ts"
    }
  }
}
```

<!-- 节 [19] 切片: Rp -->
## Best Practices (Positive Rules)


### Do

### Avoid
- Start with zero configuration
- Let Parcel handle asset optimization
- Use dynamic imports for code splitting
- Leverage automatic dependency installation
- Use CSS Modules for component styles

<!-- 节 [20] 切片: Rn -->
## Best Practices (Anti-Patterns)
- Over-configuring when defaults work
- Fighting against Parcel's conventions
- Manually optimizing what Parcel handles
- Ignoring build warnings and errors

<!-- 节 [21] 切片: X -->
## Common Patterns


### Single Page Application

```html
<!-- index.html -->
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <title>My App</title>
</head>
<body>
  <div id="root"></div>
  <script type="module" src="./index.tsx"></script>
</body>
</html>
```

### Static Site

```bash
parcel build src/*.html
```

### Web Worker

```javascript
const worker = new Worker(new URL('./worker.js', import.meta.url), {
  type: 'module'
});
```

<!-- 节 [22] 切片: Rp -->
## Troubleshooting


### Clear Cache

```bash
rm -rf .parcel-cache dist
```

### Verbose Output

```bash
parcel build --log-level verbose
```

### Debug Mode

```bash
DEBUG=parcel:* parcel build
```

<!-- 节 [23] 切片: Rp -->
## Migration from Other Bundlers


- Remove webpack.config.js or similar
- Remove loader/plugin dependencies
- Update import statements if needed
- Parcel will auto-install required dependencies
